unit GB1110T;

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
   sButtonControl,
   sCustomButton,
   GradRoundBtn, sBitBtn;

type
   TGB1110S = class(TForm)
      DS1: TDataSource;
      DS_Sudang: TDataSource;
      gbx_Etc: TGroupBox;
      Label22: TLabel;
      Label5: TLabel;
      Label65: TLabel;
      dbed_Teach_No: TDBEdit;
      dbed_Teach_Num: TDBEdit;
      dbed_Teach_Lnd: TDBEdit;
      Label64: TLabel;
      Label4: TLabel;
      dbed_Deposit: TDBEdit;
      dbed_Hamsu: TDBEdit;
      Label8: TLabel;
      Label26: TLabel;
      Label31: TLabel;
      Label7: TLabel;
      Label15: TLabel;
      Label1: TLabel;
      Label33: TLabel;
      dbed_Careins_No: TDBEdit;
      dbed_Py_Book_1: TDBEdit;
      dblcbx_Bank1: TDBLookupComboBox;
      dbed_RinSuNo: TDBEdit;
      dbed_Npen_Grcd: TDBEdit;
      dblcbx_Rinsu_Cp: TDBLookupComboBox;
      DS_Debt: TDataSource;
      dbed_Npen_Mony: TDBEdit;
      StatusBar1: TStatusBar;
      dbed_Teach_Mn: TDBEdit;
      Label51: TLabel;
      dbed_Oth_D_Mn_1: TDBEdit;
      Label52: TLabel;
      dbed_Oth_D_Mn_2: TDBEdit;
      DS_Insa: TDataSource;
      DS_NPEN: TDataSource;
      Timer1: TTimer;
      Timer2: TTimer;
      Label23: TLabel;
      dbed_Oth_Py1: TDBEdit;
      gbx_Main: TGroupBox;
      Label10: TLabel;
      Label11: TLabel;
      Label12: TLabel;
      Label13: TLabel;
      Label16: TLabel;
      Label3: TLabel;
      Label14: TLabel;
      Label25: TLabel;
      Label29: TLabel;
      Label18: TLabel;
      Label2: TLabel;
      Label34: TLabel;
      Label20: TLabel;
      Label80: TLabel;
      dblcbx_Jobtype_Cd: TDBLookupComboBox;
      dblcbx_Posrk_Cd: TDBLookupComboBox;
      dbed_Sprt: TDBEdit;
      dbed_Dtax_Sprt: TDBEdit;
      dbed_Oldid: TDBEdit;
      dbed_Pystep_Dt: TDBEdit;
      dbed_Ret_Dt: TDBEdit;
      dbed_New_Pystep: TDBEdit;
      dbed_Old_Pystep: TDBEdit;
      dbed_Jobtype1_Cd: TDBEdit;
      dbed_Spse: TDBEdit;
      dbed_Debt_Cnt: TDBEdit;
      gbx_Condition: TGroupBox;
      Label85: TLabel;
      Label84: TLabel;
      Label19: TLabel;
      sbt_1111: TSpeedButton;
      Label9: TLabel;
      dbed_Inhospid: TDBEdit;
      ed_Id: TEdit;
      dbed_Ssn: TDBEdit;
      dbed_Nm: TDBEdit;
      ed_Nm: TEdit;
      Label28: TLabel;
      dbed_Job_Cd: TDBEdit;
      lb_JobNm: TLabel;
      dbed_Ret_Pno: TDBEdit;
      DS_Retn: TDataSource;
      Label30: TLabel;
      dbed_Lu_Bnk_Nm: TDBEdit;
      Label58: TLabel;
      dbed_Mid_Ret_Dt: TDBEdit;
      cbx_DutyNm: TComboBox;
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
      dbEditJobType: TDBEdit;
      dbeditPoskcd: TDBEdit;
      dbEdit_Cu_Duty_Cd: TDBEdit;
      dbEditBnk_cd1: TDBEdit;
      dbEditrisu_cp: TDBEdit;
      dbeditcost_unt_cd: TDBEdit;
      CDSet_InsaMID_RET_DT: TStringField;
      CDSet_InsaADJMT_DT: TStringField;
      dblcbx_Cu_Duty_Cd: TDBLookupComboBox;
      CDSet_InsaADDR2: TStringField;
      DBLookupComboBox1: TDBLookupComboBox;
      Panel1: TPanel;
      Panel2: TPanel;
      gbx_Work: TGroupBox;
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
      Panel3: TPanel;
      gbx_Ot: TGroupBox;
      Label6: TLabel;
      Label17: TLabel;
      Label63: TLabel;
      Label68: TLabel;
      Label69: TLabel;
      Label36: TLabel;
      Label37: TLabel;
      Label38: TLabel;
      dbed_Ot_Hol_Wk: TDBEdit;
      dbed_Ot_Ovr_Tm: TDBEdit;
      dbed_Ot_Ngt_Tm: TDBEdit;
      dbed_Ot_Normal: TDBEdit;
      dbed_Ot_Tm1: TDBEdit;
      dbed_Ot_Ptm_Otm: TDBEdit;
      dbed_Ot_Tm2: TDBEdit;
      dbed_Ot_Ptm_Wtm: TDBEdit;
      GroupBox1: TGroupBox;
      Label66: TLabel;
      Label67: TLabel;
      dbed_Univ_Fee: TDBEdit;
      Panel4: TPanel;
      Panel5: TPanel;
      Label21: TLabel;
      Label27: TLabel;
      Label35: TLabel;
      bbt_Insert: TBitBtn;
      BitBtn1: TBitBtn;
      GroupBox2: TGroupBox;
      AdvStringGrid1: TAdvStringGrid;
      GroupBox3: TGroupBox;
      AdvStringGrid2: TAdvStringGrid;
      DBEdit1: TDBEdit;
      Label40: TLabel;
      DBEdit2: TDBEdit;
      Label49: TLabel;
      DBEdit3: TDBEdit;
      Label39: TLabel;
      DBEdit4: TDBEdit;
      DBEdit5: TDBEdit;
      DBLookupComboBox2: TDBLookupComboBox;
      ADOQuery1: TADOQuery;
      Label50: TLabel;
      DBEdit6: TDBEdit;
      BitBtn2: TBitBtn;
      ADOQuery2: TADOQuery;
      CDSet_InsaPREV_ID: TStringField;
      Label53: TLabel;
      DBEdit7: TDBEdit;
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
      CDSet1OT_PTM_WTM: TIntegerField;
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
      DBEdit8: TDBEdit;
      MaskEdit1: TMaskEdit;
      bbt_Exit: TsBitBtn;
      bbt_Save: TsBitBtn;
      bbt_Delete: TsBitBtn;
      bbt_Query: TsBitBtn;
      CDSet1OLDID: TStringField;
      bbt_CareCal: TGradRoundBtn;
      CDSet_CARE: TADOQuery;
      DS_CARE: TDataSource;
      CDSet_CAREADJMT_DT: TStringField;
      CDSet_CAREWK_P_SUM: TFloatField;
      CDSet_CARECARE_MONY: TFloatField;
      Edit_Care: TEdit;
    CDSet1JD_ALWCD: TStringField;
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
      procedure dbed_Npen_MonyKeyPress(Sender: TObject; var Key: Char);
      procedure CDSet1NPEN_GRCDChange(Sender: TField);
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
      procedure CDSet1TEACH_NUMChange(Sender: TField);
      procedure cbx_DutyNmKeyPress(Sender: TObject; var Key: Char);
      procedure CDSet1BeforePost(DataSet: TDataSet);
      procedure dbEdit_Cu_Duty_CdEnter(Sender: TObject);
      procedure dbeditcost_unt_cdEnter(Sender: TObject);
      procedure dbEdit_Cu_Duty_CdChange(Sender: TObject);
      procedure cbx_DutyNmCloseUp(Sender: TObject);
      procedure dbEditMiddle_clsChange(Sender: TObject);
      procedure dbEditHigh_clsChange(Sender: TObject);
      procedure dbEditBnk_cd1Change(Sender: TObject);
      procedure dbEditBnk_cd2Change(Sender: TObject);
      procedure dbEditrisu_cpChange(Sender: TObject);
      procedure dbEditpa_pl_clsChange(Sender: TObject);
      procedure ed_NmEnter(Sender: TObject);
      procedure dbeditcost_unt_cdChange(Sender: TObject);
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
      procedure CDSet1WK_ABS_CLSChange(Sender: TField);
      procedure BitBtn2Click(Sender: TObject);
      procedure dbed_Oth1_TChange(Sender: TObject);
      procedure ed_NmChange(Sender: TObject);
      procedure bbt_CareCalClick(Sender: TObject);
      procedure CDSet1SPARE_2Change(Sender: TField);
   private
      { Private declarations }
      sRCROW, SelectRow: Integer;
      s_New, iResult: string;
      st_DeptCd: TStringList;
      st_DutyCd: TStringList;
      s_CurTime: string;                          {시스템 날짜와 시각을 알려주기 위한 변수}
      sOldText: string;                           {dblookupcombobox의 이전값을 받기위한 변수}
      s_New_To_Old: string;                       {현호봉값을 구호봉에 넣어주기위한 변수}
      function TQueryCDSetSelect_Routine(m_pCode: string): Integer;
      function TQueryCDSet_InsaSelect_Routine(m_pCode: string): Integer;
      function TQueryCDSet_SudangSelect_Routine(m_pCode: string): Integer;
      function TQueryCDSet_DeptSelect_Routine(m_pCode: string): Integer;
      function CDSetMaster_Insert_Procedure: string; /// Insert_Query
      function CDSetMaster_UpDate_Procedure: string;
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
   GB1110S: TGB1110S;

implementation

uses GBDMT,
   GB1111T,
   GB1112T,
   mUtils,
   PCLASS1,
   PCLASS2,
   GASPLHT,
   comfunc;

const                                             {상수 선언부분 - 교원공제 관련}
   I_Tmax = 700;                                  {교원공제 최대한계 구좌수. 변경시 값을 바꾸면 됨}
   I_Unit_Mony = 600;                             {교원공제 구좌당 단가. 변경시 값을 바꾸면 됨}

   {$R *.DFM}

procedure TGB1110S.FormShow(Sender: TObject);
begin
   lb_JobNm.Caption := '';
   SelectRow := 0;
   //1999.09.13  lb_Teach_Num.Caption := '';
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
   //if GBDMS.CDSet0509.Active = False then GBDMS.CDSet0509.Active := True;
   if GBDMS.CDSet007.Active = False then
      GBDMS.CDSet007.Active := True;
   if GBDMS.CDSet008.Active = False then
      GBDMS.CDSet008.Active := True;
   //if GBDMS.CDSet009.Active = False then GBDMS.CDSet009.Active := True;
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

procedure TGB1110S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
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
   //if GBDMS.CDSet0509.Active = True then GBDMS.CDSet0509.Active := False;
   if GBDMS.CDSet007.Active = True then
      GBDMS.CDSet007.Active := False;
   if GBDMS.CDSet008.Active = True then
      GBDMS.CDSet008.Active := False;
   if GBDMS.CDSet098.Active = True then
      GBDMS.CDSet098.Active := False;
   //if GBDMS.CDSet009.Active = True then GBDMS.CDSet009.Active := False;
end;

procedure TGB1110S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB1110S := nil;
   Action := caFree;
end;

procedure TGB1110S.bbt_ExitClick(Sender: TObject);
begin
   Close;
end;

////CDSet1 테이블 조회 Query....

function TGB1110S.TQueryCDSetSelect_Routine(m_pCode: string): Integer;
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

         (*
                        Sql.Add('SELECT                                                            ');
                        Sql.Add(' /* Y */ /*개인번호*/        A.ID                  ID          ,  ');
                        Sql.Add(' /*직종코드*/                A.JOBTYPE_CD          JOBTYPE_CD  ,  ');
                        Sql.Add(' /*성명*/                    A.NM                  NM          ,  ');
                        Sql.Add(' /*주민등록번호*/            A.SSN                 SSN         ,  ');
                        Sql.Add(' /*직종구분*/                A.JOBTYPE1_CD         JOBTYPE1_CD ,  ');
                        Sql.Add(' /*직급코드*/                A.POSRK_CD            POSRK_CD    ,  ');
                        Sql.Add(' /*최신호봉*/                A.NEW_PYSTEP          NEW_PYSTEP  ,  ');
                        Sql.Add(' /*구호봉*/                  A.OLD_PYSTEP          OLD_PYSTEP  ,  ');
                        Sql.Add(' /*현재직책코드*/            A.CU_DUTY_CD          CU_DUTY_CD  ,  ');
                        Sql.Add(' /*책임회계단위코드*/        A.COST_UNT_CD         COST_UNT_CD ,  ');
                        Sql.Add(' /*현호봉승급기준일자*/      A.PYSTEP_DT           PYSTEP_DT   ,  ');
                        Sql.Add(' /*입사일자*/                A.IN_HOSPI_DT         IN_HOSPI_DT ,  ');
                        Sql.Add(' /*발령구분코드*/            A.ENTR_CLS_CD         ENTR_CLS_CD ,  ');
                        Sql.Add(' /*이전개인번호*/            A.OLD_ID              OLD_ID      ,  ');
                        Sql.Add(' /*단체퇴직보험가입회사*/    A.RINSU_CP            RINSU_CP    ,  ');
                        Sql.Add(' /*단체퇴직보험가입번호*/    A.RINSU_NO            RINSU_NO    ,  ');
                        Sql.Add(' /*퇴직연금가입회사*/        A.RET_PEN_CP          RET_PEN_CP  ,  ');
                        Sql.Add(' /*퇴직연금가입번호*/        A.RET_PEN_NO          RET_PEN_NO  ,  ');
                        Sql.Add(' /*급상여처리구분*/          A.PYBON_CLS           PYBON_CLS   ,  ');
                        Sql.Add(' /*기타처리구분*/            A.OTH_CLS             OTH_CLS     ,  ');
                        Sql.Add(' /*배우자 */                 A.SPSE                SPSE        ,  ');
                        Sql.Add(' /*세공제부양가족*/          A.DTAX_SPRT           DTAX_SPRT   ,  ');
                        Sql.Add(' /*부양가족*/                A.SPRT                SPRT        ,  ');
                        Sql.Add(' /*경로부양*/                A.ROLD_SPRT           ROLD_SPRT   ,  ');
                        Sql.Add(' /*장애자*/                  A.CRIPPLE             CRIPPLE     ,  ');
                        Sql.Add(' /*여자세대주*/              A.F_HUSEH             F_HUSEH     ,  ');
                        Sql.Add(' /*무주택*/                  A.NO_HOUSE            NO_HOUSE    ,  ');
                        Sql.Add(' /*맞벌이공제구분*/          A.DINCME_D            DINCME_D    ,  ');
                        Sql.Add(' /*예비1*/                   A.SPARE_1             SPARE_1     ,  ');
                        Sql.Add(' /*예비2*/                   A.SPARE_2             SPARE_2     ,  ');
                        Sql.Add(' /*직책수당코드*/            A.DUTY_ALWCD          DUTY_ALWCD  ,  ');
                        Sql.Add(' /*기술수당코드*/            A.TECH_ALWCD          TECH_ALWCD  ,  ');
                        Sql.Add(' /*출납수당코드*/            A.MNTR_ALWCD          MNTR_ALWCD  ,  ');
                        Sql.Add(' /*별정수당코드*/            A.SPEC_ALWCD          SPEC_ALWCD  ,  ');
                        Sql.Add(' /*별정직책수당코드*/        A.SP_C_ALWCD          SP_C_ALWCD  ,  ');
                        Sql.Add(' /*별정업무보조수당코드*/    A.SP_P_ALWCD          SP_P_ALWCD  ,  ');
                        Sql.Add(' /*별정전문직수당코드*/      A.SP_E_ALWCD          SP_E_ALWCD  ,  ');
                        Sql.Add(' /*감사수당코드*/            A.AUDT_ALWCD          AUDT_ALWCD  ,  ');
                        Sql.Add(' /*비서수당코드*/            A.SEC_ALWCD           SEC_ALWCD   ,  ');
                        Sql.Add(' /*반장수당코드*/            A.LDR_ALWCD           LDR_ALWCD   ,  ');
                        Sql.Add(' /*정액수당코드*/            A.FXMN_ALWCD          FXMN_ALWCD  ,  ');
                        Sql.Add(' /*위험수당코드*/            A.DNGR_ALWCD          DNGR_ALWCD  ,  ');
                        Sql.Add(' /*대우수당코드*/            A.DWOO_ALWCD          DWOO_ALWCD  ,  ');
                        Sql.Add(' /*업무보조비코드*/          A.PRMT_ALWCD          PRMT_ALWCD  ,  ');
                        Sql.Add(' /*기타수당코드1*/           A.OTH1_ALWCD          OTH1_ALWCD  ,  ');
                        Sql.Add(' /*기타수당코드2*/           A.OTH2_ALWCD          OTH2_ALWCD  ,  ');
                        Sql.Add(' /*기타수당코드3*/           A.OTH3_ALWCD          OTH3_ALWCD  ,  ');
                        Sql.Add(' /*기타수당코드4*/           A.OTH4_ALWCD          OTH4_ALWCD  ,  ');
                        Sql.Add(' /*기타수당코드5*/           A.OTH5_ALWCD          OTH5_ALWCD  ,  ');
                        Sql.Add(' /*노조회비코드*/            A.UNFEE_DEDCD         UNFEE_DEDCD ,  ');
                        Sql.Add(' /*기숙사비코드*/            A.DON_DEDCD           DON_DEDCD   ,  ');
                        Sql.Add(' /*장기발전기금코드*/        A.LFUND_DEDCD         LFUND_DEDCD ,  ');
                        Sql.Add(' /*협회비코드*/              A.ASCN_DEDCD          ASCN_DEDCD  ,  ');
                        Sql.Add(' /*함수회비코드*/            A.HAMSU_DEDCD         HAMSU_DEDCD ,  ');
                        Sql.Add(' /*주차요금코드*/            A.PARKI_DEDCD         PARKI_DEDCD ,  ');
                        Sql.Add(' /*은행대출금코드*/          A.BNKLN_DEDCD         BNKLN_DEDCD ,  ');
                        Sql.Add(' /*테니스회비코드*/          A.TENI_DEDCD          TENI_DEDCD  ,  ');
                        Sql.Add(' /*의국회비코드*/            A.DOCT_DEDCD          DOCT_DEDCD  ,  ');
                        Sql.Add(' /*내과임상공제코드*/        A.IMMI_DEDCD          IMMI_DEDCD  ,  ');
                        Sql.Add(' /*기타공제코드1*/           A.OTH1_DEDCD          OTH1_DEDCD  ,  ');
                        Sql.Add(' /*기타공제코드2*/           A.OTH2_DEDCD          OTH2_DEDCD  ,  ');
                        Sql.Add(' /*기타공제코드3*/           A.OTH3_DEDCD          OTH3_DEDCD  ,  ');
                        Sql.Add(' /*기타공제코드4*/           A.OTH4_DEDCD          OTH4_DEDCD  ,  ');
                        Sql.Add(' /*기타공제코드5*/           A.OTH5_DEDCD          OTH5_DEDCD  ,  ');
                        Sql.Add(' /*중학학자금구분*/          A.MIDDLE_CLS          MIDDLE_CLS  ,  ');
                        Sql.Add(' /*고교학자금구분*/          A.HIGH_CLS            HIGH_CLS    ,  ');
                        Sql.Add(' /*대학학자금*/              A.UNIV_FEE            UNIV_FEE    ,  ');
                        Sql.Add(' /*근태예비*/                A.WK_ABS_CLS          WK_ABS_CLS  ,  ');
                        Sql.Add(' /*근태감봉구분*/            A.WK_CUT_CLS          WK_CUT_CLS  ,  ');
                        Sql.Add(' /*근태감봉시작일자*/        A.WK_CUT_FDT          WK_CUT_FDT  ,  ');
                        Sql.Add(' /*근태감봉종료일자*/        A.WK_CUT_TDT          WK_CUT_TDT  ,  ');
                        Sql.Add(' /*근태병가구분*/            A.WK_SIC_CLS          WK_SIC_CLS  ,  ');
                        Sql.Add(' /*근태병가시작일자*/        A.WK_SIC_FDT          WK_SIC_FDT  ,  ');
                        Sql.Add(' /*근태병가종료일자*/        A.WK_SIC_TDT          WK_SIC_TDT  ,  ');
                        Sql.Add(' /*근태휴직구분*/            A.WK_SUS_CLS          WK_SUS_CLS  ,  ');
                        Sql.Add(' /*근태휴직시작일자*/        A.WK_SUS_FDT          WK_SUS_FDT  ,  ');
                        Sql.Add(' /*근태휴직종료일자*/        A.WK_SUS_TDT          WK_SUS_TDT  ,  ');
                        Sql.Add(' /*근태연수구분*/            A.WK_EDU_CLS          WK_EDU_CLS  ,  ');
                        Sql.Add(' /*근태연수시작일자*/        A.WK_EDU_FDT          WK_EDU_FDT  ,  ');
                        Sql.Add(' /*근태연수종료일자*/        A.WK_EDU_TDT          WK_EDU_TDT  ,  ');
                        Sql.Add(' /*근태파견구분*/            A.WK_PA_CLS           WK_PA_CLS   ,  ');
                        Sql.Add(' /*근태파견시작일자*/        A.WK_PA_FDT           WK_PA_FDT   ,  ');
                        Sql.Add(' /*근태파견종료일자*/        A.WK_PA_TDT           WK_PA_TDT   ,  ');

                        Sql.Add(' /*파견지구분*/              A.PA_PL_CLS           PA_PL_CLS   ,  ');
                        Sql.Add(' /*근태정직구분*/            A.WK_SSP_CLS          WK_SSP_CLS  ,  ');
                        Sql.Add(' /*근태정직시작일자*/        A.WK_SSP_FDT          WK_SSP_FDT  ,  ');
                        Sql.Add(' /*근태정직종료일자*/        A.WK_SSP_TDT          WK_SSP_TDT  ,  ');
                        Sql.Add(' /*근태기타근태코드1*/       A.WK_OTH1             WK_OTH1     ,  ');
                        Sql.Add(' /*근태기타1시작일자*/       A.WK_OTH1_FDT         WK_OTH1_FDT ,  ');
                        Sql.Add(' /*근태기타1종료일자*/       A.WK_OTH1_TDT         WK_OTH1_TDT ,  ');
                        Sql.Add(' /*근태기타근태코드2*/       A.WK_OTH2             WK_OTH2     ,  ');
                        Sql.Add(' /*근태기타근태코드3*/       A.WK_OTH3             WK_OTH3     ,  ');
                        Sql.Add(' /*특근휴근일수*/         ISNULL(A.OT_HOL_WK,0)    OT_HOL_WK   ,  ');
                        Sql.Add(' /*특근시간외근무시간*/   ISNULL(A.OT_OVR_TM,0)    OT_OVR_TM   ,  ');
                        Sql.Add(' /*특근야간근무시간*/     ISNULL(A.OT_NGT_TM,0)    OT_NGT_TM   ,  ');
                        Sql.Add(' /*특근통상야근*/         ISNULL(A.OT_NORMAL,0)    OT_NORMAL   ,  ');
                        Sql.Add(' /*특근시간제근무시간*/   ISNULL(A.OT_PTM_WTM,0)   OT_PTM_WTM  ,  ');
                        Sql.Add(' /*특근시간제시간외시간*/ ISNULL(A.OT_PTM_OTM,0)   OT_PTM_OTM  ,  ');
                        Sql.Add(' /*특근명절근무시간*/     ISNULL(A.OT_TM1,0)       OT_TM1      ,  ');
                        Sql.Add(' /*특근시간제주휴일시간*/ ISNULL(A.OT_TM2,0)       OT_TM2      ,  ');
                        Sql.Add(' /*특근기타시간3*/        ISNULL(A.OT_TM3,0)       OT_TM3      ,  ');
                        Sql.Add(' /*특근기타시간4*/        ISNULL(A.OT_TM4,0)       OT_TM4      ,  ');
                        Sql.Add(' /*결근일수*/             ISNULL(A.ABS_DAYS,0)     ABS_DAYS    ,  ');
                        Sql.Add(' /*기타지급1*/            ISNULL(A.OTH_PY1,0)      OTH_PY1     ,  ');
                        Sql.Add(' /*기타지급2*/            ISNULL(A.OTH_PY2,0)      OTH_PY2     ,  ');
                        Sql.Add(' /*중고학자금*/              A.TEEN_FEE            TEEN_FEE    ,  ');
                        Sql.Add(' /*교원공제번호*/            A.TEACH_NO            TEACH_NO    ,  ');
                        Sql.Add(' /*교원공제구좌수*/       ISNULL(A.TEACH_NUM,0)    TEACH_NUM   ,  ');
                        Sql.Add(' /*교원공제금*/              A.TEACH_MN            TEACH_MN    ,  ');
                        Sql.Add(' /*교원공제대출금*/          A.TEACH_LND           TEACH_LND   ,  ');
                        Sql.Add(' /*국민연금*/                A.NPEN_MONY           NPEN_MONY   ,  ');
                        Sql.Add(' /*국민연금등급코드*/        A.NPEN_GRCD           NPEN_GRCD   ,  ');
                        Sql.Add(' /*국민연금결정액*/          A.NPEN_DCSN           NPEN_DCSN   ,  ');
                        Sql.Add(' /*기타공제금액1*/           A.OTH_D_MN1           OTH_D_MN1   ,  ');
                        Sql.Add(' /*기타공제금액2*/           A.OTH_D_MN2           OTH_D_MN2   ,  ');
                        Sql.Add(' /*정산예치금*/              A.DEPOSIT             DEPOSIT     ,  ');
                        Sql.Add(' /*의료보험증번호*/ SUBSTRING(A.CAREINS_NO,1,5)    CAREINS_NO  ,  ');
                        Sql.Add(' /*지급은행코드1*/           A.PY_BNK_CD1          PY_BNK_CD1  ,  ');
                        Sql.Add(' /*급여이체통장번호1*/       A.PY_BOOK_1           PY_BOOK_1   ,  ');
                        Sql.Add(' /*지급은행코드2*/           A.PY_BNK_CD2          PY_BNK_CD2  ,  ');
                        Sql.Add(' /*급여이체통장번호2*/       A.PY_BOOK_2           PY_BOOK_2   ,  ');
                        Sql.Add(' /*상여지급율*/              A.B_RATE              B_RATE      ,  ');
                        Sql.Add(' /*퇴직금중간정산일자*/      A.RET_M_NY            RET_M_NY    ,  ');
                        Sql.Add(' /*퇴직일자*/                A.RET_DT              RET_DT      ,  ');
                        Sql.Add(' /*수정일*/                  A.EDIT_DT             EDIT_DT     ,  ');
                        Sql.Add('                             A.EDIT_ID             EDIT_ID     ,  ');
                        Sql.Add(' /*직무*/                    A.JOB_CD              JOB_CD      ,  ');
                        Sql.Add(' /*우편번호*/                C.ADDR_ZIP            ADDR_ZIP    ,  ');
                        Sql.Add(' /*주소    */                C.ADDR                ADDR        ,  ');
                        Sql.Add(' /*중간퇴직일자  */          B.MID_RET_DT          MID_RET_DT  ,  ');
                        Sql.Add(' /*중간퇴직정산일자  */      B.ADJMT_DT            ADJMT_DT       ');
                        Sql.Add(' FROM GBSALBCT A, GBRETMIT B, GAINSAMT C                           ');
                        Sql.Add(' WHERE A.ID =:ID_IN                                               ');
                        Sql.Add(' AND   B.ID *= A.ID  		                                   ');
                        Sql.Add(' AND   B.ID *= C.ID  		                                   ');
         *)
                        //Parameters.ParamByName('ID_IN').Value    :=  Trim(m_pCode);
         open;
      finally
         Screen.Cursor := crArrow;
      end;
      if RecordCount > 0 then
         Result := 1;
   end;
end;

////CDSet_Sudang.... Query Select .....

function TGB1110S.TQueryCDSet_SudangSelect_Routine(m_pCode: string): Integer;
var
   II: Integer;
begin
   Result := -1;
   with CDSet_Sudang do
   begin
      try
         Screen.Cursor := crSqlWait;
         Sql.Clear;
         Sql.Add('SELECT                                                              ');
         Sql.Add(' /* Y */ /*급여항목대분코드*/ A.ITM_LAR_CD              ITM_LAR_CD, ');
         Sql.Add(' /* Y */ /*급여항목세분코드*/ A.ITM_SMA_CD              ITM_SMA_CD, ');
         Sql.Add(' /*급여코드한글명*/           B.KOR_NM                  KOR_NM,     ');
         Sql.Add(' /*급여항목금액*/             ISNULL(A.ITM_MN,0)        ITM_MN,     ');
         Sql.Add(' /*급여항목금액(OLD)*/        ISNULL(A.ITM_OLDMN,0)     ITM_OLDMN,  ');
         Sql.Add(' /*급여항목명*/               A.ITM_NM                  ITM_NM,     ');
         Sql.Add(' /*수정일*/                   A.EDIT_DT                 EDIT_DT,    ');
         Sql.Add(' /*수정자*/                   A.EDIT_ID                 EDIT_ID     ');
         Sql.Add(' FROM GBPYNMMT A, GBCCODET B                                        ');
         Sql.Add(' WHERE B.LARGRP_CD IN (''T'',''S'')                                 ');
         //Sql.Add(' WHERE A.ITM_LAR_CD||A.ITM_SMA_CD = :ITM_CD_IN    ');
         Sql.Add(' AND RTRIM(B.LARGRP_CD)  = SUBSTRING(RTRIM(A.ITM_LAR_CD),1,1)       ');
         Sql.Add(' AND RTRIM(B.SMAGRP_CD)  = SUBSTRING(RTRIM(A.ITM_LAR_CD),2,1)       ');
         Sql.Add(' ORDER BY A.ITM_LAR_CD,A.ITM_SMA_CD                                 ');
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

procedure TGB1110S.AdvString2_Insert_Procedure;
var
   II, k: integer;
   scode: string;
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
   AdvStringGrid2.RowCount := sRCROW;
end;

procedure TGB1110S.AdvString2_Insert_Pro(sCode, GValue: string);
var
   II, J: integer;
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

function TGB1110S.TQueryCDSet_InsaSelect_Routine(m_pCode: string): Integer;
begin
   Result := -1;
   with CDSet_Insa do
   begin
      try
         Screen.Cursor := crSqlWait;
         Sql.Clear;
         Sql.Add(' SELECT A.ID, A.NM, A.SSN, A.JOBTYPE_CD, A.POSRK_CD, A.PYSTEP, A.DUTY_CD1,A.PTM_WKTM,');
         Sql.Add('  A.DEPT_CD, A.PYSTEP_DTE, A.IN_DTE, A.JOB_CD, A.ADDR_ZIP, A.ADDR,A.ADDR2,B.MID_RET_DT,B.ADJMT_DT,A.PREV_ID ');
         Sql.Add(' FROM  GAINSAMT A, GBRETMIT B ');
         Sql.Add(' WHERE  A.ID = :ID_IN ');
         Sql.Add('   AND  A.ID *= B.ID  ');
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

function TGB1110S.TQueryCDSet_DeptSelect_Routine(m_pCode: string): Integer;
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

procedure TGB1110S.bbt_QueryClick(Sender: TObject);
var
   i, j, k: integer;
   scode: string;
   sKeyValue: string;
begin
   if Length(ed_Id.Text) = 0 then
   begin
      MessageDlg('개인번호를 입력하시고 조회하십시요.',
         mtWarning, [mbOK], 0);
      GB1110S.ed_Id.SetFocus;
      Exit;
   end;

   for j := ComponentCount - 1 downto 0 do
   begin
      if (Components[j] is TDBEdit) then
         if (Components[j] as TDBEdit).Font.Color = clRed then
            (Components[j] as TDBEdit).Font.Color := clBlack;

      if (Components[j] is TDBLookupComboBox) then
         if (Components[j] as TDBLookupComboBox).Font.Color = clRed then
            (Components[j] as TDBLookupComboBox).Font.Color := clBlack;
   end;

   lb_JobNm.Caption := '';
   //1999.09.13  GB1110S.lb_Teach_Num.Caption := '';

   ///급여기본정보테이블을 조회한다.
   TQueryCDSetSelect_Routine(Trim(ed_Id.Text));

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
         else                                     {인사마스터에 자료가 있을 때}
         begin
            CDSet1.Append;
            CDSet1ID.Value := CDSet_InsaID.Value;
            CDSet1NM.Value := CDSet_InsaNM.Value;
            ed_Nm.Text := CDSet_InsaNM.Value;
            CDSet1SSN.Value := CDSet_InsaSSN.Value;
            CDSet1JOBTYPE_CD.Value := CDSet_InsaJOBTYPE_CD.Value;
            {직급을 filtering한다. 1999.12.13}
            //dblcbx_Jobtype_CdClick(Sender);
            CDSet1POSRK_CD.Value := CDSet_InsaPOSRK_CD.Value;

            CDSet1NEW_PYSTEP.Value := CDSet_InsaPYSTEP.Value;
            CDSet1CU_DUTY_CD.Value := CDSet_InsaDUTY_CD1.Value;
            CDSet1COST_UNT_CD.Value := CDSet_InsaDEPT_CD.Value;
            CDSet1PYSTEP_DT.Value := CDSet_InsaPYSTEP_DTE.Value;
            CDSet1IN_HOSPI_DT.Value := CDSet_InsaIN_DTE.Value;
            //1999.09.20 추가
            CDSet1JOB_CD.Value := CDSet_InsaJOB_CD.Value;
            CDSet1ADDR.Value := CDSet_InsaADDR2.Value + ' ' + CDSet_InsaADDR.Value;
            CDSet1ADDR_ZIP.Value := CDSet_InsaADDR_ZIP.Value;
            CDSet1OLD_ID.Value := CDSet_InsaPREV_ID.Value;

            if Length(CDSet1JOBTYPE_CD.Value) > 0 then {직종이 등록되어 있는 자료만}
            begin
               {직급을 filtering}
               //dblcbx_Jobtype_CdClick(Sender);

               {직종코드에 따라 대분직종(파트)를 변경시키는 부분}
               i := StrToInt(CDSet1JOBTYPE_CD.Value);
               case i of                          {직종코드의 종류에 따라}
                  14, 15, 16, 46, 92, 95, 96, 97:
                     //dbed_Jobtype1_Cd.Text := '2' ; {직종구분을 전공의('2')로}
                     CDSet1JOBTYPE1_CD.Value := '2';
                  10, 11, 12, 13, 20, 21, 22, 23, 24, 80:
                     // 2006-05-23 P6001 서광석 촉탁교수직(24) 추가 (신정선샘 요청)
                        //dbed_Jobtype1_Cd.Text := '3' ; {직종구분을 교수직('3')로}
                     CDSet1JOBTYPE1_CD.Value := '3';
                  61, 63:
                     //dbed_Jobtype1_Cd.Text := '4' ; {직종구분을 단시간('4')로}
                     CDSet1JOBTYPE1_CD.Value := '4';
                  62, 64:
                     //dbed_Jobtype1_Cd.Text := '4' ; {직종구분을 단시간('4')로}
                     CDSet1JOBTYPE1_CD.Value := '5';
               else
                  //dbed_JobType1_Cd.Text := '1';            {직종구분을 일반직('1')로}
                  CDSet1JOBTYPE1_CD.Value := '1';
               end;

               {직종이 간호직(32)과 보건직(34)은
               기술수당(SE) 25,000(5)이 자동입력되도록 함. 1999.07.12}
               {기본적으로 지급하는 기술수당이 25,000이 아니라 15,000(7)임. 1999.07.27}
               {약무직('33)도 기술수당 15,000으로 셋팅되도록 수정. 1999.11.09}
               {촉탁간호(72),촉탁약무(73),촉탁보건(74)도 추가함. 1999.12.13}
               if ((CDSet1JOBTYPE_CD.Value = '32') or
                  (CDSet1JOBTYPE_CD.Value = '33') or
                  (CDSet1JOBTYPE_CD.Value = '34') or
                  (CDSet1JOBTYPE_CD.Value = '72') or
                  (CDSet1JOBTYPE_CD.Value = '73') or
                  (CDSet1JOBTYPE_CD.Value = '74')) then
               begin
                  CDSet1TECH_ALWCD.Value := '7';

               end;

               {파트구분이 일반직(1)이면 위험수당(SF) 35,000(3-을),
               전공의(2)이면 위험수당(SF) 40,000(1-갑)이
               자동입력되도록 함. 1999.07.12}
               {간호직과 약무직은 위험수당을 37,500(2-을)으로 함. 1999.11.09}
               {보건직(34),촉탁간호(72),촉탁약무(73),촉탁보건(74)도 추가함. 1999.12.13}
               if ((dbed_Jobtype1_Cd.Text = '1') or
                  (dbed_Jobtype1_Cd.Text = '2')) then
               begin
                  if dbed_Jobtype1_Cd.Text = '2' then
                     CDSet1DNGR_ALWCD.Value := '1'
                  else
                  begin
                     //CDSet1DNGR_ALWCD.Value := Return_Denger_Code(CDSet1COST_UNT_CD.Value,CDSet1JOBTYPE_CD.Value);

                     if ((CDSet1JOBTYPE_CD.Value = '32') or //간호
                        (CDSet1JOBTYPE_CD.Value = '33') or //약무
                        (CDSet1JOBTYPE_CD.Value = '34') or //보건
                        (CDSet1JOBTYPE_CD.Value = '43') or //간호운영
                        (CDSet1JOBTYPE_CD.Value = '73') or
                        (CDSet1JOBTYPE_CD.Value = '74')) then
                        CDSet1DNGR_ALWCD.Value := '2'
                     else
                        CDSet1DNGR_ALWCD.Value := '3';
                  end;

               end;

            end;                                  //if Length(CDSet1JOBTYPE_CD.Value) > 0 then {직종이 등록되어 있는 자료만}

            if (Length(dbed_Jobtype1_Cd.Text) = 0) then
            begin
               MessageDlg('확인하십시요.' + #13 + '파트구분에 값이 없습니다.',
                  mtWarning, [mbOK], 0);
            end;

         end;                                     ///if CDSet_Insa.RecordCount = 0 then {인사마스터에도 데이터가 없다면}

         ed_Id.SelectAll;
         bbt_Save.Enabled := True;                {저장버튼을 Enabled시킨다.}
         s_New := 'Y';                            {신규직원 입력이면 s_New 로 setting함}
         Exit;
      end                                         ///if Messagedlg('급여기본정보에는 해당 직원이 없습니다.'
      else
      begin
         GB1110S.ed_Nm.Clear;
         //      ed_Id.SetFocus;
         GB1110S.ed_Id.SelectAll;
         bbt_Save.Enabled := True;                {저장버튼을 Disabled시킨다.}
         bbt_Delete.Enabled := True;              {삭제버튼을 Disabled시킨다.}
         GB1110S.ed_Id.SetFocus;
         Exit;
      end;
   end                                            ///if CDSet1.RecordCount < 1 then    begin
   else
   begin
      {인사마스터 데이터 확인}
      TQueryCDSet_InsaSelect_Routine(Trim(ed_id.Text));

      ed_Nm.Text := CDSet1NM.Value;
      Edit_Care.Text := '';
   end;

   {직급을 filtering}
   //  dblcbx_Jobtype_CdClick(Sender);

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

   GB1110S.ed_Id.SetFocus;
   GB1110S.ed_Id.SelectAll;

   {직급을 filtering}
(*
   if (dblcbx_Jobtype_Cd.KeyValue <> '') then
   // 수정 1999.12.13  if (dblcbx_Jobtype_Cd.Text <> null) then
   begin
        //클라이언트 데이터셋을 초기화하기 위해 닫는다.
        GBDMS.CDSet0507.Active := False;
        //직종콤보에서 직종코드를 얻어온다.
        sKeyValue := dblcbx_Jobtype_Cd.KeyValue;
        //직종에 대한직급만 선택한다.
        GBDMS.CDSet0507.Filter := 'JOBTYPE_CD = ''' + sKeyValue + '''';   // 직급
        GBDMS.CDSet0507.Filtered := True;
        GBDMS.CDSet0507.Active := True;
   end;
  *)

end;

procedure TGB1110S.ed_IdExit(Sender: TObject);
begin
   if (Length(ed_Id.Text) > 0) and
      (Length(ed_Id.Text) < 5) then
   begin
      MessageDlg('개인번호 5자리를 정확히 입력하십시요', mtWarning, [mbOK], 0);
      GB1110S.ed_Id.SetFocus;
      GB1110S.ed_Id.SelectAll;
      Exit;
   end;
end;

procedure TGB1110S.ed_IdKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (key = vk_Return) and (Length(ed_Id.Text) = 5) then
   begin
      bbt_QueryClick(Sender);                     {5자리이면서 Enter키를 치면 bbt_Query call}
   end;
end;

procedure TGB1110S.bbt_SaveClick(Sender: TObject);
var
   iResult: string;
begin
   if dbed_Jobtype1_Cd.text = '' then
   begin
      MessageDlg('파트구분을 확인하십시요.',
         mtWarning, [mbOK], 0);
      dblcbx_Jobtype_Cd.SetFocus;
   end;

   if CDSet1.State in [dsInsert, dsEdit] then
   begin
      case MessageDlg('현재 내용을 저장하시겠습니까?', mtConfirmation,
         [mbYes, mbNo], 0) of
         mrYes:
            begin
               CDSet1.Post;
               bbt_QueryClick(nil);
            end;
         mrNo: CDSet1.Cancel;
      end;
   end;
   GB1110S.ed_Id.SetFocus;
end;

procedure TGB1110S.bbt_DeleteClick(Sender: TObject);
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
         ed_Id.SetFocus;
      end
      else
      begin
         MessageDlg('삭제되지않았습니다. !', mtInformation, [mbOk], 0);
      end;
   end;
end;

procedure TGB1110S.ed_IdChange(Sender: TObject);
begin
   if s_New = 'Y' then
      Exit
   else
   begin
      CDSet1.Active := False;
      CDSet_Debt.Active := False;
      CDSet_Retn.Active := False;
      ed_Nm.Clear;

      bbt_Delete.Enabled := False;
      bbt_Save.Enabled := False;

      lb_JobNm.Caption := '';
      //1999.09.13    lb_Teach_Num.Caption := '';
      dbed_Debt_Cnt.Clear;
      Clear_StringGrid;
      Edit_Care.Text := '';      
   end;
end;

procedure TGB1110S.Clear_StringGrid;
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

procedure TGB1110S.CDSet1JOBTYPE_CDChange(Sender: TField);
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

procedure TGB1110S.dblcbx_Jobtype_CdClick(Sender: TObject);
var
   sKeyValue: string;
begin
   {data변경시 값을 바꿔주는 과정}
   if CDSet1JOBTYPE_CD.AsString <> '' then
   begin
      if TDBLookupComboBox(Sender).Text <> sOldText then
         TDBLookupComboBox(Sender).Font.Color := clRed;
   end;
end;

procedure TGB1110S.dblcbx_Jobtype_CdKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = vk_delete then
      dblcbx_Jobtype_Cd.KeyValue := '';
end;

procedure TGB1110S.dbed_Jobtype1_CdChange(Sender: TObject);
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

procedure TGB1110S.sbt_Go_DeleteClick(Sender: TObject);
begin
end;

{************  근태관련 날짜를 받기 위한 부분*****************}

procedure TGB1110S.dbed_Cut_FEnter(Sender: TObject);
begin
   if not CDSet1.Active then
   begin
      ShowMessage('먼저 개인별 조회를 실시하십시요');
      ed_Id.SetFocus;
      Exit;
   end;

   {data값 변경시 색깔을 바꿔주기 위한 과정}
   sOldText := TDBEdit(sender).Text;
end;

procedure TGB1110S.dbed_InhospidEnter(Sender: TObject);
begin
   if not CDSet1.Active then
   begin
      ShowMessage('먼저 개인별 조회를 실시하십시요');
      ed_Id.SetFocus;
      Exit;
   end;

   {data값 변경시 색깔을 바꿔주기 위한 과정}
   sOldText := TDBEdit(sender).Text;
end;

procedure TGB1110S.dtp_InHospiDtChange(Sender: TObject);
begin
   CDSet1.Edit;
   //DField.Value := DateToStr2(dtp_InHospiDt.Date);
end;

procedure TGB1110S.dbed_Ret_DtEnter(Sender: TObject);
begin
   if not CDSet1.Active then
   begin
      ShowMessage('먼저 개인별 조회를 실시하십시요');
      ed_Id.SetFocus;
      Exit;
   end;

   {data값 변경시 색깔을 바꿔주기 위한 과정}
   sOldText := TDBEdit(sender).Text;
end;

procedure TGB1110S.dtp_Dt1Change(Sender: TObject);
begin
   CDSet1.Edit;
   //DField.Value := DateToStr2(dtp_Dt1.Date);
end;

procedure TGB1110S.DBLcbxKeyDown(Sender: TObject; var Key: Word;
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

procedure TGB1110S.sbt_1111Click(Sender: TObject);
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
         Parameters.ParamByName('ID_IN').Value := GB1110S.ed_Id.Text;
         Open;
      end;
      if GB1111S.CDSet1.RecordCount < 1 then
      begin
         ShowMessage('사진자료가 없습니다.');
         Screen.Cursor := crArrow;
         Exit;
      end;

      GB1111S.Caption := GB1111S.Caption + ' - ' +
         GB1110S.CDSet1NM.Value;
      GB1111S.showModal;

   finally
      GB1111S.Free;
   end;
end;

procedure TGB1110S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (key = VK_F4) or (key = VK_F3) then
   begin
      {DateTimePicker의 달력출력을 취소 시킴}
      key := VK_ESCAPE;

      GB1110S.ed_Id.SetFocus;
      GB1110S.ed_Id.Clear;
      GB1110S.ed_Nm.Clear;
      GB1110S.dbed_Debt_Cnt.Clear;
      lb_JobNm.Caption := '';
      //1999.09.13    lb_Teach_Num.Caption := '';

      CDSet1.Active := False;
      CDSet_Debt.Active := False;
      CDSet_Retn.Active := False;
      //    bbt_ClearClick(Sender);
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

procedure TGB1110S.FormKeyPress(Sender: TObject; var Key: Char);
begin
   if (key = #13) then
   begin
      SelectNext(ActiveControl as TWinControl, True, True);
      //key := #0;
   end;
end;

procedure TGB1110S.cbx_DutyNmKeyPress(Sender: TObject; var Key: Char);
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

procedure TGB1110S.CDSet1NPEN_GRCDChange(Sender: TField);
begin
   if MessageDlg('국민연금 등급을 변경하시겠습니까?',
      mtWarning, [mbYes, mbNo], 0) = mrNo then
   begin
      dbed_Npen_Grcd.Text := CDSet1NPEN_GRCD.Value;
      Exit;
   end
   else
   begin
      //#+----------------------------------------------------------------------------+
      //#|      RPC Name        :                                 |
      //#|      Description     : 국민연금금액테이블을 조회한다.-GB1110T에서 필요함   |
      //#|      Relational Table: GBNPENCT                                            |
      //#+----------------------------------------------------------------------------+
      with CDSet_NPEN do
      begin
         Sql.Clear;
         Sql.Add('  SELECT   ');
         Sql.Add('        /* Y */ /*국민연금등급*/              NPEN_GRCD,  ');
         Sql.Add('        /* Y */ /*표준보수월액(시작금액)*/    FR_MONY,    ');
         Sql.Add('        /*표준보수월액(종료금액)*/            TO_MONY,    ');
         Sql.Add('        /*표준보수월액*/                      STD_MONY,   ');
         Sql.Add('        /*국민연금(결정금액)*/                NPEN_MONY   ');
         Sql.Add('   FROM  GBNPENCT                                         ');
         Sql.Add('   WHERE  NPEN_GRCD =:NPEN_GRCD_IN  ');
         Parameters.ParamByName('NPEN_GRCD_IN').Value := Trim(dbed_Npen_Grcd.Text);
         Open;
      end;
      if CDSet_NPEN.RecordCount < 1 then
      begin
         if CDSet_NPEN.RecordCount = 0 then
         begin
            dbed_Npen_Grcd.Text := '0';
            dbed_Npen_Mony.Text := '0';
         end
         else
         begin
            ShowMessage('해당 등급의 값이 없습니다. 등급을 정확히 입력하세요.');
            Screen.Cursor := crArrow;
            dbed_Npen_Grcd.SetFocus;
            dbed_Npen_Grcd.SelectAll;
            Exit;
         end;
      end;

      if CDSet1NPEN_MONY.Value <> CDSet_NPENNPEN_MONY.Value then
      begin
         CDSet1NPEN_MONY.ReadOnly := False;
         CDSet1NPEN_MONY.Value := CDSet_NPENNPEN_MONY.Value;
         CDSet1NPEN_MONY.ReadOnly := True;
      end;
      ShowMessage('국민연금등급과 금액이 변경되었읍니다.' + #13 +
         ' 확인하십시요.');
      dbed_Npen_Mony.Font.Color := clRed;
      dbed_Npen_Mony.SetFocus;
   end;
end;

procedure TGB1110S.dbed_Npen_MonyKeyPress(Sender: TObject; var Key: Char);
begin
{
   if Key = #13 then
   begin
      MessageDlg('금액 수정은 등급을 수정해야 금액이 변경됩니다.',
         mtWarning, [mbOK], 0);
   end;
}
end;

procedure TGB1110S.ed_NmKeyPress(Sender: TObject; var Key: Char);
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

procedure TGB1110S.Timer1Timer(Sender: TObject);
begin
   if StatusBar1.SimplePanel then
      StatusBar1.SimplePanel := False
   else
      StatusBar1.SimplePanel := True;
end;

procedure TGB1110S.Timer2Timer(Sender: TObject);
begin
   s_CurTime := DateTimeToStr(Now);

   StatusBar1.Panels.Items[1].Text := s_CurTime;
end;

procedure TGB1110S.DBLcbxEnter(Sender: TObject);
begin
   RField := (Sender as TDBLookupComboBox).Field; {field값을 지우기 위해}
   sOldText := TDBLookupComboBox(Sender).Text;
end;

procedure TGB1110S.DBLcbxClick(Sender: TObject);
begin
   if TDBLookupComboBox(Sender).Text <> sOldText then
      TDBLookupComboBox(Sender).Font.Color := clRed;
end;

procedure TGB1110S.DBEditEnter(Sender: TObject);
begin
   {data값 변경시 색깔을 바꿔주기 위한 과정}
   sOldText := TDBEdit(sender).Text;
   TDBEdit(Sender).SetFocus;
   TDBEdit(Sender).SelectAll;
end;

procedure TGB1110S.DBEditExit(Sender: TObject);
begin
   {data값 변경시 색깔을 바꿔주기 위한 과정}
   if TDBEdit(sender).Text <> sOldText then
      TDBEdit(Sender).Font.Color := clRed;
end;

procedure TGB1110S.CDSet1BeforeEdit(DataSet: TDataSet);
begin
   s_New_To_Old := CDSet1NEW_PYSTEP.Value;
end;

procedure TGB1110S.CDSet1NEW_PYSTEPChange(Sender: TField);
begin
   { 현 호봉 변경시 구호봉값에 현호봉값을 넣어준다. }
   CDSet1OLD_PYSTEP.ReadOnly := False;
   CDSet1OLD_PYSTEP.Value := s_New_To_Old;
   dbed_Old_Pystep.Font.Color := clRed;
   CDSet1OLD_PYSTEP.ReadOnly := True;
end;

procedure TGB1110S.CDSet1COST_UNT_CDChange(Sender: TField);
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

procedure TGB1110S.CDSet1TEACH_NUMChange(Sender: TField);
var
   i_TeachMn: integer;
   s_T_Num: integer;
begin
   if not CDSet1.Active then
      Exit;

   {만약 교원구좌수를 변경했다면}
 //  if TDBEdit(Sender) = dbed_Teach_Num then
 //  begin
   if Length(dbed_Teach_Num.Text) > 0 then
      s_T_Num := StrToInt(dbed_Teach_Num.Text)
   else
      s_T_Num := 0;                               {dbed_Teach_Num의 값이 ''이면 StrToInt가 안됨}

   if s_T_Num > I_Tmax then                       {만약 교원공제 구좌수가 한계를 초과하면}
   begin
      MessageDlg('최대 구좌수는 ' + IntToStr(I_Tmax) + ' 까지입니다.', mtWarning, [mbOk], 0);
      dbed_Teach_Num.Text := '0';
      dbed_Teach_Num.SetFocus;
      dbed_Teach_Num.SelectAll;                   {구좌수를 0으로 만들고 0이 선택되도록 함}
   end
   else
   begin
      i_TeachMn := s_T_Num * I_Unit_Mony;
      {값을 금액형식으로 보여주기 위한 함수-FormatFloat}
      dbed_Teach_Mn.Text := FormatFloat('#,##0', i_TeachMn);
      dbed_Teach_Mn.Font.Color := clRed;
      if CDSet1.State in [dsEdit, dsInsert] then  {조회단계에서 Value를 넣으면 Error}
      begin
         CDSet1TEACH_MN.ReadOnly := False;
         CDSet1TEACH_MN.Value := i_TeachMn;
         CDSet1TEACH_MN.ReadOnly := False;
      end;
   end;
   //  end;
end;

procedure TGB1110S.CDSet1BeforePost(DataSet: TDataSet);
begin
   if CDSet1.State in [dsEdit, dsInsert] then
   begin
      CDSet1.FieldByName('ID').AsString := Trim(ed_Id.Text);
      CDSet1.FieldByName('EDIT_ID').AsString := Trim(s_UserId);
      //CDSet1.FieldByName('OLD_ID').AsString := Trim(ed_Id.Text);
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

procedure TGB1110S.dbEdit_Cu_Duty_CdEnter(Sender: TObject);
begin
   if Trim(dbEdit_Cu_Duty_Cd.Text) <> '' then
   begin
      cbx_DutyNm.ItemIndex := st_DutyCd.IndexOfName(dbEdit_Cu_Duty_Cd.Text);
   end
   else
      cbx_DutyNm.ItemIndex := -1;
end;

procedure TGB1110S.dbeditcost_unt_cdEnter(Sender: TObject);
begin
   {
        if Trim(dbeditcost_unt_cd.Text) <> '' then
        begin
             cbx_CostNm.ItemIndex := st_DeptCd.IndexOfName(Trim(dbeditcost_unt_cd.Text));
        end
        else
             cbx_CostNm.ItemIndex := -1;
   }
end;

function TGB1110S.CDSetMaster_Insert_Procedure: string;
var
   iCount: integer;
   iResult, Sql_String, nValue: string;
begin
   iResult := 'OK';
   Query1 := TADOQuery.Create(Application);
   Query1.Connection := GBDMS.ADOConnection1;
   with Query1 do
   begin
      try
         Sql.Clear;
         Sql.Add(' INSERT INTO GBSALBCT ( ');
         for iCount := 0 to CDSet1.FieldCount - 1 do
         begin
            Sql_String := '';
            if iCount <> 0 then
               Sql_String := SQl_String + ' , ' + CDSet1.Fields.Fields[iCount].FieldName
            else
               Sql_String := SQl_String + '   ' + CDSet1.Fields.Fields[iCount].FieldName;
            Sql.Add(Sql_String);
         end;
         Sql.Add(' )  VALUES  (  ');
         for iCount := 0 to CDSet1.FieldCount - 1 do
         begin
            Sql_String := '';
            if CDSet1.Fields.Fields[iCount].DataType = ftString then
            begin
               if iCount <> 0 then
                  Sql_String := SQl_String + ', RTRIM(' + '''' + CDSet1.Fields.Fields[iCount].AsString + '''' + ')'
               else
                  Sql_String := SQl_String + 'RTRIM(' + '''' + CDSet1.Fields.Fields[iCount].AsString + '''' + ')';
            end
            else                                  //if CDSet1.Fields.Fields[iCount].DataType = ftFloat then
            begin
               if Trim(CDSet1.Fields.Fields[iCount].AsString) <> '' then
                  nValue := Trim(CDSet1.Fields.Fields[iCount].AsString)
               else
                  nValue := '0';
               if iCount <> 0 then
                  Sql_String := SQl_String + ', ' + nValue
               else
                  Sql_String := SQl_String + ' ' + nValue
            end;
            Sql.Add(Sql_String);
         end;
         Sql.Add(' ) ');
         ExecSql;
         MessageDlg('저장되었습니다 !', mtInformation, [mbOk], 0);
      except
         on E: Exception do
         begin
            pub_ErrMsg := E.Message;
            iResult := 'Faile';
            MessageDlg('저장되지않았습니다. !', mtInformation, [mbOk], 0);
            Close;
            Free;
         end;
      end;
   end;
end;

function TGB1110S.CDSetMaster_UpDate_Procedure: string;
var
   i: integer;
   iResult, Sql_Text, nValue: string;
begin
   iResult := 'OK';
   Query1 := TADOQuery.Create(Application);
   Query1.Connection := GBDMS.ADOConnection1;
   with Query1 do
   begin
      try
         Sql.Clear;
         Sql.Add('  UPDATE GBSALBCT SET  ');
         for i := 1 to CDSet1.FieldCount - 1 do
         begin
            Sql_Text := '';
            if CDSet1.Fields.Fields[i].FieldKind = fkData then
            begin
               if CDSet1.Fields.Fields[i].DataType = ftString then
               begin
                  if i <> 1 then
                     Sql_Text := Sql_Text + ' ,' + CDSet1.Fields.Fields[i].FieldName + ' =  RTRIM(' + '''' +
                        CDSet1.Fields.Fields[i].AsString + '''' + ')'
                  else
                     Sql_Text := Sql_Text + '  ' + CDSet1.Fields.Fields[i].FieldName + ' =  RTRIM(' + '''' +
                        CDSet1.Fields.Fields[i].AsString + '''' + ') ';
               end
               else                               //if CDSet1.Fields.Fields[i].DataType = ftFloat  then
               begin
                  if Trim(CDSet1.Fields.Fields[i].AsString) = '' then
                     nValue := '0'
                  else
                     nValue := Trim(CDSet1.Fields.Fields[i].AsString);
                  if i <> 1 then
                     Sql_Text := Sql_Text + ' ,' + CDSet1.Fields.Fields[i].FieldName + ' =  ' + nValue
                  else
                     Sql_Text := Sql_Text + '  ' + CDSet1.Fields.Fields[i].FieldName + ' =  ' + nValue;
               end;
               Sql.Add(Sql_Text);
            end;
         end;
         Sql.Add('WHERE ID = ' + '''' + CDSet1.Fields.Fields[0].AsString + '''');
         ExecSql;
         MessageDlg('저장되었습니다 !', mtInformation, [mbOk], 0);
      except
         iResult := 'Faile';
         MessageDlg('저장되지않았습니다. !', mtInformation, [mbOk], 0);
      end;
   end;
end;

procedure TGB1110S.dbEdit_Cu_Duty_CdChange(Sender: TObject);
begin
   cbx_DutyNm.ItemIndex := cbx_DutyNm.Items.IndexOf(dbEdit_Cu_Duty_Cd.Text);
end;

procedure TGB1110S.cbx_DutyNmCloseUp(Sender: TObject);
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

procedure TGB1110S.dbEditMiddle_clsChange(Sender: TObject);
begin
   //dblcbx_Middle.KeyValue := Trim(dbEditMiddle_cls.Text);
end;

procedure TGB1110S.dbEditHigh_clsChange(Sender: TObject);
begin
   //dblcbx_High.KeyValue := Trim(dbEditHigh_cls.Text);
end;

procedure TGB1110S.dbEditBnk_cd1Change(Sender: TObject);
begin
   dblcbx_Bank1.KeyValue := Trim(dbEditBnk_cd1.Text);
end;

procedure TGB1110S.dbEditBnk_cd2Change(Sender: TObject);
begin
   //dblcbx_Bank2.KeyValue := Trim(dbEditBnk_cd2.Text);
end;

procedure TGB1110S.dbEditrisu_cpChange(Sender: TObject);
begin
   dblcbx_Rinsu_Cp.KeyValue := Trim(dbEditrisu_cp.Text);
end;

procedure TGB1110S.dbEditpa_pl_clsChange(Sender: TObject);
begin
   dblcbx_Pa_Pl_Cls.KeyValue := Trim(dbEditpa_pl_cls.Text);
end;

procedure TGB1110S.ed_NmEnter(Sender: TObject);
begin
   if Trim(ed_Id.Text) = '' then
   begin
      if CDSet1.Active = True then
         CDSet1.Active := False;
   end;
end;

procedure TGB1110S.dbeditcost_unt_cdChange(Sender: TObject);
begin
   //cbx_CostNm.ItemIndex := cbx_CostNm.Items.IndexOf(dbeditcost_unt_cd.Text);
end;

procedure TGB1110S.DBLookupComboBox1Click(Sender: TObject);
begin
   {data변경시 값을 바꿔주는 과정}
   if CDSet1COST_UNT_CD.AsString <> '' then
   begin
      if TDBLookupComboBox(Sender).Text <> sOldText then
         TDBLookupComboBox(Sender).Font.Color := clRed;
   end;
end;

procedure TGB1110S.DBLookupComboBox1KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = vk_delete then
      DBLookupComboBox1.KeyValue := '';
end;

procedure TGB1110S.AdvStringGrid1CanEditCell(Sender: TObject; ARow,
   ACol: Integer; var CanEdit: Boolean);
begin
   CanEdit := False;
   if (ARow > 0) and (ACol = 6) then
      CanEdit := True;
end;

procedure TGB1110S.AdvStringGrid1CheckBoxClick(Sender: TObject; ACol,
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

procedure TGB1110S.AdvStringGrid2CheckBoxClick(Sender: TObject; ACol,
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

procedure TGB1110S.AdvStringGrid2CanEditCell(Sender: TObject; ARow,
   ACol: Integer; var CanEdit: Boolean);
begin
   CanEdit := False;
   if (ARow > 0) and (ACol = 6) then
      CanEdit := True;
end;

procedure TGB1110S.bbt_InsertClick(Sender: TObject);
var
   i, j: Integer;
   nValue: Boolean;
begin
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

procedure TGB1110S.BitBtn1Click(Sender: TObject);
var
   i: Integer;
begin
   for i := 1 to AdvStringGrid2.RowCount - 1 do
   begin
      if AdvStringGrid2.Cells[7, i] = 'Y' then
      begin
         Editing_Table_Procedure(i, 'D');
      end;
   end;
   AdvString2_Insert_Procedure;
end;

procedure TGB1110S.Editing_Table_Procedure(nRow: Integer; nValue: string);
var
   sString: string;
begin
   CDSet1.Edit;
   if nValue = 'I' then
   begin
      if Trim(AdvStringGrid1.Cells[5, nRow]) = 'S' then
      begin
         if Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 1, 1) = 'C' then
            CDSet1.FieldByName('DUTY_ALWCD').AsString := Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 2, 1) {C:직책수당}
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
            CDSet1.FieldByName('JD_ALWCD').AsString := Copy(Trim(AdvStringGrid1.Cells[1, nRow]), 2, 1);
         {J : 전담수당}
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
            CDSet1.FieldByName('JD_ALWCD').AsString := ''; {J:전담수당}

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

procedure TGB1110S.AdvStringGrid1ClickCell(Sender: TObject; ARow,
   ACol: Integer);
begin
   SelectRow := ARow;
end;

procedure TGB1110S.CDSet1WK_ABS_CLSChange(Sender: TField);
begin
   if MessageDlg('건강보험 등급을 변경하시겠습니까?',
      mtWarning, [mbYes, mbNo], 0) = mrNo then
   begin
      DBEdit4.Text := CDSet1WK_ABS_CLS.Value;
      Exit;
   end
   else
   begin
      //#+----------------------------------------------------------------------------+
      //#|      RPC Name        :                                 |
      //#|      Description     : 국민연금금액테이블을 조회한다.-GB1110T에서 필요함   |
      //#|      Relational Table: GBNPENCT                                            |
      //#+----------------------------------------------------------------------------+
      with CDSet_NPEN do
      begin
         Sql.Clear;
         Sql.Add('  SELECT   ');
         Sql.Add('        /* Y */ /*국민연금등급*/              CARE_GRCD NPEN_GRCD ,');
         Sql.Add('        /* Y */ /*표준보수월액(시작금액)*/    FR_MONY,    ');
         Sql.Add('        /*표준보수월액(종료금액)*/            TO_MONY,    ');
         Sql.Add('        /*표준보수월액*/                      STD_MONY,   ');
         Sql.Add('        /*국민연금(결정금액)*/                CARE_MONY  NPEN_MONY ');
         Sql.Add('   FROM  GBCARECT                                         ');
         Sql.Add('   WHERE  CARE_GRCD =:CARE_GRCD_IN  ');
         Parameters.ParamByName('CARE_GRCD_IN').Value := Trim(DBEdit4.Text);
         Open;
      end;
      if CDSet_NPEN.RecordCount < 1 then
      begin
         ShowMessage('해당 등급의 값이 없습니다. 등급을 정확히 입력하세요.');
         Screen.Cursor := crArrow;
         dbed_Npen_Grcd.SetFocus;
         dbed_Npen_Grcd.SelectAll;
         Exit;
      end;

      if CDSet1SPARE_2.Value <> CDSet_NPENNPEN_MONY.Value then
      begin
         CDSet1SPARE_2.ReadOnly := False;
         CDSet1SPARE_2.Value := CDSet_NPENNPEN_MONY.Value;
         CDSet1SPARE_2.ReadOnly := True;
      end;
      ShowMessage('국민연금등급과 금액이 변경되었읍니다.' + #13 +
         ' 확인하십시요.');
      DBEdit4.Font.Color := clRed;
      DBEdit4.SetFocus;
   end;
end;

procedure TGB1110S.BitBtn2Click(Sender: TObject);
begin
   begin_work(ADOQuery1);
   with ADOQuery1 do
   begin
      Sql.Clear;
      Sql.Add('SELECT ID,ISNULL(DTAX_SPRT,0) DTAX_SPRT, ISNULL(SPSE,''0'') SPSE FROM GBYRADJT  WHERE ADJMT_DT  = ''20041231''');
      //Sql.Add('SELECT DISTINCT ID,ISNULL(SPSE,''0'') SPSE,DTAX_SPRT,SPRT,ROLD_SPRT FROM mis1..GBSALBCT ');
      Open;
      First;
      while not Eof do
      begin
         //IF Trim(ADOQuery1.FieldByName('SPRT').AsString) <> '' THEN
         begin
            with ADOQuery2 do
            begin
               sql.Clear;
               Sql.Add(' UPDATE GBSALBCT SET ');
               //Sql.Add(' SPSE      = ' + '''' + Trim(ADOQuery1.FieldByName('SPSE').AsString) + '''  , ');
               Sql.Add(' DTAX_SPRT = ' + IntToStr(ADOQuery1.FieldByName('DTAX_SPRT').AsInteger +
                  ADOQuery1.FieldByName('SPSE').AsInteger) + '   ');
               //Sql.Add(' SPRT      = ' + IntToStr(ADOQuery1.FieldByName('SPRT').AsInteger) + ',   ');
               //Sql.Add(' ROLD_SPRT = ' + IntToStr(ADOQuery1.FieldByName('ROLD_SPRT').AsInteger) + '   ');
               //Sql.Add(' CRIPPLE   = ' + Trim(ADOQuery1.FieldByName('CRIPPLE').AsString) + '  , ');
               //Sql.Add(' F_HUSEH   = ' + '''' + Trim(ADOQuery1.FieldByName('F_HUSEH').AsString) + '''   ');
               Sql.Add(' WHERE ID = ' + '''' + Trim(ADOQuery1.FieldByName('ID').AsString) + '''   ');
               ExecSql;
            end;
         end;
         Next;
      end;
      (*
          Sql.Clear;
          Sql.Add(' SELECT ID,NM,WK_ABS_CLS,CARE_MONY FROM GBSALBCT A , GBCARECT B  ');
          Sql.Add(' WHERE RET_DT IS NULL               ');
          Sql.Add(' and JOBTYPE1_CD <> ''3''            ');
          Sql.Add(' AND A.WK_ABS_CLS = B.CARE_GRCD     ');
          Open;
          First;
          While Not Eof do
          begin
              with ADOQuery2 do
              begin
                sql.Clear;
                Sql.Add(' UPDATE GBSALBCT SET ');
                Sql.Add(' SPARE_2      = ' + Trim(ADOQuery1.FieldByName('CARE_MONY').AsString) + '   ');
                Sql.Add(' WHERE ID = ' + '''' + Trim(ADOQuery1.FieldByName('ID').AsString) + '''   ');
                ExecSql;
              end;
             Next;
          end;
      *)
   end;
   commit_work(ADOQuery1);
end;

procedure TGB1110S.dbed_Oth1_TChange(Sender: TObject);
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

procedure TGB1110S.ed_NmChange(Sender: TObject);
begin
   {
      if s_New = 'Y' then
         Exit
      else
      begin
         CDSet1.Active := False;
         CDSet_Debt.Active := False;
         CDSet_Retn.Active := False;

         bbt_Delete.Enabled := False;
         bbt_Save.Enabled := False;

         lb_JobNm.Caption := '';
         //1999.09.13    lb_Teach_Num.Caption := '';
         dbed_Debt_Cnt.Clear;
         Clear_StringGrid;
      end;
   }
end;

procedure TGB1110S.bbt_CareCalClick(Sender: TObject);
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
      ShowMessage('건강보험금액이 계산되었읍니다.' + #13 + #13 +
         ' 금액이 맞으면 건강보험료를 수정 후 저장 하십시요.');
      {
            if CDSet1SPARE_2.Value <> CDSet_CARECARE_MONY.Value then
            begin
               CDSet1SPARE_2.ReadOnly := False;
               CDSet1SPARE_2.Value := CDSet_CARECARE_MONY.Value;
               CDSet1SPARE_2.ReadOnly := True;
            end;
            ShowMessage('건강보험금액이 변경되었읍니다.' + #13 +
               ' 확인 후 저장 하십시요.');
      //      DBEdit9.Font.Color := clRed;
      //      DBEdit9.SetFocus;
            Edit_Care.Font.Color := clRed;
            Edit_Care.SetFocus;
         end;
      }
   end;
end;

procedure TGB1110S.CDSet1SPARE_2Change(Sender: TField);
begin
   {
      if MessageDlg('건강보험료를 계산 하시겠습니까?',
         mtWarning, [mbYes, mbNo], 0) = mrNo then
      begin
         DBEdit9.Text := FloatToStr(CDSet1SPARE_2.Value);
         Exit;
      end
      else
      begin
         //#+----------------------------------------------------------------------------+
         //#|      RPC Name        :                                 |
         //#|      Description     : 국민연금금액테이블을 조회한다.-GB1110T에서 필요함   |
         //#|      Relational Table: GBNPENCT                                            |
         //#+----------------------------------------------------------------------------+
         with CDSet_CARE do
         begin
            Sql.Clear;
            Sql.Add('  SELECT   ');
            Sql.Add('        /*연말정산정산일*/          ADJMT_DT, ');
            Sql.Add('        /*연근로소득*/              WK_P_SUM, ');
            Sql.Add('        /*표준보수월액*/            (FLOOR(((WK_P_SUM / 12) * 0.02385) / 10) * 10) CARE_MONY  ');
            Sql.Add('   FROM  GBYRADJMT');
            Sql.Add('   WHERE  ID =:ID  ');
            Parameters.ParamByName('ID').Value := Trim(ed_Id.Text);
            Open;
         end;
         if CDSet_CARE.RecordCount < 1 then
         begin
            ShowMessage('전년도 연말정산 내역이 없습니다. 확인후 계산하시기 바랍니다.');
            Screen.Cursor := crArrow;
            //dbed_Npen_Grcd.SetFocus;
            //dbed_Npen_Grcd.SelectAll;
            Exit;
         end;

         if CDSet1SPARE_2.Value <> CDSet_CARECARE_MONY.Value then
         begin
            CDSet1SPARE_2.ReadOnly := False;
            CDSet1SPARE_2.Value := CDSet_CARECARE_MONY.Value;
   //         CDSet1SPARE_2.ReadOnly := True;
         end;
         ShowMessage('건강보험금액이 변경되었읍니다.' + #13 +
            ' 확인 후 저장 하십시요.');
         DBEdit9.Font.Color := clRed;
         DBEdit9.SetFocus;
      end;
   }
end;

end.

