unit GB11101T;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   ExtCtrls,
   Spin,
   StdCtrls,
   Mask,
   ComCtrls,
   Grids,
   DBGrids,
   Buttons,
   Db,
   ADODB,
   SERPCOMM,
   DBCtrls,
   BaseGrid,
   AdvGrid,
   //sButtonControl, sCustomButton,
   GradRoundBtn, NumEdit, RzPanel, AdvObj;

type
   TGB11101S = class(TForm)
      DS1: TDataSource;
      DS_Sudang: TDataSource;
      DS_Debt: TDataSource;
      StatusBar1: TStatusBar;
      DS_Insa: TDataSource;
      DS_NPEN: TDataSource;
      Timer1: TTimer;
      Timer2: TTimer;
      DS_Retn: TDataSource;
      CDSet1: TADOQuery;
      CDSet_Insa: TADOQuery;
      CDSet_InsaID: TStringField;
      CDSet_InsaNM: TStringField;
      CDSet_InsaSSN: TStringField;
      CDSet_InsaJOBTYPE_CD: TStringField;
      CDSet_InsaPOSRK_CD: TStringField;
      CDSet_InsaPYSTEP: TStringField;
      CDSet_InsaDUTY_CD1: TStringField;
      CDSet_InsaDEPT_CD: TStringField;
      CDSet_InsaPYSTEP_DTE: TStringField;
      CDSet_InsaIN_DTE: TStringField;
      CDSet_InsaJOB_CD: TStringField;
      CDSet_InsaADDR_ZIP: TStringField;
      CDSet_InsaADDR: TStringField;
      CDSet_Debt: TADOQuery;
      CDSet_DebtCNT: TIntegerField;
      CDSet_Sudang: TADOQuery;
      CDSet_SudangITM_LAR_CD: TStringField;
      CDSet_SudangITM_SMA_CD: TStringField;
      CDSet_SudangKOR_NM: TStringField;
      CDSet_SudangITM_MN: TFloatField;
      CDSet_SudangITM_OLDMN: TFloatField;
      CDSet_SudangITM_NM: TStringField;
      CDSet_SudangEDIT_DT: TStringField;
      CDSet_SudangEDIT_ID: TStringField;
      CDSet_NPEN: TADOQuery;
      CDSet_NPENNPEN_GRCD: TStringField;
      CDSet_NPENFR_MONY: TFloatField;
      CDSet_NPENTO_MONY: TFloatField;
      CDSet_NPENSTD_MONY: TFloatField;
      CDSet_NPENNPEN_MONY: TFloatField;
      CDSet_Retn: TADOQuery;
      CDSet_RetnLu_Bnk_Nm: TStringField;
      CDSet_RetnRET_PNO: TStringField;
      CDSet_RetnRET_CP: TStringField;
      CDSet_InsaMID_RET_DT: TStringField;
      CDSet_InsaADJMT_DT: TStringField;
      CDSet_InsaADDR2: TStringField;
      Panel1: TPanel;
      Panel2: TPanel;
      Panel3: TPanel;
      Panel4: TPanel;
      ADOQuery1: TADOQuery;
      CDSet_InsaPREV_ID: TStringField;
      CDSet_InsaPTM_WKTM: TBCDField;
      CDSet1ID: TStringField;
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
      CDSet1ENTR_CLS_CD: TStringField;
      CDSet1OLD_ID: TStringField;
      CDSet1RINSU_CP: TStringField;
      CDSet1RINSU_NO: TStringField;
      CDSet1RET_PEN_CP: TStringField;
      CDSet1RET_PEN_NO: TStringField;
      CDSet1PYBON_CLS: TStringField;
      CDSet1OTH_CLS: TStringField;
      CDSet1SPSE: TStringField;
      CDSet1DTAX_SPRT: TIntegerField;
      CDSet1SPRT: TIntegerField;
      CDSet1ROLD_SPRT: TIntegerField;
      CDSet1CRIPPLE: TIntegerField;
      CDSet1F_HUSEH: TStringField;
      CDSet1NO_HOUSE: TStringField;
      CDSet1DINCME_D: TStringField;
      CDSet1SPARE_1: TBCDField;
      CDSet1SPARE_2: TBCDField;
      CDSet1DUTY_ALWCD: TStringField;
      CDSet1TECH_ALWCD: TStringField;
      CDSet1MNTR_ALWCD: TStringField;
      CDSet1SPEC_ALWCD: TStringField;
      CDSet1SP_C_ALWCD: TStringField;
      CDSet1SP_P_ALWCD: TStringField;
      CDSet1SP_E_ALWCD: TStringField;
      CDSet1AUDT_ALWCD: TStringField;
      CDSet1SEC_ALWCD: TStringField;
      CDSet1LDR_ALWCD: TStringField;
      CDSet1FXMN_ALWCD: TStringField;
      CDSet1DNGR_ALWCD: TStringField;
      CDSet1DWOO_ALWCD: TStringField;
      CDSet1PRMT_ALWCD: TStringField;
      CDSet1OTH1_ALWCD: TStringField;
      CDSet1OTH2_ALWCD: TStringField;
      CDSet1OTH3_ALWCD: TStringField;
      CDSet1OTH4_ALWCD: TStringField;
      CDSet1OTH5_ALWCD: TStringField;
      CDSet1UNFEE_DEDCD: TStringField;
      CDSet1DON_DEDCD: TStringField;
      CDSet1LFUND_DEDCD: TStringField;
      CDSet1ASCN_DEDCD: TStringField;
      CDSet1HAMSU_DEDCD: TStringField;
      CDSet1PARKI_DEDCD: TStringField;
      CDSet1BNKLN_DEDCD: TStringField;
      CDSet1TENI_DEDCD: TStringField;
      CDSet1DOCT_DEDCD: TStringField;
      CDSet1IMMI_DEDCD: TStringField;
      CDSet1OTH1_DEDCD: TStringField;
      CDSet1OTH2_DEDCD: TStringField;
      CDSet1OTH3_DEDCD: TStringField;
      CDSet1OTH4_DEDCD: TStringField;
      CDSet1OTH5_DEDCD: TStringField;
      CDSet1MIDDLE_CLS: TStringField;
      CDSet1HIGH_CLS: TStringField;
      CDSet1UNIV_FEE: TBCDField;
      CDSet1WK_ABS_CLS: TStringField;
      CDSet1WK_CUT_CLS: TStringField;
      CDSet1WK_CUT_FDT: TStringField;
      CDSet1WK_CUT_TDT: TStringField;
      CDSet1WK_SIC_CLS: TStringField;
      CDSet1WK_SIC_FDT: TStringField;
      CDSet1WK_SIC_TDT: TStringField;
      CDSet1WK_SUS_CLS: TStringField;
      CDSet1WK_SUS_FDT: TStringField;
      CDSet1WK_SUS_TDT: TStringField;
      CDSet1WK_EDU_CLS: TStringField;
      CDSet1WK_EDU_FDT: TStringField;
      CDSet1WK_EDU_TDT: TStringField;
      CDSet1WK_PA_CLS: TStringField;
      CDSet1WK_PA_FDT: TStringField;
      CDSet1WK_PA_TDT: TStringField;
      CDSet1PA_PL_CLS: TStringField;
      CDSet1WK_SSP_CLS: TStringField;
      CDSet1WK_SSP_FDT: TStringField;
      CDSet1WK_SSP_TDT: TStringField;
      CDSet1WK_OTH1: TStringField;
      CDSet1WK_OTH1_FDT: TStringField;
      CDSet1WK_OTH1_TDT: TStringField;
      CDSet1WK_OTH2: TStringField;
      CDSet1WK_OTH3: TStringField;
      CDSet1OT_HOL_WK: TIntegerField;
      CDSet1OT_OVR_TM: TIntegerField;
      CDSet1OT_NGT_TM: TIntegerField;
      CDSet1OT_NORMAL: TIntegerField;
      CDSet1OT_PTM_OTM: TIntegerField;
      CDSet1OT_TM1: TIntegerField;
      CDSet1OT_TM2: TIntegerField;
      CDSet1OT_TM3: TIntegerField;
      CDSet1OT_TM4: TIntegerField;
      CDSet1ABS_DAYS: TIntegerField;
      CDSet1OTH_PY1: TBCDField;
      CDSet1OTH_PY2: TBCDField;
      CDSet1TEEN_FEE: TBCDField;
      CDSet1TEACH_NO: TStringField;
      CDSet1TEACH_NUM: TIntegerField;
      CDSet1TEACH_MN: TBCDField;
      CDSet1TEACH_LND: TBCDField;
      CDSet1NPEN_MONY: TBCDField;
      CDSet1NPEN_GRCD: TStringField;
      CDSet1NPEN_DCSN: TBCDField;
      CDSet1OTH_D_MN1: TBCDField;
      CDSet1OTH_D_MN2: TBCDField;
      CDSet1DEPOSIT: TBCDField;
      CDSet1CAREINS_NO: TStringField;
      CDSet1PY_BNK_CD1: TStringField;
      CDSet1PY_BOOK_1: TStringField;
      CDSet1PY_BNK_CD2: TStringField;
      CDSet1PY_BOOK_2: TStringField;
      CDSet1B_RATE: TBCDField;
      CDSet1RET_M_NY: TStringField;
      CDSet1RET_DT: TStringField;
      CDSet1EDIT_DT: TStringField;
      CDSet1EDIT_ID: TStringField;
      CDSet1POWER_CLS: TStringField;
      CDSet1PWD: TStringField;
      CDSet1JOB_CD: TStringField;
      CDSet1ADDR_ZIP: TStringField;
      CDSet1ADDR: TStringField;
      CDSet1GO_GAIN_DT: TStringField;
      CDSet1GO_LOSE_DT: TStringField;
      CDSet1DLV_DTE: TStringField;
      CDSet1YRPAY_YN: TStringField;
      CDSet1MAIL_YN: TStringField;
      CDSet1WOBO_MN: TBCDField;
      CDSet1HAMSU_DED: TBCDField;
      CDSet1RET_M_NY2: TStringField;
      CDSet1OLDID: TStringField;
      CDSet_CARE: TADOQuery;
      DS_CARE: TDataSource;
      CDSet_CAREADJMT_DT: TStringField;
      CDSet_CAREWK_P_SUM: TFloatField;
      CDSet_CARECARE_MONY: TFloatField;
    CDSet1JD_ALWCD: TStringField;
    CDSet1OT_HOL_TM: TIntegerField;
    RzGroupBox1: TRzGroupBox;
    Panel5: TPanel;
    Label21: TLabel;
    Label27: TLabel;
    Label35: TLabel;
    bbt_Insert: TGradRoundBtn;
    BitBtn1: TGradRoundBtn;
    RzGroupBox2: TRzGroupBox;
    AdvStringGrid1: TAdvStringGrid;
    AdvStringGrid2: TAdvStringGrid;
    RzPanel1: TRzPanel;
    RzPanel2: TRzPanel;
    RzGroupBox3: TRzGroupBox;
    RzPanel3: TRzPanel;
    Panel6: TPanel;
    RzGroupBox4: TRzGroupBox;
    RzPanel4: TRzPanel;
    Panel7: TPanel;
    RzGroupBox5: TRzGroupBox;
    RzPanel5: TRzPanel;
    Label66: TLabel;
    Label67: TLabel;
    dbed_Univ_Fee: TDBEdit;
    DBEdit1: TDBEdit;
    Label6: TLabel;
    dbed_Ot_Hol_Wk: TDBEdit;
    Label17: TLabel;
    dbed_Ot_Ovr_Tm: TDBEdit;
    dbed_Ot_Ptm_Wtm: TDBEdit;
    Label36: TLabel;
    Label37: TLabel;
    dbed_Ot_Ptm_Otm: TDBEdit;
    Label38: TLabel;
    dbed_Ot_Tm2: TDBEdit;
    Label55: TLabel;
    Label70: TLabel;
    Label72: TLabel;
    Label44: TLabel;
    Label45: TLabel;
    Label46: TLabel;
    Label47: TLabel;
    Label48: TLabel;
    Label75: TLabel;
    Label76: TLabel;
    Label77: TLabel;
    Label79: TLabel;
    Label32: TLabel;
    Label24: TLabel;
    Label41: TLabel;
    Label42: TLabel;
    Label43: TLabel;
    Label54: TLabel;
    Label56: TLabel;
    dbed_Cut_F: TDBEdit;
    dbed_Pa_T: TDBEdit;
    dblcbx_Pa_Pl_Cls: TDBLookupComboBox;
    dbed_Abs_Days: TDBEdit;
    dbed_Pa_Cls: TDBEdit;
    dbed_Wk_Oth2: TDBEdit;
    dbed_Cut_T: TDBEdit;
    dbed_Sic_F: TDBEdit;
    dbed_Sic_T: TDBEdit;
    dbed_Sus_F: TDBEdit;
    dbed_Ssp_F: TDBEdit;
    dbed_Sus_T: TDBEdit;
    dbed_Ssp_T: TDBEdit;
    dbed_Pa_F: TDBEdit;
    dbed_Cut_Cls: TDBEdit;
    dbed_Sic_Cls: TDBEdit;
    dbed_Sus_Cls: TDBEdit;
    dbed_Ssp_Cls: TDBEdit;
    dbed_Oth1_F: TDBEdit;
    dbed_Oth1_T: TDBEdit;
    dbed_Wk_Oth3: TDBEdit;
    dbed_Edu_F: TDBEdit;
    dbed_Edu_T: TDBEdit;
    dbed_Edu_Cls: TDBEdit;
    dbEditpa_pl_cls: TDBEdit;
    MaskEdit1: TMaskEdit;
    RzPanel6: TRzPanel;
    RzGroupBox6: TRzGroupBox;
    RzPanel7: TRzPanel;
    Label64: TLabel;
    Label8: TLabel;
    Label26: TLabel;
    Label31: TLabel;
    Label7: TLabel;
    Label15: TLabel;
    Label1: TLabel;
    Label33: TLabel;
    Label51: TLabel;
    Label52: TLabel;
    Label23: TLabel;
    Label30: TLabel;
    Label40: TLabel;
    Label39: TLabel;
    bbt_CareCal: TGradRoundBtn;
    Label3: TLabel;
    dbed_Deposit: TDBEdit;
    dbed_Careins_No: TDBEdit;
    dbed_Py_Book_1: TDBEdit;
    dblcbx_Bank1: TDBLookupComboBox;
    dbed_RinSuNo: TDBEdit;
    dblcbx_Rinsu_Cp: TDBLookupComboBox;
    dbed_Npen_Mony: TDBEdit;
    dbed_Oth_D_Mn_1: TDBEdit;
    dbed_Oth_D_Mn_2: TDBEdit;
    dbed_Oth_Py1: TDBEdit;
    dbed_Ret_Pno: TDBEdit;
    dbed_Lu_Bnk_Nm: TDBEdit;
    dbEditBnk_cd1: TDBEdit;
    dbEditrisu_cp: TDBEdit;
    DBEdit2: TDBEdit;
    DBEdit5: TDBEdit;
    Edit_Care: TEdit;
    DBEdit4: TDBEdit;
    CDSet1RET_M_NY_B: TStringField;
    CDSet1UNPAY_DAYS: TIntegerField;
    CDSet1RETRO_DAYS: TIntegerField;
    CDSet1OT_PTM_WTM: TBCDField;
    CDSet1SDAY_ALWCD: TStringField;
    Panel8: TPanel;
    GroupBox1: TGroupBox;
    Label57: TLabel;
    Label59: TLabel;
    Label62: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label22: TLabel;
    Label49: TLabel;
    Label50: TLabel;
    DBEdit9: TDBEdit;
    DBEdit10: TDBEdit;
    DBEdit14: TDBEdit;
    gbx_Main: TGroupBox;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label16: TLabel;
    Label14: TLabel;
    Label25: TLabel;
    Label29: TLabel;
    Label18: TLabel;
    Label2: TLabel;
    Label34: TLabel;
    Label20: TLabel;
    Label80: TLabel;
    Label28: TLabel;
    lb_JobNm: TLabel;
    Label58: TLabel;
    Label53: TLabel;
    dblcbx_Posrk_Cd: TDBLookupComboBox;
    cbx_DutyNm: TComboBox;
    dblcbx_Jobtype_Cd: TDBLookupComboBox;
    dblcbx_Cu_Duty_Cd: TDBLookupComboBox;
    dbEdit_Cu_Duty_Cd: TDBEdit;
    dbed_Ret_Dt: TDBEdit;
    dbed_Sprt: TDBEdit;
    dbed_Dtax_Sprt: TDBEdit;
    dbed_Oldid: TDBEdit;
    dbed_Pystep_Dt: TDBEdit;
    dbed_Jobtype1_Cd: TDBEdit;
    dbed_Spse: TDBEdit;
    dbed_Debt_Cnt: TDBEdit;
    dbed_Job_Cd: TDBEdit;
    dbed_Mid_Ret_Dt: TDBEdit;
    dbEditJobType: TDBEdit;
    dbeditPoskcd: TDBEdit;
    dbeditcost_unt_cd: TDBEdit;
    DBLookupComboBox1: TDBLookupComboBox;
    DBLookupComboBox2: TDBLookupComboBox;
    DBEdit7: TDBEdit;
    DBEdit8: TDBEdit;
    nedtAnSal: TNumEdit;
    gbx_Condition: TGroupBox;
    Label85: TLabel;
    Label84: TLabel;
    Label19: TLabel;
    sbt_1111: TSpeedButton;
    Label9: TLabel;
    bbt_Query: TGradRoundBtn;
    bbt_Save: TGradRoundBtn;
    bbt_Delete: TGradRoundBtn;
    bbt_Exit: TGradRoundBtn;
    dbed_Nm: TDBEdit;
    ed_Nm: TEdit;
    ed_Id: TEdit;
    dbed_Inhospid: TDBEdit;
    dbed_Ssn: TDBEdit;
    BitBtn2: TBitBtn;
    nedtFamilyCnt: TNumEdit;
    Label60: TLabel;
    DBEdit3: TDBEdit;
    CDSet1D_LAZY_DAYS: TIntegerField;
    Label61: TLabel;
    DBEdit6: TDBEdit;
    CDSet1BBNS_ALW: TBCDField;
    Label63: TLabel;
    et_email: TEdit;
    Query: TADOQuery;
    ADOQuery2: TADOQuery;
    Label90: TLabel;
    BQuery: TADOQuery;
    AQuery: TADOQuery;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_ExitClick(Sender: TObject);
      procedure bbt_QueryClick(Sender: TObject);
      procedure ed_IdExit(Sender: TObject);
      procedure ed_IdKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure bbt_SaveClick(Sender: TObject);
      procedure bbt_DeleteClick(Sender: TObject);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure ed_IdChange(Sender: TObject);
      procedure dbed_Jobtype1_CdChange(Sender: TObject);
      procedure dblcbx_Jobtype_CdClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure dbed_Cut_FEnter(Sender: TObject);
      procedure dbed_InhospidEnter(Sender: TObject);
      procedure dbed_Ret_DtEnter(Sender: TObject);
      procedure sbt_Go_DeleteClick(Sender: TObject);
      procedure DBLcbxKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure sbt_1111Click(Sender: TObject);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure FormKeyPress(Sender: TObject; var Key: Char);
      procedure dtp_Dt1Change(Sender: TObject);
      procedure dtp_InHospiDtChange(Sender: TObject);
      procedure ed_NmKeyPress(Sender: TObject; var Key: Char);
      procedure Timer1Timer(Sender: TObject);
      procedure Timer2Timer(Sender: TObject);
      procedure dblcbx_Jobtype_CdKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure CDSet1JOBTYPE_CDChange(Sender: TField);
      procedure DBLcbxClick(Sender: TObject);
      procedure DBLcbxEnter(Sender: TObject);
      procedure DBEditEnter(Sender: TObject);
      procedure DBEditExit(Sender: TObject);
      procedure CDSet1NEW_PYSTEPChange(Sender: TField);
      procedure CDSet1BeforeEdit(DataSet: TDataSet);
      procedure CDSet1COST_UNT_CDChange(Sender: TField);
      procedure cbx_DutyNmKeyPress(Sender: TObject; var Key: Char);
      procedure CDSet1BeforePost(DataSet: TDataSet);
      procedure dbEdit_Cu_Duty_CdEnter(Sender: TObject);
      procedure dbEdit_Cu_Duty_CdChange(Sender: TObject);
      procedure cbx_DutyNmCloseUp(Sender: TObject);
      procedure dbEditBnk_cd1Change(Sender: TObject);
      procedure dbEditrisu_cpChange(Sender: TObject);
      procedure dbEditpa_pl_clsChange(Sender: TObject);
      procedure ed_NmEnter(Sender: TObject);
      procedure DBLookupComboBox1Click(Sender: TObject);
      procedure DBLookupComboBox1KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure AdvStringGrid1CanEditCell(Sender: TObject; ARow,
         ACol: Integer; var CanEdit: Boolean);
      procedure AdvStringGrid1CheckBoxClick(Sender: TObject; ACol,
         ARow: Integer; State: Boolean);
      procedure AdvStringGrid2CheckBoxClick(Sender: TObject; ACol,
         ARow: Integer; State: Boolean);
      procedure AdvStringGrid2CanEditCell(Sender: TObject; ARow,
         ACol: Integer; var CanEdit: Boolean);
      procedure bbt_InsertClick(Sender: TObject);
      procedure BitBtn1Click(Sender: TObject);
      procedure AdvStringGrid1ClickCell(Sender: TObject; ARow,
         ACol: Integer);
      procedure BitBtn2Click(Sender: TObject);
      procedure dbed_Oth1_TChange(Sender: TObject);
      procedure bbt_CareCalClick(Sender: TObject);
   private
      { Private declarations }
      sRCROW, SelectRow: Integer;
      s_New, iResult: string;
      st_DeptCd: TStringList;
      st_DutyCd: TStringList;
      s_CurTime: string;                          {시스템 날짜와 시각을 알려주기 위한 변수}
      sOldText: string;                           {dblookupcombobox의 이전값을 받기위한 변수}
      s_New_To_Old: string;                       {현호봉값을 구호봉에 넣어주기위한 변수}
      mail: String;
      function  TQueryCDSetSelect_Routine(m_pCode: string): Integer;
      function  TQueryCDSet_InsaSelect_Routine(m_pCode: string): Integer;
      function  TQueryCDSet_SudangSelect_Routine(m_pCode: string): Integer;
      function  TQueryCDSet_DeptSelect_Routine(m_pCode: string): Integer;
      function  GetAnsal(ID: String): Integer;
      function  GetFamilySudang(ID, nDte: String): Integer;
      function  ChkEditInfo: Boolean;

      procedure AdvString2_Insert_Procedure;
      procedure AdvString2_Insert_Pro(sCode, GValue: string);
      procedure Editing_Table_Procedure(nRow: Integer; nValue: string);
      procedure Clear_StringGrid;

   public
      { Public declarations }
      DField: TField;
      RField: TField;                             {DBLookupCombobox의 값을 지우기 위한 field}
   end;

var
   GB11101S: TGB11101S;

implementation

uses GBDMT,
   GB1111T,
   GB1112T,
   mUtils,
   PCLASS1,
   PCLASS2,
   GASPLHT,
   comfunc; //, GB1110T;

const                                             {상수 선언부분 - 교원공제 관련}
   I_Tmax = 700;                                  {교원공제 최대한계 구좌수. 변경시 값을 바꾸면 됨}
   I_Unit_Mony = 600;                             {교원공제 구좌당 단가. 변경시 값을 바꾸면 됨}

   G_MAXLEN = 6;
   T_MAXLEN = 7;

const
  Insa_SQL_s00 = 'SELECT EMAIL_ADDR e_mail FROM GAINSAMT WHERE ID = :ID';
  Insa_SQL_s01 = 'SELECT e_mail FROM GAINSAMT_VIEW WHERE ID = :ID';
  Insa_SQL_u00 = 'UPDATE GAINSAMT_VIEW SET e_mail=:e_mail WHERE ID = :ID';

   {$R *.DFM}

procedure TGB11101S.FormShow(Sender: TObject);
begin
   lb_JobNm.Caption := '';
   nedtAnSal.Clear;
   SelectRow := 0;

   if GBDMS.CDSet005.Active = False then
      GBDMS.CDSet005.Active := True;

   if GBDMS.CDSet_Pyitm_Sudang.Active = False then
      GBDMS.CDSet_Pyitm_Sudang.Active := True;
   if GBDMS.CDSet_Pyitm_Gongje.Active = False then
      GBDMS.CDSet_Pyitm_Gongje.Active := True;
   if GBDMS.CDSet_Ded_Nm.Active = False then
      GBDMS.CDSet_Pyitm_Gongje.Active := True;
   if GBDMS.CDSet_Su_Nm.Active = False then
      GBDMS.CDSet_Su_Nm.Active := True;

   if GBDMS.CDSet_Pyitm_Gongje.Active = False then
      GBDMS.CDSet_Pyitm_Gongje.Active := True;
   if GBDMS.CDSet_Ded_Nm.Active = False then
      GBDMS.CDSet_Ded_Nm.Active := True;
   if GBDMS.CDSet_Su_Nm.Active = False then
      GBDMS.CDSet_Su_Nm.Active := True;

   if GBDMS.CDSet_Middle.Active = False then
      GBDMS.CDSet_Middle.Active := True;
   if GBDMS.CDSet_High.Active = False then
      GBDMS.CDSet_High.Active := True;
   if GBDMS.CDSet_Bank1.Active = False then
      GBDMS.CDSet_Bank1.Active := True;

   if GBDMS.CDSet007.Active = False then
      GBDMS.CDSet007.Active := True;
   if GBDMS.CDSet008.Active = False then
      GBDMS.CDSet008.Active := True;

   if GBDMS.CDSet009.Active = False then
      GBDMS.CDSet009.Active := True;


   if GBDMS.CDSet098.Active = False then
      GBDMS.CDSet098.Active := True;

   st_DeptCd := TStringList.Create;
   st_DutyCd := TStringList.Create;
   with GBDMS.CDSet098 do
   begin
      if Active = False then
         Active := True;
      First;
      while not Eof do
      begin
         st_DeptCd.Add(FieldByName('CCD').AsString);
         Next;
      end;
   end;

   with GBDMS.CDSet008 do
   begin
      if Active = False then
         Active := True;
      First;
      while not Eof do
      begin
         cbx_DutyNm.Items.Add(FieldByName('CODNAME').AsString);
         st_DutyCd.Add(FieldByName('CCD').AsString);
         Next;
      end;
   end;
   cbx_DutyNm.ItemIndex := 0;

   with GBDMS.CDSet_Pw_Pla do
   begin
      Close;
      Open;
   end;
   TQueryCDSet_SudangSelect_Routine('');
end;

procedure TGB11101S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   with CDSet1 do
      if (State in [dsEdit, dsInsert]) then
         case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
            [mbYes, mbNo, mbCancel], 0) of
            mrYes:
               begin
                  Post;
               end;
            mrCancel: Cancel;
         end;
   if GBDMS.CDSet_Pyitm_Sudang.Active = True then
      GBDMS.CDSet_Pyitm_Sudang.Active := False;
   if GBDMS.CDSet_Pyitm_Gongje.Active = True then
      GBDMS.CDSet_Pyitm_Gongje.Active := False;
   if GBDMS.CDSet_Ded_Nm.Active = True then
      GBDMS.CDSet_Pyitm_Gongje.Active := False;
   if GBDMS.CDSet_Su_Nm.Active = True then
      GBDMS.CDSet_Su_Nm.Active := False;

   if GBDMS.CDSet_Pyitm_Gongje.Active = True then
      GBDMS.CDSet_Pyitm_Gongje.Active := False;
   if GBDMS.CDSet_Ded_Nm.Active = True then
      GBDMS.CDSet_Ded_Nm.Active := False;
   if GBDMS.CDSet_Su_Nm.Active = True then
      GBDMS.CDSet_Su_Nm.Active := False;

   if GBDMS.CDSet_Middle.Active = True then
      GBDMS.CDSet_Middle.Active := False;
   if GBDMS.CDSet_High.Active = True then
      GBDMS.CDSet_High.Active := False;
   if GBDMS.CDSet_Bank1.Active = True then
      GBDMS.CDSet_Bank1.Active := False;

   if GBDMS.CDSet007.Active = True then
      GBDMS.CDSet007.Active := False;
   if GBDMS.CDSet008.Active = True then
      GBDMS.CDSet008.Active := False;
   if GBDMS.CDSet098.Active = True then
      GBDMS.CDSet098.Active := False;

end;

procedure TGB11101S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB11101S := nil;
   Action := caFree;
end;

procedure TGB11101S.bbt_ExitClick(Sender: TObject);
begin
   Close;
end;

////CDSet1 테이블 조회 Query....

function TGB11101S.TQueryCDSetSelect_Routine(m_pCode: string): Integer;
begin
   Result := -1;
   //#+----------------------------------------------------------------------------+
   //#|      RPC Name        :                                 |
   //#|      Description     : 급여기본정보테이블을 조회한다.1110T에서 필요함      |
   //#|      Relational Table: GBSALBCT                                            |
   //#+----------------------------------------------------------------------------+
   with CDSet1 do
   begin
      try
         Screen.Cursor := crSqlWait;
         Sql.Clear;
         Sql.Add(' SELECT * FROM GBSALBCT  ');
         Sql.Add(' WHERE ID = ' + '''' + Trim(m_pCode) + '''      ');

         open;
      finally
         Screen.Cursor := crArrow;
      end;
      if RecordCount > 0 then
         Result := 1;
   end;
end;

////CDSet_Sudang.... Query Select .....

function TGB11101S.TQueryCDSet_SudangSelect_Routine(m_pCode: string): Integer;
var
   II: Integer;
begin
   Result := -1;
   with CDSet_Sudang do
   begin
      try
         Screen.Cursor := crSqlWait;
         Sql.Clear;
         Sql.Add('SELECT                                                               ');
         Sql.Add(' /* Y */ /*급여항목대분코드*/    A.ITM_LAR_CD            ITM_LAR_CD, ');
         Sql.Add(' /* Y */ /*급여항목세분코드*/    A.ITM_SMA_CD            ITM_SMA_CD, ');
         Sql.Add('         /*급여코드한글명*/      B.KOR_NM                KOR_NM,     ');
         Sql.Add('         /*급여항목금액*/        ISNULL(A.ITM_MN,0)      ITM_MN,     ');
         Sql.Add('         /*급여항목금액(OLD)*/   ISNULL(A.ITM_OLDMN,0)   ITM_OLDMN,  ');
         Sql.Add('         /*급여항목명*/          A.ITM_NM                ITM_NM,     ');
         Sql.Add('         /*수정일*/              A.EDIT_DT               EDIT_DT,    ');
         Sql.Add('         /*수정자*/              A.EDIT_ID               EDIT_ID     ');
         Sql.Add('  FROM GBPYNMMT A, GBCCODET B                                        ');
         Sql.Add(' WHERE B.LARGRP_CD IN (''T'',''S'')                                  ');
         Sql.Add('   AND RTRIM(B.LARGRP_CD)  = SUBSTRING(RTRIM(A.ITM_LAR_CD),1,1)      ');
         Sql.Add('   AND RTRIM(B.SMAGRP_CD)  = SUBSTRING(RTRIM(A.ITM_LAR_CD),2,1)      ');
         Sql.Add('   AND A.USE_YN = ''Y''                                              ');
         Sql.Add('   AND B.USE_YN = ''Y''                                              ');
         Sql.Add(' ORDER BY B.SORT1, A.ITM_LAR_CD,A.ITM_SMA_CD                                  ');
         open;
         II := 0;
         AdvStringGrid1.RowCount := RecordCount + 1;
         AdvStringGrid1.BeginUpdate;
         First;
         while not Eof do
         begin
            with AdvStringGrid1 do
            begin
               AdvStringGrid1.Cells[0, II + 1] := IntToStr(II + 1);
               AdvStringGrid1.Cells[1, II + 1] := Copy(Trim(FieldByName('ITM_LAR_CD').AsString), 2, 1) +
                  Trim(FieldByName('ITM_SMA_CD').AsString);
               AdvStringGrid1.Cells[2, II + 1] := FieldByName('KOR_NM').AsString;
               AdvStringGrid1.Cells[3, II + 1] := FieldByName('ITM_NM').AsString;
               AdvStringGrid1.Cells[4, II + 1] := FormatFloat('#,###.00', FieldByName('ITM_MN').AsFloat);
               AdvStringGrid1.Cells[5, II + 1] := Copy(FieldByName('ITM_LAR_CD').AsString, 1, 1);
               AdvStringGrid1.Cells[7, II + 1] := 'N';
               AdvStringGrid1.Cells[9, II + 1] := Copy(Trim(FieldByName('ITM_LAR_CD').AsString), 2, 1);
               AddCheckBox(6, II + 1, True, True);
               AdvStringGrid1.Cells[8, II + 1] := '';
            end;
            AdvStringGrid1.Cells[8, II] := '--';
            INC(II);
            Next;
         end;
         AdvStringGrid1.EndUpdate;
      finally
         Screen.Cursor := crArrow;
      end;
      if RecordCount > 0 then
         Result := 1;
   end;
end;

procedure TGB11101S.AdvString2_Insert_Procedure;
begin
   sRCROW := 1;
   if Trim(CDSet1.FieldByName('DUTY_ALWCD').AsString) <> '' then
      AdvString2_Insert_Pro('C' + Trim(CDSet1.FieldByName('DUTY_ALWCD').AsString), 'S'); {C:직책수당}
   if Trim(CDSet1.FieldByName('TECH_ALWCD').AsString) <> '' then
      AdvString2_Insert_Pro('E' + Trim(CDSet1.FieldByName('TECH_ALWCD').AsString), 'S'); {E:기술수당}
   if Trim(CDSet1.FieldByName('MNTR_ALWCD').AsString) <> '' then
      AdvString2_Insert_Pro('U' + Trim(CDSet1.FieldByName('MNTR_ALWCD').AsString), 'S'); {U:출납수당}
   if Trim(CDSet1.FieldByName('SPEC_ALWCD').AsString) <> '' then
      AdvString2_Insert_Pro('D' + Trim(CDSet1.FieldByName('SPEC_ALWCD').AsString), 'S'); {D:별정수당}
   if Trim(CDSet1.FieldByName('SP_C_ALWCD').AsString) <> '' then
      AdvString2_Insert_Pro('2' + Trim(CDSet1.FieldByName('SP_C_ALWCD').AsString), 'S'); {2:별정직책수당}
   if Trim(CDSet1.FieldByName('SP_P_ALWCD').AsString) <> '' then
      AdvString2_Insert_Pro('6' + Trim(CDSet1.FieldByName('SP_P_ALWCD').AsString), 'S'); {4:별정업무보조수당}
   if Trim(CDSet1.FieldByName('SP_E_ALWCD').AsString) <> '' then
      AdvString2_Insert_Pro('4' + Trim(CDSet1.FieldByName('SP_E_ALWCD').AsString), 'S'); {4:별정전문직수당}
   if Trim(CDSet1.FieldByName('AUDT_ALWCD').AsString) <> '' then
      AdvString2_Insert_Pro('O' + Trim(CDSet1.FieldByName('AUDT_ALWCD').AsString), 'S'); {O:감사수당}
   if Trim(CDSet1.FieldByName('SEC_ALWCD').AsString) <> '' then
      AdvString2_Insert_Pro('P' + Trim(CDSet1.FieldByName('SEC_ALWCD').AsString), 'S'); {P:비서수당}
   if Trim(CDSet1.FieldByName('LDR_ALWCD').AsString) <> '' then
      AdvString2_Insert_Pro('Q' + Trim(CDSet1.FieldByName('LDR_ALWCD').AsString), 'S'); {Q:반장수당}
   if Trim(CDSet1.FieldByName('FXMN_ALWCD').AsString) <> '' then
      AdvString2_Insert_Pro('T' + Trim(CDSet1.FieldByName('FXMN_ALWCD').AsString), 'S'); {T:정액수당}
   if Trim(CDSet1.FieldByName('DNGR_ALWCD').AsString) <> '' then
      AdvString2_Insert_Pro('F' + Trim(CDSet1.FieldByName('DNGR_ALWCD').AsString), 'S'); {F:위험수당}
   if Trim(CDSet1.FieldByName('DWOO_ALWCD').AsString) <> '' then
      AdvString2_Insert_Pro('1' + Trim(CDSet1.FieldByName('DWOO_ALWCD').AsString), 'S'); {1:대우수당}
   if Trim(CDSet1.FieldByName('PRMT_ALWCD').AsString) <> '' then
      AdvString2_Insert_Pro('R' + Trim(CDSet1.FieldByName('PRMT_ALWCD').AsString), 'S'); {R:업무보조수당}
   if Trim(CDSet1.FieldByName('OTH1_ALWCD').AsString) <> '' then
      AdvString2_Insert_Pro('L' + Trim(CDSet1.FieldByName('OTH1_ALWCD').AsString), 'S'); {L:교통보조수당}
   if Trim(CDSet1.FieldByName('OTH2_ALWCD').AsString) <> '' then
      AdvString2_Insert_Pro('V' + Trim(CDSet1.FieldByName('OTH2_ALWCD').AsString), 'S'); {L:교통보조수당}

   // 전담수당 코드 추가 2008-01-14 : 의무기록실 안정언 선생 등~
   if Trim(CDSet1.FieldByName('JD_ALWCD').AsString) <> '' then
      AdvString2_Insert_Pro('J' + Trim(CDSet1.FieldByName('JD_ALWCD').AsString), 'S'); {J:전담수당}

   if Trim(CDSet1.FieldByName('OTH5_ALWCD').AsString) <> '' then
      AdvString2_Insert_Pro('W' + Trim(CDSet1.FieldByName('OTH5_ALWCD').AsString), 'S'); {w:장애인진료수당}

   if Trim(CDSet1.FieldByName('SDAY_ALWCD').AsString) <> '' then
      AdvString2_Insert_Pro('S' + Trim(CDSet1.FieldByName('SDAY_ALWCD').AsString), 'S'); {S:장애인행사지원 수당}

   if Trim(CDSet1.FieldByName('DON_DEDCD').AsString) <> '' then
      AdvString2_Insert_Pro('Y' + Trim(CDSet1.FieldByName('DON_DEDCD').AsString), 'T'); {Y:간호기숙사비}
   if Trim(CDSet1.FieldByName('ASCN_DEDCD').AsString) <> '' then
      AdvString2_Insert_Pro('Z' + Trim(CDSet1.FieldByName('ASCN_DEDCD').AsString), 'T'); {Z:간호협회비}
   if Trim(CDSet1.FieldByName('HAMSU_DEDCD').AsString) <> '' then
      AdvString2_Insert_Pro('3' + Trim(CDSet1.FieldByName('HAMSU_DEDCD').AsString), 'T'); {3:함수회비}
   if Trim(CDSet1.FieldByName('PARKI_DEDCD').AsString) <> '' then
      AdvString2_Insert_Pro('2' + Trim(CDSet1.FieldByName('PARKI_DEDCD').AsString), 'T'); {2:주차요금}
   if Trim(CDSet1.FieldByName('TENI_DEDCD').AsString) <> '' then
      AdvString2_Insert_Pro('5' + Trim(CDSet1.FieldByName('TENI_DEDCD').AsString), 'T'); {5:테니스회비}
   if Trim(CDSet1.FieldByName('DOCT_DEDCD').AsString) <> '' then
      AdvString2_Insert_Pro('6' + Trim(CDSet1.FieldByName('DOCT_DEDCD').AsString), 'T'); {6:의국회비}
   if Trim(CDSet1.FieldByName('IMMI_DEDCD').AsString) <> '' then
      AdvString2_Insert_Pro('7' + Trim(CDSet1.FieldByName('IMMI_DEDCD').AsString), 'T'); {7:임상,내과회비}
   if Trim(CDSet1.FieldByName('UNFEE_DEDCD').AsString) <> '' then
      AdvString2_Insert_Pro('T' + Trim(CDSet1.FieldByName('UNFEE_DEDCD').AsString), 'T'); {Z:노조비}

   if sRCROW = 1 then
   begin
      AdvStringGrid2.RowCount := 2;
      AdvStringGrid2.ClearRows(1, 1);
   end
   else
      AdvStringGrid2.RowCount := sRCROW;
end;

procedure TGB11101S.AdvString2_Insert_Pro(sCode, GValue: string);
var
   II: integer;
begin
   if Trim(sCode) <> '' then
   begin
      with AdvStringGrid2 do
      begin
         BeginUpdate;
         for II := 1 to AdvStringGrid1.RowCount - 1 do
         begin
            if (Trim(AdvStringGrid1.Cells[1, II]) = Trim(scode)) and (Trim(GValue) = Trim(AdvStringGrid1.Cells[5, II])) then
            begin
               with AdvStringGrid2 do
               begin
                  Cells[0, sRCROW] := IntToStr(sRCROW);
                  Cells[1, sRCROW] := AdvStringGrid1.Cells[1, II];
                  Cells[2, sRCROW] := AdvStringGrid1.Cells[2, II];
                  Cells[3, sRCROW] := AdvStringGrid1.Cells[3, II];
                  Cells[4, sRCROW] := AdvStringGrid1.Cells[4, II];
                  Cells[5, sRCROW] := AdvStringGrid1.Cells[5, II];
                  Cells[6, sRCROW] := AdvStringGrid1.Cells[6, II];
                  Cells[7, sRCROW] := AdvStringGrid1.Cells[7, II];
                  Cells[9, sRCROW] := Trim(sCode);
                  AddCheckBox(6, sRCROW, True, True);
                  Cells[8, sRCROW] := '';
               end;
               AdvStringGrid2.Cells[8, sRCROW] := '--';
               INC(sRCROW);
               Break;
            end
         end;
         EndUpdate;
      end;
      AdvStringGrid2.Repaint;
   end;
end;

/// CDSet_Insa Query Select ....

function TGB11101S.TQueryCDSet_InsaSelect_Routine(m_pCode: string): Integer;
begin
   Result := -1;
   with CDSet_Insa do
   begin
      try
         Screen.Cursor := crSqlWait;
         Sql.Clear;
         Sql.Add(' SELECT A.ID,                 ');
         Sql.Add('        A.NM,                 ');
         Sql.Add('        A.SSN,                ');
         Sql.Add('        A.JOBTYPE_CD,         ');
         Sql.Add('        A.POSRK_CD,           ');
         Sql.Add('        A.PYSTEP,             ');
         Sql.Add('        A.DUTY_CD1,           ');
         Sql.Add('        A.PTM_WKTM,           ');
         Sql.Add('        A.DEPT_CD,            ');
         Sql.Add('        A.PYSTEP_DTE,         ');
         Sql.Add('        A.IN_DTE,             ');
         Sql.Add('        A.JOB_CD,             ');
         Sql.Add('        A.ADDR_ZIP,           ');
         Sql.Add('        A.ADDR,               ');
         Sql.Add('        A.ADDR2,              ');
         Sql.Add('        B.MID_RET_DT,         ');
         Sql.Add('        B.ADJMT_DT,           ');
         Sql.Add('        A.PREV_ID             ');
         Sql.Add(' FROM  GAINSAMT A, GBRETMIT B ');
         Sql.Add(' WHERE  A.ID = :ID_IN         ');
         Sql.Add('   AND  A.ID *= B.ID          ');
         Parameters.ParamByName('ID_IN').Value := Trim(m_pCode);
         open;
      finally
         Screen.Cursor := crArrow;
      end;
      if RecordCount > 0 then
         Result := 1;
   end;
end;

//#+----------------------------------------------------------------------------+
//#|      RPC Name        : gba_sel_GBDEBTMT1110                                |
//#|      Description     : 채무자 정보테이블을 조회한다. (GB1110T에서 필요함 ) |
//#|                              ★건수와 합계금을 구할 때 진행구분을 판단함★ |
//#|      진행구분이 'B'-본압류로 전이,'H'-해제,'U'-취하,'P'-포기,'M'-결정경정  |
//#|      Relational Table: GBDEBTMT, GBSALBCT                                  |
//#+----------------------------------------------------------------------------+

function TGB11101S.TQueryCDSet_DeptSelect_Routine(m_pCode: string): Integer;
begin
   Result := -1;
   with CDSet_Debt do
   begin
      try
         Screen.Cursor := crSqlWait;
         Sql.Clear;
         Sql.Add(' SELECT ISNULL( SUM( CASE DEBT_CLS WHEN ''B'' THEN -1 ');
         Sql.Add('                                   WHEN ''H'' THEN -1 ');
         Sql.Add('                                   WHEN ''U'' THEN -1 ');
         Sql.Add('                                   WHEN ''P'' THEN -1 ');
         Sql.Add('                                   WHEN ''T'' THEN -1 ');
         Sql.Add('                                   WHEN ''M'' THEN  0 ELSE 1 END),0)     CNT ');
         Sql.Add(' FROM  GBDEBTMT ');
         Sql.Add(' WHERE  ID =:ID_IN   ');
         Parameters.ParamByName('ID_IN').Value := m_pCode;
         open;
      finally
         Screen.Cursor := crArrow;
      end;
      if RecordCount > 0 then
         Result := 1;
   end;
end;

procedure TGB11101S.bbt_QueryClick(Sender: TObject);
var
   i, j: integer;
begin
   if Length(ed_Id.Text) = 0 then begin
      MessageDlg('개인번호를 입력하시고 조회하십시요.', mtWarning, [mbOK], 0);
      GB11101S.ed_Id.SetFocus;
      Exit;
   end;

   for j := ComponentCount - 1 downto 0 do begin
      if (Components[j] is TDBEdit) then
         if (Components[j] as TDBEdit).Font.Color = clRed then
            (Components[j] as TDBEdit).Font.Color := clBlack;

      if (Components[j] is TDBLookupComboBox) then
         if (Components[j] as TDBLookupComboBox).Font.Color = clRed then
            (Components[j] as TDBLookupComboBox).Font.Color := clBlack;
   end;

   mail := '';
   lb_JobNm.Caption := '';
   nedtAnSal.Clear;
   //1999.09.13  GB1110S.lb_Teach_Num.Caption := '';

   ///급여기본정보테이블을 조회한다.
   TQueryCDSetSelect_Routine(Trim(ed_Id.Text));
   Query.Close(); Query.SQL.Clear();

   if CDSet1.RecordCount <= 0 then
   begin
      if Messagedlg('급여기본정보에는 해당 직원이 없습니다.'
            + #13 + '인사기본정보로부터 자료를 이관하시겠습니까?',
         mtInformation, [mbYes, mbNo], 0) = mrYes then
      begin
         {인사마스터 데이터 확인}
         TQueryCDSet_InsaSelect_Routine(Trim(ed_id.Text));

         if CDSet_Insa.RecordCount = 0 then       {인사마스터에도 데이터가 없다면}
         begin
            MessageDlg('개인번호' + ed_Id.Text + '는 인사마스터에도 자료가 없습니다.'
               + #13 + '확인하십시요!',
               mtInformation, [mbOK], 0);
            ed_Nm.Text := '';
         end
         else begin
            CDSet1.Append;
            CDSet1ID.Value  := CDSet_InsaID.Value;
            CDSet1NM.Value  := CDSet_InsaNM.Value;
            ed_Nm.Text      := CDSet_InsaNM.Value;
            CDSet1SSN.Value := CDSet_InsaSSN.Value;
            CDSet1JOBTYPE_CD.Value := CDSet_InsaJOBTYPE_CD.Value;
            {직급을 filtering한다. 1999.12.13}
            //dblcbx_Jobtype_CdClick(Sender);
            CDSet1POSRK_CD.Value   := CDSet_InsaPOSRK_CD.Value;

            CDSet1NEW_PYSTEP.Value  := CDSet_InsaPYSTEP.Value;
            CDSet1CU_DUTY_CD.Value  := CDSet_InsaDUTY_CD1.Value;
            CDSet1COST_UNT_CD.Value := CDSet_InsaDEPT_CD.Value;
            CDSet1PYSTEP_DT.Value   := CDSet_InsaPYSTEP_DTE.Value;
            CDSet1IN_HOSPI_DT.Value := CDSet_InsaIN_DTE.Value;
            //1999.09.20 추가
            CDSet1JOB_CD.Value      := CDSet_InsaJOB_CD.Value;
            CDSet1ADDR.Value        := CDSet_InsaADDR2.Value + ' ' + CDSet_InsaADDR.Value;
            CDSet1ADDR_ZIP.Value    := CDSet_InsaADDR_ZIP.Value;
            CDSet1OLD_ID.Value      := CDSet_InsaPREV_ID.Value;
            CDSet1BBNS_ALW.Value    := 0;

            DBEdit10.Text           :='1'; //공제대상 가족 수(본인포함)
            DBEdit9.Text            :='0'; //다자녀 수(20세이하 자녀수)

            if Length(CDSet1JOBTYPE_CD.Value) > 0 then {직종이 등록되어 있는 자료만}
            begin
               {직급을 filtering}
               //dblcbx_Jobtype_CdClick(Sender);

               {직종코드에 따라 대분직종(파트)를 변경시키는 부분}

               i := StrToInt(CDSet1JOBTYPE_CD.Value);
               case i of                                 {직종코드의 종류에 따라}
                  1,16,17,31,32,33,34,35,36,37,41:
                     CDSet1JOBTYPE1_CD.Value := '1';     {직종구분을 일반직('1')로}
                  61:
                     CDSet1JOBTYPE1_CD.Value := '4';     {직종구분을 단시간('4')로}
                  62, 63 :
                     CDSet1JOBTYPE1_CD.Value := '5';     {직종구분을 단시간('4')로}
                  39:
                     CDSet1JOBTYPE1_CD.Value := '6';     {직종구분을 특수치료직('6')로}
                  64:
                     CDSet1JOBTYPE1_CD.Value := '7';     {직종구분을 희망근로('7')로}
               else
                  CDSet1JOBTYPE1_CD.Value := '8';        {직종구분을 기타('8')로}
               end;



//               1 원장 2,100,000
//               2 의사 1,500,000 (의료직:16,17,20)
//                        250,000 (간호직, 보건직, 기능직(간호조무사): 32, 33, 34, 36, 41(11,12,17의료보조,간호,보건)
//                        150,000 (사무직, 기술직, 전산직, 기능직(운전기사, 일반수납직원)): 31,35,37, 41(25,13))


               {직종코드에 따라 장애인진료수당 지급}
               case i of
                  1:
                     CDSet1OTH5_ALWCD.Value := '1';      // 원장
                  16,17,20:
                     begin
                        if CDSet1POSRK_CD.Value = '1000' then
                           CDSet1OTH5_ALWCD.Value := '1'
                        else
                           CDSet1OTH5_ALWCD.Value := '2';        // 치과의사직, 마취과의사, 겸직교수
                     end;
                  32, 33, 34, 36:                                // 간호직, 보건직, 기능직(간호조무사)
                     CDSet1OTH5_ALWCD.Value := '3';
                  31,35,37:                                      // 사무직, 기술직, 전산직, 기능직(운전기사, 일반수납직원)
                      begin
                         if (CDSet1CU_DUTY_CD.Value = '2100') then   // 직책이 총무과장인 경우 장애인진료수당 100,000지금한단다(직제수당을 받아서 그렇다는데..)
                            CDSet1OTH5_ALWCD.Value := '5'
                         else
                            CDSet1OTH5_ALWCD.Value := '4';
                      end;
                  41:                                            // 기능직
                      if StrToIntDef(CDSet1JOB_CD.Value,0) in [11,12,17] then   // 간호조무(의료보조,간호,보건)
                         CDSet1OTH5_ALWCD.Value := '3'
                      else if StrToIntDef(CDSet1JOB_CD.Value,0) in [25,13] then // 운전, 일반수납직원
                         CDSet1OTH5_ALWCD.Value := '4';
               end;

               // 직책수당 (원장1000, 진료부장1200, 총무과장2100)
{
               if (CDSet1POSRK_CD.Value = '1000') then
                  CDSet1DUTY_ALWCD.Value := '01'
               else if (CDSet1POSRK_CD.Value = '1200') then
                  CDSet1DUTY_ALWCD.Value := '02'
               else if (CDSet1POSRK_CD.Value = '2100') then
                  CDSet1DUTY_ALWCD.Value := '03';
}
               if (CDSet1CU_DUTY_CD.Value = '1000') then
                  CDSet1DUTY_ALWCD.Value := '01'
               else if (CDSet1CU_DUTY_CD.Value = '1200') then
                  CDSet1DUTY_ALWCD.Value := '02'
               else if (CDSet1CU_DUTY_CD.Value = '2100') then
                  CDSet1DUTY_ALWCD.Value := '03';
            end;

            //if Length(CDSet1JOBTYPE_CD.Value) > 0 then {직종이 등록되어 있는 자료만}

            if (Length(dbed_Jobtype1_Cd.Text) = 0) then
            begin
               MessageDlg('확인하십시요.' + #13 + '파트구분에 값이 없습니다.', mtWarning, [mbOK], 0);
            end;
         end;                                     ///if CDSet_Insa.RecordCount = 0 then {인사마스터에도 데이터가 없다면}

         ed_Id.SelectAll;
         bbt_Save.Enabled := True;                {저장버튼을 Enabled시킨다.}
         s_New := 'Y';                            {신규직원 입력이면 s_New 로 setting함}
         AdvString2_Insert_Procedure;
         Query.SQL.Text      := Insa_SQL_s00;
         Query.Parameters.ParamByName('ID').Value := ed_Id.Text;
         Query.Open();
         if Not Query.Eof then mail := Query.FieldByName('e_mail').AsString;
         Query.Close();
         et_email.Text := mail;
         Exit;
      end                                         ///if Messagedlg('급여기본정보에는 해당 직원이 없습니다.'
      else begin
         nedtAnSal.Clear;
         nedtFamilyCnt.Clear;
         ed_Nm.Clear;
         //      ed_Id.SetFocus;
         ed_Id.SelectAll;
         bbt_Save.Enabled   := True;                {저장버튼을 Disabled시킨다.}
         bbt_Delete.Enabled := True;              {삭제버튼을 Disabled시킨다.}
         et_email.Text := mail;
         ed_Id.SetFocus;
         Exit;
      end;
   end                                            ///if CDSet1.RecordCount < 1 then    begin
   else begin
      {인사마스터 데이터 확인}
      TQueryCDSet_InsaSelect_Routine(Trim(ed_id.Text));

      ed_Nm.Text := CDSet1NM.Value;
      Edit_Care.Text := '';
      Query.SQL.Text      := Insa_SQL_s01;
      Query.Parameters.ParamByName('ID').Value := ed_Id.Text;
      Query.Open();
      if Not Query.Eof then mail := Query.FieldByName('e_mail').AsString;
      Query.Close();
      et_email.Text := mail;
   end;
//2009073

   et_email.Text := mail;
   nedtAnSal.Value     := GetAnsal(Trim(ed_id.Text));
   nedtFamilyCnt.Value := GetFamilySudang(Trim(ed_id.Text), '');

   {채무내역이 있는지 여부를 보여주는 곳}
   TQueryCDSet_DeptSelect_Routine(Trim(ed_Id.Text));

   {퇴직연금 가입회사와 퇴직연금번호를 보여주는 곳}
//#+----------------------------------------------------------------------------+
//#|      RPC Name        : gba_sel_GBRETNPT1110                                |
//#|      Description     : 퇴직연금 테이블을 조회한다. (GB1110T에서 필요함 )   |
//#|      Relational Table: GBRETNPT                                            |
//#+----------------------------------------------------------------------------+
   with CDSet_Retn do
   begin
      try
         Screen.Cursor := crSQLWait;
         Sql.Clear;
         Sql.Add('  SELECT RET_PNO,RET_CP FROM GBRETNPT ');
         Sql.Add('  WHERE  ID =:ID_IN ');
         Parameters.ParamByName('ID_IN').Value := Trim(ed_Id.Text);
         open;
      finally
         Screen.Cursor := crArrow;
      end;
   end;

   AdvString2_Insert_Procedure;

   bbt_Delete.Enabled := True;
   bbt_Save.Enabled := True;

   GB11101S.ed_Id.SetFocus;
   GB11101S.ed_Id.SelectAll;
end;

procedure TGB11101S.ed_IdExit(Sender: TObject);
begin
   if (Length(ed_Id.Text) > 0) and
      (Length(ed_Id.Text) < G_MAXLEN) and
      (Length(ed_Id.Text) > T_MAXLEN) then
   begin
//      MessageDlg('개인번호 5자리를 정확히 입력하십시요', mtWarning, [mbOK], 0);
      MessageDlg(Format('개인번호를 정확히 입력하십시요(일반직:%d, 임시직:%d)',[G_MAXLEN, T_MAXLEN]), mtWarning, [mbOK], 0);
      GB11101S.ed_Id.SetFocus;
      GB11101S.ed_Id.SelectAll;
      Exit;
   end;
end;

procedure TGB11101S.ed_IdKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (key = vk_Return) and (Length(ed_Id.Text) in [G_MAXLEN, T_MAXLEN]) then
   begin
      bbt_QueryClick(Sender);                     {5자리이면서 Enter키를 치면 bbt_Query call}
   end;
end;

procedure TGB11101S.bbt_SaveClick(Sender: TObject);
begin
   if dbed_Jobtype1_Cd.text = '' then begin
      MessageDlg('파트구분을 확인하십시요.', mtWarning, [mbOK], 0);
      dblcbx_Jobtype_Cd.SetFocus;
   end;

   if (CDSet1.State in [dsInsert, dsEdit]) or (mail <> et_email.Text) then
   begin
      case MessageDlg('현재 내용을 저장하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) of
         mrYes:
            begin
              if (CDSet1.State in [dsInsert, dsEdit]) then begin
                CDSet1.Post;
                Query.Close();
              end;
              if mail <> et_email.Text then begin
                Query.SQL.Text := Insa_SQL_u00;
                Query.Parameters.ParamByName('ID').Value := ed_Id.Text;
                Query.Parameters.ParamByName('e_mail').Value := et_email.Text;
                Query.ExecSQL();
              end;
              //2014.03.28 파견온 사람들의 사번을 가져오기 위해 -start
              //파견사번이 있어야 인사,급여에서 구분이 가능함
              //인사 업데이트

         IF  ((dbEditJobType.Text='31') and  (dbEdit_Cu_Duty_Cd.Text ='2100')) OR (dbEditJobType.Text='37') THEN
         BEGIN
              AQuery := TADOQuery.Create(Application);
              AQuery.Connection := GBDMS.ADOConnection1;

              With AQuery Do Begin
                Close;
                 SQL.Clear;
                 SQl.Add('Update GAINSAMT                                 ');
                 SQl.Add('   Set PREV_ID  = a.ID                          ');
                 SQl.Add('From mis.dbo.GAINSAMT a , jmis.dbo.GAINSAMT b   ');
                 SQl.Add('Where a.RET_DTE is null                         ');
                 SQl.Add('And   a.SSN = b.SSN                             ');
                 SQl.Add('And   b.SSN ='''+CDSet1SSN.Value+'''            ');
                 SQl.Add('And   b.RET_DTE is null                         ');
                 SQl.Add('And  ((b.JOBTYPE_CD =''31'' and  b.DUTY_CD1 =''2100'') or (b.JOBTYPE_CD =''37'' )) ');

               ExecSQL;
              End;
              AQuery.Close;
              AQuery.Free;

              BQuery := TADOQuery.Create(Application);
              BQuery.Connection := GBDMS.ADOConnection1;

              With BQuery Do Begin
                Close;
                 SQL.Clear;
                 SQl.Add('Update GBSALBCT                                 ');
                 SQl.Add('   Set OLD_ID   = a.ID                          ');
                 SQl.Add('From mis.dbo.GBSALBCT a , jmis.dbo.GBSALBCT b   ');
                 SQl.Add('Where a.RET_DT is null                          ');
                 SQl.Add('And   a.SSN = b.SSN                             ');
                 SQl.Add('And   b.SSN ='''+CDSet1SSN.Value+'''            ');
                 SQl.Add('And   b.RET_DT is null                          ');
                 SQl.Add('And  ((b.JOBTYPE_CD =''31'' and  b.CU_DUTY_CD =''2100'') or (b.JOBTYPE_CD =''37'' )) ');

               ExecSQL;
              End;
              BQuery.Close;
              BQuery.Free;
              //2014.03.28 파견온 사람들의 사번을 가져오기 위해 -end
         END;
              //산전휴가일에 값이 있으면 휴가구분값을 넣어준다.-start
              if ((CDSet1.FieldByName('WK_OTH1_FDT').Value <> '')   or
                  (CDSet1.FieldByName('WK_OTH1_TDT').Value <> '') ) then
              begin
                BQuery := TADOQuery.Create(Application);
                BQuery.Connection := GBDMS.ADOConnection1;

                With BQuery Do Begin
                  Close;
                   SQL.Clear;
                   SQl.Add('Update GBSALBCT                  ');
                   SQl.Add('   Set WK_OTH1 = ''0214''        ');
                   SQl.Add('Where ID ='''+CDSet1ID.Value+''' ');
                 ExecSQL;
                End;
                BQuery.Close;
                BQuery.Free;
              end;
              //산전휴가일에 값이 있으면 휴가구분값을 넣어준다.-end
              bbt_QueryClick(nil);
            end;
         mrNo: CDSet1.Cancel;
      end;
   end;
   GB11101S.ed_Id.SetFocus;
end;

procedure TGB11101S.bbt_DeleteClick(Sender: TObject);
var
   iResult: integer;
begin
   if MessageDlg('주의!!' + #13 +
      '개인번호 = ' + CDSet1ID.Value + #13 +
      '성    명 = ' + CDSet1NM.Value + #13 +
      '정말 삭제하시겠습니까?',
      mtWarning, [mbYES, mbNO], 0) = mrYes then
   begin
      iResult := 0;
      iResult := FGGBSALBCT_D1(CDSet1.Fields.Fields[0].AsVariant);
      if iResult = 0 then
      begin
         CDSet1.Delete;
         MessageDlg('삭제되었습니다. !', mtInformation, [mbOk], 0);
         ed_Id.Clear;
         ed_Nm.Clear;
         nedtAnSal.Clear;
         nedtFamilyCnt.Clear; 
         ed_Id.SetFocus;
      end
      else
      begin
         MessageDlg('삭제되지않았습니다. !', mtInformation, [mbOk], 0);
      end;
   end;
end;

procedure TGB11101S.ed_IdChange(Sender: TObject);
begin
   if s_New = 'Y' then
      Exit
   else
   begin
      CDSet1.Active := False;
      CDSet_Debt.Active := False;
      CDSet_Retn.Active := False;
      ed_Nm.Clear;
      nedtAnSal.Clear;
      nedtFamilyCnt.Clear;

      bbt_Delete.Enabled := False;
      bbt_Save.Enabled := False;

      lb_JobNm.Caption := '';
      //1999.09.13    lb_Teach_Num.Caption := '';
      dbed_Debt_Cnt.Clear;
      Clear_StringGrid;
      Edit_Care.Text := '';      
   end;
end;

procedure TGB11101S.Clear_StringGrid;
var
   nCol, nRow: Integer;
begin
   for nRow := 1 to AdvStringGrid2.RowCount - 1 do
   begin
      for nCol := 0 to AdvStringGrid2.ColCount - 1 do
      begin
         AdvStringGrid2.Cells[ncol, nRow] := '';
      end;
   end;
   AdvStringGrid2.RowCount := 2;
end;

procedure TGB11101S.CDSet1JOBTYPE_CDChange(Sender: TField);
var
   i: Integer;
begin
   {직종코드에 따라 대분직종(파트)를 변경시키는 부분}
   if CDSet1JOBTYPE_CD.AsString <> Trim('') then
   begin
      i := CDSet1JOBTYPE_CD.AsInteger;
      //  i :=  dblcbx_Jobtype_Cd.KeyValue; {직종코드의 종류에 따라}
      case i of
         14, 15, 16, 46, 92, 95, 96, 97: dbed_Jobtype1_Cd.Text := '2'; {직종구분을 전공의('2')로}

         10, 11, 12, 13, 20, 21, 22, 23, 80:
            dbed_Jobtype1_Cd.Text := '3';         {직종구분을 교수직('3')로}
         61, 63: dbed_Jobtype1_Cd.Text := '4'; {직종구분을 단시간('4')로}
         62: dbed_Jobtype1_Cd.Text := '5'; {직종구분을 단시간('4')로}
      else
         dbed_JobType1_Cd.Text := '1';            {직종구분을 일반직('1')로}
      end;
   end
   else
   begin
      dbed_JobType1_Cd.Text := '';
   end;
end;

procedure TGB11101S.dblcbx_Jobtype_CdClick(Sender: TObject);
begin
   {data변경시 값을 바꿔주는 과정}
   if CDSet1JOBTYPE_CD.AsString <> '' then
   begin
      if TDBLookupComboBox(Sender).Text <> sOldText then
         TDBLookupComboBox(Sender).Font.Color := clRed;
   end;
end;

procedure TGB11101S.dblcbx_Jobtype_CdKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = vk_delete then
      dblcbx_Jobtype_Cd.KeyValue := '';
end;

procedure TGB11101S.dbed_Jobtype1_CdChange(Sender: TObject);
begin
   if Length(dbed_Jobtype1_Cd.Text) > 0 then
      case StrToInt(dbed_Jobtype1_Cd.Text) of
         1: lb_JobNm.Caption := '일반직';
         2: lb_JobNm.Caption := '전공의';
         3: lb_JobNm.Caption := '교수직';
         4: lb_JobNm.Caption := '단시간Ⅰ';
         5: lb_JobNm.Caption := '단시간Ⅱ';         
      end;
end;

procedure TGB11101S.sbt_Go_DeleteClick(Sender: TObject);
begin
end;

{************  근태관련 날짜를 받기 위한 부분*****************}

procedure TGB11101S.dbed_Cut_FEnter(Sender: TObject);
begin
   if not ChkEditInfo then exit;
   {data값 변경시 색깔을 바꿔주기 위한 과정}
   sOldText := TDBEdit(sender).Text;
end;

procedure TGB11101S.dbed_InhospidEnter(Sender: TObject);
begin
   if not ChkEditInfo then exit;

   {data값 변경시 색깔을 바꿔주기 위한 과정}
   sOldText := TDBEdit(sender).Text;
end;

procedure TGB11101S.dtp_InHospiDtChange(Sender: TObject);
begin
   CDSet1.Edit;
end;

procedure TGB11101S.dbed_Ret_DtEnter(Sender: TObject);
begin
   if not ChkEditInfo then exit;

   {data값 변경시 색깔을 바꿔주기 위한 과정}
   sOldText := TDBEdit(sender).Text;
end;

procedure TGB11101S.dtp_Dt1Change(Sender: TObject);
begin
   CDSet1.Edit;
end;

procedure TGB11101S.DBLcbxKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   //  if Key = VK_LEFT then
   if Key = vk_delete then
   begin
      if MessageDlg('해당 값을 삭제하시겠습니까?', mtConfirmation,
         [mbYes, mbNo], 0) = mrYes then
      begin
         CDSet1.Edit;
         RField.Value := '';
      end;
   end;
end;

procedure TGB11101S.sbt_1111Click(Sender: TObject);
begin
   try
      GB1111S := TGB1111S.create(nil);
      //#+------------------------------------------------------------------------------+
      //#|	RPC Name	: gaa_sel_GAPHOTOT01
      //#|	Description	: 인사사진정보테이블을 조회한다.
      //#|	Relational Table: GAPHOTOT
      //#+------------------------------------------------------------------------------+
      with GB1111S.CDSet1 do
      begin
         Sql.Clear;
         Sql.Add('  SELECT ID,PHOTO,EDIT_DTE,EDIT_ID FROM GAPHOTOT ');
         Sql.Add('  WHERE 	ID =:ID_IN  ');
         Parameters.ParamByName('ID_IN').Value := GB11101S.ed_Id.Text;
         Open;
      end;
      if GB1111S.CDSet1.RecordCount < 1 then
      begin
         ShowMessage('사진자료가 없습니다.');
         Screen.Cursor := crArrow;
         Exit;
      end;

      GB1111S.Caption := GB1111S.Caption + ' - ' +
         GB11101S.CDSet1NM.Value;
      GB1111S.showModal;

   finally
      GB1111S.Free;
   end;
end;

procedure TGB11101S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (key = VK_F4) or (key = VK_F3) then
   begin
      {DateTimePicker의 달력출력을 취소 시킴}
      key := VK_ESCAPE;

      ed_Id.SetFocus;
      ed_Id.Clear;
      ed_Nm.Clear;
      nedtAnSal.Clear;
      nedtFamilyCnt.Clear;
      dbed_Debt_Cnt.Clear;
      lb_JobNm.Caption := '';

      CDSet1.Active := False;
      CDSet_Debt.Active := False;
      CDSet_Retn.Active := False;
   end;
   {F5를 누르면 carrot이 ed_Id로 이동}
   if key = VK_F5 then
   begin
      ed_Id.SetFocus;
   end;
   {F12를 누르면 저장버튼 클릭}
   if key = VK_F12 then
   begin
      bbt_SaveClick(Sender);
   end;
end;

procedure TGB11101S.FormKeyPress(Sender: TObject; var Key: Char);
begin
   if (key = #13) then
   begin
      SelectNext(ActiveControl as TWinControl, True, True);
      //key := #0;
   end;
end;

procedure TGB11101S.cbx_DutyNmKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      if Length(Trim(cbx_DutyNm.Text)) = 0 then
         Exit;

      if cbx_DutyNm.DroppedDown then
      begin
         cbx_DutyNm.DroppedDown := False;
         cbx_DutyNmCloseUp(Sender);
      end
      else
      begin
         cbx_DutyNm.DroppedDown := True;
         Key := #0;
      end;
   end;
end;

procedure TGB11101S.ed_NmKeyPress(Sender: TObject; var Key: Char);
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

procedure TGB11101S.Timer1Timer(Sender: TObject);
begin
   if StatusBar1.SimplePanel then
      StatusBar1.SimplePanel := False
   else
      StatusBar1.SimplePanel := True;
end;

procedure TGB11101S.Timer2Timer(Sender: TObject);
begin
   s_CurTime := DateTimeToStr(Now);

   StatusBar1.Panels.Items[1].Text := s_CurTime;
end;

procedure TGB11101S.DBLcbxEnter(Sender: TObject);
begin
   RField := (Sender as TDBLookupComboBox).Field; {field값을 지우기 위해}
   sOldText := TDBLookupComboBox(Sender).Text;
end;

procedure TGB11101S.DBLcbxClick(Sender: TObject);
begin
   if TDBLookupComboBox(Sender).Text <> sOldText then
      TDBLookupComboBox(Sender).Font.Color := clRed;
end;

procedure TGB11101S.DBEditEnter(Sender: TObject);
begin
   {data값 변경시 색깔을 바꿔주기 위한 과정}
   sOldText := TDBEdit(sender).Text;
   TDBEdit(Sender).SetFocus;
   TDBEdit(Sender).SelectAll;
end;

procedure TGB11101S.DBEditExit(Sender: TObject);
begin
   {data값 변경시 색깔을 바꿔주기 위한 과정}
   if TDBEdit(sender).Text <> sOldText then
      TDBEdit(Sender).Font.Color := clRed;
end;

procedure TGB11101S.CDSet1BeforeEdit(DataSet: TDataSet);
begin
   s_New_To_Old := CDSet1NEW_PYSTEP.Value;
end;

procedure TGB11101S.CDSet1NEW_PYSTEPChange(Sender: TField);
begin
   { 현 호봉 변경시 구호봉값에 현호봉값을 넣어준다. }
{
   CDSet1OLD_PYSTEP.ReadOnly := False;
   CDSet1OLD_PYSTEP.Value := s_New_To_Old;
   dbed_Old_Pystep.Font.Color := clRed;
   CDSet1OLD_PYSTEP.ReadOnly := True;
}
end;

procedure TGB11101S.CDSet1COST_UNT_CDChange(Sender: TField);
begin
   {보라매병원으로 변경되면 파견구분을 'P'로
    보라매병원에서 다른 부서로 변경되면 파견구분 값을 삭제 1999.07.27}
   if CDSet1COST_UNT_CD.Value = 'BOH' then
   begin
      CDSet1WK_PA_CLS.Value := 'P';
      dbed_Pa_Cls.Font.Color := clRed;
   end
   else
   begin
      CDSet1WK_PA_CLS.Value := '';
   end;
end;

procedure TGB11101S.CDSet1BeforePost(DataSet: TDataSet);
begin
   if CDSet1.State in [dsEdit, dsInsert] then
   begin
      CDSet1.FieldByName('ID').AsString := Trim(ed_Id.Text);
      CDSet1.FieldByName('EDIT_ID').AsString := Trim(s_UserId);
      GBDMS.CDSet_Sysdate.Active := True;
      CDSet1.FieldByName('EDIT_DT').Value := GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
      if (Trim(CDSet1.FieldByName('WK_OTH1_FDT').AsString) = '') or
         (Trim(CDSet1.FieldByName('WK_OTH1_TDT').AsString) = '') then
      begin
         CDSet1.FieldByName('WK_OTH1_FDT').AsString := '';
         CDSet1.FieldByName('WK_OTH1_TDT').AsString := '';
         CDSet1.FieldByName('WK_OTH1').AsString := '';
      end;
      GBDMS.CDSet_Sysdate.Active := False;
      if CDSet1.State in [dsInsert] then
         iResult := FAllTableFieldInsertQuery_I(CDSet1, 'GBSALBCT')
      else
         if CDSet1.State in [dsEdit] then
         iResult := FAllTableFieldUpDateQuery_I(CDSet1, 'GBSALBCT');
      if iResult <> 'OK' then
         CDSet1.Cancel;
   end;
end;

procedure TGB11101S.dbEdit_Cu_Duty_CdEnter(Sender: TObject);
begin
   if Trim(dbEdit_Cu_Duty_Cd.Text) <> '' then
   begin
      cbx_DutyNm.ItemIndex := st_DutyCd.IndexOfName(dbEdit_Cu_Duty_Cd.Text);
   end
   else
      cbx_DutyNm.ItemIndex := -1;
end;

procedure TGB11101S.dbEdit_Cu_Duty_CdChange(Sender: TObject);
begin
   cbx_DutyNm.ItemIndex := cbx_DutyNm.Items.IndexOf(dbEdit_Cu_Duty_Cd.Text);
end;

procedure TGB11101S.cbx_DutyNmCloseUp(Sender: TObject);
begin
   CDSet1.Edit;
   if (cbx_DutyNm.ItemIndex >= 0) then
   begin
      CDSet1.FieldByName('CU_DUTY_CD').AsString := st_DutyCD[cbx_DutyNm.ItemIndex];
      dbEdit_Cu_Duty_Cd.Font.Color := clRed;
   end
   else
      CDSet1.FieldByName('CU_DUTY_CD').AsString := '';
end;

procedure TGB11101S.dbEditBnk_cd1Change(Sender: TObject);
begin
   dblcbx_Bank1.KeyValue := Trim(dbEditBnk_cd1.Text);
end;

procedure TGB11101S.dbEditrisu_cpChange(Sender: TObject);
begin
   dblcbx_Rinsu_Cp.KeyValue := Trim(dbEditrisu_cp.Text);
end;

procedure TGB11101S.dbEditpa_pl_clsChange(Sender: TObject);
begin
   dblcbx_Pa_Pl_Cls.KeyValue := Trim(dbEditpa_pl_cls.Text);
end;

procedure TGB11101S.ed_NmEnter(Sender: TObject);
begin
   if Trim(ed_Id.Text) = '' then
   begin
      if CDSet1.Active = True then
         CDSet1.Active := False;
   end;
end;

procedure TGB11101S.DBLookupComboBox1Click(Sender: TObject);
begin
   {data변경시 값을 바꿔주는 과정}
   if CDSet1COST_UNT_CD.AsString <> '' then
   begin
      if TDBLookupComboBox(Sender).Text <> sOldText then
         TDBLookupComboBox(Sender).Font.Color := clRed;
   end;
end;

procedure TGB11101S.DBLookupComboBox1KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = vk_delete then
      DBLookupComboBox1.KeyValue := '';
end;

procedure TGB11101S.AdvStringGrid1CanEditCell(Sender: TObject; ARow,
   ACol: Integer; var CanEdit: Boolean);
begin
   CanEdit := False;
   if (ARow > 0) and (ACol = 6) then
      CanEdit := True;
end;

procedure TGB11101S.AdvStringGrid1CheckBoxClick(Sender: TObject; ACol,
   ARow: Integer; State: Boolean);
begin
   if ARow > 0 then
   begin
      if State = True then
         AdvStringGrid1.Cells[7, ARow] := 'Y'
      else
         AdvStringGrid1.Cells[7, ARow] := 'N';
   end;
end;

procedure TGB11101S.AdvStringGrid2CheckBoxClick(Sender: TObject; ACol,
   ARow: Integer; State: Boolean);
begin
   if ARow > 0 then
   begin
      if State = True then
         AdvStringGrid2.Cells[7, ARow] := 'Y'
      else
         AdvStringGrid2.Cells[7, ARow] := 'N';
   end;
end;

procedure TGB11101S.AdvStringGrid2CanEditCell(Sender: TObject; ARow,
   ACol: Integer; var CanEdit: Boolean);
begin
   CanEdit := False;
   if (ARow > 0) and (ACol = 6) then
      CanEdit := True;
end;

procedure TGB11101S.bbt_InsertClick(Sender: TObject);
var
   i, j: Integer;
   nValue: Boolean;
begin
   if not ChkEditInfo then exit;
   for i := 1 to AdvStringGrid1.RowCount - 1 do
   begin
      nValue := False;
      if AdvStringGrid1.Cells[7, i] = 'Y' then
      begin
         for j := 1 to AdvStringGrid2.RowCount - 1 do
         begin
            if Trim(AdvStringGrid1.Cells[1, i]) = Trim(AdvStringGrid2.Cells[1, j]) then
            begin
               nValue := True;
            end;
         end;
         if nValue = False then
         begin
            Editing_Table_Procedure(i, 'I');
         end;
         AdvStringGrid1.Cells[7, i] := 'N';
         AdvStringGrid1.Cells[6, i] := '';
      end;
   end;
   AdvString2_Insert_Procedure;
end;

procedure TGB11101S.BitBtn1Click(Sender: TObject);
var
   i: Integer;
begin
   if not ChkEditInfo then exit;
   for i := 1 to AdvStringGrid2.RowCount - 1 do
   begin
      if AdvStringGrid2.Cells[7, i] = 'Y' then
      begin
         Editing_Table_Procedure(i, 'D');
      end;
   end;
   AdvString2_Insert_Procedure;
end;

procedure TGB11101S.Editing_Table_Procedure(nRow: Integer; nValue: string);
begin
   CDSet1.Edit;
   if nValue = 'I' then
   begin
      if Trim(AdvStringGrid1.Cells[5, nRow]) = 'S' then
      begin
         if Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 1, 1) = 'C' then
            CDSet1.FieldByName('DUTY_ALWCD').AsString := Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 2, 2) {C:직책수당}
         else
            if Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 1, 1) = 'E' then
            CDSet1.FieldByName('TECH_ALWCD').AsString := Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 2, 1) {E:기술수당}
         else
            if Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 1, 1) = 'U' then
            CDSet1.FieldByName('MNTR_ALWCD').AsString := Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 2, 1) {U:출납수당}
         else
            if Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 1, 1) = 'D' then
            CDSet1.FieldByName('SPEC_ALWCD').AsString := Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 2, 1) {D:별정수당}
         else
            if Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 1, 1) = '2' then
            CDSet1.FieldByName('SP_C_ALWCD').AsString := Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 2, 1)
               {2:별정직책수당}
         else
            if Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 1, 1) = '6' then
            CDSet1.FieldByName('SP_P_ALWCD').AsString := Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 2, 1)
               {6:별정업무보조수당}
         else
            if Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 1, 1) = '4' then
            CDSet1.FieldByName('SP_E_ALWCD').AsString := Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 2, 1)
               {4:별정전문직수당}
         else
            if Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 1, 1) = 'O' then
            CDSet1.FieldByName('AUDT_ALWCD').AsString := Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 2, 1) {O:감사수당}
         else
            if Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 1, 1) = 'P' then
            CDSet1.FieldByName('SEC_ALWCD').AsString := Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 2, 1) {P:비서수당}
         else
            if Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 1, 1) = 'Q' then
            CDSet1.FieldByName('LDR_ALWCD').AsString := Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 2, 1) {Q:반장수당}
         else
            if Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 1, 1) = 'T' then
            CDSet1.FieldByName('FXMN_ALWCD').AsString := Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 2, 1) {T:정액수당}
         else
            if Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 1, 1) = 'F' then
            CDSet1.FieldByName('DNGR_ALWCD').AsString := Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 2, 1) {F:위험수당}
         else
            if Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 1, 1) = '1' then
            CDSet1.FieldByName('DWOO_ALWCD').AsString := Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 2, 1) {1:대우수당}
         else
            if Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 1, 1) = 'R' then
            CDSet1.FieldByName('PRMT_ALWCD').AsString := Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 2, 1)
               {R:업무보조수당}
         else
            if Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 1, 1) = 'L' then
            CDSet1.FieldByName('OTH1_ALWCD').AsString := Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 2, 1)
               {L:교통보조수당}
         else
            if Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 1, 1) = 'V' then
            CDSet1.FieldByName('OTH2_ALWCD').AsString := Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 2, 1)
         {V : 가계지원비}
         else
            if Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 1, 1) = 'J' then
            CDSet1.FieldByName('JD_ALWCD').AsString := Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 2, 1)
         {J : 전담수당}
         else
            if Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 1, 1) = 'W' then
            CDSet1.FieldByName('OTH5_ALWCD').AsString := Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 2, 1)
         {W : 장애인진료수당}
         else
            if Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 1, 1) = 'S' then
            CDSet1.FieldByName('SDAY_ALWCD').AsString := Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 2, 1);
         {S : 장애인의날 행사수당}


      end
      else
         if Trim(AdvStringGrid1.Cells[5, nRow]) = 'T' then
      begin
         if Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 1, 1) = 'Y' then
            CDSet1.FieldByName('DON_DEDCD').AsString := Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 2, 1) {Y:간호기숙사비}
         else
            if Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 1, 1) = 'Z' then
            CDSet1.FieldByName('ASCN_DEDCD').AsString := Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 2, 1) {Z:간호협회비}
         else
            if Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 1, 1) = '3' then
            CDSet1.FieldByName('HAMSU_DEDCD').AsString := Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 2, 1) {3:함수회비}
         else
            if Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 1, 1) = '2' then
            CDSet1.FieldByName('PARKI_DEDCD').AsString := Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 2, 1) {2:주차요금}
         else
            if Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 1, 1) = '5' then
            CDSet1.FieldByName('TENI_DEDCD').AsString := Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 2, 1) {5:테니스회비}
         else
            if Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 1, 1) = '6' then
            CDSet1.FieldByName('DOCT_DEDCD').AsString := Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 2, 1) {6:의국회비}
         else
            if Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 1, 1) = '7' then
            CDSet1.FieldByName('IMMI_DEDCD').AsString := Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 2, 1)
               {7:임상,내과회비}
         else
            if Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 1, 1) = 'T' then
            CDSet1.FieldByName('UNFEE_DEDCD').AsString := Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 2, 1); {I:노조비}
      end;
   end
   else
   begin
      if Trim(AdvStringGrid2.Cells[5, nRow]) = 'S' then
      begin
         if Copy(Trim(AdvStringGrid2.Cells[1, nRow]), 1, 1) = 'C' then
            CDSet1.FieldByName('DUTY_ALWCD').AsString := '' {C:직책수당}
         else
            if Copy(Trim(AdvStringGrid2.Cells[1, nRow]), 1, 1) = 'E' then
            CDSet1.FieldByName('TECH_ALWCD').AsString := '' {E:기술수당}
         else
            if Copy(Trim(AdvStringGrid2.Cells[1, nRow]), 1, 1) = 'U' then
            CDSet1.FieldByName('MNTR_ALWCD').AsString := '' {U:출납수당}
         else
            if Copy(Trim(AdvStringGrid2.Cells[1, nRow]), 1, 1) = 'D' then
            CDSet1.FieldByName('SPEC_ALWCD').AsString := '' {D:별정수당}
         else
            if Copy(Trim(AdvStringGrid2.Cells[1, nRow]), 1, 1) = '2' then
            CDSet1.FieldByName('SP_C_ALWCD').AsString := '' {2:별정직책수당}
         else
            if Copy(Trim(AdvStringGrid2.Cells[1, nRow]), 1, 1) = '6' then
            CDSet1.FieldByName('SP_P_ALWCD').AsString := '' {6:별정업무보조수당}
         else
            if Copy(Trim(AdvStringGrid2.Cells[1, nRow]), 1, 1) = '4' then
            CDSet1.FieldByName('SP_E_ALWCD').AsString := '' {4:별정전문직수당}
         else
            if Copy(Trim(AdvStringGrid2.Cells[1, nRow]), 1, 1) = 'O' then
            CDSet1.FieldByName('AUDT_ALWCD').AsString := '' {O:감사수당}
         else
            if Copy(Trim(AdvStringGrid2.Cells[1, nRow]), 1, 1) = 'P' then
            CDSet1.FieldByName('SEC_ALWCD').AsString := '' {P:비서수당}
         else
            if Copy(Trim(AdvStringGrid2.Cells[1, nRow]), 1, 1) = 'Q' then
            CDSet1.FieldByName('LDR_ALWCD').AsString := '' {Q:반장수당}
         else
            if Copy(Trim(AdvStringGrid2.Cells[1, nRow]), 1, 1) = 'T' then
            CDSet1.FieldByName('FXMN_ALWCD').AsString := '' {T:정액수당}
         else
            if Copy(Trim(AdvStringGrid2.Cells[1, nRow]), 1, 1) = 'F' then
            CDSet1.FieldByName('DNGR_ALWCD').AsString := '' {F:위험수당}
         else
            if Copy(Trim(AdvStringGrid2.Cells[1, nRow]), 1, 1) = '1' then
            CDSet1.FieldByName('DWOO_ALWCD').AsString := '' {1:대우수당}
         else
            if Copy(Trim(AdvStringGrid2.Cells[1, nRow]), 1, 1) = 'R' then
            CDSet1.FieldByName('PRMT_ALWCD').AsString := '' {R:업무보조수당}
         else
            if Copy(Trim(AdvStringGrid2.Cells[1, nRow]), 1, 1) = 'V' then
            CDSet1.FieldByName('OTH2_ALWCD').AsString := '' {V : 보건수당}
         else
            if Copy(Trim(AdvStringGrid2.Cells[1, nRow]), 1, 1) = 'L' then
            CDSet1.FieldByName('OTH1_ALWCD').AsString := '' {L:교통보조수당}
         else
            if Copy(Trim(AdvStringGrid2.Cells[1, nRow]), 1, 1) = 'J' then
            CDSet1.FieldByName('JD_ALWCD').AsString := '' {J:전담수당}
         else
            if Copy(Trim(AdvStringGrid2.Cells[1, nRow]), 1, 1) = 'W' then
            CDSet1.FieldByName('OTH5_ALWCD').AsString := ''
         {W : 장애인진료수당}
         else
            if Copy(Trim(AdvStringGrid2.Cells[1, nRow]), 1, 1) = 'S' then
            CDSet1.FieldByName('SDAY_ALWCD').AsString := '';
         {S : 장애인의날 행사수당}


      end
      else
         if Trim(AdvStringGrid2.Cells[5, nRow]) = 'T' then
      begin
         if Copy(Trim(AdvStringGrid2.Cells[1, nRow]), 1, 1) = 'Y' then
            CDSet1.FieldByName('DON_DEDCD').AsString := '' {Y:간호기숙사비}
         else
            if Copy(Trim(AdvStringGrid2.Cells[1, nRow]), 1, 1) = 'Z' then
            CDSet1.FieldByName('ASCN_DEDCD').AsString := '' {Z:간호협회비}
         else
            if Copy(Trim(AdvStringGrid2.Cells[1, nRow]), 1, 1) = '3' then
            CDSet1.FieldByName('HAMSU_DEDCD').AsString := '' {3:함수회비}
         else
            if Copy(Trim(AdvStringGrid2.Cells[1, nRow]), 1, 1) = '2' then
            CDSet1.FieldByName('PARKI_DEDCD').AsString := '' {2:주차요금}
         else
            if Copy(Trim(AdvStringGrid2.Cells[1, nRow]), 1, 1) = '5' then
            CDSet1.FieldByName('TENI_DEDCD').AsString := '' {5:테니스회비}
         else
            if Copy(Trim(AdvStringGrid2.Cells[1, nRow]), 1, 1) = '6' then
            CDSet1.FieldByName('DOCT_DEDCD').AsString := '' {6:의국회비}
         else
            if Copy(Trim(AdvStringGrid2.Cells[1, nRow]), 1, 1) = '7' then
            CDSet1.FieldByName('IMMI_DEDCD').AsString := '' {7:임상,내과회비}
         else
            if Copy(Trim(AdvStringGrid2.Cells[1, nRow]), 1, 1) = 'T' then
            CDSet1.FieldByName('UNFEE_DEDCD').AsString := ''; {I:노조비}
      end;
   end;
end;

procedure TGB11101S.AdvStringGrid1ClickCell(Sender: TObject; ARow,
   ACol: Integer);
begin
   SelectRow := ARow;
end;

procedure TGB11101S.BitBtn2Click(Sender: TObject);
begin
   begin_work(ADOQuery1);
   with ADOQuery1 do
   begin
      Sql.Clear;
      Sql.Add('SELECT ID,ISNULL(DTAX_SPRT,0) DTAX_SPRT, ISNULL(SPSE,''0'') SPSE FROM GBYRADJT  WHERE ADJMT_DT  = ''20041231''');
      Open;
      First;
      while not Eof do
      begin
         begin
            with ADOQuery2 do
            begin
               sql.Clear;
               Sql.Add(' UPDATE GBSALBCT SET ');
               Sql.Add(' DTAX_SPRT = ' + IntToStr(ADOQuery1.FieldByName('DTAX_SPRT').AsInteger +
                                                  ADOQuery1.FieldByName('SPSE').AsInteger) + '   ');
               Sql.Add(' WHERE ID = ' + '''' + Trim(ADOQuery1.FieldByName('ID').AsString) + '''   ');
               ExecSql;
            end;
         end;
         Next;
      end;
   end;
   commit_work(ADOQuery1);
end;

procedure TGB11101S.dbed_Oth1_TChange(Sender: TObject);
begin
   MaskEdit1.Text := '';
   if CDSet1.FieldByName('WK_OTH1_FDT').AsString <> '' then
   begin
      if CDSet1.FieldByName('WK_OTH1_TDT').AsString <> '' then
      begin
         MaskEdit1.Text := get_NextDay(CDSet1.FieldByName('WK_OTH1_FDT').AsString, '59');
      end;
   end;
end;

procedure TGB11101S.bbt_CareCalClick(Sender: TObject);
var
   Adjmt_dt: string;
begin
   if MessageDlg('건강보험료를 계산 하시겠습니까?',
      mtWarning, [mbYes, mbNo], 0) = mrNo then
   begin
      Edit_Care.Text := FloatToStr(CDSet1SPARE_2.Value);
      Exit;
   end
   else
   begin
      //#+----------------------------------------------------------------------------+
      //#|      RPC Name        :                                 |
      //#|      Description     : 국민연금금액테이블을 조회한다.-GB1110T에서 필요함   |
      //#|      Relational Table: GBNPENCT                                            |
      //#+----------------------------------------------------------------------------+

      GBDMS.CDSet_Sysdate.Active := True;
      Adjmt_dt := IntToStr(StrToInt(Copy(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value, 1, 4)) - 1) + '%';
      GBDMS.CDSet_Sysdate.Active := False;

      with CDSet_CARE do
      begin
         Sql.Clear;
         Sql.Add('  SELECT   ');
         Sql.Add('        /*연말정산정산일*/          ADJMT_DT, ');
         Sql.Add('        /*연근로소득*/              WK_P_SUM, ');
         Sql.Add('        /*표준보수월액*/            (FLOOR(((WK_P_SUM / 12) * 0.02385) / 10) * 10) CARE_MONY  ');
         Sql.Add('   FROM  GBYRADJMT');
         Sql.Add('   WHERE  ID =:ID  ');
         Sql.Add('    AND ADJMT_DT LIKE ' + QuotedStr(Adjmt_dt) + '');
         Parameters.ParamByName('ID').Value := Trim(ed_Id.Text);
         Open;
      end;
      if CDSet_CARE.RecordCount < 1 then
      begin
         ShowMessage('전년도 연말정산 내역이 없습니다. 확인후 계산하시기 바랍니다.');
         Screen.Cursor := crArrow;
         Edit_Care.SetFocus;
         Edit_Care.SelectAll;
         Exit;
      end;
      if CDSet_CARE.RecordCount >= 1 then
      begin
         if (CDSet_CAREWK_P_SUM.Value / 12) < 280000 then
         begin
            Edit_Care.Text := FormatFloat('#,##0', 280000 * 0.02385);
         end
         else if (CDSet_CAREWK_P_SUM.Value / 12) > 65790000 then
         begin
            Edit_Care.Text := FormatFloat('#,##0', 65790000 * 0.02385);
         end
         else
         begin
            Edit_Care.Text := FormatFloat('#,##0', CDSet_CARECARE_MONY.Value);
         end;
      end;
      ShowMessage('건강보험금액이 계산되었읍니다.' + #13#13 +
         ' 금액이 맞으면 건강보험료를 수정 후 저장 하십시요.');

   end;
end;

function TGB11101S.GetAnsal(ID: String): Integer;
begin
   Result := 0;
   with ADOQuery2 do
   begin
      Close;
      SQL.Clear;
      SQL.Add( ' SELECT NORMAL_SAL                     ' );
      SQL.Add( '   FROM GBMOSALTJ_FIX A                ' );
      SQL.Add( '  WHERE A.ID = :ID                     ' );
      SQL.Add( '    AND A.YR = ( SELECT MAX(YR)        ' );
      SQL.Add( '                   FROM GBMOSALTJ_FIX  ' );
      SQL.Add( '                  WHERE ID = A.ID )    ' );

      Parameters.ParamByName('ID').Value := ID;
      Open;

      if RecordCount < 1 then exit;

      Result := Trunc(FieldByName('NORMAL_SAL').AsCurrency);

   end;
end;

function  TGB11101S.GetFamilySudang(ID, nDte: String): Integer;
begin
   Result := 0;

   if Trim(nDte) = '' then
   begin
      GBDMS.CDSet_Sysdate.Active := True;
      nDte := GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString;
      GBDMS.CDSet_Sysdate.Active := False;
   end;

   Result := fn_get_baiuja(ID, nDte) + fn_get_buyang_n(ID, nDte);
end;

function  TGB11101S.ChkEditInfo: Boolean;
begin
   Result := CDSet1.Active;
   if not Result then
   begin
      ShowMessage('먼저 개인별 조회를 실시하십시요');
      if ed_Id.CanFocus then ed_Id.SetFocus;
      Exit;
   end;

end;

end.

