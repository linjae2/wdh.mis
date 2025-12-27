unit GB9040T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, ExtCtrls, Buttons, Spin, Grids, UltraGrid;

type
  TGB9040S = class(TForm)
    gbx_1310B: TGroupBox;
    Label4: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label1: TLabel;
    cbx_Jobtype_Cd: TCheckBox;
    cbx_Nm: TCheckBox;
    cbx_Id: TCheckBox;
    pn_Seq1: TPanel;
    pn_Seq2: TPanel;
    pn_Seq3: TPanel;
    cbx_PosrkCd: TCheckBox;
    cbx_Cost_Unt_Cd: TCheckBox;
    pn_Seq4: TPanel;
    Panel1: TPanel;
    bbt_Exit: TBitBtn;
    bbt_Cancel: TBitBtn;
    bbt_Print: TBitBtn;
    bbt_Preview: TBitBtn;
    rg_Jobtype1: TRadioGroup;
    Label2: TLabel;
    sped_Year: TSpinEdit;
    StatusBar1: TStatusBar;
    Memo1: TMemo;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure cbx_Jobtype_CdClick(Sender: TObject);
    procedure bbt_CancelClick(Sender: TObject);
    procedure bbt_PreviewClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    Index_String : String;
    procedure CDDataSet_GB9040R_CDSet_Open_Procedure(PY_YR,JOBTYPE1_CD : String);
  public
    { Public declarations }
  end;

var
  GB9040S: TGB9040S;

implementation

uses GB9040B, GBDMT, mUtils, GASPLHT;

{$R *.DFM}

procedure TGB9040S.FormShow(Sender: TObject);
begin
  GBDMS.CDSet_Sysdate.Active := True;
  sped_Year.Text := GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').Value;
  GBDMS.CDSet_Sysdate.Active := False;
end;

procedure TGB9040S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB9040S := nil;
  Action := caFree;
end;

procedure TGB9040S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB9040S.Close;
end;

procedure TGB9040S.cbx_Jobtype_CdClick(Sender: TObject);
var
  SeqCaption, SeqName : String;  {출력순서를 받기위한 변수}
  i,j : Shortint;
  arr_Pn : Array[1..4, 1..2] of String; {출력순서를 저장하는 배열}
begin
  SeqCaption := (Sender as TCheckBox).Caption;
  SeqName    := (Sender as TCheckBox).Hint;
  arr_Pn[1,1]:=pn_Seq1.Caption;
  arr_Pn[1,2]:=pn_Seq1.Hint;
  arr_Pn[2,1]:=pn_Seq2.Caption;
  arr_Pn[2,2]:=pn_Seq2.Hint;
  arr_Pn[3,1]:=pn_Seq3.Caption;
  arr_Pn[3,2]:=pn_Seq3.Hint;
  arr_Pn[4,1]:=pn_Seq4.Caption;
  arr_Pn[4,2]:=pn_Seq4.Hint;

  if ( (Sender as TCheckBox).Checked ) then
  begin
    {선택된 출력순서를 배열에 저장}
    for i:=1 to 4 do
      if arr_Pn[i,1]='' then
      begin
        arr_Pn[i,1]:=SeqCaption;
        arr_Pn[i,2]:=SeqName;

        break;
      end;

      if i=5 then
        (Sender as TCheckBox).Checked := False;
  end
  else
  begin
    {선택 취소된 출력순서를 배열에서 제거 및 중간의 공백 제거(뒤의 순서를 앞으로 당김)}
    for i:=1 to 4 do
      if arr_Pn[i,1]=SeqCaption then
      begin
        for j:=i to 3 do
        begin
          arr_Pn[j,1]:=arr_Pn[j+1,1];
          arr_Pn[j,2]:=arr_Pn[j+1,2];
        end;

        arr_Pn[4,1]:='';
        arr_Pn[4,2]:='';

        break;
      end;
  end;

  pn_Seq1.Caption := arr_Pn[1,1];
  pn_Seq1.Hint    := arr_Pn[1,2];
  pn_Seq2.Caption := arr_Pn[2,1];
  pn_Seq2.Hint    := arr_Pn[2,2];
  pn_Seq3.Caption := arr_Pn[3,1];
  pn_Seq3.Hint    := arr_Pn[3,2];
  pn_Seq4.Caption := arr_Pn[4,1];
  pn_Seq4.Hint    := arr_Pn[4,2];
  Index_String := '';
  for i :=1 to 4 do
  begin
          if  (i < 4 ) and (arr_Pn[i + 1 ,2] <> '') then
               Index_String := Index_String + arr_Pn[i ,2] + ','
          else
               Index_String := Index_String + arr_Pn[i ,2];
  end;
end;

procedure TGB9040S.bbt_CancelClick(Sender: TObject);
begin
  cbx_Jobtype_Cd.Checked := False;  {대분직종 Clear}
  cbx_Jobtype_Cd.State   := cbUnchecked;
  cbx_PosrkCd.Checked     := False;  {직    급 Clear}
  cbx_PosrkCd.State       := cbUnchecked;
  cbx_Id.Checked          := False;  {개인번호 Clear}
  cbx_Id.State            := cbUnchecked;
  cbx_Nm.Checked          := False;  {성    명 Clear}
  cbx_Nm.State            := cbUnchecked;
  cbx_Cost_Unt_Cd.Checked := False;  {회계단위 Clear}
  cbx_Cost_Unt_Cd.State   := cbUnchecked;
  pn_Seq1.Caption := '';
  pn_Seq1.Hint    := '';
  pn_Seq2.Caption := '';
  pn_Seq2.Hint    := '';
  pn_Seq3.Caption := '';
  pn_Seq3.Hint    := '';
  pn_Seq4.Caption := '';
  pn_Seq4.Hint    := '';
end;

procedure TGB9040S.bbt_PreviewClick(Sender: TObject);
var
  s_job_kind : String;
begin
     case rg_Jobtype1.ItemIndex of {직종의 종류에 따라}
          0 : s_job_kind := '2' ; {직종구분을 전공의('2')로}
          1 : s_job_kind := '3' ; {직종구분을 교수직('3')로}
          else
              s_job_kind := ''; {직종구분을 null로}
     end;

     GB9040R := TGB9040R.Create(Application);
     GB9040R.QuickRep1.PreviewInitialState := wsMaximized;
     CDDataSet_GB9040R_CDSet_Open_Procedure(sped_Year.Text,s_job_kind);
     {출력순서를 지정함}
     //CDSet1.IndexFieldNames := pn_Seq1.Hint+pn_Seq2.Hint
     //                             + pn_Seq3.Hint+pn_Seq4.Hint
     //                             + 'PY_YM';
     if GB9040R.CDSet1.RecordCount < 1 then
     begin
          ShowMessage('자료가 없습니다.');
          GB9040R.Close;
          Exit;
     end;

     {system-date를 가져와서 레포트에 찍는 루틴}
     GBDMS.CDSet_Sysdate.Active := True;
     GB9040R.qrlb_Sysdate.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
     GB9040R.qrlb_YY.Caption := fnYYm(sped_Year.Text);
     GBDMS.CDSet_Sysdate.Active := False;

     {출력순서를 레포트에 보여주는 부분}
     GB9040R.qrlb_Sequence.Caption := pn_Seq1.Caption+'  '
                                    + pn_Seq2.Caption+'  '
                                    + pn_Seq3.Caption+'  '
                                    + pn_Seq4.Caption;

     if TBitBtn(Sender).Name = 'bbt_Preview' then     // 미리보기 버튼 클릭...
          GB9040R.QuickRep1.Preview
     else
          GB9040R.QuickRep1.Print;

     GB9040R.Close;
end;

{#+----------------------------------------------------------------------------+
#|      RPC Name        : gba_sel_GBMOSALT9040                                |
#|      Description     : 월별급여테이블을 조회한다.(GB9040B 에서 필요함)     |
#|      AUTHOR          :                                                     |
#|      Relational Table: GBMOSALT                                            |
#+----------------------------------------------------------------------------+}
procedure TGB9040S.CDDataSet_GB9040R_CDSet_Open_Procedure(PY_YR,JOBTYPE1_CD : String);
begin
     with GB9040R.CDSet1 do
     begin
          Try
               GASPLHS := TGASPLHS.Create(Application);
               GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
               GASPLHS.Show;
               GASPLHS.Refresh;
               Sql.Clear;
               Sql.Add('  SELECT       A.ID                    ID,            ');
               Sql.Add('               A.NM                    NM,            ');
               Sql.Add('               A.SSN                   SSN,           ');
               Sql.Add('               A.JOBTYPE_CD            JOBTYPE_CD,    ');
               Sql.Add('               C.CODNAME               JOBTYPE_NM,    ');
               Sql.Add('               A.JOBTYPE1_CD           JOBTYPE1_CD,   ');
               Sql.Add('               A.POSRK_CD              POSRK_CD,      ');
               Sql.Add('               A.NEW_PYSTEP            NEW_PYSTEP,    ');
               Sql.Add('               A.OLD_PYSTEP            OLD_PYSTEP,    ');
               Sql.Add('               A.CU_DUTY_CD            CU_DUTY_CD,    ');
               Sql.Add('               A.COST_UNT_CD           COST_UNT_CD,   ');
               Sql.Add('               A.IN_HOSPI_DT           IN_HOSPI_DT,   ');
               Sql.Add('               A.RET_DT                RET_DT,        ');
               Sql.Add('               A.SERIALNO              SERIALNO,      ');
               Sql.Add('               A.DEPT_NM               DEPT_NM,       ');
               Sql.Add('               B.PY_YM                 PY_YM,         ');
               Sql.Add('               B.PYMT_HUND             PYMT_HUND,     ');
               Sql.Add('               B.PYMT_BON              PYMT_BON,      ');
               Sql.Add('               B.DUTY_ALW              DUTY_ALW,      ');
               Sql.Add('               B.JOB_ALW               JOB_ALW,       ');
               Sql.Add('               B.TRT_ALW               TRT_ALW,       ');
               Sql.Add('               B.PRTRT_ALW             PRTRT_ALW,     ');
               Sql.Add('               B.TECH_ALW              TECH_ALW,      ');
               Sql.Add('               B.MNTR_ALW              MNTR_ALW,      ');
               Sql.Add('               B.SPEC_ALW              SPEC_ALW,      ');
               Sql.Add('               B.AUDT_ALW              AUDT_ALW,      ');
               Sql.Add('               B.SEC_ALW               SEC_ALW,       ');
               Sql.Add('               B.LDR_ALW               LDR_ALW,       ');
               Sql.Add('               B.FXMN_ALW              FXMN_ALW,      ');
               Sql.Add('               B.LTERM_ALW             LTERM_ALW,     ');
               Sql.Add('               B.LVSPRT_ALW            LVSPRT_ALW,    ');
               Sql.Add('               B.MEAL_SPRT_M           MEAL_SPRT_M,   ');
               Sql.Add('               B.TRAF_SPRT_M           TRAF_SPRT_M,   ');
               Sql.Add('               B.FAMLY_ALW             FAMLY_ALW,     ');
               Sql.Add('               B.DNGR_ALW              DNGR_ALW,      ');
               Sql.Add('               B.DWOO_ALW              DWOO_ALW,      ');
               Sql.Add('               B.OTH1_ALW              OTH1_ALW,      ');
               Sql.Add('               B.OTH2_ALW              OTH2_ALW,      ');
               Sql.Add('               B.OTH3_ALW              OTH3_ALW,      ');
               Sql.Add('               B.OTHER_PY1             OTHER_PY1,     ');
               Sql.Add('               B.OTHER_PY2             OTHER_PY2,     ');
               Sql.Add('               B.TEEN_FEE              TEEN_FEE,      ');
               Sql.Add('               B.UNIV_SPRT             UNIV_SPRT,     ');
               Sql.Add('               B.PRMT_ALW              PRMT_ALW,      ');
               Sql.Add('               B.HOLI_ALW              HOLI_ALW,      ');
               Sql.Add('               B.OT_ALW                OT_ALW,        ');
               Sql.Add('               B.NGT_ALW               NGT_ALW,       ');
               Sql.Add('               B.NNGT_ALW              NNGT_ALW,      ');
               Sql.Add('               B.PTM_PTMPY             PTM_PTMPY,     ');
               Sql.Add('               B.PTM_OTPY              PTM_OTPY,      ');
               Sql.Add('               B.BNS                   BNS,           ');
               Sql.Add('               B.SPC_BNS               SPC_BNS,       ');
               Sql.Add('               B.PTRAIN_MN             PTRAIN_MN,     ');
               Sql.Add('               B.ATT_ALW               ATT_ALW,       ');
               Sql.Add('               B.INCNTIV               INCNTIV,       ');
               Sql.Add('               B.NOREST_ALW            NOREST_ALW,    ');
               Sql.Add('               B.PY_GATAX              PY_GATAX,      ');
               Sql.Add('               B.PY_TAX_D              PY_TAX_D,      ');
               Sql.Add('               B.PY_FUND_MN            PY_FUND_MN,    ');
               Sql.Add('               B.PY_GATAX_C            PY_GATAX_C,    ');
               Sql.Add('               B.PY_RES_TAX            PY_RES_TAX,    ');
               Sql.Add('               B.BNS_GATAX             BNS_GATAX,     ');
               Sql.Add('               B.BNS_TAX_D             BNS_TAX_D,     ');
               Sql.Add('               B.BNS_FUND_MN           BNS_FUND_MN,   ');
               Sql.Add('               B.BNS_GATAX_C           BNS_GATAX_C,   ');
               Sql.Add('               B.BNS_RES_TAX           BNS_RES_TAX,   ');
               Sql.Add('               B.JAEH_SVG              JAEH_SVG,      ');
               Sql.Add('               B.WKER_SVG              WKER_SVG,      ');
               Sql.Add('               B.RURAL_TAX             RURAL_TAX,     ');
               Sql.Add('               B.EXEMPT                EXEMPT,        ');
               Sql.Add('               B.TEACH_MN              TEACH_MN,      ');
               Sql.Add('               B.TEACH_LND             TEACH_LND,     ');
               Sql.Add('               B.NPEN_MONY             NPEN_MONY,     ');
               Sql.Add('               B.CAREINS_MN            CAREINS_MN,    ');
               Sql.Add('               B.VILBNK_RPY            VILBNK_RPY,    ');
               Sql.Add('               B.UNFEE_DED             UNFEE_DED,     ');
               Sql.Add('               B.DON_DED               DON_DED,       ');
               Sql.Add('               B.LFUND_DED             LFUND_DED,     ');
               Sql.Add('               B.ASCN_DED              ASCN_DED,      ');
               Sql.Add('               B.HAMSU_DED             HAMSU_DED,     ');
               Sql.Add('               B.PARKI_DED             PARKI_DED,     ');
               Sql.Add('               B.BNKLN_DED             BNKLN_DED,     ');
               Sql.Add('               B.DONAT_MONY            DONAT_MONY,    ');
               Sql.Add('               B.OTH_TENNIS            OTH_TENNIS,    ');
               Sql.Add('               B.OTH_DR                OTH_DR,        ');
               Sql.Add('               B.OTH_INLAB             OTH_INLAB,     ');
               Sql.Add('               B.OTH_D_MN1             OTH_D_MN1,     ');
               Sql.Add('               B.OTH_D_MN2             OTH_D_MN2,     ');
               Sql.Add('               B.DEPOSIT               DEPOSIT,       ');
               Sql.Add('               B.BOOK_MAGA             BOOK_MAGA,     ');
               Sql.Add('               B.EMP_INS               EMP_INS,       ');
               Sql.Add('               B.INDI_INS              INDI_INS,      ');
               Sql.Add('               B.D_MONY_SUM            D_MONY_SUM,    ');
               Sql.Add('               B.PY_T_SUM              PY_T_SUM,      ');
               Sql.Add('               B.NETINCOM              NETINCOM,      ');
               Sql.Add('               B.CREDIT_FS             CREDIT_FS,     ');
               Sql.Add('               B.ONWTCH_MN             ONWTCH_MN,     ');
               Sql.Add('               B.TVAC_BON              TVAC_BON,      ');
               Sql.Add('               B.RSRCH_ALW             RSRCH_ALW,     ');
               Sql.Add('               B.NT_TEACH_S            NT_TEACH_S,    ');
               Sql.Add('               B.FX_EDU_S              FX_EDU_S,      ');
               Sql.Add('               B.TEXT_RSRCH            TEXT_RSRCH,    ');
               Sql.Add('               B.PROF_RSRCH            PROF_RSRCH,    ');
               Sql.Add('               B.PROF_DENBN            PROF_DENBN,    ');
               Sql.Add('               B.TVAC_WKALW            TVAC_WKALW,    ');
               Sql.Add('               B.SP_C_ALW              SP_C_ALW,      ');
               Sql.Add('               B.SP_P_ALW              SP_P_ALW,      ');
               Sql.Add('               B.SP_E_ALW              SP_E_ALW,      ');
               Sql.Add('               B.NORMAL_SAL            NORMAL_SAL     ');
               Sql.Add('  FROM    ( /*급여기본정보 TABLE에서 개인정보 가져오기*/ ');
               Sql.Add('          SELECT  A.ID                    ID,            ');
               Sql.Add('                  A.NM                    NM,            ');
               Sql.Add('                  A.SSN                   SSN,           ');
               Sql.Add('                  A.JOBTYPE_CD            JOBTYPE_CD,    ');
               Sql.Add('                  A.JOBTYPE1_CD           JOBTYPE1_CD,   ');
               Sql.Add('                  A.POSRK_CD              POSRK_CD,      ');
               Sql.Add('                  A.NEW_PYSTEP            NEW_PYSTEP,    ');
               Sql.Add('                  A.OLD_PYSTEP            OLD_PYSTEP,    ');
               Sql.Add('                  A.CU_DUTY_CD            CU_DUTY_CD,    ');
               Sql.Add('                  A.COST_UNT_CD           COST_UNT_CD,   ');
               Sql.Add('                  A.IN_HOSPI_DT           IN_HOSPI_DT,   ');
               Sql.Add('                  A.RET_DT                RET_DT,        ');
               Sql.Add('                  B.SERIALNO              SERIALNO,      ');
               Sql.Add('                  B.DEPT_NM               DEPT_NM        ');
               Sql.Add('          FROM  GBSALBCT A, CCDEPART B                   ');
               Sql.Add('          WHERE 1 = 1 ');
               if Trim(JOBTYPE1_CD) <> '' then
               Sql.Add('            AND A.JOBTYPE1_CD = ISNULL(' + '''' + Trim(JOBTYPE1_CD) + ''',A.JOBTYPE1_CD) ');
               Sql.Add('            AND   A.COST_UNT_CD *= B.DEPT_CD ) A,        ');
               Sql.Add('          ( /*월별급여 TABLE에서 금액 가져오기*/         ');
               Sql.Add('          SELECT  SUBSTRING(PY_DT,1,6)    PY_YM,         ');
               Sql.Add('                  ID                      ID,            ');
               Sql.Add('                  SUM(PYMT_HUND)          PYMT_HUND,     ');
               Sql.Add('                  SUM(PYMT_BON)           PYMT_BON,      ');
               Sql.Add('                  SUM(DUTY_ALW)           DUTY_ALW,      ');
               Sql.Add('                  SUM(JOB_ALW)            JOB_ALW,       ');
               Sql.Add('                  SUM(TRT_ALW)            TRT_ALW,       ');
               Sql.Add('                  SUM(PRTRT_ALW)          PRTRT_ALW,     ');
               Sql.Add('                  SUM(TECH_ALW)           TECH_ALW,      ');
               Sql.Add('                  SUM(MNTR_ALW)           MNTR_ALW,      ');
               Sql.Add('                  SUM(SPEC_ALW)           SPEC_ALW,      ');
               Sql.Add('                  SUM(AUDT_ALW)           AUDT_ALW,      ');
               Sql.Add('                  SUM(SEC_ALW)            SEC_ALW,       ');
               Sql.Add('                  SUM(LDR_ALW)            LDR_ALW,       ');
               Sql.Add('                  SUM(FXMN_ALW)           FXMN_ALW,      ');
               Sql.Add('                  SUM(LTERM_ALW)          LTERM_ALW,     ');
               Sql.Add('                  SUM(LVSPRT_ALW)         LVSPRT_ALW,    ');
               Sql.Add('                  SUM(MEAL_SPRT_M)        MEAL_SPRT_M,   ');
               Sql.Add('                  SUM(TRAF_SPRT_M)        TRAF_SPRT_M,   ');
               Sql.Add('                  SUM(FAMLY_ALW)          FAMLY_ALW,     ');
               Sql.Add('                  SUM(DNGR_ALW)           DNGR_ALW,      ');
               Sql.Add('                  SUM(DWOO_ALW)           DWOO_ALW,      ');
               Sql.Add('                  SUM(OTH1_ALW)           OTH1_ALW,      ');
               Sql.Add('                  SUM(OTH2_ALW)           OTH2_ALW,      ');
               Sql.Add('                  SUM(OTH3_ALW)           OTH3_ALW,      ');
               Sql.Add('                  SUM(OTHER_PY1)          OTHER_PY1,     ');
               Sql.Add('                  SUM(OTHER_PY2)          OTHER_PY2,     ');
               Sql.Add('                  SUM(TEEN_FEE)           TEEN_FEE,      ');
               Sql.Add('                  SUM(UNIV_SPRT)          UNIV_SPRT,     ');
               Sql.Add('                  SUM(PRMT_ALW)           PRMT_ALW,      ');
               Sql.Add('                  SUM(HOLI_ALW)           HOLI_ALW,      ');
               Sql.Add('                  SUM(OT_ALW)             OT_ALW,        ');
               Sql.Add('                  SUM(NGT_ALW)            NGT_ALW,       ');
               Sql.Add('                  SUM(NNGT_ALW)           NNGT_ALW,      ');
               Sql.Add('                  SUM(PTM_PTMPY)          PTM_PTMPY,     ');
               Sql.Add('                  SUM(PTM_OTPY)           PTM_OTPY,      ');
               Sql.Add('                  SUM(BNS)                BNS,           ');
               Sql.Add('                  SUM(SPC_BNS)            SPC_BNS,       ');
               Sql.Add('                  SUM(PTRAIN_MN)          PTRAIN_MN,     ');
               Sql.Add('                  SUM(ATT_ALW)            ATT_ALW,       ');
               Sql.Add('                  SUM(INCNTIV)            INCNTIV,       ');
               Sql.Add('                  SUM(NOREST_ALW)         NOREST_ALW,    ');
               Sql.Add('                  SUM(PY_GATAX)           PY_GATAX,      ');
               Sql.Add('                  SUM(PY_TAX_D)           PY_TAX_D,      ');
               Sql.Add('                  SUM(PY_FUND_MN)         PY_FUND_MN,    ');
               Sql.Add('                  SUM(PY_GATAX_C)         PY_GATAX_C,    ');
               Sql.Add('                  SUM(PY_RES_TAX)         PY_RES_TAX,    ');
               Sql.Add('                  SUM(BNS_GATAX)          BNS_GATAX,     ');
               Sql.Add('                  SUM(BNS_TAX_D)          BNS_TAX_D,     ');
               Sql.Add('                  SUM(BNS_FUND_MN)        BNS_FUND_MN,   ');
               Sql.Add('                  SUM(BNS_GATAX_C)        BNS_GATAX_C,   ');
               Sql.Add('                  SUM(BNS_RES_TAX)        BNS_RES_TAX,   ');
               Sql.Add('                  SUM(JAEH_SVG)           JAEH_SVG,      ');
               Sql.Add('                  SUM(WKER_SVG)           WKER_SVG,      ');
               Sql.Add('                  SUM(RURAL_TAX)          RURAL_TAX,     ');
               Sql.Add('                  SUM(EXEMPT)             EXEMPT,        ');
               Sql.Add('                  SUM(TEACH_MN)           TEACH_MN,      ');
               Sql.Add('                  SUM(TEACH_LND)          TEACH_LND,     ');
               Sql.Add('                  SUM(NPEN_MONY)          NPEN_MONY,     ');
               Sql.Add('                  SUM(CAREINS_MN)         CAREINS_MN,    ');
               Sql.Add('                  SUM(VILBNK_RPY)         VILBNK_RPY,    ');
               Sql.Add('                  SUM(UNFEE_DED)          UNFEE_DED,     ');
               Sql.Add('                  SUM(DON_DED)            DON_DED,       ');
               Sql.Add('                  SUM(LFUND_DED)          LFUND_DED,     ');
               Sql.Add('                  SUM(ASCN_DED)           ASCN_DED,      ');
               Sql.Add('                  SUM(HAMSU_DED)          HAMSU_DED,     ');
               Sql.Add('                  SUM(PARKI_DED)          PARKI_DED,     ');
               Sql.Add('                  SUM(BNKLN_DED)          BNKLN_DED,     ');
               Sql.Add('                  SUM(DONAT_MONY)         DONAT_MONY,    ');
               Sql.Add('                  SUM(OTH_TENNIS)         OTH_TENNIS,    ');
               Sql.Add('                  SUM(OTH_DR)             OTH_DR,        ');
               Sql.Add('                  SUM(OTH_INLAB)          OTH_INLAB,     ');
               Sql.Add('                  SUM(OTH_D_MN1)          OTH_D_MN1,     ');
               Sql.Add('                  SUM(OTH_D_MN2)          OTH_D_MN2,     ');
               Sql.Add('                  SUM(DEPOSIT)            DEPOSIT,       ');
               Sql.Add('                  SUM(BOOK_MAGA)          BOOK_MAGA,     ');
               Sql.Add('                  SUM(EMP_INS)            EMP_INS,       ');
               Sql.Add('                  SUM(INDI_INS)           INDI_INS,      ');
               Sql.Add('                  SUM(D_MONY_SUM)         D_MONY_SUM,    ');
               Sql.Add('                  SUM(PY_T_SUM)           PY_T_SUM,      ');
               Sql.Add('                  SUM(NETINCOM)           NETINCOM,      ');
               Sql.Add('                  SUM(CREDIT_FS)          CREDIT_FS,     ');
               Sql.Add('                  SUM(ONWTCH_MN)          ONWTCH_MN,     ');
               Sql.Add('                  SUM(TVAC_BON)           TVAC_BON,      ');
               Sql.Add('                  SUM(RSRCH_ALW)          RSRCH_ALW,     ');
               Sql.Add('                  SUM(NT_TEACH_S)         NT_TEACH_S,    ');
               Sql.Add('                  SUM(FX_EDU_S)           FX_EDU_S,      ');
               Sql.Add('                  SUM(TEXT_RSRCH)         TEXT_RSRCH,    ');
               Sql.Add('                  SUM(PROF_RSRCH)         PROF_RSRCH,    ');
               Sql.Add('                  SUM(PROF_DENBN)         PROF_DENBN,    ');
               Sql.Add('                  SUM(TVAC_WKALW)         TVAC_WKALW,    ');
               Sql.Add('                  SUM(SP_C_ALW)           SP_C_ALW,      ');
               Sql.Add('                  SUM(SP_P_ALW)           SP_P_ALW,      ');
               Sql.Add('                  SUM(SP_E_ALW)           SP_E_ALW,      ');
               Sql.Add('                  SUM(NORMAL_SAL)         NORMAL_SAL     ');
               Sql.Add('          FROM GBMOSALT                                  ');
               Sql.Add('          WHERE PY_DT  LIKE ' + '''' + Trim(PY_YR) + '%''          ');
               if Trim(JOBTYPE1_CD) <> '' then
               Sql.Add('          AND   JOBTYPE1_CD = ISNULL(' + '''' + Trim(JOBTYPE1_CD) + ''',JOBTYPE1_CD) ');
               Sql.Add('          GROUP BY SUBSTRING(PY_DT,1,6), ID) B, CCCODEST C      ');
               Sql.Add('  WHERE A.ID = B.ID                ');
               Sql.Add('    AND C.CODEGUBN   = ''005''     ');
               Sql.Add('    AND A.JOBTYPE_CD = C.CCD       ');
               if Index_String <> '' then
                    Sql.Add('  ORDER BY ' + Index_String )
               else
                    Sql.Add('  ORDER BY A.JOBTYPE_CD,A.ID' );
               Memo1.Text := '';
               Memo1.Text := Sql.Text;
               Open;
          finally
               GASPLHS.Hide;
               GASPLHS.Free;
          end;
     end;
end;


procedure TGB9040S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

end.
