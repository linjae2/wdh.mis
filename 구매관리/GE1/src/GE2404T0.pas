//--------------------------------------------------------------------------------//
//  Form Id     : GE2404S0
//  Description : 구매요구관리 자본적 지출 승인서 출력
//  Remark      : 고정자산만 해당.(고정자산의 구매요구서출력) 계정과목은 GEMTCDIT에서 가져옴.
//  DATE        : 1999, 4, 7
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE2404T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
  Buttons, Mask;

type
  TGE2404S0 = class(TForm)
    Panel1: TPanel;
    bbt_Print: TBitBtn;
    bbt_Exit: TBitBtn;
    Bbt_Preview: TBitBtn;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label10: TLabel;
    StaticText1: TStaticText;
    ed_Yr: TEdit;
    ed_Seq: TEdit;
    Combx_MgtDept: TComboBox;
    stx_AdmDept: TStaticText;
    stx_ReqDte: TStaticText;
    stx_Sum: TStaticText;
    stx_MtrCnt: TStaticText;
    stx_BuyRsn: TStaticText;
    Bbt_Search: TBitBtn;
    rg_DeptCls: TRadioGroup;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure Bbt_PreviewClick(Sender: TObject);
    procedure Combx_MgtDeptClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Bbt_SearchClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE2404S0: TGE2404S0;

implementation

uses MAIN, GE2404B0, DBT1;

{$R *.DFM}

procedure TGE2404S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GE2404S0 := nil;
end;

procedure TGE2404S0.bbt_ExitClick(Sender: TObject);
begin
  Close;
end;

procedure TGE2404S0.Bbt_PreviewClick(Sender: TObject);
begin
   // 미리보기 버튼 클릭...
   if TBitBtn(Sender).Name = 'Bbt_Preview' then GE2404R0.QuickRep1.PreviewModal
                                           else GE2404R0.QuickRep1.Print;
   GE2404R0.Close;
end;

procedure TGE2404S0.Combx_MgtDeptClick(Sender: TObject);
begin
   with DM1 do begin
      CDSet_Eqal.Active   := False;
      CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := Combx_MgtDept.Text;
      CDSet_Eqal.Active   := True;

      stx_AdmDept.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;
   end;
end;

procedure TGE2404S0.FormCreate(Sender: TObject);
begin
  with DM1.CDSet_Dept do begin
     if not(Active) then Open;
     First;
     while not EOF do begin
        Combx_MgtDept.Items.Add(FieldbyName('DEPT_CD').AsString);
        Next;
     end;
  end;
end;

procedure TGE2404S0.Bbt_SearchClick(Sender: TObject);
begin
   GE2404R0 := TGE2404R0.Create(Application);
   stx_ReqDte.Caption := '';
   stx_Sum.Caption    := '0';
   stx_MtrCnt.Caption := '0';
   stx_BuyRsn.Caption := '';

   with GE2404R0 do
   begin
      CDSet_MgtDept.Active := False;
      case rg_DeptCls.ItemIndex of
       0 : begin
//             CDSet_MgtDept.ProviderName := 'EP_AdmDept'; // 운영부서
             with CDSet_MgtDept.SQL do begin
	             	Clear;
                ADD('select 	A.MTR_NM MTR_NM,                       ');
                ADD('		A.MTR_SZ MTR_SZ,               ');
                ADD('		A.UNT UNT,                     ');
                ADD('		C.ACCT_CD ACCT_CD,             ');
                ADD('		A.REQ_QTY REQ_QTY,     ');
                ADD('		A.BUY_REQ_MONY MONY1,  ');
                ADD('		B.MGT_DEPT RECE_DEPT_CD,       ');
                ADD('		B.DTE DTE,                     ');
                ADD('		B.TOT_MONY TOT_MONY,   ');
                ADD('		B.BUY_REQ_RSN BUY_REQ_RSN,     ');
                ADD('		B.MTR_CNT MTR_CNT,             ');
                ADD('		convert(float, 0) MAYB_PRC,            ');
                ADD('		convert(float, 0) MONY,                ');
                ADD('		convert(float, 0) AUTH_QTY             ');
                ADD('   from                                        ');
                ADD('	GEBRDEOT A, GEBRCMOT B, GEMTCDIT C     ');
                ADD('  Where A.BUY_CLS = B.BUY_CLS                  ');
                ADD('   And  A.DEPT_CD = B.DEPT_CD                  ');
                ADD('   And  A.YR      = B.YR                       ');
                ADD('   And  A.SEQ     = B.SEQ                      ');
                ADD('   AND  A.ASSET_CLS = C.ASSET_CLS              ');
                ADD('   AND  A.MTR_CD    = C.MTR_CD                 ');
                ADD('   AND  A.MTR_SUBCD = C.MTR_SUBCD              ');
                ADD('   And  C.BUY_REQ_YN   = ''Y''                   ');
                ADD('   And  A.ASSET_CLS = ''2'' /*고정자산*/         ');
                ADD('   And  A.BUY_CLS = ''K''                        ');
                ADD('   And  A.DEPT_CD = '''+Combx_MgtDept.Text+'''                 ');
                ADD('   And  A.YR      = '''+ed_Yr.Text+'''                      ');
                ADD('   And  A.SEQ     = convert(integer, '''+ed_Seq.Text+''')              ');
//               ParamByName('I_DEPT_CD').value := Combx_MgtDept.Text;
//               ParamByName('I_YR').value      := ed_Yr.Text;
//             ParamByName('I_SEQ').value     := StrtoInt(ed_Seq.Text);
             end;
           end;
       1 : begin
//             CDSet_MgtDept.ProviderName := 'EP_MgtDept'; // 요구부서
             with CDSet_MgtDept.SQL do begin
             	Clear;
              ADD(' select 	C.ACCT_CD ACCT_CD,           ');
              ADD('		A.DEPT_CD RECE_DEPT_CD,      ');
              ADD('		C.MTR_NM_KOR MTR_NM,         ');
              ADD('		C.SZ MTR_SZ,                 ');
              ADD('		C.UNT UNT,                   ');
              ADD('		A.REQ_QTY REQ_QTY,   ');
              ADD('		A.AUTH_QTY AUTH_QTY, ');
              ADD('		convert(float, A.MAYB_PRC) MAYB_PRC, ');
              ADD('		A.MONY MONY,         ');
              ADD('		convert(float, 0) MONY1,             ');
              ADD('		B.TOT_MONY TOT_MONY, ');
              ADD('		B.DTE DTE,                   ');
              ADD('		B.MTR_CNT MTR_CNT,           ');
              ADD('		B.BUY_REQ_RSN BUY_REQ_RSN    ');
              ADD('   from                                      ');
              ADD('	GEBRDEST A, GEBRCMST B, GEMTCDIT C   ');
              ADD('  Where A.BUY_CLS = B.BUY_CLS                ');
              ADD('   And  A.DEPT_CD = B.DEPT_CD                ');
              ADD('   And  A.YR      = B.YR                     ');
              ADD('   And  A.SEQ     = B.SEQ                    ');
              ADD('   AND  A.ASSET_CLS = C.ASSET_CLS            ');
              ADD('   AND  A.MTR_CD    = C.MTR_CD               ');
              ADD('   AND  A.MTR_SUBCD = C.MTR_SUBCD            ');
              ADD('   And  C.BUY_REQ_YN   = ''Y''                 ');
              ADD('   And  A.ASSET_CLS = ''2'' /*고정자산 */      ');
              ADD('   And  A.BUY_CLS = ''K''                      ');
              ADD('   And  A.DEPT_CD = '''+Combx_MgtDept.Text+'''                 ');
              ADD('   And  A.YR      = '''+ed_Yr.Text+'''                      ');
              ADD('   And  A.SEQ     = convert(integer, '''+ed_Seq.Text+''')              ');
//               ParamByName('I_DEPT_CD').value := Combx_MgtDept.Text;
//               ParamByName('I_YR').value      := ed_Yr.Text;
//               ParamByName('I_SEQ').value     := StrtoInt(ed_Seq.Text);
             end;
           end;
      end; // case ends...
      CDSet_MgtDept.Active := True;
      if CDSet_MgtDept.RecordCount < 1 then
      begin
        MessageDlg('출력할 자료가 없습니다.!!', mtInformation, [mbOK],0);
        exit;
      end;
      stx_ReqDte.Caption := CDSet_MgtDept.FieldByName('DTE').AsString;
      stx_Sum.Caption    := CDSet_MgtDept.FieldByName('TOT_MONY').AsString;
      stx_MtrCnt.Caption := CDSet_MgtDept.FieldByName('MTR_CNT').AsString;
      stx_BuyRsn.Caption := CDSet_MgtDept.FieldByName('BUY_REQ_RSN').AsString;
  end; // with ge2404ro




end;

end.
