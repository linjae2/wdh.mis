unit GB8200T;

interface

uses
     Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
     Spin, ComCtrls, Mask, StdCtrls, Buttons, ExtCtrls, Grids, DBGridEH,
     UltraGrid, ADODB, DB, DBCtrls, dbcgrids, Excels, RzPanel, RzRadGrp;

type
     TGB8200S = class(TForm)
          DBCtrlGrid1: TDBCtrlGrid;
          dbtx_Pymt_Bon: TDBText;
          dbtx_Job_Alw: TDBText;
          dbtx_Duty_Alw: TDBText;
          dbtx_Tech_Alw: TDBText;
    dbtx_OTH5_ALW: TDBText;
          dbtx_Spec_Alw: TDBText;
          dbtx_Dngr_Alw: TDBText;
          dbtx_Trt_Alw: TDBText;
          dbtx_Prtrt_Alw: TDBText;
          dbtx_Meal_Sprt_M: TDBText;
          dbtx_Lvsprt_Alw: TDBText;
          dbtx_Traf_Sprt_M: TDBText;
          dbtx_Pymt_Hund: TDBText;
          dbtx_Dwoo_Alw: TDBText;
    dbtx_HOLI_ALW: TDBText;
          dbtx_Famly_Alw: TDBText;
          dbtx_Fxmn_Alw: TDBText;
          dbtx_Audt_Alw: TDBText;
    dbtx_Bns_Alw: TDBText;
          dbtx_Ldr_Alw: TDBText;
          dbtx_Careins_Mn: TDBText;
          dbtx_Npen_Mony: TDBText;
          DS1: TDataSource;
          dbtx_Ptm_Otpy: TDBText;
          dbtx_Py_Gatax: TDBText;
          dbtx_Py_Gatax_C: TDBText;
          dbtx_Py_Fund_Mn: TDBText;
          dbtx_Py_Tax_D: TDBText;
          dbtx_Vilbnk_Rpy: TDBText;
          dbtx_Prof_Denbn: TDBText;
          dbtx_Fx_Edu_S: TDBText;
          dbtx_Tvac_Bon: TDBText;
          dbtx_Rsrch_Alw: TDBText;
          dbtx_Text_Rsrch: TDBText;
          dbtx_Prof_Rsrch: TDBText;
          dbtx_Sp_C_Alw: TDBText;
          dbtx_Tvac_Wkalw: TDBText;
          dbtx_Sp_P_Alw: TDBText;
          dbtx_Pynm: TDBText;
          GroupBox1: TGroupBox;
          Label4: TLabel;
          Label85: TLabel;
          Label81: TLabel;
          bbt_Query: TBitBtn;
          sped_Year: TSpinEdit;
          dblcbx_Pycd: TDBLookupComboBox;
          dblcbx_Hospi_Cls: TDBLookupComboBox;
          bbt_Exit: TBitBtn;
          ed_Id: TEdit;
          dbed_Nm: TDBEdit;
          GroupBox2: TGroupBox;
          sbt_Py_Dt: TSpeedButton;
          sbt_PyNm: TSpeedButton;
          lb_Pymt_Hund: TLabel;
    lb_Bns_Alw: TLabel;
    lb_Wfare_Alw: TLabel;
          lb_Pymt_Bon: TLabel;
          lb_Ldr_Alw: TLabel;
    lb_Sec_Alw: TLabel;
          lb_Duty_Alw: TLabel;
          lb_Fxmn_Alw: TLabel;
    lb_Other_Py3: TLabel;
          lb_Job_Alw: TLabel;
    lb_HOLI_ALW: TLabel;
          lb_Ptm_Otpy: TLabel;
          lb_Trt_Alw: TLabel;
          lb_Lvsprt_Alw: TLabel;
    lb_LTERM_ALW: TLabel;
          lb_Prtrt_Alw: TLabel;
          lb_Meal_Sprt_M: TLabel;
          lb_Spc_Bns: TLabel;
          lb_Tech_Alw: TLabel;
          lb_Traf_Sprt_M: TLabel;
          lb_Ptrain_Mn: TLabel;
    lb_OTH5_ALW: TLabel;
          lb_Famly_Alw: TLabel;
          lb_Att_Alw: TLabel;
          lb_Spec_Alw: TLabel;
          lb_Dngr_Alw: TLabel;
          lb_Incntiv: TLabel;
          lb_Audt_Alw: TLabel;
          lb_Dwoo_Alw: TLabel;
          lb_Norest_Alw: TLabel;
          lb_Py_Gatax: TLabel;
          lb_Jaeh_Svg: TLabel;
          lb_Py_Tax_D: TLabel;
          lb_Wker_Svg: TLabel;
          lb_Py_Fund_Mn: TLabel;
          lb_Rural_Tax: TLabel;
          lb_Py_Gatax_C: TLabel;
          lb_Exempt: TLabel;
          lb_Py_Res_Tax: TLabel;
          lb_Teach_Mn: TLabel;
          lb_Bns_Gatax: TLabel;
          lb_Teach_Lnd: TLabel;
          lb_Bns_Tax_D: TLabel;
          lb_Npen_Mony: TLabel;
          lb_Bns_Fund_Mn: TLabel;
          lb_Careins_Mn: TLabel;
          lb_Bns_Gatax_C: TLabel;
          lb_Vilbnk_Rpy: TLabel;
          lb_Bns_Res_Tax: TLabel;
          lb_Unfee_Ded: TLabel;
          lb_Tvac_Bon: TLabel;
          lb_Rsrch_Alw: TLabel;
          lb_Nt_Teach_S: TLabel;
          lb_Fx_Edu_S: TLabel;
          lb_Text_Rsrch: TLabel;
          lb_Prof_Rsrch: TLabel;
          lb_Prof_Denbn: TLabel;
          lb_Tvac_Wkalw: TLabel;
          lb_Sp_C_Alw: TLabel;
          lb_Sp_P_Alw: TLabel;
          Label5: TLabel;
          Label9: TLabel;
          Label35: TLabel;
          Label2: TLabel;
          Label1: TLabel;
          dbed_JobNm: TDBEdit;
          dbed_Posrk_Cd: TDBEdit;
          dbed_New_Pystep: TDBEdit;
          dbed_CostUntNm: TDBEdit;
          dbed_PosrkNm: TDBEdit;
          dbed_Jobtype_Cd: TDBEdit;
          dbed_Job1Nm: TDBEdit;
          dbed_Jobtype1_Cd: TDBEdit;
          sbt_Nujuk: TSpeedButton;
          ed_Nm: TEdit;
          CDSet1: TADOQuery;
          CDSet1Lu_CostUntNm: TStringField;
          CDSet1Lu_JobNm: TStringField;
          CDSet1Lu_Posrk_Nm: TStringField;
          CDSet1Lu_Job1Nm: TStringField;
          CDSet1Lu_PyNm: TStringField;
          Memo1: TMemo;
          StatusBar1: TStatusBar;
          CDSet1PY_DT: TStringField;
          CDSet1PY_MD: TStringField;
          CDSet1PY_CD: TStringField;
          CDSet1HOSPI_CLS: TStringField;
          CDSet1ID: TStringField;
          CDSet1END_CLS: TStringField;
          CDSet1JOBTYPE_CD: TStringField;
          CDSet1NM: TStringField;
          CDSet1SSN: TStringField;
          CDSet1JOBTYPE1_CD: TStringField;
          CDSet1POSRK_CD: TStringField;
          CDSet1NEW_PYSTEP: TStringField;
          CDSet1OLD_PYSTEP: TStringField;
          CDSet1CU_DUTY_CD: TStringField;
          CDSet1COST_UNT_CD: TStringField;
          CDSet1PYSTEP_DT: TStringField;
          CDSet1IN_HOSPI_DT: TStringField;
          CDSet1PYMT_HUND: TBCDField;
          CDSet1PYMT_BON: TBCDField;
          CDSet1DUTY_ALW: TBCDField;
          CDSet1JOB_ALW: TBCDField;
          CDSet1TRT_ALW: TBCDField;
          CDSet1PRTRT_ALW: TBCDField;
          CDSet1TECH_ALW: TBCDField;
          CDSet1MNTR_ALW: TBCDField;
          CDSet1SPEC_ALW: TBCDField;
          CDSet1AUDT_ALW: TBCDField;
          CDSet1SEC_ALW: TBCDField;
          CDSet1LDR_ALW: TBCDField;
          CDSet1FXMN_ALW: TBCDField;
          CDSet1LTERM_ALW: TBCDField;
          CDSet1LVSPRT_ALW: TBCDField;
          CDSet1MEAL_SPRT_M: TBCDField;
          CDSet1TRAF_SPRT_M: TBCDField;
          CDSet1FAMLY_ALW: TBCDField;
          CDSet1DNGR_ALW: TBCDField;
          CDSet1DWOO_ALW: TBCDField;
          CDSet1OTH1_ALW: TBCDField;
          CDSet1OTH2_ALW: TBCDField;
          CDSet1OTH3_ALW: TBCDField;
          CDSet1OTHER_PY1: TBCDField;
          CDSet1OTHER_PY2: TBCDField;
          CDSet1TEEN_FEE: TBCDField;
          CDSet1UNIV_SPRT: TBCDField;
          CDSet1PRMT_ALW: TBCDField;
          CDSet1HOLI_ALW: TBCDField;
          CDSet1OT_ALW: TBCDField;
          CDSet1NGT_ALW: TBCDField;
          CDSet1NNGT_ALW: TBCDField;
          CDSet1PTM_PTMPY: TBCDField;
          CDSet1PTM_OTPY: TBCDField;
          CDSet1BNS: TBCDField;
          CDSet1SPC_BNS: TBCDField;
          CDSet1PTRAIN_MN: TBCDField;
          CDSet1ATT_ALW: TBCDField;
          CDSet1INCNTIV: TBCDField;
          CDSet1NOREST_ALW: TBCDField;
          CDSet1PY_GATAX: TBCDField;
          CDSet1PY_TAX_D: TBCDField;
          CDSet1PY_FUND_MN: TBCDField;
          CDSet1PY_GATAX_C: TBCDField;
          CDSet1PY_RES_TAX: TBCDField;
          CDSet1BNS_GATAX: TBCDField;
          CDSet1BNS_TAX_D: TBCDField;
          CDSet1BNS_FUND_MN: TBCDField;
          CDSet1BNS_GATAX_C: TBCDField;
          CDSet1BNS_RES_TAX: TBCDField;
          CDSet1JAEH_SVG: TBCDField;
          CDSet1WKER_SVG: TBCDField;
          CDSet1RURAL_TAX: TBCDField;
          CDSet1EXEMPT: TBCDField;
          CDSet1TEACH_MN: TBCDField;
          CDSet1TEACH_LND: TBCDField;
          CDSet1NPEN_MONY: TBCDField;
          CDSet1CAREINS_MN: TBCDField;
          CDSet1VILBNK_RPY: TBCDField;
          CDSet1UNFEE_DED: TBCDField;
          CDSet1DON_DED: TBCDField;
          CDSet1LFUND_DED: TBCDField;
          CDSet1ASCN_DED: TBCDField;
          CDSet1HAMSU_DED: TBCDField;
          CDSet1PARKI_DED: TBCDField;
          CDSet1BNKLN_DED: TBCDField;
          CDSet1DONAT_MONY: TBCDField;
          CDSet1OTH_DR: TBCDField;
          CDSet1OTH_INLAB: TBCDField;
          CDSet1OTH_D_MN1: TBCDField;
          CDSet1OTH_D_MN2: TBCDField;
          CDSet1DEPOSIT: TBCDField;
          CDSet1EMP_INS: TBCDField;
          CDSet1INDI_INS: TBCDField;
          CDSet1D_MONY_SUM: TBCDField;
          CDSet1PY_T_SUM: TBCDField;
          CDSet1NETINCOM: TBCDField;
          CDSet1CREDIT_FS: TBCDField;
          CDSet1ONWTCH_MN: TBCDField;
          CDSet1TVAC_BON: TBCDField;
          CDSet1RSRCH_ALW: TBCDField;
          CDSet1NT_TEACH_S: TBCDField;
          CDSet1FX_EDU_S: TBCDField;
          CDSet1TEXT_RSRCH: TBCDField;
          CDSet1PROF_RSRCH: TBCDField;
          CDSet1PROF_DENBN: TBCDField;
          CDSet1TVAC_WKALW: TBCDField;
          CDSet1SP_C_ALW: TBCDField;
          CDSet1SP_P_ALW: TBCDField;
          CDSet1SP_E_ALW: TBCDField;
          CDSet1COO_TRT_ALW: TBCDField;
          CDSet1NORMAL_SAL: TBCDField;
          CDSet1OTH_TENNIS1: TBCDField;
          CDSet1OTH_TENNIS2: TBCDField;
          DBText1: TDBText;
          DBText3: TDBText;
          SpeedButton1: TSpeedButton;
          BitBtn1: TBitBtn;
          CDSet1NPEN_DCSN: TBCDField;
          CDSet1RETCOM_ALW: TBCDField;
          CDSet1RETCOM_D_MN: TBCDField;
          CDSet1CON_TRT_ALW: TBCDField;
          AdvExcel1: TAdvExcel;
          DBText4: TDBText;
    Bevel1: TBevel;
    RzPanel1: TRzPanel;
    rg_File: TRzRadioGroup;
    CDSet1OTH5_ALW: TBCDField;
    CDSet1SDAY_ALW: TBCDField;
    CDSet1SPARE_2: TBCDField;
    CDSet1SPARE_1: TBCDField;
    CDSet1STVAC_BON: TBCDField;
    dbtx_Wfare_alw: TDBText;
    dbtx_Sec_Alw: TDBText;
    dbtx_Other_Py3: TDBText;
    CDSet1OTHER_PY3: TBCDField;
    CDSet1WFARE_ALW: TBCDField;
    CDSet1BNS_ALW: TBCDField;
    dbtx_LTERM_ALW: TDBText;
    Label3: TLabel;
    lb_Other_Py2: TLabel;
    dbtx_Other_Py2: TDBText;
    lb_INCENTIVE: TLabel;
    dbtx_INCENTIVE: TDBText;
    Label6: TLabel;
    CDSet1INCENTIVE: TBCDField;
    lb_MNTR_ALW: TLabel;
    dbtx_MNTR_ALW: TDBText;
          procedure FormClose(Sender: TObject; var Action: TCloseAction);
          procedure bbt_ExitClick(Sender: TObject);
          procedure FormShow(Sender: TObject);
          procedure bbt_QueryClick(Sender: TObject);
          procedure ed_IdKeyDown(Sender: TObject; var Key: Word;
               Shift: TShiftState);
          procedure dblcbx_PycdKeyDown(Sender: TObject; var Key: Word;
               Shift: TShiftState);
          procedure FormKeyDown(Sender: TObject; var Key: Word;
               Shift: TShiftState);
          procedure lb_CommonClick(Sender: TObject);
          procedure sbt_NujukClick(Sender: TObject);
          procedure ed_IdChange(Sender: TObject);
          procedure ed_NmKeyPress(Sender: TObject; var Key: Char);
          procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
          procedure BitBtn1Click(Sender: TObject);
     private
          { Private declarations }
     public
          { Public declarations }
     end;

var
     GB8200S: TGB8200S;

implementation

uses GBDMT, GB8240T, GB1112T, GASPLHT, mUtils, mPayList;

{$R *.DFM}

procedure TGB8200S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
     GB8200S := nil;
     Action := caFree;
end;

procedure TGB8200S.bbt_ExitClick(Sender: TObject);
begin
     // 폼을 닫는다.
     GB8200S.Close;
end;

procedure TGB8200S.FormShow(Sender: TObject);
begin
     GBDMS.CDSet_Sysdate.Active := True;
     sped_Year.Text := GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').AsString;
     GBDMS.CDSet_Sysdate.Active := False;
     {지급병원은 '본원'이 기본적으로 나타나게}
     dblcbx_Hospi_Cls.KeyValue := '1';
     if GBDMS.CDSet_Py_Kind.Active = False then GBDMS.CDSet_Py_Kind.Active := True;
     if GBDMS.CDSet_Lg_Job.Active = False then GBDMS.CDSet_Lg_Job.Active := True;
     if GBDMS.Lockup_Query.Active = False then GBDMS.Lockup_Query.Active := True;
     if GBDMS.CDSet101.Active = False then GBDMS.CDSet101.Active := True;
     dblcbx_Pycd.KeyValue := '1';
end;

procedure TGB8200S.bbt_QueryClick(Sender: TObject);
begin
     if length(ed_Id.Text) < 7 then
     begin
          ShowMessage('개인번호 7자리를 정확히 입력하십시요.');
          ed_Id.SetFocus;
          Exit;
     end;

     try
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;
          //#+----------------------------------------------------------------------------+
          //#|      RPC Name        :                                 |
          //#|      Description     : 월별급여테이블을 조회한다.8200T에서 필요            |
          //#|      Relational Table: GBMOSALT                                            |
          //#+----------------------------------------------------------------------------+
          with CDSet1 do
          begin
               memo1.text := '';
               Sql.Clear;
               Sql.Add('   SELECT                                                             ');
               Sql.Add('           /*지급일자*/                           PY_DT,              ');
               Sql.Add('           /*지급월일*/ SUBSTRING(PY_DT,5,2)||''/''||SUBSTRING(PY_DT,7,2)  PY_MD, ');
               Sql.Add('           /*지급코드*/                           PY_CD,              ');
               Sql.Add('           /*병원구분*/                           HOSPI_CLS,          ');
               Sql.Add('           /*개인번호*/                           ID,                 ');
               Sql.Add('           /*마감여부*/                           END_CLS,            ');
               Sql.Add('           /*직종코드*/                           JOBTYPE_CD,         ');
               Sql.Add('           /*성명*/                               NM,                 ');
               Sql.Add('           /*주민등록번호*/                       SSN,                ');
               Sql.Add('           /*직종구분*/                           JOBTYPE1_CD,        ');
               Sql.Add('           /*직급코드*/                           POSRK_CD,           ');
               Sql.Add('           /*최신호봉*/                           NEW_PYSTEP,         ');
               Sql.Add('           /*구호봉*/                             OLD_PYSTEP,         ');
               Sql.Add('           /*현재직책코드*/                       CU_DUTY_CD,         ');
               Sql.Add('           /*책임회계단위코드*/                   COST_UNT_CD,        ');
               Sql.Add('           /*현호봉승급기준일자*/                 PYSTEP_DT,          ');
               Sql.Add('           /*입사일자*/                           IN_HOSPI_DT,        ');
               Sql.Add('           /*본봉100% --------금액사항 시작*/     PYMT_HUND,          ');
               Sql.Add('           /*본봉*/                               PYMT_BON,           ');
               Sql.Add('           /*직책수당*/                           DUTY_ALW,           ');
               Sql.Add('           /*직무수당*/                           JOB_ALW,            ');
               Sql.Add('           /*진료수당*/                           TRT_ALW,            ');
               Sql.Add('           /*지정진료수당*/                       PRTRT_ALW,          ');
               Sql.Add('           /*기술수당*/                           TECH_ALW,           ');
               Sql.Add('           /*출납수당*/                           MNTR_ALW,           ');
               Sql.Add('           /*별정수당*/                           SPEC_ALW,           ');
               Sql.Add('           /*감사수당*/                           AUDT_ALW,           ');
               Sql.Add('           /*비서수당*/                           SEC_ALW,            ');
               Sql.Add('           /*반장수당*/                           LDR_ALW,            ');
               Sql.Add('           /*정액수당*/                           FXMN_ALW,           ');
               Sql.Add('           /*장기근속수당*/                       LTERM_ALW,          ');
               Sql.Add('           /*가계보조수당*/                       LVSPRT_ALW,         ');
               Sql.Add('           /*급식보조비*/                         MEAL_SPRT_M,        ');
               Sql.Add('           /*교통보조비*/                         TRAF_SPRT_M,        ');
               Sql.Add('           /*가족수당*/                           FAMLY_ALW,          ');
               Sql.Add('           /*위험수당*/                           DNGR_ALW,           ');
               Sql.Add('           /*대우수당*/                           DWOO_ALW,           ');
               Sql.Add('           /*기타수당1*/                          OTH1_ALW,           ');
               Sql.Add('           /*기타수당2*/                          OTH2_ALW,           ');
               Sql.Add('           /*기타수당3*/                          OTH3_ALW,           ');
               Sql.Add('           /*기타수당3*/                          OTH5_ALW,           ');
               Sql.Add('           /*상여수당*/                           BNS_ALW,            ');               
               Sql.Add('           /*기타수당3*/                          SDAY_ALW,           ');
               Sql.Add('           /*선택적복지수당*/                     WFARE_ALW,          ');
               //Sql.Add('           /*초과금*/                             OTH_WFARE,          ');
               Sql.Add('           /*기타지급1*/                          OTHER_PY1,          ');
               Sql.Add('           /*기타지급2*/  (isnull(OTHER_PY2,0) + isnull(BOOK_MAGA,0)) OTHER_PY2,          ');
               Sql.Add('           /*급여조정*/                           OTHER_PY3,          ');
               Sql.Add('           /*중고학자금*/                         TEEN_FEE,           ');
               Sql.Add('           /*대학학비보조*/                       UNIV_SPRT,          ');
               Sql.Add('           /*업무보조비*/                         PRMT_ALW,           ');
               Sql.Add('           /*휴일근무수당*/                       HOLI_ALW,           ');
               Sql.Add('           /*시간외수당*/                         OT_ALW,             ');
               Sql.Add('           /*야간근무수당*/                       NGT_ALW,            ');
               Sql.Add('           /*통상야근수당*/                       NNGT_ALW,           ');
               Sql.Add('           /*시간제시간급*/                       PTM_PTMPY,          ');
               Sql.Add('           /*시간제ＯＴ수당*/                     PTM_OTPY,           ');
               Sql.Add('           /*상여금*/                             BNS,                ');
               Sql.Add('           /*특별상여금*/                         SPC_BNS,            ');
               Sql.Add('           /*체력단련비*/                         PTRAIN_MN,          ');
               Sql.Add('           /*정근수당*/                           ATT_ALW,            ');
               Sql.Add('           /*성과급*/                             INCNTIV,            ');
               Sql.Add('           /*연월차수당*/                         NOREST_ALW,         ');
               Sql.Add('           /*급여갑근세*/                         PY_GATAX,           ');
               Sql.Add('           /*급여세액공제*/                       PY_TAX_D,           ');
               Sql.Add('           /*급여기금출연금*/                     PY_FUND_MN,         ');
               Sql.Add('           /*갑근세징수액*/                       PY_GATAX_C,         ');
               Sql.Add('           /*급여주민세*/                         PY_RES_TAX,         ');
               Sql.Add('           /*상여갑근세*/                         BNS_GATAX,          ');
               Sql.Add('           /*상여세액공제*/                       BNS_TAX_D,          ');
               Sql.Add('           /*상여기금출연*/                       BNS_FUND_MN,        ');
               Sql.Add('           /*상여갑근세징수*/                     BNS_GATAX_C,        ');
               Sql.Add('           /*상여주민세*/                         BNS_RES_TAX,        ');
               Sql.Add('           /*재형저축*/                           JAEH_SVG,           ');
               Sql.Add('           /*근로자장기저축*/                     WKER_SVG,           ');
               Sql.Add('           /*농어촌특별세*/                       RURAL_TAX,          ');
               Sql.Add('           /*비과세*/                             EXEMPT,             ');
               Sql.Add('           /*교원공제금*/                         TEACH_MN,           ');
               Sql.Add('           /*교원공제대출*/                       TEACH_LND,          ');
               Sql.Add('           /*국민연금*/                           NPEN_MONY,          ');
               Sql.Add('           /*국민연금*/                           NPEN_DCSN,          ');
               Sql.Add('           /*의료보험료*/                         CAREINS_MN,         ');
               Sql.Add('           /*의료보험료*/                         SPARE_1,            ');
               Sql.Add('           /*의료보험료*/                         SPARE_2,            ');
               Sql.Add('           /*마을금고상환*/                       VILBNK_RPY,         ');
               Sql.Add('           /*노조회비*/                           UNFEE_DED,          ');
               Sql.Add('           /*기숙사비*/                           DON_DED,            ');
               Sql.Add('           /*장기발전기금*/                       LFUND_DED,          ');
               Sql.Add('           /*간호협회비*/                         ASCN_DED,           ');
               Sql.Add('           /*함수회비*/                           HAMSU_DED,          ');
               Sql.Add('           /*주차요금*/                           PARKI_DED,          ');
               Sql.Add('           /*은행대출상환*/                       BNKLN_DED,          ');
               Sql.Add('           /*기부금*/                             DONAT_MONY,         ');
               Sql.Add('           /*기타테니스*/ CASE JOBTYPE1_CD WHEN ''3'' THEN OTH_TENNIS ELSE 0 END  OTH_TENNIS1, ');
               Sql.Add('           /*기타의국*/                           OTH_DR,             ');
               Sql.Add('           /*기타내과임상*/                       OTH_INLAB,          ');
               Sql.Add('           /*기타공제금액1*/                      OTH_D_MN1,          ');
               Sql.Add('           /*기타공제금액2*/                      OTH_D_MN2,          ');
               Sql.Add('           /*정산예치금*/                         DEPOSIT,            ');
               Sql.Add('           /*의과치과회비*/CASE JOBTYPE1_CD WHEN ''2'' THEN OTH_TENNIS ELSE 0 END  OTH_TENNIS2,');
               Sql.Add('           /*고용보험*/                           EMP_INS,            ');
               Sql.Add('           /*산재보험*/                           INDI_INS,           ');
               Sql.Add('           /*공제액계*/                           D_MONY_SUM,         ');
               Sql.Add('           /*급여총액*/                           PY_T_SUM,           ');
               Sql.Add('           /*실수령액*/                           NETINCOM,           ');
               Sql.Add('           /*채권가압류*/                         CREDIT_FS,          ');
               Sql.Add('           /*당직비*/                             ONWTCH_MN,          ');
               Sql.Add('           /*명절휴가비*/                         TVAC_BON,           ');
               Sql.Add('           /*명절휴가비*/                         STVAC_BON,          ');
               Sql.Add('           /*연구보조비*/                         RSRCH_ALW,          ');
               Sql.Add('           /*국고교원보조*/                       NT_TEACH_S,         ');
               Sql.Add('           /*정액교육지원비*/                     FX_EDU_S,           ');
               Sql.Add('           /*교재연구비*/                         TEXT_RSRCH,         ');
               Sql.Add('           /*교수직연구비*/                       PROF_RSRCH,         ');
               Sql.Add('           /*교수직치과성과급*/                   PROF_DENBN,         ');
               Sql.Add('           /*명절근무수당*/                       TVAC_WKALW,         ');
               Sql.Add('           /*별정직책수당*/                       SP_C_ALW,           ');
               Sql.Add('           /*별정업무보조수당*/                   SP_P_ALW,           ');
               Sql.Add('           /*별정전문직수당*/                     SP_E_ALW,           ');
               Sql.Add('           /*별정전문직수당*/                     COO_TRT_ALW,        ');
               Sql.Add('           /*별정전문직수당*/                     CON_TRT_ALW,        ');
               Sql.Add('           /*별정전문직수당*/                     RETCOM_ALW,         ');
               Sql.Add('           /*별정전문직수당*/                     RETCOM_D_MN,        ');
               Sql.Add('           /*격려금*/                             INCENTIVE,          ');
               Sql.Add('                                                  NORMAL_SAL          ');
               if rg_File.ItemIndex = 0 then
                    Sql.Add('     FROM GBMOSALT                                                    ')
               else
                 //   Sql.Add('     FROM GBSASOCT                                                    ');
                   Sql.Add('     FROM GBCAMOSALT                                                    '); //2020.01.28
               Sql.Add('    WHERE PY_DT LIKE ' + '''' + Trim(sped_Year.Text) + ''' ||''%''    ');
               if Trim(dblcbx_Pycd.Text) <> '' then
                    Sql.Add('      AND PY_CD     =  ISNULL(ltrim(rtrim(' + '''' + dblcbx_Pycd.KeyValue + ''')) , PY_CD )  ');
               if Trim(dblcbx_Hospi_Cls.Text) <> '' then
                    Sql.Add('      AND HOSPI_CLS =  ISNULL(ltrim(rtrim(' + '''' + dblcbx_Hospi_Cls.KeyValue + ''')), HOSPI_CLS) ');
               if Trim(ed_Id.Text) <> '' then
                    Sql.Add('      AND ID        = ' + '''' + Trim(ed_Id.Text) + '''  ');
               Sql.Add('    ORDER BY PY_DT,PY_CD,HOSPI_CLS                              ');
               memo1.text := Sql.text;
               Open;
          end;
     finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
     if CDSet1.RecordCount < 1 then
          ShowMessage('해당 자료가 없습니다.');
end;

procedure TGB8200S.ed_IdChange(Sender: TObject);
begin
     {개인번호를 수정하면 ClientDataSet을 close한다.}
     CDSet1.Active := False;
     ed_Nm.Clear;
end;

procedure TGB8200S.ed_IdKeyDown(Sender: TObject; var Key: Word;
     Shift: TShiftState);
begin
    { if (key = vk_Return) and (Length(ed_Id.Text) = 7) then begin
          bbt_QueryClick(Sender);
     end; }
     if (Key = vk_Return) and (Length(Trim(ed_Id.Text)) > 0) then
     begin
          GB1112S := TGB1112S.Create(Self);
          try
               GASPLHS := TGASPLHS.create(Application);
               GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
               GASPLHS.Show;
               GASPLHS.Refresh;
               GB1112S := TGB1112S.Create(Application);
               with GB1112S.CDSetnm do
               begin
                    Sql.Clear;
                    Sql.Add(' SELECT * FROM GAINSAMT                            ');
                    Sql.Add(' WHERE ((ID =' + '''' + Trim(ed_Id.Text) + ''') or ');
                    Sql.Add('       (NM =' + '''' + Trim(ed_Id.Text) + ''') )   ');
                    Open;
               end;
          finally
               GASPLHS.Hide;
               GASPLHS.Free;
          end;

          if GB1112S.CDSetnm.IsEmpty then
          begin
               ShowMessage('조회하고자 하는 직원명과 같은 이름의 자료가 ' + #13 +
                    '인사마스터에 없습니다 !');
               GB1112S.Free;
               Exit;
          end;
                //동명이인이 없을경우 조회한다
          if ( GB1112S.CDSetnm.RecordCount = 1 ) then
          begin
              ed_ID.Text := GB1112S.CDSetnm.FieldByName('ID').AsString;
              ed_Nm.Text := GB1112S.CDSetnmNM.Value;
              GB1112S.Free;
              bbt_QueryClick(Sender);
              Exit;
          end;
              //동명이인이 있을 경우 화면을 띄운다
          if GB1112S.ShowModal = mrOk then
          begin
               ed_ID.Text := GB1112S.CDSetnm.FieldByName('ID').AsString;
               ed_Nm.Text := GB1112S.CDSetnmNM.Value;
               GB1112S.Free;
          end;
          bbt_QueryClick(Sender);
     end;
end;

procedure TGB8200S.dblcbx_PycdKeyDown(Sender: TObject; var Key: Word;
     Shift: TShiftState);
begin
     if Key = vk_delete then
     begin
          (Sender as TDBLookupCombobox).CloseUp(True);
          (Sender as TDBLookupCombobox).keyValue := '';
     end;
end;

procedure TGB8200S.FormKeyDown(Sender: TObject; var Key: Word;
     Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
     if key = VK_F4 then
     begin
          ed_Id.Text := '';
          CDSet1.Active := False;
          ed_Id.SetFocus;
     end;
     {F5를 누르면 carrot이 ed_Id로 이동}
     if key = VK_F5 then
     begin
          ed_Id.SetFocus;
          ed_Id.SelectAll;
     end;
end;

procedure TGB8200S.lb_CommonClick(Sender: TObject);
var
     s_MonyNm, s_sbt_Nm: string;
     i: Integer;
begin
     {급여금액항목 label click시마다 해당항목의 바탕색과
        font색깔이 반전되도록 함}
     s_MonyNm := (Sender as TControl).Hint;
     s_MonyNm := 'dbtx_' + s_MonyNm;
     s_sbt_Nm := (Sender as TControl).Name;

     DBCtrlGrid1.SetFocus;

     for i := 0 to (ComponentCount - 1) do
          {SPEEDBUTTON의 FontStyle을 바꿔주는 루틴}
          if (Components[i] is TLabel) then
          begin
               if (Components[i].Name = s_sbt_Nm) then
                    TLabel(Components[i]).Font.Style := [fsItalic]
               else
                    TLabel(Components[i]).Font.Style := [];
          end
               {DBTEXT의 바탕색과 글자색을 바꿔주는 루틴}
          else if (Components[i] is TDBText) then
          begin
               if (Components[i].Name = s_MonyNm) then
               begin
                    TDBText(Components[i]).Color := clYellow;
                    TDBText(Components[i]).Font.Size := 11;
                    TDBText(Components[i]).Font.Style := [fsBold, fsUnderline];
               end
               else
               begin
                    TDBText(Components[i]).Color := clWindow;
                    TDBText(Components[i]).Font.Size := 10;
                    TDBText(Components[i]).Font.Style := [];
               end;
          end;

     DBCtrlGrid1.Refresh;
end;

procedure TGB8200S.sbt_NujukClick(Sender: TObject);
begin
     if (Length(ed_Id.Text) > 0) then
     begin
          if MessageDlg('개인번호 → ' + ed_Id.Text + #13 +
               '성명 → ' + dbed_Nm.Text + ' 의' + #13 +
               '급여누적사항을 조회하시겠습니까?',
               mtConfirmation, [mbYes, mbNo], 0) = mrNo then
               Exit;
     end;

     if GB8240S = nil then
     begin
          GB8240S := TGB8240S.Create(Application);
          GB8240S.Show;
     end
     else
     begin
          GB8240S.WindowState := wsNormal;
          GB8240S.Show;
     end;

     if (length(GB8200S.ed_Id.Text) > 0) then
     begin
          {월별과 누적중 누적을 선택한 상태로}
          GB8240S.rg_File.ItemIndex := 1;
          {전체와 개인중 개인을 선택한 상태로}
          GB8240S.rg_Query_Cls.ItemIndex := 1;
          GB8240S.gbx_Id.Visible := True;
          if (GB8200S.ed_Id.Text <> GB8240S.ed_Id.Text) then
          begin
               GB8240S.ed_Id.Text := GB8200S.ed_Id.Text;
               gb8240s.bbt_QueryClick(Sender);
          end;
     end;

end;

procedure TGB8200S.ed_NmKeyPress(Sender: TObject; var Key: Char);
begin
     if (Key = #13) and (Length(Trim(ed_NM.Text)) > 0) then
     begin
          GB1112S := TGB1112S.Create(Self);
          try
               GASPLHS := TGASPLHS.create(Application);
               GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
               GASPLHS.Show;
               GASPLHS.Refresh;
               GB1112S := TGB1112S.Create(Application);
               with GB1112S.CDSetnm do
               begin
                    Sql.Clear;
                    Sql.Add(' SELECT * FROM GAINSAMT ');
                    Sql.Add(' WHERE NM LIKE ' + '''' + Trim(ed_Nm.Text) + '%'' ');
                    Open;
               end;
          finally
               GASPLHS.Hide;
               GASPLHS.Free;
          end;

          if GB1112S.CDSetnm.IsEmpty then
          begin
               ShowMessage('조회하고자 하는 직원명과 같은 이름의 자료가 ' + #13 +
                    '인사마스터에 없습니다 !');
               GB1112S.Free;
               Exit;
          end;

          (*동명이인이 없을 경우 바로 조회하려면 remark를 뺀다. From
              if ( GB1112S.CDSetnm.RecordCount = 1 ) then
              begin
                ed_ID.Text := GB1112S.CDSetnm.FieldByName('ID').AsString;
                ed_Nm.Text := GB1112S.CDSetnmNM.Value;
                bbt_QueryClick(Sender);
                GB1112S.Free;
                Exit;
              end;
            동명이인이 없을 경우 바로 조회하려면 remark를 뺀다. To*)

              //동명이인이 있을 경우 화면을 띄운다
          if GB1112S.ShowModal = mrOk then
          begin
               ed_ID.Text := GB1112S.CDSetnm.FieldByName('ID').AsString;
               ed_Nm.Text := GB1112S.CDSetnmNM.Value;
               bbt_QueryClick(Sender);
          end;
          GB1112S.Free;
     end;
end;

procedure TGB8200S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
     if GBDMS.CDSet_Py_Kind.Active = True then GBDMS.CDSet_Py_Kind.Active := False;
     if GBDMS.CDSet_Lg_Job.Active = True then GBDMS.CDSet_Lg_Job.Active := False;
     if GBDMS.Lockup_Query.Active = True then GBDMS.Lockup_Query.Active := False;
     if GBDMS.CDSet101.Active = True then GBDMS.CDSet101.Active := False;
end;

procedure TGB8200S.BitBtn1Click(Sender: TObject);
var
     i: LongInt;
     iRow, iCol: integer;
     Cnt: Integer;
     sDate, gJobtype: string;
begin

     AdvExcel1.Connect;
     if not AdvExcel1.Connected then
     begin
          MessageDlg('Excel을 찾을수 없습니다.', mtError, [mbOk], 0);
          Exit;
     end;

     try
          Screen.Cursor := crHourGlass;
          Application.ProcessMessages;

          AdvExcel1.StartTable;
          with CDSet1 do
          begin
               if Active = False then
               begin
                    Showmessage('먼저 조회 후 처리 하시기 바랍니다. ');
                    Exit;
               end;
               First;
               DisableControls;
               iRow := 1;
               Cnt := 1;

               for iCol := 0 to FieldCount - 1 do
               begin //Dataset의 Fields DisplayWidth 를 이용하여 Excel의 Head를 쓴다
                    if (Fields[iCol].tag = 1) then
                    begin
                         // Title
                         AdvExcel1.PutStrAt(iRow, Cnt, Fields[iCol].DisplayName);
                         Inc(Cnt);
                    end;
               end;
               iRow := 2;

               First;
               while not EOF do
               begin
                    Cnt := 1;
                    for iCol := 0 to FieldCount - 1 do
                    begin
                         if (Fields[iCol].tag = 0) then
                         begin
                              Continue;
                         end;

                         if (Pos('DTE', UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
                              AdvExcel1.PutStrAt(iRow, Cnt, InsertBar(Fields[iCol].AsString))
                         else if (Pos('SSN', UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
                              AdvExcel1.PutStrAt(iRow, Cnt, Copy(Fields[iCol].AsString, 1, 6) + '-' + Copy(Fields[iCol].AsString, 7, 7))
                         else
                              AdvExcel1.PutStrAt(iRow, Cnt, Fields[iCol].AsString);

                         Inc(Cnt);

                    end;
                    Next;
                    iRow := iRow + 1; //다음 row로 이동
               end;
          end;
     finally
          AdvExcel1.EndTable;
          AdvExcel1.Disconnect;
          Screen.Cursor := crDefault;
     end;
end;

end.

