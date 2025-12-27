//------------------------------------------------------------------------------
// 프로그램명 : 년월차작업(GA5900S)
// 서버명     :
// 개발일자   : 2004.04.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA5900T;                                               

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, StdCtrls, Mask, DBCtrls, ComCtrls, Buttons, Grids, DBGrids, Db,
  DBClient, DBGridEH, Spin, Variants, ADODB, BaseGrid, AdvGrid,
  AdvCombo, ColCombo;

type
  TGA5900S = class(TForm)
    DS2: TDataSource;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    DBGrid2: TDBGrid;
    Label85: TLabel;
    Bevel1: TBevel;
    DSnm: TDataSource;
    bbt_delete: TBitBtn;
    bbt_input: TBitBtn;
    BitBtn3: TBitBtn;
    DSReport: TDataSource;
    Label3: TLabel;
    Label5: TLabel;
    se_Year1: TSpinEdit;
    BitBtn1: TBitBtn;
    TabSheet3: TTabSheet;
    Panel1: TPanel;
    GroupBox1: TGroupBox;
    Label13: TLabel;
    Label2: TLabel;
    Label1: TLabel;
    rg_1: TRadioGroup;
    se_Year: TSpinEdit;
    Panel4: TPanel;
    bbt_Find: TBitBtn;
    bbt_print: TBitBtn;
    BitBtn4: TBitBtn;
    BitBtn5: TBitBtn;
    pg1: TPageControl;
    tabs_1: TTabSheet;
    tabs_3: TTabSheet;
    DS1: TDataSource;
    DS3: TDataSource;
    DBGrid3: TDBGrid;
    BitBtn6: TBitBtn;
    Panel2: TPanel;
    ltbx1: TListBox;
    ltbx2: TListBox;
    gbx_3401B: TGroupBox;
    Label9: TLabel;
    Label6: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    cbx_Jobtype_Cd: TCheckBox;
    cbx_Nm: TCheckBox;
    cbx_Id: TCheckBox;
    pn_Seq1: TPanel;
    pn_Seq3: TPanel;
    cbx_Dept_cd: TCheckBox;
    cbx_Posrk_cd: TCheckBox;
    pn_Seq4: TPanel;
    pn_Seq2: TPanel;
    rg_2: TRadioGroup;
    Panel5: TPanel;
    Panel6: TPanel;
    Panel7: TPanel;
    CheckBox1: TCheckBox;
    DSnm_1: TDataSource;
    Panel8: TPanel;
    Label43: TLabel;
    Bevel2: TBevel;
    Label31: TLabel;
    Label30: TLabel;
    dbed_ID2: TDBEdit;
    BitBtn7: TBitBtn;
    DBGrid1: TDBGrid;
    bbt_input2: TBitBtn;
    BitBtn8: TBitBtn;
    bbt_close: TBitBtn;
    CDSetnm: TADOQuery;
    CDSetnmID: TStringField;
    CDSetnmNM: TStringField;
    CDSetnmDEPT_CD: TStringField;
    CDSetnmJOBTYPE_CD: TStringField;
    CDSetnmPOSRK_CD: TStringField;
    CDSetnmINTEL: TStringField;
    CDSetnmLu_DEPT_CD: TStringField;
    CDSetnmLu_JOBTYPE_CD: TStringField;
    CDSetnmLu_POSRK_CD: TStringField;
    CDSetnmRET_DTE: TStringField;
    CDSetnmCOST_UNT_CD: TStringField;
    CDSetnmSSN: TStringField;
    CDSetnmIN_DTE: TStringField;
    CDSetnmENG_NM: TStringField;
    CDSetnmHANMUN_NM: TStringField;
    CDSetnmBRTH: TStringField;
    CDSetnmBRTH_CLS: TStringField;
    CDSetnmSEX_CLS: TStringField;
    CDSetnmPYSTEP: TStringField;
    CDSetnmDUTY_CD1: TStringField;
    CDSetnmPOS_DTE1: TStringField;
    CDSetnmPOS_EDTE1: TStringField;
    CDSetnmDUTY_CD2: TStringField;
    CDSetnmPOS_DTE2: TStringField;
    CDSetnmPOS_EDTE2: TStringField;
    CDSetnmDUTY_CD3: TStringField;
    CDSetnmPOS_DTE3: TStringField;
    CDSetnmPOS_EDTE3: TStringField;
    CDSetnmDUTY_CD4: TStringField;
    CDSetnmPOS_DTE4: TStringField;
    CDSetnmPOS_EDTE4: TStringField;
    CDSetnmDUTY_CD5: TStringField;
    CDSetnmPOS_DTE5: TStringField;
    CDSetnmPOS_EDTE5: TStringField;
    CDSetnmJOB_CD: TStringField;
    CDSetnmJIK_CD: TStringField;
    CDSetnmBRANCH_CD: TStringField;
    CDSetnmENTR_CLS_CD: TStringField;
    CDSetnmPYSTEP_DTE: TStringField;
    CDSetnmBLN_DTE: TStringField;
    CDSetnmPOSRK_DTE: TStringField;
    CDSetnmBOHUN_CD: TStringField;
    CDSetnmBOHUN_NO: TStringField;
    CDSetnmBOHUN_ORG: TStringField;
    CDSetnmHDC_CD: TStringField;
    CDSetnmHDC_TYPE: TStringField;
    CDSetnmADDR1_CD: TStringField;
    CDSetnmHOUSE_HNM: TStringField;
    CDSetnmRELA_HCD: TStringField;
    CDSetnmHOUSEH_NAM: TStringField;
    CDSetnmBONKWAN: TStringField;
    CDSetnmRLIGN_NM: TStringField;
    CDSetnmHOBBY_CD: TStringField;
    CDSetnmHOUSING_YN: TStringField;
    CDSetnmMRY: TStringField;
    CDSetnmABO: TStringField;
    CDSetnmADDR: TStringField;
    CDSetnmADDR_ZIP: TStringField;
    CDSetnmHOUSE_TEL: TStringField;
    CDSetnmPA_DUTY_YN: TStringField;
    CDSetnmPA_PLACE_CD: TStringField;
    CDSetnmPA_FROM: TStringField;
    CDSetnmPA_TO: TStringField;
    CDSetnmSUSPN_YN: TStringField;
    CDSetnmSUSPN_FROM: TStringField;
    CDSetnmSUSPN_TO: TStringField;
    CDSetnmPPTIME_FROM: TStringField;
    CDSetnmPPTIME_TO: TStringField;
    CDSetnmPAGER_NO: TStringField;
    CDSetnmHPHONE_NO: TStringField;
    CDSetnmADDR2: TStringField;
    CDSetnmPREV_ID: TStringField;
    CDSetnmUNION_YN: TStringField;
    CDSetnmLICNO: TStringField;
    CDSetnmREGIT_NO: TStringField;
    CDSetnmEMAIL_ADDR: TStringField;
    CDSetnm_1: TADOQuery;
    CDSetnm_1ID: TStringField;
    CDSetnm_1NM: TStringField;
    CDSetnm_1DEPT_CD: TStringField;
    CDSetnm_1JOBTYPE_CD: TStringField;
    CDSetnm_1POSRK_CD: TStringField;
    CDSetnm_1INTEL: TStringField;
    CDSetnm_1Lu_DEPT_CD: TStringField;
    CDSetnm_1Lu_JOBTYPE_CD: TStringField;
    CDSetnm_1Lu_POSRK_CD: TStringField;
    CDSetnm_1RET_DTE: TStringField;
    CDSetnm_1COST_UNT_CD: TStringField;
    CDSetnm_1SSN: TStringField;
    CDSetnm_1IN_DTE: TStringField;
    CDSetnm_1ENG_NM: TStringField;
    CDSetnm_1HANMUN_NM: TStringField;
    CDSetnm_1BRTH: TStringField;
    CDSetnm_1BRTH_CLS: TStringField;
    CDSetnm_1SEX_CLS: TStringField;
    CDSetnm_1PYSTEP: TStringField;
    CDSetnm_1DUTY_CD1: TStringField;
    CDSetnm_1POS_DTE1: TStringField;
    CDSetnm_1POS_EDTE1: TStringField;
    CDSetnm_1DUTY_CD2: TStringField;
    CDSetnm_1POS_DTE2: TStringField;
    CDSetnm_1POS_EDTE2: TStringField;
    CDSetnm_1DUTY_CD3: TStringField;
    CDSetnm_1POS_DTE3: TStringField;
    CDSetnm_1POS_EDTE3: TStringField;
    CDSetnm_1DUTY_CD4: TStringField;
    CDSetnm_1POS_DTE4: TStringField;
    CDSetnm_1POS_EDTE4: TStringField;
    CDSetnm_1DUTY_CD5: TStringField;
    CDSetnm_1POS_DTE5: TStringField;
    CDSetnm_1POS_EDTE5: TStringField;
    CDSetnm_1JOB_CD: TStringField;
    CDSetnm_1JIK_CD: TStringField;
    CDSetnm_1BRANCH_CD: TStringField;
    CDSetnm_1ENTR_CLS_CD: TStringField;
    CDSetnm_1PYSTEP_DTE: TStringField;
    CDSetnm_1BLN_DTE: TStringField;
    CDSetnm_1POSRK_DTE: TStringField;
    CDSetnm_1BOHUN_CD: TStringField;
    CDSetnm_1BOHUN_NO: TStringField;
    CDSetnm_1BOHUN_ORG: TStringField;
    CDSetnm_1HDC_CD: TStringField;
    CDSetnm_1HDC_TYPE: TStringField;
    CDSetnm_1ADDR1_CD: TStringField;
    CDSetnm_1HOUSE_HNM: TStringField;
    CDSetnm_1RELA_HCD: TStringField;
    CDSetnm_1HOUSEH_NAM: TStringField;
    CDSetnm_1BONKWAN: TStringField;
    CDSetnm_1RLIGN_NM: TStringField;
    CDSetnm_1HOBBY_CD: TStringField;
    CDSetnm_1HOUSING_YN: TStringField;
    CDSetnm_1MRY: TStringField;
    CDSetnm_1ABO: TStringField;
    CDSetnm_1ADDR: TStringField;
    CDSetnm_1ADDR_ZIP: TStringField;
    CDSetnm_1HOUSE_TEL: TStringField;
    CDSetnm_1PA_DUTY_YN: TStringField;
    CDSetnm_1PA_PLACE_CD: TStringField;
    CDSetnm_1PA_FROM: TStringField;
    CDSetnm_1PA_TO: TStringField;
    CDSetnm_1SUSPN_YN: TStringField;
    CDSetnm_1SUSPN_FROM: TStringField;
    CDSetnm_1SUSPN_TO: TStringField;
    CDSetnm_1PPTIME_FROM: TStringField;
    CDSetnm_1PPTIME_TO: TStringField;
    CDSetnm_1PAGER_NO: TStringField;
    CDSetnm_1HPHONE_NO: TStringField;
    CDSetnm_1ADDR2: TStringField;
    CDSetnm_1PREV_ID: TStringField;
    CDSetnm_1UNION_YN: TStringField;
    CDSetnm_1LICNO: TStringField;
    CDSetnm_1REGIT_NO: TStringField;
    CDSetnm_1EMAIL_ADDR: TStringField;
    CDSetnmPOS_SDTE1: TStringField;
    CDSetnmPOS_SDTE2: TStringField;
    CDSetnmPOS_SDTE3: TStringField;
    CDSetnmPOS_SDTE4: TStringField;
    CDSetnmPOS_SDTE5: TStringField;
    CDSetnmHGHT: TBCDField;
    CDSetnmBWT: TBCDField;
    CDSetnmPTM_WKTM: TBCDField;
    CDSetnmJOBTYPE_ENM: TStringField;
    CDSetnmGAUN: TStringField;
    CDSetnmGIJANG: TStringField;
    CDSetnmSOMEA: TStringField;
    CDSetnm_1POS_SDTE1: TStringField;
    CDSetnm_1POS_SDTE2: TStringField;
    CDSetnm_1POS_SDTE3: TStringField;
    CDSetnm_1POS_SDTE4: TStringField;
    CDSetnm_1POS_SDTE5: TStringField;
    CDSetnm_1HGHT: TBCDField;
    CDSetnm_1BWT: TBCDField;
    CDSetnm_1PTM_WKTM: TBCDField;
    CDSetnm_1JOBTYPE_ENM: TStringField;
    CDSetnm_1GAUN: TStringField;
    CDSetnm_1GIJANG: TStringField;
    CDSetnm_1SOMEA: TStringField;
    CDSetReport: TADOQuery;
    CDSetReportLu_JOBTYPE_CD: TStringField;
    CDSetReportLu_JOBTYPE_ENM: TStringField;
    CDSetReportLu_DEPT_CD: TStringField;
    CDSetReportID: TStringField;
    CDSetReportNM: TStringField;
    CDSetReportENG_NM: TStringField;
    CDSetReportHANMUN_NM: TStringField;
    CDSetReportSSN: TStringField;
    CDSetReportIN_DTE: TStringField;
    CDSetReportRET_DTE: TStringField;
    CDSetReportDEPT_CD: TStringField;
    CDSetReportSUSPN_FROM: TStringField;
    CDSetReportJOBTYPE_CD: TStringField;
    CDSet1: TADOQuery;
    CDSet1Ca_No: TIntegerField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1JOBTYPE_NM: TStringField;
    CDSet1POSRK_NM: TStringField;
    CDSet1CNT: TIntegerField;
    CDSet2: TADOQuery;
    CDSet2ID: TStringField;
    CDSet2NM: TStringField;
    CDSet2JOBTYPE_CD: TStringField;
    CDSet2POSRK_CD: TStringField;
    CDSet2DEPT_CD: TStringField;
    CDSet2Lu_DEPT_CD: TStringField;
    CDSet2Lu_JOBTYPE_CD: TStringField;
    CDSet2Lu_POSRK_CD: TStringField;
    CDSet2COST_UNT_CD: TStringField;
    CDSet2YMVAC_OCCR: TIntegerField;
    CDSet2YRVAC_OCCR: TIntegerField;
    CDSet2A_YRV_OCCR: TIntegerField;
    CDSet2PRVAC_OCCR: TIntegerField;
    CDSet2YMVAC_USE: TIntegerField;
    CDSet2YRVAC_USE: TIntegerField;
    CDSet2A_YRV_USE: TIntegerField;
    CDSet2YMVAC_PYDY: TIntegerField;
    CDSet2YRVAC_PYDY: TIntegerField;
    CDSet2A_YRV_PYDY: TIntegerField;
    CDSet2Ca_NO: TIntegerField;
    CDSet2IN_DTE: TStringField;
    CDSet2DTE: TStringField;
    CDSet2APPDTE: TStringField;
    CDSet2APPEDTE: TStringField;
    CDSet2APPCLS_CD: TStringField;
    CDSet2CLS_CD: TStringField;
    CDSet2Lu_CLS_CD: TStringField;
    CDSet2Lu_APPCLS_CD: TStringField;
    CDSet3: TADOQuery;
    CDSet3ID: TStringField;
    CDSet3NM: TStringField;
    CDSet3Ca_NO: TIntegerField;
    ed_NAME: TEdit;
    CDSetnmHOBBY: TStringField;
    CDSetnmGUN_BO: TStringField;
    CDSetnm_1BLN_DP: TStringField;
    CDSetnm_1BLN_DP1: TStringField;
    CDSetnm_1BLN_DP2: TStringField;
    CDSetnm_1BLN_DP3: TStringField;
    CDSetnm_1PTR_ACT_YN: TStringField;
    CDSetnm_1CLNC_ACT_YN: TStringField;
    CDSetnm_1EDIT_DTE: TStringField;
    CDSetnm_1EDIT_ID: TStringField;
    CDSetnm_1PWD: TStringField;
    CDSetnm_1INSA_CLS: TStringField;
    CDSetnm_1GUN_BO: TStringField;
    CDSetnm_1DUTY_OLDCD1: TStringField;
    CDSetnm_1HOBBY: TStringField;
    tmp_INSA_1: TADOQuery;
    tmp_DEL: TADOQuery;
    tmp_INSA_1IN_DTE: TStringField;
    tmp_INSA_1RET_DTE: TStringField;
    tmp_INSA_1JOBTYPE_CD: TStringField;
    tmp_INSA_1POSRK_CD: TStringField;
    tmp_INSA_1DEPT_CD: TStringField;
    tmp_INSA_1COST_UNT_CD: TStringField;
    tmp_CNT: TADOQuery;
    tmp_CNTCNT: TIntegerField;
    tmp_INSERT: TADOQuery;
    tmp_INSA_1PTM_WKTM: TBCDField;
    tmp_INSA_1DTE01: TIntegerField;
    tmp_INSA_1DTE02: TIntegerField;
    tmp_INSA_1DTE03: TIntegerField;
    tmp_INSA_1DTE04: TIntegerField;
    tmp_INSA_1DTE05: TIntegerField;
    tmp_INSA_1DTE06: TIntegerField;
    tmp_INSA_1DTE07: TIntegerField;
    tmp_INSA_1DTE08: TIntegerField;
    tmp_INSA_1DTE09: TIntegerField;
    tmp_INSA_1DTE10: TIntegerField;
    tmp_INSA_1DTE11: TIntegerField;
    tmp_INSA_1DTE12: TIntegerField;
    tmp_INSA_1YMVAC_USE: TIntegerField;
    tmp_INSA_1YRVAC_USE: TIntegerField;
    tmp_INSA_1WORK_TERM: TIntegerField;
    tmp_INSA_1YYYY: TStringField;
    tmp_INSA_1ID: TStringField;
    CDSet2SERIALNO: TBCDField;
    CDSet2TOTAL_CNT1: TIntegerField;
    CDSet2TOTAL_CNT2: TIntegerField;
    CDSet2TOTAL_CNT3: TIntegerField;
    CDSet2TOTAL_CNT4: TIntegerField;
    CDSet2TIME: TBCDField;
    CDSet3YMVAC_OCCR: TIntegerField;
    CDSet3YRVAC_OCCR: TIntegerField;
    CDSet3A_YRV_OCCR: TIntegerField;
    CDSet3PRVAC_OCCR: TIntegerField;
    CDSet3YMVAC_USE: TIntegerField;
    CDSet3YRVAC_USE: TIntegerField;
    CDSet3A_YRV_USE: TIntegerField;
    CDSet3YMVAC_PYDY: TIntegerField;
    CDSet3YRVAC_PYDY: TIntegerField;
    CDSet3A_YRV_PYDY: TIntegerField;
    CDSet3TIME: TBCDField;
    CDSet3TOTAL_CNT: TIntegerField;
    tmp_ALL: TADOQuery;
    tmp_ALLID: TStringField;
    tmp_ALLIN_DTE: TStringField;
    tmp_ALLRET_DTE: TStringField;
    tmp_ALLJOBTYPE_CD: TStringField;
    tmp_ALLPOSRK_CD: TStringField;
    tmp_ALLDEPT_CD: TStringField;
    tmp_ALLCOST_UNT_CD: TStringField;
    tmp_ALLPTM_WKTM: TBCDField;
    tmp_ALLDTE01: TIntegerField;
    tmp_ALLDTE02: TIntegerField;
    tmp_ALLDTE03: TIntegerField;
    tmp_ALLDTE04: TIntegerField;
    tmp_ALLDTE05: TIntegerField;
    tmp_ALLDTE06: TIntegerField;
    tmp_ALLDTE07: TIntegerField;
    tmp_ALLDTE08: TIntegerField;
    tmp_ALLDTE09: TIntegerField;
    tmp_ALLDTE10: TIntegerField;
    tmp_ALLDTE11: TIntegerField;
    tmp_ALLDTE12: TIntegerField;
    tmp_ALLYMVAC_USE: TIntegerField;
    tmp_ALLYRVAC_USE: TIntegerField;
    tmp_ALLWORK_TERM: TIntegerField;
    tmp_ALLYYYY: TStringField;
    tmp_UPDATE: TADOQuery;
    ed_ID: TEdit;
    Label7: TLabel;
    bbn_EXCEL: TBitBtn;
    pl_Wait: TPanel;
    Label17: TLabel;
    Animate1: TAnimate;
    Memo1: TMemo;
    DBGrid4: TDBGrid;
    TabSheet2: TTabSheet;
    Panel3: TPanel;
    Panel9: TPanel;
    GroupBox2: TGroupBox;
    Label4: TLabel;
    Label8: TLabel;
    Label10: TLabel;
    rg_3: TRadioGroup;
    se_Year2: TSpinEdit;
    rg_4: TRadioGroup;
    Panel10: TPanel;
    BitBtn2: TBitBtn;
    BitBtn9: TBitBtn;
    GroupBox3: TGroupBox;
    Label11: TLabel;
    Label12: TLabel;
    Label16: TLabel;
    Label18: TLabel;
    CheckBox2: TCheckBox;
    CheckBox3: TCheckBox;
    CheckBox4: TCheckBox;
    Panel11: TPanel;
    Panel12: TPanel;
    CheckBox5: TCheckBox;
    CheckBox6: TCheckBox;
    Panel13: TPanel;
    Panel14: TPanel;
    CheckBox7: TCheckBox;
    Panel15: TPanel;
    Panel16: TPanel;
    BitBtn10: TBitBtn;
    Panel17: TPanel;
    stgrid2: TAdvStringGrid;
    stgrid1: TAdvStringGrid;
    cb_deptcd: TColumnComboBox;
    Search_Query: TADOQuery;
    cb_deptcd1: TColumnComboBox;
    CDSet2CMVAC_OCCR: TIntegerField;
    CDSet2CRVAC_OCCR: TIntegerField;
    CDSet2C_YRV_OCCR: TIntegerField;
    CDSet3CMVAC_OCCR: TIntegerField;
    CDSet3CRVAC_OCCR: TIntegerField;
    CDSet3C_YRV_OCCR: TIntegerField;
    CDSet2CTOTAL_CNT: TIntegerField;
    Temp_Query: TADOQuery;
    CDSet2TOTAL_CNT5: TIntegerField;
    BitBtn11: TBitBtn;
    StatusBar1: TStatusBar;
    ProgressBar1: TProgressBar;
    ListBox1: TListBox;
    procedure bbt_closeClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbb_DeptChange(Sender: TObject);
    procedure bbt_FindClick(Sender: TObject);
    procedure CDSet2CalcFields(DataSet: TDataSet);
    procedure bbt_Preview4Click(Sender: TObject);
    procedure bbt_inputClick(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
    procedure BitBtn5Click(Sender: TObject);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure BitBtn6Click(Sender: TObject);
    procedure DBGrid3DblClick(Sender: TObject);
    procedure CDSet3CalcFields(DataSet: TDataSet);
    procedure cbx_Dept_cdClick(Sender: TObject);
    procedure rg_1Click(Sender: TObject);
    procedure dbed_ID2KeyPress(Sender: TObject; var Key: Char);
    procedure bbt_input2Click(Sender: TObject);
    procedure BitBtn7Click(Sender: TObject);
    procedure BitBtn8Click(Sender: TObject);
    procedure ed_NAMEKeyPress(Sender: TObject; var Key: Char);
    procedure ed_NAMEKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGrid2DblClick(Sender: TObject);
    procedure bbn_EXCELClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure stgrid1DrawCell(Sender: TObject; ACol, ARow: Integer;
      Rect: TRect; State: TGridDrawState);
    procedure stgrid2DrawCell(Sender: TObject; ACol, ARow: Integer;
      Rect: TRect; State: TGridDrawState);
    procedure BitBtn2Click(Sender: TObject);
    procedure stgrid1CanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure stgrid1CellValidate(Sender: TObject; ACol, ARow: Integer;
      var Value: String; var Valid: Boolean);
    procedure BitBtn11Click(Sender: TObject);
    procedure se_Year1Change(Sender: TObject);
    procedure se_YearChange(Sender: TObject);
    procedure se_Year2Change(Sender: TObject);
  private
    gbTimeCnt : Integer;
    vaID: Variant;
    ROWCNT : String;
    sFlag : String;
    SeqCaption, SeqName, Index_String : String;  {출력순서를 받기위한 변수}

    w_ymvac_occr : Double;
    w_yrvac_occr : Double;
    w_a_yrv_occr : Double;
    w_cmvac_occr : Double;
    w_crvac_occr : Double;
    w_c_yrv_occr : Double;
    w_ymvac_use  : Double;
    w_yrvac_use  : Double;
    w_a_yrv_use  : Double;
    w_ymvac_pydy : Double;
    w_yrvac_pydy : Double;
    w_a_yrv_pydy : Double;
    w_work_term	 : Double;
    w_appoint_cnt: Double;

    w_ptm_wktm   : Integer;
    w_time       : Double;
    dte_sum1,dte_sum1_1     : Double;
    dte_sum2,dte_sum2_1     : Double;

    w_yr      	 : Variant;
    w_flag       : Variant;
    w_yymmdd     : Variant;
    w_yymmdd1    : Variant;
    w_id         : Variant;
    w_in_dte     : Variant;
    w_in_dte_yy  : Variant;
    w_in_dte_mm  : Variant;
    w_in_dte_dd  : Variant;
    w_ret_dte    : Variant;
    w_edit_id    : Variant;
    w_jobtype_cd : Variant;
    w_posrk_cd   : Variant;
    w_dept_cd    : Variant;
    w_cost_unt_cd: Variant;
    w_sysyyyy    : Variant;

    { Private declarations }
    function year_month_man_compute(sa_ID: String): Integer;
    function year_month_compute  : Boolean;
    function year_month_compute1  : Boolean;
    function del_man_year(sa_ID: String) : Boolean;
    function del_year : Boolean;
    function fn_get_ymvac_occr1  : Boolean;
    function fn_get_ymvac_occr2  : Boolean;
    function fn_get_ymvac_occr2_2  : Boolean;  ////7월이후
    function fn_get_ymvac_occr11 : Boolean;
    function fn_get_ymvac_occr22_1 : Boolean;  //1~6월까지 연월차
    function fn_get_ymvac_occr22_2 : Boolean;  // 7월이후
    function fn_get_use_day2     : Boolean;
    function fn_get_use_day2_2     : Boolean;
    procedure prc_Clear_Var;
    procedure Clear_AdvString_Grid;
    procedure String_Grid2_Title_Setting;
    function year_month_compute_2(SID : String) : Boolean;
    function Month_Use_Day(SID,SDTE,EDTE,MAX_MONTH : String) : Integer;
    function fn_Chang_Get_ymvac_occr : Integer; //변경년자계산
    Procedure Update_DataSet_Procedure(ID,
                                       MVAC,
                                       RVAC,
                                       A_RVC,
                                       YMVAC_PYDY,
                                       YRVAC_PYDY,
                                       A_YRV_PYDY : String);

  public
    { Public declarations }
  end;

var
  GA5900S: TGA5900S;

implementation
uses
    GA1000T,
    GA1001T,
    GA0800T,
    GA8310B,
    GADMCOT,
    mUtils
    ;

{$R *.DFM}

procedure TGA5900S.FormShow(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;
    PageControl1.ActivePageIndex := 0;


    //----------------------------------------------------------------------
    // Description	: 공통부서테이블을 조회한다.(인사사용만)
    // Relational Table: CCDEPART
    //----------------------------------------------------------------------
    With Search_Query do
    begin
      Sql.Clear;
      Sql.Add('  SELECT DEPT_CD, DEPT_NM FROM  CCDEPART  ');
      Sql.Add('  WHERE GA_YN IS NOT NULL ');
      Sql.Add('  ORDER BY CONVERT(INT,GA_YN),SEQ1 ');
      Open;
      cb_deptcd.ComboItems.Clear;
      cb_deptcd1.ComboItems.Clear;
      First;
      While Not Eof do
      begin
        with cb_deptcd.ComboItems.Add do
        begin
             Strings.Add(FieldByName('DEPT_NM').AsString);
             Strings.Add(FieldByName('DEPT_CD').AsString);
        end;
        with cb_deptcd1.ComboItems.Add do
        begin
             Strings.Add(FieldByName('DEPT_NM').AsString);
             Strings.Add(FieldByName('DEPT_CD').AsString);
        end;
        Next;
      end;
    end;


    With GADMCOS do
    begin
      // 직종
      CDSet005.Active := False;
      CDSet005.Active := True;
      // 직급
      CDSet008.Active := False;
      CDSet008.Active := True;
    
      CDSet_Sysdate.Active := True;

      // 현 시스템의 일자를 가져온다.
      se_Year.Text  := CDSet_Sysdate.FieldByName('SYS_Y').Value;
      se_Year1.Text := CDSet_Sysdate.FieldByName('SYS_Y').Value;
      se_Year2.Text := CDSet_Sysdate.FieldByName('SYS_Y').Value;
    end;

    Clear_AdvString_Grid;

    With stgrid1 do
    begin

      MergeCells(0,0,1,2);
      Cells[0,1] := '순번';

      MergeCells(1,0,1,2);
      Cells[1,1] := '개인번호';

      MergeCells(2,0,1,2);
      Cells[2,1] := '성명';

      MergeCells(3,0,1,2);
      Cells[3,1] := '입사일';

      MergeCells(4,0,1,2);
      Cells[4,1] := '근무부서';

      MergeCells(5,0,4,1);
      Cells[5,0] := '변경전';

      MergeCells(9,0,3,1);
      Cells[9,0] := '변경후';
      MergeCells(12,0,4,1);
      Cells[12,0] := '사용년월차';

      MergeCells(16,0,4,1);
      Cells[16,0] := '지급년월차';

      Cells[ 5,1] := '발생월차';
      Cells[ 6,1] := '발생년차';
      Cells[ 7,1] := '발생누진차';
      Cells[ 8,1] := '발생계';
      Cells[ 9,1] := '변경년차';
      Cells[10,1] := '변경누진차';
      Cells[11,1] := '변경발생계';
      Cells[12,1] := '사용월차';
      Cells[13,1] := '사용년차';
      Cells[14,1] := '사용누진차';
      Cells[15,1] := '사용계';
      Cells[16,1] := '월차지급';
      Cells[17,1] := '년차지급';
      Cells[18,1] := '누진차지급';
      Cells[19,1] := '지급계';
      MergeCells(20,0,1,2);
      Cells[20,1] := '보존계';
      MergeCells(21,0,1,2);
      Cells[21,1] := '총계';
      Cells[22,1] := '포상월차';
      Cells[24,1] := '단시간년월차시간';
      Cells[25,1] := '사용일';
    end;

    CDSetReport.SQL.Text := 'SELECT * FROM GAINSAMT WHERE ID = ''1'' ';
    CDSetReport.Open;

    CDSetnm.SQL.Text := 'SELECT * FROM GAINSAMT WHERE ID = ''1'' ';
    CDSetnm.Open;

    CDSetnm_1.SQL.Text := 'SELECT * FROM GAINSAMT WHERE ID = ''1'' ';
    CDSetnm_1.Open;

    String_Grid2_Title_Setting;

    ed_ID.SetFocus;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA5900S.bbt_closeClick(Sender: TObject);
begin
  Close;
end;

procedure TGA5900S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GA5900S := nil;
  Action := caFree;
end;




procedure TGA5900S.BitBtn1Click(Sender: TObject);
var
  cnt     : Integer;
  rv      : Double;
  f       : Double;
  chki    : Double;
  sString : String;
begin
  if MessageDlg(se_Year1.Text+'년도에 해당하는 년월차 작업을 하시겠습니까 ?',
     mtConfirmation,[mbYes,mbNo],0) = mrNo then
     Exit;

  try
    CDSet3.Active := False;
    CDSet1.Active := False;

    pl_Wait.Visible := True;
    Label17.Caption := '연월차 전체일괄처리중입니다.';
    Application.ProcessMessages;

    if Not(del_year) then exit;

    
    if Not(year_month_compute) then exit;

    cnt := 0;
    tmp_ALL.First;
    while not tmp_ALL.Eof do
    begin
      Prc_Clear_Var;
      with tmp_ALL do
      begin
        w_id	 	      := FieldByName('ID').AsString;
        w_in_dte	    := FieldByName('IN_DTE').AsString;
        w_ret_dte	    := FieldByName('RET_DTE').AsString;
        w_jobtype_cd  := FieldByName('JOBTYPE_CD').AsString;
        w_posrk_cd	  := FieldByName('POSRK_CD').AsString;
        w_dept_cd	    := FieldByName('DEPT_CD').AsString;
        w_cost_unt_cd := FieldByName('COST_UNT_CD').AsString;
        w_ptm_wktm	  := FieldByName('PTM_WKTM').AsInteger;
        w_ymvac_use   := FieldByName('YMVAC_USE').AsFloat;
        w_yrvac_use   := FieldByName('YRVAC_USE').AsFloat;
        w_work_term   := FieldByName('WORK_TERM').AsInteger;
        w_sysyyyy	    := FieldByName('YYYY').AsString;

        dte_sum1 := 0;
        dte_sum2 := 0;
        if tmp_ALL.FieldByName('DTE01').AsInteger > 0 then dte_sum1 := dte_sum1 + 1;
        if tmp_ALL.FieldByName('DTE02').AsInteger > 0 then dte_sum1 := dte_sum1 + 1;
        if tmp_ALL.FieldByName('DTE03').AsInteger > 0 then dte_sum1 := dte_sum1 + 1;
        if tmp_ALL.FieldByName('DTE04').AsInteger > 0 then dte_sum1 := dte_sum1 + 1;
        if tmp_ALL.FieldByName('DTE05').AsInteger > 0 then dte_sum1 := dte_sum1 + 1;
        if tmp_ALL.FieldByName('DTE06').AsInteger > 0 then dte_sum1 := dte_sum1 + 1;

        if tmp_ALL.FieldByName('DTE07').AsInteger > 0 then dte_sum2 := dte_sum2 + 1;
        if tmp_ALL.FieldByName('DTE08').AsInteger > 0 then dte_sum2 := dte_sum2 + 1;
        if tmp_ALL.FieldByName('DTE09').AsInteger > 0 then dte_sum2 := dte_sum2 + 1;
        if tmp_ALL.FieldByName('DTE10').AsInteger > 0 then dte_sum2 := dte_sum2 + 1;
        if tmp_ALL.FieldByName('DTE11').AsInteger > 0 then dte_sum2 := dte_sum2 + 1;
        if tmp_ALL.FieldByName('DTE12').AsInteger > 0 then dte_sum2 := dte_sum2 + 1;


        dte_sum1_1 := tmp_ALL.FieldByName('DTE01').AsInteger  +
                      tmp_ALL.FieldByName('DTE02').AsInteger  +
                      tmp_ALL.FieldByName('DTE03').AsInteger  +
                      tmp_ALL.FieldByName('DTE04').AsInteger  +
                      tmp_ALL.FieldByName('DTE05').AsInteger  +
                      tmp_ALL.FieldByName('DTE06').AsInteger  ;

        dte_sum2_1 := tmp_ALL.FieldByName('DTE07').AsInteger  +
                      tmp_ALL.FieldByName('DTE08').AsInteger  +
                      tmp_ALL.FieldByName('DTE09').AsInteger  +
                      tmp_ALL.FieldByName('DTE10').AsInteger  +
                      tmp_ALL.FieldByName('DTE11').AsInteger  +
                      tmp_ALL.FieldByName('DTE12').AsInteger;
      end;

     	if ( dte_sum1 = 0 ) then
	    begin
   		  if (Copy(w_in_dte, 1,4) = se_Year1.Text) then   // 올해입사자면
		      fn_get_ymvac_occr11                           // 발생월차연차누진차를 구한다.
    		else
					fn_get_ymvac_occr22_1;                          // 발생연월차를 구한다
      end
      else
      begin
    		if (Copy(w_in_dte, 1,4) = se_Year1.Text) then   // 올해입사자면 */
       		fn_get_ymvac_occr1                            // 발생연월차를 구한다
       	else
        begin
        	fn_get_ymvac_occr2;                           // 발생월차를 구한다
        	fn_get_use_day2;                              // 발생연차를 구한다
        end;
      end;


      //year_month_compute_2(w_id);
      //7월이후...

      if (Copy(w_in_dte, 1,4) <> se_Year1.Text) then   // 올해입사자면
      begin
          if ( dte_sum2 = 0 ) then
              fn_get_ymvac_occr22_2                         // 발생연월차를 구한다
          else
          begin
              fn_get_ymvac_occr2_2;                           // 발생월차를 구한다
              fn_get_use_day2_2;                              // 발생연차를 구한다
          end;
      end;

      fn_Chang_Get_ymvac_occr;

      w_ymvac_pydy := w_ymvac_occr - w_ymvac_use;
      w_yrvac_pydy := w_yrvac_occr - w_yrvac_use;
      w_a_yrv_pydy := w_a_yrv_occr;

	    // 지급월차가 0보다 작으면 */
    	if (w_ymvac_pydy < 0 ) then
    	begin
    	  w_yrvac_pydy := w_yrvac_pydy + w_ymvac_pydy;
    	  w_ymvac_pydy := 0;
    	end;

    	// 지급년차가 0보다 작으면 */
    	if ( w_yrvac_pydy < 0 ) then
    	begin
    	  w_a_yrv_pydy := w_a_yrv_pydy + w_yrvac_pydy;
    	  w_yrvac_pydy := 0;
    	end;

    	// 발생누진차가 0보다 작으면 */
    	if ( w_a_yrv_occr < 0 ) then
    	  w_a_yrv_pydy := 0;

    	w_time := 0;

    	if (w_jobtype_cd = '61') then
    	begin
    	  if (w_ptm_wktm <= 60) then    //*단시간근로자 계약시간 60 시간 이하 skip */
    	    continue
    	  else
    	  begin
    	    f := (w_ptm_wktm / 184.0) * (w_ymvac_pydy + w_yrvac_pydy + w_a_yrv_pydy) * 8;

    	    chki := f;

    	    if (chki < f) then
    	      w_time := chki+1
    	    else
    	      w_time := chki;
        end;
      end;

    	//if ( (w_ymvac_occr <> 0) Or (w_ymvac_occr <> 0) Or (w_yrvac_occr <> 0) Or
	    //     (w_a_yrv_occr <> 0) Or (w_ymvac_use <> 0)  Or (w_yrvac_use <> 0)  Or
	    //     (w_a_yrv_use <> 0)  Or (w_ymvac_pydy <> 0) Or (w_yrvac_pydy <> 0) Or
	    //     (w_a_yrv_pydy <> 0) )  then
      //begin
        Try
          tmp_INSERT.SQL.Clear;
          tmp_INSERT.SQL.Add( 'INSERT INTO GAPWKSTT( ');
          tmp_INSERT.SQL.Add( '        ID	    ,      ');
          tmp_INSERT.SQL.Add( '        YR	    ,      ');
          tmp_INSERT.SQL.Add( '        YMVAC_OCCR,   ');
          tmp_INSERT.SQL.Add( '        YRVAC_OCCR,   ');
          tmp_INSERT.SQL.Add( '        A_YRV_OCCR,   ');
          tmp_INSERT.SQL.Add( '        CMVAC_OCCR,   ');
          tmp_INSERT.SQL.Add( '        CRVAC_OCCR,   ');
          tmp_INSERT.SQL.Add( '        C_YRV_OCCR,   ');
          tmp_INSERT.SQL.Add( '        YMVAC_USE,    ');
          tmp_INSERT.SQL.Add( '        YRVAC_USE	,  ');
          tmp_INSERT.SQL.Add( '        A_YRV_USE,    ');
          tmp_INSERT.SQL.Add( '        YMVAC_PYDY,   ');
          tmp_INSERT.SQL.Add( '        YRVAC_PYDY,   ');
          tmp_INSERT.SQL.Add( '        A_YRV_PYDY,   ');
          tmp_INSERT.SQL.Add( '        EDIT_DTE,     ');
          tmp_INSERT.SQL.Add( '        EDIT_ID,      ');
          tmp_INSERT.SQL.Add( '        JOBTYPE_CD,   ');
          tmp_INSERT.SQL.Add( '        POSRK_CD,     ');
          tmp_INSERT.SQL.Add( '        DEPT_CD,      ');
          tmp_INSERT.SQL.Add( '        COST_UNT_CD,  ');
          tmp_INSERT.SQL.Add( '        TIME )        ');
          tmp_INSERT.SQL.Add( ' VALUES( '             );
          tmp_INSERT.SQL.Add( '  LTRIM(RTRIM(''' + w_id + '''         )), ');
          tmp_INSERT.SQL.Add( '  LTRIM(RTRIM(''' + se_Year1.Text + ''')), ');
          tmp_INSERT.SQL.Add( '  ' + FloatToStr(Trunc(w_ymvac_occr)) + ' , ');
          tmp_INSERT.SQL.Add( '  ' + FloatToStr(Trunc(w_yrvac_occr)) + ' , ');
          tmp_INSERT.SQL.Add( '  ' + FloatToStr(Trunc(w_a_yrv_occr)) + ' , ');
          tmp_INSERT.SQL.Add( '  ' + FloatToStr(Trunc(w_cmvac_occr)) + ' , ');
          tmp_INSERT.SQL.Add( '  ' + FloatToStr(Trunc(w_crvac_occr)) + ' , ');
          tmp_INSERT.SQL.Add( '  ' + FloatToStr(Trunc(w_c_yrv_occr)) + ' , ');
          tmp_INSERT.SQL.Add( '  ' + FloatToStr(Trunc(w_ymvac_use )) + ' , ');
          tmp_INSERT.SQL.Add( '  ' + FloatToStr(Trunc(w_yrvac_use )) + ' , ');
          tmp_INSERT.SQL.Add( '  ' + FloatToStr(Trunc(w_a_yrv_use )) + ' , ');
          tmp_INSERT.SQL.Add( '  ' + FloatToStr(Trunc(w_ymvac_pydy)) + ' , ');
          tmp_INSERT.SQL.Add( '  ' + FloatToStr(Trunc(w_yrvac_pydy)) + ' , ');
          tmp_INSERT.SQL.Add( '  ' + FloatToStr(Trunc(w_a_yrv_pydy)) + ' , ');
          tmp_INSERT.SQL.Add( '  CONVERT(VARCHAR(8), GETDATE(), 112), ' );
          tmp_INSERT.SQL.Add( '  LTRIM(RTRIM(''' + s_UserID      + ''')) , ' );
          tmp_INSERT.SQL.Add( '  LTRIM(RTRIM(''' + w_jobtype_cd  + ''')) , ' );
          tmp_INSERT.SQL.Add( '  LTRIM(RTRIM(''' + w_posrk_cd    + ''')) , ' );
          tmp_INSERT.SQL.Add( '  LTRIM(RTRIM(''' + w_dept_cd     + ''')) , ' );
          tmp_INSERT.SQL.Add( '  LTRIM(RTRIM(''' + w_cost_unt_cd + ''')) , ' );
          tmp_INSERT.SQL.Add( '  ' + FloatToStr(Trunc(w_time)) + ' ');
          tmp_INSERT.SQL.Add( ')');
          //Memo1.Text := tmp_INSERT.SQL.Text;
          tmp_INSERT.ExecSQL;

        except
          on E: Exception do begin
             Screen.Cursor := crDefault;
             Exit;
          end;
        end;
      //end;
      tmp_ALL.Next;
    end;
  finally
    Label17.Caption := '자료조회중입니다.';
    pl_Wait.Visible := False;
  end;
end;

procedure TGA5900S.cbb_DeptChange(Sender: TObject);
begin
  if CDSet2.Active then
    CDSet2.Active := False;
end;

procedure TGA5900S.bbt_FindClick(Sender: TObject);
var
  cnt,cnt1 : Integer;
  sCls,sDTE,sAPP_CLS,sAPP_DTE,sAPP_EDTE,sString,sString1, sString2, cmp_ID : String;
  label JUMP1;
  label JUMP2;
begin
  if (rg_1.ItemIndex = 1) then
  begin
    if (cb_deptcd.Text = '')  then
    begin
      ShowMessage('소속부서를 선택하세요 !');
      Exit;
    end;
  end;

  try
    Clear_AdvString_Grid;
    ltbx1.Clear;
    ltbx2.Clear;

    pl_Wait.Visible := True;
    Label17.Caption := '자료조회 중 입니다...';
    Application.ProcessMessages;

    Screen.Cursor := crHourGlass ;//모래시계시작
    CDSet2.Active:= False;
    //소속부서
    if (rg_1.ItemIndex = 1) then
    begin
      // 일반직
      //----------------------------------------------------------------------
      // Description	: 년월차 현황을 조회한다. (부서 일반직)
      // Relational Table: GAINSAMT, GAPWKSTT
      //----------------------------------------------------------------------
      if rg_2.ItemIndex = 0 then
      begin
        CDSet2.SQL.Clear;
        CDSet2.SQL.Add(' SELECT B.ID ID, A.NM NM, A.IN_DTE IN_DTE, ');
        CDSet2.SQL.Add('        B.JOBTYPE_CD JOBTYPE_CD, B.POSRK_CD POSRK_CD, ');
        CDSet2.SQL.Add('        B.DEPT_CD DEPT_CD, B.COST_UNT_CD COST_UNT_CD, ');
        CDSet2.SQL.Add('        C.DTE DTE, C.CLS_CD CLS_CD, C.SDTE APPDTE, ');
        CDSet2.SQL.Add('        C.EDTE APPEDTE, C.CLS_CD APPCLS_CD, ');
        CDSet2.SQL.Add('        E.SERIALNO  SERIALNO, '              );
        CDSet2.SQL.Add('        ISNULL(B.YMVAC_OCCR,0) YMVAC_OCCR, ');
        CDSet2.SQL.Add('        ISNULL(B.YRVAC_OCCR,0) YRVAC_OCCR, ');
        CDSet2.SQL.Add('        ISNULL(B.A_YRV_OCCR,0) A_YRV_OCCR, ');
        CDSet2.SQL.Add('        ISNULL(B.YMVAC_OCCR + B.YRVAC_OCCR + B.A_YRV_OCCR,0) TOTAL_CNT1, ');
        CDSet2.SQL.Add('        ISNULL(B.CMVAC_OCCR,0) CMVAC_OCCR, ');
        CDSet2.SQL.Add('        ISNULL(B.CRVAC_OCCR,0) CRVAC_OCCR, ');
        CDSet2.SQL.Add('        ISNULL(B.C_YRV_OCCR,0) C_YRV_OCCR, ');
        CDSet2.SQL.Add('        ISNULL(B.CMVAC_OCCR + B.CRVAC_OCCR,0) CTOTAL_CNT, ');
        CDSet2.SQL.Add('        ISNULL(B.PRVAC_OCCR,0) PRVAC_OCCR, ');
        CDSet2.SQL.Add('        ISNULL(B.YMVAC_USE,0)  YMVAC_USE, ' );
        CDSet2.SQL.Add('        ISNULL(B.YRVAC_USE,0)  YRVAC_USE, ' );
        CDSet2.SQL.Add('        ISNULL(B.A_YRV_USE,0)  A_YRV_USE, ' );
        CDSet2.SQL.Add('        ISNULL(B.YMVAC_USE+B.YRVAC_USE+B.A_YRV_USE,0) TOTAL_CNT2, ');
        CDSet2.SQL.Add('        ISNULL(B.YMVAC_PYDY,0) YMVAC_PYDY, ');
        CDSet2.SQL.Add('        ISNULL(B.YRVAC_PYDY,0) YRVAC_PYDY, ');
        CDSet2.SQL.Add('        ISNULL(B.A_YRV_PYDY,0) A_YRV_PYDY, ');
        CDSet2.SQL.Add('        ISNULL(B.YMVAC_PYDY+B.YRVAC_PYDY+B.A_YRV_PYDY,0) TOTAL_CNT3, ');
        CDSet2.SQL.Add('        ISNULL(B.YMVAC_OCCR+B.YRVAC_OCCR+B.A_YRV_OCCR,0) - ISNULL(B.CMVAC_OCCR + B.CRVAC_OCCR,0) TOTAL_CNT5 , ');
        CDSet2.SQL.Add('        ISNULL(B.YMVAC_OCCR+B.YRVAC_OCCR+B.A_YRV_OCCR+B.YMVAC_USE+B.YRVAC_USE+B.A_YRV_USE+B.YMVAC_PYDY+B.YRVAC_PYDY+B.A_YRV_PYDY,0) TOTAL_CNT4, ');
        CDSet2.SQL.Add('        ISNULL(B.TIME,0) TIME '            );
        CDSet2.SQL.Add(' FROM  GAINSAMT A, '                       );
        CDSet2.SQL.Add(' ( SELECT B.YR, B.ID, B.JOBTYPE_CD JOBTYPE_CD, ');
        CDSet2.SQL.Add('          B.POSRK_CD POSRK_CD, B.DEPT_CD DEPT_CD, ');
        CDSet2.SQL.Add('          B.COST_UNT_CD   COST_UNT_CD, '           );
        CDSet2.SQL.Add('          ISNULL(B.YMVAC_OCCR,0)  YMVAC_OCCR, '    );
        CDSet2.SQL.Add('          ISNULL(B.YRVAC_OCCR,0)  YRVAC_OCCR, '    );
        CDSet2.SQL.Add('          ISNULL(B.A_YRV_OCCR,0)  A_YRV_OCCR, '    );
        CDSet2.SQL.Add('          ISNULL(B.CMVAC_OCCR,0)  CMVAC_OCCR, '    );
        CDSet2.SQL.Add('          ISNULL(B.CRVAC_OCCR,0)  CRVAC_OCCR, '    );
        CDSet2.SQL.Add('          ISNULL(B.C_YRV_OCCR,0)  C_YRV_OCCR, '    );
        CDSet2.SQL.Add('          ISNULL(B.PRVAC_OCCR,0)  PRVAC_OCCR, '    );
        CDSet2.SQL.Add('          ISNULL(B.YMVAC_USE,0)   YMVAC_USE,  '    );
        CDSet2.SQL.Add('          ISNULL(B.YRVAC_USE,0)   YRVAC_USE,  '    );
        CDSet2.SQL.Add('          ISNULL(B.A_YRV_USE,0)   A_YRV_USE,  '    );
        CDSet2.SQL.Add('          ISNULL(B.YMVAC_PYDY,0)  YMVAC_PYDY, '    );
        CDSet2.SQL.Add('          ISNULL(B.YRVAC_PYDY,0)  YRVAC_PYDY, '    );
        CDSet2.SQL.Add('          ISNULL(B.A_YRV_PYDY,0)  A_YRV_PYDY, '    );
        CDSet2.SQL.Add('          ISNULL(B.TIME,0)        TIME  '          );
        CDSet2.SQL.Add('    FROM GAPWKSTT B  '                             );
        CDSet2.SQL.Add('    WHERE B.YR = ''' + se_Year.Text + ''' '        );
        CDSet2.SQL.Add('    AND B.DEPT_CD = ''' + cb_deptcd.ColumnItems[cb_deptcd.ItemIndex,1] + ''' ' );
        CDSet2.SQL.Add(' ) B, '                                            ); 
        CDSet2.SQL.Add(' ( SELECT  C.ID, '                                 );
        CDSet2.SQL.Add('           SUBSTRING(C.DTE,5,2)||''/''||SUBSTRING(C.DTE,7,2) DTE, '); 
        CDSet2.SQL.Add('           C.CLS_CD, A.EDTE,  C.SDTE '             );
        CDSet2.SQL.Add('    FROM GAWRKSDT C , GAWRKSAT A '                 );
        CDSet2.SQL.Add('    WHERE C.CLS_CD IN (''01'',''03'',''04'',''05'',''13'',''14'',''15'') ');
        CDSet2.SQL.Add('    AND C.DTE LIKE ''' + se_Year.Text + ''' '  );
        CDSet2.SQL.Add('    AND C.ID = A.ID '                          );
        CDSet2.SQL.Add('    AND C.CLS_CD = A.CLS_CD '                  );
        CDSet2.SQL.Add('    AND C.SDTE = A.SDTE  '                     );
        CDSet2.SQL.Add('    AND A.YN = ''Y'' '                         );
        CDSet2.SQL.Add('  ) C, CCDEPART E  '                           );
        CDSet2.SQL.Add(' WHERE B.ID *= A.ID '                          );
        CDSet2.SQL.Add(' AND B.ID   *= C.ID '                          );
        CDSet2.SQL.Add(' AND A.DEPT_CD = ''' + cb_deptcd.ColumnItems[cb_deptcd.ItemIndex,1]  + ''' ' );
        CDSet2.SQL.Add(' AND B.DEPT_CD *= E.DEPT_CD '                   );
        //CDSet2.SQL.Add(' AND B.JOBTYPE_CD NOT IN (''61'',''97'') '    );
        CDSet2.SQL.Add(' ORDER BY B.ID , C.CLS_CD, C.DTE '             );
        Memo1.Text := CDSet2.SQL.Text;
        CDSet2.Open;
      end
      else if rg_2.ItemIndex = 1 then
      begin
        CDSet2.SQL.Clear;
        CDSet2.SQL.Add(' SELECT B.ID ID, A.NM NM, A.IN_DTE IN_DTE, ');
        CDSet2.SQL.Add('        B.JOBTYPE_CD JOBTYPE_CD, B.POSRK_CD POSRK_CD, ');
        CDSet2.SQL.Add('        B.DEPT_CD DEPT_CD, B.COST_UNT_CD COST_UNT_CD, ');
        CDSet2.SQL.Add('        C.DTE DTE, C.CLS_CD CLS_CD, C.SDTE APPDTE, ');
        CDSet2.SQL.Add('        C.EDTE APPEDTE, C.CLS_CD APPCLS_CD, ');
        CDSet2.SQL.Add('        E.SERIALNO  SERIALNO, '              );
        CDSet2.SQL.Add('        ISNULL(B.YMVAC_OCCR,0) YMVAC_OCCR, ');
        CDSet2.SQL.Add('        ISNULL(B.YRVAC_OCCR,0) YRVAC_OCCR, ');
        CDSet2.SQL.Add('        ISNULL(B.A_YRV_OCCR,0) A_YRV_OCCR, ');
        CDSet2.SQL.Add('        ISNULL(B.YMVAC_OCCR + B.YRVAC_OCCR + B.A_YRV_OCCR,0) TOTAL_CNT1, ');
        CDSet2.SQL.Add('        ISNULL(B.CMVAC_OCCR,0) CMVAC_OCCR, ');
        CDSet2.SQL.Add('        ISNULL(B.CRVAC_OCCR,0) CRVAC_OCCR, ');
        CDSet2.SQL.Add('        ISNULL(B.C_YRV_OCCR,0) C_YRV_OCCR, ');
        CDSet2.SQL.Add('        ISNULL(B.CMVAC_OCCR + B.CRVAC_OCCR,0) CTOTAL_CNT, ');
        CDSet2.SQL.Add('        ISNULL(B.PRVAC_OCCR,0) PRVAC_OCCR, ');
        CDSet2.SQL.Add('        ISNULL(B.YMVAC_USE,0)  YMVAC_USE, ' );
        CDSet2.SQL.Add('        ISNULL(B.YRVAC_USE,0)  YRVAC_USE, ' );
        CDSet2.SQL.Add('        ISNULL(B.A_YRV_USE,0)  A_YRV_USE, ' );
        CDSet2.SQL.Add('        ISNULL(B.YMVAC_USE+B.YRVAC_USE+B.A_YRV_USE,0) TOTAL_CNT2, ');
        CDSet2.SQL.Add('        ISNULL(B.YMVAC_PYDY,0) YMVAC_PYDY, ');
        CDSet2.SQL.Add('        ISNULL(B.YRVAC_PYDY,0) YRVAC_PYDY, ');
        CDSet2.SQL.Add('        ISNULL(B.A_YRV_PYDY,0) A_YRV_PYDY, ');
        CDSet2.SQL.Add('        ISNULL(B.YMVAC_PYDY+B.YRVAC_PYDY+B.A_YRV_PYDY,0) TOTAL_CNT3, ');
        CDSet2.SQL.Add('        ISNULL(B.YMVAC_OCCR+B.YRVAC_OCCR+B.A_YRV_OCCR,0) - ISNULL(B.CMVAC_OCCR + B.CRVAC_OCCR,0) TOTAL_CNT5 , ');
        CDSet2.SQL.Add('        ISNULL(B.YMVAC_OCCR+B.YRVAC_OCCR+B.A_YRV_OCCR+B.YMVAC_USE+B.YRVAC_USE+B.A_YRV_USE+B.YMVAC_PYDY+B.YRVAC_PYDY+B.A_YRV_PYDY,0) TOTAL_CNT4, ');
        CDSet2.SQL.Add('        ISNULL(B.TIME,0) TIME '            );
        CDSet2.SQL.Add(' FROM  GAINSAMT A, '                       );
        CDSet2.SQL.Add(' ( SELECT B.YR, B.ID, B.JOBTYPE_CD JOBTYPE_CD, ');
        CDSet2.SQL.Add('          B.POSRK_CD POSRK_CD, B.DEPT_CD DEPT_CD, ');
        CDSet2.SQL.Add('          B.COST_UNT_CD   COST_UNT_CD, '           );
        CDSet2.SQL.Add('          ISNULL(B.YMVAC_OCCR,0)  YMVAC_OCCR, '    );
        CDSet2.SQL.Add('          ISNULL(B.YRVAC_OCCR,0)  YRVAC_OCCR, '    );
        CDSet2.SQL.Add('          ISNULL(B.A_YRV_OCCR,0)  A_YRV_OCCR, '    );
        CDSet2.SQL.Add('          ISNULL(B.CMVAC_OCCR,0)  CMVAC_OCCR, '    );
        CDSet2.SQL.Add('          ISNULL(B.CRVAC_OCCR,0)  CRVAC_OCCR, '    );
        CDSet2.SQL.Add('          ISNULL(B.C_YRV_OCCR,0)  C_YRV_OCCR, '    );
        CDSet2.SQL.Add('          ISNULL(B.PRVAC_OCCR,0)  PRVAC_OCCR, '    );
        CDSet2.SQL.Add('          ISNULL(B.YMVAC_USE,0)   YMVAC_USE,  '    );
        CDSet2.SQL.Add('          ISNULL(B.YRVAC_USE,0)   YRVAC_USE,  '    );
        CDSet2.SQL.Add('          ISNULL(B.A_YRV_USE,0)   A_YRV_USE,  '    );
        CDSet2.SQL.Add('          ISNULL(B.YMVAC_PYDY,0)  YMVAC_PYDY, '    );
        CDSet2.SQL.Add('          ISNULL(B.YRVAC_PYDY,0)  YRVAC_PYDY, '    );
        CDSet2.SQL.Add('          ISNULL(B.A_YRV_PYDY,0)  A_YRV_PYDY, '    );
        CDSet2.SQL.Add('          ISNULL(B.TIME,0)        TIME  '          );
        CDSet2.SQL.Add('    FROM GAPWKSTT B  '                             );
        CDSet2.SQL.Add('    WHERE B.YR = ''' + se_Year.Text + ''' '        );
        CDSet2.SQL.Add('    AND B.DEPT_CD = ''' + cb_deptcd.ColumnItems[cb_deptcd.ItemIndex,1] + ''' ' );
        CDSet2.SQL.Add('    AND B.JOBTYPE_CD NOT IN (''61'',''97'') '    );
        CDSet2.SQL.Add(' ) B, '                                            );
        CDSet2.SQL.Add(' ( SELECT  C.ID, '                                 );
        CDSet2.SQL.Add('           SUBSTRING(C.DTE,5,2)||''/''||SUBSTRING(C.DTE,7,2) DTE, ');
        CDSet2.SQL.Add('           C.CLS_CD, A.EDTE,  C.SDTE '             );
        CDSet2.SQL.Add('    FROM GAWRKSDT C , GAWRKSAT A '                 );
        CDSet2.SQL.Add('    WHERE C.CLS_CD IN (''01'',''03'',''04'',''05'',''13'',''14'',''15'') ');
        CDSet2.SQL.Add('    AND C.DTE LIKE ''' + se_Year.Text + ''' '  );
        CDSet2.SQL.Add('    AND C.ID = A.ID '                          );
        CDSet2.SQL.Add('    AND C.CLS_CD = A.CLS_CD '                  );
        CDSet2.SQL.Add('    AND C.SDTE = A.SDTE  '                     );
        CDSet2.SQL.Add('    AND A.YN = ''Y'' '                         );
        CDSet2.SQL.Add('  ) C, CCDEPART E  '                           );
        CDSet2.SQL.Add(' WHERE B.ID *= A.ID '                          );
        CDSet2.SQL.Add(' AND B.ID   *= C.ID '                          );
        CDSet2.SQL.Add(' AND A.DEPT_CD = ''' + cb_deptcd.ColumnItems[cb_deptcd.ItemIndex,1]  + ''' ' );
        CDSet2.SQL.Add(' AND B.DEPT_CD *= E.DEPT_CD '                   );
        CDSet2.SQL.Add(' ORDER BY B.ID , C.CLS_CD, C.DTE '             );
        //Memo1.Text := CDSet2.SQL.Text;
        CDSet2.Open;
      end
      else   if rg_2.ItemIndex = 2 then
      begin
        CDSet2.SQL.Clear;
        CDSet2.SQL.Add(' SELECT B.ID ID, A.NM NM, A.IN_DTE IN_DTE, ');
        CDSet2.SQL.Add('        B.JOBTYPE_CD JOBTYPE_CD, B.POSRK_CD POSRK_CD, ');
        CDSet2.SQL.Add('        B.DEPT_CD DEPT_CD, B.COST_UNT_CD COST_UNT_CD, ');
        CDSet2.SQL.Add('        C.DTE DTE, C.CLS_CD CLS_CD, C.SDTE APPDTE, ');
        CDSet2.SQL.Add('        C.EDTE APPEDTE, C.CLS_CD APPCLS_CD, ');
        CDSet2.SQL.Add('        E.SERIALNO  SERIALNO, '              );
        CDSet2.SQL.Add('        ISNULL(B.YMVAC_OCCR,0) YMVAC_OCCR, ');
        CDSet2.SQL.Add('        ISNULL(B.YRVAC_OCCR,0) YRVAC_OCCR, ');
        CDSet2.SQL.Add('        ISNULL(B.A_YRV_OCCR,0) A_YRV_OCCR, ');
        CDSet2.SQL.Add('        ISNULL(B.YMVAC_OCCR + B.YRVAC_OCCR + B.A_YRV_OCCR,0) TOTAL_CNT1, ');
        CDSet2.SQL.Add('        ISNULL(B.CMVAC_OCCR,0) CMVAC_OCCR, ');
        CDSet2.SQL.Add('        ISNULL(B.CRVAC_OCCR,0) CRVAC_OCCR, ');
        CDSet2.SQL.Add('        ISNULL(B.C_YRV_OCCR,0) C_YRV_OCCR, ');
        CDSet2.SQL.Add('        ISNULL(B.CMVAC_OCCR + B.CRVAC_OCCR,0) CTOTAL_CNT, ');
        CDSet2.SQL.Add('        ISNULL(B.PRVAC_OCCR,0) PRVAC_OCCR, ');
        CDSet2.SQL.Add('        ISNULL(B.YMVAC_USE,0)  YMVAC_USE, ' );
        CDSet2.SQL.Add('        ISNULL(B.YRVAC_USE,0)  YRVAC_USE, ' );
        CDSet2.SQL.Add('        ISNULL(B.A_YRV_USE,0)  A_YRV_USE, ' );
        CDSet2.SQL.Add('        ISNULL(B.YMVAC_USE+B.YRVAC_USE+B.A_YRV_USE,0) TOTAL_CNT2, ');
        CDSet2.SQL.Add('        ISNULL(B.YMVAC_PYDY,0) YMVAC_PYDY, ');
        CDSet2.SQL.Add('        ISNULL(B.YRVAC_PYDY,0) YRVAC_PYDY, ');
        CDSet2.SQL.Add('        ISNULL(B.A_YRV_PYDY,0) A_YRV_PYDY, ');
        CDSet2.SQL.Add('        ISNULL(B.YMVAC_PYDY+B.YRVAC_PYDY+B.A_YRV_PYDY,0) TOTAL_CNT3, ');
        CDSet2.SQL.Add('        ISNULL(B.YMVAC_OCCR+B.YRVAC_OCCR+B.A_YRV_OCCR,0) - ISNULL(B.CMVAC_OCCR + B.CRVAC_OCCR,0) TOTAL_CNT5 , ');
        CDSet2.SQL.Add('        ISNULL(B.YMVAC_OCCR+B.YRVAC_OCCR+B.A_YRV_OCCR+B.YMVAC_USE+B.YRVAC_USE+B.A_YRV_USE+B.YMVAC_PYDY+B.YRVAC_PYDY+B.A_YRV_PYDY,0) TOTAL_CNT4, ');
        CDSet2.SQL.Add('        ISNULL(B.TIME,0) TIME '            );
        CDSet2.SQL.Add(' FROM  GAINSAMT A, '                       );
        CDSet2.SQL.Add(' ( SELECT B.YR, B.ID, B.JOBTYPE_CD JOBTYPE_CD, ');
        CDSet2.SQL.Add('          B.POSRK_CD POSRK_CD, B.DEPT_CD DEPT_CD, ');
        CDSet2.SQL.Add('          B.COST_UNT_CD   COST_UNT_CD, '           );
        CDSet2.SQL.Add('          ISNULL(B.YMVAC_OCCR,0)  YMVAC_OCCR, '    );
        CDSet2.SQL.Add('          ISNULL(B.YRVAC_OCCR,0)  YRVAC_OCCR, '    );
        CDSet2.SQL.Add('          ISNULL(B.A_YRV_OCCR,0)  A_YRV_OCCR, '    );
        CDSet2.SQL.Add('          ISNULL(B.CMVAC_OCCR,0)  CMVAC_OCCR, '    );
        CDSet2.SQL.Add('          ISNULL(B.CRVAC_OCCR,0)  CRVAC_OCCR, '    );
        CDSet2.SQL.Add('          ISNULL(B.C_YRV_OCCR,0)  C_YRV_OCCR, '    );
        CDSet2.SQL.Add('          ISNULL(B.PRVAC_OCCR,0)  PRVAC_OCCR, '    );
        CDSet2.SQL.Add('          ISNULL(B.YMVAC_USE,0)   YMVAC_USE,  '    );
        CDSet2.SQL.Add('          ISNULL(B.YRVAC_USE,0)   YRVAC_USE,  '    );
        CDSet2.SQL.Add('          ISNULL(B.A_YRV_USE,0)   A_YRV_USE,  '    );
        CDSet2.SQL.Add('          ISNULL(B.YMVAC_PYDY,0)  YMVAC_PYDY, '    );
        CDSet2.SQL.Add('          ISNULL(B.YRVAC_PYDY,0)  YRVAC_PYDY, '    );
        CDSet2.SQL.Add('          ISNULL(B.A_YRV_PYDY,0)  A_YRV_PYDY, '    );
        CDSet2.SQL.Add('          ISNULL(B.TIME,0)        TIME  '          );
        CDSet2.SQL.Add('    FROM GAPWKSTT B  '                             );
        CDSet2.SQL.Add('    WHERE B.YR = ''' + se_Year.Text + ''' '        );
        CDSet2.SQL.Add('    AND B.DEPT_CD = ''' + cb_deptcd.ColumnItems[cb_deptcd.ItemIndex,1] + ''' ' );
        CDSet2.SQL.Add('    AND B.JOBTYPE_CD = ''97'' '                  );
        CDSet2.SQL.Add(' ) B, '                                            ); 
        CDSet2.SQL.Add(' ( SELECT  C.ID, '                                 );
        CDSet2.SQL.Add('           SUBSTRING(C.DTE,5,2)||''/''||SUBSTRING(C.DTE,7,2) DTE, '); 
        CDSet2.SQL.Add('           C.CLS_CD, A.EDTE,  C.SDTE '             );
        CDSet2.SQL.Add('    FROM GAWRKSDT C , GAWRKSAT A '                 );
        CDSet2.SQL.Add('    WHERE C.CLS_CD IN (''01'',''03'',''04'',''05'',''13'',''14'',''15'') ');
        CDSet2.SQL.Add('    AND C.DTE LIKE ''' + se_Year.Text + ''' '  );
        CDSet2.SQL.Add('    AND C.ID = A.ID '                          );
        CDSet2.SQL.Add('    AND C.CLS_CD = A.CLS_CD '                  );
        CDSet2.SQL.Add('    AND C.SDTE = A.SDTE  '                     );
        CDSet2.SQL.Add('    AND A.YN = ''Y'' '                         );
        CDSet2.SQL.Add('  ) C, CCDEPART E  '                           );
        CDSet2.SQL.Add(' WHERE B.ID *= A.ID '                          );
        CDSet2.SQL.Add(' AND B.ID   *= C.ID '                          );
        CDSet2.SQL.Add(' AND A.DEPT_CD = ''' + cb_deptcd.ColumnItems[cb_deptcd.ItemIndex,1]  + ''' ' );
        CDSet2.SQL.Add(' AND B.DEPT_CD *= E.DEPT_CD '                   );
        CDSet2.SQL.Add(' ORDER BY B.ID , C.CLS_CD, C.DTE '             );
        //Memo1.Text := CDSet2.SQL.Text;
        CDSet2.Open;
      end

      // 단시간
      //----------------------------------------------------------------------
      // Description	: 년월차 현황을 조회한다. (부서 단시간)
      // Relational Table: GAINSAMT, GAPWKSTT
      //----------------------------------------------------------------------
      else
      begin
        CDSet2.SQL.Clear;
        CDSet2.SQL.ADD( ' SELECT B.ID ID, A.NM NM, A.IN_DTE IN_DTE, ');
        CDSet2.SQL.ADD( '        B.JOBTYPE_CD JOBTYPE_CD, B.POSRK_CD POSRK_CD, ');
        CDSet2.SQL.ADD( '        B.DEPT_CD DEPT_CD, B.COST_UNT_CD COST_UNT_CD, ');
        CDSet2.SQL.ADD( '        C.DTE DTE, C.CLS_CD CLS_CD, C.SDTE APPDTE, '   );
        CDSet2.SQL.ADD( '        C.EDTE APPEDTE, C.CLS_CD APPCLS_CD, '          );
        CDSet2.SQL.ADD( '        E.SERIALNO  SERIALNO, '                        );
        CDSet2.SQL.ADD( '        ISNULL(B.YMVAC_OCCR,0) YMVAC_OCCR, '           );
        CDSet2.SQL.ADD( '        ISNULL(B.YRVAC_OCCR,0) YRVAC_OCCR, '           );
        CDSet2.SQL.ADD( '        ISNULL(B.A_YRV_OCCR,0) A_YRV_OCCR, '           );
        CDSet2.SQL.ADD( '        ISNULL(B.YMVAC_OCCR+B.YRVAC_OCCR+B.A_YRV_OCCR,0) TOTAL_CNT1, '  );
        CDSet2.SQL.ADD( '        ISNULL(B.CMVAC_OCCR,0) CMVAC_OCCR, '                            );
        CDSet2.SQL.ADD( '        ISNULL(B.CRVAC_OCCR,0) CRVAC_OCCR, '                            );
        CDSet2.SQL.ADD( '        ISNULL(B.C_YRV_OCCR,0) C_YRV_OCCR, '                            );
        CDSet2.SQL.ADD( '        ISNULL(B.CMVAC_OCCR+B.CRVAC_OCCR,0) TOTAL_CNT1, '               );
        CDSet2.SQL.ADD( '        ISNULL(B.PRVAC_OCCR,0) PRVAC_OCCR, '                            );
        CDSet2.SQL.ADD( '        ISNULL(B.YMVAC_USE,0)  YMVAC_USE, '                             );
        CDSet2.SQL.ADD( '        ISNULL(B.YRVAC_USE,0)  YRVAC_USE, '                             );
        CDSet2.SQL.ADD( '        ISNULL(B.A_YRV_USE,0)  A_YRV_USE, '                             );
        CDSet2.SQL.ADD( '        ISNULL(B.YMVAC_USE+B.YRVAC_USE+B.A_YRV_USE,0) TOTAL_CNT2, '     );
        CDSet2.SQL.ADD( '        ISNULL(B.YMVAC_PYDY,0) YMVAC_PYDY, '                            );
        CDSet2.SQL.ADD( '        ISNULL(B.YRVAC_PYDY,0) YRVAC_PYDY, '                            );
        CDSet2.SQL.ADD( '        ISNULL(B.A_YRV_PYDY,0) A_YRV_PYDY, '                            );
        CDSet2.SQL.ADD( '        ISNULL(B.YMVAC_PYDY+B.YRVAC_PYDY+B.A_YRV_PYDY,0) TOTAL_CNT3, '  );
        CDSet2.SQL.ADD( '        ISNULL(B.YMVAC_OCCR+B.YRVAC_OCCR+B.A_YRV_OCCR,0) - ISNULL(B.CMVAC_OCCR + B.CRVAC_OCCR,0) TOTAL_CNT5 , '  );
        CDSet2.SQL.ADD( '        ISNULL(B.YMVAC_OCCR+B.YRVAC_OCCR+B.A_YRV_OCCR+B.YMVAC_USE+B.YRVAC_USE+B.A_YRV_USE+B.YMVAC_PYDY+B.YRVAC_PYDY+B.A_YRV_PYDY,0) TOTAL_CNT4, ');
        CDSet2.SQL.ADD( '        ISNULL(B.TIME,0) TIME '                           );
        CDSet2.SQL.ADD( ' FROM  GAINSAMT A, '                                      );
        CDSet2.SQL.ADD( ' ( SELECT B.YR, B.ID, B.JOBTYPE_CD JOBTYPE_CD, '          );
        CDSet2.SQL.ADD( '          B.POSRK_CD POSRK_CD, B.DEPT_CD DEPT_CD, '       );
        CDSet2.SQL.ADD( '          B.COST_UNT_CD   COST_UNT_CD, '                  );
        CDSet2.SQL.ADD( '          ISNULL(B.YMVAC_OCCR,0)  YMVAC_OCCR, '           );
        CDSet2.SQL.ADD( '          ISNULL(B.YRVAC_OCCR,0)  YRVAC_OCCR, '           );
        CDSet2.SQL.ADD( '          ISNULL(B.A_YRV_OCCR,0)  A_YRV_OCCR, '           );
        CDSet2.SQL.ADD( '          ISNULL(B.CMVAC_OCCR,0)  CMVAC_OCCR, '           );
        CDSet2.SQL.ADD( '          ISNULL(B.CRVAC_OCCR,0)  CRVAC_OCCR, '           );
        CDSet2.SQL.ADD( '          ISNULL(B.C_YRV_OCCR,0)  C_YRV_OCCR, '           );
        CDSet2.SQL.ADD( '          ISNULL(B.PRVAC_OCCR,0)  PRVAC_OCCR, '           );
        CDSet2.SQL.ADD( '          ISNULL(B.YMVAC_USE,0)   YMVAC_USE,  '           );
        CDSet2.SQL.ADD( '          ISNULL(B.YRVAC_USE,0)   YRVAC_USE,  '           );
        CDSet2.SQL.ADD( '          ISNULL(B.A_YRV_USE,0)   A_YRV_USE,  '           );
        CDSet2.SQL.ADD( '          ISNULL(B.YMVAC_PYDY,0)  YMVAC_PYDY, '           );
        CDSet2.SQL.ADD( '          ISNULL(B.YRVAC_PYDY,0)  YRVAC_PYDY, '           );
        CDSet2.SQL.ADD( '          ISNULL(B.A_YRV_PYDY,0)  A_YRV_PYDY, '           );
        CDSet2.SQL.ADD( '          ISNULL(B.TIME,0)        TIME  '                 );
        CDSet2.SQL.ADD( '    FROM GAPWKSTT B  '                                    );
        CDSet2.SQL.ADD( '    WHERE B.YR = ''' + se_Year.Text + '''  '              );
        CDSet2.SQL.ADD( '    AND B.DEPT_CD = ''' + cb_deptcd.ColumnItems[cb_deptcd.ItemIndex,1] + ''' ' );
        CDSet2.SQL.ADD( '    AND B.JOBTYPE_CD = ''61'' '                                                   );
        CDSet2.SQL.ADD( ' ) B, '                                                                        );
        CDSet2.SQL.ADD( ' ( SELECT  C.ID, '                                                             );
        CDSet2.SQL.ADD( '           SUBSTRING(C.DTE,5,2)||''/''||SUBSTRING(C.DTE,7,2) DTE, '            );
        CDSet2.SQL.ADD( '           C.CLS_CD, A.EDTE,  C.SDTE '                                         );
        CDSet2.SQL.ADD( '    FROM GAWRKSDT C , GAWRKSAT A '                                             );
        CDSet2.SQL.ADD( '    WHERE C.CLS_CD IN (''01'',''03'',''04'',''05'',''13'',''14'',''15'') '     );
        CDSet2.SQL.ADD( '    AND C.DTE LIKE ''' + se_Year.Text + ''' '                                  );
        CDSet2.SQL.ADD( '    AND C.ID = A.ID '                                                          );
        CDSet2.SQL.ADD( '    AND C.CLS_CD = A.CLS_CD '                                                  );
        CDSet2.SQL.ADD( '    AND C.SDTE = A.SDTE  '                                                     );
        CDSet2.SQL.ADD( '    AND A.YN = ''Y'' '                                                         );
        CDSet2.SQL.ADD( '  ) C, CCDEPART E  '                                                           );
        CDSet2.SQL.ADD( ' WHERE B.ID *= A.ID '                                                          );
        CDSet2.SQL.ADD( ' AND B.ID   *= C.ID '                                                          );
        CDSet2.SQL.ADD( ' AND A.DEPT_CD = ''' + cb_deptcd.ColumnItems[cb_deptcd.ItemIndex,1]  + ''' '   );
        CDSet2.SQL.ADD( ' AND B.DEPT_CD *= E.DEPT_CD '                                                  );
        CDSet2.SQL.ADD( ' ORDER BY B.ID , C.CLS_CD, C.DTE '                                             );
        //Memo1.Text := CDSet2.SQL.Text;
        CDSet2.Open;
      end;
    end
    //전부서
    else if (rg_1.ItemIndex = 0) then
    begin
      // 일반직
      //----------------------------------------------------------------------
      // Description	: 년월차 현황을 조회한다. (전체 일반직)
      // Relational Table: GAINSAMT, GAPWKSTT
      //----------------------------------------------------------------------
      if rg_2.ItemIndex = 0 then
      begin
        CDSet2.SQL.Clear;
        CDSet2.SQL.Add(' SELECT B.ID ID, A.NM NM, A.IN_DTE IN_DTE, ');
        CDSet2.SQL.Add(  '        B.JOBTYPE_CD JOBTYPE_CD, B.POSRK_CD POSRK_CD, ');
        CDSet2.SQL.Add(  '        B.DEPT_CD DEPT_CD, B.COST_UNT_CD COST_UNT_CD, ');
        CDSet2.SQL.Add(  '        C.DTE DTE, C.CLS_CD CLS_CD, C.SDTE APPDTE, '   );
        CDSet2.SQL.Add(  '        C.EDTE APPEDTE, C.CLS_CD APPCLS_CD, '          );
        CDSet2.SQL.Add(  '        E.SERIALNO  SERIALNO, '                        );
        CDSet2.SQL.Add(  '        ISNULL(B.YMVAC_OCCR,0) YMVAC_OCCR, '           );
        CDSet2.SQL.Add(  '        ISNULL(B.YRVAC_OCCR,0) YRVAC_OCCR, '           );
        CDSet2.SQL.Add(  '        ISNULL(B.A_YRV_OCCR,0) A_YRV_OCCR, '           );
        CDSet2.SQL.Add(  '        ISNULL(B.YMVAC_OCCR+B.YRVAC_OCCR+B.A_YRV_OCCR,0) TOTAL_CNT1, ');
        CDSet2.SQL.Add('          ISNULL(B.CMVAC_OCCR,0) CMVAC_OCCR, ');
        CDSet2.SQL.Add('          ISNULL(B.CRVAC_OCCR,0) CRVAC_OCCR, ');
        CDSet2.SQL.Add('          ISNULL(B.C_YRV_OCCR,0) C_YRV_OCCR, ');
        CDSet2.SQL.Add('        ISNULL(B.CMVAC_OCCR + B.CRVAC_OCCR,0) CTOTAL_CNT, ');
        CDSet2.SQL.Add(  '        ISNULL(B.PRVAC_OCCR,0) PRVAC_OCCR, '           );
        CDSet2.SQL.Add(  '        ISNULL(B.YMVAC_USE,0)  YMVAC_USE, '            );
        CDSet2.SQL.Add(  '        ISNULL(B.YRVAC_USE,0)  YRVAC_USE, '            );
        CDSet2.SQL.Add(  '        ISNULL(B.A_YRV_USE,0)  A_YRV_USE, '            );
        CDSet2.SQL.Add(  '        ISNULL(B.YMVAC_USE+B.YRVAC_USE+B.A_YRV_USE,0) TOTAL_CNT2, ');
        CDSet2.SQL.Add(  '        ISNULL(B.YMVAC_PYDY,0) YMVAC_PYDY, '           );
        CDSet2.SQL.Add(  '        ISNULL(B.YRVAC_PYDY,0) YRVAC_PYDY, '           );
        CDSet2.SQL.Add(  '        ISNULL(B.A_YRV_PYDY,0) A_YRV_PYDY, '           );
        CDSet2.SQL.Add(  '        ISNULL(B.YMVAC_PYDY+B.YRVAC_PYDY+B.A_YRV_PYDY,0) TOTAL_CNT3, ');
        CDSet2.SQL.Add('        ISNULL(B.YMVAC_OCCR+B.YRVAC_OCCR+B.A_YRV_OCCR,0) - ISNULL(B.CMVAC_OCCR + B.CRVAC_OCCR,0) TOTAL_CNT5 , ');
        CDSet2.SQL.Add(  '        ISNULL(B.YMVAC_OCCR+B.YRVAC_OCCR+B.A_YRV_OCCR+B.YMVAC_USE+B.YRVAC_USE+B.A_YRV_USE+B.YMVAC_PYDY+B.YRVAC_PYDY+B.A_YRV_PYDY,0) TOTAL_CNT4, ');
        CDSet2.SQL.Add(  '        ISNULL(B.TIME,0) TIME '                        );
        CDSet2.SQL.Add(  ' FROM  GAINSAMT A, '                                   );
        CDSet2.SQL.Add(  ' ( SELECT B.YR, B.ID, B.JOBTYPE_CD JOBTYPE_CD, '       );
        CDSet2.SQL.Add(  '          B.POSRK_CD POSRK_CD, B.DEPT_CD DEPT_CD, '    );
        CDSet2.SQL.Add(  '          B.COST_UNT_CD   COST_UNT_CD, '               );
        CDSet2.SQL.Add(  '          ISNULL(B.YMVAC_OCCR,0)  YMVAC_OCCR, '        );
        CDSet2.SQL.Add(  '          ISNULL(B.YRVAC_OCCR,0)  YRVAC_OCCR, '        );
        CDSet2.SQL.Add(  '          ISNULL(B.A_YRV_OCCR,0)  A_YRV_OCCR, '        );
        CDSet2.SQL.Add(  '          ISNULL(B.CMVAC_OCCR,0)  CMVAC_OCCR, ');
        CDSet2.SQL.Add(  '          ISNULL(B.CRVAC_OCCR,0)  CRVAC_OCCR, ');
        CDSet2.SQL.Add(  '          ISNULL(B.C_YRV_OCCR,0)  C_YRV_OCCR, ');
        CDSet2.SQL.Add(  '          ISNULL(B.PRVAC_OCCR,0)  PRVAC_OCCR, '        );
        CDSet2.SQL.Add(  '          ISNULL(B.YMVAC_USE,0)   YMVAC_USE,  '        );
        CDSet2.SQL.Add(  '          ISNULL(B.YRVAC_USE,0)   YRVAC_USE,  '        );
        CDSet2.SQL.Add(  '          ISNULL(B.A_YRV_USE,0)   A_YRV_USE,  '        );
        CDSet2.SQL.Add(  '          ISNULL(B.YMVAC_PYDY,0)  YMVAC_PYDY, '        );
        CDSet2.SQL.Add(  '          ISNULL(B.YRVAC_PYDY,0)  YRVAC_PYDY, '        );
        CDSet2.SQL.Add(  '          ISNULL(B.A_YRV_PYDY,0)  A_YRV_PYDY, '        );
        CDSet2.SQL.Add(  '          ISNULL(B.TIME,0)        TIME  '              );
        CDSet2.SQL.Add(  '    FROM GAPWKSTT B  '                                 );
        CDSet2.SQL.Add(  '    WHERE B.YR = ''' + se_Year.Text + ''' '            );
        CDSet2.SQL.Add(  ' ) B, '                                                );
        CDSet2.SQL.Add(  ' ( SELECT  C.ID, '                                     );
        CDSet2.SQL.Add(  '           SUBSTRING(C.DTE,5,2)||''/''||SUBSTRING(C.DTE,7,2) DTE, ');
        CDSet2.SQL.Add(  '           C.CLS_CD, A.EDTE,  C.SDTE '                 );
        CDSet2.SQL.Add(  '    FROM GAWRKSDT C , GAWRKSAT A '                     );
        CDSet2.SQL.Add(  '    WHERE C.CLS_CD IN (''01'',''03'',''04'',''05'',''13'',''14'',''15'') ');
        CDSet2.SQL.Add(  '    AND C.DTE LIKE ''' + se_Year.Text + ''' '          );
        CDSet2.SQL.Add(  '    AND C.ID = A.ID '                                  );
        CDSet2.SQL.Add(  '    AND C.CLS_CD = A.CLS_CD '                          );
        CDSet2.SQL.Add(  '    AND C.SDTE = A.SDTE  '                             );
        CDSet2.SQL.Add(  '    AND A.YN = ''Y'' '                                 );
        CDSet2.SQL.Add(  '  ) C, CCDEPART E  '                                   );
        CDSet2.SQL.Add(  ' WHERE B.ID *= A.ID '                                  );
        CDSet2.SQL.Add(  ' AND B.ID   *= C.ID '                                  );
        CDSet2.SQL.Add(  ' AND B.DEPT_CD *= E.DEPT_CD '                           );
        //CDSet2.SQL.Add(  ' AND B.JOBTYPE_CD NOT IN (''61'',''97'') '             );
        CDSet2.SQL.Add(  ' ORDER BY B.ID , C.CLS_CD, C.DTE '                     );
        //Memo1.Text := CDSet2.SQL.Text;
        CDSet2.Open;
      end
      else if rg_2.ItemIndex = 1 then
      begin
        CDSet2.SQL.Clear;
        CDSet2.SQL.Add(' SELECT B.ID ID, A.NM NM, A.IN_DTE IN_DTE, ');
        CDSet2.SQL.Add(  '        B.JOBTYPE_CD JOBTYPE_CD, B.POSRK_CD POSRK_CD, ');
        CDSet2.SQL.Add(  '        B.DEPT_CD DEPT_CD, B.COST_UNT_CD COST_UNT_CD, ');
        CDSet2.SQL.Add(  '        C.DTE DTE, C.CLS_CD CLS_CD, C.SDTE APPDTE, '   );
        CDSet2.SQL.Add(  '        C.EDTE APPEDTE, C.CLS_CD APPCLS_CD, '          );
        CDSet2.SQL.Add(  '        E.SERIALNO  SERIALNO, '                        );
        CDSet2.SQL.Add(  '        ISNULL(B.YMVAC_OCCR,0) YMVAC_OCCR, '           );
        CDSet2.SQL.Add(  '        ISNULL(B.YRVAC_OCCR,0) YRVAC_OCCR, '           );
        CDSet2.SQL.Add(  '        ISNULL(B.A_YRV_OCCR,0) A_YRV_OCCR, '           );
        CDSet2.SQL.Add(  '        ISNULL(B.YMVAC_OCCR+B.YRVAC_OCCR+B.A_YRV_OCCR,0) TOTAL_CNT1, ');
        CDSet2.SQL.Add('          ISNULL(B.CMVAC_OCCR,0) CMVAC_OCCR, ');
        CDSet2.SQL.Add('          ISNULL(B.CRVAC_OCCR,0) CRVAC_OCCR, ');
        CDSet2.SQL.Add('          ISNULL(B.C_YRV_OCCR,0) C_YRV_OCCR, ');
        CDSet2.SQL.Add('        ISNULL(B.CMVAC_OCCR + B.CRVAC_OCCR,0) CTOTAL_CNT, ');
        CDSet2.SQL.Add(  '        ISNULL(B.PRVAC_OCCR,0) PRVAC_OCCR, '           );
        CDSet2.SQL.Add(  '        ISNULL(B.YMVAC_USE,0)  YMVAC_USE, '            );
        CDSet2.SQL.Add(  '        ISNULL(B.YRVAC_USE,0)  YRVAC_USE, '            );
        CDSet2.SQL.Add(  '        ISNULL(B.A_YRV_USE,0)  A_YRV_USE, '            );
        CDSet2.SQL.Add(  '        ISNULL(B.YMVAC_USE+B.YRVAC_USE+B.A_YRV_USE,0) TOTAL_CNT2, ');
        CDSet2.SQL.Add(  '        ISNULL(B.YMVAC_PYDY,0) YMVAC_PYDY, '           );
        CDSet2.SQL.Add(  '        ISNULL(B.YRVAC_PYDY,0) YRVAC_PYDY, '           );
        CDSet2.SQL.Add(  '        ISNULL(B.A_YRV_PYDY,0) A_YRV_PYDY, '           );
        CDSet2.SQL.Add(  '        ISNULL(B.YMVAC_PYDY+B.YRVAC_PYDY+B.A_YRV_PYDY,0) TOTAL_CNT3, ');
        CDSet2.SQL.Add('        ISNULL(B.YMVAC_OCCR+B.YRVAC_OCCR+B.A_YRV_OCCR,0) - ISNULL(B.CMVAC_OCCR + B.CRVAC_OCCR,0) TOTAL_CNT5 , ');
        CDSet2.SQL.Add(  '        ISNULL(B.YMVAC_OCCR+B.YRVAC_OCCR+B.A_YRV_OCCR+B.YMVAC_USE+B.YRVAC_USE+B.A_YRV_USE+B.YMVAC_PYDY+B.YRVAC_PYDY+B.A_YRV_PYDY,0) TOTAL_CNT4, ');
        CDSet2.SQL.Add(  '        ISNULL(B.TIME,0) TIME '                        );
        CDSet2.SQL.Add(  ' FROM  GAINSAMT A, '                                   );
        CDSet2.SQL.Add(  ' ( SELECT B.YR, B.ID, B.JOBTYPE_CD JOBTYPE_CD, '       );
        CDSet2.SQL.Add(  '          B.POSRK_CD POSRK_CD, B.DEPT_CD DEPT_CD, '    );
        CDSet2.SQL.Add(  '          B.COST_UNT_CD   COST_UNT_CD, '               );
        CDSet2.SQL.Add(  '          ISNULL(B.YMVAC_OCCR,0)  YMVAC_OCCR, '        );
        CDSet2.SQL.Add(  '          ISNULL(B.YRVAC_OCCR,0)  YRVAC_OCCR, '        );
        CDSet2.SQL.Add(  '          ISNULL(B.A_YRV_OCCR,0)  A_YRV_OCCR, '        );
        CDSet2.SQL.Add(  '          ISNULL(B.CMVAC_OCCR,0)  CMVAC_OCCR, ');
        CDSet2.SQL.Add(  '          ISNULL(B.CRVAC_OCCR,0)  CRVAC_OCCR, ');
        CDSet2.SQL.Add(  '          ISNULL(B.C_YRV_OCCR,0)  C_YRV_OCCR, ');
        CDSet2.SQL.Add(  '          ISNULL(B.PRVAC_OCCR,0)  PRVAC_OCCR, '        );
        CDSet2.SQL.Add(  '          ISNULL(B.YMVAC_USE,0)   YMVAC_USE,  '        );
        CDSet2.SQL.Add(  '          ISNULL(B.YRVAC_USE,0)   YRVAC_USE,  '        );
        CDSet2.SQL.Add(  '          ISNULL(B.A_YRV_USE,0)   A_YRV_USE,  '        );
        CDSet2.SQL.Add(  '          ISNULL(B.YMVAC_PYDY,0)  YMVAC_PYDY, '        );
        CDSet2.SQL.Add(  '          ISNULL(B.YRVAC_PYDY,0)  YRVAC_PYDY, '        );
        CDSet2.SQL.Add(  '          ISNULL(B.A_YRV_PYDY,0)  A_YRV_PYDY, '        );
        CDSet2.SQL.Add(  '          ISNULL(B.TIME,0)        TIME  '              );
        CDSet2.SQL.Add(  '    FROM GAPWKSTT B  '                                 );
        CDSet2.SQL.Add(  '    WHERE B.YR = ''' + se_Year.Text + ''' '            );
        CDSet2.SQL.Add(  '    AND B.JOBTYPE_CD NOT IN (''61'',''97'') '             );
        CDSet2.SQL.Add(  ' ) B, '                                                );
        CDSet2.SQL.Add(  ' ( SELECT  C.ID, '                                     );
        CDSet2.SQL.Add(  '           SUBSTRING(C.DTE,5,2)||''/''||SUBSTRING(C.DTE,7,2) DTE, ');
        CDSet2.SQL.Add(  '           C.CLS_CD, A.EDTE,  C.SDTE '                 );
        CDSet2.SQL.Add(  '    FROM GAWRKSDT C , GAWRKSAT A '                     );
        CDSet2.SQL.Add(  '    WHERE C.CLS_CD IN (''01'',''03'',''04'',''05'',''13'',''14'',''15'') ');
        CDSet2.SQL.Add(  '    AND C.DTE LIKE ''' + se_Year.Text + ''' '          );
        CDSet2.SQL.Add(  '    AND C.ID = A.ID '                                  );
        CDSet2.SQL.Add(  '    AND C.CLS_CD = A.CLS_CD '                          );
        CDSet2.SQL.Add(  '    AND C.SDTE = A.SDTE  '                             );
        CDSet2.SQL.Add(  '    AND A.YN = ''Y'' '                                 );
        CDSet2.SQL.Add(  '  ) C, CCDEPART E  '                                   );
        CDSet2.SQL.Add(  ' WHERE B.ID *= A.ID '                                  );
        CDSet2.SQL.Add(  ' AND B.ID   *= C.ID '                                  );
        CDSet2.SQL.Add(  ' AND B.DEPT_CD *= E.DEPT_CD '                           );
        CDSet2.SQL.Add(  ' ORDER BY B.ID , C.CLS_CD, C.DTE '                     );
        //Memo1.Text := CDSet2.SQL.Text;
        CDSet2.Open;
      end
      else  if rg_2.ItemIndex = 2 then
      begin
        CDSet2.SQL.Clear;
        CDSet2.SQL.Add(' SELECT B.ID ID, A.NM NM, A.IN_DTE IN_DTE, ');
        CDSet2.SQL.Add(  '        B.JOBTYPE_CD JOBTYPE_CD, B.POSRK_CD POSRK_CD, ');
        CDSet2.SQL.Add(  '        B.DEPT_CD DEPT_CD, B.COST_UNT_CD COST_UNT_CD, ');
        CDSet2.SQL.Add(  '        C.DTE DTE, C.CLS_CD CLS_CD, C.SDTE APPDTE, '   );
        CDSet2.SQL.Add(  '        C.EDTE APPEDTE, C.CLS_CD APPCLS_CD, '          );
        CDSet2.SQL.Add(  '        E.SERIALNO  SERIALNO, '                        );
        CDSet2.SQL.Add(  '        ISNULL(B.YMVAC_OCCR,0) YMVAC_OCCR, '           );
        CDSet2.SQL.Add(  '        ISNULL(B.YRVAC_OCCR,0) YRVAC_OCCR, '           );
        CDSet2.SQL.Add(  '        ISNULL(B.A_YRV_OCCR,0) A_YRV_OCCR, '           );
        CDSet2.SQL.Add(  '        ISNULL(B.YMVAC_OCCR+B.YRVAC_OCCR+B.A_YRV_OCCR,0) TOTAL_CNT1, ');
        CDSet2.SQL.Add('          ISNULL(B.CMVAC_OCCR,0) CMVAC_OCCR, ');
        CDSet2.SQL.Add('          ISNULL(B.CRVAC_OCCR,0) CRVAC_OCCR, ');
        CDSet2.SQL.Add('          ISNULL(B.C_YRV_OCCR,0) C_YRV_OCCR, ');
        CDSet2.SQL.Add('          ISNULL(B.CMVAC_OCCR + B.CRVAC_OCCR,0) CTOTAL_CNT, ');
        CDSet2.SQL.Add(  '        ISNULL(B.PRVAC_OCCR,0) PRVAC_OCCR, '           );
        CDSet2.SQL.Add(  '        ISNULL(B.YMVAC_USE,0)  YMVAC_USE, '            );
        CDSet2.SQL.Add(  '        ISNULL(B.YRVAC_USE,0)  YRVAC_USE, '            );
        CDSet2.SQL.Add(  '        ISNULL(B.A_YRV_USE,0)  A_YRV_USE, '            );
        CDSet2.SQL.Add(  '        ISNULL(B.YMVAC_USE+B.YRVAC_USE+B.A_YRV_USE,0) TOTAL_CNT2, ');
        CDSet2.SQL.Add(  '        ISNULL(B.YMVAC_PYDY,0) YMVAC_PYDY, '           );
        CDSet2.SQL.Add(  '        ISNULL(B.YRVAC_PYDY,0) YRVAC_PYDY, '           );
        CDSet2.SQL.Add(  '        ISNULL(B.A_YRV_PYDY,0) A_YRV_PYDY, '           );
        CDSet2.SQL.Add(  '        ISNULL(B.YMVAC_PYDY+B.YRVAC_PYDY+B.A_YRV_PYDY,0) TOTAL_CNT3, ');
        CDSet2.SQL.Add('        ISNULL(B.YMVAC_OCCR+B.YRVAC_OCCR+B.A_YRV_OCCR,0) - ISNULL(B.CMVAC_OCCR + B.CRVAC_OCCR,0) TOTAL_CNT5 , ');
        CDSet2.SQL.Add(  '        ISNULL(B.YMVAC_OCCR+B.YRVAC_OCCR+B.A_YRV_OCCR+B.YMVAC_USE+B.YRVAC_USE+B.A_YRV_USE+B.YMVAC_PYDY+B.YRVAC_PYDY+B.A_YRV_PYDY,0) TOTAL_CNT4, ');
        CDSet2.SQL.Add(  '        ISNULL(B.TIME,0) TIME '                        );
        CDSet2.SQL.Add(  ' FROM  GAINSAMT A, '                                   );
        CDSet2.SQL.Add(  ' ( SELECT B.YR, B.ID, B.JOBTYPE_CD JOBTYPE_CD, '       );
        CDSet2.SQL.Add(  '          B.POSRK_CD POSRK_CD, B.DEPT_CD DEPT_CD, '    );
        CDSet2.SQL.Add(  '          B.COST_UNT_CD   COST_UNT_CD, '               );
        CDSet2.SQL.Add(  '          ISNULL(B.YMVAC_OCCR,0)  YMVAC_OCCR, '        );
        CDSet2.SQL.Add(  '          ISNULL(B.YRVAC_OCCR,0)  YRVAC_OCCR, '        );
        CDSet2.SQL.Add(  '          ISNULL(B.A_YRV_OCCR,0)  A_YRV_OCCR, '        );
        CDSet2.SQL.Add(  '          ISNULL(B.CMVAC_OCCR,0)  CMVAC_OCCR, ');
        CDSet2.SQL.Add(  '          ISNULL(B.CRVAC_OCCR,0)  CRVAC_OCCR, ');
        CDSet2.SQL.Add(  '          ISNULL(B.C_YRV_OCCR,0)  C_YRV_OCCR, ');
        CDSet2.SQL.Add(  '          ISNULL(B.PRVAC_OCCR,0)  PRVAC_OCCR, '        );
        CDSet2.SQL.Add(  '          ISNULL(B.YMVAC_USE,0)   YMVAC_USE,  '        );
        CDSet2.SQL.Add(  '          ISNULL(B.YRVAC_USE,0)   YRVAC_USE,  '        );
        CDSet2.SQL.Add(  '          ISNULL(B.A_YRV_USE,0)   A_YRV_USE,  '        );
        CDSet2.SQL.Add(  '          ISNULL(B.YMVAC_PYDY,0)  YMVAC_PYDY, '        );
        CDSet2.SQL.Add(  '          ISNULL(B.YRVAC_PYDY,0)  YRVAC_PYDY, '        );
        CDSet2.SQL.Add(  '          ISNULL(B.A_YRV_PYDY,0)  A_YRV_PYDY, '        );
        CDSet2.SQL.Add(  '          ISNULL(B.TIME,0)        TIME  '              );
        CDSet2.SQL.Add(  '    FROM GAPWKSTT B  '                                 );
        CDSet2.SQL.Add(  '    WHERE B.YR = ''' + se_Year.Text + ''' '            );
        CDSet2.SQL.Add(  '     AND B.JOBTYPE_CD = ''97'' '                           );
        CDSet2.SQL.Add(  ' ) B, '                                                );
        CDSet2.SQL.Add(  ' ( SELECT  C.ID, '                                     );
        CDSet2.SQL.Add(  '           SUBSTRING(C.DTE,5,2)||''/''||SUBSTRING(C.DTE,7,2) DTE, ');
        CDSet2.SQL.Add(  '           C.CLS_CD, A.EDTE,  C.SDTE '                 );
        CDSet2.SQL.Add(  '    FROM GAWRKSDT C , GAWRKSAT A '                     );
        CDSet2.SQL.Add(  '    WHERE C.CLS_CD IN (''01'',''03'',''04'',''05'',''13'',''14'',''15'') ');
        CDSet2.SQL.Add(  '    AND C.DTE LIKE ''' + se_Year.Text + ''' '          );
        CDSet2.SQL.Add(  '    AND C.ID = A.ID '                                  );
        CDSet2.SQL.Add(  '    AND C.CLS_CD = A.CLS_CD '                          );
        CDSet2.SQL.Add(  '    AND C.SDTE = A.SDTE  '                             );
        CDSet2.SQL.Add(  '    AND A.YN = ''Y'' '                                 );
        CDSet2.SQL.Add(  '  ) C, CCDEPART E  '                                   );
        CDSet2.SQL.Add(  ' WHERE B.ID *= A.ID '                                  );
        CDSet2.SQL.Add(  ' AND B.ID   *= C.ID '                                  );
        CDSet2.SQL.Add(  ' AND B.DEPT_CD *= E.DEPT_CD '                           );
        CDSet2.SQL.Add(  ' ORDER BY B.ID , C.CLS_CD, C.DTE '                     );
        //Memo1.Text := CDSet2.SQL.Text;
        CDSet2.Open;
      end

      // 단시간
      else
      begin
      //----------------------------------------------------------------------
      // Description	: 년월차 현황을 조회한다. (전체 일반직)
      // Relational Table: GAINSAMT, GAPWKSTT
      //----------------------------------------------------------------------
        CDSet2.SQL.Clear;
        CDSet2.SQL.Add(' SELECT B.ID ID, A.NM NM, A.IN_DTE IN_DTE, ');
        CDSet2.SQL.Add(  '        B.JOBTYPE_CD JOBTYPE_CD, B.POSRK_CD POSRK_CD, ');
        CDSet2.SQL.Add(  '        B.DEPT_CD DEPT_CD, B.COST_UNT_CD COST_UNT_CD, ');
        CDSet2.SQL.Add(  '        C.DTE DTE, C.CLS_CD CLS_CD, C.SDTE APPDTE, '   );
        CDSet2.SQL.Add(  '        C.EDTE APPEDTE, C.CLS_CD APPCLS_CD, '  );
        CDSet2.SQL.Add(  '        E.SERIALNO  SERIALNO, '                );
        CDSet2.SQL.Add(  '        ISNULL(B.YMVAC_OCCR,0) YMVAC_OCCR, '   );
        CDSet2.SQL.Add(  '        ISNULL(B.YRVAC_OCCR,0) YRVAC_OCCR, '   );
        CDSet2.SQL.Add(  '        ISNULL(B.A_YRV_OCCR,0) A_YRV_OCCR, '   );
        CDSet2.SQL.Add(  '        ISNULL(B.YMVAC_OCCR+B.YRVAC_OCCR+B.A_YRV_OCCR,0) TOTAL_CNT1, ');
        CDSet2.SQL.Add(  '        ISNULL(B.CMVAC_OCCR,0) CMVAC_OCCR, ');
        CDSet2.SQL.Add(  '        ISNULL(B.CRVAC_OCCR,0) CRVAC_OCCR, ');
        CDSet2.SQL.Add(  '        ISNULL(B.C_YRV_OCCR,0) C_YRV_OCCR, ');
        CDSet2.SQL.Add('        ISNULL(B.CMVAC_OCCR + B.CRVAC_OCCR,0) CTOTAL_CNT, ');
        CDSet2.SQL.Add(  '        ISNULL(B.PRVAC_OCCR,0) PRVAC_OCCR, '   );
        CDSet2.SQL.Add(  '        ISNULL(B.YMVAC_USE,0)  YMVAC_USE, '    );
        CDSet2.SQL.Add(  '        ISNULL(B.YRVAC_USE,0)  YRVAC_USE, '    );
        CDSet2.SQL.Add(  '        ISNULL(B.A_YRV_USE,0)  A_YRV_USE, '    );
        CDSet2.SQL.Add(  '        ISNULL(B.YMVAC_USE+B.YRVAC_USE+B.A_YRV_USE,0) TOTAL_CNT2, ' );
        CDSet2.SQL.Add(  '        ISNULL(B.YMVAC_PYDY,0) YMVAC_PYDY, '   );
        CDSet2.SQL.Add(  '        ISNULL(B.YRVAC_PYDY,0) YRVAC_PYDY, '   );
        CDSet2.SQL.Add(  '        ISNULL(B.A_YRV_PYDY,0) A_YRV_PYDY, '   );
        CDSet2.SQL.Add(  '        ISNULL(B.YMVAC_PYDY+B.YRVAC_PYDY+B.A_YRV_PYDY,0) TOTAL_CNT3, ');
        CDSet2.SQL.Add('        ISNULL(B.YMVAC_OCCR+B.YRVAC_OCCR+B.A_YRV_OCCR,0) - ISNULL(B.CMVAC_OCCR + B.YRVAC_OCCR,0) TOTAL_CNT5 , ');
        CDSet2.SQL.Add(  '        ISNULL(B.YMVAC_OCCR+B.YRVAC_OCCR+B.A_YRV_OCCR+B.YMVAC_USE+B.YRVAC_USE+B.A_YRV_USE+B.YMVAC_PYDY+B.YRVAC_PYDY+B.A_YRV_PYDY,0) TOTAL_CNT4, ');
        CDSet2.SQL.Add(  '        ISNULL(B.TIME,0) TIME '                        );
        CDSet2.SQL.Add(  ' FROM  GAINSAMT A, '                                   );
        CDSet2.SQL.Add(  ' ( SELECT B.YR, B.ID, B.JOBTYPE_CD JOBTYPE_CD, '       );
        CDSet2.SQL.Add(  '          B.POSRK_CD POSRK_CD, B.DEPT_CD DEPT_CD, '    );
        CDSet2.SQL.Add(  '          B.COST_UNT_CD   COST_UNT_CD, '               );
        CDSet2.SQL.Add(  '          ISNULL(B.YMVAC_OCCR,0)  YMVAC_OCCR, '        );
        CDSet2.SQL.Add(  '          ISNULL(B.YRVAC_OCCR,0)  YRVAC_OCCR, '        );
        CDSet2.SQL.Add(  '          ISNULL(B.A_YRV_OCCR,0)  A_YRV_OCCR, '        );
        CDSet2.SQL.Add(  '          ISNULL(B.CMVAC_OCCR,0) CMVAC_OCCR, ');
        CDSet2.SQL.Add(  '          ISNULL(B.CRVAC_OCCR,0) CRVAC_OCCR, ');
        CDSet2.SQL.Add(  '          ISNULL(B.C_YRV_OCCR,0) C_YRV_OCCR, ');
        CDSet2.SQL.Add(  '          ISNULL(B.PRVAC_OCCR,0)  PRVAC_OCCR, '        );
        CDSet2.SQL.Add(  '          ISNULL(B.YMVAC_USE,0)   YMVAC_USE,  '        );
        CDSet2.SQL.Add(  '          ISNULL(B.YRVAC_USE,0)   YRVAC_USE,  '        );
        CDSet2.SQL.Add(  '          ISNULL(B.A_YRV_USE,0)   A_YRV_USE,  '        );
        CDSet2.SQL.Add(  '          ISNULL(B.YMVAC_PYDY,0)  YMVAC_PYDY, '        );
        CDSet2.SQL.Add(  '          ISNULL(B.YRVAC_PYDY,0)  YRVAC_PYDY, '        );
        CDSet2.SQL.Add(  '          ISNULL(B.A_YRV_PYDY,0)  A_YRV_PYDY, '        );
        CDSet2.SQL.Add(  '          ISNULL(B.TIME,0)        TIME  '              );
        CDSet2.SQL.Add(  '    FROM GAPWKSTT B  '                                 );
        CDSet2.SQL.Add(  '    WHERE B.YR = ''' + se_Year.Text + ''' '            );
        CDSet2.SQL.Add(  '    AND B.JOBTYPE_CD = ''61'' '                           );
        CDSet2.SQL.Add(  ' ) B, '                                                );
        CDSet2.SQL.Add(  ' ( SELECT  C.ID, '                                     );
        CDSet2.SQL.Add(  '           SUBSTRING(C.DTE,5,2)||''/''||SUBSTRING(C.DTE,7,2) DTE, ' );
        CDSet2.SQL.Add(  '           C.CLS_CD, A.EDTE,  C.SDTE '                              );
        CDSet2.SQL.Add(  '    FROM GAWRKSDT C , GAWRKSAT A '                                  );
        CDSet2.SQL.Add(  '    WHERE C.CLS_CD IN (''01'',''03'',''04'',''05'',''13'',''14'',''15'') '  );
        CDSet2.SQL.Add(  '    AND C.DTE LIKE ''' + se_Year.Text + ''' '          );
        CDSet2.SQL.Add(  '    AND C.ID = A.ID '                                  );
        CDSet2.SQL.Add(  '    AND C.CLS_CD = A.CLS_CD '                          );
        CDSet2.SQL.Add(  '    AND C.SDTE = A.SDTE  '                             );
        CDSet2.SQL.Add(  '    AND A.YN = ''Y'' '                                 );
        CDSet2.SQL.Add(  '  ) C, CCDEPART E  '                                   );
        CDSet2.SQL.Add(  ' WHERE B.ID *= A.ID '                                  );
        CDSet2.SQL.Add(  ' AND B.ID   *= C.ID '                                  );
        CDSet2.SQL.Add(  ' AND B.DEPT_CD *= E.DEPT_CD '                           );
        CDSet2.SQL.Add(  ' ORDER BY B.ID , C.CLS_CD, C.DTE '                     );
        //Memo1.Text := CDSet2.SQL.Text;
        CDSet2.Open;
      end;
    end
    // 개인별
    else if (rg_1.ItemIndex = 2) then
    begin
      if CDSetnm_1.IsEmpty then
      begin
        ShowMessage('출력할 대상이 없습니다 !');
        Exit;
      end;

      //----------------------------------------------------------------------
      // Description	: 년월차 현황을 조회한다. (개인별)
      // Relational Table: GAINSAMT, GAPWKSTT
      //----------------------------------------------------------------------
      sString := '';
      With CDSetnm_1 do
      begin
        First;
        while not Eof do
        begin
          sString := sString+''''+FieldByName('ID').AsString+''''+',';
          Next;
        end;

        sString := Copy(sString,1,Length(sString)-1);
        //sString := 'ID in ('+sString+')'
      end;

      CDSet2.SQL.Clear;
      sString2  := ' SELECT B.ID ID, A.NM NM, A.IN_DTE IN_DTE, '
                        +'        B.JOBTYPE_CD JOBTYPE_CD, B.POSRK_CD POSRK_CD, '
                        +'        B.DEPT_CD DEPT_CD, B.COST_UNT_CD COST_UNT_CD, '
                        +'        C.DTE DTE, C.CLS_CD CLS_CD, C.SDTE APPDTE, '
                        +'        C.EDTE APPEDTE, C.CLS_CD APPCLS_CD, '
                        +'        E.SERIALNO  SERIALNO, '
                        +'        ISNULL(B.YMVAC_OCCR,0) YMVAC_OCCR, '
                        +'        ISNULL(B.YRVAC_OCCR,0) YRVAC_OCCR, '
                        +'        ISNULL(B.A_YRV_OCCR,0) A_YRV_OCCR, '
                        +'        ISNULL(B.YMVAC_OCCR+B.YRVAC_OCCR+B.A_YRV_OCCR,0) TOTAL_CNT1, '
                        +'        ISNULL(B.CMVAC_OCCR,0) CMVAC_OCCR, '
                        +'        ISNULL(B.CRVAC_OCCR,0) CRVAC_OCCR, '
                        +'        ISNULL(B.C_YRV_OCCR,0) C_YRV_OCCR, '
                        +'        ISNULL(B.CMVAC_OCCR+B.CRVAC_OCCR,0) TOTAL_CNT1, '
                        +'        ISNULL(B.PRVAC_OCCR,0) PRVAC_OCCR, '
                        +'        ISNULL(B.YMVAC_USE,0)  YMVAC_USE, '
                        +'        ISNULL(B.YRVAC_USE,0)  YRVAC_USE, '
                        +'        ISNULL(B.A_YRV_USE,0)  A_YRV_USE, '
                        +'        ISNULL(B.YMVAC_USE+B.YRVAC_USE+B.A_YRV_USE,0) TOTAL_CNT2, '
                        +'        ISNULL(B.YMVAC_PYDY,0) YMVAC_PYDY, '
                        +'        ISNULL(B.YRVAC_PYDY,0) YRVAC_PYDY, '
                        +'        ISNULL(B.A_YRV_PYDY,0) A_YRV_PYDY, '
                        +'        ISNULL(B.YMVAC_PYDY+B.YRVAC_PYDY+B.A_YRV_PYDY,0) TOTAL_CNT3, '
                        +'        ISNULL(B.YMVAC_OCCR+B.YRVAC_OCCR+B.A_YRV_OCCR,0) - ISNULL(B.CMVAC_OCCR+B.CRVAC_OCCR,0) TOTAL_CNT5 , '
                        +'        ISNULL(B.YMVAC_OCCR+B.YRVAC_OCCR+B.A_YRV_OCCR+B.YMVAC_USE+B.YRVAC_USE+B.A_YRV_USE+B.YMVAC_PYDY+B.YRVAC_PYDY+B.A_YRV_PYDY,0) TOTAL_CNT4, '
                        +'        ISNULL(B.TIME,0) TIME '
                        +' FROM  GAINSAMT A, '
                        +' ( SELECT B.YR, B.ID, B.JOBTYPE_CD JOBTYPE_CD, '
                        +'          B.POSRK_CD POSRK_CD, B.DEPT_CD DEPT_CD, '
                        +'          B.COST_UNT_CD   COST_UNT_CD, '
                        +'          ISNULL(B.YMVAC_OCCR,0)  YMVAC_OCCR, '
                        +'          ISNULL(B.YRVAC_OCCR,0)  YRVAC_OCCR, '
                        +'          ISNULL(B.A_YRV_OCCR,0)  A_YRV_OCCR, '
                        +'          ISNULL(B.CMVAC_OCCR,0)  CMVAC_OCCR, '
                        +'          ISNULL(B.CRVAC_OCCR,0)  CRVAC_OCCR, '
                        +'          ISNULL(B.C_YRV_OCCR,0)  C_YRV_OCCR, '
                        +'          ISNULL(B.PRVAC_OCCR,0)  PRVAC_OCCR, '
                        +'          ISNULL(B.YMVAC_USE,0)   YMVAC_USE,  '
                        +'          ISNULL(B.YRVAC_USE,0)   YRVAC_USE,  '
                        +'          ISNULL(B.A_YRV_USE,0)   A_YRV_USE,  '
                        +'          ISNULL(B.YMVAC_PYDY,0)  YMVAC_PYDY, '
                        +'          ISNULL(B.YRVAC_PYDY,0)  YRVAC_PYDY, '
                        +'          ISNULL(B.A_YRV_PYDY,0)  A_YRV_PYDY, '
                        +'          ISNULL(B.TIME,0)        TIME  '
                        +'    FROM GAPWKSTT B  '
                        +'    WHERE B.YR = ''' + se_Year.Text + ''' '
                        +'    AND B.ID IN ( ' + sString + ')'
                       // +'    AND B.JOBTYPE_CD <> ''61'' '
                        +' ) B, '
                        +' ( SELECT  C.ID, '
                        +'           SUBSTRING(C.DTE,5,2)||''/''||SUBSTRING(C.DTE,7,2) DTE, '
                        +'           C.CLS_CD, A.EDTE,  C.SDTE '
                        +'    FROM GAWRKSDT C , GAWRKSAT A '
                        +'    WHERE C.CLS_CD IN (''01'',''03'',''04'',''05'',''13'',''14'',''15'') '
                        +'    AND C.DTE LIKE ''' + se_Year.Text + '''  '
                        +'    AND C.ID = A.ID '
                        +'    AND C.CLS_CD = A.CLS_CD '
                        +'    AND C.SDTE = A.SDTE  '
                        +'    AND A.YN = ''Y'' '
                        +'    AND C.ID IN ( ' + sString + ')' 
                        +'  ) C, CCDEPART E  '
                        +' WHERE B.ID *= A.ID '
                        +' AND B.ID   *= C.ID '
                        +' AND B.DEPT_CD *= E.DEPT_CD '
                        +' ORDER BY B.ID , C.CLS_CD, C.DTE ';

      if Index_String <> '' then
        sString2 := sString2 + ' ORDER BY ' + Index_String;

      CDSet2.SQL.Text := sString2;
      CDSet2.Open;
    end;

    if CDSet2.IsEmpty then
    begin
      pl_Wait.Visible := False;
      Screen.Cursor := crDefault;
      ShowMessage('자료가 없습니다.');
      Exit;
    end;

    //stgrid1.RowCount := CDSet2.RecordCount+1;
    cnt := 2;
    sString := '';
    cmp_ID := '';
    stgrid1.RowCount := 3;
    cnt1 := 0;
    While not CDSet2.Eof do
    begin
      With stgrid1 do
      begin
        if cmp_ID <> CDSet2.FieldByName('ID').AsString then
        begin
          cmp_ID := CDSet2.FieldByName('ID').AsString;

          Cells[0,cnt] := IntToStr(cnt - 1);
          Cells[1,cnt] := CDSet2.FieldByName('ID').AsString;
          Cells[2,cnt] := CDSet2.FieldByName('NM').AsString;
          Cells[3,cnt] := insertBar(CDSet2.FieldByName('IN_DTE').AsString);
          Cells[4,cnt] := CDSet2.FieldByName('Lu_DEPT_CD').AsString;

          // 발생
          Cells[5,cnt] := CDSet2YMVAC_OCCR.AsString;
          Cells[6,cnt] := CDSet2YRVAC_OCCR.AsString;
          Cells[7,cnt] := CDSet2A_YRV_OCCR.AsString;
          Cells[8,cnt] := CDSet2TOTAL_CNT1.AsString;
          // 변경
          Cells[ 9,cnt] := CDSet2CMVAC_OCCR.AsString;
          Cells[10,cnt] := CDSet2CRVAC_OCCR.AsString;
          Cells[11,cnt] := CDSet2C_YRV_OCCR.AsString;
          //사용
          Cells[12,cnt] := CDSet2YMVAC_USE.AsString;
          Cells[13,cnt] := CDSet2YRVAC_USE.AsString;
          Cells[14,cnt] := CDSet2A_YRV_USE.AsString;
          Cells[15,cnt] := CDSet2TOTAL_CNT2.AsString;
          //지급
          Cells[16,cnt] := CDSet2YMVAC_PYDY.AsString;
          Cells[17,cnt] := CDSet2YRVAC_PYDY.AsString;
          Cells[18,cnt] := CDSet2A_YRV_PYDY.AsString;
          Cells[19,cnt] := CDSet2TOTAL_CNT3.AsString;
          Cells[20,cnt] := CDSet2TOTAL_CNT5.AsString;

          //총계
          Cells[21,cnt] := CDSet2TOTAL_CNT4.AsString;
          //포상월차
          Cells[22,cnt] := CDSet2PRVAC_OCCR.AsString;
          //단시간
          Cells[23,cnt] := CDSet2TIME.AsString;

          //직종,직급
          Cells[24,cnt] := CDSet2JOBTYPE_CD.AsString;
          Cells[25,cnt] := CDSet2POSRK_CD.AsString;

          if (sCLS = '13') or (sCLS = '14') or (sCLS = '15') then
          begin
            sString := sString+sDTE;
          end
          else
          begin
            sString := Copy(sString,1,Length(sString)-2);
            sString1 := Copy(sString1,1,Length(sString1)-2);
          end;

          if (Length(sString) > 0) and (Length(sString1) > 0) then
          begin
            sString := sString+','+sString+'('+IntToStr(cnt1)+')';
          end
          else if (Length(sString) > 0) and (Length(sString1) = 0) then
          begin
            sString := sString+'('+IntToStr(cnt1)+')';
          end
          else if (Length(sString) = 0) and (Length(sString1) > 0) then
          begin
            sString := sString1+'('+IntToStr(cnt1)+')';
          end
          else if (Length(sString) = 0) and (Length(sString1) = 0) then
          begin
            sString := '';
          end;

          if cnt <> 1 then
            Cells[23,cnt - 1] := sString;
          Inc(cnt);

          cnt1 := 0;
          ltbx1.Clear;
          ltbx2.Clear;
          sString := '';
          sString1 := '';
          sCls := '';
          sDTE := '';
          sAPP_CLS := '';
          sAPP_DTE := '';
          sAPP_EDTE := '';
          stgrid1.RowCount := stgrid1.RowCount+1;
        end;

        if (Length(CDSet2.FieldByName('CLS_CD').AsString) > 0)  and
           (sCls <> CDSet2.FieldByName('CLS_CD').AsString) then
        begin
          sAPP_DTE := '';
          {if (sCLS = '13') or (sCLS = '14') or (sCLS = '15') then
          begin
            sCLS := CDSet2.FieldByName('CLS_CD').AsString;

            if ltbx2.Items.IndexOf(CDSet2.FieldByName('CLS_CD').AsString) < 0 then
            begin
              if Length(sString) > 0 then
              begin
                sString := sString+sDTE+'('+IntToStr(cnt1)+')'+CDSet2.FieldByName('Lu_CLS_CD').AsString+':';
                cnt1 := 0;
              end
              else
                sString := sString+CDSet2.FieldByName('Lu_CLS_CD').AsString+':';
            end;
          end
          else
          }
          begin
            sCLS := CDSet2.FieldByName('CLS_CD').AsString;

            if ltbx2.Items.IndexOf(CDSet2.FieldByName('CLS_CD').AsString) < 0 then
            begin
              if Length(sString) > 0 then
              begin
                sString := sString+'('+IntToStr(cnt1)+')'+CDSet2.FieldByName('Lu_CLS_CD').AsString+':';
                cnt1 := 0;
              end
              else
                sString := sString+CDSet2.FieldByName('Lu_CLS_CD').AsString+':';
            end;
          end;
        end;

        if ltbx2.Items.IndexOf(CDSet2.FieldByName('CLS_CD').AsString) < 0 then
        begin
          ltbx2.Items.Add(CDSet2.FieldByName('CLS_CD').AsString);
        end;

        if (sCLS = '13') or (sCLS = '14') or (sCLS = '15') then
        begin
        {
          if sAPP_DTE <> CDSet2.FieldByName('APPDTE').AsString then
          begin
            if Length(sString) > 0 then
            begin
              sString := sString+'('+IntToStr(cnt1)+')'+CDSet2.FieldByName('Lu_CLS_CD').AsString+':';
              cnt1 := 0;
            end
            else
              sString := sString+CDSet2.FieldByName('Lu_CLS_CD').AsString+':';
          end;
        }
          if sAPP_DTE <> CDSet2.FieldByName('APPDTE').AsString then
          //if cnt1 = 0 then
          begin
            if Length(sAPP_DTE) > 0 then
            begin
              sString := sString+sDte+'('+IntToStr(cnt1)+')'+','+CDSet2.FieldByName('DTE').AsString+'~';
            end
            else
            begin
              sString := sString+CDSet2.FieldByName('DTE').AsString+'~';
            end;

            cnt1 := 0;
            sAPP_DTE := CDSet2.FieldByName('APPDTE').AsString;
          end;
          sDTE := CDSet2.FieldByName('DTE').AsString;
          inc(cnt1);
        end
        else
        begin
          if sDTE <> CDSet2.FieldByName('DTE').AsString then
          begin
            inc(cnt1);

            if Length(CDSet2.FieldByName('DTE').AsString) > 0 then
              sString := sString+CDSet2.FieldByName('DTE').AsString+', ';
            sDTE := CDSet2.FieldByName('DTE').AsString;
          end;
        end;
      end;

      CDSet2.Next;
    end;

    if (sCLS = '13') or (sCLS = '14') or (sCLS = '15') then
    begin
      sString := sString+sDTE;
    end
    else
    begin
      sString := Copy(sString,1,Length(sString)-2);
      sString1 := Copy(sString1,1,Length(sString1)-2);
    end;

    if (Length(sString) > 0) and (Length(sString1) > 0) then
    begin
      sString := sString+','+sString1+'('+IntToStr(cnt1)+')';
    end
    else if (Length(sString) > 0) and (Length(sString1) = 0) then
    begin
      sString := sString+'('+IntToStr(cnt1)+')';
    end
    else if (Length(sString) = 0) and (Length(sString1) > 0) then
    begin
      sString := sString1+'('+IntToStr(cnt1)+')';
    end
    else if (Length(sString) = 0) and (Length(sString1) = 0) then
    begin
      sString := '';
    end;

    stgrid1.Cells[23,cnt-1] := sString;

    if stgrid1.RowCount > 1 then
      stgrid1.RowCount := stgrid1.RowCount-1;

  For cnt1 := 0 to stgrid1.ColCount - 1 do
  begin
    if cnt1 <= 21 then
      AutoSizeGridColumnSync(stgrid1,cnt1)
    else
      stgrid1.ColWidths[cnt1] := 0;
  end;
  finally
    pl_Wait.Visible := False;
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA5900S.CDSet2CalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('Ca_NO').Value := DataSet.RecNo;
end;

procedure TGA5900S.bbt_Preview4Click(Sender: TObject);
var
  strGA8310R : String;
begin
  if (CDSet2.IsEmpty) then
  begin
     ShowMessage('데이터가 존재하지 않습니다.' + #13
               + '데이터를 조회하신후 인쇄버튼을 누르세요!');
     Exit;
  end;

  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    GA8310R := TGA8310R.create(Application);
    GA8310R.QRLabel9.Caption := '근태년도 : '+se_Year.Text+'년';
    GA8310R.QRLabelDate.Caption := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value
                        + '년 ' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value
                        + '월 ' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value
                        + '일';

    //조회조건을 찍는다.
    strGA8310R := '조회조건 : ';
    if (rg_1.ItemIndex = 0 ) then
      strGA8310R := strGA8310R + '전체'
    else
      strGA8310R := strGA8310R +  cb_deptcd.ColumnItems[cb_deptcd.ItemIndex,0] ;

    if rg_2.ItemIndex = 0 then
      strGA8310R := strGA8310R + ' 일반직'
    else
      strGA8310R := strGA8310R + ' 단시간';

    GA8310R.qrl_Condition.Caption := strGA8310R ;

    {출력순서를 레포트에 보여주는 부분}
    GA8310R.qrlb_Sequence.Caption := pn_Seq1.Caption+'  '
                                     +pn_Seq2.Caption+'  '
                                     +pn_Seq3.Caption+'  '
                                     +pn_Seq4.Caption;

    if rg_2.ItemIndex = 0 then
    begin
      GA8310R.QRLabel49.Enabled := False;
      GA8310R.QRLabel61.Enabled := False;
      GA8310R.QRShape13.Enabled := False;
      GA8310R.QRShape1.Enabled := False;
    end;

    if not CheckBox1.Checked then
    begin
      GA8310R.QRLabel62.Enabled := False;
      GA8310R.QRLabel60.Enabled := False;
      GA8310R.QRLabel56.Enabled := False;
      GA8310R.QRShape13.Enabled := False;
    end;

    Screen.Cursor := crDefault;
    GA8310R.QuickRep1.Preview;

    GA8310R.Close;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA5900S.ed_NAMEKeyPress(Sender: TObject; var Key: Char);
begin
  if (Key = #13) and (Length(ed_ID.Text) > 0) then
  begin
    Screen.Cursor := crSqlWait;

    CDSetnm.SQL.Clear;
    CDSetnm.SQL.Text := 'SELECT * FROM GAINSAMT WHERE ID = ''' + Trim(ed_ID.Text) + ''' ';
    CDSetnm.Open;

    if CDSetnm.IsEmpty then
    begin
      Screen.Cursor := crDefault;
      ShowMessage('인사정보에 등록되지 않은 사원입니다 !');
      ed_ID.SetFocus;
      Exit;
    end;

    if CDSetnm.FieldByName('ID').AsString = 'BOH' then
    begin
      Screen.Cursor := crDefault;
      ShowMessage('소속이 보라매병원입니다 !');
      ed_ID.SetFocus;
      Exit;
    end;

    bbt_inputClick(Sender);
    Screen.Cursor := crDefault;
  end;

end;

procedure TGA5900S.bbt_inputClick(Sender: TObject);
begin
   if CDSetReport.Locate('ID', CDSetnm.FieldByName('ID').Value, []) then
   begin
     MessageDlg('이미 추가된 인원입니다. !', mtWarning, [mbOk], 0);
     Exit;
   end;

   //먼저 빈 레코드를 하나 추가한다.
   CDSetReport.Append;
   //대상자Grid에 없는 정보는 기본정보에서 대입한다.
   CDSetReport.FieldByName('ID').Value         := CDSetnm.FieldByName('ID').Value;
   CDSetReport.FieldByName('NM').Value         := CDSetnm.FieldByName('NM').Value;
   CDSetReport.FieldByName('SSN').Value        := CDSetnm.FieldByName('SSN').Value;
   CDSetReport.FieldByName('IN_DTE').Value     := CDSetnm.FieldByName('IN_DTE').Value ;
   CDSetReport.FieldByName('RET_DTE').Value    := CDSetnm.FieldByName('RET_DTE').Value;
   CDSetReport.FieldByName('DEPT_CD').Value    := CDSetnm.FieldByName('DEPT_CD').Value;
   CDSetReport.FieldByName('JOBTYPE_CD').Value := CDSetnm.FieldByName('JOBTYPE_CD').Value ;
   CDSetReport.Post;

   ed_ID.Clear;
   ed_NAME.SetFocus;
end;

procedure TGA5900S.bbt_deleteClick(Sender: TObject);
begin
  if CDSetReport.IsEmpty then
  begin
    ShowMessage('삭제할 내용이 없습니다 !');
    Exit;
  end;

  CDSetReport.Delete;
end;

procedure TGA5900S.BitBtn3Click(Sender: TObject);
var
  rv      : Double;
  cnt     : Integer;
  f       : Double;
  chki    : Double;
  sString : String;
  wRc     : Integer;
begin
  if CDSetReport.IsEmpty then
  begin
    ShowMessage('처리할 내용이 없습니다 !');
    Exit;
  end;

  if MessageDlg(se_Year1.Text+'년도에 해당하는 '+IntToStr(CDSetReport.RecordCount)+' 명(인원)의 년월차 작업을 하시겠습니까 ?',
     mtConfirmation,[mbYes,mbNo],0) = mrNo then
     Exit;

  try
    Screen.Cursor := crHourGlass;

    pl_Wait.Visible := True;
    Label17.Caption := '연월차 개인별처리중입니다.';
    CDSet3.Active := False;
    CDSet1.Active := False;

    Application.ProcessMessages;

    Prc_Clear_Var;

    CDSetReport.First;
    while not CDSetReport.Eof do
    begin

      del_man_year(CDSetReport.FieldByName('ID').AsString);

      if year_month_man_compute(CDSetReport.FieldByName('ID').AsString) = 1 then
      begin
        w_id	 	      := tmp_INSA_1.FieldByName('ID').AsString;
        w_in_dte	    := tmp_INSA_1.FieldByName('IN_DTE').AsString;
        w_ret_dte	    := tmp_INSA_1.FieldByName('RET_DTE').AsString;
        w_jobtype_cd  := tmp_INSA_1.FieldByName('JOBTYPE_CD').AsString;
        w_posrk_cd	  := tmp_INSA_1.FieldByName('POSRK_CD').AsString;
        w_dept_cd	    := tmp_INSA_1.FieldByName('DEPT_CD').AsString;
        w_cost_unt_cd := tmp_INSA_1.FieldByName('COST_UNT_CD').AsString;
        w_ptm_wktm	  := tmp_INSA_1.FieldByName('PTM_WKTM').AsInteger;
        w_ymvac_use   := tmp_INSA_1.FieldByName('YMVAC_USE').AsFloat;
        w_yrvac_use   := tmp_INSA_1.FieldByName('YRVAC_USE').AsFloat;
        w_work_term   := tmp_INSA_1.FieldByName('WORK_TERM').AsInteger;
        w_sysyyyy	    := tmp_INSA_1.FieldByName('YYYY').AsString;

        dte_sum1 := 0;
        dte_sum2 := 0;
        if tmp_INSA_1.FieldByName('DTE01').AsInteger > 0 then dte_sum1 := dte_sum1 + 1;
        if tmp_INSA_1.FieldByName('DTE02').AsInteger > 0 then dte_sum1 := dte_sum1 + 1;
        if tmp_INSA_1.FieldByName('DTE03').AsInteger > 0 then dte_sum1 := dte_sum1 + 1;
        if tmp_INSA_1.FieldByName('DTE04').AsInteger > 0 then dte_sum1 := dte_sum1 + 1;
        if tmp_INSA_1.FieldByName('DTE05').AsInteger > 0 then dte_sum1 := dte_sum1 + 1;
        if tmp_INSA_1.FieldByName('DTE06').AsInteger > 0 then dte_sum1 := dte_sum1 + 1;

        if tmp_INSA_1.FieldByName('DTE07').AsInteger > 0 then dte_sum2 := dte_sum2 + 1;
        if tmp_INSA_1.FieldByName('DTE08').AsInteger > 0 then dte_sum2 := dte_sum2 + 1;
        if tmp_INSA_1.FieldByName('DTE09').AsInteger > 0 then dte_sum2 := dte_sum2 + 1;
        if tmp_INSA_1.FieldByName('DTE10').AsInteger > 0 then dte_sum2 := dte_sum2 + 1;
        if tmp_INSA_1.FieldByName('DTE11').AsInteger > 0 then dte_sum2 := dte_sum2 + 1;
        if tmp_INSA_1.FieldByName('DTE12').AsInteger > 0 then dte_sum2 := dte_sum2 + 1;


        dte_sum1_1 := tmp_INSA_1.FieldByName('DTE01').AsInteger  +
                      tmp_INSA_1.FieldByName('DTE02').AsInteger  +
                      tmp_INSA_1.FieldByName('DTE03').AsInteger  +
                      tmp_INSA_1.FieldByName('DTE04').AsInteger  +
                      tmp_INSA_1.FieldByName('DTE05').AsInteger  +
                      tmp_INSA_1.FieldByName('DTE06').AsInteger  ;

        dte_sum2_1 := tmp_INSA_1.FieldByName('DTE07').AsInteger  +
                      tmp_INSA_1.FieldByName('DTE08').AsInteger  +
                      tmp_INSA_1.FieldByName('DTE09').AsInteger  +
                      tmp_INSA_1.FieldByName('DTE10').AsInteger  +
                      tmp_INSA_1.FieldByName('DTE11').AsInteger  +
                      tmp_INSA_1.FieldByName('DTE12').AsInteger;
      end;

     	if ( dte_sum1 = 0 ) then
	    begin
   		  if (Copy(w_in_dte, 1,4) = se_Year1.Text) then   // 올해입사자면
		      fn_get_ymvac_occr11                  // 발생월차연차누진차를 구한다.
    		else
					fn_get_ymvac_occr22_1;                 // 발생연월차를 구한다
      end
      else
      begin
    		if (Copy(w_in_dte, 1,4) = se_Year1.Text) then   // 올해입사자면 */
          fn_get_ymvac_occr11                  // 발생연월차를 구한다
          //fn_get_ymvac_occr1
       	else
        begin
        	fn_get_ymvac_occr2;                  // 발생월차를 구한다
        	fn_get_use_day2;                     // 발생연차를 구한다
        end;
      end;


      if (Copy(w_in_dte, 1,4) <> se_Year1.Text) then   // 올해입사자면
      begin
          if ( dte_sum2 = 0 ) then
              fn_get_ymvac_occr22_2                         // 발생연월차를 구한다
          else
          begin
              fn_get_ymvac_occr2_2;                           // 발생월차를 구한다
              fn_get_use_day2_2;                              // 발생연차를 구한다
          end;
      end;

      //year_month_compute_2(w_id);

      fn_Chang_Get_ymvac_occr;

      w_ymvac_pydy := w_ymvac_occr - w_ymvac_use;
      w_yrvac_pydy := w_yrvac_occr - w_yrvac_use;
      w_a_yrv_pydy := w_a_yrv_occr;

	    // 지급월차가 0보다 작으면 */
    	if (w_ymvac_pydy < 0 ) then
    	begin
    	  w_yrvac_pydy := w_yrvac_pydy + w_ymvac_pydy;
    	  w_ymvac_pydy := 0;
    	end;

    	// 지급년차가 0보다 작으면 */
    	if ( w_yrvac_pydy < 0 ) then
    	begin
    	  w_a_yrv_pydy := w_a_yrv_pydy + w_yrvac_pydy;
    	  w_yrvac_pydy := 0;
    	end;

    	// 발생누진차가 0보다 작으면 */
    	if ( w_a_yrv_occr < 0 ) then
    	  w_a_yrv_pydy := 0;

    	w_time := 0;
    	if (w_jobtype_cd = '61') then
    	begin
    	  if (w_ptm_wktm <= 60) then    //*단시간근로자 계약시간 60 시간 이하 skip */
    	    continue
    	  else
    	  begin
    	    f := (w_ptm_wktm / 184.0) * (w_ymvac_pydy + w_yrvac_pydy + w_a_yrv_pydy) * 8;

    	    chki := f;

    	    if (chki < f) then
    	      w_time := chki+1
    	    else
    	      w_time := chki;
        end;
      end;

(*
    	if ( (w_ymvac_occr <> 0) Or (w_ymvac_occr <> 0) Or (w_yrvac_occr <> 0) Or
	         (w_a_yrv_occr <> 0) Or (w_ymvac_use <> 0) Or (w_yrvac_use <> 0) Or
	         (w_a_yrv_use <> 0) Or (w_ymvac_pydy <> 0) Or (w_yrvac_pydy <> 0) Or
	         (w_a_yrv_pydy <> 0) )  then
      begin
*)
        Try
          tmp_INSERT.SQL.Clear;
          tmp_INSERT.SQL.Clear;
          tmp_INSERT.SQL.Add( 'INSERT INTO GAPWKSTT( ');
          tmp_INSERT.SQL.Add( '        ID	    ,      ');
          tmp_INSERT.SQL.Add( '        YR	    ,      ');
          tmp_INSERT.SQL.Add( '        YMVAC_OCCR,   ');
          tmp_INSERT.SQL.Add( '        YRVAC_OCCR,   ');
          tmp_INSERT.SQL.Add( '        A_YRV_OCCR,   ');

          tmp_INSERT.SQL.Add( '        CMVAC_OCCR,   ');
          tmp_INSERT.SQL.Add( '        CRVAC_OCCR,   ');
          tmp_INSERT.SQL.Add( '        C_YRV_OCCR,   ');

          tmp_INSERT.SQL.Add( '        YMVAC_USE,    ');
          tmp_INSERT.SQL.Add( '        YRVAC_USE	,  ');
          tmp_INSERT.SQL.Add( '        A_YRV_USE,    ');
          tmp_INSERT.SQL.Add( '        YMVAC_PYDY,   ');
          tmp_INSERT.SQL.Add( '        YRVAC_PYDY,   ');
          tmp_INSERT.SQL.Add( '        A_YRV_PYDY,   ');
          tmp_INSERT.SQL.Add( '        EDIT_DTE,     ');
          tmp_INSERT.SQL.Add( '        EDIT_ID,      ');
          tmp_INSERT.SQL.Add( '        JOBTYPE_CD,   ');
          tmp_INSERT.SQL.Add( '        POSRK_CD,     ');
          tmp_INSERT.SQL.Add( '        DEPT_CD,      ');
          tmp_INSERT.SQL.Add( '        COST_UNT_CD,  ');
          tmp_INSERT.SQL.Add( '        TIME )        ');
          tmp_INSERT.SQL.Add( ' VALUES( '             );
          tmp_INSERT.SQL.Add( '  LTRIM(RTRIM(''' + w_id + '''         )), ');
          tmp_INSERT.SQL.Add( '  LTRIM(RTRIM(''' + se_Year1.Text + ''')), ');
          tmp_INSERT.SQL.Add( '  ' + FloatToStr(Trunc(w_ymvac_occr)) + ' , ');
          tmp_INSERT.SQL.Add( '  ' + FloatToStr(Trunc(w_yrvac_occr)) + ' , ');
          tmp_INSERT.SQL.Add( '  ' + FloatToStr(Trunc(w_a_yrv_occr)) + ' , ');
          tmp_INSERT.SQL.Add( '  ' + FloatToStr(Trunc(w_cmvac_occr)) + ' , ');
          tmp_INSERT.SQL.Add( '  ' + FloatToStr(Trunc(w_crvac_occr)) + ' , ');
          tmp_INSERT.SQL.Add( '  ' + FloatToStr(Trunc(w_c_yrv_occr)) + ' , ');
          tmp_INSERT.SQL.Add( '  ' + FloatToStr(Trunc(w_ymvac_use )) + ' , ');
          tmp_INSERT.SQL.Add( '  ' + FloatToStr(Trunc(w_yrvac_use )) + ' , ');
          tmp_INSERT.SQL.Add( '  ' + FloatToStr(Trunc(w_a_yrv_use )) + ' , ');
          tmp_INSERT.SQL.Add( '  ' + FloatToStr(Trunc(w_ymvac_pydy)) + ' , ');
          tmp_INSERT.SQL.Add( '  ' + FloatToStr(Trunc(w_yrvac_pydy)) + ' , ');
          tmp_INSERT.SQL.Add( '  ' + FloatToStr(Trunc(w_a_yrv_pydy)) + ' , ');
          tmp_INSERT.SQL.Add( '  CONVERT(VARCHAR(8), GETDATE(), 112), ' );
          tmp_INSERT.SQL.Add( '  LTRIM(RTRIM(''' + s_UserID      + ''')) , ' );
          tmp_INSERT.SQL.Add( '  LTRIM(RTRIM(''' + w_jobtype_cd  + ''')) , ' );
          tmp_INSERT.SQL.Add( '  LTRIM(RTRIM(''' + w_posrk_cd    + ''')) , ' );
          tmp_INSERT.SQL.Add( '  LTRIM(RTRIM(''' + w_dept_cd     + ''')) , ' );
          tmp_INSERT.SQL.Add( '  LTRIM(RTRIM(''' + w_cost_unt_cd + ''')) , ' );
          tmp_INSERT.SQL.Add( '  ' + FloatToStr(Trunc(w_time)) + ' ');
          tmp_INSERT.SQL.Add( ')');
          //Memo1.Text := tmp_INSERT.SQL.Text;
          tmp_INSERT.ExecSQL;

        except
          on E: Exception do begin
             Screen.Cursor := crDefault;
             Exit;
          end;
        end;
      //end;

      CDSetReport.Next;
    end;

  finally
    Label17.Caption := '자료조회중입니다.';
    pl_Wait.Visible := False;
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA5900S.BitBtn4Click(Sender: TObject);
var
  rv : Double;
  cnt : Integer;
  sString : String;
begin
  if CDSetReport.IsEmpty then
  begin
    ShowMessage('처리할 내용이 없습니다 !');
    Exit;
  end;

  if MessageDlg(se_Year1.Text+'년도에 해당하는 '+IntToStr(CDSetReport.RecordCount)+' 명(인원)의 포상월차 작업을 하시겠습니까 ?',
     mtConfirmation,[mbYes,mbNo],0) = mrNo then
     Exit;

  try
    CDSet3.Active := False;
    CDSet1.Active := False;

    pl_Wait.Visible := True;
    Label17.Caption := '포상월차 개인별처리중입니다.';
    Application.ProcessMessages;

    vaID := VarArrayCreate([0,CDSetReport.RecordCount],VarOleStr);

    ROWCNT := IntToStr(CDSetReport.RecordCount);
    sFlag := '1';
    cnt := 0;

    CDSetReport.First;
    while not CDSetReport.Eof do
    begin
      if year_month_man_compute(CDSetReport.FieldByName('ID').AsString) = 1 then
      begin
        w_id	 	      := tmp_INSA_1.FieldByName('ID').AsString;
        w_in_dte	    := tmp_INSA_1.FieldByName('IN_DTE').AsString;
        w_ret_dte	    := tmp_INSA_1.FieldByName('RET_DTE').AsString;
        w_jobtype_cd  := tmp_INSA_1.FieldByName('JOBTYPE_CD').AsString;
        w_posrk_cd	  := tmp_INSA_1.FieldByName('POSRK_CD').AsString;
        w_dept_cd	    := tmp_INSA_1.FieldByName('DEPT_CD').AsString;
        w_cost_unt_cd := tmp_INSA_1.FieldByName('COST_UNT_CD').AsString;
        w_ptm_wktm	  := tmp_INSA_1.FieldByName('PTM_WKTM').AsInteger;
        w_ymvac_use   := tmp_INSA_1.FieldByName('YMVAC_USE').AsFloat;
        w_yrvac_use   := tmp_INSA_1.FieldByName('YRVAC_USE').AsFloat;
        w_work_term   := tmp_INSA_1.FieldByName('WORK_TERM').AsInteger;
        w_sysyyyy	    := tmp_INSA_1.FieldByName('YYYY').AsString;
      end;

      //-----------------------------------------------------------------------
      //    포상월차를 UPDAT한다.
      //-----------------------------------------------------------------------
      sString := '';
      tmp_UPDATE.SQL.Clear;
      sString := ' UPDATE GAPWKSTT '
                +' SET '
                +' PRVAC_OCCR = 3  '
                +' WHERE POSRK_CD IN (''02'',''04'',''31'',''32'') '
                +' AND YMVAC_USE+YRVAC_USE > 10 '
                +' AND YR = ''' + se_Year1.Text + ''' '
                +' AND ID = ''' + w_id + ''' ';
      tmp_UPDATE.SQL.Text := sString;
      tmp_UPDATE.ExecSQL;

      sString := '';
      tmp_UPDATE.SQL.Clear;
      sString := ' UPDATE GAPWKSTT '
                +' SET '
                +' PRVAC_OCCR = 2  '
                +' WHERE POSRK_CD IN (''33'') '
                +' AND ( (YMVAC_USE+YRVAC_USE)  > 5 AND (YMVAC_USE+YRVAC_USE)  < 9 ) '
                +' AND YR = ''' + se_Year1.Text + ''' '
                +' AND ID = ''' + w_id + ''' ';
      tmp_UPDATE.SQL.Text := sString;
      tmp_UPDATE.ExecSQL;

      sString := '';
      tmp_UPDATE.SQL.Clear;
      sString := ' UPDATE GAPWKSTT '
                +' SET '
                +' PRVAC_OCCR = 3  '
                +' WHERE POSRK_CD IN (''33'') '
                +' AND ( (YMVAC_USE+YRVAC_USE)  > 8 AND (YMVAC_USE+YRVAC_USE)  < 12 ) '
                +' AND YR = ''' + se_Year1.Text + ''' '
                +' AND ID = ''' + w_id + ''' ';
      tmp_UPDATE.SQL.Text := sString;
      tmp_UPDATE.ExecSQL;

      sString := '';
      tmp_UPDATE.SQL.Clear;
      sString := ' UPDATE GAPWKSTT '
                +' SET '
                +' PRVAC_OCCR = 4  '
                +' WHERE POSRK_CD IN (''33'') '
                +' AND ( YMVAC_USE+YRVAC_USE) > 11 )  '
                +' AND YR = ''' + se_Year1.Text + ''' '
                +' AND ID = ''' + w_id + ''' ';
      tmp_UPDATE.SQL.Text := sString;
      tmp_UPDATE.ExecSQL;

      sString := '';
      tmp_UPDATE.SQL.Clear;
      sString := ' UPDATE GAPWKSTT '
                +' SET '
                +' PRVAC_OCCR = 1  '
                +' WHERE POSRK_CD NOT IN (''02'',''04'',''31'',''32'',''33'') '
                +' AND ( (YMVAC_USE+YRVAC_USE)  > 2 AND (YMVAC_USE+YRVAC_USE)  < 6 ) '
                +' AND YR = ''' + se_Year1.Text + ''' '
                +' AND ID = ''' + w_id + ''' ';
      tmp_UPDATE.SQL.Text := sString;
      tmp_UPDATE.ExecSQL;

      sString := '';
      tmp_UPDATE.SQL.Clear;
      sString := ' UPDATE GAPWKSTT '
                +' SET '
                +' PRVAC_OCCR = 2  '
                +' WHERE POSRK_CD NOT IN (''02'',''04'',''31'',''32'',''33'') '
                +' AND ( (YMVAC_USE+YRVAC_USE)  > 5 and (YMVAC_USE+YRVAC_USE)  < 9 ) '
                +' AND YR = ''' + se_Year1.Text + ''' '
                +' AND ID = ''' + w_id + ''' ';
      tmp_UPDATE.SQL.Text := sString;
      tmp_UPDATE.ExecSQL;

      sString := '';
      tmp_UPDATE.SQL.Clear;
      sString := ' UPDATE GAPWKSTT '
                +' SET '
                +' PRVAC_OCCR = 3  '
                +' WHERE POSRK_CD NOT IN (''02'',''04'',''31'',''32'',''33'') '
                +' AND ( (YMVAC_USE+YRVAC_USE)  > 8 AND (YMVAC_USE+YRVAC_USE)  < 12 ) '
                +' AND YR = ''' + se_Year1.Text + ''' ';
      tmp_UPDATE.SQL.Text := sString;
      tmp_UPDATE.ExecSQL;

      sString := '';
      tmp_UPDATE.SQL.Clear;
      sString := ' UPDATE GAPWKSTT '
                +' SET '
                +' PRVAC_OCCR = 4  '
                +' WHERE POSRK_CD NOT IN (''02'',''04'',''31'',''32'',''33'') '
                +' AND ( (YMVAC_USE+YRVAC_USE)  > 11 ) '
                +' AND YR = ''' + se_Year1.Text + ''' ';
      tmp_UPDATE.SQL.Text := sString;
      tmp_UPDATE.ExecSQL;

      CDSetReport.Next;
    end;
    
  finally
    Label17.Caption := '자료조회중입니다.';
    pl_Wait.Visible := False;
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA5900S.BitBtn5Click(Sender: TObject);
var
  rv      : Double;
  sString : String;
begin
  if MessageDlg(se_Year1.Text+'년도에 해당하는 포상월차 작업을 하시겠습니까 ?',
     mtConfirmation,[mbYes,mbNo],0) = mrNo then
     Exit;

  try
    CDSet3.Active := False;
    CDSet1.Active := False;

    pl_Wait.Visible := True;
    Label17.Caption := '포상월차 전체일괄처리중입니다.';
    Application.ProcessMessages;

//---------------------------------------------------------------------------
//    전체 포상월차계산                                                      
//---------------------------------------------------------------------------
    sString := '';
    tmp_UPDATE.SQL.Clear;
    sString := ' UPDATE GAPWKSTT '
              +' SET '
              +' PRVAC_OCCR = 3  '
              +' WHERE POSRK_CD IN (''02'',''04'',''31'',''32'') '
              +' AND (YMVAC_USE+YRVAC_USE) > 10 '
              +' AND YR = ''' + se_Year1.Text + ''' ';
    tmp_UPDATE.SQL.Text := sString;
    tmp_UPDATE.ExecSQL;

    sString := '';
    tmp_UPDATE.SQL.Clear;
    sString := ' UPDATE GAPWKSTT '
              +' SET '
              +' PRVAC_OCCR = 2  '
              +' WHERE POSRK_CD IN (''33'') '
              +' AND ( (YMVAC_USE+YRVAC_USE)  > 5 AND (YMVAC_USE+YRVAC_USE)  < 9 ) '
              +' AND YR = ''' + se_Year1.Text + ''' ';
    tmp_UPDATE.SQL.Text := sString;
    tmp_UPDATE.ExecSQL;

    sString := '';
    tmp_UPDATE.SQL.Clear;
    sString := ' UPDATE GAPWKSTT '
              +' SET '
              +' PRVAC_OCCR = 3  '
              +' WHERE POSRK_CD IN (''33'') '
              +' AND ( (YMVAC_USE+YRVAC_USE)  > 8 AND (YMVAC_USE+YRVAC_USE)  < 12 ) '
              +' AND YR = ''' + se_Year1.Text + ''' ';
    tmp_UPDATE.SQL.Text := sString;
    tmp_UPDATE.ExecSQL;

    sString := '';
    tmp_UPDATE.SQL.Clear;
    sString := ' UPDATE GAPWKSTT '
              +' SET '
              +' PRVAC_OCCR = 4  '
              +' WHERE POSRK_CD IN (''33'') '
              +' AND ( (YMVAC_USE+YRVAC_USE)  > 11 ) '
              +' AND YR = ''' + se_Year1.Text + ''' ';
    tmp_UPDATE.SQL.Text := sString;
    tmp_UPDATE.ExecSQL;

    sString := '';
    tmp_UPDATE.SQL.Clear;
    sString := ' UPDATE GAPWKSTT '
              +' SET '
              +' PRVAC_OCCR = 1  '
              +' WHERE POSRK_CD NOT IN (''02'',''04'',''31'',''32'',''33'') '
              +' AND ( (YMVAC_USE+YRVAC_USE)  > 2 AND (YMVAC_USE+YRVAC_USE)  < 6 ) '
              +' AND YR = ''' + se_Year1.Text + ''' ';
    tmp_UPDATE.SQL.Text := sString;
    tmp_UPDATE.ExecSQL;

    sString := '';
    tmp_UPDATE.SQL.Clear;
    sString := ' UPDATE GAPWKSTT '
              +' SET '
              +' PRVAC_OCCR = 2  '
              +' WHERE POSRK_CD NOT IN (''02'',''04'',''31'',''32'',''33'') '
              +' AND ( (YMVAC_USE+YRVAC_USE)  > 5 AND (YMVAC_USE+YRVAC_USE)  < 9 ) '
              +' AND YR = ''' + se_Year1.Text + ''' ';
    tmp_UPDATE.SQL.Text := sString;
    tmp_UPDATE.ExecSQL;

    sString := '';
    tmp_UPDATE.SQL.Clear;
    sString := ' UPDATE GAPWKSTT '
              +' SET '
              +' PRVAC_OCCR = 3  '
              +' WHERE POSRK_CD NOT IN (''02'',''04'',''31'',''32'',''33'') '
              +' AND ( (YMVAC_USE+YRVAC_USE)  > 8 AND (YMVAC_USE+YRVAC_USE)  < 12 ) '
              +' AND YR = ''' + se_Year1.Text + ''' ';
    tmp_UPDATE.SQL.Text := sString;
    tmp_UPDATE.ExecSQL;

    sString := '';
    tmp_UPDATE.SQL.Clear;
    sString := ' UPDATE GAPWKSTT '
              +' SET '
              +' PRVAC_OCCR = 4  '
              +' WHERE POSRK_CD NOT IN (''02'',''04'',''31'',''32'',''33'') '
              +' AND ( (YMVAC_USE+YRVAC_USE)  > 11 ) '
              +' AND YR = ''' + se_Year1.Text + ''' ';
    tmp_UPDATE.SQL.Text := sString;
    tmp_UPDATE.ExecSQL;

  finally
    Label17.Caption := '자료조회중입니다.';
    pl_Wait.Visible := False;
  end;
end;

procedure TGA5900S.CDSet1CalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('Ca_NO').AsInteger := DataSet.RecNo;
end;

procedure TGA5900S.BitBtn6Click(Sender: TObject);
var
  sString : String;
begin
  try
    pg1.ActivePage := tabs_1;

    Screen.Cursor := crSqlWait;

    CDSet3.Active := False;

    //--------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GAPWKSTT5901					|
    //	Description	: 직종직급별 년월차현황을 조회한다.			|
    //	Relational Table: GAINSAMT, GAPWKSTT	 				|
    //--------------------------------------------------------------------------
    CDSet1.Active := False;
    sString := ' SELECT                    '
              + #13 + '    JOBTYPE_CD,            '
              + #13 + '    POSRK_CD,              '
              + #13 + '    B.CODNAME	JOBTYPE_NM,  '
              + #13 + '    C.CODNAME	POSRK_NM,    '
              + #13 + '    CNT                    '
              + #13 + ' FROM                      '
              + #13 + ' (                         '
              + #13 + '     SELECT                '
              + #13 + '     JOBTYPE_CD,           '
              + #13 + '     POSRK_CD,             '
              + #13 + '     ISNULL(COUNT(ID),0)	CNT '
              + #13 + '   FROM GAPWKSTT           '
              + #13 + '   WHERE YR = ''' + se_Year1.Text + ''' '
              + #13 + '   GROUP BY JOBTYPE_CD, POSRK_CD '
              + #13 + ' ) A, CCCODEST B, CCCODEST C '
              + #13 + ' WHERE B.CODEGUBN = ''005'' '
              + #13 + ' AND   A.JOBTYPE_CD = B.CCD '
              + #13 + ' AND   C.CODEGUBN = ''007'' '
              + #13 + ' AND   A.POSRK_CD = C.CCD   '
              + #13 + ' ORDER BY B.SORT, B.CCD,A.POSRK_CD';

    CDSet1.SQL.Text := sString;
      Memo1.Text := sString;
      exit;
    CDSet1.Open;

    if CDSet1.IsEmpty then
    begin
      Screen.Cursor := crDefault;
      ShowMessage('조회결과가 없습니다 !');
      Exit;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA5900S.DBGrid3DblClick(Sender: TObject);
var
  sString : String;
begin
  try
    Screen.Cursor := crSqlWait;

    //--------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GAPWKSTT5902					|
    //	Description	: 직종직급별 세부현황을 조회한다.			|
    //	Relational Table: GAINSAMT, GAPWKSTT	 				|
    //--------------------------------------------------------------------------
    CDSet3.SQL.Clear;

    sString := ' SELECT  B.ID			ID, '
              + #13 +'   A.NM			NM, '
              + #13 +'   ISNULL(YMVAC_OCCR,   0)	YMVAC_OCCR, '
              + #13 +'   ISNULL(YRVAC_OCCR,   0)	YRVAC_OCCR, '
              + #13 +'   ISNULL(A_YRV_OCCR,   0)	A_YRV_OCCR, '
              + #13 +'   ISNULL(CMVAC_OCCR,   0)	CMVAC_OCCR, '
              + #13 +'   ISNULL(CRVAC_OCCR,   0)	CRVAC_OCCR, '
              + #13 +'   ISNULL(C_YRV_OCCR,   0)	C_YRV_OCCR, '
              + #13 +'   ISNULL(PRVAC_OCCR,   0)	PRVAC_OCCR, '
              + #13 +'   ISNULL(YMVAC_USE,    0)	YMVAC_USE,  '
              + #13 +'   ISNULL(YRVAC_USE,    0)	YRVAC_USE,  '
              + #13 +'   ISNULL(A_YRV_USE,    0)	A_YRV_USE,  '
              + #13 +'   ISNULL(YMVAC_PYDY,   0)	YMVAC_PYDY, '
              + #13 +'   ISNULL(YRVAC_PYDY,   0)	YRVAC_PYDY, '
              + #13 +'   ISNULL(A_YRV_PYDY,   0)	A_YRV_PYDY, '
              + #13 +'   ISNULL(TIME,   0)		TIME,           '
              + #13 +'   ISNULL(YMVAC_PYDY+YRVAC_PYDY+A_YRV_PYDY,0)	TOTAL_CNT '
              + #13 +' FROM GAINSAMT A, GAPWKSTT B '
              + #13 +' WHERE B.ID = A.ID           '
              + #13 +' AND A.JOBTYPE_CD = ''' + CDSet1.FieldByName('JOBTYPE_CD').AsString + ''' '
              + #13 +' AND A.POSRK_CD = ''' + CDSet1.FieldByName('POSRK_CD').AsString + ''' '
              + #13 +' AND B.YR = ''' + se_Year1.Text + ''' '
              + #13 +' ORDER BY B.ID';

    CDSet3.SQL.Text := sString;
    //Memo1.Text := CDSet3.SQL.Text;
    CDSet3.Open;

    pg1.ActivePage := tabs_3;
    
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA5900S.CDSet3CalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('Ca_NO').AsInteger := ABS(DataSet.RecNo);
end;

procedure TGA5900S.cbx_Dept_cdClick(Sender: TObject);
var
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

  if pn_Seq1.Caption = '부서명' then
    Panel7.Caption := '부서명'
  else if pn_Seq1.Caption = '직 종' then
    Panel7.Caption := '직 종'
  else if pn_Seq1.Caption = '직 급' then
    Panel7.Caption := '직 급'
  else
    Panel7.Caption := '없 음';

  Index_String := '';
  for i :=1 to 4 do
  begin
    if  (i < 4 ) and (arr_Pn[i + 1 ,2] <> '') then
      Index_String := Index_String + arr_Pn[i ,2] + ','
    else
      Index_String := Index_String + arr_Pn[i ,2];
  end;
end;

procedure TGA5900S.rg_1Click(Sender: TObject);
begin
  Panel8.Visible := False;

  if rg_1.ItemIndex = 0 then
    cb_deptcd.ItemIndex := -1;

  if rg_1.ItemIndex = 2 then
  begin
    CDSetnm_1.Active:= False;
    CDSetnm_1.Active:= True;
    Panel8.Visible := True;
    dbed_ID2.SelectAll;
    dbed_ID2.SetFocus;
  end;
end;

procedure TGA5900S.dbed_ID2KeyPress(Sender: TObject; var Key: Char);
var
  sa_ID : String;
begin
  if (Key = #13) and (Length(dbed_ID2.Text) > 0) then
  begin
    Try
      Screen.Cursor := crSqlWait;

      sa_ID := Trim(dbed_ID2.Text);

      CDSetnm.SQL.Clear;
      CDSetnm.SQL.Text := 'SELECT * FROM GAINSAMT WHERE ID = ''' + sa_ID + ''' ';
      CDSetnm.Open;

      if CDSetnm.IsEmpty then
      begin
        Screen.Cursor := crDefault;
        ShowMessage('인사정보에 등록되지 않은 사원입니다 !');

        dbed_ID2.SelectAll;
        dbed_ID2.SetFocus;
        Exit;
      end;

      if CDSetnm.FieldByName('ID').AsString = 'BOH' then
      begin
        Screen.Cursor := crDefault;
        ShowMessage('소속이 보라매병원입니다 !');

        dbed_ID2.SelectAll;
        dbed_ID2.SetFocus;
        Exit;
      end;

      if not ((CDSetnm.FieldByName('JOBTYPE_CD').AsString = '02' ) or
              (CDSetnm.FieldByName('JOBTYPE_CD').AsString = '04' ) or
              (CDSetnm.FieldByName('JOBTYPE_CD').AsString = '14' ) or
              (CDSetnm.FieldByName('JOBTYPE_CD').AsString = '31' ) or
              (CDSetnm.FieldByName('JOBTYPE_CD').AsString = '32' ) or
              (CDSetnm.FieldByName('JOBTYPE_CD').AsString = '33' ) or
              (CDSetnm.FieldByName('JOBTYPE_CD').AsString = '34' ) or
              (CDSetnm.FieldByName('JOBTYPE_CD').AsString = '35' ) or
              (CDSetnm.FieldByName('JOBTYPE_CD').AsString = '36' ) or
              (CDSetnm.FieldByName('JOBTYPE_CD').AsString = '37' ) or
              (CDSetnm.FieldByName('JOBTYPE_CD').AsString = '38' ) or
              (CDSetnm.FieldByName('JOBTYPE_CD').AsString = '40' ) or
              (CDSetnm.FieldByName('JOBTYPE_CD').AsString = '43' ) or
              (CDSetnm.FieldByName('JOBTYPE_CD').AsString = '61' ) or
              (CDSetnm.FieldByName('JOBTYPE_CD').AsString = '71' ) or
              (CDSetnm.FieldByName('JOBTYPE_CD').AsString = '72' ) or
              (CDSetnm.FieldByName('JOBTYPE_CD').AsString = '73' ) or
              (CDSetnm.FieldByName('JOBTYPE_CD').AsString = '74' ) or
              (CDSetnm.FieldByName('JOBTYPE_CD').AsString = '75' ) or
              (CDSetnm.FieldByName('JOBTYPE_CD').AsString = '76' ) or
              (CDSetnm.FieldByName('JOBTYPE_CD').AsString = '77' ) or
              (CDSetnm.FieldByName('JOBTYPE_CD').AsString = '81' ) or
              (CDSetnm.FieldByName('JOBTYPE_CD').AsString = '48' ) or
              (CDSetnm.FieldByName('JOBTYPE_CD').AsString = '46' ) or
              (CDSetnm.FieldByName('JOBTYPE_CD').AsString = '47' ) )then
      begin
        Screen.Cursor := crDefault;
        ShowMessage('해당되는 직종이 아닙니다 !');

        dbed_ID2.SelectAll;
        dbed_ID2.SetFocus;
        Exit;
      end;
  {    if Length(CDSetnm.FieldByName('RET_DTE').AsString) > 0 then
      begin
        Screen.Cursor := crDefault;
        ShowMessage('퇴직처리된 사원입니다 !');
      end;
  }
      bbt_input2Click(Sender);

    finally
      Screen.Cursor := crDefault;
    end;
  end;
end;

procedure TGA5900S.bbt_input2Click(Sender: TObject);
begin
   if CDSetnm_1.Locate('ID', CDSetnm.FieldByName('ID').Value, []) then
   begin
     ShowMessage('이미 추가된 인원입니다 !');
     dbed_ID2.SelectAll;
     dbed_ID2.SetFocus;
     Exit;
   end;

   //먼저 빈 레코드를 하나 추가한다.
   CDSetnm_1.Append;
   //대상자Grid에 없는 정보는 기본정보에서 대입한다.
   CDSetnm_1.FieldByName('ID').Value         := CDSetnm.FieldByName('ID').Value;
   CDSetnm_1.FieldByName('NM').Value         := CDSetnm.FieldByName('NM').Value;
   CDSetnm_1.FieldByName('SSN').Value        := CDSetnm.FieldByName('SSN').Value;
   CDSetnm_1.FieldByName('IN_DTE').Value     := CDSetnm.FieldByName('IN_DTE').Value ;
   CDSetnm_1.FieldByName('RET_DTE').Value    := CDSetnm.FieldByName('RET_DTE').Value;
   CDSetnm_1.FieldByName('DEPT_CD').Value    := CDSetnm.FieldByName('DEPT_CD').Value;
   CDSetnm_1.FieldByName('JOBTYPE_CD').Value := CDSetnm.FieldByName('JOBTYPE_CD').Value ;
   CDSetnm_1.Post;

   dbed_ID2.SelectAll;
   dbed_ID2.SetFocus;
end;

procedure TGA5900S.BitBtn7Click(Sender: TObject);
begin
  if CDSetnm_1.IsEmpty then
  begin
    ShowMessage('삭제할 내용이 없습니다 !');
    Exit;
  end;

  CDSetnm_1.Delete;
end;

procedure TGA5900S.BitBtn8Click(Sender: TObject);
begin
  Panel8.Visible := false;
end;

//------------------------------------------------------------------------------
//  해당년도의 년월차 TABLE을 삭제한다.
//------------------------------------------------------------------------------
function TGA5900S.del_year : Boolean;
var
  sString : String;
begin
  Try
    Screen.Cursor := crHourGlass;
    Result := False;

    tmp_DEL.Close;
    tmp_DEL.SQL.Clear;
    tmp_DEL.SQL.Add(' DELETE FROM GAPWKSTT ');
    tmp_DEL.SQL.Add(' WHERE YR = ' + '''' + Trim(se_Year1.Text) + ''' ');
    tmp_DEL.ExecSQL;
    Result := True;

  finally
    Screen.Cursor := crDefault;
  end;
end;


function TGA5900S.fn_Chang_Get_ymvac_occr : Integer; //변경년자계산
var
  Wrk_Dat : double;
  nTemp,work_month : Integer;
  s_YYMM : String;
begin
  //변경년차..
  w_cmvac_occr   := 15;

  Wrk_Dat := 180 - Trunc(180 - 0.8); //8할...
  work_month := 0;
  //*월차*/
  w_in_dte_dd := Copy(w_in_dte, 7,2);
  s_YYMM := Copy(w_in_dte, 1,6);
  if (w_in_dte_dd = '01') then
    work_month := 12 - StrToInt(Copy(w_in_dte, 5,2)) + 1
  else
    work_month := 12 - StrToInt(Copy(w_in_dte, 5,2));


  if (Copy(w_in_dte, 1,4) = se_Year1.Text) then   // 올해입사자면
  begin
      if (dte_sum1_1 + dte_sum2_1) <=  Wrk_Dat then
      begin
          //월차...
          if s_YYMM < '200409' then
          begin
              w_cmvac_occr :=  KRound( 10 * (work_month / 12)) ;
          end
          else
          begin
              w_cmvac_occr :=  KRound( 15 * (work_month / 12));
          end;
      end
      else
      begin
        w_cmvac_occr   := 0;
      end;

      w_crvac_occr   := 0;
  end
  else
  begin
      nTemp := StrToInt(se_Year1.Text) - StrToInt(Copy(w_in_dte, 1,4)) - 1;

      if (Copy(w_in_dte, 5,2) = '01') And (Copy(w_in_dte, 7,2) = '01') then
      begin
        nTemp  := nTemp + 1;
      end;
      //변경누진
      w_crvac_occr  := Trunc(nTemp / 2);
  end;
  if (w_crvac_occr + w_cmvac_occr) >= 25 then
  begin
    w_crvac_occr := 25 - w_cmvac_occr;
  end;
  //변경발생계 25개 max
  w_c_yrv_occr :=  w_cmvac_occr +  w_crvac_occr;
end;

//------------------------------------------------------------------------------
//  해당년도의 개인별 년월차 TABLE을 삭제한다.
//------------------------------------------------------------------------------
function TGA5900S.del_man_year(sa_ID: String) : Boolean;
var
  sString : String;
  wRc     : Integer;
begin
  Try
    Screen.Cursor := crHourGlass;
    Try
      tmp_DEL.Close;
      tmp_DEL.SQL.Clear;
      tmp_DEL.SQL.Add(' DELETE FROM GAPWKSTT ');
      tmp_DEL.SQL.Add(' WHERE YR = ' + '''' + Trim(se_Year1.Text) + ''' ');
      tmp_DEL.SQL.Add('   AND ID = ' + '''' + Trim(sa_ID) + ''' ');
      tmp_DEL.ExecSQL;

    except
      on E: Exception do begin
         Screen.Cursor := crDefault;
         ShowMessage('삭제 중 오류가 발생했습니다.' +#13#10+ '[' + E.Message + ']');
         Exit;
      end;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;


//------------------------------------------------------------------------------
//  개인별 년월차계산
//------------------------------------------------------------------------------
function TGA5900S.year_month_man_compute(sa_ID: String): Integer;
var
  sString : String;
begin
  Try
    Screen.Cursor := crHourGlass;

    Result := 0;
    tmp_INSA_1.SQL.Clear;

    tmp_INSA_1.SQL.Add( ' SELECT ');
    tmp_INSA_1.SQL.Add( '   A.ID,                                          ');
    tmp_INSA_1.SQL.Add( '   A.IN_DTE,                                      ');
    tmp_INSA_1.SQL.Add( '   A.RET_DTE,                                     ');
    tmp_INSA_1.SQL.Add( '   A.JOBTYPE_CD,                                  ');
    tmp_INSA_1.SQL.Add( '   A.POSRK_CD,                                    ');
    tmp_INSA_1.SQL.Add( '   A.DEPT_CD,                                     ');
    tmp_INSA_1.SQL.Add( '   A.COST_UNT_CD,                                 ');
    tmp_INSA_1.SQL.Add( '   ISNULL(A.PTM_WKTM,0) PTM_WKTM,                 ');

    tmp_INSA_1.SQL.Add( '   DTE01 DTE01 , ');
    tmp_INSA_1.SQL.Add( '   DTE02 DTE02 , ');
    tmp_INSA_1.SQL.Add( '   DTE03 DTE03 , ');
    tmp_INSA_1.SQL.Add( '   DTE04 DTE04 , ');
    tmp_INSA_1.SQL.Add( '   DTE05 DTE05 , ');
    tmp_INSA_1.SQL.Add( '   DTE06 DTE06 , ');
    tmp_INSA_1.SQL.Add( '   DTE07 DTE07 , ');
    tmp_INSA_1.SQL.Add( '   DTE08 DTE08 , ');
    tmp_INSA_1.SQL.Add( '   DTE09 DTE09 , ');
    tmp_INSA_1.SQL.Add( '   DTE10 DTE10 , ');
    tmp_INSA_1.SQL.Add( '   DTE11 DTE11 , ');
    tmp_INSA_1.SQL.Add( '   DTE12 DTE12 , ');


    tmp_INSA_1.SQL.Add( '   C.CNT YMVAC_USE,		                                      ');   // 사용월차*/
    tmp_INSA_1.SQL.Add( '   E.CNT YRVAC_USE,		                                      ');   // 사용년차*/
    tmp_INSA_1.SQL.Add( '   CONVERT(INTEGER, DATEDIFF(YY, CONVERT(DATETIME, ''' + se_Year1.Text + ''', 102), CONVERT(DATETIME, ''' + se_Year1.Text + ''', 102))) WORK_TERM, ');
    tmp_INSA_1.SQL.Add( '   CONVERT(VARCHAR(4), GETDATE(), 102) YYYY                 ');
    tmp_INSA_1.SQL.Add( ' FROM                                                       ');
    tmp_INSA_1.SQL.Add( ' (                                                          ');
    tmp_INSA_1.SQL.Add( '   SELECT ID,IN_DTE,RET_DTE,JOBTYPE_CD,POSRK_CD,DEPT_CD,COST_UNT_CD,PTM_WKTM ');
    tmp_INSA_1.SQL.Add( '   FROM  GAINSAMT                                           ');
    tmp_INSA_1.SQL.Add( '   WHERE  ID = ''' + sa_ID + '''                            ');
    tmp_INSA_1.SQL.Add( '     AND RET_DTE IS NULL  ');
    //tmp_INSA_1.SQL.Add( '     AND (RET_DTE IS NULL OR RET_DTE >= ''' + se_Year1.Text + ''') ');
    tmp_INSA_1.SQL.Add( ' ) A,                                                       ');  // 인사기본정보의 사번
    tmp_INSA_1.SQL.Add( ' (                                                          ');
    tmp_INSA_1.SQL.Add( '   SELECT                                                   ');
    tmp_INSA_1.SQL.Add( '      A.ID,                                          ');
    tmp_INSA_1.SQL.Add( '      SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''01'' THEN 1 END) DTE01, ');
    tmp_INSA_1.SQL.Add( '      SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''02'' THEN 1 END) DTE02, ');
    tmp_INSA_1.SQL.Add( '      SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''03'' THEN 1 END) DTE03, ');
    tmp_INSA_1.SQL.Add( '      SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''04'' THEN 1 END) DTE04, ');
    tmp_INSA_1.SQL.Add( '      SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''05'' THEN 1 END) DTE05, ');
    tmp_INSA_1.SQL.Add( '      SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''06'' THEN 1 END) DTE06, ');
    tmp_INSA_1.SQL.Add( '      SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''07'' THEN 1 END) DTE07, ');
    tmp_INSA_1.SQL.Add( '      SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''08'' THEN 1 END) DTE08, ');
    tmp_INSA_1.SQL.Add( '      SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''09'' THEN 1 END) DTE09, ');
    tmp_INSA_1.SQL.Add( '      SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''10'' THEN 1 END) DTE10, ');
    tmp_INSA_1.SQL.Add( '      SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''11'' THEN 1 END) DTE11, ');
    tmp_INSA_1.SQL.Add( '      SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''12'' THEN 1 END) DTE12  ');
    tmp_INSA_1.SQL.Add( '   FROM (SELECT  DISTINCT GAWRKSDT.*                               ');
    tmp_INSA_1.SQL.Add( '   FROM GAWRKSDT, GAWRKSAT                                                ');
    tmp_INSA_1.SQL.Add( '   WHERE GAWRKSDT.DTE LIKE ''' + se_Year1.Text + '%''');
    //tmp_INSA_1.SQL.Add( '   WHERE GAWRKSDT.DTE >= ''' + se_Year1.Text + '0101'' AND GAWRKSDT.DTE < ''' + se_Year1.Text + '0701''');
    tmp_INSA_1.SQL.Add( '   AND GAWRKSDT.CLS_CD IN (''01'',''05'',''13'',''14'',''15'')  		       ' );      //병가  결근 휴직 정직 대기 */
    tmp_INSA_1.SQL.Add( '   AND GAWRKSDT.ID = ''' + sa_ID + '''                                    ' );
    tmp_INSA_1.SQL.Add( '   AND GAWRKSDT.CLS_CD = GAWRKSAT.CLS_CD                                  ' );
    tmp_INSA_1.SQL.Add( '   AND GAWRKSDT.SDTE = GAWRKSAT.SDTE                                      ' );
    tmp_INSA_1.SQL.Add( '   AND GAWRKSAT.YN = ''Y''  ) A GROUP BY ID                               ' );
    tmp_INSA_1.SQL.Add( ' ) B, ');                                              // 근태일수 테이블의 병가,결근에 대한 월차발생 여부 */
    tmp_INSA_1.SQL.Add( ' (    ');
    tmp_INSA_1.SQL.Add( '   SELECT GAWRKSDT.ID, COUNT(GAWRKSDT.ID) CNT  ' );
    tmp_INSA_1.SQL.Add( '   FROM GAWRKSDT,GAWRKSAT                      ' );
    tmp_INSA_1.SQL.Add( '   WHERE GAWRKSDT.CLS_CD = ''03''              ' );
    tmp_INSA_1.SQL.Add( '   AND GAWRKSDT.DTE LIKE ''' + se_Year1.Text + '%''' );
    //tmp_INSA_1.SQL.Add( '   AND GAWRKSDT.DTE >= ''' + se_Year1.Text + '0101'' AND GAWRKSDT.DTE < ''' + se_Year1.Text + '0701''' );
    tmp_INSA_1.SQL.Add( '	 AND GAWRKSDT.ID = ''' + sa_ID + '''          '  );
    tmp_INSA_1.SQL.Add( '   AND GAWRKSDT.ID = GAWRKSAT.ID               '  );
    tmp_INSA_1.SQL.Add( '   AND GAWRKSDT.CLS_CD = GAWRKSAT.CLS_CD       '  );
    tmp_INSA_1.SQL.Add( '   AND GAWRKSDT.SDTE = GAWRKSAT.SDTE           '  );
    tmp_INSA_1.SQL.Add( '   AND GAWRKSAT.YN = ''Y''                     '  );
    tmp_INSA_1.SQL.Add( '   GROUP BY GAWRKSDT.ID                        '  );
    tmp_INSA_1.SQL.Add( ' ) C, '                                           );   // 근태일수 테이블의 사용월차 횟수 */
    tmp_INSA_1.SQL.Add( ' (                                             '  );
    tmp_INSA_1.SQL.Add( '   SELECT GAWRKSDT.ID, COUNT(GAWRKSDT.ID) CNT  '  );
    tmp_INSA_1.SQL.Add( '   FROM GAWRKSDT,GAWRKSAT                      '  );
    tmp_INSA_1.SQL.Add( '   WHERE GAWRKSDT.CLS_CD = ''04''              '  );
    tmp_INSA_1.SQL.Add(   '   AND GAWRKSDT.DTE LIKE ''' + se_Year1.Text + '%''' );
    //tmp_INSA_1.SQL.Add( '   AND GAWRKSDT.DTE >= ''' + se_Year1.Text + '0101'' AND GAWRKSDT.DTE < ''' + se_Year1.Text + '0701'''   );
    tmp_INSA_1.SQL.Add( '  	 AND GAWRKSDT.ID = ''' + sa_ID + '''         ' );
    tmp_INSA_1.SQL.Add( '   AND GAWRKSDT.ID = GAWRKSAT.ID               '  );
    tmp_INSA_1.SQL.Add( '   AND GAWRKSDT.CLS_CD = GAWRKSAT.CLS_CD       '  );
    tmp_INSA_1.SQL.Add( '   AND GAWRKSDT.SDTE = GAWRKSAT.SDTE           '  );
    tmp_INSA_1.SQL.Add( '   AND GAWRKSAT.YN = ''Y''                     '  );
    tmp_INSA_1.SQL.Add( '   GROUP BY GAWRKSDT.ID                        '  );
    tmp_INSA_1.SQL.Add( ' ) E  '                                           );  // 근태일수 테이블의 사용년차 횟수*/
    tmp_INSA_1.SQL.Add( ' WHERE A.ID *= B.ID                            '  );
    tmp_INSA_1.SQL.Add( ' AND A.ID   *= C.ID                            '  );
    tmp_INSA_1.SQL.Add( ' AND A.ID   *= E.ID');

    Memo1.Text := tmp_INSA_1.SQL.Text;
    tmp_INSA_1.Open;
    Result := 1;

  finally
    Screen.Cursor := crDefault;
  end;
end;

//------------------------------------------------------------------------------
// 전체 년월차계산                                                       *
//------------------------------------------------------------------------------
function TGA5900S.year_month_compute : Boolean;
var
  f    : Double;
  chki : Double;
begin
  Try
    Screen.Cursor := crHourGlass;

    Result := False;
    tmp_ALL.SQL.Clear;
    tmp_ALL.SQL.Add( ' SELECT A.ID,                                     ');
    tmp_ALL.SQL.Add( '   A.IN_DTE,                                      ');
    tmp_ALL.SQL.Add( '   A.RET_DTE,                                     ');
    tmp_ALL.SQL.Add( '   A.JOBTYPE_CD,                                  ');
    tmp_ALL.SQL.Add( '   A.POSRK_CD,                                    ');
    tmp_ALL.SQL.Add( '   A.DEPT_CD,                                     ');
    tmp_ALL.SQL.Add( '   A.COST_UNT_CD,                                 ');
    tmp_ALL.SQL.Add( '   ISNULL(A.PTM_WKTM,0) PTM_WKTM,                 ');
    tmp_ALL.SQL.Add( '   CASE ISNULL(DTE01,0) WHEN 0 THEN 0 ELSE 1 END DTE01 , ');
    tmp_ALL.SQL.Add( '   CASE ISNULL(DTE02,0) WHEN 0 THEN 0 ELSE 1 END DTE02 , ');
    tmp_ALL.SQL.Add( '   CASE ISNULL(DTE03,0) WHEN 0 THEN 0 ELSE 1 END DTE03 , ');
    tmp_ALL.SQL.Add( '   CASE ISNULL(DTE04,0) WHEN 0 THEN 0 ELSE 1 END DTE04 , ');
    tmp_ALL.SQL.Add( '   CASE ISNULL(DTE05,0) WHEN 0 THEN 0 ELSE 1 END DTE05 , ');
    tmp_ALL.SQL.Add( '   CASE ISNULL(DTE06,0) WHEN 0 THEN 0 ELSE 1 END DTE06 , ');
    tmp_ALL.SQL.Add( '   CASE ISNULL(DTE07,0) WHEN 0 THEN 0 ELSE 1 END DTE07 , ');
    tmp_ALL.SQL.Add( '   CASE ISNULL(DTE08,0) WHEN 0 THEN 0 ELSE 1 END DTE08 , ');
    tmp_ALL.SQL.Add( '   CASE ISNULL(DTE09,0) WHEN 0 THEN 0 ELSE 1 END DTE09 , ');
    tmp_ALL.SQL.Add( '   CASE ISNULL(DTE10,0) WHEN 0 THEN 0 ELSE 1 END DTE10 , ');
    tmp_ALL.SQL.Add( '   CASE ISNULL(DTE11,0) WHEN 0 THEN 0 ELSE 1 END DTE11 , ');
    tmp_ALL.SQL.Add( '   CASE ISNULL(DTE12,0) WHEN 0 THEN 0 ELSE 1 END DTE12 , ');
    tmp_ALL.SQL.Add( '   C.CNT YMVAC_USE,		                            ');             //*사용월차*/
    tmp_ALL.SQL.Add( '   E.CNT YRVAC_USE,		                            ');             //*사용년차*/
    tmp_ALL.SQL.Add( '   CONVERT(INTEGER, DATEDIFF(YY, CONVERT(DATETIME, ''' + se_Year1.Text + ''', 102), CONVERT(DATETIME, ''' + se_Year1.Text + ''', 102))) WORK_TERM, ');
    tmp_ALL.SQL.Add( '   CONVERT(VARCHAR(4), GETDATE(), 102) YYYY       ');
    tmp_ALL.SQL.Add( ' FROM                                             ');
    tmp_ALL.SQL.Add( ' (                                                ');
    tmp_ALL.SQL.Add( '    SELECT                                        ');
    tmp_ALL.SQL.Add( '        ID,IN_DTE,RET_DTE,JOBTYPE_CD,POSRK_CD,DEPT_CD,COST_UNT_CD,PTM_WKTM ');
    tmp_ALL.SQL.Add( '    FROM GAINSAMT                                 ');
    tmp_ALL.SQL.Add( '    WHERE ID IN                                   ');
    tmp_ALL.SQL.Add( '    (                                             ');
    tmp_ALL.SQL.Add( '        SELECT ID                                 ');
    tmp_ALL.SQL.Add( '          FROM  GAINSAMT                          ');
    tmp_ALL.SQL.Add( '          WHERE	1 = 1 ');
    tmp_ALL.SQL.Add( '          AND  JOBTYPE_CD IN (''02'',''04'',''14'',''31'',''32'',''33'',''34'',''35'',''36'',''37'',    ');
    tmp_ALL.SQL.Add( '            ''38'',''40'',''43'',''44'',''71'',''72'',''73'',''74'',''75'',''76'',''77'',               ');
    tmp_ALL.SQL.Add( '            ''81'',''48'',''46'',''47'',''97'')                                                         ');
    tmp_ALL.SQL.Add( '        AND  RET_DTE IS NULL                                    ');
    //tmp_ALL.SQL.Add( '        AND (RET_DTE IS NULL OR RET_DTE >= ''' + se_Year1.Text + ''')                                   ');
    tmp_ALL.SQL.Add( '        AND IN_DTE <= ''' + IntToStr(StrToInt(se_Year1.Text) + 1) + '''                                 ');
    tmp_ALL.SQL.Add( '        AND ID NOT IN                                                                                   ');
    tmp_ALL.SQL.Add( '        (                                                                                               ');
    tmp_ALL.SQL.Add( '            SELECT B.ID                                                                                 ');
    tmp_ALL.SQL.Add( '            FROM GAAPOINT A,                                                                            ');
    tmp_ALL.SQL.Add( '                 (SELECT ID, MAX(DTE) DTE FROM GAAPOINT WHERE DTE <= ''' + se_Year1.Text + '''          ');
    tmp_ALL.SQL.Add( '                  AND ID IN ( SELECT ID FROM GAINSAMT WHERE BLN_DTE >= ''' + se_Year1.Text + ''' AND RET_DTE IS NULL) ');
    tmp_ALL.SQL.Add( '                  GROUP BY ID         ');
    tmp_ALL.SQL.Add( '                      ) B             ');
    tmp_ALL.SQL.Add( '            WHERE A.BLN_CD = ''BOH''  ');
    tmp_ALL.SQL.Add( '            AND A.ID  = B.ID          ');
    tmp_ALL.SQL.Add( '            AND A.DTE = B.DTE         ');
    tmp_ALL.SQL.Add( '        )            '                 );
    tmp_ALL.SQL.Add( '     )               '                 );
    tmp_ALL.SQL.Add( ' ) A,                '                 );        //* 인사기본정보의 사번 */
    tmp_ALL.SQL.Add( ' (                   '                 );
    tmp_ALL.SQL.Add( '    SELECT           '                 );
    tmp_ALL.SQL.Add( '        A.ID,        '                 );
    tmp_ALL.SQL.Add( '        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''01'' THEN 1 END) DTE01, ');
    tmp_ALL.SQL.Add( '        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''02'' THEN 1 END) DTE02, ');
    tmp_ALL.SQL.Add( '        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''03'' THEN 1 END) DTE03, ');
    tmp_ALL.SQL.Add( '        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''04'' THEN 1 END) DTE04, ');
    tmp_ALL.SQL.Add( '        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''05'' THEN 1 END) DTE05, ');
    tmp_ALL.SQL.Add( '        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''06'' THEN 1 END) DTE06, ');
    tmp_ALL.SQL.Add( '        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''07'' THEN 1 END) DTE07, ');
    tmp_ALL.SQL.Add( '        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''08'' THEN 1 END) DTE08, ');
    tmp_ALL.SQL.Add( '        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''09'' THEN 1 END) DTE09, ');
    tmp_ALL.SQL.Add( '        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''10'' THEN 1 END) DTE10, ');
    tmp_ALL.SQL.Add( '        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''11'' THEN 1 END) DTE11, ');
    tmp_ALL.SQL.Add( '        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''12'' THEN 1 END) DTE12  ');
    tmp_ALL.SQL.Add( '    FROM (SELECT DISTINCT GAWRKSDT.*   ');
    tmp_ALL.SQL.Add( '    FROM GAWRKSDT,GAWRKSAT                                      ');
    //tmp_ALL.SQL.Add( '    WHERE GAWRKSDT.DTE >= ''' + se_Year1.Text + '0101'' AND GAWRKSDT.DTE < ''' + se_Year1.Text + '0701''  ');
    tmp_ALL.SQL.Add( '    WHERE GAWRKSDT.DTE LIKE ''' + se_Year1.Text + '%''          ');
    tmp_ALL.SQL.Add( '    AND GAWRKSDT.CLS_CD IN (''01'',''05'',''13'',''14'',''15'') '); //*병가  결근 휴직 정직 대기 */
    tmp_ALL.SQL.Add( '    AND GAWRKSDT.ID = GAWRKSAT.ID                     '          );
    tmp_ALL.SQL.Add( '    AND GAWRKSDT.CLS_CD = GAWRKSAT.CLS_CD             '          );
    tmp_ALL.SQL.Add( '    AND GAWRKSDT.SDTE = GAWRKSAT.SDTE                 '          );
    tmp_ALL.SQL.Add( '    AND GAWRKSAT.YN = ''Y''                           '          );
    tmp_ALL.SQL.Add( '    ) A GROUP BY ID                                 '          );
    tmp_ALL.SQL.Add( ' ) B,                                                 ' );//* 근태일수 테이블의 병가,결근에 대한 월차발생 여부 */
    tmp_ALL.SQL.Add( ' (                                                    ' );
    tmp_ALL.SQL.Add( '    SELECT                                            ' );
    tmp_ALL.SQL.Add( '        GAWRKSDT.ID, COUNT(GAWRKSDT.ID) CNT           ' );
    tmp_ALL.SQL.Add( '    FROM GAWRKSDT,GAWRKSAT                            ' );
    tmp_ALL.SQL.Add( '    WHERE GAWRKSDT.CLS_CD = ''03''                    ' );
    tmp_ALL.SQL.Add( '    AND GAWRKSDT.DTE LIKE ''' + se_Year1.Text + '%''  ' );
    //tmp_ALL.SQL.Add( '    AND GAWRKSDT.DTE >= ''' + se_Year1.Text + '0101'' AND GAWRKSDT.DTE < ''' + se_Year1.Text + '0701''  ');
    tmp_ALL.SQL.Add( '    AND GAWRKSDT.ID = GAWRKSAT.ID                     ' );
    tmp_ALL.SQL.Add( '    AND GAWRKSDT.CLS_CD = GAWRKSAT.CLS_CD             ' );
    tmp_ALL.SQL.Add( '    AND GAWRKSDT.SDTE = GAWRKSAT.SDTE                 ' );
    tmp_ALL.SQL.Add( '    AND GAWRKSAT.YN = ''Y''                           ' );
    tmp_ALL.SQL.Add( '    GROUP BY GAWRKSDT.ID                              ' );
    tmp_ALL.SQL.Add( ' ) C,                                                 ' ); //* 근태일수 테이블의 사용월차 횟수 */
    tmp_ALL.SQL.Add( ' (                                                    ' );
    tmp_ALL.SQL.Add( '    SELECT                                            ' );
    tmp_ALL.SQL.Add( '          GAWRKSDT.ID, COUNT(GAWRKSDT.ID) CNT FROM GAWRKSDT,GAWRKSAT ');
    tmp_ALL.SQL.Add( '    WHERE GAWRKSDT.CLS_CD = ''04''                   ');
    tmp_ALL.SQL.Add( '    AND GAWRKSDT.DTE LIKE ''' + se_Year1.Text + '%'' ');
    //tmp_ALL.SQL.Add( '    AND GAWRKSDT.DTE >= ''' + se_Year1.Text + '0101'' AND GAWRKSDT.DTE < ''' + se_Year1.Text + '0701''  ');
    tmp_ALL.SQL.Add( '    AND GAWRKSDT.ID = GAWRKSAT.ID                    ');
    tmp_ALL.SQL.Add( '    AND GAWRKSDT.CLS_CD = GAWRKSAT.CLS_CD            ');
    tmp_ALL.SQL.Add( '    AND GAWRKSDT.SDTE = GAWRKSAT.SDTE                ');
    tmp_ALL.SQL.Add( '    AND GAWRKSAT.YN = ''Y''                          ');
    tmp_ALL.SQL.Add( '    GROUP BY GAWRKSDT.ID                             ');
    tmp_ALL.SQL.Add( ' ) E                                                 '); //* 근태일수 테이블의 사용년차 횟수*/
    tmp_ALL.SQL.Add( ' WHERE A.ID *= B.ID                                  ');
    tmp_ALL.SQL.Add( ' AND	 A.ID *= C.ID                                  ');
    tmp_ALL.SQL.Add( ' AND	 A.ID *= E.ID                                  ');
    tmp_ALL.SQL.Add( ' UNION ALL  ');
    tmp_ALL.SQL.Add( ' SELECT A.ID,                                     ');
    tmp_ALL.SQL.Add( '   A.IN_DTE,                                      ');
    tmp_ALL.SQL.Add( '   A.RET_DTE,                                     ');
    tmp_ALL.SQL.Add( '   A.JOBTYPE_CD,                                  ');
    tmp_ALL.SQL.Add( '   A.POSRK_CD,                                    ');
    tmp_ALL.SQL.Add( '   A.DEPT_CD,                                     ');
    tmp_ALL.SQL.Add( '   A.COST_UNT_CD,                                 ');
    tmp_ALL.SQL.Add( '   ISNULL(A.PTM_WKTM,0) PTM_WKTM,                 ');
    tmp_ALL.SQL.Add( '   CASE ISNULL(DTE01,0) WHEN 0 THEN 0 ELSE 1 END DTE01 , ');
    tmp_ALL.SQL.Add( '   CASE ISNULL(DTE02,0) WHEN 0 THEN 0 ELSE 1 END DTE02 , ');
    tmp_ALL.SQL.Add( '   CASE ISNULL(DTE03,0) WHEN 0 THEN 0 ELSE 1 END DTE03 , ');
    tmp_ALL.SQL.Add( '   CASE ISNULL(DTE04,0) WHEN 0 THEN 0 ELSE 1 END DTE04 , ');
    tmp_ALL.SQL.Add( '   CASE ISNULL(DTE05,0) WHEN 0 THEN 0 ELSE 1 END DTE05 , ');
    tmp_ALL.SQL.Add( '   CASE ISNULL(DTE06,0) WHEN 0 THEN 0 ELSE 1 END DTE06 , ');
    tmp_ALL.SQL.Add( '   CASE ISNULL(DTE07,0) WHEN 0 THEN 0 ELSE 1 END DTE07 , ');
    tmp_ALL.SQL.Add( '   CASE ISNULL(DTE08,0) WHEN 0 THEN 0 ELSE 1 END DTE08 , ');
    tmp_ALL.SQL.Add( '   CASE ISNULL(DTE09,0) WHEN 0 THEN 0 ELSE 1 END DTE09 , ');
    tmp_ALL.SQL.Add( '   CASE ISNULL(DTE10,0) WHEN 0 THEN 0 ELSE 1 END DTE10 , ');
    tmp_ALL.SQL.Add( '   CASE ISNULL(DTE11,0) WHEN 0 THEN 0 ELSE 1 END DTE11 , ');
    tmp_ALL.SQL.Add( '   CASE ISNULL(DTE12,0) WHEN 0 THEN 0 ELSE 1 END DTE12 , ');
    tmp_ALL.SQL.Add( '   C.CNT YMVAC_USE,		                            ');             //*사용월차*/
    tmp_ALL.SQL.Add( '   E.CNT YRVAC_USE,		                            ');             //*사용년차*/
    tmp_ALL.SQL.Add( '   CONVERT(INTEGER, DATEDIFF(YY, CONVERT(DATETIME, ''' + se_Year1.Text + ''', 102), CONVERT(DATETIME, ''' + se_Year1.Text + ''', 102))) WORK_TERM, ');
    tmp_ALL.SQL.Add( '   CONVERT(VARCHAR(4), GETDATE(), 102) YYYY       ');
    tmp_ALL.SQL.Add( ' FROM                                             ');
    tmp_ALL.SQL.Add( ' (                                                ');
    tmp_ALL.SQL.Add( '    SELECT                                        ');
    tmp_ALL.SQL.Add( '        ID,IN_DTE,RET_DTE,JOBTYPE_CD,POSRK_CD,DEPT_CD,COST_UNT_CD,PTM_WKTM ');
    tmp_ALL.SQL.Add( '    FROM GAINSAMT                                 ');
    tmp_ALL.SQL.Add( '    WHERE ID IN                                   ');
    tmp_ALL.SQL.Add( '    (                                             ');
    tmp_ALL.SQL.Add( '        SELECT ID                                 ');
    tmp_ALL.SQL.Add( '          FROM  GAINSAMT                          ');
    tmp_ALL.SQL.Add( '          WHERE	1 = 1 ');
    tmp_ALL.SQL.Add( '          AND  JOBTYPE_CD IN (''61'')                                                  ');
    tmp_ALL.SQL.Add( '          AND RET_DTE IS NULL                                                          ');
    //tmp_ALL.SQL.Add( '        AND (RET_DTE IS NULL OR RET_DTE >= ''' + se_Year1.Text + '09'')                                 ');
    tmp_ALL.SQL.Add( '        AND IN_DTE <= ''' + IntToStr(StrToInt(se_Year1.Text) + 1) + '''                                 ');
    tmp_ALL.SQL.Add( '     )               '                 );
    tmp_ALL.SQL.Add( ' ) A,                '                 );        //* 인사기본정보의 사번 */
    tmp_ALL.SQL.Add( ' (                   '                 );
    tmp_ALL.SQL.Add( '    SELECT           '                 );
    tmp_ALL.SQL.Add( '        A.ID,        '                 );
    tmp_ALL.SQL.Add( '        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''01'' THEN 1 END) DTE01, ');
    tmp_ALL.SQL.Add( '        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''02'' THEN 1 END) DTE02, ');
    tmp_ALL.SQL.Add( '        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''03'' THEN 1 END) DTE03, ');
    tmp_ALL.SQL.Add( '        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''04'' THEN 1 END) DTE04, ');
    tmp_ALL.SQL.Add( '        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''05'' THEN 1 END) DTE05, ');
    tmp_ALL.SQL.Add( '        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''06'' THEN 1 END) DTE06, ');
    tmp_ALL.SQL.Add( '        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''07'' THEN 1 END) DTE07, ');
    tmp_ALL.SQL.Add( '        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''08'' THEN 1 END) DTE08, ');
    tmp_ALL.SQL.Add( '        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''09'' THEN 1 END) DTE09, ');
    tmp_ALL.SQL.Add( '        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''10'' THEN 1 END) DTE10, ');
    tmp_ALL.SQL.Add( '        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''11'' THEN 1 END) DTE11, ');
    tmp_ALL.SQL.Add( '        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''12'' THEN 1 END) DTE12  ');
    tmp_ALL.SQL.Add( '    FROM (SELECT DISTINCT GAWRKSDT.*   ');
    tmp_ALL.SQL.Add( '    FROM GAWRKSDT,GAWRKSAT                                      ');
    //tmp_ALL.SQL.Add( '    WHERE GAWRKSDT.DTE >= ''' + se_Year1.Text + '0101'' AND GAWRKSDT.DTE < ''' + se_Year1.Text + '0701''  ');
    tmp_ALL.SQL.Add( '    WHERE GAWRKSDT.DTE LIKE ''' + se_Year1.Text + '%''          ');
    tmp_ALL.SQL.Add( '    AND GAWRKSDT.CLS_CD IN (''01'',''05'',''13'',''14'',''15'') '); //*병가  결근 휴직 정직 대기 */
    tmp_ALL.SQL.Add( '    AND GAWRKSDT.ID = GAWRKSAT.ID                     '          );
    tmp_ALL.SQL.Add( '    AND GAWRKSDT.CLS_CD = GAWRKSAT.CLS_CD             '          );
    tmp_ALL.SQL.Add( '    AND GAWRKSDT.SDTE = GAWRKSAT.SDTE                 '          );
    tmp_ALL.SQL.Add( '    AND GAWRKSAT.YN = ''Y''                           '          );
    tmp_ALL.SQL.Add( '    ) A GROUP BY ID                                 '          );
    tmp_ALL.SQL.Add( ' ) B,                                                 ' );//* 근태일수 테이블의 병가,결근에 대한 월차발생 여부 */
    tmp_ALL.SQL.Add( ' (                                                    ' );
    tmp_ALL.SQL.Add( '    SELECT                                            ' );
    tmp_ALL.SQL.Add( '        GAWRKSDT.ID, COUNT(GAWRKSDT.ID) CNT           ' );
    tmp_ALL.SQL.Add( '    FROM GAWRKSDT,GAWRKSAT                            ' );
    tmp_ALL.SQL.Add( '    WHERE GAWRKSDT.CLS_CD = ''03''                    ' );
    tmp_ALL.SQL.Add( '    AND GAWRKSDT.DTE LIKE ''' + se_Year1.Text + '%''  ' );
    //tmp_ALL.SQL.Add( '    AND GAWRKSDT.DTE >= ''' + se_Year1.Text + '0101'' AND GAWRKSDT.DTE < ''' + se_Year1.Text + '0701''  ');
    tmp_ALL.SQL.Add( '    AND GAWRKSDT.ID = GAWRKSAT.ID                     ' );
    tmp_ALL.SQL.Add( '    AND GAWRKSDT.CLS_CD = GAWRKSAT.CLS_CD             ' );
    tmp_ALL.SQL.Add( '    AND GAWRKSDT.SDTE = GAWRKSAT.SDTE                 ' );
    tmp_ALL.SQL.Add( '    AND GAWRKSAT.YN = ''Y''                           ' );
    tmp_ALL.SQL.Add( '    GROUP BY GAWRKSDT.ID                              ' );
    tmp_ALL.SQL.Add( ' ) C,                                                 ' ); //* 근태일수 테이블의 사용월차 횟수 */
    tmp_ALL.SQL.Add( ' (                                                    ' );
    tmp_ALL.SQL.Add( '    SELECT                                            ' );
    tmp_ALL.SQL.Add( '          GAWRKSDT.ID, COUNT(GAWRKSDT.ID) CNT FROM GAWRKSDT,GAWRKSAT ');
    tmp_ALL.SQL.Add( '    WHERE GAWRKSDT.CLS_CD = ''04''                   ');
    tmp_ALL.SQL.Add( '    AND GAWRKSDT.DTE LIKE ''' + se_Year1.Text + '%'' ');
    //tmp_ALL.SQL.Add( '    AND GAWRKSDT.DTE >= ''' + se_Year1.Text + '0101'' AND GAWRKSDT.DTE < ''' + se_Year1.Text + '0701''  ');
    tmp_ALL.SQL.Add( '    AND GAWRKSDT.ID = GAWRKSAT.ID                    ');
    tmp_ALL.SQL.Add( '    AND GAWRKSDT.CLS_CD = GAWRKSAT.CLS_CD            ');
    tmp_ALL.SQL.Add( '    AND GAWRKSDT.SDTE = GAWRKSAT.SDTE                ');
    tmp_ALL.SQL.Add( '    AND GAWRKSAT.YN = ''Y''                          ');
    tmp_ALL.SQL.Add( '    GROUP BY GAWRKSDT.ID                             ');
    tmp_ALL.SQL.Add( ' ) E                                                 '); //* 근태일수 테이블의 사용년차 횟수*/
    tmp_ALL.SQL.Add( ' WHERE A.ID *= B.ID                                  ');
    tmp_ALL.SQL.Add( ' AND	 A.ID *= C.ID                                  ');
    tmp_ALL.SQL.Add( ' AND	 A.ID *= E.ID                                  ');
    Memo1.Text := Tmp_All.SQL.Text;
    tmp_ALL.Open;
    Result := True;

  finally
    Screen.Cursor := crDefault;
  end;
end;



function TGA5900S.year_month_compute1 : Boolean;
var
  f    : Double;
  chki : Double;
begin
  Try
    Screen.Cursor := crHourGlass;

    Result := False;
    tmp_ALL.SQL.Clear;
    tmp_ALL.SQL.Add( ' SELECT A.ID,                                     ');
    tmp_ALL.SQL.Add( '   A.IN_DTE,                                      ');
    tmp_ALL.SQL.Add( '   A.RET_DTE,                                     ');
    tmp_ALL.SQL.Add( '   A.JOBTYPE_CD,                                  ');
    tmp_ALL.SQL.Add( '   A.POSRK_CD,                                    ');
    tmp_ALL.SQL.Add( '   A.DEPT_CD,                                     ');
    tmp_ALL.SQL.Add( '   A.COST_UNT_CD,                                 ');
    tmp_ALL.SQL.Add( '   ISNULL(A.PTM_WKTM,0) PTM_WKTM,                 ');
    tmp_ALL.SQL.Add( '   CASE ISNULL(DTE01,0) WHEN 0 THEN 0 ELSE 1 END DTE01 , ');
    tmp_ALL.SQL.Add( '   CASE ISNULL(DTE02,0) WHEN 0 THEN 0 ELSE 1 END DTE02 , ');
    tmp_ALL.SQL.Add( '   CASE ISNULL(DTE03,0) WHEN 0 THEN 0 ELSE 1 END DTE03 , ');
    tmp_ALL.SQL.Add( '   CASE ISNULL(DTE04,0) WHEN 0 THEN 0 ELSE 1 END DTE04 , ');
    tmp_ALL.SQL.Add( '   CASE ISNULL(DTE05,0) WHEN 0 THEN 0 ELSE 1 END DTE05 , ');
    tmp_ALL.SQL.Add( '   CASE ISNULL(DTE06,0) WHEN 0 THEN 0 ELSE 1 END DTE06 , ');
    tmp_ALL.SQL.Add( '   CASE ISNULL(DTE07,0) WHEN 0 THEN 0 ELSE 1 END DTE07 , ');
    tmp_ALL.SQL.Add( '   CASE ISNULL(DTE08,0) WHEN 0 THEN 0 ELSE 1 END DTE08 , ');
    tmp_ALL.SQL.Add( '   CASE ISNULL(DTE09,0) WHEN 0 THEN 0 ELSE 1 END DTE09 , ');
    tmp_ALL.SQL.Add( '   CASE ISNULL(DTE10,0) WHEN 0 THEN 0 ELSE 1 END DTE10 , ');
    tmp_ALL.SQL.Add( '   CASE ISNULL(DTE11,0) WHEN 0 THEN 0 ELSE 1 END DTE11 , ');
    tmp_ALL.SQL.Add( '   CASE ISNULL(DTE12,0) WHEN 0 THEN 0 ELSE 1 END DTE12 , ');
    tmp_ALL.SQL.Add( '   C.CNT YMVAC_USE,		                            ');             //*사용월차*/
    tmp_ALL.SQL.Add( '   E.CNT YRVAC_USE,		                            ');             //*사용년차*/
    tmp_ALL.SQL.Add( '   CONVERT(INTEGER, DATEDIFF(YY, CONVERT(DATETIME, ''' + se_Year1.Text + ''', 102), CONVERT(DATETIME, ''' + se_Year1.Text + ''', 102))) WORK_TERM, ');
    tmp_ALL.SQL.Add( '   CONVERT(VARCHAR(4), GETDATE(), 102) YYYY       ');
    tmp_ALL.SQL.Add( ' FROM                                             ');
    tmp_ALL.SQL.Add( ' (                                                ');
    tmp_ALL.SQL.Add( '    SELECT                                        ');
    tmp_ALL.SQL.Add( '        ID,IN_DTE,RET_DTE,JOBTYPE_CD,POSRK_CD,DEPT_CD,COST_UNT_CD,PTM_WKTM ');
    tmp_ALL.SQL.Add( '    FROM GAINSAMT                                 ');
    tmp_ALL.SQL.Add( '    WHERE ID IN                                   ');
    tmp_ALL.SQL.Add( '    (                                             ');
    tmp_ALL.SQL.Add( '        SELECT ID                                 ');
    tmp_ALL.SQL.Add( '          FROM  GAINSAMT                          ');
    tmp_ALL.SQL.Add( '          WHERE	1 = 1 ');
    tmp_ALL.SQL.Add( '          AND  JOBTYPE_CD IN (''61'')                                                  ');
    tmp_ALL.SQL.Add( '        AND (RET_DTE IS NULL OR RET_DTE >= ''' + se_Year1.Text + '09'')                                 ');
    tmp_ALL.SQL.Add( '        AND IN_DTE <= ''' + IntToStr(StrToInt(se_Year1.Text) + 1) + '''                                 ');
    tmp_ALL.SQL.Add( '     )               '                 );
    tmp_ALL.SQL.Add( ' ) A,                '                 );        //* 인사기본정보의 사번 */
    tmp_ALL.SQL.Add( ' (                   '                 );
    tmp_ALL.SQL.Add( '    SELECT           '                 );
    tmp_ALL.SQL.Add( '        A.ID,        '                 );
    tmp_ALL.SQL.Add( '        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''01'' THEN 1 END) DTE01, ');
    tmp_ALL.SQL.Add( '        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''02'' THEN 1 END) DTE02, ');
    tmp_ALL.SQL.Add( '        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''03'' THEN 1 END) DTE03, ');
    tmp_ALL.SQL.Add( '        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''04'' THEN 1 END) DTE04, ');
    tmp_ALL.SQL.Add( '        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''05'' THEN 1 END) DTE05, ');
    tmp_ALL.SQL.Add( '        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''06'' THEN 1 END) DTE06, ');
    tmp_ALL.SQL.Add( '        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''07'' THEN 1 END) DTE07, ');
    tmp_ALL.SQL.Add( '        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''08'' THEN 1 END) DTE08, ');
    tmp_ALL.SQL.Add( '        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''09'' THEN 1 END) DTE09, ');
    tmp_ALL.SQL.Add( '        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''10'' THEN 1 END) DTE10, ');
    tmp_ALL.SQL.Add( '        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''11'' THEN 1 END) DTE11, ');
    tmp_ALL.SQL.Add( '        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''12'' THEN 1 END) DTE12  ');
    tmp_ALL.SQL.Add( '    FROM (SELECT DISTINCT GAWRKSDT.*   ');
    tmp_ALL.SQL.Add( '    FROM GAWRKSDT,GAWRKSAT                                      ');
    tmp_ALL.SQL.Add( '    WHERE GAWRKSDT.DTE LIKE ''' + se_Year1.Text + '%''          ');
    tmp_ALL.SQL.Add( '    AND GAWRKSDT.CLS_CD IN (''01'',''05'',''13'',''14'',''15'') '); //*병가  결근 휴직 정직 대기 */
    tmp_ALL.SQL.Add( '    AND GAWRKSDT.ID = GAWRKSAT.ID                     '          );
    tmp_ALL.SQL.Add( '    AND GAWRKSDT.CLS_CD = GAWRKSAT.CLS_CD             '          );
    tmp_ALL.SQL.Add( '    AND GAWRKSDT.SDTE = GAWRKSAT.SDTE                 '          );
    tmp_ALL.SQL.Add( '    AND GAWRKSAT.YN = ''Y''                           '          );
    tmp_ALL.SQL.Add( '    ) A GROUP BY ID                                 '          );
    tmp_ALL.SQL.Add( ' ) B,                                                 ' );//* 근태일수 테이블의 병가,결근에 대한 월차발생 여부 */
    tmp_ALL.SQL.Add( ' (                                                    ' );
    tmp_ALL.SQL.Add( '    SELECT                                            ' );
    tmp_ALL.SQL.Add( '        GAWRKSDT.ID, COUNT(GAWRKSDT.ID) CNT           ' );
    tmp_ALL.SQL.Add( '    FROM GAWRKSDT,GAWRKSAT                            ' );
    tmp_ALL.SQL.Add( '    WHERE GAWRKSDT.CLS_CD = ''03''                    ' );
    tmp_ALL.SQL.Add( '    AND GAWRKSDT.DTE LIKE ''' + se_Year1.Text + '%''  ' );
    tmp_ALL.SQL.Add( '    AND GAWRKSDT.ID = GAWRKSAT.ID                     ' );
    tmp_ALL.SQL.Add( '    AND GAWRKSDT.CLS_CD = GAWRKSAT.CLS_CD             ' );
    tmp_ALL.SQL.Add( '    AND GAWRKSDT.SDTE = GAWRKSAT.SDTE                 ' );
    tmp_ALL.SQL.Add( '    AND GAWRKSAT.YN = ''Y''                           ' );
    tmp_ALL.SQL.Add( '    GROUP BY GAWRKSDT.ID                              ' );
    tmp_ALL.SQL.Add( ' ) C,                                                 ' ); //* 근태일수 테이블의 사용월차 횟수 */
    tmp_ALL.SQL.Add( ' (                                                    ' );
    tmp_ALL.SQL.Add( '    SELECT                                            ' );
    tmp_ALL.SQL.Add( '          GAWRKSDT.ID, COUNT(GAWRKSDT.ID) CNT FROM GAWRKSDT,GAWRKSAT ');
    tmp_ALL.SQL.Add( '    WHERE GAWRKSDT.CLS_CD = ''04''                   ');
    tmp_ALL.SQL.Add( '    AND GAWRKSDT.DTE LIKE ''' + se_Year1.Text + '%'' ');
    tmp_ALL.SQL.Add( '    AND GAWRKSDT.ID = GAWRKSAT.ID                    ');
    tmp_ALL.SQL.Add( '    AND GAWRKSDT.CLS_CD = GAWRKSAT.CLS_CD            ');
    tmp_ALL.SQL.Add( '    AND GAWRKSDT.SDTE = GAWRKSAT.SDTE                ');
    tmp_ALL.SQL.Add( '    AND GAWRKSAT.YN = ''Y''                          ');
    tmp_ALL.SQL.Add( '    GROUP BY GAWRKSDT.ID                             ');
    tmp_ALL.SQL.Add( ' ) E                                                 '); //* 근태일수 테이블의 사용년차 횟수*/
    tmp_ALL.SQL.Add( ' WHERE A.ID *= B.ID                                  ');
    tmp_ALL.SQL.Add( ' AND	 A.ID *= C.ID                                  ');
    tmp_ALL.SQL.Add( ' AND	 A.ID *= E.ID                                  ');

    Memo1.Text := Tmp_All.SQL.Text;
    tmp_ALL.Open;
    Result := True;

  finally
    Screen.Cursor := crDefault;
  end;
end;



//------------------------------------------------------------------------------
// 전체 년월차계산                                                       *
//------------------------------------------------------------------------------
function TGA5900S.year_month_compute_2(SID : String) : Boolean;
var
  f    : Double;
  chki : Double;
begin
  Try
    Search_Query.SQL.Clear;
    Search_Query.SQL.Add( ' SELECT A.ID,                                     ');
    Search_Query.SQL.Add( '   A.IN_DTE,                                      ');
    Search_Query.SQL.Add( '   A.RET_DTE,                                     ');
    Search_Query.SQL.Add( '   A.JOBTYPE_CD,                                  ');
    Search_Query.SQL.Add( '   A.POSRK_CD,                                    ');
    Search_Query.SQL.Add( '   A.DEPT_CD,                                     ');
    Search_Query.SQL.Add( '   A.COST_UNT_CD,                                 ');
    Search_Query.SQL.Add( '   ISNULL(A.PTM_WKTM,0) PTM_WKTM,                 ');
    Search_Query.SQL.Add( '    DTE01 , ');
    Search_Query.SQL.Add( '    DTE02 , ');
    Search_Query.SQL.Add( '    DTE03 , ');
    Search_Query.SQL.Add( '    DTE04 , ');
    Search_Query.SQL.Add( '    DTE05 , ');
    Search_Query.SQL.Add( '    DTE06 , ');
    Search_Query.SQL.Add( '    DTE07 , ');
    Search_Query.SQL.Add( '    DTE08 , ');
    Search_Query.SQL.Add( '    DTE09 , ');
    Search_Query.SQL.Add( '    DTE10 , ');
    Search_Query.SQL.Add( '    DTE11 , ');
    Search_Query.SQL.Add( '    DTE12 , ');
    Search_Query.SQL.Add( '   C.CNT YMVAC_USE,		                            ');             //*사용월차*/
    Search_Query.SQL.Add( '   E.CNT YRVAC_USE,		                            ');             //*사용년차*/
    Search_Query.SQL.Add( '   CONVERT(INTEGER, DATEDIFF(YY, CONVERT(DATETIME, ''' + se_Year1.Text + ''', 102), CONVERT(DATETIME, ''' + se_Year1.Text + ''', 102))) WORK_TERM, ');
    Search_Query.SQL.Add( '   CONVERT(VARCHAR(4), GETDATE(), 102) YYYY       ');
    Search_Query.SQL.Add( ' FROM                                             ');
    Search_Query.SQL.Add( ' (                                                ');
    Search_Query.SQL.Add( '    SELECT                                        ');
    Search_Query.SQL.Add( '        ID,IN_DTE,RET_DTE,JOBTYPE_CD,POSRK_CD,DEPT_CD,COST_UNT_CD,PTM_WKTM ');
    Search_Query.SQL.Add( '    FROM GAINSAMT                                 ');
    Search_Query.SQL.Add( '    WHERE ID IN                                   ');
    Search_Query.SQL.Add( '    (                                             ');
    Search_Query.SQL.Add( '        SELECT ID                                 ');
    Search_Query.SQL.Add( '          FROM  GAINSAMT                          ');
    Search_Query.SQL.Add( '          WHERE	((DEPT_CD <> ''BOH'') OR ( DEPT_CD = ''BOH'' AND BLN_DTE > ''' + se_Year1.Text + ''' )) ');
    Search_Query.SQL.Add( '          AND  JOBTYPE_CD IN (''02'',''04'',''14'',''31'',''32'',''33'',''34'',''35'',''36'',''37'',    ');
    Search_Query.SQL.Add( '            ''38'',''40'',''43'',''71'',''72'',''73'',''74'',''75'',''76'',''77'',               ');
    Search_Query.SQL.Add( '            ''81'',''48'',''46'',''47'',''97'',''61'')                                                  ');
    Search_Query.SQL.Add( '        AND (RET_DTE IS NULL OR RET_DTE >= ''' + se_Year1.Text + ''')                                   ');
    Search_Query.SQL.Add( '        AND IN_DTE <= ''' + se_Year1.Text + '''                                                         ');
    Search_Query.SQL.Add( '        AND ID = ' + '''' + Trim(SID) + ''' ');
    Search_Query.SQL.Add( '        AND ID NOT IN                                                                                   ');
    Search_Query.SQL.Add( '        (                                                                                               ');
    Search_Query.SQL.Add( '            SELECT B.ID                                                                                 ');
    Search_Query.SQL.Add( '            FROM GAAPOINT A,                                                                            ');
    Search_Query.SQL.Add( '                 (SELECT ID, MAX(DTE) DTE FROM GAAPOINT WHERE DTE <= ''' + se_Year1.Text + '''          ');
    Search_Query.SQL.Add( '                  AND ID IN ( SELECT ID FROM GAINSAMT WHERE BLN_DTE >= ''' + se_Year1.Text + ''' AND RET_DTE IS NULL) ');
    Search_Query.SQL.Add( '                  GROUP BY ID         ');
    Search_Query.SQL.Add( '                      ) B             ');
    Search_Query.SQL.Add( '            WHERE A.BLN_CD = ''BOH''  ');
    Search_Query.SQL.Add( '            AND A.ID  = B.ID          ');
    Search_Query.SQL.Add( '            AND A.DTE = B.DTE         ');
    Search_Query.SQL.Add( '        )            '                 );
    Search_Query.SQL.Add( '     )               '                 );
    Search_Query.SQL.Add( ' ) A,                '                 );        //* 인사기본정보의 사번 */
    Search_Query.SQL.Add( ' (                   '                 );
    Search_Query.SQL.Add( '    SELECT           '                 );
    Search_Query.SQL.Add( '        A.ID, '                 );
    Search_Query.SQL.Add( '        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''01'' THEN 1 END) DTE01, ');
    Search_Query.SQL.Add( '        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''02'' THEN 1 END) DTE02, ');
    Search_Query.SQL.Add( '        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''03'' THEN 1 END) DTE03, ');
    Search_Query.SQL.Add( '        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''04'' THEN 1 END) DTE04, ');
    Search_Query.SQL.Add( '        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''05'' THEN 1 END) DTE05, ');
    Search_Query.SQL.Add( '        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''06'' THEN 1 END) DTE06, ');
    Search_Query.SQL.Add( '        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''07'' THEN 1 END) DTE07, ');
    Search_Query.SQL.Add( '        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''08'' THEN 1 END) DTE08, ');
    Search_Query.SQL.Add( '        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''09'' THEN 1 END) DTE09, ');
    Search_Query.SQL.Add( '        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''10'' THEN 1 END) DTE10, ');
    Search_Query.SQL.Add( '        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''11'' THEN 1 END) DTE11, ');
    Search_Query.SQL.Add( '        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''12'' THEN 1 END) DTE12  ');
    Search_Query.SQL.Add( '    FROM ( SELECT DISTINCT GAWRKSDT.*   ');
    Search_Query.SQL.Add( '    FROM GAWRKSDT,GAWRKSAT                                      ');
    Search_Query.SQL.Add( '    WHERE GAWRKSDT.DTE >= ''' + se_Year1.Text + '0701'' AND GAWRKSDT.DTE <= ''' + se_Year1.Text + '1231''  ');
    //Search_Query.SQL.Add( '    WHERE GAWRKSDT.DTE LIKE ''' + se_Year1.Text + '%''          ');
    Search_Query.SQL.Add( '    AND GAWRKSDT.CLS_CD IN (''01'',''05'',''13'',''14'',''15'') '); //*병가  결근 휴직 정직 대기 */
    Search_Query.SQL.Add( '    AND GAWRKSDT.ID = GAWRKSAT.ID                     '          );
    Search_Query.SQL.Add( '    AND GAWRKSDT.CLS_CD = GAWRKSAT.CLS_CD             '          );
    Search_Query.SQL.Add( '    AND GAWRKSDT.SDTE = GAWRKSAT.SDTE                 '          );
    Search_Query.SQL.Add( '    AND GAWRKSAT.YN = ''Y'' ) A GROUP BY ID                               '          );
    Search_Query.SQL.Add( ' ) B,                                                 ' );//* 근태일수 테이블의 병가,결근에 대한 월차발생 여부 */
    Search_Query.SQL.Add( ' (                                                    ' );
    Search_Query.SQL.Add( '    SELECT                                            ' );
    Search_Query.SQL.Add( '        GAWRKSDT.ID, COUNT(GAWRKSDT.ID) CNT           ' );
    Search_Query.SQL.Add( '    FROM GAWRKSDT,GAWRKSAT                            ' );
    Search_Query.SQL.Add( '    WHERE GAWRKSDT.CLS_CD = ''03''                    ' );
    //Search_Query.SQL.Add( '    AND GAWRKSDT.DTE LIKE ''' + se_Year1.Text + '%''  ' );
    Search_Query.SQL.Add( '    AND GAWRKSDT.DTE >= ''' + se_Year1.Text + '0701'' AND GAWRKSDT.DTE <= ''' + se_Year1.Text + '1231''  ');
    Search_Query.SQL.Add( '    AND GAWRKSDT.ID = GAWRKSAT.ID                     ' );
    Search_Query.SQL.Add( '    AND GAWRKSDT.CLS_CD = GAWRKSAT.CLS_CD             ' );
    Search_Query.SQL.Add( '    AND GAWRKSDT.SDTE = GAWRKSAT.SDTE                 ' );
    Search_Query.SQL.Add( '    AND GAWRKSAT.YN = ''Y''                           ' );
    Search_Query.SQL.Add( '    GROUP BY GAWRKSDT.ID                              ' );
    Search_Query.SQL.Add( ' ) C,                                                 ' ); //* 근태일수 테이블의 사용월차 횟수 */
    Search_Query.SQL.Add( ' (                                                    ' );
    Search_Query.SQL.Add( '    SELECT                                            ' );
    Search_Query.SQL.Add( '          GAWRKSDT.ID, COUNT(GAWRKSDT.ID) CNT FROM GAWRKSDT,GAWRKSAT ');
    Search_Query.SQL.Add( '    WHERE GAWRKSDT.CLS_CD = ''04''                   ');
    //Search_Query.SQL.Add( '    AND GAWRKSDT.DTE LIKE ''' + se_Year1.Text + '%'' ');
    Search_Query.SQL.Add( '    AND GAWRKSDT.DTE >= ''' + se_Year1.Text + '0701'' AND GAWRKSDT.DTE <= ''' + se_Year1.Text + '1231''  ');
    Search_Query.SQL.Add( '    AND GAWRKSDT.ID = GAWRKSAT.ID                    ');
    Search_Query.SQL.Add( '    AND GAWRKSDT.CLS_CD = GAWRKSAT.CLS_CD            ');
    Search_Query.SQL.Add( '    AND GAWRKSDT.SDTE = GAWRKSAT.SDTE                ');
    Search_Query.SQL.Add( '    AND GAWRKSAT.YN = ''Y''                          ');
    Search_Query.SQL.Add( '    GROUP BY GAWRKSDT.ID                             ');
    Search_Query.SQL.Add( ' ) E                                                 '); //* 근태일수 테이블의 사용년차 횟수*/
    Search_Query.SQL.Add( ' WHERE A.ID *= B.ID                                  ');
    Search_Query.SQL.Add( ' AND	 A.ID *= C.ID                                  ');
    Search_Query.SQL.Add( ' AND	 A.ID *= E.ID                                  ');
    Memo1.Text := Tmp_All.SQL.Text;
    Search_Query.Open;
    with Search_Query do
    begin
        dte_sum2 := 0;
(*
        dte_sum2 := FieldByName('DTE01').AsInteger  +
                   FieldByName('DTE02').AsInteger  +
                   FieldByName('DTE03').AsInteger  +
                   FieldByName('DTE04').AsInteger  +
                   FieldByName('DTE05').AsInteger  +
                   FieldByName('DTE06').AsInteger  +
*)
        dte_sum2 := FieldByName('DTE07').AsInteger  +
                   FieldByName('DTE08').AsInteger  +
                   FieldByName('DTE09').AsInteger  +
                   FieldByName('DTE10').AsInteger  +
                   FieldByName('DTE11').AsInteger  +
                   FieldByName('DTE12').AsInteger;
    end;
     	if ( dte_sum2 = 0 ) then
					fn_get_ymvac_occr22_2                         // 발생연월차를 구한다
      else
      begin
        	fn_get_ymvac_occr2_2;                           // 발생월차를 구한다
        	fn_get_use_day2_2;                              // 발생연차를 구한다
      end;


  finally
    Screen.Cursor := crDefault;
  end;
end;

//------------------------------------------------------------------------------
// 근무년 1년 미만자 발생연월차
//------------------------------------------------------------------------------
function TGA5900S.fn_get_ymvac_occr11 : Boolean;
var
  work_month : Double;
  w_sumyca   : Double;
  s_YYMM : String;
begin
  work_month := 0;
  //*월차*/
  w_in_dte_dd := Copy(w_in_dte, 7,2);
  s_YYMM := Copy(w_in_dte, 1,6);
  if (w_in_dte_dd = '01') then
    work_month := 12 - StrToInt(Copy(w_in_dte, 5,2)) + 1
  else
    work_month := 12 - StrToInt(Copy(w_in_dte, 5,2));

  if ( work_month < 0 ) then
    work_month := 0;

(*
  //*근무년 1년 미만자 발생년차 */
  w_sumyca     := round(((work_month / 12.0) * 1000) / 100.0);
  w_ymvac_occr := round((w_sumyca + 0.5) / 10 * 10);

  //w_ymvac_occr := work_month + Trunc(10 * ( work_month / 12));

  w_yrvac_occr := 0;
*)
    w_ymvac_occr := work_month;
    //월차...
    if s_YYMM < '200409' then
    begin
        w_yrvac_occr :=  KRound( 10 * (work_month / 12)) ;
    end
    else
    begin
        //w_yrvac_occr :=  KRound( 15 * (work_month / 12));
        w_yrvac_occr :=  0;
        w_ymvac_occr :=  0;
    end;

    //년차....
    //w_yrvac_occr := 0;
   //* 누진년차 계산 */
    w_a_yrv_occr := 0;

end;

//------------------------------------------------------------------------------
// 근무년 1년 이상자 발생월차 (1~6)  변경사항이 없을경우
//------------------------------------------------------------------------------
function TGA5900S.fn_get_ymvac_occr22_1 : Boolean;
var
  work_month  : Integer;
  dte_cnt1 	  : Integer;
  dte_cnt2 	  : Integer;
  dte_cnt 	  : Integer;
  i_yearcnt 	: Integer;
  work_sumyy1 : Integer;
  i_chkterm 	: Double;
  i_ilja 		  : Double;
  Work_08     : Double;
begin
  work_month  := 0;
  dte_cnt1 	  := 0;
  dte_cnt2 	  := 0;
  dte_cnt 	  := 0;
  i_yearcnt 	:= 0;
  work_sumyy1 := 0;
  i_chkterm 	:= 0;
  i_ilja 		  := 0;
  Work_08     := 0;

  w_ymvac_occr := 6;     ///월차

  //Work_08     := 180 - Trunc(180 * 0.8); //8할...  36일
  Work_08     := Trunc(180 * 0.8);

  ///년차 연차계산 */
  if dte_sum1_1 <= Work_08 then
      w_yrvac_occr := w_yrvac_occr + 5
  else
      w_yrvac_occr := w_yrvac_occr + 0;

  //* 누진년차 계산 */
  work_sumyy1 := StrToInt(se_Year1.Text) - StrToInt(Copy(w_in_dte, 1,4)) - 1;

  if (Copy(w_in_dte, 5,2) = '01') And (Copy(w_in_dte, 7,2) = '01') then
  begin
    work_sumyy1  := work_sumyy1 + 1;
    w_a_yrv_occr := work_sumyy1
  end
  else
    w_a_yrv_occr := work_sumyy1;

end;


//------------------------------------------------------------------------------
// 근무년 1년 이상자 발생월차 (7 ~)    근태사항이 없는경우
//------------------------------------------------------------------------------
function TGA5900S.fn_get_ymvac_occr22_2 : Boolean;
var
  work_month  : Integer;
  dte_cnt1 	  : Integer;
  dte_cnt2 	  : Integer;
  dte_cnt 	  : Integer;
  i_yearcnt 	: Integer;
  work_sumyy1 : Integer;
  i_chkterm 	: Double;
  i_ilja,Work_08 	: Double;
begin
  work_month  := 0;
  dte_cnt1 	  := 0;
  dte_cnt2 	  := 0;
  dte_cnt 	  := 0;
  i_yearcnt 	:= 0;
  work_sumyy1 := 0;
  i_chkterm 	:= 0;
  i_ilja 		  := 0;


  Work_08     := Trunc(180 * 0.8); //8할...
  //Work_08     := 180 - Trunc(180 * 0.8); //8할...

  if dte_sum2_1 <= Work_08 then
  begin
      //월차..
      w_ymvac_occr := w_ymvac_occr + 6;
      //년차..
      w_yrvac_occr := w_yrvac_occr + 5  - dte_sum2;
  end
  else
  begin
      w_ymvac_occr := w_ymvac_occr + 0;
      w_yrvac_occr := w_yrvac_occr + 0;
  end;

  //* 누진년차 계산 */
  work_sumyy1 := StrToInt(se_Year1.Text) - StrToInt(Copy(w_in_dte, 1,4)) - 1;

  if (Copy(w_in_dte, 5,2) = '01') And (Copy(w_in_dte, 7,2) = '01') then
  begin
    work_sumyy1  := work_sumyy1 + 1;
    w_a_yrv_occr := work_sumyy1;
  end
  else
    w_a_yrv_occr := work_sumyy1;
end;



//------------------------------------------------------------------------------
// 근무년 1년 미만자 발생월차
//------------------------------------------------------------------------------
function TGA5900S.fn_get_ymvac_occr1 : Boolean;
var
  i          : Integer;
  ifrom      : Integer;
  ito        : Integer;
  work_month : Integer;
  w_sumyca   : Double;
  s_YYMM     : String;
begin
  i           := 0;
  ifrom       := 0;
  ito         := 0;
  work_month  := 0;

  //* 기본월차 12에서 dte배열 합을 빼서 발생월차를 구한다 */
  for i:= 0 to 11 do
    w_ymvac_occr := w_ymvac_occr + tmp_INSA_1.FieldByName('DTE0''' + IntToStr(i) + '''').AsInteger;


  s_YYMM := Copy(w_in_dte, 1,6);

  if ( Copy(w_in_dte, 7, 2) = '01' ) then
    work_month := 12 - StrToInt(Copy(w_in_dte, 4,2)) + 1
  else
    work_month := 12 - StrToInt(Copy(w_in_dte, 4,2));
(*
  w_ymvac_occr := work_month-w_ymvac_occr;

  //* 년차 계산 */
  //w_sumyca     := ((work_month/12.0)*1000)/100.0;
  //w_yrvac_occr := (w_sumyca+0.5)/10*10;

  w_sumyca     := round(((work_month / 12.0) * 1000) / 100.0);
  w_ymvac_occr := round((w_sumyca + 0.5) / 10 * 10);
*)
    w_ymvac_occr := work_month;
    //월차...

    if s_YYMM < '200409' then
    begin
        w_yrvac_occr :=  KRound( 10 * (work_month / 12)) ;
    end
    else
    begin
        w_ymvac_occr :=  0;
        w_yrvac_occr :=  0;
    end;
  //* 누진년차 계산 */
  w_a_yrv_occr := 0;

end;


// 월단위 근태사용 내역 확인 갯수 확인
function TGA5900S.Month_Use_Day(SID,SDTE,EDTE,MAX_MONTH : String) : Integer;
var
    iResult,i : Integer;
begin
  iResult := 0;
  with Temp_Query do
  begin
    Sql.Clear;
    Sql.Add('   SELECT  GAWRKSDT.ID  ID,                                   ');
    Sql.Add('      SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN ''01'' THEN 1 END) DTE01, ');
    Sql.Add('      SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN ''02'' THEN 1 END) DTE02, ');
    Sql.Add('      SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN ''03'' THEN 1 END) DTE03, ');
    Sql.Add('      SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN ''04'' THEN 1 END) DTE04, ');
    Sql.Add('      SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN ''05'' THEN 1 END) DTE05, ');
    Sql.Add('      SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN ''06'' THEN 1 END) DTE06, ');
    Sql.Add('      SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN ''07'' THEN 1 END) DTE07, ');
    Sql.Add('      SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN ''08'' THEN 1 END) DTE08, ');
    Sql.Add('      SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN ''09'' THEN 1 END) DTE09, ');
    Sql.Add('      SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN ''10'' THEN 1 END) DTE10, ');
    Sql.Add('      SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN ''11'' THEN 1 END) DTE11, ');
    Sql.Add('      SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN ''12'' THEN 1 END) DTE12  ');
    Sql.Add('   FROM GAWRKSDT, GAWRKSAT                                                ');
    Sql.Add('   WHERE GAWRKSDT.DTE >= ''' + Trim(SDTE) + '''  AND  GAWRKSDT.DTE < ''' + Trim(EDTE) + '''     ');
    Sql.Add('   AND GAWRKSDT.CLS_CD IN (''01'',''05'',''13'',''14'',''15'')  		      ' );      //병가  결근 휴직 정직 대기 */
    Sql.Add('   AND GAWRKSDT.ID = ''' + SID + '''                                     ' );
    Sql.Add('   AND GAWRKSDT.CLS_CD = GAWRKSAT.CLS_CD                                  ');
    Sql.Add('   AND GAWRKSDT.SDTE = GAWRKSAT.SDTE                                      ');
    Sql.Add('   AND GAWRKSAT.YN = ''Y''                                                ');
    Sql.Add('   GROUP BY GAWRKSDT.ID                                                   ');
    Open;
    for i := 1 to  StrToInt(MAX_MONTH) do
    begin
      iResult := iResult + Fields[i].AsInteger;
    end;
  end;

end;


//------------------------------------------------------------------------------
// 근무년 1년 이상자 발생월차 1~6월
//------------------------------------------------------------------------------
function TGA5900S.fn_get_ymvac_occr2 : Boolean;
var
  work_month  : Integer;
  dte_cnt1 	  : Integer;
  dte_cnt2 	  : Integer;
  dte_cnt 	  : Integer;
  i_yearcnt 	: Integer;
  work_sumyy1 : Integer;
  i_chkterm 	: Double;
  i_ilja,Work_08 		  : Double;
begin
  work_month  := 0;
  dte_cnt1 	  := 0;
  dte_cnt2 	  := 0;
  dte_cnt 	  := 0;
  i_yearcnt 	:= 0;
  work_sumyy1 := 0;
  i_chkterm 	:= 0;
  i_ilja 		  := 0;

  //*월차*/
  //w_ymvac_occr := 12;
  Work_08     := Trunc(180 * 0.8); //8할...
  //Work_08     := 180 - Trunc(180 * 0.8); //8할...
  //월차..
  w_ymvac_occr := 6 - dte_sum1;

  if w_ymvac_occr < 0 then w_ymvac_occr := 0;


  if dte_sum1_1 <= Work_08 then
  begin
      w_yrvac_occr :=  5;
  end
  else
  begin
      w_yrvac_occr := 0;
  end;


  //* 연차계산 */
  //w_yrvac_occr := 10;

  //* 누진년차 계산 */
  work_sumyy1 := StrToInt(se_Year1.Text) - StrToInt(Copy(w_in_dte, 1,4)) - 1;
  if ( Copy(w_in_dte, 5,2) = '01') And (Copy(w_in_dte, 7,2) = '01' ) then
  begin
    work_sumyy1  := work_sumyy1 + 1;
    w_a_yrv_occr := work_sumyy1;
  end
  else
    w_a_yrv_occr := work_sumyy1;

end;



//------------------------------------------------------------------------------
// 근무년 1년 이상자 발생월차
//------------------------------------------------------------------------------
function TGA5900S.fn_get_ymvac_occr2_2 : Boolean;
var
  work_month  : Integer;
  dte_cnt1 	  : Integer;
  dte_cnt2 	  : Integer;
  dte_cnt 	  : Integer;
  i_yearcnt 	: Integer;
  work_sumyy1 : Integer;
  i_chkterm 	: Double;
  i_ilja,Work_08 		  : Double;
begin
  work_month  := 0;
  dte_cnt1 	  := 0;
  dte_cnt2 	  := 0;
  dte_cnt 	  := 0;
  i_yearcnt 	:= 0;
  work_sumyy1 := 0;
  i_chkterm 	:= 0;
  i_ilja 		  := 0;

  //*월차*/
  //w_ymvac_occr := 12;

  Work_08     := Trunc(180 * 0.8); //8할...
  //Work_08     := 180 - Trunc(180 * 0.8); //8할...

  if dte_sum2_1 <= Work_08 then
  begin
      w_yrvac_occr := w_yrvac_occr + 5 - dte_sum2 ;
      w_ymvac_occr := w_ymvac_occr + 6 ;
  end
  else
  begin
      w_ymvac_occr := w_ymvac_occr + 0 ;
      w_yrvac_occr := w_yrvac_occr + 0;
  end;


  //* 연차계산 */
  //w_yrvac_occr := 10;

  //* 누진년차 계산 */
  work_sumyy1 := StrToInt(se_Year1.Text) - StrToInt(Copy(w_in_dte, 1,4)) - 1;
  if ( Copy(w_in_dte, 5,2) = '01') And (Copy(w_in_dte, 7,2) = '01' ) then
  begin
    work_sumyy1  := work_sumyy1 + 1;
    w_a_yrv_occr := work_sumyy1;
  end
  else
    w_a_yrv_occr := work_sumyy1;
end;
//------------------------------------------------------------------------------
// 근무년 1년 이상자 발생년차
//------------------------------------------------------------------------------
function TGA5900S.fn_get_use_day2 : Boolean;
var
	dte_cnt1 	  : Integer;
	dte_cnt2 	  : Integer;
	dte_cnt 	  : Integer;
	i_yearcnt 	: Integer;
	work_sumyy1 : Integer;
 	i_chkterm 	: Double;
 	i_ilja 	    : Double;
begin
	dte_cnt1 	  := 0;
	dte_cnt2 	  := 0;
	dte_cnt 	  := 0;
	i_yearcnt 	:= 0;
	work_sumyy1 := 0;
 	i_chkterm 	:= 0;
 	i_ilja 	    := 0;

  //* 근태테이블의 일자와 발령의 일자사이의 겹쳐지는 일수를 구한다 */
  //* dte_cnt1 근태 총일수, dte_cnt2 겹쳐지는 일수 */
  tmp_CNT.SQL.Clear;
  tmp_CNT.SQL.Text := ' SELECT COUNT(A.DTE) CNT '
                     +' FROM GAWRKSDT A, GAWRKSAT B '
                     +' WHERE A.ID = ''' + w_id + ''' '
                     +' AND A.DTE >= ''' + se_Year1.Text + '0101'' AND A.DTE < ''' + se_Year1.Text + '0701'''
                     //+' AND A.DTE LIKE ''' + se_Year1.Text + '%'' '
                     +' AND A.CLS_CD IN (''05'',''13'') '
                     +' AND A.ID = B.ID  '
                     +' AND A.CLS_CD = B.CLS_CD '
                     +' AND A.SDTE = B.SDTE '
                     +' AND B.YN = ''Y'' ';
  tmp_CNT.Open;

  dte_cnt1 := tmp_CNT.FieldByName('CNT').AsInteger;

  i_chkterm := w_work_term * 0.8;
  i_ilja    := w_work_term - dte_cnt1;
(*
  if (w_work_term = i_ilja) then
    w_yrvac_occr := 10
  else
  begin
    //if ((w_work_term > i_ilja) AND (i_chkterm < i_ilja)) then
    //  w_yrvac_occr := 8
    //else
    // w_yrvac_occr := 0;
  end;
*)
  //* 누진년차 계산 */
  work_sumyy1 := StrToInt(se_Year1.Text) - StrToInt(Copy(w_in_dte, 1,4)) - 1;
  if ( Copy(w_in_dte, 5,2) = '01') And (Copy(w_in_dte, 7,2) = '01' ) then
  begin
    work_sumyy1  := work_sumyy1 + 1;
    w_a_yrv_occr := work_sumyy1;
  end
  else
    w_a_yrv_occr := work_sumyy1;

end;


//------------------------------------------------------------------------------
// 근무년 1년 이상자 발생년차
//------------------------------------------------------------------------------
function TGA5900S.fn_get_use_day2_2 : Boolean;
var
	dte_cnt1 	  : Integer;
	dte_cnt2 	  : Integer;
	dte_cnt 	  : Integer;
	i_yearcnt 	: Integer;
	work_sumyy1 : Integer;
 	i_chkterm 	: Double;
 	i_ilja 	    : Double;
begin
	dte_cnt1 	  := 0;
	dte_cnt2 	  := 0;
	dte_cnt 	  := 0;
	i_yearcnt 	:= 0;
	work_sumyy1 := 0;
 	i_chkterm 	:= 0;
 	i_ilja 	    := 0;

  //* 근태테이블의 일자와 발령의 일자사이의 겹쳐지는 일수를 구한다 */
  //* dte_cnt1 근태 총일수, dte_cnt2 겹쳐지는 일수 */
  tmp_CNT.SQL.Clear;
  tmp_CNT.SQL.Text := ' SELECT COUNT(A.DTE) CNT '
                     +' FROM GAWRKSDT A, GAWRKSAT B '
                     +' WHERE A.ID = ''' + w_id + ''' '
                     +' AND A.DTE >= ''' + se_Year1.Text + '0701'' AND A.DTE < ''' + se_Year1.Text + '1231'''
                     //+' AND A.DTE LIKE ''' + se_Year1.Text + '%'' '
                     +' AND A.CLS_CD IN (''05'',''13'') '
                     +' AND A.ID = B.ID  '
                     +' AND A.CLS_CD = B.CLS_CD '
                     +' AND A.SDTE = B.SDTE '
                     +' AND B.YN = ''Y'' ';
  tmp_CNT.Open;

  dte_cnt1 := tmp_CNT.FieldByName('CNT').AsInteger;

  i_chkterm := w_work_term * 0.8;
  i_ilja    := w_work_term - dte_cnt1;
(*
  if (w_work_term = i_ilja) then
    w_yrvac_occr := 10
  else
  begin
    if ((w_work_term > i_ilja) AND (i_chkterm < i_ilja)) then
      w_yrvac_occr := 8
    else
      w_yrvac_occr := 0;
  end;
*)  
  //* 누진년차 계산 */
  work_sumyy1 := StrToInt(se_Year1.Text) - StrToInt(Copy(w_in_dte, 1,4)) - 1;
  if ( Copy(w_in_dte, 5,2) = '01') And (Copy(w_in_dte, 7,2) = '01' ) then
  begin
    work_sumyy1  := work_sumyy1 + 1;
    w_a_yrv_occr := work_sumyy1;
  end
  else
    w_a_yrv_occr := work_sumyy1;
end;


//------------------------------------------------------------------------------
// 전역변수 초기화
//------------------------------------------------------------------------------
procedure TGA5900S.Prc_Clear_Var;
begin
  w_ymvac_occr   := 0;
  w_yrvac_occr   := 0;
  w_a_yrv_occr   := 0;

  w_cmvac_occr   := 0;
  w_crvac_occr   := 0;
  w_c_yrv_occr   := 0;

  w_ymvac_use    := 0;
  w_yrvac_use    := 0;
  w_a_yrv_use    := 0;
  w_ymvac_pydy   := 0;
  w_yrvac_pydy   := 0;
  w_a_yrv_pydy   := 0;
  w_work_term    := 0;
  w_appoint_cnt  := 0;

  w_ptm_wktm     := 0;
  w_time         := 0;

  w_yr           := '';
  w_flag         := '';
  w_yymmdd       := '';
  w_yymmdd1      := '';
  w_id           := '';
  w_in_dte       := '';  
  w_in_dte_yy    := '';
  w_in_dte_mm    := '';  
  w_in_dte_dd    := '';
  w_ret_dte      := '';
  w_edit_id      := '';  
  w_jobtype_cd   := '';  
  w_posrk_cd     := '';  
  w_dept_cd      := '';
  w_cost_unt_cd  := '';  
  w_sysyyyy      := '';
end;

procedure TGA5900S.ed_NAMEKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  sString : String;
begin
   if (Key = VK_Return) and (Length(Trim(ed_NAME.Text)) > 0) then
   begin
     Try
       Screen.Cursor := crHourGlass;

       GA1001S := TGA1001S.Create(Self);
       GA1001S.CDSetnm.Close;
       GA1001S.CDSetnm.SQL.Clear;

       sString := ' SELECT '
                 +'    ID,	        '    //*Y*/	/*개인번호*/
                 +'    NM,		      '    //*성명*/
                 +'    SSN,		    '    //*주민등록번호*/
                 +'    JOBTYPE_CD,	'    //*현재직종코드*/
                 +'    POSRK_CD,	  '    //*현재직급코드*/
                 +'    DEPT_CD,    '
                 +'    RET_DTE     '
                 +'FROM GAINSAMT   '
                 +'WHERE NM LIKE ''' + Trim(ed_NAME.Text)+'%'''
                 +'   OR ID LIKE ''' + Trim(ed_NAME.Text)+'%''';

       GA1001S.CDSetnm.SQL.Text := sString;
       GA1001S.CDSetnm.Open;

       if GA1001S.CDSetnm.IsEmpty then
       begin
          ShowMessage('동일명이 없습니다 !');
          GA1001S.Free;
          Exit;
       end;

       //동명이인이 없을경우 조회한다
       if ( GA1001S.CDSetnm.RecordCount = 1 ) then
       begin
         ed_ID.Text      := GA1001S.CDSetnm.FieldByName('ID').AsString;
         ed_NAME.Text    := GA1001S.CDSetnm.FieldByName('NM').AsString;
         GA1001S.Free;
       end
       else
       begin//동명이인이 있을 경우 화면을 띄운다
       if GA1001S.ShowModal = mrOk then
       begin
         ed_ID.Text      := GA1001S.CDSetnm.FieldByName('ID').AsString;
         ed_NAME.Text    := GA1001S.CDSetnm.FieldByName('NM').AsString;
         GA1001S.Free;
       end;
       end;
       
       CDSetnm.SQL.Clear;
       CDSetnm.SQL.Text := 'SELECT * FROM GAINSAMT WHERE ID = ''' + Trim(ed_ID.Text) + ''' ';
       CDSetnm.Open;

       if CDSetnm.IsEmpty then
       begin
         Screen.Cursor := crDefault;
         ShowMessage('인사정보에 등록되지 않은 사원입니다 !');
         ed_ID.SetFocus;
         Exit;
       end;

       if CDSetnm.FieldByName('ID').AsString = 'BOH' then
       begin
         Screen.Cursor := crDefault;
         ShowMessage('소속이 보라매병원입니다 !');
         ed_ID.SetFocus;
         Exit;
       end;

       bbt_inputClick(Sender);
       
     finally
       Screen.Cursor := crDefault;
     end;
   end;
end;

procedure TGA5900S.DBGrid2DblClick(Sender: TObject);
begin
  if CDSetReport.IsEmpty then
    Exit;

  Try
    Screen.Cursor := crHourGlass;

    if GA1000S = nil then
    begin
      GA1000S := TGA1000S.create(Application); //인사기본정보화면을 활성화

      GA1000S.ed_ID.Text := CDSetReport.FieldByName('ID').AsString;
      GA1000S.bbt_findClick(Sender);
      GA1000S.show;
    end
    else
    begin
      GA1000S.WindowState := wsNormal;

      GA1000S.CDSetnm.Active:= False;
      GA1000S.ed_ID.Text := CDSetReport.FieldByName('ID').AsString;
      GA1000S.bbt_findClick(Sender);
      GA1000S.Show;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;



procedure TGA5900S.bbn_EXCELClick(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
begin
  if CDSet2.IsEmpty then   exit;
  CDSToExcel(CDSet2);
end;


procedure TGA5900S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F12 then
  begin
    if Memo1.Visible = False then Memo1.Visible := True
    else Memo1.Visible := False;
  end;
end;

procedure TGA5900S.stgrid1DrawCell(Sender: TObject; ACol, ARow: Integer;
  Rect: TRect; State: TGridDrawState);
var
  iX, iY : Integer;
begin
  iY := Rect.Top + 4;

  // 가운데 정렬
  if (ARow >= 0) and ((ACol <= 21)) then
  begin
    StringGrid_DrawCell(Sender,ACol, ARow,Rect,1);
  end;
end;


procedure TGA5900S.Clear_AdvString_Grid;
var
  nCol,nRow : Integer;
begin
  stgrid1.RowCount := 5;
  for nCol := 0 to stgrid1.ColCount - 1 do
  begin
    For nrow := 2 to stgrid1.RowCount - 1 do
    begin
      stgrid1.Cells[nCol,nRow] := '';
    end;
  end;
  stgrid2.RowCount := 5;
  for nCol := 0 to stgrid2.ColCount - 1 do
  begin
    For nrow := 2 to stgrid2.RowCount - 1 do
    begin
      stgrid2.Cells[nCol,nRow] := '';
    end;
  end;
end;

procedure TGA5900S.String_Grid2_Title_Setting;
var
  nCol : Integer;
begin
    With stgrid2 do
    begin

      MergeCells(0,0,1,2);
      Cells[0,1] := '순번';

      MergeCells(1,0,1,2);
      Cells[1,1] := '개인번호';

      MergeCells(2,0,1,2);
      Cells[2,1] := '성명';

      MergeCells(3,0,1,2);
      Cells[3,1] := '입사일';

      MergeCells(4,0,1,2);
      Cells[4,1] := '근무부서';

      MergeCells(5,0,3,1);
      Cells[5,0] := '발생년월차';

      MergeCells(8,0,3,1);
      Cells[8,0] := '사용년월차';

      MergeCells(11,0,3,1);
      Cells[11,0] := '지급년월차';

      Cells[ 5,1] := '발생년차';
      Cells[ 6,1] := '발생누진차';
      Cells[ 7,1] := '발생계';
      Cells[ 8,1] := '사용년차';
      Cells[ 9,1] := '사용누진차';
      Cells[10,1] := '사용계';
      Cells[11,1] := '년차지급';
      Cells[12,1] := '누진차지급';
      Cells[13,1] := '지급계';
      MergeCells(14,0,1,2);
      Cells[14,1] := '보존계';
      MergeCells(15,0,1,2);
      Cells[15,1] := '총계';
      Cells[16,1] := '포상월차';
      Cells[17,1] := '단시간년월차시간';
      Cells[18,1] := '사용일';
    end;
    For nCol := 0 to stgrid2.ColCount - 1 do
    begin
      AutoSizeGridColumnSync(stgrid2,nCol);
    end;
    stgrid2.ColWidths[stgrid2.ColCount - 2] := 0;
    stgrid2.ColWidths[stgrid2.ColCount - 1] := 0;
end;

procedure TGA5900S.stgrid2DrawCell(Sender: TObject; ACol, ARow: Integer;
  Rect: TRect; State: TGridDrawState);
begin
  // 가운데 정렬
  if (ARow >= 0) and ((ACol >= 0)) then
  begin
    StringGrid_DrawCell(Sender,ACol, ARow,Rect,1);
  end;
end;

procedure TGA5900S.BitBtn2Click(Sender: TObject);
var
  cnt,cnt1 : Integer;
  sCls,sDTE,sAPP_CLS,sAPP_DTE,sAPP_EDTE,sString,sString1, sString2, cmp_ID : String;
  label JUMP1;
  label JUMP2;
begin
  if (rg_1.ItemIndex = 1) then
  begin
    if (cb_deptcd1.Text = '')  then
    begin
      ShowMessage('소속부서를 선택하세요 !');
      Exit;
    end;
  end;

  try
    Clear_AdvString_Grid;
    ltbx1.Clear;
    ltbx2.Clear;

    pl_Wait.Visible := True;
    Label17.Caption := '자료조회 중 입니다...';
    Application.ProcessMessages;

    Screen.Cursor := crHourGlass ;//모래시계시작
    CDSet2.Active:= False;
    //소속부서
    if (rg_3.ItemIndex = 1) then
    begin
      // 일반직
      //----------------------------------------------------------------------
      // Description	: 년월차 현황을 조회한다. (부서 일반직)
      // Relational Table: GAINSAMT, GAPWKSTT
      //----------------------------------------------------------------------
      if rg_4.ItemIndex = 0 then
      begin
        CDSet2.SQL.Clear;
        CDSet2.SQL.Add(' SELECT A.ID ID, A.NM NM, A.IN_DTE IN_DTE, ');
        CDSet2.SQL.Add('        B.JOBTYPE_CD JOBTYPE_CD, B.POSRK_CD POSRK_CD, ');
        CDSet2.SQL.Add('        B.DEPT_CD DEPT_CD, B.COST_UNT_CD COST_UNT_CD, ');
        CDSet2.SQL.Add('        C.DTE DTE, C.CLS_CD CLS_CD, C.SDTE APPDTE, ');
        CDSet2.SQL.Add('        C.EDTE APPEDTE, C.CLS_CD APPCLS_CD, ');
        CDSet2.SQL.Add('        E.SERIALNO  SERIALNO, '              );

        CDSet2.SQL.Add('        ISNULL(B.YMVAC_OCCR,0) YMVAC_OCCR, ');
        CDSet2.SQL.Add('        ISNULL(B.YRVAC_OCCR,0) YRVAC_OCCR, ');
        CDSet2.SQL.Add('        ISNULL(B.A_YRV_OCCR,0) A_YRV_OCCR, ');
        CDSet2.SQL.Add('        ISNULL(B.YMVAC_OCCR + B.YRVAC_OCCR + B.A_YRV_OCCR,0) TOTAL_CNT1, ');
        CDSet2.SQL.Add('        ISNULL(B.CMVAC_OCCR,0) CMVAC_OCCR, ');
        CDSet2.SQL.Add('        ISNULL(B.CRVAC_OCCR,0) CRVAC_OCCR, ');
        CDSet2.SQL.Add('        ISNULL(B.C_YRV_OCCR,0) C_YRV_OCCR, ');
        CDSet2.SQL.Add('        ISNULL(B.CMVAC_OCCR+B.CRVAC_OCCR+B.C_YRV_OCCR,0) CTOTAL_CNT, ');
        CDSet2.SQL.Add('        ISNULL(B.PRVAC_OCCR,0) PRVAC_OCCR, ');
        CDSet2.SQL.Add('        ISNULL(B.YMVAC_USE,0)  YMVAC_USE, ' );
        CDSet2.SQL.Add('        ISNULL(B.YRVAC_USE,0)  YRVAC_USE, ' );
        CDSet2.SQL.Add('        ISNULL(B.A_YRV_USE,0)  A_YRV_USE, ' );
        CDSet2.SQL.Add('        ISNULL(B.YMVAC_USE+B.YRVAC_USE+B.A_YRV_USE,0) TOTAL_CNT2, ');
        CDSet2.SQL.Add('        ISNULL(B.YMVAC_PYDY,0) YMVAC_PYDY, ');
        CDSet2.SQL.Add('        ISNULL(B.YRVAC_PYDY,0) YRVAC_PYDY, ');
        CDSet2.SQL.Add('        ISNULL(B.A_YRV_PYDY,0) A_YRV_PYDY, ');
        CDSet2.SQL.Add('        ISNULL(B.YMVAC_PYDY+B.YRVAC_PYDY+B.A_YRV_PYDY,0) TOTAL_CNT3, ');
        CDSet2.SQL.Add('        ISNULL(B.YMVAC_OCCR+B.YRVAC_OCCR+B.A_YRV_OCCR+B.YMVAC_USE+B.YRVAC_USE+B.A_YRV_USE+B.YMVAC_PYDY+B.YRVAC_PYDY+B.A_YRV_PYDY,0) TOTAL_CNT4, ');
        CDSet2.SQL.Add('        ISNULL(B.TIME,0) TIME '            );
        CDSet2.SQL.Add(' FROM  GAINSAMT A, '                       );
        CDSet2.SQL.Add(' ( SELECT B.YR, B.ID, B.JOBTYPE_CD JOBTYPE_CD, ');
        CDSet2.SQL.Add('          B.POSRK_CD POSRK_CD, B.DEPT_CD DEPT_CD, ');
        CDSet2.SQL.Add('          B.COST_UNT_CD   COST_UNT_CD, '           );
        CDSet2.SQL.Add('          ISNULL(B.YMVAC_OCCR,0)  YMVAC_OCCR, '    );
        CDSet2.SQL.Add('          ISNULL(B.YRVAC_OCCR,0)  YRVAC_OCCR, '    );
        CDSet2.SQL.Add('          ISNULL(B.A_YRV_OCCR,0)  A_YRV_OCCR, '    );
        CDSet2.SQL.Add('          ISNULL(B.CMVAC_OCCR,0)  CMVAC_OCCR, '    );
        CDSet2.SQL.Add('          ISNULL(B.CRVAC_OCCR,0)  CRVAC_OCCR, '    );
        CDSet2.SQL.Add('          ISNULL(B.C_YRV_OCCR,0)  C_YRV_OCCR, '    );
        CDSet2.SQL.Add('          ISNULL(B.PRVAC_OCCR,0)  PRVAC_OCCR, '    );
        CDSet2.SQL.Add('          ISNULL(B.YMVAC_USE,0)   YMVAC_USE,  '    );
        CDSet2.SQL.Add('          ISNULL(B.YRVAC_USE,0)   YRVAC_USE,  '    );
        CDSet2.SQL.Add('          ISNULL(B.A_YRV_USE,0)   A_YRV_USE,  '    );
        CDSet2.SQL.Add('          ISNULL(B.YMVAC_PYDY,0)  YMVAC_PYDY, '    );
        CDSet2.SQL.Add('          ISNULL(B.YRVAC_PYDY,0)  YRVAC_PYDY, '    );
        CDSet2.SQL.Add('          ISNULL(B.A_YRV_PYDY,0)  A_YRV_PYDY, '    );
        CDSet2.SQL.Add('          ISNULL(B.TIME,0)        TIME  '          );
        CDSet2.SQL.Add('    FROM GAPWKSTT B  '                             );
        CDSet2.SQL.Add('    WHERE B.YR = ''' + se_Year.Text + ''' '        );
        CDSet2.SQL.Add('    AND B.DEPT_CD = ''' + cb_deptcd1.ColumnItems[cb_deptcd1.ItemIndex,1] + ''' ' );
        CDSet2.SQL.Add(' ) B, '                                            ); 
        CDSet2.SQL.Add(' ( SELECT  C.ID, '                                 );
        CDSet2.SQL.Add('           SUBSTRING(C.DTE,5,2)||''/''||SUBSTRING(C.DTE,7,2) DTE, '); 
        CDSet2.SQL.Add('           C.CLS_CD, A.EDTE,  C.SDTE '             );
        CDSet2.SQL.Add('    FROM GAWRKSDT C , GAWRKSAT A '                 );
        CDSet2.SQL.Add('    WHERE C.CLS_CD IN (''01'',''03'',''04'',''05'',''13'',''14'',''15'') ');
        CDSet2.SQL.Add('    AND C.DTE LIKE ''' + se_Year2.Text + ''' '  );
        CDSet2.SQL.Add('    AND C.ID = A.ID '                          );
        CDSet2.SQL.Add('    AND C.CLS_CD = A.CLS_CD '                  );
        CDSet2.SQL.Add('    AND C.SDTE = A.SDTE  '                     );
        CDSet2.SQL.Add('    AND A.YN = ''Y'' '                         );
        CDSet2.SQL.Add('  ) C, CCDEPART E  '                           );
        CDSet2.SQL.Add(' WHERE B.ID *= A.ID '                          );
        CDSet2.SQL.Add(' AND B.ID   *= C.ID '                          );
        CDSet2.SQL.Add(' AND A.DEPT_CD = ''' + cb_deptcd1.ColumnItems[cb_deptcd1.ItemIndex,1]  + ''' ' );
        CDSet2.SQL.Add(' AND B.DEPT_CD = E.DEPT_CD '                   );
        CDSet2.SQL.Add(' AND B.JOBTYPE_CD <> ''61'' '                  );
        CDSet2.SQL.Add(' ORDER BY A.ID , C.CLS_CD, C.DTE '             );
        //Memo1.Text := CDSet2.SQL.Text;
        CDSet2.Open;
      end
      // 단시간
      //----------------------------------------------------------------------
      // Description	: 년월차 현황을 조회한다. (부서 단시간)
      // Relational Table: GAINSAMT, GAPWKSTT
      //----------------------------------------------------------------------
      else
      begin
        CDSet2.SQL.Clear;
        CDSet2.SQL.Text := ' SELECT A.ID ID, A.NM NM, A.IN_DTE IN_DTE, '
                          +'        B.JOBTYPE_CD JOBTYPE_CD, B.POSRK_CD POSRK_CD, '
                          +'        B.DEPT_CD DEPT_CD, B.COST_UNT_CD COST_UNT_CD, '
                          +'        C.DTE DTE, C.CLS_CD CLS_CD, C.SDTE APPDTE, '
                          +'        C.EDTE APPEDTE, C.CLS_CD APPCLS_CD, '
                          +'        E.SERIALNO  SERIALNO, '
                          +'        ISNULL(B.YMVAC_OCCR,0) YMVAC_OCCR, '
                          +'        ISNULL(B.YRVAC_OCCR,0) YRVAC_OCCR, '
                          +'        ISNULL(B.A_YRV_OCCR,0) A_YRV_OCCR, '
                          +'        ISNULL(B.YMVAC_OCCR+B.YRVAC_OCCR+B.A_YRV_OCCR,0) TOTAL_CNT1, '
                          +'        ISNULL(B.CMVAC_OCCR,0) CMVAC_OCCR, '
                          +'        ISNULL(B.CRVAC_OCCR,0) CRVAC_OCCR, '
                          +'        ISNULL(B.C_YRV_OCCR,0) C_YRV_OCCR, '
                          +'        ISNULL(B.CMVAC_OCCR+B.CRVAC_OCCR+B.C_YRV_OCCR,0) CTOTAL_CNT, '
                          +'        ISNULL(B.PRVAC_OCCR,0) PRVAC_OCCR, '
                          +'        ISNULL(B.YMVAC_USE,0)  YMVAC_USE, '
                          +'        ISNULL(B.YRVAC_USE,0)  YRVAC_USE, '
                          +'        ISNULL(B.A_YRV_USE,0)  A_YRV_USE, '
                          +'        ISNULL(B.YMVAC_USE+B.YRVAC_USE+B.A_YRV_USE,0) TOTAL_CNT2, '
                          +'        ISNULL(B.YMVAC_PYDY,0) YMVAC_PYDY, '
                          +'        ISNULL(B.YRVAC_PYDY,0) YRVAC_PYDY, '
                          +'        ISNULL(B.A_YRV_PYDY,0) A_YRV_PYDY, '
                          +'        ISNULL(B.YMVAC_PYDY+B.YRVAC_PYDY+B.A_YRV_PYDY,0) TOTAL_CNT3, '
                          +'        ISNULL(B.YMVAC_OCCR+B.YRVAC_OCCR+B.A_YRV_OCCR+B.YMVAC_USE+B.YRVAC_USE+B.A_YRV_USE+B.YMVAC_PYDY+B.YRVAC_PYDY+B.A_YRV_PYDY,0) TOTAL_CNT4, '
                          +'        ISNULL(B.TIME,0) TIME '
                          +' FROM  GAINSAMT A, '
                          +' ( SELECT B.YR, B.ID, B.JOBTYPE_CD JOBTYPE_CD, '
                          +'          B.POSRK_CD POSRK_CD, B.DEPT_CD DEPT_CD, '
                          +'          B.COST_UNT_CD   COST_UNT_CD, '
                          +'          ISNULL(B.YMVAC_OCCR,0)  YMVAC_OCCR, '
                          +'          ISNULL(B.YRVAC_OCCR,0)  YRVAC_OCCR, '
                          +'          ISNULL(B.A_YRV_OCCR,0)  A_YRV_OCCR, '
                          +'          ISNULL(B.CMVAC_OCCR,0)  CMVAC_OCCR, '
                          +'          ISNULL(B.CRVAC_OCCR,0)  CRVAC_OCCR, '
                          +'          ISNULL(B.C_YRV_OCCR,0)  C_YRV_OCCR, '
                          +'          ISNULL(B.PRVAC_OCCR,0)  PRVAC_OCCR, '
                          +'          ISNULL(B.YMVAC_USE,0)   YMVAC_USE,  '
                          +'          ISNULL(B.YRVAC_USE,0)   YRVAC_USE,  '
                          +'          ISNULL(B.A_YRV_USE,0)   A_YRV_USE,  '
                          +'          ISNULL(B.YMVAC_PYDY,0)  YMVAC_PYDY, '
                          +'          ISNULL(B.YRVAC_PYDY,0)  YRVAC_PYDY, '
                          +'          ISNULL(B.A_YRV_PYDY,0)  A_YRV_PYDY, '
                          +'          ISNULL(B.TIME,0)        TIME  '
                          +'    FROM GAPWKSTT B  '
                          +'    WHERE B.YR = ''' + se_Year2.Text + '''  '
                          +'    AND B.DEPT_CD = ''' + cb_deptcd1.ColumnItems[cb_deptcd1.ItemIndex,1] + ''' '
                          +' ) B, '
                          +' ( SELECT  C.ID, '
                          +'           SUBSTRING(C.DTE,5,2)||''/''||SUBSTRING(C.DTE,7,2) DTE, '
                          +'           C.CLS_CD, A.EDTE,  C.SDTE '
                          +'    FROM GAWRKSDT C , GAWRKSAT A '
                          +'    WHERE C.CLS_CD IN (''01'',''03'',''04'',''05'',''13'',''14'',''15'') '
                          +'    AND C.DTE LIKE ''' + se_Year2.Text + ''' '
                          +'    AND C.ID = A.ID '
                          +'    AND C.CLS_CD = A.CLS_CD '
                          +'    AND C.SDTE = A.SDTE  '
                          +'    AND A.YN = ''Y'' '
                          +'  ) C, CCDEPART E  '
                          +' WHERE B.ID *= A.ID '
                          +' AND B.ID   *= C.ID '
                          +' AND A.DEPT_CD = ''' + cb_deptcd1.ColumnItems[cb_deptcd1.ItemIndex,1]  + ''' '
                          +' AND B.DEPT_CD = E.DEPT_CD '
                          +' AND B.JOBTYPE_CD = ''61'' '
                          +' ORDER BY A.ID , C.CLS_CD, C.DTE ';

        CDSet2.Open;
      end;
    end
    //전부서
    else if (rg_3.ItemIndex = 0) then
    begin
      // 일반직
      //----------------------------------------------------------------------
      // Description	: 년월차 현황을 조회한다. (전체 일반직)
      // Relational Table: GAINSAMT, GAPWKSTT
      //----------------------------------------------------------------------
      if rg_4.ItemIndex = 0 then
      begin
        CDSet2.SQL.Clear;
        CDSet2.SQL.Add(' SELECT A.ID ID, A.NM NM, A.IN_DTE IN_DTE, ');
        CDSet2.SQL.Add(  '        B.JOBTYPE_CD JOBTYPE_CD, B.POSRK_CD POSRK_CD, ');
        CDSet2.SQL.Add(  '        B.DEPT_CD DEPT_CD, B.COST_UNT_CD COST_UNT_CD, ');
        CDSet2.SQL.Add(  '        C.DTE DTE, C.CLS_CD CLS_CD, C.SDTE APPDTE, '   );
        CDSet2.SQL.Add(  '        C.EDTE APPEDTE, C.CLS_CD APPCLS_CD, '          );
        CDSet2.SQL.Add(  '        E.SERIALNO  SERIALNO, '                        );
        CDSet2.SQL.Add(  '        ISNULL(B.YMVAC_OCCR,0) YMVAC_OCCR, '           );
        CDSet2.SQL.Add(  '        ISNULL(B.YRVAC_OCCR,0) YRVAC_OCCR, '           );
        CDSet2.SQL.Add(  '        ISNULL(B.A_YRV_OCCR,0) A_YRV_OCCR, '           );
        CDSet2.SQL.Add(  '        ISNULL(B.YMVAC_OCCR+B.YRVAC_OCCR+B.A_YRV_OCCR,0) TOTAL_CNT1, ');
        CDSet2.SQL.Add('          ISNULL(B.CMVAC_OCCR,0) CMVAC_OCCR, ');
        CDSet2.SQL.Add('          ISNULL(B.CRVAC_OCCR,0) CRVAC_OCCR, ');
        CDSet2.SQL.Add('          ISNULL(B.C_YRV_OCCR,0) C_YRV_OCCR, ');
        CDSet2.SQL.Add(  '        ISNULL(B.CMVAC_OCCR+B.CRVAC_OCCR+B.C_YRV_OCCR,0) CTOTAL_CNT, ');
        CDSet2.SQL.Add(  '        ISNULL(B.PRVAC_OCCR,0) PRVAC_OCCR, '           );
        CDSet2.SQL.Add(  '        ISNULL(B.YMVAC_USE,0)  YMVAC_USE, '            );
        CDSet2.SQL.Add(  '        ISNULL(B.YRVAC_USE,0)  YRVAC_USE, '            );
        CDSet2.SQL.Add(  '        ISNULL(B.A_YRV_USE,0)  A_YRV_USE, '            );
        CDSet2.SQL.Add(  '        ISNULL(B.YMVAC_USE+B.YRVAC_USE+B.A_YRV_USE,0) TOTAL_CNT2, ');
        CDSet2.SQL.Add(  '        ISNULL(B.YMVAC_PYDY,0) YMVAC_PYDY, '           );
        CDSet2.SQL.Add(  '        ISNULL(B.YRVAC_PYDY,0) YRVAC_PYDY, '           );
        CDSet2.SQL.Add(  '        ISNULL(B.A_YRV_PYDY,0) A_YRV_PYDY, '           );
        CDSet2.SQL.Add(  '        ISNULL(B.YMVAC_PYDY+B.YRVAC_PYDY+B.A_YRV_PYDY,0) TOTAL_CNT3, ');
        CDSet2.SQL.Add(  '        ISNULL(B.YMVAC_OCCR+B.YRVAC_OCCR+B.A_YRV_OCCR+B.YMVAC_USE+B.YRVAC_USE+B.A_YRV_USE+B.YMVAC_PYDY+B.YRVAC_PYDY+B.A_YRV_PYDY,0) TOTAL_CNT4, ');
        CDSet2.SQL.Add(  '        ISNULL(B.TIME,0) TIME '                        );
        CDSet2.SQL.Add(  ' FROM  GAINSAMT A, '                                   );
        CDSet2.SQL.Add(  ' ( SELECT B.YR, B.ID, B.JOBTYPE_CD JOBTYPE_CD, '       );
        CDSet2.SQL.Add(  '          B.POSRK_CD POSRK_CD, B.DEPT_CD DEPT_CD, '    );
        CDSet2.SQL.Add(  '          B.COST_UNT_CD   COST_UNT_CD, '               );
        CDSet2.SQL.Add(  '          ISNULL(B.YMVAC_OCCR,0)  YMVAC_OCCR, '        );
        CDSet2.SQL.Add(  '          ISNULL(B.YRVAC_OCCR,0)  YRVAC_OCCR, '        );
        CDSet2.SQL.Add(  '          ISNULL(B.A_YRV_OCCR,0)  A_YRV_OCCR, '        );
        CDSet2.SQL.Add(  '          ISNULL(B.CMVAC_OCCR,0)  CMVAC_OCCR, ');
        CDSet2.SQL.Add(  '          ISNULL(B.CRVAC_OCCR,0)  CRVAC_OCCR, ');
        CDSet2.SQL.Add(  '          ISNULL(B.C_YRV_OCCR,0)  C_YRV_OCCR, ');
        CDSet2.SQL.Add(  '          ISNULL(B.PRVAC_OCCR,0)  PRVAC_OCCR, '        );
        CDSet2.SQL.Add(  '          ISNULL(B.YMVAC_USE,0)   YMVAC_USE,  '        );
        CDSet2.SQL.Add(  '          ISNULL(B.YRVAC_USE,0)   YRVAC_USE,  '        );
        CDSet2.SQL.Add(  '          ISNULL(B.A_YRV_USE,0)   A_YRV_USE,  '        );
        CDSet2.SQL.Add(  '          ISNULL(B.YMVAC_PYDY,0)  YMVAC_PYDY, '        );
        CDSet2.SQL.Add(  '          ISNULL(B.YRVAC_PYDY,0)  YRVAC_PYDY, '        );
        CDSet2.SQL.Add(  '          ISNULL(B.A_YRV_PYDY,0)  A_YRV_PYDY, '        );
        CDSet2.SQL.Add(  '          ISNULL(B.TIME,0)        TIME  '              );
        CDSet2.SQL.Add(  '    FROM GAPWKSTT B  '                                 );
        CDSet2.SQL.Add(  '    WHERE B.YR = ''' + se_Year2.Text + ''' '            );
        CDSet2.SQL.Add(  ' ) B, '                                                );
        CDSet2.SQL.Add(  ' ( SELECT  C.ID, '                                     );
        CDSet2.SQL.Add(  '           SUBSTRING(C.DTE,5,2)||''/''||SUBSTRING(C.DTE,7,2) DTE, ');
        CDSet2.SQL.Add(  '           C.CLS_CD, A.EDTE,  C.SDTE '                 );
        CDSet2.SQL.Add(  '    FROM GAWRKSDT C , GAWRKSAT A '                     );
        CDSet2.SQL.Add(  '    WHERE C.CLS_CD IN (''01'',''03'',''04'',''05'',''13'',''14'',''15'') ');
        CDSet2.SQL.Add(  '    AND C.DTE LIKE ''' + se_Year2.Text + ''' '          );
        CDSet2.SQL.Add(  '    AND C.ID = A.ID '                                  );
        CDSet2.SQL.Add(  '    AND C.CLS_CD = A.CLS_CD '                          );
        CDSet2.SQL.Add(  '    AND C.SDTE = A.SDTE  '                             );
        CDSet2.SQL.Add(  '    AND A.YN = ''Y'' '                                 );
        CDSet2.SQL.Add(  '  ) C, CCDEPART E  '                                   );
        CDSet2.SQL.Add(  ' WHERE B.ID *= A.ID '                                  );
        CDSet2.SQL.Add(  ' AND B.ID   *= C.ID '                                  );
        CDSet2.SQL.Add(  ' AND B.DEPT_CD = E.DEPT_CD '                           );
        CDSet2.SQL.Add(  ' AND B.JOBTYPE_CD <> ''61'' '                          );
        CDSet2.SQL.Add(  ' ORDER BY A.ID , C.CLS_CD, C.DTE '                     );
        //Memo1.Text := CDSet2.SQL.Text;
        CDSet2.Open;
      end
      // 단시간
      else
      begin
      //----------------------------------------------------------------------
      // Description	: 년월차 현황을 조회한다. (전체 일반직)
      // Relational Table: GAINSAMT, GAPWKSTT
      //----------------------------------------------------------------------
        CDSet2.SQL.Clear;
        CDSet2.SQL.Add(' SELECT A.ID ID, A.NM NM, A.IN_DTE IN_DTE, ');
        CDSet2.SQL.Add(  '        B.JOBTYPE_CD JOBTYPE_CD, B.POSRK_CD POSRK_CD, ');
        CDSet2.SQL.Add(  '        B.DEPT_CD DEPT_CD, B.COST_UNT_CD COST_UNT_CD, ');
        CDSet2.SQL.Add(  '        C.DTE DTE, C.CLS_CD CLS_CD, C.SDTE APPDTE, '   );
        CDSet2.SQL.Add(  '        C.EDTE APPEDTE, C.CLS_CD APPCLS_CD, '  );
        CDSet2.SQL.Add(  '        E.SERIALNO  SERIALNO, '                );
        CDSet2.SQL.Add(  '        ISNULL(B.YMVAC_OCCR,0) YMVAC_OCCR, '   );
        CDSet2.SQL.Add(  '        ISNULL(B.YRVAC_OCCR,0) YRVAC_OCCR, '   );
        CDSet2.SQL.Add(  '        ISNULL(B.A_YRV_OCCR,0) A_YRV_OCCR, '   );
        CDSet2.SQL.Add(  '        ISNULL(B.YMVAC_OCCR+B.YRVAC_OCCR+B.A_YRV_OCCR,0) TOTAL_CNT1, ');
        CDSet2.SQL.Add(  '        ISNULL(B.CMVAC_OCCR,0) CMVAC_OCCR, ');
        CDSet2.SQL.Add(  '        ISNULL(B.CRVAC_OCCR,0) CRVAC_OCCR, ');
        CDSet2.SQL.Add(  '        ISNULL(B.C_YRV_OCCR,0) C_YRV_OCCR, ');
        CDSet2.SQL.Add(  '        ISNULL(B.CMVAC_OCCR+B.CRVAC_OCCR+B.C_YRV_OCCR,0) CTOTAL_CNT, ');
        CDSet2.SQL.Add(  '        ISNULL(B.PRVAC_OCCR,0) PRVAC_OCCR, '   );
        CDSet2.SQL.Add(  '        ISNULL(B.YMVAC_USE,0)  YMVAC_USE, '    );
        CDSet2.SQL.Add(  '        ISNULL(B.YRVAC_USE,0)  YRVAC_USE, '    );
        CDSet2.SQL.Add(  '        ISNULL(B.A_YRV_USE,0)  A_YRV_USE, '    );
        CDSet2.SQL.Add(  '        ISNULL(B.YMVAC_USE+B.YRVAC_USE+B.A_YRV_USE,0) TOTAL_CNT2, ' );
        CDSet2.SQL.Add(  '        ISNULL(B.YMVAC_PYDY,0) YMVAC_PYDY, '   );
        CDSet2.SQL.Add(  '        ISNULL(B.YRVAC_PYDY,0) YRVAC_PYDY, '   );
        CDSet2.SQL.Add(  '        ISNULL(B.A_YRV_PYDY,0) A_YRV_PYDY, '   );
        CDSet2.SQL.Add(  '        ISNULL(B.YMVAC_PYDY+B.YRVAC_PYDY+B.A_YRV_PYDY,0) TOTAL_CNT3, ');
        CDSet2.SQL.Add(  '        ISNULL(B.YMVAC_OCCR+B.YRVAC_OCCR+B.A_YRV_OCCR+B.YMVAC_USE+B.YRVAC_USE+B.A_YRV_USE+B.YMVAC_PYDY+B.YRVAC_PYDY+B.A_YRV_PYDY,0) TOTAL_CNT4, ');
        CDSet2.SQL.Add(  '        ISNULL(B.TIME,0) TIME '                        );
        CDSet2.SQL.Add(  ' FROM  GAINSAMT A, '                                   );
        CDSet2.SQL.Add(  ' ( SELECT B.YR, B.ID, B.JOBTYPE_CD JOBTYPE_CD, '       );
        CDSet2.SQL.Add(  '          B.POSRK_CD POSRK_CD, B.DEPT_CD DEPT_CD, '    );
        CDSet2.SQL.Add(  '          B.COST_UNT_CD   COST_UNT_CD, '               );
        CDSet2.SQL.Add(  '          ISNULL(B.YMVAC_OCCR,0)  YMVAC_OCCR, '        );
        CDSet2.SQL.Add(  '          ISNULL(B.YRVAC_OCCR,0)  YRVAC_OCCR, '        );
        CDSet2.SQL.Add(  '          ISNULL(B.A_YRV_OCCR,0)  A_YRV_OCCR, '        );
        CDSet2.SQL.Add(  '          ISNULL(B.CMVAC_OCCR,0) CMVAC_OCCR, ');
        CDSet2.SQL.Add(  '          ISNULL(B.CRVAC_OCCR,0) CRVAC_OCCR, ');
        CDSet2.SQL.Add(  '          ISNULL(B.C_YRV_OCCR,0) C_YRV_OCCR, ');
        CDSet2.SQL.Add(  '          ISNULL(B.PRVAC_OCCR,0)  PRVAC_OCCR, '        );
        CDSet2.SQL.Add(  '          ISNULL(B.YMVAC_USE,0)   YMVAC_USE,  '        );
        CDSet2.SQL.Add(  '          ISNULL(B.YRVAC_USE,0)   YRVAC_USE,  '        );
        CDSet2.SQL.Add(  '          ISNULL(B.A_YRV_USE,0)   A_YRV_USE,  '        );
        CDSet2.SQL.Add(  '          ISNULL(B.YMVAC_PYDY,0)  YMVAC_PYDY, '        );
        CDSet2.SQL.Add(  '          ISNULL(B.YRVAC_PYDY,0)  YRVAC_PYDY, '        );
        CDSet2.SQL.Add(  '          ISNULL(B.A_YRV_PYDY,0)  A_YRV_PYDY, '        );
        CDSet2.SQL.Add(  '          ISNULL(B.TIME,0)        TIME  '              );
        CDSet2.SQL.Add(  '    FROM GAPWKSTT B  '                                 );
        CDSet2.SQL.Add(  '    WHERE B.YR = ''' + se_Year2.Text + ''' '            );
        CDSet2.SQL.Add(  ' ) B, '                                                );
        CDSet2.SQL.Add(  ' ( SELECT  C.ID, '                                     );
        CDSet2.SQL.Add(  '           SUBSTRING(C.DTE,5,2)||''/''||SUBSTRING(C.DTE,7,2) DTE, ' );
        CDSet2.SQL.Add(  '           C.CLS_CD, A.EDTE,  C.SDTE '                              );
        CDSet2.SQL.Add(  '    FROM GAWRKSDT C , GAWRKSAT A '                                  );
        CDSet2.SQL.Add(  '    WHERE C.CLS_CD IN (''01'',''03'',''04'',''05'',''13'',''14'',''15'') '  );
        CDSet2.SQL.Add(  '    AND C.DTE LIKE ''' + se_Year2.Text + ''' '          );
        CDSet2.SQL.Add(  '    AND C.ID = A.ID '                                  );
        CDSet2.SQL.Add(  '    AND C.CLS_CD = A.CLS_CD '                          );
        CDSet2.SQL.Add(  '    AND C.SDTE = A.SDTE  '                             );
        CDSet2.SQL.Add(  '    AND A.YN = ''Y'' '                                 );
        CDSet2.SQL.Add(  '  ) C, CCDEPART E  '                                   );
        CDSet2.SQL.Add(  ' WHERE B.ID *= A.ID '                                  );
        CDSet2.SQL.Add(  ' AND B.ID   *= C.ID '                                  );
        CDSet2.SQL.Add(  ' AND B.DEPT_CD = E.DEPT_CD '                           );
        CDSet2.SQL.Add(  ' AND B.JOBTYPE_CD = ''61'' '                           );
        CDSet2.SQL.Add(  ' ORDER BY A.ID , C.CLS_CD, C.DTE '                     );
        //Memo1.Text := CDSet2.SQL.Text;
        CDSet2.Open;
      end;
    end
    // 개인별
    else if (rg_3.ItemIndex = 2) then
    begin
      if CDSetnm_1.IsEmpty then
      begin
        ShowMessage('출력할 대상이 없습니다 !');
        Exit;
      end;

      //----------------------------------------------------------------------
      // Description	: 년월차 현황을 조회한다. (개인별)
      // Relational Table: GAINSAMT, GAPWKSTT
      //----------------------------------------------------------------------
      sString := '';
      With CDSetnm_1 do
      begin
        First;
        while not Eof do
        begin
          sString := sString+''''+FieldByName('ID').AsString+''''+',';
          Next;
        end;

        sString := Copy(sString,1,Length(sString)-1);
        //sString := 'ID in ('+sString+')'
      end;

      CDSet2.SQL.Clear;
      sString2  := ' SELECT A.ID ID, A.NM NM, A.IN_DTE IN_DTE, '
                        +'        B.JOBTYPE_CD JOBTYPE_CD, B.POSRK_CD POSRK_CD, '
                        +'        B.DEPT_CD DEPT_CD, B.COST_UNT_CD COST_UNT_CD, '
                        +'        C.DTE DTE, C.CLS_CD CLS_CD, C.SDTE APPDTE, '
                        +'        C.EDTE APPEDTE, C.CLS_CD APPCLS_CD, '
                        +'        E.SERIALNO  SERIALNO, '
                        +'        ISNULL(B.YMVAC_OCCR,0) YMVAC_OCCR, '
                        +'        ISNULL(B.YRVAC_OCCR,0) YRVAC_OCCR, '
                        +'        ISNULL(B.A_YRV_OCCR,0) A_YRV_OCCR, '
                        +'        ISNULL(B.YMVAC_OCCR+B.YRVAC_OCCR+B.A_YRV_OCCR,0) TOTAL_CNT1, '
                        +'        ISNULL(B.CMVAC_OCCR,0) CMVAC_OCCR, '
                        +'        ISNULL(B.CRVAC_OCCR,0) CRVAC_OCCR, '
                        +'        ISNULL(B.C_YRV_OCCR,0) C_YRV_OCCR, '
                        +'        ISNULL(B.CMVAC_OCCR+B.CRVAC_OCCR+B.C_YRV_OCCR,0) TOTAL_CNT3, '
                        +'        ISNULL(B.PRVAC_OCCR,0) PRVAC_OCCR, '
                        +'        ISNULL(B.YMVAC_USE,0)  YMVAC_USE, '
                        +'        ISNULL(B.YRVAC_USE,0)  YRVAC_USE, '
                        +'        ISNULL(B.A_YRV_USE,0)  A_YRV_USE, '
                        +'        ISNULL(B.YMVAC_USE+B.YRVAC_USE+B.A_YRV_USE,0) TOTAL_CNT2, '
                        +'        ISNULL(B.YMVAC_PYDY,0) YMVAC_PYDY, '
                        +'        ISNULL(B.YRVAC_PYDY,0) YRVAC_PYDY, '
                        +'        ISNULL(B.A_YRV_PYDY,0) A_YRV_PYDY, '
                        +'        ISNULL(B.YMVAC_PYDY+B.YRVAC_PYDY+B.A_YRV_PYDY,0) TOTAL_CNT3, '
                        +'        ISNULL(B.YMVAC_OCCR+B.YRVAC_OCCR+B.A_YRV_OCCR+B.YMVAC_USE+B.YRVAC_USE+B.A_YRV_USE+B.YMVAC_PYDY+B.YRVAC_PYDY+B.A_YRV_PYDY,0) TOTAL_CNT4, '
                        +'        ISNULL(B.TIME,0) TIME '
                        +' FROM  GAINSAMT A, '
                        +' ( SELECT B.YR, B.ID, B.JOBTYPE_CD JOBTYPE_CD, '
                        +'          B.POSRK_CD POSRK_CD, B.DEPT_CD DEPT_CD, '
                        +'          B.COST_UNT_CD   COST_UNT_CD, '
                        +'          ISNULL(B.YMVAC_OCCR,0)  YMVAC_OCCR, '
                        +'          ISNULL(B.YRVAC_OCCR,0)  YRVAC_OCCR, '
                        +'          ISNULL(B.A_YRV_OCCR,0)  A_YRV_OCCR, '
                        +'          ISNULL(B.CMVAC_OCCR,0)  CMVAC_OCCR, '
                        +'          ISNULL(B.CRVAC_OCCR,0)  CRVAC_OCCR, '
                        +'          ISNULL(B.C_YRV_OCCR,0)  C_YRV_OCCR, '
                        +'          ISNULL(B.PRVAC_OCCR,0)  PRVAC_OCCR, '
                        +'          ISNULL(B.YMVAC_USE,0)   YMVAC_USE,  '
                        +'          ISNULL(B.YRVAC_USE,0)   YRVAC_USE,  '
                        +'          ISNULL(B.A_YRV_USE,0)   A_YRV_USE,  '
                        +'          ISNULL(B.YMVAC_PYDY,0)  YMVAC_PYDY, '
                        +'          ISNULL(B.YRVAC_PYDY,0)  YRVAC_PYDY, '
                        +'          ISNULL(B.A_YRV_PYDY,0)  A_YRV_PYDY, '
                        +'          ISNULL(B.TIME,0)        TIME  '
                        +'    FROM GAPWKSTT B  '
                        +'    WHERE B.YR = ''' + se_Year2.Text + ''' '
                        +'    AND B.ID IN ( ' + sString + ')'
                        +' ) B, '
                        +' ( SELECT  C.ID, '
                        +'           SUBSTRING(C.DTE,5,2)||''/''||SUBSTRING(C.DTE,7,2) DTE, '
                        +'           C.CLS_CD, A.EDTE,  C.SDTE '
                        +'    FROM GAWRKSDT C , GAWRKSAT A '
                        +'    WHERE C.CLS_CD IN (''01'',''03'',''04'',''05'',''13'',''14'',''15'') '
                        +'    AND C.DTE LIKE ''' + se_Year2.Text + '''  '
                        +'    AND C.ID = A.ID '
                        +'    AND C.CLS_CD = A.CLS_CD '
                        +'    AND C.SDTE = A.SDTE  '
                        +'    AND A.YN = ''Y'' '
                        +'    AND C.ID IN ( ' + sString + ')' 
                        +'  ) C, CCDEPART E  '
                        +' WHERE B.ID *= A.ID '
                        +' AND B.ID   *= C.ID '
                        +' AND B.DEPT_CD = E.DEPT_CD '
                        +' AND B.JOBTYPE_CD <> ''61'' '
                        +' ORDER BY A.ID , C.CLS_CD, C.DTE ';

      if Index_String <> '' then
        sString2 := sString2 + ' ORDER BY ' + Index_String;

      CDSet2.SQL.Text := sString2;
      CDSet2.Open;
    end;

    if CDSet2.IsEmpty then
    begin
      pl_Wait.Visible := False;
      Screen.Cursor := crDefault;
      ShowMessage('자료가 없습니다.');
      Exit;
    end;

    //stgrid1.RowCount := CDSet2.RecordCount+1;
    cnt := 2;
    sString := '';
    cmp_ID := '';
    stgrid2.RowCount := 3;
    cnt1 := 0;
    While not CDSet2.Eof do
    begin
      With stgrid2 do
      begin
        if cmp_ID <> CDSet2.FieldByName('ID').AsString then
        begin
          cmp_ID := CDSet2.FieldByName('ID').AsString;

          Cells[0,cnt] := IntToStr(cnt - 1);
          Cells[1,cnt] := CDSet2.FieldByName('ID').AsString;
          Cells[2,cnt] := CDSet2.FieldByName('NM').AsString;
          Cells[3,cnt] := insertBar(CDSet2.FieldByName('IN_DTE').AsString);
          Cells[4,cnt] := CDSet2.FieldByName('Lu_DEPT_CD').AsString;

          // 발생
          Cells[5,cnt] := CDSet2YRVAC_OCCR.AsString;
          Cells[6,cnt] := CDSet2A_YRV_OCCR.AsString;
          Cells[7,cnt] := CDSet2TOTAL_CNT1.AsString;

          //사용
          Cells[ 8,cnt] := CDSet2YRVAC_USE.AsString;
          Cells[ 9,cnt] := CDSet2A_YRV_USE.AsString;
          Cells[10,cnt] := CDSet2TOTAL_CNT2.AsString;
          //지급
          Cells[11,cnt] := CDSet2YRVAC_PYDY.AsString;
          Cells[12,cnt] := CDSet2A_YRV_PYDY.AsString;
          Cells[13,cnt] := CDSet2TOTAL_CNT3.AsString;
          Cells[14,cnt] := '0';

          //총계
          Cells[15,cnt] := CDSet2TOTAL_CNT4.AsString;
          //포상월차
          Cells[16,cnt] := CDSet2PRVAC_OCCR.AsString;
          //단시간
          Cells[17,cnt] := CDSet2TIME.AsString;

          //직종,직급
          Cells[18,cnt] := CDSet2JOBTYPE_CD.AsString;
          Cells[19,cnt] := '';//CDSet2POSRK_CD.AsString;

          if (sCLS = '13') or (sCLS = '14') or (sCLS = '15') then
          begin
            sString := sString+sDTE;
          end
          else
          begin
            sString := Copy(sString,1,Length(sString) - 2);
            sString1 := Copy(sString1,1,Length(sString1) - 2);
          end;

          if (Length(sString) > 0) and (Length(sString1) > 0) then
          begin
            sString := sString+',' + sString + '(' + IntToStr(cnt1) + ')';
          end
          else if (Length(sString) > 0) and (Length(sString1) = 0) then
          begin
            sString := sString + '(' + IntToStr(cnt1) + ')';
          end
          else if (Length(sString) = 0) and (Length(sString1) > 0) then
          begin
            sString := sString1 + '(' + IntToStr(cnt1) + ')';
          end
          else if (Length(sString) = 0) and (Length(sString1) = 0) then
          begin
            sString := '';
          end;

          if cnt <> 1 then
            Cells[19,cnt - 1] := sString;
          Inc(cnt);

          cnt1 := 0;
          ltbx1.Clear;
          ltbx2.Clear;
          sString := '';
          sString1 := '';
          sCls := '';
          sDTE := '';
          sAPP_CLS := '';
          sAPP_DTE := '';
          sAPP_EDTE := '';
          stgrid2.RowCount := stgrid2.RowCount + 1;
        end;

        if (Length(CDSet2.FieldByName('CLS_CD').AsString) > 0)  and
           (sCls <> CDSet2.FieldByName('CLS_CD').AsString) then
        begin
          sAPP_DTE := '';
          {if (sCLS = '13') or (sCLS = '14') or (sCLS = '15') then
          begin
            sCLS := CDSet2.FieldByName('CLS_CD').AsString;

            if ltbx2.Items.IndexOf(CDSet2.FieldByName('CLS_CD').AsString) < 0 then
            begin
              if Length(sString) > 0 then
              begin
                sString := sString+sDTE+'('+IntToStr(cnt1)+')'+CDSet2.FieldByName('Lu_CLS_CD').AsString+':';
                cnt1 := 0;
              end
              else
                sString := sString+CDSet2.FieldByName('Lu_CLS_CD').AsString+':';
            end;
          end
          else
          }
          begin
            sCLS := CDSet2.FieldByName('CLS_CD').AsString;

            if ltbx2.Items.IndexOf(CDSet2.FieldByName('CLS_CD').AsString) < 0 then
            begin
              if Length(sString) > 0 then
              begin
                sString := sString+'('+IntToStr(cnt1)+')'+CDSet2.FieldByName('Lu_CLS_CD').AsString+':';
                cnt1 := 0;
              end
              else
                sString := sString+CDSet2.FieldByName('Lu_CLS_CD').AsString+':';
            end;
          end;
        end;

        if ltbx2.Items.IndexOf(CDSet2.FieldByName('CLS_CD').AsString) < 0 then
        begin
          ltbx2.Items.Add(CDSet2.FieldByName('CLS_CD').AsString);
        end;

        if (sCLS = '13') or (sCLS = '14') or (sCLS = '15') then
        begin
        {
          if sAPP_DTE <> CDSet2.FieldByName('APPDTE').AsString then
          begin
            if Length(sString) > 0 then
            begin
              sString := sString+'('+IntToStr(cnt1)+')'+CDSet2.FieldByName('Lu_CLS_CD').AsString+':';
              cnt1 := 0;
            end
            else
              sString := sString+CDSet2.FieldByName('Lu_CLS_CD').AsString+':';
          end;
        }
          if sAPP_DTE <> CDSet2.FieldByName('APPDTE').AsString then
          //if cnt1 = 0 then
          begin
            if Length(sAPP_DTE) > 0 then
            begin
              sString := sString+sDte+'('+IntToStr(cnt1)+')'+','+CDSet2.FieldByName('DTE').AsString+'~';
            end
            else
            begin
              sString := sString+CDSet2.FieldByName('DTE').AsString+'~';
            end;

            cnt1 := 0;
            sAPP_DTE := CDSet2.FieldByName('APPDTE').AsString;
          end;
          sDTE := CDSet2.FieldByName('DTE').AsString;
          inc(cnt1);
        end
        else
        begin
          if sDTE <> CDSet2.FieldByName('DTE').AsString then
          begin
            inc(cnt1);

            if Length(CDSet2.FieldByName('DTE').AsString) > 0 then
              sString := sString+CDSet2.FieldByName('DTE').AsString+', ';
            sDTE := CDSet2.FieldByName('DTE').AsString;
          end;
        end;
      end;

      CDSet2.Next;
    end;

    if (sCLS = '13') or (sCLS = '14') or (sCLS = '15') then
    begin
      sString := sString+sDTE;
    end
    else
    begin
      sString := Copy(sString,1,Length(sString)-2);
      sString1 := Copy(sString1,1,Length(sString1)-2);
    end;

    if (Length(sString) > 0) and (Length(sString1) > 0) then
    begin
      sString := sString+','+sString1+'('+IntToStr(cnt1)+')';
    end
    else if (Length(sString) > 0) and (Length(sString1) = 0) then
    begin
      sString := sString+'('+IntToStr(cnt1)+')';
    end
    else if (Length(sString) = 0) and (Length(sString1) > 0) then
    begin
      sString := sString1+'('+IntToStr(cnt1)+')';
    end
    else if (Length(sString) = 0) and (Length(sString1) = 0) then
    begin
      sString := '';
    end;

    //stgrid2.Cells[19,cnt-1] := sString;

    if stgrid2.RowCount > 1 then
      stgrid2.RowCount := stgrid2.RowCount-1;

    For cnt1 := 0 to stgrid2.ColCount - 1 do
    begin
      if cnt1 <= 15 then
        AutoSizeGridColumnSync(stgrid2,cnt1)
      else
        stgrid2.ColWidths[cnt1] := 0;
    end;
  finally
    pl_Wait.Visible := False;
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA5900S.stgrid1CanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
     CanEdit := False;
     if (ARow > 1) and ((ACol >= 5) and (ACol <= 7)) Then
        CanEdit := True;
end;

procedure TGA5900S.stgrid1CellValidate(Sender: TObject; ACol,
  ARow: Integer; var Value: String; var Valid: Boolean);
begin
    if Valid then
        begin
        if (ARow > 1) and ((ACol >= 5) and (ACol <= 7)) Then
        begin
          stgrid1.Cells[0,ARow] := 'V';
          stgrid1.Cells[8,ARow] :=  IntToStr(StrToIntDef(stgrid1.Cells[5,ARow],0) +
                                             StrToIntDef(stgrid1.Cells[6,ARow],0) +
                                             StrToIntDef(stgrid1.Cells[7,ARow],0)) ;
          stgrid1.Cells[20,ARow] := IntToStr(StrToIntDef(stgrid1.Cells[8,ARow],0) -
                                             StrToIntDef(stgrid1.Cells[11,ARow],0)) ;
          stgrid1.Cells[16,ARow] := IntToStr(StrToIntDef(stgrid1.Cells[5,ARow],0) -
                                             StrToIntDef(stgrid1.Cells[12,ARow],0)) ;

          stgrid1.Cells[17,ARow] := IntToStr(StrToIntDef(stgrid1.Cells[6,ARow],0) -
                                             StrToIntDef(stgrid1.Cells[13,ARow],0)) ;
          stgrid1.Cells[18,ARow] := IntToStr(StrToIntDef(stgrid1.Cells[7,ARow],0) -
                                             StrToIntDef(stgrid1.Cells[14,ARow],0)) ;
          stgrid1.Cells[19,ARow] := IntToStr(StrToIntDef(stgrid1.Cells[8,ARow],0) +
                                             StrToIntDef(stgrid1.Cells[15,ARow],0)) ;
          stgrid1.Cells[21,ARow] := IntToStr(StrToIntDef(stgrid1.Cells[8,ARow],0) +
                                             StrToIntDef(stgrid1.Cells[19,ARow],0)) ;
        end;
    end;
end;

procedure TGA5900S.BitBtn11Click(Sender: TObject);
var
  nCol,nRow : Integer;
begin
      ProgressBar1.Visible := True;
      ProgressBar1.Position := 0;
      ProgressBar1.Max := stgrid1.RowCount - 1;

      for nRow := 2 to  stgrid1.RowCount - 1 do
      begin
          if Trim(stgrid1.Cells[0,nRow]) <> '' then
          begin
              if Trim(stgrid1.Cells[0,nRow]) = 'V' then
              begin
                  Update_DataSet_Procedure(stgrid1.Cells[1,nRow],
                                           stgrid1.Cells[5,nRow],
                                           stgrid1.Cells[6,nRow],
                                           stgrid1.Cells[7,nRow],
                                           stgrid1.Cells[16,nRow],
                                           stgrid1.Cells[17,nRow],
                                           stgrid1.Cells[18,nRow]);
              end;
          end;
          ProgressBar1.Position := nRow;
      end;
      ProgressBar1.Visible := False;
      ShowMessage('저장완료하였습니다.');
end;



Procedure TGA5900S.Update_DataSet_Procedure(ID,
                                            MVAC,
                                            RVAC,
                                            A_RVC,
                                            YMVAC_PYDY,
                                            YRVAC_PYDY,
                                            A_YRV_PYDY : String);
begin
    with Search_Query do
    begin
        Sql.Clear;
        Sql.Add(' UPDATE GAPWKSTT SET ');
        Sql.Add(' YMVAC_OCCR  = ' + Trim(MVAC)        + ', ');
        Sql.Add(' YRVAC_OCCR  = ' + Trim(RVAC)        + ', ');
        Sql.Add(' A_YRV_OCCR  = ' + Trim(A_RVC)       + ', ');
        Sql.Add(' YMVAC_PYDY  = ' + Trim(YMVAC_PYDY)  + ', ');
        Sql.Add(' YRVAC_PYDY  = ' + Trim(YRVAC_PYDY)  + ', ');
        Sql.Add(' A_YRV_PYDY  = ' + Trim(A_YRV_PYDY)  + '  ');
        Sql.Add(' WHERE ID = ' + '''' + Trim(ID) + ''' ' );
        Sql.Add('   AND YR = ' + '''' + Trim(se_Year.Text) + ''' ' );
        //Memo1.Text := Sql.Text;
        ExecSql;
    end;
end;

procedure TGA5900S.se_Year1Change(Sender: TObject);
begin
    se_Year.Value := se_Year1.Value;
    se_Year2.Value := se_Year1.Value;
end;

procedure TGA5900S.se_YearChange(Sender: TObject);
begin
    se_Year1.Value := se_Year.Value;
    se_Year2.Value := se_Year.Value;
end;

procedure TGA5900S.se_Year2Change(Sender: TObject);
begin
    se_Year1.Value := se_Year2.Value;
    se_Year.Value  := se_Year2.Value;
end;

end.
