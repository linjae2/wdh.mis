{==============================================================================
   화일이름 : GE5302T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 사용부서 이월관리 사용부서 마감일 등록
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
   비고 : USER_ID를 치고 들어온 담당자의 부서를 SET한다.
 ==============================================================================}
unit GE5302T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  ComCtrls, StdCtrls, Mask, DBCtrls, Buttons, ExtCtrls, Db, Grids, DBGrids,
  Provider ;

type
  TGE5302S0 = class(TForm)
    Panel1: TPanel;
    bbtExit: TBitBtn;
    bbtNew: TBitBtn;
    bbtSave: TBitBtn;
    bbtDelete: TBitBtn;
    Label11: TLabel;
    Label1: TLabel;
    sbt1: TSpeedButton;
    Bevel1: TBevel;
    Panel2: TPanel;
    Label13: TLabel;
    cboDept: TComboBox;
    stxDept: TStaticText;
    rdoDept: TRadioGroup;
    edtEtc: TEdit;
    dtpEnd: TDateTimePicker;
    ds182: TDataSource;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbtNewClick(Sender: TObject);
    procedure cboDeptChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure bbtSaveClick(Sender: TObject);
    procedure bbtExitClick(Sender: TObject);
    procedure sbt1Click(Sender: TObject);
    procedure ds182DataChange(Sender: TObject; Field: TField);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    pMsgTitle : PChar;
  public
    { Public declarations }
  end;

var
  GE5302S0: TGE5302S0;

implementation

uses
   DBT3, GEWait, GEFunc, ge2_t_06_c, DBT0;

{$R *.DFM}

procedure TGE5302S0.FormCreate(Sender: TObject);
begin
   ShowWait(4, Self);
   Application.ProcessMessages;

   pMsgTitle := StrAlloc(256);
   StrPCopy(pMsgTitle, '마감일자등록');

   with DM3.CDSet_Dept do begin
      Filtered := True;
      Open;
      First;
      while not(EOF) do begin
         cboDept.Items.Add(FieldbyName('DEPT_CD').AsString);
         Next;
      end;
      Close;
   end;

   cboDept.Text := uInfo.s_DeptCd;
   stxDept.Caption := uInfo.s_DeptNm;
   //2005-01-04 마감일자 체크하는 부분 함수로 수정
   EndDay(cboDept.Text, FormatDateTime('YYYY-MM-DD', Date));
{
   with DM0, CDS182 do begin
      if not(Active) then begin
         CDS182.parameters.ParamByName('I_CODEGUBN').Value := '182';
         Open;
      end;
      Filter := 'CCD = ''' + cboDept.Text + '''';
      Filtered := True;
   end;
 }
    HideWait(Self);
end;

procedure TGE5302S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   with DM0.CDS182 do begin
      Filter := '';
      Filtered := False;
      Close;
   end;
   StrDispose(pMsgTitle);
   Action := caFree;
   GE5302S0 := nil;
end;

procedure TGE5302S0.bbtExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGE5302S0.bbtNewClick(Sender: TObject);
begin
   dtpEnd.Date := Date;
   edtEtc.Text := '';
end;

procedure TGE5302S0.cboDeptChange(Sender: TObject);
begin
   stxDept.Caption := GetDeptNM(cboDept.Text);
   if (stxDept.Caption = '') then begin
      MessageBox(Self.Handle, '부서코드가 없습니다.', pMsgTitle, mb_IconInformation);
      cboDept.Text := '';
      Exit;
   end;

   with DM0.CDS182 do begin
      Close;
      Parameters.ParamByName('I_CODEGUBN').Value := '182';
      Open;
      Filter := 'CCD = ''' + cboDept.Text + '''';
      Filtered := True;
   end;
end;

procedure TGE5302S0.bbtSaveClick(Sender: TObject);
var
   rv : LongInt;
   sDept, sUpdate : String;
begin
   if Boolean(rdoDept.ItemIndex) and (stxDept.Caption = '') then begin
      MessageBox(Self.Handle, '부서코드를 입력하세요.', pMsgTitle, mb_IconInformation);
      cboDept.SetFocus;
      Exit;
   end;

   ShowWait(2, Self);
   Application.ProcessMessages;

   if Boolean(rdoDept.ItemIndex) then sDept := cboDept.Text
                                 else sDept := '%';
   if (TBitBtn(Sender).Name = 'bbtDelete') then sUpdate := 'D'
                                           else sUpdate := 'E';

   rv := ge2_t_close_month(  sDept,
                             DateToStr2(dtpEnd.Date),
                             edtEtc.Text,
                             sUpdate);
{
   rv := ge2_t_06_002('182', sDept, FormatDateTime('yyyy-mm-dd', dtpEnd.Date),
                      edtEtc.Text, sUpdate);
}

   HideWait(Self);
   if (rv <= 0) then begin
      Exit;
   end;
   if sUpdate = 'D' then
      MessageBox(Self.Handle, '마감일 삭제를 완료했습니다.', pMsgTitle, mb_IconInformation)
   else
      MessageBox(Self.Handle, '마감 작업을 완료했습니다.', pMsgTitle, mb_IconInformation);
end;

procedure TGE5302S0.sbt1Click(Sender: TObject);
begin
   dtpEnd.Date := Date;
   edtEtc.Text := '';
end;

procedure TGE5302S0.ds182DataChange(Sender: TObject; Field: TField);
begin
   try
      edtEtc.Text := DM0.CDS182.FieldByName('ETC').AsString;
      dtpEnd.Date := StrToDate(DM0.CDS182.FieldByName('CODNAME').AsString);
   except
      dtpEnd.Date := Date;
      edtEtc.Text := '';
   end;
end;

procedure TGE5302S0.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if (Key = vk_Return) then SelectNext(ActiveControl, True, True);
end;

end.
  