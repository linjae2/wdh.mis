unit GB3200T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, Grids, DBGridEH, Buttons, ExtCtrls, Spin, ComCtrls, Db, ADODB,
  DBCtrls, Excels;

type
  TGB3200S = class(TForm)
    bbt_Exit: TBitBtn;
    bbt_Print: TBitBtn;
    Panel2: TPanel;
    bbt_Preview: TBitBtn;
    Label2: TLabel;
    Label3: TLabel;
    dtp_ymd_To: TDateTimePicker;
    Label9: TLabel;
    dtp_ymd_From: TDateTimePicker;
    cbx_CostNm: TComboBox;
    Label1: TLabel;
    cbx_JobNm: TComboBox;
    dblcbx_Jobtype: TDBLookupComboBox;
    rg_Jobtype1: TRadioGroup;
    DS_Jobtype: TDataSource;
    CDSet_Jobtype: TADOQuery;
    CDSet_List: TADOQuery;
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    rg_Print_Cls: TRadioGroup;
    GroupBox1: TGroupBox;
    Label4: TLabel;
    Label6: TLabel;
    dblcbx_Pycd: TDBLookupComboBox;
    dblcbx_Hospi_Cls: TDBLookupComboBox;
    BitBtn1: TBitBtn;
    CDSet1: TADOQuery;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1Lu_JobNm: TStringField;
    CDSet1JOBTYPE1_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1NEW_PYSTEP: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1Lu_CostNm: TStringField;
    CDSet1PYMT_HUND: TBCDField;
    CDSet1PYMT_BON: TBCDField;
    CDSet1DUTY_ALW: TBCDField;
    CDSet1JOB_ALW: TBCDField;
    CDSet1TRT_ALW: TBCDField;
    CDSet1PRTRT_ALW: TBCDField;
    CDSet1ONWTCH_MN: TBCDField;
    CDSet1BNS_TOT: TBCDField;
    CDSet1TECH_MNTR_TOT: TBCDField;
    CDSet1STAR_TOT: TBCDField;
    CDSet1LVSPRT_ALW: TBCDField;
    CDSet1LTERM_ALW: TBCDField;
    CDSet1MNTR_ALW: TBCDField;
    CDSet1JESU_TOT: TBCDField;
    CDSet1FAMLY_ALW: TBCDField;
    CDSet1DNGR_ALW: TBCDField;
    CDSet1HOLI_ALW: TBCDField;
    CDSet1OT_FXMN_TOT: TBCDField;
    CDSet1NGT_TOT: TBCDField;
    CDSet1PY_PEOPLE: TBCDField;
    CDSet1MEAL_SPRT_M: TBCDField;
    CDSet1TRAF_SPRT_M: TBCDField;
    CDSet1TEEN_UNIV_TOT: TBCDField;
    CDSet1PTRAIN_MN: TBCDField;
    CDSet1INCNTIV: TBCDField;
    CDSet1BOKRI_TOT: TBCDField;
    CDSet1TVAC_BON: TBCDField;
    CDSet1RSRCH_ALW: TBCDField;
    CDSet1NT_TEACH_S: TBCDField;
    CDSet1FX_EDU_S: TBCDField;
    CDSet1TEXT_RSRCH: TBCDField;
    CDSet1IMSANG_TOT: TBCDField;
    AdvExcel1: TAdvExcel;
    CDSet2: TADOQuery;
    CDSet2ID: TStringField;
    CDSet2NM: TStringField;
    CDSet2SSN: TStringField;
    CDSet2PYMT_HUND: TBCDField;
    CDSet2PYMT_BON: TBCDField;
    CDSet2DUTY_ALW: TBCDField;
    CDSet2JOB_ALW: TBCDField;
    CDSet2TRT_ALW: TBCDField;
    CDSet2PRTRT_ALW: TBCDField;
    CDSet2TECH_ALW: TBCDField;
    CDSet2MNTR_ALW: TBCDField;
    CDSet2SPEC_ALW: TBCDField;
    CDSet2AUDT_ALW: TBCDField;
    CDSet2SEC_ALW: TBCDField;
    CDSet2LDR_ALW: TBCDField;
    CDSet2FXMN_ALW: TBCDField;
    CDSet2LTERM_ALW: TBCDField;
    CDSet2LVSPRT_ALW: TBCDField;
    CDSet2MEAL_SPRT_M: TBCDField;
    CDSet2TRAF_SPRT_M: TBCDField;
    CDSet2FAMLY_ALW: TBCDField;
    CDSet2DNGR_ALW: TBCDField;
    CDSet2DWOO_ALW: TBCDField;
    CDSet2OTH1_ALW: TBCDField;
    CDSet2OTH2_ALW: TBCDField;
    CDSet2OTH3_ALW: TBCDField;
    CDSet2OTHER_PY1: TBCDField;
    CDSet2OTHER_PY2: TBCDField;
    CDSet2TEEN_FEE: TBCDField;
    CDSet2UNIV_SPRT: TBCDField;
    CDSet2PRMT_ALW: TBCDField;
    CDSet2HOLI_ALW: TBCDField;
    CDSet2OT_ALW: TBCDField;
    CDSet2NGT_ALW: TBCDField;
    CDSet2NNGT_ALW: TBCDField;
    CDSet2PTM_PTMPY: TBCDField;
    CDSet2PTM_OTPY: TBCDField;
    CDSet2COO_TRT_ALW: TBCDField;
    CDSet2BNS: TBCDField;
    CDSet2SPC_BNS: TBCDField;
    CDSet2PTRAIN_MN: TBCDField;
    CDSet2ATT_ALW: TBCDField;
    CDSet2INCNTIV: TBCDField;
    CDSet2NOREST_ALW: TBCDField;
    CDSet2PAY_GATAX: TBCDField;
    CDSet2PAY_RES_TAX: TBCDField;
    CDSet2JAEH_SVG: TBCDField;
    CDSet2WKER_SVG: TBCDField;
    CDSet2RURAL_TAX: TBCDField;
    CDSet2EXEMPT: TBCDField;
    CDSet2TEACH_MN: TBCDField;
    CDSet2TEACH_LND: TBCDField;
    CDSet2NPEN_MONY: TBCDField;
    CDSet2CAREINS_MN: TBCDField;
    CDSet2VILBNK_RPY: TBCDField;
    CDSet2UNFEE_DED: TBCDField;
    CDSet2DON_DED: TBCDField;
    CDSet2LFUND_DED: TBCDField;
    CDSet2ASCN_DED: TBCDField;
    CDSet2HAMSU_DED: TBCDField;
    CDSet2PARKI_DED: TBCDField;
    CDSet2BNKLN_DED: TBCDField;
    CDSet2DONAT_MONY: TBCDField;
    CDSet2OTH_TENNIS: TBCDField;
    CDSet2OTH_INLAB: TBCDField;
    CDSet2EMP_INS: TBCDField;
    CDSet2INDI_INS: TBCDField;
    CDSet2D_MONY_SUM: TBCDField;
    CDSet2PY_T_SUM: TBCDField;
    CDSet2NETINCOM: TBCDField;
    CDSet2CREDIT_FS: TBCDField;
    CDSet2ONWTCH_MN: TBCDField;
    CDSet2TVAC_BON: TBCDField;
    CDSet2RSRCH_ALW: TBCDField;
    CDSet2NT_TEACH_S: TBCDField;
    CDSet2FX_EDU_S: TBCDField;
    CDSet2TEXT_RSRCH: TBCDField;
    CDSet2PROF_RSRCH: TBCDField;
    CDSet2PROF_DENBN: TBCDField;
    CDSet2TVAC_WKALW: TBCDField;
    CDSet2SP_C_ALW: TBCDField;
    CDSet2SP_P_ALW: TBCDField;
    CDSet2SP_E_ALW: TBCDField;
    CDSet2NORMAL_SAL: TBCDField;
    CDSet2OTH_D_MN2: TBCDField;
    CDSet2OTH_D_MN1: TBCDField;
    CDSet2DEPOSIT: TBCDField;
    CDSet2OTH_DR: TBCDField;
    CDSet2NPEN_DCSN: TBCDField;
    CDSet2CON_TRT_ALW: TBCDField;
    CDSet2RETCOM_ALW: TBCDField;
    CDSet2RETCOM_D_MN: TBCDField;
    CDSet2EM_DANG_ALW: TBCDField;
    CDSet2IM_DANG_ALW: TBCDField;
    Memo1: TMemo;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure bbt_PrintClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure dblcbx_CostNmKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbx_CostNmKeyPress(Sender: TObject; var Key: Char);
    procedure cbx_JobNmKeyPress(Sender: TObject; var Key: Char);
    procedure rg_Jobtype1Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    st_DeptCd : TStringList;
    st_JobCd : TStringList;
  public
    { Public declarations }
  end;

var
  GB3200S: TGB3200S;

implementation

uses GB3200B, GBDMT, mUtils, GB3201B;

{$R *.DFM}

procedure TGB3200S.FormShow(Sender: TObject);
begin
  st_DeptCd := TStringList.Create;
  st_JobCd := TStringList.Create;

  GBDMS.CDSet_Py_Kind.Close;
  GBDMS.CDSet_Py_Kind.Open;
  GBDMS.CDSet101.Close;
  GBDMS.CDSet101.Open;

  With GBDMS.CDSet098 do
  begin
    Close;
    Open;
    First;
    While Not Eof do
    begin
       cbx_CostNm.Items.Add(FieldByName('CODNAME').AsString);
       st_DeptCd.Add(FieldByName('CCD').AsString);
       Next;
    end;
  end;
  cbx_CostNm.ItemIndex := -1;

  With GBDMS.CDSet005 do
  begin
    Close;
    Open;
    First;
    While Not Eof do
    begin
       cbx_JobNm.Items.Add(FieldByName('CODNAME').AsString);
       st_JobCd.Add(FieldByName('CCD').AsString);
       Next;
    end;
  end;
  cbx_JobNm.ItemIndex := -1;

  {GADMCOS의 직종 CDSet을 복사}
  CDSet_Jobtype.Clone(GBDMS.CDSet005);

  with GBDMS do
  begin
    CDSet_Sysdate.Active := True;
    dtp_ymd_To.Date := StrToDate(CDSet_Sysdate.FieldByName('SYS_Y').Value + '-' +
                                 CDSet_Sysdate.FieldByName('SYS_M').Value + '-' +
                                 CDSet_Sysdate.FieldByName('SYS_D').Value);
    dtp_ymd_From.Date := StrToDate(CDSet_Sysdate.FieldByName('SYS_Y').Value + '-' +
                                 CDSet_Sysdate.FieldByName('SYS_M').Value + '-' +
                                 CDSet_Sysdate.FieldByName('SYS_D').Value);
    CDSet_Sysdate.Active := False;
  end;

  dblcbx_Pycd.KeyValue := '1';
  dblcbx_Hospi_Cls.KeyValue := '1';

  cbx_CostNm.DropDownCount := 20;
  cbx_JobNm.DropDownCount  := 20;
end;

procedure TGB3200S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB3200S := nil;
  Action := caFree;
end;

procedure TGB3200S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB3200S.Close;
end;

procedure TGB3200S.bbt_PrintClick(Sender: TObject);
var
   s_Pydt_F :  String;  {출력조건 시작(급여지급)일자}
   s_PYdt_T :  String;
   s_Jobtype : String;
   s_Costunt : String;
   irec_gb   : String;
begin
  Screen.Cursor := crSQLWait;
  s_Pydt_F := FormatDateTime('yyyymmdd',dtp_ymd_To.date);
  s_pydt_T := FormatDateTime('yyyymmdd',dtp_ymd_From.date);

  irec_gb    := IntToStr(rg_Jobtype1.ItemIndex); { 처리직종 }

  if Length(cbx_JobNm.Text) > 0 then {직종에 값이 있으면}
  begin
    if cbx_JobNm.ItemIndex < 0 then {부서명만 입력한 경우}
    begin
      MessageDlg('직종명을 정확히 선택하십시요.',mtWarning,[mbOK],0);
      Screen.Cursor := crArrow;
      cbx_JobNm.SetFocus;
      Exit;
    end
    else
      s_Jobtype := st_JobCd[cbx_JobNm.ItemIndex];
  end
  else
    s_Jobtype := '';

  if Length(cbx_CostNm.Text) > 0 then {부서에 값이 있으면}
  begin
    if cbx_CostNm.ItemIndex < 0 then {부서명만 입력한 경우}
    begin
      MessageDlg('부서명을 정확히 선택하십시요.',mtWarning,[mbOK],0);
      Screen.Cursor := crArrow;
      cbx_CostNm.SetFocus;
      Exit;
    end
    else
      s_Costunt := st_DeptCd[cbx_CostNm.ItemIndex];
  end
  else
    s_Costunt := '';

  if rg_Print_Cls.ItemIndex = 0 Then
  begin
    GB3200R := TGB3200R.Create(Application);
    GB3200R.QuickRep1.PreviewInitialState :=  wsMaximized;
    with GB3200R do
    begin
      CDSet2.Active := False;
      CDSet2.Sql.Clear;
      CDSet2.Sql.Add('select                                                                                                  ');
      CDSet2.Sql.Add('        /*개인번호*/             A.ID                   ID,                                             ');
      CDSet2.Sql.Add('        /*직종코드*/             A.JOBTYPE_CD           JOBTYPE_CD,                                     ');
      CDSet2.Sql.Add('        /*성명*/                 A.NM                   NM,                                             ');
      CDSet2.Sql.Add('        /*주민등록번호*/         A.SSN                  SSN,                                            ');
      CDSet2.Sql.Add('        /*직종구분*/             A.JOBTYPE1_CD          JOBTYPE1_CD,                                    ');
      CDSet2.Sql.Add('        /*직급코드*/             A.POSRK_CD             POSRK_CD,                                       ');
      CDSet2.Sql.Add('        /*최신호봉*/             A.NEW_PYSTEP           NEW_PYSTEP,                                     ');
      CDSet2.Sql.Add('        /*책임회계단위코드*/     A.COST_UNT_CD  COST_UNT_CD,                                            ');

      CDSet2.Sql.ADD('              SUM(PYMT_HUND   )  PYMT_HUND    ,   ');                  //'본봉100%';
      CDSet2.Sql.ADD('              SUM(PYMT_BON    )  PYMT_BON     ,   ');                  //'본봉';
      CDSet2.Sql.ADD('              SUM(DUTY_ALW    )  DUTY_ALW     ,   ');                  //'직책수당';
      CDSet2.Sql.ADD('              SUM(JOB_ALW     )  JOB_ALW      ,   ');                  //'직무수당';
      CDSet2.Sql.ADD('              SUM(TRT_ALW     )  TRT_ALW      ,   ');                  //'진료수당';
      CDSet2.Sql.ADD('              SUM(PRTRT_ALW   )  PRTRT_ALW    ,   ');                  //'선택진료수당';
      CDSet2.Sql.ADD('              SUM(TECH_ALW    )  TECH_ALW     ,   ');                  //'기술수당';
      CDSet2.Sql.ADD('              SUM(MNTR_ALW    )  MNTR_ALW     ,   ');                  //'출납수당';
      CDSet2.Sql.ADD('              SUM(SPEC_ALW    )  SPEC_ALW     ,   ');                  //'별정수당';
      CDSet2.Sql.ADD('              SUM(AUDT_ALW    )  AUDT_ALW     ,   ');                  //'감사수당';
      CDSet2.Sql.ADD('              SUM(SEC_ALW     )  SEC_ALW      ,   ');                  //'비서수당';
      CDSet2.Sql.ADD('              SUM(LDR_ALW     )  LDR_ALW      ,   ');                  //'반장수당';
      CDSet2.Sql.ADD('              SUM(FXMN_ALW    )  FXMN_ALW     ,   ');                  //'정액수당';
      CDSet2.Sql.ADD('              SUM(LTERM_ALW   )  LTERM_ALW    ,   ');                  //'장기근속수당';
      CDSet2.Sql.ADD('              SUM(LVSPRT_ALW  )  LVSPRT_ALW   ,   ');                  //'가계보조수당';
      CDSet2.Sql.ADD('              SUM(MEAL_SPRT_M )  MEAL_SPRT_M  ,   ');                  //'급식보조비';
      CDSet2.Sql.ADD('              SUM(TRAF_SPRT_M )  TRAF_SPRT_M  ,   ');                  //'교통보조비';
      CDSet2.Sql.ADD('              SUM(FAMLY_ALW   )  FAMLY_ALW    ,   ');                  //'가족수당';
      CDSet2.Sql.ADD('              SUM(DNGR_ALW    )  DNGR_ALW     ,   ');                  //'위험수당';
      CDSet2.Sql.ADD('              SUM(DWOO_ALW    )  DWOO_ALW     ,   ');                  //'대우수당';
      CDSet2.Sql.ADD('              SUM(OTH1_ALW    )  OTH1_ALW     ,   ');                  //'대민업무지원비';
      CDSet2.Sql.ADD('              SUM(OTH2_ALW    )  OTH2_ALW     ,   ');                  //'보건수당';
      CDSet2.Sql.ADD('              SUM(OTH3_ALW    )  OTH3_ALW     ,   ');                  //'기타수당';
      CDSet2.Sql.ADD('              SUM(OTHER_PY1   )  OTHER_PY1    ,   ');                  //'감정수당';
      CDSet2.Sql.ADD('              SUM(OTHER_PY2   )  OTHER_PY2    ,   ');                  //'기타지급';
      CDSet2.Sql.ADD('              SUM(TEEN_FEE    )  TEEN_FEE     ,   ');                  //'중고학자금';
      CDSet2.Sql.ADD('              SUM(UNIV_SPRT   )  UNIV_SPRT    ,   ');                  //'대학학비보조';
      CDSet2.Sql.ADD('              SUM(PRMT_ALW    )  PRMT_ALW     ,   ');                  //'업무보조비';
      CDSet2.Sql.ADD('              SUM(HOLI_ALW    )  HOLI_ALW     ,   ');                  //'휴일근무수당';
      CDSet2.Sql.ADD('              SUM(OT_ALW      )  OT_ALW       ,   ');                  //'시간외수당';
      CDSet2.Sql.ADD('              SUM(NGT_ALW     )  NGT_ALW      ,   ');                  //'야간근무수당';
      CDSet2.Sql.ADD('              SUM(NNGT_ALW    )  NNGT_ALW     ,   ');                  //'통상야근수당';
      CDSet2.Sql.ADD('              SUM(PTM_PTMPY   )  PTM_PTMPY    ,   ');                  //'단시간시간급';
      CDSet2.Sql.ADD('              SUM(PTM_OTPY    )  PTM_OTPY     ,   ');                  //'단시간ＯＴ수당';
      CDSet2.Sql.ADD('              SUM(COO_TRT_ALW )  COO_TRT_ALW  ,   ');                  //'야간가산금';
      CDSet2.Sql.ADD('              SUM(BNS         )  BNS          ,   ');                  //'상여금';
      CDSet2.Sql.ADD('              SUM(SPC_BNS     )  SPC_BNS      ,   ');                  //'특별상여금';
      CDSet2.Sql.ADD('              SUM(PTRAIN_MN   )  PTRAIN_MN    ,   ');                  //'가계지원비';
      CDSet2.Sql.ADD('              SUM(ATT_ALW     )  ATT_ALW      ,   ');                  //'정근수당';
      CDSet2.Sql.ADD('              SUM(INCNTIV     )  INCNTIV      ,   ');                  //'성과급';
      CDSet2.Sql.ADD('              SUM(NOREST_ALW  )  NOREST_ALW   ,   ');                  //'연월차수당';
                                                                                //
                                                                                //
      CDSet2.Sql.ADD('              SUM(PY_GATAX_C + BNS_GATAX_C)  PAY_GATAX  ,  ');         //'갑근세징수액';
      CDSet2.Sql.ADD('              SUM(PY_RES_TAX + BNS_RES_TAX)  PAY_RES_TAX , ');         //'급여주민세';
      CDSet2.Sql.ADD('              SUM(JAEH_SVG    )   JAEH_SVG    ,   ');                  //'재형저축';
      CDSet2.Sql.ADD('              SUM(WKER_SVG    )   WKER_SVG    ,   ');                  //'근로자장기저축';
      CDSet2.Sql.ADD('              SUM(RURAL_TAX   )   RURAL_TAX   ,   ');                  //'농어촌특별세';
      CDSet2.Sql.ADD('              SUM(EXEMPT      )   EXEMPT      ,   ');                  //'비과세';
      CDSet2.Sql.ADD('              SUM(TEACH_MN    )   TEACH_MN    ,   ');                  //'교원공제금';
      CDSet2.Sql.ADD('              SUM(TEACH_LND   )   TEACH_LND   ,   ');                  //'교원공제대출';
      CDSet2.Sql.ADD('              SUM(NPEN_MONY   )   NPEN_MONY   ,   ');                  //'국민연금';
      CDSet2.Sql.ADD('              SUM(CAREINS_MN  )   CAREINS_MN  ,   ');                  //'의료보험료';
      CDSet2.Sql.ADD('              SUM(VILBNK_RPY  )   VILBNK_RPY  ,   ');                  //'마을금고상환';
      CDSet2.Sql.ADD('              SUM(UNFEE_DED   )   UNFEE_DED   ,   ');                  //'노조회비';
      CDSet2.Sql.ADD('              SUM(DON_DED     )   DON_DED     ,   ');                  //'기숙사비';
      CDSet2.Sql.ADD('              SUM(LFUND_DED   )   LFUND_DED   ,   ');                  //'장기발전기금';
      CDSet2.Sql.ADD('              SUM(ASCN_DED    )   ASCN_DED    ,   ');                  //'간호협회비';
      CDSet2.Sql.ADD('              SUM(HAMSU_DED   )   HAMSU_DED   ,   ');                  //'함수회비';
      CDSet2.Sql.ADD('              SUM(PARKI_DED   )   PARKI_DED   ,   ');                  //'주차요금';
      CDSet2.Sql.ADD('              SUM(BNKLN_DED   )   BNKLN_DED   ,   ');                  //'은행대출상환';
      CDSet2.Sql.ADD('              SUM(DONAT_MONY  )   DONAT_MONY  ,   ');                  //'기부금';
      CDSet2.Sql.ADD('              SUM(OTH_TENNIS  )   OTH_TENNIS  ,   ');                  //'의치과회비';
      CDSet2.Sql.ADD('              SUM(OTH_INLAB   )   OTH_INLAB   ,   ');                  //'정산예치금';
      CDSet2.Sql.ADD('              SUM(EMP_INS     )   EMP_INS     ,   ');                  //'고용보험';
      CDSet2.Sql.ADD('              SUM(INDI_INS    )   INDI_INS    ,   ');                  //'산재보험';
      CDSet2.Sql.ADD('              SUM(D_MONY_SUM  )   D_MONY_SUM  ,   ');                  //'공제액계';
      CDSet2.Sql.ADD('              SUM(PY_T_SUM    )   PY_T_SUM    ,   ');                  //'급여총액';
      CDSet2.Sql.ADD('              SUM(NETINCOM    )   NETINCOM    ,   ');                  //'실수령액';
      CDSet2.Sql.ADD('              SUM(CREDIT_FS   )   CREDIT_FS   ,   ');                  //'채권가압류';
      CDSet2.Sql.ADD('              SUM(ONWTCH_MN   )   ONWTCH_MN   ,   ');                  //'당직비';
      CDSet2.Sql.ADD('              SUM(TVAC_BON    )   TVAC_BON    ,   ');                  //'효도휴가비';
      CDSet2.Sql.ADD('              SUM(RSRCH_ALW   )   RSRCH_ALW   ,   ');                  //'연구보조비';
      CDSet2.Sql.ADD('              SUM(NT_TEACH_S  )   NT_TEACH_S  ,   ');                  //'국고교원보조';
      CDSet2.Sql.ADD('              SUM(FX_EDU_S    )   FX_EDU_S    ,   ');                  //'정액교육지원비';
      CDSet2.Sql.ADD('              SUM(TEXT_RSRCH  )   TEXT_RSRCH  ,   ');                  //'교재연구비';
      CDSet2.Sql.ADD('              SUM(PROF_RSRCH  )   PROF_RSRCH  ,   ');                  //'교수직연구비';
      CDSet2.Sql.ADD('              SUM(PROF_DENBN  )   PROF_DENBN  ,   ');                  //'교수직치과성과급';
      CDSet2.Sql.ADD('              SUM(TVAC_WKALW  )   TVAC_WKALW  ,   ');                  //'명절근무수당';
      CDSet2.Sql.ADD('              SUM(SP_C_ALW    )   SP_C_ALW    ,   ');                  //'별정직책수당';
      CDSet2.Sql.ADD('              SUM(SP_P_ALW    )   SP_P_ALW    ,   ');                  //'별정업무보조수당';
      CDSet2.Sql.ADD('              SUM(SP_E_ALW    )   SP_E_ALW    ,   ');                  //'별정전문직수당';
      CDSet2.Sql.ADD('              SUM(NORMAL_SAL  )   NORMAL_SAL  ,   ');                  //'통상임금';
      CDSet2.Sql.ADD('              SUM(OTH_D_MN2   )   OTH_D_MN2   ,   ');                  //'생휴공제';
      CDSet2.Sql.ADD('              SUM(OTH_D_MN1   )   OTH_D_MN1   ,   ');                  //'기타공제1';
      CDSet2.Sql.ADD('              SUM(DEPOSIT     )   DEPOSIT     ,   ');                  //'정산예치금';
      CDSet2.Sql.ADD('              SUM(OTH_DR      )   OTH_DR      ,   ');                  //'차액보전금';
      CDSet2.Sql.ADD('              SUM(NPEN_DCSN   )   NPEN_DCSN   ,   ');                  //'연차수당';
      CDSet2.Sql.ADD('              SUM(CON_TRT_ALW )   CON_TRT_ALW,    ');
      CDSet2.Sql.ADD('              SUM(RETCOM_ALW  )   RETCOM_ALW  ,   ');                  //'정산갑근';
      CDSet2.Sql.ADD('              SUM(RETCOM_D_MN )   RETCOM_D_MN ,   ');                  //'정산주민';
      CDSet2.Sql.ADD('              SUM(EM_DANG_ALW )   EM_DANG_ALW ,   ');                  //'1월갑근';
      CDSet2.Sql.ADD('              SUM(IM_DANG_ALW )   IM_DANG_ALW     ');                  //'1월주민';

      CDSet2.Sql.Add('  from GBMOSALT A                                                                                       ');
      CDSet2.Sql.Add(' where A.PY_DT  between  '''+s_Pydt_F+''' and '''+s_Pydt_T+'''                                            ');
      if dblcbx_Pycd.Text <> '' then
      CDSet2.Sql.Add('   and A.PY_CD   =  ISNULL(LTRIM(RTRIM('''+dblcbx_Pycd.KeyValue+''')), A.PY_CD )      ');
      if dblcbx_Hospi_Cls.Text <> '' then
      CDSet2.Sql.Add('   and A.HOSPI_CLS =  ISNULL(LTRIM(RTRIM('''+dblcbx_Hospi_Cls.KeyValue+''')), A.HOSPI_CLS )   ');
      if s_Costunt <> '' then
      CDSet2.Sql.Add('   and A.COST_UNT_CD = ISNULL(LTRIM(RTRIM('''+s_Costunt+''')), A.COST_UNT_CD)     ');
      if dblcbx_Jobtype.Text <> '' then
      CDSet2.Sql.Add('   and A.JOBTYPE_CD = ISNULL(LTRIM(RTRIM('''+dblcbx_Jobtype.KeyValue+''')), A.JOBTYPE_CD) ');
      if irec_gb <> '0' then
      CDSet2.Sql.Add('   and A.JOBTYPE1_CD = ISNULL(LTRIM(RTRIM('''+Trim(irec_gb)+''')), A.JOBTYPE1_CD) ');
      CDSet2.Sql.Add('GROUP BY A.ID,A.JOBTYPE_CD,A.NM ,A.SSN,A.JOBTYPE1_CD,A.COST_UNT_CD  ');
      CDSet2.Sql.Add('order by COST_UNT_CD,ID                         ');
      Memo1.Text := CDSet2.Sql.Text;
      CDSet2.Active := True;

      if CDSet2.RecordCount < 1 then
      begin
        ShowMessage('자료가 없습니다.');
        Screen.Cursor := crArrow;
        Exit;
      end;

    end;

    {system-date를 가져와서 레포트에 찍는 루틴}
    GBDMS.CDSet_Sysdate.Active := True;
    GB3200R.qrlb_Sysdate.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
    GB3200R.qrlb_Y_M_F.Caption := Copy(s_Pydt_F,1,4) + '년 ' + Copy(s_Pydt_F,5,2) + '월';
    GB3200R.qrlb_Y_M_T.Caption := Copy(s_Pydt_T,1,4) + '년 ' + Copy(s_Pydt_T,5,2) + '월';
    GBDMS.CDSet_Sysdate.Active := False;
    Screen.Cursor := crArrow;

    if TBitBtn(Sender).Name = 'bbt_Preview' then     // 미리보기 버튼 클릭...
      GB3200R.QuickRep1.Preview
    else
      GB3200R.QuickRep1.Print;

    GB3200R.Close;
  end
  else
  begin
    GB3201R := TGB3201R.Create(Application);
    GB3201R.QuickRep1.PreviewInitialState :=  wsMaximized;
    with GB3201R do
    begin
      CDSet2.Active := False;

      CDSet2.Sql.Clear;
      CDSet2.Sql.Add('select                                                                                                  ');
      CDSet2.Sql.Add('        /*개인번호*/             A.ID                   ID,                                             ');
      CDSet2.Sql.Add('        /*직종코드*/             A.JOBTYPE_CD           JOBTYPE_CD,                                     ');
      CDSet2.Sql.Add('        /*성명*/                 A.NM                   NM,                                             ');
      CDSet2.Sql.Add('        /*주민등록번호*/         A.SSN                  SSN,                                            ');
      CDSet2.Sql.Add('        /*직종구분*/             A.JOBTYPE1_CD          JOBTYPE1_CD,                                    ');
      CDSet2.Sql.Add('        /*직급코드*/             A.POSRK_CD             POSRK_CD,                                       ');
      CDSet2.Sql.Add('        /*최신호봉*/             A.NEW_PYSTEP           NEW_PYSTEP,                                     ');
      CDSet2.Sql.Add('        /*책임회계단위코드*/     A.COST_UNT_CD  COST_UNT_CD,                                            ');

      CDSet2.Sql.ADD('              (PYMT_HUND   )  PYMT_HUND    ,   ');                  //'본봉100%';
      CDSet2.Sql.ADD('              (PYMT_BON    )  PYMT_BON     ,   ');                  //'본봉';
      CDSet2.Sql.ADD('              (DUTY_ALW    )  DUTY_ALW     ,   ');                  //'직책수당';
      CDSet2.Sql.ADD('              (JOB_ALW     )  JOB_ALW      ,   ');                  //'직무수당';
      CDSet2.Sql.ADD('              (TRT_ALW     )  TRT_ALW      ,   ');                  //'진료수당';
      CDSet2.Sql.ADD('              (PRTRT_ALW   )  PRTRT_ALW    ,   ');                  //'선택진료수당';
      CDSet2.Sql.ADD('              (TECH_ALW    )  TECH_ALW     ,   ');                  //'기술수당';
      CDSet2.Sql.ADD('              (MNTR_ALW    )  MNTR_ALW     ,   ');                  //'출납수당';
      CDSet2.Sql.ADD('              (SPEC_ALW    )  SPEC_ALW     ,   ');                  //'별정수당';
      CDSet2.Sql.ADD('              (AUDT_ALW    )  AUDT_ALW     ,   ');                  //'감사수당';
      CDSet2.Sql.ADD('              (SEC_ALW     )  SEC_ALW      ,   ');                  //'비서수당';
      CDSet2.Sql.ADD('              (LDR_ALW     )  LDR_ALW      ,   ');                  //'반장수당';
      CDSet2.Sql.ADD('              (FXMN_ALW    )  FXMN_ALW     ,   ');                  //'정액수당';
      CDSet2.Sql.ADD('              (LTERM_ALW   )  LTERM_ALW    ,   ');                  //'장기근속수당';
      CDSet2.Sql.ADD('              (LVSPRT_ALW  )  LVSPRT_ALW   ,   ');                  //'가계보조수당';
      CDSet2.Sql.ADD('              (MEAL_SPRT_M )  MEAL_SPRT_M  ,   ');                  //'급식보조비';
      CDSet2.Sql.ADD('              (TRAF_SPRT_M )  TRAF_SPRT_M  ,   ');                  //'교통보조비';
      CDSet2.Sql.ADD('              (FAMLY_ALW   )  FAMLY_ALW    ,   ');                  //'가족수당';
      CDSet2.Sql.ADD('              (DNGR_ALW    )  DNGR_ALW     ,   ');                  //'위험수당';
      CDSet2.Sql.ADD('              (DWOO_ALW    )  DWOO_ALW     ,   ');                  //'대우수당';
      CDSet2.Sql.ADD('              (OTH1_ALW    )  OTH1_ALW     ,   ');                  //'대민업무지원비';
      CDSet2.Sql.ADD('              (OTH2_ALW    )  OTH2_ALW     ,   ');                  //'보건수당';
      CDSet2.Sql.ADD('              (OTH3_ALW    )  OTH3_ALW     ,   ');                  //'기타수당';
      CDSet2.Sql.ADD('              (OTHER_PY1   )  OTHER_PY1    ,   ');                  //'감정수당';
      CDSet2.Sql.ADD('              (OTHER_PY2   )  OTHER_PY2    ,   ');                  //'기타지급';
      CDSet2.Sql.ADD('              (TEEN_FEE    )  TEEN_FEE     ,   ');                  //'중고학자금';
      CDSet2.Sql.ADD('              (UNIV_SPRT   )  UNIV_SPRT    ,   ');                  //'대학학비보조';
      CDSet2.Sql.ADD('              (PRMT_ALW    )  PRMT_ALW     ,   ');                  //'업무보조비';
      CDSet2.Sql.ADD('              (HOLI_ALW    )  HOLI_ALW     ,   ');                  //'휴일근무수당';
      CDSet2.Sql.ADD('              (OT_ALW      )  OT_ALW       ,   ');                  //'시간외수당';
      CDSet2.Sql.ADD('              (NGT_ALW     )  NGT_ALW      ,   ');                  //'야간근무수당';
      CDSet2.Sql.ADD('              (NNGT_ALW    )  NNGT_ALW     ,   ');                  //'통상야근수당';
      CDSet2.Sql.ADD('              (PTM_PTMPY   )  PTM_PTMPY    ,   ');                  //'단시간시간급';
      CDSet2.Sql.ADD('              (PTM_OTPY    )  PTM_OTPY     ,   ');                  //'단시간ＯＴ수당';
      CDSet2.Sql.ADD('              (COO_TRT_ALW )  COO_TRT_ALW  ,   ');                  //'야간가산금';
      CDSet2.Sql.ADD('              (BNS         )  BNS          ,   ');                  //'상여금';
      CDSet2.Sql.ADD('              (SPC_BNS     )  SPC_BNS      ,   ');                  //'특별상여금';
      CDSet2.Sql.ADD('              (PTRAIN_MN   )  PTRAIN_MN    ,   ');                  //'가계지원비';
      CDSet2.Sql.ADD('              (ATT_ALW     )  ATT_ALW      ,   ');                  //'정근수당';
      CDSet2.Sql.ADD('              (INCNTIV     )  INCNTIV      ,   ');                  //'성과급';
      CDSet2.Sql.ADD('              (NOREST_ALW  )  NOREST_ALW   ,   ');                  //'연월차수당';
                                                                                //
                                                                                //
      CDSet2.Sql.ADD('              (PY_GATAX_C + BNS_GATAX_C)  PAY_GATAX  ,  ');         //'갑근세징수액';
      CDSet2.Sql.ADD('              (PY_RES_TAX + BNS_RES_TAX)  PAY_RES_TAX , ');         //'급여주민세';
      CDSet2.Sql.ADD('              (JAEH_SVG    )   JAEH_SVG    ,   ');                  //'재형저축';
      CDSet2.Sql.ADD('              (WKER_SVG    )   WKER_SVG    ,   ');                  //'근로자장기저축';
      CDSet2.Sql.ADD('              (RURAL_TAX   )   RURAL_TAX   ,   ');                  //'농어촌특별세';
      CDSet2.Sql.ADD('              (EXEMPT      )   EXEMPT      ,   ');                  //'비과세';
      CDSet2.Sql.ADD('              (TEACH_MN    )   TEACH_MN    ,   ');                  //'교원공제금';
      CDSet2.Sql.ADD('              (TEACH_LND   )   TEACH_LND   ,   ');                  //'교원공제대출';
      CDSet2.Sql.ADD('              (NPEN_MONY   )   NPEN_MONY   ,   ');                  //'국민연금';
      CDSet2.Sql.ADD('              (CAREINS_MN  )   CAREINS_MN  ,   ');                  //'의료보험료';
      CDSet2.Sql.ADD('              (VILBNK_RPY  )   VILBNK_RPY  ,   ');                  //'마을금고상환';
      CDSet2.Sql.ADD('              (UNFEE_DED   )   UNFEE_DED   ,   ');                  //'노조회비';
      CDSet2.Sql.ADD('              (DON_DED     )   DON_DED     ,   ');                  //'기숙사비';
      CDSet2.Sql.ADD('              (LFUND_DED   )   LFUND_DED   ,   ');                  //'장기발전기금';
      CDSet2.Sql.ADD('              (ASCN_DED    )   ASCN_DED    ,   ');                  //'간호협회비';
      CDSet2.Sql.ADD('              (HAMSU_DED   )   HAMSU_DED   ,   ');                  //'함수회비';
      CDSet2.Sql.ADD('              (PARKI_DED   )   PARKI_DED   ,   ');                  //'주차요금';
      CDSet2.Sql.ADD('              (BNKLN_DED   )   BNKLN_DED   ,   ');                  //'은행대출상환';
      CDSet2.Sql.ADD('              (DONAT_MONY  )   DONAT_MONY  ,   ');                  //'기부금';
      CDSet2.Sql.ADD('              (OTH_TENNIS  )   OTH_TENNIS  ,   ');                  //'의치과회비';
      CDSet2.Sql.ADD('              (OTH_INLAB   )   OTH_INLAB   ,   ');                  //'정산예치금';
      CDSet2.Sql.ADD('              (EMP_INS     )   EMP_INS     ,   ');                  //'고용보험';
      CDSet2.Sql.ADD('              (INDI_INS    )   INDI_INS    ,   ');                  //'산재보험';
      CDSet2.Sql.ADD('              (D_MONY_SUM  )   D_MONY_SUM  ,   ');                  //'공제액계';
      CDSet2.Sql.ADD('              (PY_T_SUM    )   PY_T_SUM    ,   ');                  //'급여총액';
      CDSet2.Sql.ADD('              (NETINCOM    )   NETINCOM    ,   ');                  //'실수령액';
      CDSet2.Sql.ADD('              (CREDIT_FS   )   CREDIT_FS   ,   ');                  //'채권가압류';
      CDSet2.Sql.ADD('              (ONWTCH_MN   )   ONWTCH_MN   ,   ');                  //'당직비';
      CDSet2.Sql.ADD('              (TVAC_BON    )   TVAC_BON    ,   ');                  //'효도휴가비';
      CDSet2.Sql.ADD('              (RSRCH_ALW   )   RSRCH_ALW   ,   ');                  //'연구보조비';
      CDSet2.Sql.ADD('              (NT_TEACH_S  )   NT_TEACH_S  ,   ');                  //'국고교원보조';
      CDSet2.Sql.ADD('              (FX_EDU_S    )   FX_EDU_S    ,   ');                  //'정액교육지원비';
      CDSet2.Sql.ADD('              (TEXT_RSRCH  )   TEXT_RSRCH  ,   ');                  //'교재연구비';
      CDSet2.Sql.ADD('              (PROF_RSRCH  )   PROF_RSRCH  ,   ');                  //'교수직연구비';
      CDSet2.Sql.ADD('              (PROF_DENBN  )   PROF_DENBN  ,   ');                  //'교수직치과성과급';
      CDSet2.Sql.ADD('              (TVAC_WKALW  )   TVAC_WKALW  ,   ');                  //'명절근무수당';
      CDSet2.Sql.ADD('              (SP_C_ALW    )   SP_C_ALW    ,   ');                  //'별정직책수당';
      CDSet2.Sql.ADD('              (SP_P_ALW    )   SP_P_ALW    ,   ');                  //'별정업무보조수당';
      CDSet2.Sql.ADD('              (SP_E_ALW    )   SP_E_ALW    ,   ');                  //'별정전문직수당';
      CDSet2.Sql.ADD('              (NORMAL_SAL  )   NORMAL_SAL  ,   ');                  //'통상임금';
      CDSet2.Sql.ADD('              (OTH_D_MN2   )   OTH_D_MN2   ,   ');                  //'생휴공제';
      CDSet2.Sql.ADD('              (OTH_D_MN1   )   OTH_D_MN1   ,   ');                  //'기타공제1';
      CDSet2.Sql.ADD('              (DEPOSIT     )   DEPOSIT     ,   ');                  //'정산예치금';
      CDSet2.Sql.ADD('              (OTH_DR      )   OTH_DR      ,   ');                  //'차액보전금';
      CDSet2.Sql.ADD('              (NPEN_DCSN   )   NPEN_DCSN   ,   ');                  //'연차수당';
      CDSet2.Sql.ADD('              (CON_TRT_ALW )   CON_TRT_ALW,    ');
      CDSet2.Sql.ADD('              (RETCOM_ALW  )   RETCOM_ALW  ,   ');                  //'정산갑근';
      CDSet2.Sql.ADD('              (RETCOM_D_MN )   RETCOM_D_MN ,   ');                  //'정산주민';
      CDSet2.Sql.ADD('              (EM_DANG_ALW )   EM_DANG_ALW ,   ');                  //'1월갑근';
      CDSet2.Sql.ADD('              (IM_DANG_ALW )   IM_DANG_ALW     ');                  //'1월주민';
      CDSet2.Sql.Add('  from GBMOSALT A, CCCODEST B                                                                             ');
      CDSet2.Sql.Add(' where A.PY_DT  between  '''+s_Pydt_F+''' and '''+s_Pydt_T+'''                                              ');
      if dblcbx_Pycd.Text <> '' then
      CDSet2.Sql.Add('   and A.PY_CD   =  ISNULL(LTRIM(RTRIM('''+dblcbx_Pycd.KeyValue+''')), A.PY_CD )                                        ');
      if dblcbx_Hospi_Cls.Text <> '' then
      CDSet2.Sql.Add('   and A.HOSPI_CLS =  ISNULL(LTRIM(RTRIM('''+dblcbx_Hospi_Cls.KeyValue+''')), A.HOSPI_CLS )                              ');
      if s_Costunt <> '' then
      CDSet2.Sql.Add('   and A.COST_UNT_CD = ISNULL(LTRIM(RTRIM('''+s_Costunt+''')), A.COST_UNT_CD)                          ');
      CDSet2.Sql.Add('   AND B.CODEGUBN = ''005'' AND A.JOBTYPE_CD = B.CCD                                                        ');
      if dblcbx_Jobtype.Text <> '' then
      CDSet2.Sql.Add('   and A.JOBTYPE_CD = ISNULL(LTRIM(RTRIM('''+dblcbx_Jobtype.KeyValue+''')), A.JOBTYPE_CD)                             ');
      CDSet2.Sql.Add(' group by  A.COST_UNT_CD, A.JOBTYPE_CD, B.CODNAME                                                         ');
      CDSet2.Sql.Add(' order by COST_UNT_CD                                                                                               ');
      CDSet2.Active := True;

      if CDSet2.RecordCount < 1 then
      begin
        ShowMessage('자료가 없습니다.');
        Screen.Cursor := crArrow;
        Exit;
      end;

    end;

    {system-date를 가져와서 레포트에 찍는 루틴}
    GBDMS.CDSet_Sysdate.Active := True;
    GB3201R.qrlb_Sysdate.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
    GB3201R.qrlb_Y_M_F.Caption := Copy(s_Pydt_F,1,4) + '년 ' + Copy(s_Pydt_F,5,2) + '월';
    GB3201R.qrlb_Y_M_T.Caption := Copy(s_Pydt_T,1,4) + '년 ' + Copy(s_Pydt_T,5,2) + '월';
    GBDMS.CDSet_Sysdate.Active := False;
    Screen.Cursor := crArrow;

    if TBitBtn(Sender).Name = 'bbt_Preview' then     // 미리보기 버튼 클릭...
      GB3201R.QuickRep1.Preview
    else
      GB3201R.QuickRep1.Print;

    GB3201R.Close;
  end;
end;

procedure TGB3200S.dblcbx_CostNmKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
(*
  if Key = vk_delete then
  begin
    dblcbx_CostNm.KeyValue := '';
  end;
*)
end;

procedure TGB3200S.cbx_CostNmKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      if Length(Trim(cbx_CostNm.Text)) = 0 then
         Exit;

      if cbx_CostNm.DroppedDown then
      begin
        cbx_CostNm.DroppedDown := False;
        dtp_ymd_To.SetFocus;
//        bbt_QueryClick(Sender);
      end
      else
      begin
        cbx_CostNm.DroppedDown := True;
        Key := #0 ;
      end;
   end;
end;

procedure TGB3200S.cbx_JobNmKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      if Length(Trim(cbx_JobNm.Text)) = 0 then
         Exit;

      if cbx_JobNm.DroppedDown then
      begin
        cbx_JobNm.DroppedDown := False;
        dtp_ymd_To.SetFocus;
//        bbt_QueryClick(Sender);
      end
      else
      begin
        cbx_JobNm.DroppedDown := True;
        Key := #0 ;
      end;
   end;
end;

procedure TGB3200S.rg_Jobtype1Click(Sender: TObject);
var
  sFilter : String;
begin
  if rg_Jobtype1.ItemIndex = 0 Then
  begin
    {'전체'를 선택하면 지급코드, 지급병원, 조회구분을 초기화 시킴}
    dblcbx_Pycd.KeyValue := '';
    dblcbx_Hospi_Cls.KeyValue := '';
  end;

  dblcbx_Jobtype.KeyValue := '';
  case rg_Jobtype1.ItemIndex of
    0 : sFilter := '';
    1 : sFilter :=
                   'CCD <> ''14'' and CCD <> ''15'' and ' +
                   'CCD <> ''16'' and CCD <> ''46'' and ' +
                   'CCD <> ''92'' and CCD <> ''95'' and ' +
                   'CCD <> ''96'' and CCD <> ''97'' and ' +
                   'CCD <> ''10'' and CCD <> ''11'' and ' +
                   'CCD <> ''12'' and CCD <> ''13'' and ' +
                   'CCD <> ''20'' and CCD <> ''21'' and ' +
                   'CCD <> ''22'' and CCD <> ''23'' and ' +
                   'CCD <> ''80'' and CCD <> ''45'' and ' +
                   'CCD <> ''61'' and CCD <> ''62'' and ' +
                   'CCD <> ''63''';
{
    1 : sFilter := 'Not ('+
                   'CCD = ''14'' or CCD = ''15'' or ' +
                   'CCD = ''16'' or CCD = ''46'' or ' +
                   'CCD = ''92'' or CCD = ''95'' or ' +
                   'CCD = ''96'' or CCD = ''97'' or ' +
                   'CCD = ''10'' or CCD = ''11'' or ' +
                   'CCD = ''12'' or CCD = ''13'' or ' +
                   'CCD = ''20'' or CCD = ''21'' or ' +
                   'CCD = ''22'' or CCD = ''23'' or ' +
                   'CCD = ''80'' or CCD = ''45'' or ' +
                   'CCD = ''61'' or CCD = ''62'' or ' +
                   'CCD = ''63'')';
}
    2 : sFilter := 'CCD = ''14'' or CCD = ''15'' or ' +
                   'CCD = ''16'' or CCD = ''46'' or ' +
                   'CCD = ''92'' or CCD = ''95'' or ' +
                   'CCD = ''96'' or CCD = ''97''';
    3 : sFilter := 'CCD = ''10'' or CCD = ''11'' or ' +
                   'CCD = ''12'' or CCD = ''13'' or ' +
                   'CCD = ''20'' or CCD = ''21'' or ' +
                   'CCD = ''22'' or CCD = ''23'' or ' +
                   'CCD = ''80'' or CCD = ''45''';
    4 : sFilter := 'CCD = ''61'' or CCD = ''62'' or ' +
                   'CCD = ''63''';

  end;

  {GADMCOS의 직종 CDSet을 복사}
  CDSet_Jobtype.Clone(GBDMS.CDSet005);
  CDSet_Jobtype.Filter   := sFilter;
  CDSet_Jobtype.Filtered := True;
end;

procedure TGB3200S.BitBtn1Click(Sender: TObject);
var       s_Pydt_F :  String;  {출력조건 시작(급여지급)일자}
          s_PYdt_T :  String;
   s_Jobtype,irec_gb : String;
   s_Costunt : String;
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
begin
  Screen.Cursor := crSQLWait;
  s_Pydt_F := FormatDateTime('yyyymmdd',dtp_ymd_To.date);
  s_pydt_T := FormatDateTime('yyyymmdd',dtp_ymd_From.date);
  irec_gb    := IntToStr(rg_Jobtype1.ItemIndex); { 처리직종 }

  if Length(cbx_JobNm.Text) > 0 then {직종에 값이 있으면}
  begin
    if cbx_JobNm.ItemIndex < 0 then {부서명만 입력한 경우}
    begin
      MessageDlg('직종명을 정확히 선택하십시요.',mtWarning,[mbOK],0);
      Screen.Cursor := crArrow;
      cbx_JobNm.SetFocus;
      Exit;
    end
    else
      s_Jobtype := st_JobCd[cbx_JobNm.ItemIndex];
  end
  else
    s_Jobtype := '';

  if Length(cbx_CostNm.Text) > 0 then {부서에 값이 있으면}
  begin
    if cbx_CostNm.ItemIndex < 0 then {부서명만 입력한 경우}
    begin
      MessageDlg('부서명을 정확히 선택하십시요.',mtWarning,[mbOK],0);
      Screen.Cursor := crArrow;
      cbx_CostNm.SetFocus;
      Exit;
    end
    else
      s_Costunt := st_DeptCd[cbx_CostNm.ItemIndex];
  end
  else
    s_Costunt := '';

  if rg_Print_Cls.ItemIndex = 0 Then
  begin
    with CDSet2 do
    begin
      CDSet2.Active := False;
      CDSet2.Sql.Clear;
      CDSet2.Sql.Add('select                                                                                                  ');
      CDSet2.Sql.Add('        /*개인번호*/             ID                   ID,                                             ');
      CDSet2.Sql.Add('        /*성명*/                 NM                   NM,                                             ');
      CDSet2.Sql.Add('        /*주민등록번호*/         SSN                  SSN,                                            ');
      CDSet2.Sql.ADD('              SUM(PYMT_HUND   )  PYMT_HUND    ,   ');                  //'본봉100%';
      CDSet2.Sql.ADD('              SUM(PYMT_BON    )  PYMT_BON     ,   ');                  //'본봉';
      CDSet2.Sql.ADD('              SUM(DUTY_ALW    )  DUTY_ALW     ,   ');                  //'직책수당';
      CDSet2.Sql.ADD('              SUM(JOB_ALW     )  JOB_ALW      ,   ');                  //'직무수당';
      CDSet2.Sql.ADD('              SUM(TRT_ALW     )  TRT_ALW      ,   ');                  //'진료수당';
      CDSet2.Sql.ADD('              SUM(PRTRT_ALW   )  PRTRT_ALW    ,   ');                  //'선택진료수당';
      CDSet2.Sql.ADD('              SUM(TECH_ALW    )  TECH_ALW     ,   ');                  //'기술수당';
      CDSet2.Sql.ADD('              SUM(MNTR_ALW    )  MNTR_ALW     ,   ');                  //'출납수당';
      CDSet2.Sql.ADD('              SUM(SPEC_ALW    )  SPEC_ALW     ,   ');                  //'별정수당';
      CDSet2.Sql.ADD('              SUM(AUDT_ALW    )  AUDT_ALW     ,   ');                  //'감사수당';
      CDSet2.Sql.ADD('              SUM(SEC_ALW     )  SEC_ALW      ,   ');                  //'비서수당';
      CDSet2.Sql.ADD('              SUM(LDR_ALW     )  LDR_ALW      ,   ');                  //'반장수당';
      CDSet2.Sql.ADD('              SUM(FXMN_ALW    )  FXMN_ALW     ,   ');                  //'정액수당';
      CDSet2.Sql.ADD('              SUM(LTERM_ALW   )  LTERM_ALW    ,   ');                  //'장기근속수당';
      CDSet2.Sql.ADD('              SUM(LVSPRT_ALW  )  LVSPRT_ALW   ,   ');                  //'가계보조수당';
      CDSet2.Sql.ADD('              SUM(MEAL_SPRT_M )  MEAL_SPRT_M  ,   ');                  //'급식보조비';
      CDSet2.Sql.ADD('              SUM(TRAF_SPRT_M )  TRAF_SPRT_M  ,   ');                  //'교통보조비';
      CDSet2.Sql.ADD('              SUM(FAMLY_ALW   )  FAMLY_ALW    ,   ');                  //'가족수당';
      CDSet2.Sql.ADD('              SUM(DNGR_ALW    )  DNGR_ALW     ,   ');                  //'위험수당';
      CDSet2.Sql.ADD('              SUM(DWOO_ALW    )  DWOO_ALW     ,   ');                  //'대우수당';
      CDSet2.Sql.ADD('              SUM(OTH1_ALW    )  OTH1_ALW     ,   ');                  //'대민업무지원비';
      CDSet2.Sql.ADD('              SUM(OTH2_ALW    )  OTH2_ALW     ,   ');                  //'보건수당';
      CDSet2.Sql.ADD('              SUM(OTH3_ALW    )  OTH3_ALW     ,   ');                  //'기타수당';
      CDSet2.Sql.ADD('              SUM(OTHER_PY1   )  OTHER_PY1    ,   ');                  //'감정수당';
      CDSet2.Sql.ADD('              SUM(OTHER_PY2   )  OTHER_PY2    ,   ');                  //'기타지급';
      CDSet2.Sql.ADD('              SUM(TEEN_FEE    )  TEEN_FEE     ,   ');                  //'중고학자금';
      CDSet2.Sql.ADD('              SUM(UNIV_SPRT   )  UNIV_SPRT    ,   ');                  //'대학학비보조';
      CDSet2.Sql.ADD('              SUM(PRMT_ALW    )  PRMT_ALW     ,   ');                  //'업무보조비';
      CDSet2.Sql.ADD('              SUM(HOLI_ALW    )  HOLI_ALW     ,   ');                  //'휴일근무수당';
      CDSet2.Sql.ADD('              SUM(OT_ALW      )  OT_ALW       ,   ');                  //'시간외수당';
      CDSet2.Sql.ADD('              SUM(NGT_ALW     )  NGT_ALW      ,   ');                  //'야간근무수당';
      CDSet2.Sql.ADD('              SUM(NNGT_ALW    )  NNGT_ALW     ,   ');                  //'통상야근수당';
      CDSet2.Sql.ADD('              SUM(PTM_PTMPY   )  PTM_PTMPY    ,   ');                  //'단시간시간급';
      CDSet2.Sql.ADD('              SUM(PTM_OTPY    )  PTM_OTPY     ,   ');                  //'단시간ＯＴ수당';
      CDSet2.Sql.ADD('              SUM(COO_TRT_ALW )  COO_TRT_ALW  ,   ');                  //'야간가산금';
      CDSet2.Sql.ADD('              SUM(BNS         )  BNS          ,   ');                  //'상여금';
      CDSet2.Sql.ADD('              SUM(SPC_BNS     )  SPC_BNS      ,   ');                  //'특별상여금';
      CDSet2.Sql.ADD('              SUM(PTRAIN_MN   )  PTRAIN_MN    ,   ');                  //'가계지원비';
      CDSet2.Sql.ADD('              SUM(ATT_ALW     )  ATT_ALW      ,   ');                  //'정근수당';
      CDSet2.Sql.ADD('              SUM(INCNTIV     )  INCNTIV      ,   ');                  //'성과급';
      CDSet2.Sql.ADD('              SUM(NOREST_ALW  )  NOREST_ALW   ,   ');                  //'연월차수당';
                                                                                //
                                                                                //
      CDSet2.Sql.ADD('              SUM(PY_GATAX_C + BNS_GATAX_C)  PAY_GATAX  ,  ');         //'갑근세징수액';
      CDSet2.Sql.ADD('              SUM(PY_RES_TAX + BNS_RES_TAX)  PAY_RES_TAX , ');         //'급여주민세';
      CDSet2.Sql.ADD('              SUM(JAEH_SVG    )   JAEH_SVG    ,   ');                  //'재형저축';
      //CDSet2.Sql.ADD('              SUM(WKER_SVG    )   WKER_SVG    ,   ');                  //'근로자장기저축';
      //CDSet2.Sql.ADD('              SUM(RURAL_TAX   )   RURAL_TAX   ,   ');                  //'농어촌특별세';
      //CDSet2.Sql.ADD('              SUM(EXEMPT      )   EXEMPT      ,   ');                  //'비과세';
      CDSet2.Sql.ADD('              SUM(TEACH_MN    )   TEACH_MN    ,   ');                  //'교원공제금';
      CDSet2.Sql.ADD('              SUM(TEACH_LND   )   TEACH_LND   ,   ');                  //'교원공제대출';
      CDSet2.Sql.ADD('              SUM(NPEN_MONY   )   NPEN_MONY   ,   ');                  //'국민연금';
      CDSet2.Sql.ADD('              SUM(CAREINS_MN  )   CAREINS_MN  ,   ');                  //'의료보험료';
      CDSet2.Sql.ADD('              SUM(VILBNK_RPY  )   VILBNK_RPY  ,   ');                  //'마을금고상환';
      CDSet2.Sql.ADD('              SUM(UNFEE_DED   )   UNFEE_DED   ,   ');                  //'노조회비';
      //CDSet2.Sql.ADD('              SUM(DON_DED     )   DON_DED     ,   ');                  //'기숙사비';
      //CDSet2.Sql.ADD('              SUM(LFUND_DED   )   LFUND_DED   ,   ');                  //'장기발전기금';
      //CDSet2.Sql.ADD('              SUM(ASCN_DED    )   ASCN_DED    ,   ');                  //'간호협회비';
      CDSet2.Sql.ADD('              SUM(HAMSU_DED   )   HAMSU_DED   ,   ');                  //'함수회비';
      CDSet2.Sql.ADD('              SUM(PARKI_DED   )   PARKI_DED   ,   ');                  //'주차요금';
      CDSet2.Sql.ADD('              SUM(BNKLN_DED   )   BNKLN_DED   ,   ');                  //'은행대출상환';
      //CDSet2.Sql.ADD('              SUM(DONAT_MONY  )   DONAT_MONY  ,   ');                  //'기부금';
      CDSet2.Sql.ADD('              SUM(OTH_TENNIS  )   OTH_TENNIS  ,   ');                  //'의치과회비';
      CDSet2.Sql.ADD('              SUM(OTH_INLAB   )   OTH_INLAB   ,   ');                  //'정산예치금';
      CDSet2.Sql.ADD('              SUM(EMP_INS     )   EMP_INS     ,   ');                  //'고용보험';
      CDSet2.Sql.ADD('              SUM(INDI_INS    )   INDI_INS    ,   ');                  //'산재보험';
      CDSet2.Sql.ADD('              SUM(D_MONY_SUM  )   D_MONY_SUM  ,   ');                  //'공제액계';
      CDSet2.Sql.ADD('              SUM(PY_T_SUM    )   PY_T_SUM    ,   ');                  //'급여총액';
      CDSet2.Sql.ADD('              SUM(NETINCOM    )   NETINCOM    ,   ');                  //'실수령액';
      CDSet2.Sql.ADD('              SUM(CREDIT_FS   )   CREDIT_FS   ,   ');                  //'채권가압류';
      CDSet2.Sql.ADD('              SUM(ONWTCH_MN   )   ONWTCH_MN   ,   ');                  //'당직비';
      CDSet2.Sql.ADD('              SUM(TVAC_BON    )   TVAC_BON    ,   ');                  //'효도휴가비';
      CDSet2.Sql.ADD('              SUM(RSRCH_ALW   )   RSRCH_ALW   ,   ');                  //'연구보조비';
      CDSet2.Sql.ADD('              SUM(NT_TEACH_S  )   NT_TEACH_S  ,   ');                  //'국고교원보조';
      CDSet2.Sql.ADD('              SUM(FX_EDU_S    )   FX_EDU_S    ,   ');                  //'정액교육지원비';
      CDSet2.Sql.ADD('              SUM(TEXT_RSRCH  )   TEXT_RSRCH  ,   ');                  //'교재연구비';
      CDSet2.Sql.ADD('              SUM(PROF_RSRCH  )   PROF_RSRCH  ,   ');                  //'교수직연구비';
      CDSet2.Sql.ADD('              SUM(PROF_DENBN  )   PROF_DENBN  ,   ');                  //'교수직치과성과급';
      CDSet2.Sql.ADD('              SUM(TVAC_WKALW  )   TVAC_WKALW  ,   ');                  //'명절근무수당';
      //CDSet2.Sql.ADD('              SUM(SP_C_ALW    )   SP_C_ALW    ,   ');                  //'별정직책수당';
      //CDSet2.Sql.ADD('              SUM(SP_P_ALW    )   SP_P_ALW    ,   ');                  //'별정업무보조수당';
      //CDSet2.Sql.ADD('              SUM(SP_E_ALW    )   SP_E_ALW    ,   ');                  //'별정전문직수당';
      CDSet2.Sql.ADD('              SUM(NORMAL_SAL  )   NORMAL_SAL  ,   ');                  //'통상임금';
      CDSet2.Sql.ADD('              SUM(OTH_D_MN2   )   OTH_D_MN2   ,   ');                  //'생휴공제';
      CDSet2.Sql.ADD('              SUM(OTH_D_MN1   )   OTH_D_MN1   ,   ');                  //'기타공제1';
      CDSet2.Sql.ADD('              SUM(DEPOSIT     )   DEPOSIT     ,   ');                  //'정산예치금';
      CDSet2.Sql.ADD('              SUM(OTH_DR      )   OTH_DR      ,   ');                  //'차액보전금';
      CDSet2.Sql.ADD('              SUM(NPEN_DCSN   )   NPEN_DCSN   ,   ');                  //'연차수당';
      CDSet2.Sql.ADD('              SUM(CON_TRT_ALW )   CON_TRT_ALW,    ');
      CDSet2.Sql.ADD('              SUM(RETCOM_ALW  )   RETCOM_ALW  ,   ');                  //'정산갑근';
      CDSet2.Sql.ADD('              SUM(RETCOM_D_MN )   RETCOM_D_MN ,   ');                  //'정산주민';
      CDSet2.Sql.ADD('              SUM(EM_DANG_ALW )   EM_DANG_ALW ,   ');                  //'1월갑근';
      CDSet2.Sql.ADD('              SUM(IM_DANG_ALW )   IM_DANG_ALW     ');                  //'1월주민';
      CDSet2.Sql.Add('  from GBMOSALT                                                                                  ');
      CDSet2.Sql.Add(' where PY_DT  between  '''+s_Pydt_F+''' and '''+s_Pydt_T+'''                                            ');
      if dblcbx_Pycd.Text <> '' then
      CDSet2.Sql.Add('   and PY_CD   =  ISNULL(LTRIM(RTRIM('''+dblcbx_Pycd.KeyValue+''')), PY_CD )      ');
      if dblcbx_Hospi_Cls.Text <> '' then
      CDSet2.Sql.Add('   and HOSPI_CLS =  ISNULL(LTRIM(RTRIM('''+dblcbx_Hospi_Cls.KeyValue+''')), HOSPI_CLS )   ');
      if s_Costunt <> '' then
      CDSet2.Sql.Add('   and COST_UNT_CD = ISNULL(LTRIM(RTRIM('''+s_Costunt+''')), COST_UNT_CD)     ');
      if dblcbx_Jobtype.Text <> '' then
      CDSet2.Sql.Add('   and JOBTYPE_CD = ISNULL(LTRIM(RTRIM('''+dblcbx_Jobtype.KeyValue+''')), JOBTYPE_CD) ');
      if irec_gb <> '0' then
      CDSet2.Sql.Add('   and JOBTYPE1_CD = ISNULL(LTRIM(RTRIM('''+Trim(irec_gb)+''')), JOBTYPE1_CD) ');

      CDSet2.Sql.Add('GROUP BY ID,NM ,SSN ');
      CDSet2.Sql.Add('order by ID                         ');
      Memo1.Text := CDSet2.Sql.Text;
      CDSet2.Active := True;

      if CDSet2.RecordCount < 1 then
      begin
        ShowMessage('자료가 없습니다.');
        Screen.Cursor := crArrow;
        Exit;
      end;

    end;

    if CDSet2.IsEmpty then
      exit;

    AdvExcel1.Connect;
    if not AdvExcel1.Connected  then
    begin
      MessageDlg('Excel을 찾을수 없습니다.',mtError,[mbOk],0);
      Exit;
    end;

    try
      Screen.Cursor := crHourGlass;
      Application.ProcessMessages;

      AdvExcel1.StartTable;

      with CDSet2 do
      begin
        First;
        DisableControls;
        iRow := 1;
        Cnt := 1;

        for iCol := 0 to FieldCount-1 do
        begin  //Dataset의 Fields DisplayWidth 를 이용하여 Excel의 Head를 쓴다
          if (Fields[iCol].tag = 0)  then
          begin
          // Title
            AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].DisplayName);
            Inc(Cnt);
          end;
        end;
        iRow := 2;

        First ;
        while not EOF do
        begin
          Cnt := 1;
          for iCol := 0 to FieldCount-1 do
          begin
            if (Fields[iCol].tag <> 0) then
            begin
              Continue;
            end;

            if (Pos('DTE',UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
              AdvExcel1.PutStrAt(iRow, Cnt,InsertBar(Fields[iCol].AsString))
            else if (Pos('SSN',UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
              AdvExcel1.PutStrAt(iRow, Cnt,Copy(Fields[iCol].AsString,1,6)+'-'+Copy(Fields[iCol].AsString,7,7))
            else
              AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].AsString);
            Inc(Cnt);
          end;
          Next;
          iRow := iRow + 1;  //다음 row로 이동
        end;
      end;

    finally
      CDSet2.EnableControls;
      AdvExcel1.EndTable;
      AdvExcel1.Disconnect;
      Screen.Cursor := crDefault;
    end;

  end
  else
  begin
    with CDSet2 do
    begin
      Active := False;

      Sql.Clear;
      Sql.Add('select                                                                                                    ');
      Sql.Add('        /*직종코드*/             A.JOBTYPE_CD           JOBTYPE_CD,                                       ');
      Sql.Add('        /*직종이름*/             B.CODNAME              JOBNAME,                                          ');
      Sql.Add('        /*책임회계단위코드*/     A.COST_UNT_CD  COST_UNT_CD,                                              ');
      Sql.Add('        /*본봉100%*/             SUM(A.PYMT_HUND)       PYMT_HUND,                                        ');
      Sql.Add('        /*본봉*/                 SUM(A.PYMT_BON)        PYMT_BON,                                         ');
      Sql.Add('        /*직책수당*/             SUM(A.DUTY_ALW)        DUTY_ALW,                                         ');
      Sql.Add('        /*직무수당*/             SUM(A.JOB_ALW) JOB_ALW,                                                  ');
      Sql.Add('        /*진료수당*/             SUM(A.TRT_ALW) TRT_ALW,                                                  ');
      Sql.Add('        /*지정진료수당*/         SUM(A.PRTRT_ALW)       PRTRT_ALW,                                        ');
      Sql.Add('        /*당직비*/               SUM(A.ONWTCH_MN)       ONWTCH_MN,                                        ');
      Sql.Add('        /*상여누적 = 상여금 + 특별상여금 + 정근수당 + 연월차수당*/                                        ');
      Sql.Add('        SUM(A.BNS + A.SPC_BNS + A.ATT_ALW + A.NOREST_ALW)       BNS_TOT,                                  ');
      Sql.Add('        /*기술수당+출납수당*/   SUM(A.TECH_ALW + A.MNTR_ALW)    TECH_MNTR_TOT,                            ');
      Sql.Add('        /*별정누적 = 별정수당 + 감사수당 + 비서수당 + 반장수당 + 정액수당 + 대우수당*/                    ');
      Sql.Add('        SUM(A.SPEC_ALW + A.AUDT_ALW + A.SEC_ALW + A.LDR_ALW + A.FXMN_ALW + A.DWOO_ALW)  STAR_TOT,         ');
      Sql.Add('        /*가계보조수당*/         SUM(A.LVSPRT_ALW)      LVSPRT_ALW,                                       ');
      Sql.Add('        /*장기근속수당*/         SUM(A.LTERM_ALW)       LTERM_ALW,                                        ');
      Sql.Add('        /*출납수당*/             SUM(A.MNTR_ALW)        MNTR_ALW,                                         ');
      Sql.Add('        /*제수당계 = 직책수당+직무수당+진료수당+지정진료수당+기술수당+*/                                  ');
      Sql.Add('                    /*(별정누적)+*/                                                                       ');
      Sql.Add('                    /*당직비+장기근속수당+가계보조수당+위험수당+가족수당+*/                               ');
      Sql.Add('                    /*휴일근무수당+시간외수당+연구보조비+국고교원보조+*/                                  ');
      Sql.Add('                    /*정액교육지원비+교재연구비*/                                                         ');
      Sql.Add('        SUM(A.DUTY_ALW + A.JOB_ALW + A.TRT_ALW + A.PRTRT_ALW + A.TECH_ALW+                                ');
      Sql.Add('        (A.SPEC_ALW + A.AUDT_ALW + A.SEC_ALW + A.LDR_ALW + A.FXMN_ALW + A.DWOO_ALW) +                     ');
      Sql.Add('        A.ONWTCH_MN + A.LTERM_ALW + A.LVSPRT_ALW + A.DNGR_ALW + A.FAMLY_ALW +                             ');
      Sql.Add('        A.HOLI_ALW + A.OT_ALW + A.RSRCH_ALW + A.NT_TEACH_S +                                              ');
      Sql.Add('        A.FX_EDU_S + A.TEXT_RSRCH)      JESU_TOT,                                                         ');
      Sql.Add('        /*가족수당*/             SUM(A.FAMLY_ALW)       FAMLY_ALW,                                        ');
      Sql.Add('        /*위험수당*/             SUM(A.DNGR_ALW)        DNGR_ALW,                                         ');
      Sql.Add('        /*휴일근무수당*/         SUM(A.HOLI_ALW)        HOLI_ALW,                                         ');
      Sql.Add('        /*시간외수당+정액수당*/           SUM(A.OT_ALW + A.FXMN_ALW)            OT_FXMN_TOT,              ');
      Sql.Add('        /*야간근무누적 = 야간근무수당 + 통상야근수당 + 명절근무수당*/                                     ');
      Sql.Add('        SUM(A.NGT_ALW + A.NNGT_ALW + A.TVAC_WKALW)      NGT_TOT,                                          ');
      Sql.Add('        /*인건비계 = 급여총액-지정진료수당+당직비*/                                                       ');
      Sql.Add('        SUM(A.PY_T_SUM )   PY_PEOPLE,                                                                     ');
      //Sql.Add('        SUM(A.PY_T_SUM - (A.PRTRT_ALW + A.ONWTCH_MN))   PY_PEOPLE,                                        ');
      Sql.Add('        /*급식보조비*/           SUM(A.MEAL_SPRT_M)     MEAL_SPRT_M,                                      ');
      Sql.Add('        /*교통보조비*/           SUM(A.TRAF_SPRT_M)     TRAF_SPRT_M,                                      ');
      Sql.Add('        /*학자누적 = 중고학자금+대학학비보조*/                                                            ');
      Sql.Add('        SUM(A.TEEN_FEE + A.UNIV_SPRT)   TEEN_UNIV_TOT,                                                    ');
      Sql.Add('        /*체력단련비*/           SUM(A.PTRAIN_MN)       PTRAIN_MN,                                        ');
      Sql.Add('        /*성과급*/               SUM(A.INCNTIV)         INCNTIV,                                          ');
      Sql.Add('        /*복리후생계 = 급식보조비+교통보조비+(학자누적)+*/                                                ');
      Sql.Add('                      /*체력단련비+성과급+명절휴가비*/                                                    ');
      Sql.Add('        SUM(A.MEAL_SPRT_M + A.TRAF_SPRT_M + (A.TEEN_FEE + A.UNIV_SPRT) +                                  ');
      Sql.Add('        A.PTRAIN_MN + A.INCNTIV + A.TVAC_BON)   BOKRI_TOT,                                                ');
      Sql.Add('        /*명절휴가비*/           SUM(A.TVAC_BON)        TVAC_BON,                                         ');
      Sql.Add('        /*연구보조비*/           SUM(A.RSRCH_ALW)       RSRCH_ALW,                                        ');
      Sql.Add('        /*국고교원보조*/         SUM(A.NT_TEACH_S)      NT_TEACH_S,                                       ');
      Sql.Add('        /*정액교육지원비*/       SUM(A.FX_EDU_S)        FX_EDU_S,                                         ');
      Sql.Add('        /*교재연구비*/           SUM(A.TEXT_RSRCH)      TEXT_RSRCH,                                       ');
      Sql.Add('        /*임상연구비누적 = 연구보조비+국고연구보조비+정액교육지원비+교재연구보조비*/                      ');
      Sql.Add('        SUM(A.RSRCH_ALW + A.NT_TEACH_S + A.FX_EDU_S + A.TEXT_RSRCH)     IMSANG_TOT                        ');
      Sql.Add('  from GBMOSALT A, CCCODEST B                                                                             ');
      Sql.Add(' where A.PY_DT  between  '''+s_Pydt_F+''' and '''+s_Pydt_T+'''                                              ');
      if dblcbx_Pycd.Text <> '' then
      Sql.Add('   and A.PY_CD   =  ISNULL(LTRIM(RTRIM('''+dblcbx_Pycd.KeyValue+''')), A.PY_CD )                          ');
      if dblcbx_Hospi_Cls.Text <> '' then
      Sql.Add('   and A.HOSPI_CLS =  ISNULL(LTRIM(RTRIM('''+dblcbx_Hospi_Cls.KeyValue+''')), A.HOSPI_CLS )               ');
      if s_Costunt <> '' then
      Sql.Add('   and A.COST_UNT_CD = ISNULL(LTRIM(RTRIM('''+s_Costunt+''')), A.COST_UNT_CD)                             ');
      Sql.Add('   AND B.CODEGUBN = ''005'' AND A.JOBTYPE_CD = B.CCD                                                      ');
      if dblcbx_Jobtype.Text <> '' then
      Sql.Add('   and A.JOBTYPE_CD = ISNULL(LTRIM(RTRIM('''+dblcbx_Jobtype.KeyValue+''')), A.JOBTYPE_CD)                 ');
      Sql.Add(' group by  A.COST_UNT_CD, A.JOBTYPE_CD, B.CODNAME                                                         ');
      Sql.Add(' order by COST_UNT_CD                                                                                     ');
      Active := True;

      if RecordCount < 1 then
      begin
        ShowMessage('자료가 없습니다.');
        Screen.Cursor := crArrow;
        Exit;
      end;

    end;
    if CDSet2.IsEmpty then
      exit;

    AdvExcel1.Connect;
    if not AdvExcel1.Connected  then
    begin
      MessageDlg('Excel을 찾을수 없습니다.',mtError,[mbOk],0);
      Exit;
    end;

    try
      Screen.Cursor := crHourGlass;
      Application.ProcessMessages;

      AdvExcel1.StartTable;

      with CDSet2 do
      begin
        First;
        DisableControls;
        iRow := 1;
        Cnt := 1;

        for iCol := 0 to FieldCount-1 do
        begin  //Dataset의 Fields DisplayWidth 를 이용하여 Excel의 Head를 쓴다
          if (Fields[iCol].tag = 0)  then
          begin
          // Title
            AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].DisplayName);
            Inc(Cnt);
          end;
        end;
        iRow := 2;

        First ;
        while not EOF do
        begin
          Cnt := 1;
          for iCol := 0 to FieldCount-1 do
          begin
            if (Fields[iCol].tag <> 0) then
            begin
              Continue;
            end;

            if (Pos('DTE',UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
              AdvExcel1.PutStrAt(iRow, Cnt,InsertBar(Fields[iCol].AsString))
            else if (Pos('SSN',UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
              AdvExcel1.PutStrAt(iRow, Cnt,Copy(Fields[iCol].AsString,1,6)+'-'+Copy(Fields[iCol].AsString,7,7))
            else
              AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].AsString);
            Inc(Cnt);
          end;
          Next;
          iRow := iRow + 1;  //다음 row로 이동
        end;
      end;

    finally
      CDSet2.EnableControls;
      AdvExcel1.EndTable;
      AdvExcel1.Disconnect;
      Screen.Cursor := crDefault;
    end;

  end;

end;

procedure TGB3200S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
    if Key = VK_F12 then
    begin
       if Memo1.Visible = False then Memo1.Visible := True
       else Memo1.Visible := False;
    end;
end;

end.
