unit GE4415T0;

interface

uses
     Windows,
     Messages,
     SysUtils,
     Classes,
     Graphics,
     Controls,
     Forms,
     Db,
     Grids,
     DBGrids,
     ComCtrls,
     StdCtrls,
     Buttons,
     ExtCtrls,
     ADODB;

type
     TGE4415S0 = class (TForm)
          Panel1: TPanel;
          btnClose: TBitBtn;
          DBGrid1: TDBGrid;
          btnSearch: TBitBtn;
          DSTot: TDataSource;
          cboDept: TComboBox;
          stxDept: TStaticText;
          Label1: TLabel;
          Label3: TLabel;
          Label2: TLabel;
          DTP_F: TDateTimePicker;
          DTP_T: TDateTimePicker;
          CDSetTot: TADOQuery;
          procedure btnCloseClick (Sender: TObject);
          procedure FormClose (Sender: TObject; var Action: TCloseAction);
          procedure btnSearchClick (Sender: TObject);
          procedure FormCreate (Sender: TObject);
          procedure cboDeptChange (Sender: TObject);
          procedure FormKeyDown (Sender: TObject; var Key: Word;
               Shift: TShiftState);
     private
          { Private declarations }
          pMsgTitle: PChar;
     public
          { Public declarations }
     end;

var
     GE4415S0: TGE4415S0;

implementation

uses
     DBT1,
     DBT0,
     GEFunc,
     DBT3,
     GEWait;

{$R *.DFM}

procedure TGE4415S0.FormCreate (Sender: TObject);
begin
     ShowWait (4);
     Application.ProcessMessages;

     pMsgTitle := StrAlloc (256);
     StrPCopy (pMsgTitle, '통계번호 조회');
     with DM3.CDSet_Dept do
     begin
          Open;
          First;
          while not (EOF) do
          begin
               cboDept.Items.Add (FieldbyName ('DEPT_CD').AsString);
               Next;
          end;
          Close;
     end;
     cboDept.Text := s_DeptCD;
     stxDept.Caption := GetDeptNM (cboDept.Text);
     Dtp_F.Date := Date;
     Dtp_T.Date := Date;

     HideWait;
end;

procedure TGE4415S0.FormClose (Sender: TObject; var Action: TCloseAction);
begin
     StrDispose (pMsgTitle);
     Action := caFree;
     GE4415S0 := nil;
end;

procedure TGE4415S0.btnCloseClick (Sender: TObject);
begin
     Close;
end;

procedure TGE4415S0.btnSearchClick (Sender: TObject);
begin
     if (cboDept.Text = '') then
     begin
          MessageBox (Self.Handle, '부서코드를 입력하세요.', pMsgTitle, mb_IconInformation);
          cboDept.SetFocus;
          Exit;
     end;

     ShowWait (1);
     Application.ProcessMessages;

     with CDSetTot do
     begin
          Close;
          with SQL do
          begin
               Clear;
               ADD ('select                                                                       ');
               ADD ('	  A.TOUT_CLS || ''-'' || A.DEPT_CD || ''-'' || A.YR || ''-'' || convert(char, A.SEQ) TNum,');
               ADD ('	  A.TOUT_CLS,                                                        ');
               ADD ('	  A.DEPT_CD,                                                         ');
               ADD ('	  A.YR,                                                              ');
               ADD ('	  A.SEQ,                                                       ');
               ADD ('	  A.RECE_DEPT_CD,                                                    ');
               ADD ('	  A.TOUT_DTE,                                                        ');
               ADD ('	  A.ID,                                                              ');
               ADD ('	 A.MTR_CNT,                                                          ');
               ADD ('	  B.DEPT_NM                                                          ');
               ADD ('from                                                                         ');
               ADD ('	GEUSDOCT A, CCDEPART B                                               ');
               ADD ('where                                                                        ');
               ADD ('	B.DEPT_CD = A.DEPT_CD                                                ');
               ADD ('    and A.TOUT_CLS = ''D''                                                ');
               ADD ('    and A.DEPT_CD  = ''' + cboDept.Text + '''                                                ');
               ADD ('    and A.TOUT_DTE between ''' + FormatDateTime ('YYYY-MM-DD', DTP_F.Date) + ''' and ''' + FormatDateTime ('YYYY-MM-DD', DTP_T.Date) + '''                                 ');
          end;
          Open;
     end;

     HideWait;
end;

procedure TGE4415S0.cboDeptChange (Sender: TObject);
begin
     if (cboDept.Text = '') then
          exit;
     stxDept.Caption := GetDeptNM (cboDept.Text);

end;

procedure TGE4415S0.FormKeyDown (Sender: TObject; var Key: Word;
     Shift: TShiftState);
begin
     if (ActiveControl is TDBGrid) then
          Exit;
     if (Key = vk_Return) then
          SelectNext (ActiveControl, True, True);
end;

end.
