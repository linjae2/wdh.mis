{==========================================================================
   화일이름 : GE4607T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 박 선 미
   화일설명 : 구매/재고 재고 출력관리 부서별 물품불출 명세
   수정이력 : 수정일자 : 1999.7.21
              수 정 자 : 박 선 미
              수정내역 :
 ==============================================================================}

unit GE4607T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms,Dialogs,
  StdCtrls, ComCtrls, Buttons, ExtCtrls, ShellAPI;

type
  TGE4607S0 = class(TForm)
    Panel1: TPanel;
    bbt_Close: TBitBtn;
    bbt_Print: TBitBtn;
    Bbt_Preview: TBitBtn;
    Panel7: TPanel;
    Label13: TLabel;
    Label11: TLabel;
    combx_MgtDept: TComboBox;
    DTP_F: TDateTimePicker;
    stx_MgtDeptNm: TStaticText;
    DTP_T: TDateTimePicker;
    Label1: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Edit3: TEdit;
    Edit4: TEdit;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    combx_acct_f: TComboBox;
    combx_acct_t: TComboBox;
    Label2: TLabel;
    RadioGroup1: TRadioGroup;
    Bbt_Excel: TBitBtn;
    CheckBox1: TCheckBox;
    Label9: TLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn1Click(Sender: TObject);
    procedure Bbt_PreviewClick(Sender: TObject);
    procedure combx_MgtDeptClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure combx_acct_fChange(Sender: TObject);
    procedure combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4607S0: TGE4607S0;

implementation

uses
GE4607B0, DBT1,GEFunc, DBT9, GEWait, DBT0;


{$R *.DFM}

procedure TGE4607S0.BitBtn1Click(Sender: TObject);
begin
   Close;
end;

procedure TGE4607S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action   := caFree;
   GE4607S0 := nil;
end;

procedure TGE4607S0.Bbt_PreviewClick(Sender: TObject);
begin
  ShowWait(1);
  Application.ProcessMessages;

  if (TBitBtn(Sender).Name = 'Bbt_Preview') or
     (TBitBtn(Sender).Name = 'bbt_Print') then
     CheckBox1.Checked := False;

  IF (EDIT3.TEXT <> '') AND (EDIT4.TEXT = '' ) THEN
     BEGIN
     EDIT4.TEXT := EDIT3.TEXT;
     END;


  GE4607R0 := TGE4607R0.Create(Application);
  with GE4607R0 do
  begin

    CDSet_OUT.Active := False;
    with CDSet_OUT.SQL do begin
      if CheckBox1.Checked  then
      begin
      ADD('SELECT                                                                           ');
      ADD('    MAX(B.RECE_DEPT_CD)        RECE_DEPT_CD,                                     ');
      ADD('	 	 A.ASSET_CLS                ASSET_CLS,                                        ');
      ADD('		 A.MTR_CD                   MTR_CD,                                           ');
      ADD('		 A.MTR_SUBCD                MTR_SUBCD,                                        ');
      ADD('		 C.MTR_NM_KOR               MTR_NM_KOR,                                       ');
      ADD('		 C.MTR_NM_ENG2              MTR_NM_ENG2,                                      ');
      ADD('	 	 C.SZ                       SZ,                                               ');
      ADD('		 C.UNT                      UNT,                                              ');
      ADD('		 C.ACCT_CD                  ACCT_CD,                                          ');
      ADD('    C.VENDOR_CD                VENDOR_CD,                                        ');
      ADD('		 F.VENDOR_NM                VENDOR_NM,                                        ');
      ADD('		 C.MAKER_CD                 MAKER_CD,                                         ');
      ADD('    E.MAKER_NM                 MAKER_NM,                                         ');
      ADD('    MAX(ISNULL(D.AVE_PRC,0.0)) AVE_PRC,                                          ');
      ADD('	   ISNULL(SUM(A.QTY),0.0)     QTY,                                              ');
      ADD('	   SUM(ROUND(A.QTY * D.AVE_PRC,0)) MONY                                         ');
      ADD(' FROM                                                                            ');
      ADD('	GEMDPODT A, GEMDPOCT B, GEMTCDIT C, GEMANCOT E, GEVNDIFT F , GEMAVPRT D         ');
      ADD(' WHERE A.TOUT_CLS   = B.TOUT_CLS                                                 ');
      ADD('  AND  A.DEPT_CD    = B.DEPT_CD                                                  ');
      ADD('  AND  A.YR         = B.YR                                                       ');
      ADD('  AND  A.SEQ        = B.SEQ                                                      ');
      ADD('  AND  A.ASSET_CLS  = C.ASSET_CLS                                                ');
      ADD('  AND  A.MTR_CD     = C.MTR_CD                                                   ');
      ADD('  AND  A.MTR_SUBCD  = C.MTR_SUBCD                                                ');
      ADD('  AND  D.ASSET_CLS  = C.ASSET_CLS                                                ');
      ADD('  AND  D.MTR_CD     = C.MTR_CD                                                   ');
      ADD('  AND  D.MTR_SUBCD  = C.MTR_SUBCD                                                ');
      ADD('  AND  D.OCC_DTE    = B.TOUT_DTE                                                 ');
      ADD('  AND  C.BUY_REQ_YN = ''Y''                                                      ');
      ADD('  AND  C.MAKER_CD   *= E.MAKER_CD                                                ');
      ADD('  AND  C.VENDOR_CD  *= F.VENDOR_CD                                               ');
      ADD('  AND  A.DEPT_CD    = '''+combx_MgtDept.Text+'''                                 ');
      ADD('  AND  B.RECE_DEPT_CD between isnull(rtrim('''+EDIT3.TEXT+'''),B.RECE_DEPT_CD)   ');
      ADD('                          and isnull(rtrim('''+EDIT4.TEXT+'''),B.RECE_DEPT_CD)	  ');
      ADD('  AND  C.ACCT_CD  between isnull(rtrim('''+combx_acct_f.TEXT+'''), C.ACCT_CD)    ');
      ADD('                      and isnull(rtrim('''+combx_acct_T.TEXT+'''), C.ACCT_CD)    ');
      ADD('  AND  B.TOUT_DTE between '''+FormatDateTime('YYYY-MM-', DTP_F.Date)+'''||''01'' ');
      ADD('                      and '''+FormatDateTime('YYYY-MM-', DTP_T.Date)+'''||''31'' ');
      ADD('GROUP BY A.ASSET_CLS, A.MTR_CD,A.MTR_SUBCD,                                      ');
      ADD('         C.MTR_NM_KOR, C.MTR_NM_ENG2, C.SZ, C.UNT, C.ACCT_CD,                    ');
      ADD('         C.VENDOR_CD, F.VENDOR_NM, C.MAKER_CD, E.MAKER_NM                        ');
      ADD('ORDER BY ACCT_CD, ASSET_CLS, MTR_CD, MTR_SUBCD                                   ');
      end
      else begin
      ADD('SELECT                                                                           ');
      ADD('    B.RECE_DEPT_CD             RECE_DEPT_CD,                                     ');
      ADD('	 	 A.ASSET_CLS                ASSET_CLS,                                        ');
      ADD('		 A.MTR_CD                   MTR_CD,                                           ');
      ADD('		 A.MTR_SUBCD                MTR_SUBCD,                                        ');
      ADD('		 C.MTR_NM_KOR               MTR_NM_KOR,                                       ');
      ADD('		 C.MTR_NM_ENG2              MTR_NM_ENG2,                                      ');
      ADD('	 	 C.SZ                       SZ,                                               ');
      ADD('		 C.UNT                      UNT,                                              ');
      ADD('		 C.ACCT_CD                  ACCT_CD,                                          ');
      ADD('    C.VENDOR_CD                VENDOR_CD,                                        ');
      ADD('		 F.VENDOR_NM                VENDOR_NM,                                        ');
      ADD('		 C.MAKER_CD                 MAKER_CD,                                         ');
      ADD('    E.MAKER_NM                 MAKER_NM,                                         ');
      ADD('    ISNULL(D.AVE_PRC,0.0)      AVE_PRC,                                          ');
      ADD('	   ISNULL(A.QTY,0.0)          QTY,                                              ');
      ADD('	   ROUND(A.QTY * D.AVE_PRC,0) MONY                                              ');
      ADD(' FROM                                                                            ');
      ADD('	GEMDPODT A, GEMDPOCT B, GEMTCDIT C, GEMANCOT E, GEVNDIFT F , GEMAVPRT D         ');
      ADD(' WHERE A.TOUT_CLS   = B.TOUT_CLS                                                 ');
      ADD('  AND  A.DEPT_CD    = B.DEPT_CD                                                  ');
      ADD('  AND  A.YR         = B.YR                                                       ');
      ADD('  AND  A.SEQ        = B.SEQ                                                      ');
      ADD('  AND  A.ASSET_CLS  = C.ASSET_CLS                                                ');
      ADD('  AND  A.MTR_CD     = C.MTR_CD                                                   ');
      ADD('  AND  A.MTR_SUBCD  = C.MTR_SUBCD                                                ');
      ADD('  AND  D.ASSET_CLS  = C.ASSET_CLS                                                ');
      ADD('  AND  D.MTR_CD     = C.MTR_CD                                                   ');
      ADD('  AND  D.MTR_SUBCD  = C.MTR_SUBCD                                                ');
      ADD('  AND  D.OCC_DTE    = B.TOUT_DTE                                                 ');
      ADD('  AND  C.BUY_REQ_YN = ''Y''                                                      ');
      ADD('  AND  C.MAKER_CD   *= E.MAKER_CD                                                ');
      ADD('  AND  C.VENDOR_CD  *= F.VENDOR_CD                                               ');
      ADD('  AND  A.DEPT_CD    = '''+combx_MgtDept.Text+'''                                 ');
      ADD('  AND  B.RECE_DEPT_CD between isnull(rtrim('''+EDIT3.TEXT+'''),B.RECE_DEPT_CD)   ');
      ADD('                          and isnull(rtrim('''+EDIT4.TEXT+'''),B.RECE_DEPT_CD)	  ');
      ADD('  AND  C.ACCT_CD  between isnull(rtrim('''+combx_acct_f.TEXT+'''), C.ACCT_CD)    ');
      ADD('                      and isnull(rtrim('''+combx_acct_T.TEXT+'''), C.ACCT_CD)    ');
      ADD('  AND  B.TOUT_DTE between '''+FormatDateTime('YYYY-MM-', DTP_F.Date)+'''||''01'' ');
      ADD('                      and '''+FormatDateTime('YYYY-MM-', DTP_T.Date)+'''||''31'' ');
      ADD('  ORDER BY RECE_DEPT_CD, ACCT_CD, ASSET_CLS, MTR_CD, MTR_SUBCD                   ');
      end;
    end;

    CDSet_OUT.Active := True;

  end;

  HideWait;
  if TBitBtn(Sender).Name = 'Bbt_Excel' then begin{ 엑셀저장버튼클릭시... }

    AddTitle(GE4607R0.CDSet_OUT);
    PutData(GE4607R0.CDSet_OUT,'물품 불출 명세');
    if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES
    then ShellExecute(handle, PChar('OPEN'), PChar('물품 불출 명세' + '.xls'),
                      '', '', SW_SHOW );

  end
  else if TBitBtn(Sender).Name = 'Bbt_Preview' then     // 미리보기 버튼 클릭...
     GE4607R0.QuickRep1.PreviewModal
  else
     GE4607R0.QuickRep1.Print;

   GE4607R0.Close;
end;



procedure TGE4607S0.combx_MgtDeptClick(Sender: TObject);
begin
  if combx_MgtDept.Text = '' then exit;

   with DM9 do
   begin
     CDSet_Eqal.Active := False;
     CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := combx_MgtDept.Text;
     CDSet_Eqal.Active := True;
     stx_MgtDeptNm.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;


   CDSet_ACC.Active := False;
   CDSet_ACC.Parameters.ParamByName('DEPTCD').value := combx_MgtDept.text;
   CDSet_ACC.active := True;


   with CDSet_ACC do
     begin
     //if not(Active) then Open;
     First;
     combx_acct_f.Clear;
     combx_acct_t.Clear;

     while not EOF do
     begin
      combx_acct_f.Items.Add(FieldbyName('acct_cd').AsString); // 계정과목코드
      combx_acct_t.Items.Add(FieldbyName('acct_cd').AsString); // 계정과목코드
      Next;
     end;
   end;

   end;
end;

procedure TGE4607S0.FormShow(Sender: TObject);
begin
  DTP_F.Date := date;
  DTP_T.Date := date;
end;

procedure TGE4607S0.FormCreate(Sender: TObject);
begin
  with DM9.CDSet_onlymgtdept do
  begin
    if not(Active) then Open;
    First;
    while not EOF do
    begin
      combx_MgtDept.Items.Add(FieldbyName('MGT_DEPT_CD').AsString); // 관리부서코드
      Next;
    end;
  end;

  combx_MgtDept.Text := s_DeptCD;
  combx_MgtDeptClick(sender);  
end;

procedure TGE4607S0.combx_acct_fChange(Sender: TObject);
begin
  combx_ACCT_T.TEXT := combx_ACCT_F.TEXT;
end;

procedure TGE4607S0.combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = VK_RETURN then combx_MgtDeptClick(Sender);
end;

end.
