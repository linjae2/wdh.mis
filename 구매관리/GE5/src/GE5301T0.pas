{==============================================================================
   화일이름 : GE5301T0.PAS
   작 성 일 : 1998년 11월 30일
   화일설명 : 구매/재고 재고 이월관리 사용부서 이월 작업
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE5301T0;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   ComCtrls,
   StdCtrls,
   Buttons,
   ExtCtrls,
   Spin,
   Dialogs;

type
   TGE5301S0 = class(TForm)
      Panel7: TPanel;
      Panel1: TPanel;
      bbtExit: TBitBtn;
      Label11: TLabel;
      bbtStart: TBitBtn;
      sed1: TSpinEdit;
      ST0: TStaticText;
      Label5: TLabel;
      Label3: TLabel;
      pn1: TPanel;
      Label9: TLabel;
      Label2: TLabel;
      DTP1: TDateTimePicker;
      ST1: TStaticText;
      pn2: TPanel;
      Label4: TLabel;
      Label10: TLabel;
      ST2: TStaticText;
      DTP2: TDateTimePicker;
      Label6: TLabel;
      stxDept: TStaticText;
      cboDept: TComboBox;
      Label7: TLabel;
      rdoDept: TRadioGroup;
      Bevel1: TBevel;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbtExitClick(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure bbtStartClick(Sender: TObject);
      procedure sed1Change(Sender: TObject);
      procedure cboDeptChange(Sender: TObject);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
   private
      { Private declarations }
      pMsgTitle: PChar;
   public
      { Public declarations }
   end;

var
   GE5301S0: TGE5301S0;

implementation

uses
   DBT1,
   DBT3,
   GEFunc,
   ge2_t_06_c,
   GEWait;

{$R *.DFM}

procedure TGE5301S0.FormCreate(Sender: TObject);
begin
     ShowWait(4);
     Application.ProcessMessages;

     DTP1.Date := Date;
     DTP2.Date := Date;

     with DM3.CDCCDept do begin
          Open;
          while not (EOF) do begin
                cboDept.Items.Add(FieldByName('DEPT_CD').AsString);
                Next;
          end;
          
          Close;
     end;

     pMsgTitle := StrAlloc(256);
     StrPCopy(pMsgTitle, '이월작업');

     cboDept.Text := s_DeptCD;
     stxDept.Caption := s_DeptNM;
     sed1.Value := StrToInt(FormatDateTime('YYYY', Date));
     ST0.Caption := IntToStr(sed1.Value + 1);

     cboDeptChange(sender);
     
     HideWait;
end;

procedure TGE5301S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
     StrDispose(pMsgTitle);
     
     Action := caFree;
     GE5301S0 := nil;
end;

procedure TGE5301S0.bbtExitClick(Sender: TObject);
begin
     Close;
end;

procedure TGE5301S0.bbtStartClick(Sender: TObject);
var
   rv: LongInt;
   USE_DEPT_CD, DTE_FROM, DTE_TO, CCD: string;
begin
     if Boolean(rdoDept.ItemIndex) and (stxDept.Caption = '') then begin
        MessageBox(Self.Handle, '부서를 선택하세요.', pMsgTitle, mb_IconInformation);
        Exit;
     end;

     if MessageDlg('[ ' + cboDept.Text + '-' + stxDept.Caption + ' ]부서의 이월작업을 수행하시겠습니까?',
        mtConfirmation, [mbYes] + [mbNo], 0) = mrNo then
        Exit;

     ShowWait(2);
     Application.ProcessMessages;

     bbtStart.Enabled := False;
     ST1.Caption := TimeToStr(Now);

     if Boolean(rdoDept.ItemIndex) then
        USE_DEPT_CD := cboDept.Text
     else
         USE_DEPT_CD := '%';

     DTE_FROM := sed1.Text + '-%';
     DTE_TO   := ST0.Caption + '-01-00';
     CCD      := USE_DEPT_CD + ST0.Caption;

     rv := ge2_t_06_001(USE_DEPT_CD, DTE_FROM, DTE_TO, '183', CCD);

     HideWait;
     bbtStart.Enabled := True;
     if rv <= 0 then begin
        Exit;
     end;

     ST2.Caption := TimeToStr(Now);
     
     MessageBox(Self.Handle, '이월작업을 완료했습니다.', pMsgTitle, mb_IconInformation);
end;

procedure TGE5301S0.sed1Change(Sender: TObject);
begin
     ST0.Caption := IntToStr(sed1.Value + 1);
end;

procedure TGE5301S0.cboDeptChange(Sender: TObject);
begin
     stxDept.Caption := GetDeptNM(cboDept.Text);
     
     if (stxDept.Caption = '') then begin
        MessageBox(Self.Handle, '부서코드가 틀립니다.', pMsgTitle, mb_IconInformation);
        cboDept.Text := '';
     end;
end;

procedure TGE5301S0.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
     if (Key = vk_Return) then
        SelectNext(ActiveControl, True, True);
end;

end.
