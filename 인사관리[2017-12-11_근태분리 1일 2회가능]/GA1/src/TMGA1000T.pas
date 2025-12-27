//------------------------------------------------------------------------------
// 프로그램명 : 인사기본정보관리(GA1000S)
// 서버명     :
// 개발일자   : 2004.03.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit TMGA1000T;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   Buttons, ExtCtrls, StdCtrls, ComCtrls, Mask, Grids, Menus, DBGrids, Spin,
   DBCtrls, DBTables, Db, DBCGrids, DBGridEH, NumEdit, OleCtrls, ADODB,
  BaseGrid, AdvGrid, AdvCGrid, AdvObj;

type
   TTMGA1000S = class(TForm)
      Panel1: TPanel;
      pn_1: TPanel;
      Label10: TLabel;
      Label11: TLabel;
      Label12: TLabel;
      Label14: TLabel;
      Label16: TLabel;
      Label17: TLabel;
      Label18: TLabel;
      Label19: TLabel;
      Label20: TLabel;
      Label21: TLabel;
      Label27: TLabel;
      Label44: TLabel;
      Label45: TLabel;
      Label46: TLabel;
      Label47: TLabel;
      Label48: TLabel;
      pn_2: TPanel;
      Label8: TLabel;
      Label22: TLabel;
      Label23: TLabel;
      Label24: TLabel;
      Label28: TLabel;
      Label29: TLabel;
      Label30: TLabel;
      Label31: TLabel;
      Label33: TLabel;
      Label34: TLabel;
      Label35: TLabel;
      Label36: TLabel;
      Label37: TLabel;
      Label39: TLabel;
      Label40: TLabel;
      Label41: TLabel;
      Label42: TLabel;
      Label43: TLabel;
      Label81: TLabel;
      Label82: TLabel;
      Label83: TLabel;
      Label84: TLabel;
      Label85: TLabel;
      Label86: TLabel;
      Label80: TLabel;
      Label3: TLabel;
      Label4: TLabel;
      Label5: TLabel;
      Label7: TLabel;
      Label1: TLabel;
      Label2: TLabel;
      Label49: TLabel;
      DSnm: TDataSource;
      dbed_HANMUN_NM: TDBEdit;
      dbed_ENG_NM: TDBEdit;
      dbed_SSN: TDBEdit;
      DS10: TDataSource;
      DS2: TDataSource;
      DS4: TDataSource;
      DS3: TDataSource;
      DS5: TDataSource;
      DS7: TDataSource;
      dbed_ADDR2: TDBEdit;
      dbed_EMAIL_ADDR: TDBEdit;
      dbed_REGIT_NO: TDBEdit;
      dbed_PYSTEP: TDBEdit;
      dbed_IN_DTE: TDBEdit;
      dbed_BLN_DTE: TDBEdit;
      dbed_POSRK_DTE: TDBEdit;
      dblcbx_7: TDBLookupComboBox;
      dbed_BOHUN_NO: TDBEdit;
      dbed_RET_DTE: TDBEdit;
      dbed_PA_FROM: TDBEdit;
      dbed_PA_TO: TDBEdit;
      dbed_SUSPN_TO: TDBEdit;
      dbed_SUSPN_FROM: TDBEdit;
      dbed_PPTIME_TO: TDBEdit;
      dbed_PPTIME_FROM: TDBEdit;
      dbed_TEL1: TDBEdit;
      dbed_TEL3: TDBEdit;
      dbed_TEL4: TDBEdit;
      dbed_PREV_ID: TDBEdit;
      dbed_TEL2: TDBEdit;
      dbed_ADDR: TDBEdit;
      dbed_ADDR_ZIP: TDBEdit;
      dbed_HGHT: TDBEdit;
      dbed_BWT: TDBEdit;
      dbed_HOUSEH_NAM: TDBEdit;
      dbed_HOUSE_HNM: TDBEdit;
      dblcbx_8: TDBLookupComboBox;
      dblcbx_9: TDBLookupComboBox;
      DBLookupComboBox10: TDBLookupComboBox;
      DBLookupComboBox11: TDBLookupComboBox;
      DBLookupComboBox12: TDBLookupComboBox;
      DS11: TDataSource;
      DBLookupComboBox13: TDBLookupComboBox;
      DS8: TDataSource;
      dbed_BOHUN_ORG: TDBEdit;
      dbed_PYSTEP_DTE: TDBEdit;
      dbed_PTM_WKTM: TDBEdit;
      dbed_BRTH: TDBEdit;
      dbed_ADDRZIP: TDBEdit;
      bbt_input: TBitBtn;
      bbt_find: TBitBtn;
      bbt_save: TBitBtn;
      bbt_close: TBitBtn;
      DS9: TDataSource;
      DSphoto: TDataSource;
      PHOTO: TDBImage;
      Label87: TLabel;
      dbed_BONKWAN: TDBEdit;
      lb_brth: TLabel;
      DBCheckBox4: TDBCheckBox;
      DS12: TDataSource;
      dblcbx_JobType: TDBLookupComboBox;
      dblcbx_POSRK_CD: TDBLookupComboBox;
      dblcbx_ENTR_CLS_CD: TDBLookupComboBox;
      dblcbx_DEPT: TDBLookupComboBox;
      ed_Input: TEdit;
      CheckBox1: TCheckBox;
      CheckBox2: TCheckBox;
      CheckBox3: TCheckBox;
      CheckBox4: TCheckBox;
      cbb_Dept: TComboBox;
      cbb_Dept2: TComboBox;
      bbt_clear: TBitBtn;
      ed_dong: TEdit;
      bbt_zip: TBitBtn;
      Label55: TLabel;
      dblcbx_COST_UNT_CD: TDBLookupComboBox;
      DBCBx_ABO: TDBComboBox;
      ScrollBox1: TScrollBox;
      Label50: TLabel;
      Label51: TLabel;
      Label52: TLabel;
      Label53: TLabel;
      Label54: TLabel;
      Label15: TLabel;
      Label38: TLabel;
      Label56: TLabel;
      Label61: TLabel;
      dbed_POS_DTE1: TDBEdit;
      dbed_POS_DTE2: TDBEdit;
      dbed_POS_DTE3: TDBEdit;
      dbed_POS_DTE4: TDBEdit;
      dbed_POS_DTE5: TDBEdit;
      dbed_Lu_DUTY_CD1: TDBEdit;
      dbed_Lu_DUTY_CD2: TDBEdit;
      dbed_Lu_DUTY_CD3: TDBEdit;
      dbed_Lu_DUTY_CD4: TDBEdit;
      dbed_Lu_DUTY_CD5: TDBEdit;
      dbed_POS_EDTE1: TDBEdit;
      dbed_POS_EDTE2: TDBEdit;
      dbed_POS_EDTE3: TDBEdit;
      dbed_POS_EDTE4: TDBEdit;
      dbed_POS_EDTE5: TDBEdit;
      dbed_POS_SDTE1: TDBEdit;
      dbed_POS_SDTE2: TDBEdit;
      dbed_POS_SDTE3: TDBEdit;
      dbed_POS_SDTE4: TDBEdit;
      dbed_POS_SDTE5: TDBEdit;
      cbb_DUTY1: TComboBox;
      cbb_DUTY2: TComboBox;
      cbb_DUTY3: TComboBox;
      cbb_DUTY4: TComboBox;
      cbb_DUTY5: TComboBox;
      DSgb: TDataSource;
      bbt_delete: TBitBtn;
      DS91: TDataSource;
      dblcbx_JOB_CD: TDBLookupComboBox;
      dbed_JOBTYPE_ENM: TDBEdit;
      dbed_HOBBY: TDBEdit;
      CDSet11: TADOQuery;
      CDSet11DTE: TStringField;
      CDSet11Lu_CLS_CD: TStringField;
      CDSet11Lu_JOBTYPE_CD: TStringField;
      CDSet11Lu_POSRK_CD: TStringField;
      CDSet11Lu_DUTY_CD: TStringField;
      CDSet11PYSTEP: TStringField;
      CDSet11Lu_BLN_CD: TStringField;
      CDSet11Lu_WKAT_CD: TStringField;
      CDSet11Lu_JOB_CD: TStringField;
      CDSet11CTNT: TStringField;
      CDSet11EDTE: TStringField;
      CDSet11DUTY_CD: TStringField;
      CDSet11WKAT_CD: TStringField;
      CDSet11BLN_CD: TStringField;
      CDSet11JOB_CD: TStringField;
      CDSet11ID: TStringField;
      CDSet11JOBTYPE_CD: TStringField;
      CDSet11CLS_CD: TStringField;
      CDSet11POSRK_CD: TStringField;
      CDSet11SEQ: TIntegerField;
      CDSet11NAME: TStringField;
      CDSet7: TADOQuery;
      CDSet7CRR_SDTE: TStringField;
      CDSet7CRR_EDTE: TStringField;
      CDSet7WKAT_NM: TStringField;
      CDSet7JOB: TStringField;
      CDSet7CONV_RAT: TFloatField;
      CDSet7EDIT_DTE: TStringField;
      CDSet7EDIT_ID: TStringField;
      CDSet7SEQ: TIntegerField;
      CDSet7WORK1: TStringField;
      CDSet7MON_CNT: TBCDField;
      CDSet91: TADOQuery;
      CDSet91DTE: TStringField;
      CDSet91Lu_CLS_CD: TStringField;
      CDSet91Lu_JOBTYPE_CD: TStringField;
      CDSet91Lu_POSRK_CD: TStringField;
      CDSet91Lu_DUTY_CD: TStringField;
      CDSet91PYSTEP: TStringField;
      CDSet91Lu_BLN_CD: TStringField;
      CDSet91Lu_WKAT_CD: TStringField;
      CDSet91Lu_JOB_CD: TStringField;
      CDSet91CTNT: TStringField;
      CDSet91EDTE: TStringField;
      CDSet91DUTY_CD: TStringField;
      CDSet91WKAT_CD: TStringField;
      CDSet91BLN_CD: TStringField;
      CDSet91JOB_CD: TStringField;
      CDSet91ID: TStringField;
      CDSet91JOBTYPE_CD: TStringField;
      CDSet91CLS_CD: TStringField;
      CDSet91POSRK_CD: TStringField;
      CDSet91SEQ: TIntegerField;
      CDSet91NAME: TStringField;
      CDSet91EDIT_DTE: TStringField;
      CDSet91EDIT_ID: TStringField;
      CDSet10: TADOQuery;
      CDSet2: TADOQuery;
      CDSet2ID: TStringField;
      CDSet2MILSERVE_SDTE: TStringField;
      CDSet2MILSERVE_EDTE: TStringField;
      CDSet2MIL_CLS_CD: TStringField;
      CDSet2MIL_OJT_CD: TStringField;
      CDSet2RK_CD: TStringField;
      CDSet2MIL_NO: TStringField;
      CDSet2MILDIS_CLS_CD: TStringField;
      CDSet2MIL_NO_CD: TStringField;
      CDSet2SRVCECLS_CD: TStringField;
      CDSet2EXEMP_GRD: TStringField;
      CDSet2EXEMP_DTE: TStringField;
      CDSet2VET_CLS: TStringField;
      CDSet2CALL_UNT_NM: TStringField;
      CDSet2MIL_DIS_UNT: TStringField;
      CDSet2MIL_DIS_ORD: TStringField;
      CDSet2MIL_DIS_DUTY: TStringField;
      CDSet2MIN_JOB_CD: TStringField;
      CDSet2MIN_UNIT_CD: TStringField;
      CDSet2MIN_APP_YN: TStringField;
      CDSet2MIN_CHEM_YN: TStringField;
      CDSet2DTL_DEPT_NM: TStringField;
      CDSet2DONG_CD: TStringField;
      CDSet2APP_JOBTYPE_CD: TStringField;
      CDSet2APP_LIC_CD: TStringField;
      CDSet2APP_LIC_ORG: TStringField;
      CDSet2APP_LIC_YR: TStringField;
      CDSet2VET_IN_DTE: TStringField;
      CDSet2VET_OUT_DTE: TStringField;
      CDSet2MIN_NEW_DTE: TStringField;
      CDSet2MIN_IN_DTE: TStringField;
      CDSet2MIN_OUT_DTE: TStringField;
      CDSet2CALL_MAN_IDTE: TStringField;
      CDSet2CALL_MAN_ODTE: TStringField;
      CDSet2TEL: TStringField;
      CDSet2APP_LIC_NO: TStringField;
      StringField2: TStringField;
      StringField3: TStringField;
      CDSet2FLAG: TStringField;
      CDSet2APP_CLS: TStringField;
      CDSet2MIN_YR: TIntegerField;
      CDSet2ADDR: TStringField;
      CDSet2MIN_DUTY: TStringField;
      CDSet2MIL_OJT_NM: TStringField;
      CDSet12: TADOQuery;
      CDSetphoto: TADOQuery;
      CDSetphotoID: TStringField;
      CDSetphotoPHOTO: TBlobField;
      CDSetphotoEDIT_DTE: TStringField;
      CDSetphotoEDIT_ID: TStringField;
      CDSetnm: TADOQuery;
      CDSetgb: TADOQuery;
      CDSetgbUNFEE_DEDCD: TStringField;
      CDSetnmLu_ADDR_ZIP: TStringField;
      CDSetnmID: TStringField;
      CDSetnmNM: TStringField;
      CDSetnmENG_NM: TStringField;
      CDSetnmHANMUN_NM: TStringField;
      CDSetnmSSN: TStringField;
      CDSetnmBRTH: TStringField;
      CDSetnmSEX_CLS: TStringField;
      CDSetnmJOBTYPE_CD: TStringField;
      CDSetnmPOSRK_CD: TStringField;
      CDSetnmPYSTEP: TStringField;
      CDSetnmDUTY_CD1: TStringField;
      CDSetnmPOS_DTE1: TStringField;
      CDSetnmDUTY_CD2: TStringField;
      CDSetnmPOS_DTE2: TStringField;
      CDSetnmDUTY_CD3: TStringField;
      CDSetnmPOS_DTE3: TStringField;
      CDSetnmDUTY_CD4: TStringField;
      CDSetnmPOS_DTE4: TStringField;
      CDSetnmDUTY_CD5: TStringField;
      CDSetnmPOS_DTE5: TStringField;
      CDSetnmJOB_CD: TStringField;
      CDSetnmBRANCH_CD: TStringField;
      CDSetnmCOST_UNT_CD: TStringField;
      CDSetnmENTR_CLS_CD: TStringField;
      CDSetnmPYSTEP_DTE: TStringField;
      CDSetnmIN_DTE: TStringField;
      CDSetnmBLN_DTE: TStringField;
      CDSetnmPOSRK_DTE: TStringField;
      CDSetnmBOHUN_CD: TStringField;
      CDSetnmBOHUN_NO: TStringField;
      CDSetnmHDC_CD: TStringField;
      CDSetnmHDC_TYPE: TStringField;
      CDSetnmRET_DTE: TStringField;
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
      CDSetnmDEPT_CD: TStringField;
      CDSetnmPA_DUTY_YN: TStringField;
      CDSetnmPA_PLACE_CD: TStringField;
      CDSetnmPA_FROM: TStringField;
      CDSetnmPA_TO: TStringField;
      CDSetnmSUSPN_YN: TStringField;
      CDSetnmSUSPN_FROM: TStringField;
      CDSetnmSUSPN_TO: TStringField;
      CDSetnmPPTIME_FROM: TStringField;
      CDSetnmPPTIME_TO: TStringField;
      CDSetnmINTEL: TStringField;
      CDSetnmPAGER_NO: TStringField;
      CDSetnmHPHONE_NO: TStringField;
      CDSetnmADDR2: TStringField;
      CDSetnmPREV_ID: TStringField;
      CDSetnmUNION_YN: TStringField;
      CDSetnmLICNO: TStringField;
      CDSetnmREGIT_NO: TStringField;
      CDSetnmEMAIL_ADDR: TStringField;
      CDSetnmLu_HDC_CD: TStringField;
      CDSetnmLu_HDC_TYPE: TStringField;
      CDSetnmBOHUN_ORG: TStringField;
      CDSetnmJIK_CD: TStringField;
      CDSetnmLu_DUTY_CD1: TStringField;
      CDSetnmLu_DUTY_CD2: TStringField;
      CDSetnmLu_DUTY_CD3: TStringField;
      CDSetnmLu_DUTY_CD4: TStringField;
      CDSetnmLu_DUTY_CD5: TStringField;
      CDSetnmBRTH_CLS: TStringField;
      CDSetnmPOS_EDTE1: TStringField;
      CDSetnmPOS_EDTE2: TStringField;
      CDSetnmPOS_EDTE3: TStringField;
      CDSetnmPOS_EDTE4: TStringField;
      CDSetnmPOS_EDTE5: TStringField;
      CDSetnmPOS_SDTE1: TStringField;
      CDSetnmPOS_SDTE2: TStringField;
      CDSetnmPOS_SDTE3: TStringField;
      CDSetnmPOS_SDTE4: TStringField;
      CDSetnmPOS_SDTE5: TStringField;
      CDSetnmJOBTYPE_ENM: TStringField;
      CDSetnmHOBBY: TStringField;
      CDSetnmGAUN: TStringField;
      CDSetnmGIJANG: TStringField;
      CDSetnmSOMEA: TStringField;
      CDSetnmHGHT: TFloatField;
      CDSetnmBWT: TFloatField;
      CDSetnmPTM_WKTM: TFloatField;
      CDSetnmBLN_DP: TStringField;
      CDSetnmBLN_DP1: TStringField;
      CDSetnmBLN_DP2: TStringField;
      CDSetnmBLN_DP3: TStringField;
      CDSetnmPTR_ACT_YN: TStringField;
      CDSetnmCLNC_ACT_YN: TStringField;
      CDSetnmEDIT_DTE: TStringField;
      CDSetnmEDIT_ID: TStringField;
      CDSetnmPWD: TStringField;
      CDSetnmINSA_CLS: TStringField;
      CDSetnmGUN_BO: TStringField;
      CDSetnmDUTY_OLDCD1: TStringField;
      tmp_GAAPOINT: TADOQuery;
      CDSet7ID: TStringField;
      dbed_NM: TDBEdit;
      dbed_ID: TDBEdit;
      ed_ID: TEdit;
      DBLookupComboBox1: TDBLookupComboBox;
      ADOQuery: TADOQuery;
      TApoint_UP: TBitBtn;
      ADOQuery1: TADOQuery;
      ADOQuery2: TADOQuery;
      CDSetnmLU_JOBTYPE_CD: TStringField;
      SpeedButton1: TSpeedButton;
      Panel2: TPanel;
      Panel3: TPanel;
      ComboBox1: TComboBox;
      Label65: TLabel;
    Label66: TLabel;
    DBEdit1: TDBEdit;
    CDSet10COMM_CD: TStringField;
    CDSet10COMM_NM: TStringField;
    CDSet10CODNAME: TStringField;
    CDSet10TERM_SDTE: TStringField;
    CDSet10TERM_EDTE: TStringField;
    CDSet10B_REM: TStringField;
    CDSet7orgSEQ: TIntegerField;
    tmpQry: TADOQuery;
    ed_patno: TEdit;
    aQuery: TADOQuery;
    Button1: TButton;
    b_Query: TADOQuery;
    Button5: TButton;
    Button12: TButton;
    Button16: TButton;
    Button20: TButton;
    pc_1: TPageControl;
    TabSheet0: TTabSheet;
    bbt_del11: TBitBtn;
    DBGrid7: TDBGrid;
    bbt_update11: TBitBtn;
    GroupBox2: TGroupBox;
    cbx_YN: TCheckBox;
    cbx_YN2: TCheckBox;
    Btn3000: TBitBtn;
    Memo1: TMemo;
    TabSheet1: TTabSheet;
    cbb_School: TComboBox;
    advGASCHOLT: TAdvColumnGrid;
    Button3: TButton;
    Button2: TButton;
    Button4: TButton;
    TabSheet2: TTabSheet;
    advGAFAMLYT: TAdvColumnGrid;
    Button6: TButton;
    Button7: TButton;
    Button8: TButton;
    TabSheet3: TTabSheet;
    cbb_Licen: TComboBox;
    advGAQULICT: TAdvColumnGrid;
    Button9: TButton;
    Button10: TButton;
    Button11: TButton;
    TabSheet4: TTabSheet;
    Btn105_D: TBitBtn;
    Btn105_I: TBitBtn;
    DBGrid6: TDBGrid;
    Btn105_S: TBitBtn;
    TabSheet5: TTabSheet;
    advGAAWARDT: TAdvColumnGrid;
    Button13: TButton;
    Button14: TButton;
    Button15: TButton;
    TabSheet6: TTabSheet;
    advGAPUNSHT: TAdvColumnGrid;
    Button17: TButton;
    Button18: TButton;
    Button19: TButton;
    TabSheet7: TTabSheet;
    DBGrid3: TDBGrid;
    TabSheet8: TTabSheet;
    Label6: TLabel;
    Label9: TLabel;
    Label13: TLabel;
    Label25: TLabel;
    Label26: TLabel;
    Label32: TLabel;
    Label57: TLabel;
    Label58: TLabel;
    Label59: TLabel;
    Label60: TLabel;
    dbed_MIL_NO: TDBEdit;
    dblcbx_SRVCECLS_CD: TDBLookupComboBox;
    dblcbx_RK_CD: TDBLookupComboBox;
    dblcbx_MIL_CLS_CD: TDBLookupComboBox;
    dblcbx_MIL_OJT_CD: TDBLookupComboBox;
    dblcbx_MIL_NO_CD: TDBLookupComboBox;
    dblcbx_MILDIS_CLS_CD: TDBLookupComboBox;
    dbed_1: TDBEdit;
    dbed_2: TDBEdit;
    CheckBox5: TCheckBox;
    GroupBox1: TGroupBox;
    Label62: TLabel;
    Label63: TLabel;
    Label64: TLabel;
    dbed_SOMEA: TDBEdit;
    dbed_GAUN: TDBEdit;
    dbed_GIJANG: TDBEdit;
    Panel4: TPanel;
    Panel5: TPanel;
    Panel6: TPanel;
    Panel7: TPanel;
    Panel8: TPanel;
    Panel9: TPanel;
    Panel10: TPanel;
    Panel11: TPanel;
    Panel12: TPanel;
    Panel13: TPanel;
    Panel14: TPanel;
    Panel15: TPanel;
    Panel16: TPanel;
    Panel17: TPanel;
    Panel18: TPanel;
      procedure bbt_closeClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_findClick(Sender: TObject);
      procedure bbt_saveClick(Sender: TObject);
      procedure bbt_inputClick(Sender: TObject);
      procedure Btn105_IClick(Sender: TObject);
      procedure Btn105_DClick(Sender: TObject);
      procedure CDSet7BeforePost(DataSet: TDataSet);
      procedure CDSet2BeforePost(DataSet: TDataSet);
      procedure CDSet11BeforePost(DataSet: TDataSet);
      procedure bbt_del11Click(Sender: TObject);
      procedure Btn107_DClick(Sender: TObject);
      procedure dblcbx_9KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure dblcbx_SRVCECLS_CDEnter(Sender: TObject);
      procedure dblcbx_SRVCECLS_CDKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure DSnmDataChange(Sender: TObject; Field: TField);
      procedure cbb_SchoolKeyPress(Sender: TObject; var Key: Char);
      procedure cbb_SchoolExit(Sender: TObject);
      procedure cbb_LicenExit(Sender: TObject);
      procedure cbb_LicenKeyPress(Sender: TObject; var Key: Char);
      procedure ed_InputKeyPress(Sender: TObject; var Key: Char);
      procedure ed_InputExit(Sender: TObject);
      procedure CDSet2NewRecord(DataSet: TDataSet);
      procedure CDSet7NewRecord(DataSet: TDataSet);
      procedure CDSet11NewRecord(DataSet: TDataSet);
      procedure ed_IDKeyPress(Sender: TObject; var Key: Char);
      procedure DBGrid4DrawColumnCell(Sender: TObject; const Rect: TRect;
         DataCol: Integer; Column: TColumn; State: TGridDrawState);
      procedure FormKeyUp(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure CDSet2CalcFields(DataSet: TDataSet);
      procedure CDSet3CalcFields(DataSet: TDataSet);
      procedure CDSet4CalcFields(DataSet: TDataSet);
      procedure CDSet5CalcFields(DataSet: TDataSet);
      procedure CDSet7CalcFields(DataSet: TDataSet);
      procedure CDSet8CalcFields(DataSet: TDataSet);
      procedure CDSet9CalcFields(DataSet: TDataSet);
      procedure CDSet11CalcFields(DataSet: TDataSet);
      procedure DBGrid1KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
     procedure cbb_DeptKeyPress(Sender: TObject; var Key: Char);
      procedure cbb_DeptExit(Sender: TObject);
      procedure cbb_Dept2Exit(Sender: TObject);
      procedure cbb_Dept2KeyPress(Sender: TObject; var Key: Char);
      procedure dblcbx_9Enter(Sender: TObject);
      procedure DBGrid3KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure bbt_clearClick(Sender: TObject);
      procedure DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
         DataCol: Integer; Column: TColumn; State: TGridDrawState);
      procedure bbt_zipClick(Sender: TObject);
      procedure ed_dongKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure FormActivate(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure bbt_update11Click(Sender: TObject);
      procedure DBGrid7DblClick(Sender: TObject);
      procedure cbx_YNClick(Sender: TObject);
      procedure DBGrid4ColEnter(Sender: TObject);
      procedure DBGrid1ColEnter(Sender: TObject);
      procedure dbed_Lu_DUTY_CD1Enter(Sender: TObject);
      procedure cbb_DUTY1Change(Sender: TObject);
      procedure cbb_DUTY1Exit(Sender: TObject);
      procedure cbb_DUTY1KeyPress(Sender: TObject; var Key: Char);
      procedure bbt_deleteClick(Sender: TObject);
      procedure cbx_YN2Click(Sender: TObject);
      procedure dbed_NMClick(Sender: TObject);
      procedure dbed_SSNExit(Sender: TObject);
      procedure dbed_1Exit(Sender: TObject);
      procedure dbed_BRTHExit(Sender: TObject);
      procedure CDSet91CalcFields(DataSet: TDataSet);
      procedure dbed_2Exit(Sender: TObject);
      procedure dbed_IN_DTEExit(Sender: TObject);
      procedure dblcbx_COST_UNT_CDKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure DBLookupComboBox11Enter(Sender: TObject);
      procedure CDSet3SCHOLAR_CLS_CDChange(Sender: TField);
      procedure CDSet10CalcFields(DataSet: TDataSet);
      procedure CDSet7BeforeDelete(DataSet: TDataSet);
      procedure PHOTODblClick(Sender: TObject);
      procedure CDSetnmBeforePost(DataSet: TDataSet);
      procedure CDSetnmBeforeDelete(DataSet: TDataSet);
      procedure FormKeyPress(Sender: TObject; var Key: Char);
      procedure DBGrid7KeyPress(Sender: TObject; var Key: Char);
      procedure DBGrid6KeyPress(Sender: TObject; var Key: Char);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure Btn3000Click(Sender: TObject);
      procedure TApoint_UPClick(Sender: TObject);
      procedure DBGrid7Enter(Sender: TObject);
      procedure DBGrid7Exit(Sender: TObject);
      procedure DBGrid1Exit(Sender: TObject);
      procedure DBGrid1Enter(Sender: TObject);
      procedure DBGrid2Enter(Sender: TObject);
      procedure DBGrid2Exit(Sender: TObject);
      procedure DBGrid4Enter(Sender: TObject);
      procedure DBGrid4Exit(Sender: TObject);
      procedure DBGrid6Exit(Sender: TObject);
      procedure DBGrid6Enter(Sender: TObject);
      procedure SpeedButton1Click(Sender: TObject);
    procedure dbed_SUSPN_FROMChange(Sender: TObject);
    procedure Btn101_SClick(Sender: TObject);
    procedure advGASCHOLTGetEditorType(Sender: TObject; ACol,
      ARow: Integer; var AEditor: TEditorType);
    procedure Button1Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure advGAFAMLYTGetEditorType(Sender: TObject; ACol,
      ARow: Integer; var AEditor: TEditorType);
    procedure Button6Click(Sender: TObject);
    procedure Button7Click(Sender: TObject);
    procedure Button8Click(Sender: TObject);
    procedure Button12Click(Sender: TObject);
    procedure Button10Click(Sender: TObject);
    procedure Button11Click(Sender: TObject);
    procedure Button9Click(Sender: TObject);
    procedure advGAQULICTGetEditorType(Sender: TObject; ACol,
      ARow: Integer; var AEditor: TEditorType);
    procedure Button16Click(Sender: TObject);
    procedure Button13Click(Sender: TObject);
    procedure Button14Click(Sender: TObject);
    procedure Button15Click(Sender: TObject);
    procedure advGAAWARDTGetEditorType(Sender: TObject; ACol,
      ARow: Integer; var AEditor: TEditorType);
    procedure Button20Click(Sender: TObject);
    procedure Button17Click(Sender: TObject);
    procedure Button18Click(Sender: TObject);
    procedure Button19Click(Sender: TObject);
    procedure advGAPUNSHTGetEditorType(Sender: TObject; ACol,
      ARow: Integer; var AEditor: TEditorType);
    procedure advGASCHOLTCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure advGASCHOLTEditCellDone(Sender: TObject; ACol,
      ARow: Integer);
    procedure advGAFAMLYTEditCellDone(Sender: TObject; ACol,
      ARow: Integer);
    procedure advGAQULICTEditCellDone(Sender: TObject; ACol,
      ARow: Integer);
    procedure advGAAWARDTEditCellDone(Sender: TObject; ACol,
      ARow: Integer);
    procedure advGAPUNSHTEditCellDone(Sender: TObject; ACol,
      ARow: Integer);
    procedure StringGrid1CanClickCell(Sender: TObject; ARow, ACol: Integer;
      var Allow: Boolean);
    procedure advGASCHOLTKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
   private
      { Private declarations }
      select_row : Integer;
      
      st_DUTYCd, st_DeptCd, st_SchoolCd, st_LicenCd: TStringList;
      st_DeptCd2: TStringList;
      sed_ID: string;
      Cls_Change_Value : Boolean;
///// 2007-09-28 (+)
      IsSaved: Boolean;
////////////////////////
      procedure qry_find(sID: string; Sender: TObject);
      procedure qry_Clear;
      function GAAPOINTSEQ_U1(ID, DTE, U_SEQ, SEQ: string): string;
      function GAWOIWKTSEQ_Return(ID: string): Integer;
      procedure Gainsamt_Search(sID: string);
      procedure Update_gbsalbct(id, FDte, TDte, Code: string);

///// 2007-09-28 (+)
      function CanFind(ID: string): Boolean;
///////////////////
//////////// 2007-12-03 (*)
      function  GetSysTime: String;
      function  Isduplicated(aDataQry: TAdoQuery; aTblNm, aKeyStr: String; var rKeyEdit: Boolean): Boolean;
      procedure DispMsg(aGrid: TDBGrid; aKeyField: TStringField; aMsg: String);
//////////////////
//////////// 2007-12-03 (*)
      Function FAllTableFieldUpdateQuery_I(AQuery : TADOQuery ; m_sTableName: String;
                                     ExceptIdxField: String=''): String; overload;
////////////


   public
      { Public declarations }
      Remove_Field: TField; {콤보박스의 내용을 지우기 위한 필드}
      sFlag: string;
      max_Date: string;
   end;




var
   TMGA1000S: TTMGA1000S;

   sInsert_chk: string;
   //procedure PostKeyEx(hWindow: HWnd; key: Word; const shift: TShiftState; Specialkey: Boolean);
procedure SimulateKeystroke(VirtualKey: byte; ScanCode: DWORD);
procedure SimulateKeyDown(Key: byte);
procedure SimulateKeyUp(Key: byte);

implementation

uses
   imm,
   GA1001T,
   GA1200T,
   GA3010T,
   GA9810T,
   GADMCOT,
   PCLASS2,
   GALOGNT,
   mUtils
   , GA1000T;

{$R *.DFM}

//종료버튼클릭시

procedure TTMGA1000S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TTMGA1000S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   if st_SchoolCd <> nil then
      st_SchoolCd.Destroy;
   if st_LicenCd <> nil then
      st_LicenCd.Destroy;
   if st_DeptCd <> nil then
      st_DeptCd.Destroy;
   if st_DUTYCd <> nil then
      st_DUTYCd.Destroy;

   Action := caFree;
   TMGA1000S := nil;
end;

procedure TTMGA1000S.FormShow(Sender: TObject);
begin
   try
      Screen.Cursor := crdefault;

      chk_form := 'ok';
      Cls_Change_Value := False;
      pn_1.Enabled := False;
      pn_2.Enabled := False;
      pc_1.Enabled := False;

      st_DeptCd2 := TStringList.Create;

      with GADMCOS do
      begin

         if CDSet008.Active = False then
         begin
            CDSet008.SQL.Clear;
            CDSet008.SQL.Text := ' SELECT *  FROM CCCODEST '
               + ' WHERE CODEGUBN = ''008'' '
               + ' ORDER BY CODNAME';
            CDSet008.Open;
         end;

         //if CDSet010.Active = False then CDSet010.Active := True;   // 학교
         if CDSet001.Active = False then
            CDSet001.Active := True; // 학교
         if CDSet012.Active = False then
            CDSet012.Active := True; // 가족관계
         if CDSet013.Active = False then
            CDSet013.Active := True; // 군별
         if CDSet014.Active = False then
            CDSet014.Active := True; // 병과주특기
         if CDSet015.Active = False then
            CDSet015.Active := True; // 계급
         if CDSet016.Active = False then
            CDSet016.Active := True; // 제대구분
         if CDSet017.Active = False then
            CDSet017.Active := True; // 역종
         if CDSet018.Active = False then
            CDSet018.Active := True; // 미필사유
         if CDSet021.Active = False then
            CDSet021.Active := True; //학력구분
         if CDSet023.Active = False then
            CDSet023.Active := True; //전공학과구분
         if CDSet027.Active = False then
            CDSet027.Active := True; // 종교
         if CDSet028.Active = False then
            CDSet028.Active := True; // 취미
         if CDSet029.Active = False then
            CDSet029.Active := True; //
         if CDSet032.Active = False then
            CDSet032.Active := True; //
         if CDSet034.Active = False then
            CDSet034.Active := True; // 자격면허
         if CDSet040.Active = False then
            CDSet040.Active := True; // 원적
         if CDSet042.Active = False then
            CDSet042.Active := True; // 보훈대상자등급
         if CDSet043.Active = False then
            CDSet043.Active := True;
         if CDSet044.Active = False then
            CDSet044.Active := True;
         if CDSet045.Active = False then
            CDSet045.Active := True;
         if CDSetZIP.Active = False then
            CDSetZIP.Active := True;
         if CDSet024.Active = False then
            CDSet024.Active := True; //전공학과구분
         //if CDSet_Cost_Unt_cd = False then CDSet_Cost_Unt_cd.Active := True;

         if CDSet_jobtype.Active = False then
            CDSet_jobtype.Active := True;
         if CDSet007.Active = False then
            CDSet007.Active := True;
         if CDSet009.Active = False then
            CDSet009.Active := True;

//////////// 2007-12-03 (+)
         if CDSet033.Active = False then  // 징계구분
            CDSet033.Active := True;
///////////////////////////


         {      CDSet_dept.Active := True;
               CDSet_dept.First;
               With CDSet_dept do
               begin
                  While Not Eof do
                  begin
                     cbb_Dept2.Items.Add(FieldByName('CODNAME').AsString);
                     st_DeptCd2.Add(FieldByName('CCD').AsString);
                     Next;
                  end;
               end;
             end;
         }
         CDSet_Cost_Unt_cd.Active := True;
         CDSet_Cost_Unt_cd.First;
         with CDSet_Cost_Unt_cd do
         begin
            while not Eof do
            begin
               cbb_Dept2.Items.Add(FieldByName('CODNAME').AsString);
               st_DeptCd2.Add(FieldByName('CCD').AsString);
               Next;
            end;
         end;
      end;

      CDSetnm.SQL.Text := ' SELECT * FROM GAINSAMT '
         + ' WHERE ID = ''1'' ';
      CDSetnm.Open;
      ComboBox1.Items.Clear;
      with ADOQuery do
      begin
         Sql.Clear;
         Sql.Add(' SELECT * FROM GAVACCDT ');
         Sql.Add('    where CLS_CD = ''13'' ');
         Open;
         First;
         while not Eof do
         begin
            ComboBox1.Items.Add(FieldByName('RSN_CD').AsString + '/' + FieldByName('RSN_NM').AsString);
            Next;
         end;
         ComboBox1.ItemIndex := -1;
      end;
      //ed_ID.SetFocus ;
      chk_form := '';

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TTMGA1000S.FormCreate(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass; //모래시계시작
      st_SchoolCd := TStringList.Create;
      st_LicenCd := TStringList.Create;
      st_DeptCd := TStringList.Create;
      st_DUTYCd := TStringList.Create;

      Top := 0;
      Left := 0;
      if (s_INSA_CLS = '2') then
      begin
         DBGrid3.Options := DBGrid3.Options + [dgRowSelect];
         DBGrid6.Options := DBGrid6.Options + [dgRowSelect];

         bbt_Save.Enabled := False;
         bbt_Save.Visible := False;
         bbt_Update11.Enabled := False;
         Btn105_D.Enabled := False;
         Btn105_I.Enabled := False;

         Btn3000.Enabled := False;
         bbt_del11.Enabled := False;

         dbed_MIL_NO.Enabled := False;
         dbed_1.Enabled := False;
         dbed_2.Enabled := False;
         dblcbx_SRVCECLS_CD.Enabled := False;
         dblcbx_RK_CD.Enabled := False;
         dblcbx_MIL_CLS_CD.Enabled := False;
         dblcbx_MIL_OJT_CD.Enabled := False;
         dblcbx_MIL_NO_CD.Enabled := False;
         dblcbx_MILDIS_CLS_CD.Enabled := False;

         DBGrid3.ReadOnly := True;
         DBGrid6.ReadOnly := True;
         DBGrid7.ReadOnly := True;

         bbt_delete.Visible := False;

         bbt_clear.Left := 137;
         bbt_close.Left := 265;
      end;

   finally
      Screen.Cursor := crDefault; //모래시계끝
   end;
end;

procedure TTMGA1000S.bbt_findClick(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      if dbed_ID.Visible then
      begin
         if Length(Trim(dbed_ID.Text)) = 0 then
         begin
            ShowMessage('개인번호를 입력하세요 !');
            dbed_ID.SetFocus;
            Exit;
         end;

         if Length(Trim(dbed_ID.Text)) < 4 then
         begin
            ShowMessage('개인번호는 4자리 이상입니다 !');
            dbed_ID.SelectAll;
            dbed_ID.SetFocus;
            Exit;
         end;
/////// 2007-09-28 (+)
         if not CanFind(Trim(dbed_ID.Text)) then
         begin
            MessageDlg('일반직 직원은 조회할 수 없습니다.', mtInformation, [mbOK], 0);
            dbed_ID.SelectAll;
            dbed_ID.SetFocus;
            exit;
         end;
////////////////////

         sed_ID := dbed_ID.Text;
         ed_ID.Text := sed_ID;

         qry_find(sed_ID, Sender);

         dbed_ID.Enabled := False;
         dbed_ID.Visible := False;
         ed_ID.Visible := True;
      end
      else
      begin
         if Length(Trim(ed_ID.Text)) = 0 then
         begin
            ShowMessage('개인번호를 입력하세요 !');
            ed_ID.SetFocus;

            Exit;
         end;

         if Length(Trim(ed_ID.Text)) < 4 then
         begin
            ShowMessage('개인번호는 4자리 이상입니다 !');
            ed_ID.SelectAll;
            ed_ID.SetFocus;

            Exit;
         end;

/////// 2007-09-28 (+)
         if not CanFind(Trim(ed_ID.Text)) then
         begin
            MessageDlg('일반직 직원은 조회할 수 없습니다.', mtInformation, [mbOK], 0);
            ed_ID.SelectAll;
            ed_ID.SetFocus;
            exit;
         end;
////////////////////


         if dbed_ID.Visible then
            sed_ID := dbed_ID.Text
         else
            sed_ID := ed_ID.Text;

         Gainsamt_Search(sed_ID);

/////2008.07.14
         if not CanFind(Trim(sed_ID)) then
         begin
            MessageDlg('일반직 직원은 조회할 수 없습니다.', mtInformation, [mbOK], 0);
            ed_ID.SelectAll;
            ed_ID.SetFocus;
            exit;
         end;

/////2008.07.14

         qry_find(sed_ID, Sender);

         dbed_ID.Enabled := False;
         dbed_ID.Visible := False;
         ed_ID.Visible := True;
      end;

      if s_INSA_CLS <> '2' then
      begin
         //조회, 신규(또는 신규 취소)
         if (sInsert_chk = 'insert') then
         begin
            pn_1.Enabled := True;
            pn_2.Enabled := True;
            pc_1.Enabled := false;
            pc_1.Visible := false;
            dbed_RET_DTE.Enabled := False;
            dbed_RET_DTE.Color := clSilver;

         end
         else if (sInsert_chk = 'insertNO') then
         begin
            pn_1.Enabled := false;
            pn_2.Enabled := false;
            pc_1.Enabled := false;
            pc_1.Visible := true;
         end
         else
         begin
            pn_1.Enabled := True;
            pn_2.Enabled := True;
            pc_1.Enabled := True;

         end;

         sInsert_chk := '';

         if s_INSA_CLS <> '2' then
         begin
            if (pc_1.enabled = true) then
            begin
               pn_1.Enabled := True;
               pn_2.Enabled := True;
               pc_1.ActivePage := TabSheet0;
            end;
         end;
      end;

      ////급여정보에서 휴직에 해당하는 정보를 가져와서...콤보에 세팅하는걸로 한다..우겨서 지금 맹글어놓는디..ㅠㅠ
      //// 2005-11-14
      with ADOQuery do
      begin
         Sql.Clear;
         Sql.ADD('SELECT WK_SUS_CLS||''/''||RSN_NM FROM GBSALBCT A, GAVACCDT B ');
         Sql.ADD('WHERE ID = ' + QuotedStr(sed_ID) + ' ');
         Sql.ADD('  AND WK_SUS_CLS *= RSN_CD ');
         Open;
         if ADOQuery.Fields[0].AsString > '' then
         begin
            ComboBox1.ItemIndex := ComboBox1.Items.IndexOf(ADOQuery.Fields[0].AsString);
         end;
      end;
//////2008.12.19
      Button1Click(sender);
      Button5Click(sender);
      Button12Click(sender);
      Button16Click(sender);
      Button20Click(sender);
//////2008.12.19

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TTMGA1000S.qry_find(sID: string; Sender: TObject);
var
   sed_ID: string;
begin
   try
      Screen.Cursor := crHourGlass; //모래시계시작

      cbb_School.Visible := False;
      cbb_Licen.Visible := False;
      ed_dong.Clear;

      sed_ID := sID;

      CDSetnm.SQL.Clear;
      CDSetnm.SQL.Text := ' SELECT * FROM GAINSAMT '
         + ' WHERE ID = ''' + sed_ID + ''' '
         + '    OR NM = ''' + sed_ID + ''' ';
      CDSetnm.Open;

      CDSet2.Active := False;
      CDSet7.Active := False;
      CDSet91.Active := False;
      CDSet11.Active := False;
      CDSetgb.Active := False;

      CDSetnm.Active := True;

      if (Length(sed_ID) > 0) and (CDSetnm.IsEmpty) and (s_INSA_CLS <> '2') then
      begin
         pc_1.Enabled := True;
         pc_1.Visible := true;
         sInsert_chk := '';
         CDSetphoto.Active := False;
         if Messagedlg('직원이 없습니다. 신규 입력하시겠습니까 ?', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
         begin // NO   신규입력하지 않을때
            ed_ID.Clear;
            ed_ID.setfocus;
            pn_1.Enabled := false;
            pn_2.Enabled := false;
            pc_1.Enabled := false;
            dbed_RET_DTE.Enabled := True;
            dbed_RET_DTE.Color := clWindow;
            sInsert_chk := 'insertNO';
            Exit;
         end
         else
         begin // YES  신규입력 할때

          if (Trim(ed_ID.Text)[1] <'A')or (Trim(ed_ID.Text)[1] >'Z')  then
              begin
              ShowMessage('개인번호 입력형식이 틀렸습니다.확인하세요! !');
              ed_ID.Text :='';
              exit;
              end;

            dbed_ID.Visible := True;
            dbed_ID.Enabled := True;
            ed_ID.Visible := False;

            bbt_inputClick(Sender);
            CDSetnm.FieldByName('ID').AsString := ed_ID.Text;
            dbed_ID.SetFocus;
            sed_ID := '';
            dbed_NM.SetFocus;
            pc_1.Visible := false;
            dbed_RET_DTE.Enabled := False;
            dbed_RET_DTE.Color := clSilver;
            sInsert_chk := 'insert';
            Exit;
         end;
      end
      else
      begin
         sed_ID := dbed_ID.Text;
         ed_ID.Text := dbed_ID.Text;
         if dbed_ID.Visible then
         begin
            dbed_ID.SelectAll;
            dbed_ID.SetFocus;
         end
         else
         begin
            ed_ID.SelectAll;
            ed_ID.SetFocus;
         end;
         pc_1.Visible := True;
      end;
      (*
          if (dblcbx_JobType.KeyValue <> '') and (s_INSA_CLS = '1') and
             (Not (StrToInt(dblcbx_JobType.KeyValue) in [14,15,16,80,91,92,95,96,97])) then
          begin
            CDSetnm.SQL.Clear;
            CDSetnm.SQL.Text := ' SELECT * FROM GAINSAMT WHERE ID = ''1'' ';
            CDSetnm.Open;

            ShowMessage('사용권한이 없습니다 !');
            ed_ID.Clear;
            ed_ID.SetFocus;
            pn_1.Enabled := False;
            pn_2.Enabled := False;
            pc_1.Enabled := False;
            Exit;
          end
          else if (dblcbx_JobType.KeyValue <> '') and (s_INSA_CLS = '2') and
             (Not (StrToInt(dblcbx_JobType.KeyValue) in [32,43,72])) then
          begin
            CDSetnm.SQL.Clear;
            CDSetnm.SQL.Text := ' SELECT * FROM GAINSAMT WHERE ID = ''1'' ';
            CDSetnm.Open;

            ShowMessage('사용권한이 없습니다 !');
            ed_ID.Clear;
            ed_ID.SetFocus;
            pn_1.Enabled := False;
            pn_2.Enabled := False;
            pc_1.Enabled := False;
            Exit;
          end;
       *)
      if (s_INSA_CLS = '2') then
      begin
         pn_1.Enabled := False;
         pn_2.Enabled := False;
         pc_1.Enabled := True;
      end;

      //양력음력 조회시
      if CDSetnm.FieldByName('BRTH_CLS').AsString = '양' then
      begin
         lb_brth.Caption := '';
      end;

      if CDSetnm.FieldByName('BRTH_CLS').AsString = '' then
      begin
         lb_brth.Caption := '';
      end;

      if CDSetnm.FieldByName('BRTH_CLS').AsString = '음' then
         CheckBox4.Checked := True
      else
         CheckBox4.Checked := False;

      if CDSetnm.FieldByName('HOUSING_YN').AsString = '1' then
         CheckBox1.Checked := True
      else
         CheckBox1.Checked := False;

      if CDSetnm.FieldByName('MRY').AsString = '1' then
         CheckBox2.Checked := True
      else
         CheckBox2.Checked := False;

      if CDSetnm.FieldByName('GUN_BO').AsString = '1' then
         CheckBox5.Checked := True
      else
         CheckBox5.Checked := False;

      // 파라미터의 대입 (노조가입여부}
      CDSetgb.Active := False;
      CDSetgb.Parameters.ParamByName('IN_ID').Value := sed_ID;
      CDSetgb.Active := True;

      if CDSetgb.FieldByName('UNFEE_DEDCD').AsString = 'T' then
         CheckBox3.Checked := True
      else
         CheckBox3.Checked := False;

      Screen.Cursor := crHourGlass; //모래시계시작

      //    dce_release();

          // 파라미터의 대입 (사진정보}
      CDSetphoto.Active := False;
      CDSetphoto.Parameters.ParamByName('IN_ID').Value := sed_ID;
      CDSetphoto.Active := True;

      //파라미터의 대입 (병역사항)
      CDSet2.Active := False;
      CDSet2.Parameters.ParamByName('IN_ID').Value := sed_ID;
      CDSet2.Active := True;


      //파라미터의 대입 (본원외경력사항)
      CDSet7.Active := False;
      CDSet7.Parameters.ParamByName('IN_ID').Value := sed_ID;
      CDSet7.Active := True;

      //파라미터의 대입 (위원회사항)
      CDSet10.Active := False;
      CDSet10.Parameters.ParamByName('IN_ID').Value := sed_ID;
      CDSet10.Active := True;

      //파라미터의 대입 (발령사항) //
      if cbx_YN2.State = cbUnchecked then
      begin
         CDSet11.Active := False;
         CDSet11.Parameters.ParamByName('IN_ID').Value := sed_ID;
         CDSet11.Filtered := False;
         CDSet11.Active := True;
      end
      else
      begin
         CDSet11.Active := False;
         CDSet11.Parameters.ParamByName('IN_ID').Value := sed_ID;
         CDSet11.Filter := 'CLS_CD <> ''51''';
         CDSet11.Filtered := True;
         CDSet11.Active := True;
      end;

      //    dce_release();

   finally
      Screen.Cursor := crDefault; //모래시계끝
   end;
end;

procedure TTMGA1000S.qry_Clear;
var
   sed_ID: string;
begin
   try
      cbb_School.Visible := False;
      cbb_Licen.Visible := False;

      ed_dong.Clear;

      CheckBox1.Checked := False;
      CheckBox2.Checked := False;
      CheckBox3.Checked := False;
      CheckBox4.Checked := False;
      CheckBox5.Checked := False;
      cbx_YN.Checked := False;

      Screen.Cursor := crHourGlass; //모래시계시작

      CDSetnm.Append;
      CDSetnm.FieldByName('ID').AsString := ed_ID.Text;

      Screen.Cursor := crHourGlass; //모래시계시작

      //    dce_release();

          //파라미터의 대입 (사진정보)
      CDSetphoto.Active := False;
      CDSetphoto.Parameters.ParamByName('IN_ID').Value := sed_ID;
      CDSetphoto.Active := True;

      //파라미터의 대입 (병역사항)
      CDSet2.Active := False;
      CDSet2.Parameters.ParamByName('IN_ID').Value := ed_ID.Text;
      CDSet2.Active := True;


      //파라미터의 대입 (본원외경력사항)
      CDSet7.Active := False;
      CDSet7.Parameters.ParamByName('IN_ID').Value := ed_ID.Text;
      CDSet7.Active := True;


      //파라미터의 대입 (위원회사항)
      CDSet10.Active := False;
      CDSet10.Parameters.ParamByName('IN_ID').Value := ed_ID.Text;
      CDSet10.Active := True;

      //파라미터의 대입 (발령사항)
      CDSet11.Active := False;
      CDSet11.Parameters.ParamByName('IN_ID').Value := ed_ID.Text;
      CDSet11.Active := True;

      //    dce_release();

   finally
      Screen.Cursor := crDefault; //모래시계끝
   end;
end;

procedure TTMGA1000S.bbt_saveClick(Sender: TObject);
begin
   if (dblcbx_JobType.KeyValue <> '') and (sUserID = '54321') and
      (not (StrToInt(dblcbx_JobType.KeyValue) in [14, 15, 16, 80, 91, 92, 95, 96, 97])) then
   begin
      ShowMessage('사용권한이 없습니다 !');
      exit;
   end;

   if Length(Trim(ed_ID.Text)) > 0 then
      begin
      dbed_ID.Text :=ed_ID.Text ;
      end;

   if Length(Trim(dbed_ID.Text)) = 0 then
   begin
      ShowMessage('개인번호를 입력하세요 !');
      exit;
   end;

///2008.12.20
   if (Trim(ed_ID.Text)[1] <'A')or (Trim(ed_ID.Text)[1] >'Z')  then
   begin
      ShowMessage('개인번호 입력형식이 틀렸습니다.확인하세요! !');
      ed_ID.Text :='';
      exit;
   end;

   if Length(Trim(dbed_NM.Text)) = 0 then
   begin
      ShowMessage('성명을 입력하세요 !');
      dbed_NM.SetFocus;
      exit;
   end;

   if Length(Trim(dbed_SSN.Text)) = 0 then
   begin
      ShowMessage('주민등록번호를 입력하세요 !');
      dbed_SSN.SetFocus;
      exit;
   end;

   if Length(Trim(dbed_IN_DTE.Text)) <> 8 then
   begin
      ShowMessage('입사일자를 확인하세요 !');
      dbed_IN_DTE.SetFocus;
      exit;
   end;

   if Length(Trim(dbed_PYSTEP_DTE.Text)) <> 6 then
   begin
      ShowMessage('호봉승급기준월을 확인하세요 !');
      exit;
   end;

   // 음력 여부
   if CheckBox4.State = cbChecked then
   begin
      CDSetnm.Edit;
      CDSetnm.FieldByName('BRTH_CLS').AsString := '음';
   end
   else
   begin
      CDSetnm.Edit;
      CDSetnm.FieldByName('BRTH_CLS').AsString := '양';
   end;

   // 주택소유여부
   if CheckBox1.State = cbChecked then
   begin
      CDSetnm.Edit;
      CDSetnm.FieldByName('HOUSING_YN').AsString := '1';
   end
   else
   begin
      CDSetnm.Edit;
      CDSetnm.FieldByName('HOUSING_YN').AsString := '0';
   end;

   // 결혼여부
   if CheckBox2.State = cbChecked then
   begin
      CDSetnm.Edit;
      CDSetnm.FieldByName('MRY').AsString := '1';
   end
   else
   begin
      CDSetnm.Edit;
      CDSetnm.FieldByName('MRY').AsString := '0';
   end;

   if CheckBox5.State = cbChecked then
   begin
      CDSetnm.Edit;
      CDSetnm.FieldByName('GUN_BO').AsString := '1';
   end
   else
   begin
      CDSetnm.Edit;
      CDSetnm.FieldByName('GUN_BO').AsString := '0';
   end;

   try
      Screen.Cursor := crSqlWait;

      try
         //클라이언트 데이터셋의 작업내역을 DB에 반영하기 위한 문장.
         //데이터셋의 상태를 감지하여 Insert, Update, Delete를 반영
         with CDSet2 do
         begin
            if (State in [dsEdit, dsInsert]) then
               Post;
         end;

         with CDSet7 do
         begin
            if (State in [dsEdit, dsInsert]) then
               Post;
         end;



         with CDSetnm do
         begin
            if (State in [dsEdit, dsInsert]) then
               Post;
         end;
       
         ed_ID.Text := CDSetnm.FieldByName('ID').AsString;
         ed_ID.Visible := True;
         dbed_ID.Visible := False;
         dbed_ID.Enabled := False;
         ShowMessage('저장하였습니다 !');
         pc_1.Visible := true;
         pc_1.Enabled := True;
         dbed_RET_DTE.Enabled := True;
         dbed_RET_DTE.Color := clWindow;

      except
      end;

   finally
      Screen.Cursor := crDefault;
      if ed_ID.Visible then
         ed_ID.SetFocus
      else
         dbed_ID.SetFocus;
   end;

end;

procedure TTMGA1000S.bbt_inputClick(Sender: TObject);
begin
   //개인번호를 제외한 판넬을 Enabled 시킨다.
   pn_1.Enabled := True;
   pn_2.Enabled := True;
   pc_1.Enabled := True;

   if (CDSetnm.Modified) or (CDSetnm.State in [dsEdit, dsInsert]) or
      (CDSet2.Modified) or (CDSet2.State in [dsEdit, dsInsert]) or
      (CDSet7.Modified) or (CDSet7.State in [dsEdit, dsInsert]) or
      (CDSet11.Modified) or (CDSet11.State in [dsEdit, dsInsert]) then
   begin
      ShowMessage('변경된 내용이 있습니다 ! 변경된 내용을 먼저 저장하세요...');
      bbt_save.SetFocus;
      Exit;
   end;

   dbed_ID.Enabled := True;
   ed_ID.Visible := False;
   dbed_ID.Visible := True;

   qry_Clear;

   dbed_ID.SetFocus;
end;

procedure TTMGA1000S.CDSet2BeforePost(DataSet: TDataSet);
begin
   //개인번호를 받아온다
   CDSet2.FieldByName('ID').Value := CDSetnm.FieldByName('ID').Value;
end;

procedure TTMGA1000S.CDSet7BeforePost(DataSet: TDataSet);
var
   iResult, sExceptStr: string;
   bKeyEdit: Boolean;
begin

   try
      Screen.Cursor := crHourGlass; //모래시계시작
      if CDSet7.State in [dsEdit,dsInsert] then
      begin
         if (Trim(CDSet7.FieldByName('WKAT_NM').AsString) = '') then
         begin
            DispMsg(DBGrid6, CDSet7WKAT_NM, '근무처명을 입력하십시오.');
            Abort;
            exit;
         end;

        if CDSet7.State in [DsInsert] then
           CDSet7.FieldByName('SEQ').Value := GAWOIWKTSEQ_Return(CDSet7.FieldByName('ID').AsString);

         if IsDuplicated(CDSet7, 'GAWOIWKT', 'ID,SEQ', bKeyEdit) then
         begin
            DispMsg(DBGrid6, CDSet7CRR_SDTE, '동일한 경력사항이 존재합니다. 다시 확인하시기 바랍니다.');
            Abort;
            exit;
         end;

        if bKeyEdit then
           sExceptStr := 'SEQ'
        else
           sExceptStr := '';

        CDSet7.FieldByName('EDIT_DTE').Value := GetSysTime;
        CDSet7.FieldByName('EDIT_ID').Value := s_UserId;

        if CDSet7.State in [DsInsert] then
           iResult := FAllTableFieldInsertQuery_I(CDSet7, 'GAWOIWKT')
        else if CDSet7.State in [DsEdit] then
           iResult := FAllTableFieldUpdateQuery_I(CDSet7, 'GAWOIWKT', sExceptStr);

        if iResult <> 'OK' then
        begin
           MessageDlg('저장 중 오류가 발생했습니다. 다시 확인하신 후 저장하시기 바랍니다.', mtWarning, [mbOk], 0);
           CDSet7.Cancel;
           Abort;
           Exit;
        end
        else begin
           IsSaved := True;
           if bKeyEdit  or (CDSet7.State in [DsInsert]) then
           begin
              CDSet7.FieldByName('orgSEQ').Value := CDSet7.FieldByName('SEQ').AsInteger;
           end;
        end;
      end;
   finally
      Screen.Cursor := crDefault;
   end;
/////////////////////////////////
end;

procedure TTMGA1000S.CDSet7BeforeDelete(DataSet: TDataSet);
var
   iResult: string;
begin
   try
      Screen.Cursor := crHourGlass; //모래시계시작

      iResult := FAllTableFieldDeleteQuery_I(CDSet7, 'GAWOIWKT');

      if iResult <> 'OK' then
         CDSet7.Cancel;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TTMGA1000S.CDSet11BeforePost(DataSet: TDataSet);
begin
   //개인번호를 받아온다
   //   CDSet11.FieldByName('ID').Value := CDSetnm.FieldByName('ID').Value;
end;

procedure TTMGA1000S.bbt_del11Click(Sender: TObject);
var
   sState, sA_ID, sA_DTE, sA_CLS_CD, sA_DUTY_CD: string;
   sA_EDTE: string;
   iA_SEQ: integer;
   sDUTY_CD1: string;
   sPOS_DTE1: string;
   sPOS_EDTE1: string;
   sDUTY_CD2: string;
   sPOS_DTE2: string;
   sPOS_EDTE2: string;
   sDUTY_CD3: string;
   sPOS_DTE3: string;
   sPOS_EDTE3: string;
   sDUTY_CD4: string;
   sPOS_DTE4: string;
   sPOS_EDTE4: string;
   sDUTY_CD5: string;
   sPOS_DTE5: string;
   sPOS_EDTE5: string;
   sBRANCH_CD: string;
   sPYSTEP_DTE: string;
   sID: string;

   tmp_Date: TDate;

label
   NoPYSTEM;

begin
   if (dbed_ID.Text = '') then
      Exit;

   if (CDSet11.RecordCount = 0) then
   begin
      MessageDlg('삭제할 발령사항이 없습니다', mtWarning, [mbOk], 0);
      Exit;
   end;

   if (CDSetnm.Modified) or (CDSetnm.State in [dsEdit, dsInsert]) or
      (CDSet2.Modified) or (CDSet2.State in [dsEdit, dsInsert]) or
      (CDSet7.Modified) or (CDSet7.State in [dsEdit, dsInsert]) or
      (CDSet11.Modified) or (CDSet11.State in [dsEdit, dsInsert]) then
   begin
      MessageDlg('변경된 내용이 있습니다 ! 변경된 내용을 먼저 저장하세요...', mtWarning, [mbOk], 0);
      bbt_save.SetFocus;
      Exit;
   end;

   try
      Screen.Cursor := crDefault; //모래시계끝

      if CDSet11.RecNo <> 1 then
      begin
         max_Date := '';
         goto NoPYSTEM;
      end;

      if not ((CDSet11.FieldByName('CLS_CD').Value = 37) or (CDSet11.FieldByName('CLS_CD').Value = 38) or
         (CDSet11.FieldByName('CLS_CD').Value = 81) or (CDSet11.FieldByName('CLS_CD').Value = 82) or
         (CDSet11.FieldByName('CLS_CD').Value = 83) or (CDSet11.FieldByName('CLS_CD').Value = 84) or
         (CDSet11.FieldByName('CLS_CD').Value = 85) or (CDSet11.FieldByName('CLS_CD').Value = 86) or
         (CDSet11.FieldByName('CLS_CD').Value = 87) or (CDSet11.FieldByName('CLS_CD').Value = 88) or
         (CDSet11.FieldByName('CLS_CD').Value = 89) or (CDSet11.FieldByName('CLS_CD').Value = 84)) then
      begin
         max_Date := '';
         goto NoPYSTEM;
      end;

      if Length(CDSetnm.FieldByName('PYSTEP_DTE').AsString) > 0 then
         max_Date := CDSetnm.FieldByName('PYSTEP_DTE').AsString + '01'
      else
         max_Date := '';

      if Length(max_Date) > 0 then
         tmp_Date := StrToDate2(max_Date)
      else
      begin
         TMGA1000S.max_Date := '';
         goto NoPYSTEM;
      end;

      case CDSet11.FieldByName('CLS_CD').Value of
         37:
            begin
               tmp_Date := IncMonth(tmp_Date, -19);
            end;
         38:
            begin
               tmp_Date := IncMonth(tmp_Date, -19);
            end;
         81:
            begin
               tmp_Date := IncMonth(tmp_Date, -25);
            end;
         82:
            begin
               tmp_Date := IncMonth(tmp_Date, -25);
            end;
         83:
            begin
               tmp_Date := IncMonth(tmp_Date, -25);
            end;
         84:
            begin
               tmp_Date := IncMonth(tmp_Date, -31);
            end;
         85:
            begin
               tmp_Date := IncMonth(tmp_Date, -31);
            end;
         86:
            begin
               tmp_Date := IncMonth(tmp_Date, -31);
            end;
         87:
            begin
               tmp_Date := IncMonth(tmp_Date, -31);
            end;
         88:
            begin
               tmp_Date := IncMonth(tmp_Date, -31);
            end;
         89:
            begin
               tmp_Date := IncMonth(tmp_Date, -31);
            end;
         34:
            begin
               tmp_Date := IncMonth(tmp_Date, -16);
            end;
      end;

      TMGA1000S.max_Date := FormatDateTime('yyyymm', tmp_Date);

      ////호봉승급기준월
      if (length(TMGA1000S.max_Date) <> 0) and (TMGA1000S.max_Date <> TMGA1000S.CDSetnm.FieldByName('PYSTEP_DTE').Value) then
      begin
         case MessageDlg('호봉승급기준월을 ' + Copy(TMGA1000S.max_Date, 1, 4) + '-' + Copy(TMGA1000S.max_Date, 5, 2) +
            '으로 변경하시겠습니까 ?', mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
            mrNo: TMGA1000S.max_Date := '';
            mrCancel: Exit;
         end;
      end;
      NoPYSTEM:

      //발령사항을 assign
           //개인번호
      sA_ID := CDSet11.FieldByName('ID').AsString;
      //발령일자를 받아온다.
      sA_DTE := CDSet11.FieldByName('DTE').AsString;
      //발령구분을 받아온다.
      sA_CLS_CD := CDSet11.FieldByName('CLS_CD').AsString;
      sA_DUTY_CD := CDSet11.FieldByName('DUTY_CD').AsString;
      sA_EDTE := CDSet11.FieldByName('EDTE').AsString;
      //개인번호
      sID := CDSet11.FieldByName('ID').Value;
      ////호봉승급기준월
      sPYSTEP_DTE := Trim(CDSetnm.FieldByName('PYSTEP_DTE').AsString);
      //부문소속
      sBRANCH_CD := Trim(CDSetnm.FieldByName('BRANCH_CD').AsString);

      //직책 (직원마스타의 직책코드, 발령일자, 종료일 조회)
      sDUTY_CD1 := Trim(CDSetnm.FieldByName('DUTY_CD1').AsString);
      sPOS_DTE1 := Trim(CDSetnm.FieldByName('POS_DTE1').AsString);
      sPOS_EDTE1 := Trim(CDSetnm.FieldByName('POS_EDTE1').AsString);
      sDUTY_CD2 := Trim(CDSetnm.FieldByName('DUTY_CD2').AsString);
      sPOS_DTE2 := Trim(CDSetnm.FieldByName('POS_DTE2').AsString);
      sPOS_EDTE2 := Trim(CDSetnm.FieldByName('POS_EDTE2').AsString);
      sDUTY_CD3 := Trim(CDSetnm.FieldByName('DUTY_CD3').AsString);
      sPOS_DTE3 := Trim(CDSetnm.FieldByName('POS_DTE3').AsString);
      sPOS_EDTE3 := Trim(CDSetnm.FieldByName('POS_EDTE3').AsString);
      sDUTY_CD4 := Trim(CDSetnm.FieldByName('DUTY_CD4').AsString);
      sPOS_DTE4 := Trim(CDSetnm.FieldByName('POS_DTE4').AsString);
      sPOS_EDTE4 := Trim(CDSetnm.FieldByName('POS_EDTE4').AsString);
      sDUTY_CD5 := Trim(CDSetnm.FieldByName('DUTY_CD5').AsString);
      sPOS_DTE5 := Trim(CDSetnm.FieldByName('POS_DTE5').AsString);
      sPOS_EDTE5 := Trim(CDSetnm.FieldByName('POS_EDTE5').AsString);

      //발령사항을 삭제한다.
      sState := 'delete';

      case MessageDlg('삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) of
         mrNO: exit;
      end;

      iA_SEQ := TMGA1000S.CDSet11.FieldByName('SEQ').AsInteger;
      tmp_GAAPOINT.SQL.Clear;
      tmp_GAAPOINT.SQL.Text := ' DELETE GAAPOINT WHERE ID = ''' + sA_ID + '''  '
         + ' AND DTE = ''' + sA_DTE + '''  '
         + ' AND SEQ = ' + IntToStr(iA_SEQ);
      tmp_GAAPOINT.ExecSQL;


      tmp_GAAPOINT.SQL.Clear;
      tmp_GAAPOINT.SQL.Text := 'EXEC PRC_GAAPOINT ''' + sA_ID + ''' ';
      tmp_GAAPOINT.ExecSQL;

      
      if ((sA_CLS_CD = '28') or (sA_CLS_CD = '29') or
         (sA_CLS_CD = '30') or (sA_CLS_CD = '31') or
         (sA_CLS_CD = '32') or (sA_CLS_CD = '33') or
         (sA_CLS_CD = '61') or (sA_CLS_CD = '62')) then
      begin
        Update_gbsalbct(sA_ID,'','','');
      end;

      if Length(max_Date) > 0 then
      begin
         CDSetnm.Edit;
         CDSetnm.FieldByName('PYSTEP_DTE').AsString := max_Date;
         CDSetnm.Post;
      end;
      GAAPOINT3010_U1(sA_ID);

      MessageDlg('발령사항 삭제가 완료되었습니다.', mtWarning, [mbOk], 0);

      bbt_findClick(Sender);

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TTMGA1000S.Btn105_IClick(Sender: TObject);
begin
   //Insert 혹은 Append를 사용하여 새로운 데이터를 추가한다.
   //ApplyUpdates를 호출하기 전에는 DB에 반영되지 않는다.
   CDSet7.Append;
end;

procedure TTMGA1000S.Btn105_DClick(Sender: TObject);
begin
   //recordcount가 0보다 큰경우 삭제가 이루어지도록 설정.
   if CDSet7.RecordCount > 0 then
   begin
      case MessageDlg('삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) of
         mrYes:
            CDSet7.Delete;
      end;
   end;
end;

procedure TTMGA1000S.Btn107_DClick(Sender: TObject);
begin
{//2008.12.19
   //recordcount가 0보다 큰경우 삭제가 이루어지도록 설정.
   if CDSet9.RecordCount > 0 then
   begin
      case MessageDlg('삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) of
         mrYes:
            CDSet9.Delete;
      end;
   end;
//2008.12.19}
end;

procedure TTMGA1000S.dblcbx_9KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = vk_delete then
   begin
      CDSetnm.Edit;
      Remove_Field.Value := '';
   end;
end;

procedure TTMGA1000S.dblcbx_SRVCECLS_CDEnter(Sender: TObject);
begin
   Remove_Field := (Sender as TDBLookupCombobox).Field;
end;

procedure TTMGA1000S.dblcbx_SRVCECLS_CDKeyDown(Sender: TObject;
   var Key: Word; Shift: TShiftState);
begin
   if Key = vk_delete then
   begin
      CDSet2.Edit;
      Remove_Field.Value := '';
   end;
end;

procedure TTMGA1000S.DSnmDataChange(Sender: TObject; Field: TField);
var
   sBirth, sNew_Date, sCur_Date, sLun_Y: string;
begin
   if CDSetnm.FieldByName('BRTH_CLS').AsString = '음' then
   begin
      GADMCOS.CDSet_Sysdate.Active := False;
      GADMCOS.CDSet_Sysdate.Active := True;
      sCur_Date := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString;
      //해당해의 음력설을 찾는다
      sNew_Date := Lunar2Solar(GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').AsString + '0101', 0);
      if sCur_Date < sNew_Date then
      begin
         //설이전일때
         sLun_Y := IntToStr(StrToInt(Copy(sCur_Date, 1, 4)) - 1);
      end
      else
      begin
         //설이후일때
         sLun_Y := Copy(sCur_Date, 1, 4);
      end;
      sBirth := sLun_Y
         + copy(CDSetnm.FieldByName('BRTH').AsString, 5, 4);
      sBirth := Copy(Lunar2Solar(sBirth, 0), 5, 4);
      Insert('월 ', sBirth, 3);
      Insert('일', sBirth, 8);
      lb_brth.Caption := sBirth;
   end
   else
   begin
      lb_brth.Caption := '';
   end;

end;

procedure TTMGA1000S.cbb_SchoolKeyPress(Sender: TObject; var Key: Char);
var
   S: array[0..255] of Char;
   sText, sString: string;
begin
///// 2007-12-03 (-)
{
   if Length(Trim(cbb_School.Text)) = 0 then
      Exit;

   if (Length(Trim(cbb_School.Text)) > 0) and (Key = #13) then
   begin
      if (cbb_School.ItemIndex >= 0) and (cbb_School.DroppedDown) then
      begin
         cbb_School.DroppedDown := False;
         cbb_School.Visible := False;

         if DBGrid1.SelectedIndex = 1 then
            DBGrid1.SelectedIndex := 2
         else if DBGrid1.SelectedIndex = 4 then
            DBGrid1.SelectedIndex := 5
         else if DBGrid1.SelectedIndex = 5 then
            DBGrid1.SelectedIndex := 6;

         DBGrid1.SetFocus;
         Exit;
      end;

      sText := cbb_School.Text + '%';
      cbb_School.Clear;
      st_SchoolCd.Clear;

      with CDSet12 do
      begin
         Sql.Clear;
         sString := ' SELECT '
            + '    CCD,      '
            + '    CODEGUBN, '
            + '    CODNAME,  '
            + '    ETC       '
            + 'FROM CCCODEST ';
         if DBGrid1.SelectedIndex = 1 then
            sString := sString + ' WHERE CODEGUBN = ''001'' ' // 학교
         else if (DBGrid1.SelectedIndex = 4) or (DBGrid1.SelectedIndex = 5) then
            sString := sString + ' WHERE CODEGUBN = ''023'' '; // 학과

         if Trim(sText) <> '' then
            sString := sString + ' AND CODNAME LIKE ''' + sText + ''' ';

         sString := sString + ' ORDER BY CODNAME';

         Sql.Text := sString;
         Open;

         while not Eof do
         begin
            cbb_School.Items.Add(FieldByName('CODNAME').AsString);
            st_SchoolCd.Add(FieldByName('CCD').AsString);
            Next;
         end;
      end;

      if CDSet12.IsEmpty then
      begin
         cbb_School.Text := Copy(sText, 1, Length(sText) - 1);
         ShowMessage('검색대상이 없습니다 !');
         Exit;
      end;

      StrPCopy(S, cbb_School.Text);
      // LB_SELECTSTRING message는 S(Edit1.Text)에 가장 근접한 list item의
      // index를 리턴한다
      with cbb_School do
      begin
         ItemIndex := Perform(LB_SELECTSTRING, 0, LongInt(@S));
         cbb_School.Text := Items[ItemIndex];
      end;

      if Length(CDSetnm.FieldByName('ID').AsString) = 0 then
         Exit;

      //cbb_School.droppedDown := True;
      with CDSet3 do
      begin
         //if not (State in [dsEdit, dsInsert] ) then
         Edit;

         // 학교
         if DBGrid1.SelectedIndex = 1 then
         begin
            FieldByName('SCHOOL_NM_CD').AsString := st_SchoolCd[cbb_School.ItemIndex];
            FieldByName('CODNAME').AsString := cbb_School.Text;
         end
            // 전공
         else if (DBGrid1.SelectedIndex = 4) then
         begin
            FieldByName('SUBJECT_CD').AsString := st_SchoolCd[cbb_School.ItemIndex];
            FieldByName('SUBJECT_NM').AsString := cbb_School.Text;
         end
            // 부전공
         else if (DBGrid1.SelectedIndex = 5) then
         begin
            FieldByName('MAJ2_CD').AsString := st_SchoolCd[cbb_School.ItemIndex];
            FieldByName('MAJ2_NM').AsString := cbb_School.Text;
         end;
      end;

      cbb_School.DroppedDown := True;

      Key := #0;
   end;
}
end;

procedure TTMGA1000S.cbb_SchoolExit(Sender: TObject);
begin
////// 2007-12-03 (-)
{
   if (DBGrid1.SelectedIndex = 1) or (DBGrid1.SelectedIndex = 2) then
   begin
      if cbb_School.Text <> CDSet3.FieldByName('CODNAME').AsString then
      begin
         if Length(Trim(cbb_School.Text)) = 0 then
         begin
            CDSet3.Edit;
            CDSet3.FieldByName('SCHOOL_NM_CD').AsString := '';
            CDSet3.FieldByName('CODNAME').AsString := '';
         end
         else
         begin
            if cbb_School.ItemIndex >= 0 then
            begin
               CDSet3.Edit;
               CDSet3.FieldByName('SCHOOL_NM_CD').AsString := st_SchoolCd[cbb_School.ItemIndex];
               CDSet3.FieldByName('CODNAME').AsString := cbb_School.Text;
            end;
         end;
      end;
   end
      //else if DBGrid1.SelectedIndex = 5 then
   else if (DBGrid1.SelectedIndex = 4)  then
   begin
      if cbb_School.Text <> CDSet3.FieldByName('SUBJECT_NM').AsString then
      begin
         if Length(Trim(cbb_School.Text)) = 0 then
         begin
            CDSet3.Edit;
            CDSet3.FieldByName('SUBJECT_CD').AsString := '';
            CDSet3.FieldByName('SUBJECT_NM').AsString := '';
         end
         else
         begin
            if cbb_School.ItemIndex >= 0 then
            begin
               CDSet3.Edit;
               CDSet3.FieldByName('SUBJECT_CD').AsString := st_SchoolCd[cbb_School.ItemIndex];
               CDSet3.FieldByName('SUBJECT_NM').AsString := cbb_School.Text;
            end;
         end;
      end;
   end
   else if (DBGrid1.SelectedIndex = 6) then
   begin
      if cbb_School.Text <> CDSet3.FieldByName('MAJ2_NM').AsString then
      begin
         if Length(Trim(cbb_School.Text)) = 0 then
         begin
            CDSet3.Edit;
            CDSet3.FieldByName('MAJ2_CD').AsString := '';
            CDSet3.FieldByName('MAJ2_NM').AsString := '';
         end
         else
         begin
            if cbb_School.ItemIndex >= 0 then
            begin
               CDSet3.Edit;
               CDSet3.FieldByName('MAJ2_CD').AsString := st_SchoolCd[cbb_School.ItemIndex];
               CDSet3.FieldByName('MAJ2_NM').AsString := cbb_School.Text;
            end;
         end;
      end;
   end;
}   
end;

procedure TTMGA1000S.cbb_LicenExit(Sender: TObject);
begin
///////// 2007-12-03 (-)
{
   if (DBGrid4.SelectedIndex = 1) or (DBGrid4.SelectedIndex = 2) then
   begin
      //if cbb_Licen.Text <> CDSet5.FieldByName('LIC_NM').AsString then
      begin
         if Length(Trim(cbb_Licen.Text)) = 0 then
         begin
            CDSet5.Edit;
         end
         else
         begin
            if cbb_Licen.ItemIndex >= 0 then
            begin
               CDSet5.Edit;
               CDSet5.FieldByName('LIC_CD').AsString := st_LicenCd[cbb_Licen.ItemIndex];
               CDSet5.FieldByName('LIC_NM').AsString := cbb_Licen.Text;
            end;
         end;
      end;
   end;
}
//////////////////////////////
end;

procedure TTMGA1000S.cbb_LicenKeyPress(Sender: TObject; var Key: Char);
var
   S: array[0..255] of Char;
   sText, sString: string;
begin
////// 2007-12-13 (-)
{
   if Length(Trim(cbb_Licen.Text)) = 0 then
      Exit;

   if (Length(Trim(cbb_Licen.Text)) > 0) and (Key = #13) then
   begin
      if (cbb_Licen.ItemIndex >= 0) and (cbb_Licen.DroppedDown) then
      begin
         cbb_Licen.DroppedDown := False;
         cbb_Licen.Visible := False;
         DBGrid4.SelectedIndex := 1;
         DBGrid4.SetFocus;
         Exit;
      end;

      sText := cbb_Licen.Text + '%';
      cbb_Licen.Clear;
      st_LicenCd.Clear;

      with CDSet12 do
      begin
         Sql.Clear;
         sString := ' SELECT '
            + '    CCD,      '
            + '    CODEGUBN, '
            + '    CODNAME,  '
            + '    ETC       '
            + 'FROM CCCODEST '
            + 'WHERE CODEGUBN = ''024'' ';
         if Trim(sText) <> '' then
            sString := sString + ' AND CODNAME LIKE ''' + sText + ''' ';

         sString := sString + ' ORDER BY CODNAME';

         Sql.Text := sString;
         Open;

         while not Eof do
         begin
            cbb_Licen.Items.Add(FieldByName('CODNAME').AsString);
            st_LicenCd.Add(FieldByName('CCD').AsString);
            Next;
         end;
      end;

      if CDSet12.IsEmpty then
      begin
         cbb_Licen.Text := Copy(sText, 1, Length(sText) - 1);
         ShowMessage('검색대상이 없습니다 !');
         Exit;
      end;

      StrPCopy(S, cbb_Licen.Text);
      // LB_SELECTSTRING message는 S(Edit1.Text)에 가장 근접한 list item의
      // index를 리턴한다
      with cbb_Licen do
      begin
         ItemIndex := Perform(LB_SELECTSTRING, 0, LongInt(@S));
         cbb_Licen.Text := Items[ItemIndex];
      end;

      //cbb_Licen.DroppedDown := True;

      with CDSet5 do
      begin
         //if not (State in [dsEdit, dsInsert] ) then
         Edit;

         // 자격면허
         FieldByName('LIC_CD').AsString := st_LicenCd[cbb_Licen.ItemIndex];
         FieldByName('LIC_NM').AsString := cbb_Licen.Text;
      end;

      SendMessage(cbb_Licen.Handle, CB_SHOWDROPDOWN, Integer(True), 0);
      Key := #0;
   end;
}
////////////////////////////////
end;

procedure TTMGA1000S.ed_InputKeyPress(Sender: TObject; var Key: Char);
var
   S: array[0..255] of Char;
begin

   if Key = #13 then
   begin
      if Length(Trim(ed_Input.Text)) = 0 then
      begin
         ed_Input.Visible := False;
      end
      else
      begin
         StrPCopy(S, ed_Input.Text);
         // LB_SELECTSTRING message는 S(Edit1.Text)에 가장 근접한 list item의
         // index를 리턴한다

         with dblcbx_JobType do
         begin
            //Text := Perform(LB_SELECTSTRING, 0, LongInt(@S));
            //DropDown;
         end;
         //ed_Input.Visible := False;
      end;
   end;
end;

procedure TTMGA1000S.ed_InputExit(Sender: TObject);
begin
   ed_Input.Visible := False;
end;

procedure TTMGA1000S.CDSet2NewRecord(DataSet: TDataSet);
begin
   if Length(CDSetnm.FieldByName('ID').AsString) = 0 then
   begin
      ShowMessage('인사기본정보 사번이 입력이 안되어 있습니다 !');

      if (CDSet2.Modified) or (CDSet2.State in [dsEdit, dsInsert]) then
         CDSet2.CancelUpdates;

      Exit;
   end;
end;

procedure TTMGA1000S.CDSet7NewRecord(DataSet: TDataSet);
begin
   if Length(CDSetnm.FieldByName('ID').AsString) = 0 then
   begin
      ShowMessage('인사기본정보 사번이 입력이 안되어 있습니다 !');
      if (CDSet7.Modified) or (CDSet7.State in [dsEdit, dsInsert]) then
         CDSet7.CancelUpdates;

      Exit;
   end;

   CDSet7.FieldByName('ID').Value := CDSetnm.FieldByName('ID').AsString;
end;

procedure TTMGA1000S.CDSet11NewRecord(DataSet: TDataSet);
begin
   if Length(CDSetnm.FieldByName('ID').AsString) = 0 then
   begin
      ShowMessage('인사기본정보 사번이 입력이 안되어 있습니다 !');
      if (CDSet11.Modified) or (CDSet11.State in [dsEdit, dsInsert]) then
         CDSet11.CancelUpdates;
      Exit;
   end;

   CDSet11.FieldByName('ID').Value := CDSetnm.FieldByName('ID').AsString;
end;

procedure TTMGA1000S.ed_IDKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      if Length(Trim(ed_ID.Text)) = 0 then
      begin
         ShowMessage('개인번호를 입력하세요 !');
         Exit;
      end;
      bbt_findClick(Sender);
   end;
end;

procedure TTMGA1000S.DBGrid4DrawColumnCell(Sender: TObject;
   const Rect: TRect; DataCol: Integer; Column: TColumn;
   State: TGridDrawState);
begin
   if s_INSA_CLS = '2' then
      Exit;

//////////// 2007-12-03 (-)
{
   if (gdSelected in State) and (DBGrid4.SelectedIndex = 0) and (not CDSet5.IsEmpty) then
   begin
      cbb_Licen.Text := CDSet5.FieldByName('LIC_NM').AsString;
      with cbb_Licen do
      begin
         Left := Rect.Left + DBGrid4.Left;
         Top := Rect.Top + DBGrid4.Top;
         Width := Rect.Right - Rect.Left + 4;
         cbb_Licen.Visible := True;
         cbb_Licen.SetFocus;
      end;
   end;
}   
///////////////////////
   //else
   //  cbb_Licen.Visible := False;

end;

procedure TTMGA1000S.FormKeyUp(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   //F4 눌렀을때 화면 클리어한다

   if (key = vk_F1) then
   begin
      pc_1.ActivePage := TabSheet0;
      DBGrid7.SelectedIndex := 0;
      DBGrid7.SetFocus;
   end
   else if (key = vk_F2) then
   begin
      pc_1.ActivePage := TabSheet1;
   end
   else if (key = vk_F3) then
   begin
      pc_1.ActivePage := TabSheet2;
    end
   else if (key = vk_F4) then
   begin
      pc_1.ActivePage := TabSheet3;
   end
   else if (key = vk_F5) then
   begin
      pc_1.ActivePage := TabSheet4;
      DBGrid6.SelectedIndex := 0;
      DBGrid6.SetFocus;
   end
   else if (key = vk_F6) then
   begin
      pc_1.ActivePage := TabSheet5;
   end
   else if (key = vk_F7) then
   begin
      pc_1.ActivePage := TabSheet6;
   end
   else if (key = vk_F8) then
   begin
      pc_1.ActivePage := TabSheet7;
      DBGrid3.SelectedIndex := 0;
      DBGrid3.SetFocus;
   end
   else if (key = vk_F9) then
   begin
      pc_1.ActivePage := TabSheet8;
      dbed_MIL_NO.SetFocus;
   end
   else if (key = vk_F10) then
   begin

   end
   else if (key = vk_F11) then
   begin
      bbt_clearClick(Sender);
   end
   else if (key = vk_F12) and (s_INSA_CLS <> '2') then
   begin
      bbt_saveClick(Sender);
   end;

end;

procedure TTMGA1000S.CDSet2CalcFields(DataSet: TDataSet);
begin
   DataSet.FieldByName('SERIALNO').AsInteger := DataSet.RecNo;
end;

procedure TTMGA1000S.CDSet3CalcFields(DataSet: TDataSet);
begin
   DataSet.FieldByName('SERIALNO').AsInteger := DataSet.RecNo;
end;

procedure TTMGA1000S.CDSet4CalcFields(DataSet: TDataSet);
begin
   DataSet.FieldByName('SERIALNO').AsInteger := DataSet.RecNo;
end;

procedure TTMGA1000S.CDSet5CalcFields(DataSet: TDataSet);
begin
   DataSet.FieldByName('SERIALNO').AsInteger := DataSet.RecNo;
end;

procedure TTMGA1000S.CDSet7CalcFields(DataSet: TDataSet);
begin
   DataSet.FieldByName('SERIALNO').AsInteger := DataSet.RecNo;
end;

procedure TTMGA1000S.CDSet8CalcFields(DataSet: TDataSet);
begin
   DataSet.FieldByName('SERIALNO').AsInteger := DataSet.RecNo;
end;

procedure TTMGA1000S.CDSet9CalcFields(DataSet: TDataSet);
begin
   DataSet.FieldByName('SERIALNO').AsInteger := DataSet.RecNo;
end;

procedure TTMGA1000S.CDSet10CalcFields(DataSet: TDataSet);
begin
   DataSet.FieldByName('SERIALNO').AsInteger := DataSet.RecNo;
end;

procedure TTMGA1000S.CDSet11CalcFields(DataSet: TDataSet);
begin
   DataSet.FieldByName('SERIALNO').AsInteger := DataSet.RecNo;
end;

procedure TTMGA1000S.CDSet91CalcFields(DataSet: TDataSet);
begin
   DataSet.FieldByName('SERIALNO').AsInteger := DataSet.RecNo;
end;

procedure TTMGA1000S.DBGrid1KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (Shift = [ssCtrl]) and (Key = VK_Control) then
   begin
      with TDBGrid(Sender) do
         if SelectedIndex < (FieldCount - 1) then
            SelectedIndex := SelectedIndex + 1
         else
            SelectedIndex := 0;
////////// 2007-12-03 (-)
{
      cbb_School.Visible := False;
}
////////////////////
   end;
end;

procedure TTMGA1000S.cbb_DeptKeyPress(Sender: TObject; var Key: Char);
var
   S: array[0..255] of Char;
   sText: string;
begin
   if Key = #13 then
   begin
      if Length(Trim(cbb_Dept.Text)) = 0 then
         Exit;

      if cbb_Dept.DroppedDown then
         cbb_Dept.DroppedDown := False
      else
      begin
         sText := cbb_Dept.Text;
         StrPCopy(S, sText);
         // LB_SELECTSTRING message는 S(Edit1.Text)에 가장 근접한 list item의
         // index를 리턴한다
         cbb_Dept.DroppedDown := True;
         //cbb_Dept.ItemIndex := cbb_Dept.Perform(LB_SELECTSTRING, 0, LongInt(@S));
         Key := #0;
      end;
   end;
end;

procedure TTMGA1000S.cbb_DeptExit(Sender: TObject);
begin
   CDSetnm.Edit;

   if (cbb_Dept.ItemIndex >= 0) then
      CDSetnm.FieldByName('DEPT_CD').AsString := st_DeptCD[cbb_Dept.ItemIndex];

   cbb_Dept.Visible := False;
   dblcbx_DEPT.Visible := True;
end;

procedure TTMGA1000S.cbb_Dept2Exit(Sender: TObject);
begin
   if cbb_Dept2.ItemIndex < 0 then
      exit;

   CDSetnm.Edit;

   if (cbb_Dept2.ItemIndex >= 0) then
      CDSetnm.FieldByName('COST_UNT_CD').AsString := st_DeptCD2[cbb_Dept2.ItemIndex];

   cbb_Dept2.Visible := False;
   dblcbx_COST_UNT_CD.Visible := True;

   GADMCOS.CDSet_dept.Locate('CCD', st_DeptCd2[cbb_Dept2.ItemIndex], [loCaseInsensitive]);

   if GADMCOS.CDSet_dept.FieldByName('YN').AsString <> 'Y' then
      ShowMessage('현재 사용하지 않는 부서입니다!  확인하십시오');

end;

procedure TTMGA1000S.cbb_Dept2KeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      if Length(Trim(cbb_Dept2.Text)) = 0 then
         Exit;

      if cbb_Dept2.DroppedDown then
      begin
         if cbb_Dept2.ItemIndex >= 0 then
         begin
            dblcbx_COST_UNT_CD.KeyValue := st_DeptCD2[cbb_Dept2.ItemIndex];

         end;
         cbb_Dept2.DroppedDown := False;
      end
      else
      begin
         cbb_Dept2.DroppedDown := True;
         Key := #0;
      end;
   end;
end;

procedure TTMGA1000S.dblcbx_9Enter(Sender: TObject);
begin
   if (dblcbx_COST_UNT_CD.Text <> '') then
      cbb_Dept2.ItemIndex := st_DeptCd2.IndexOf(dblcbx_COST_UNT_CD.KeyValue)
   else
      cbb_Dept2.ItemIndex := -1;

   cbb_Dept2.Visible := True;
   dblcbx_COST_UNT_CD.Visible := False;
   cbb_Dept2.SetFocus;
end;

procedure TTMGA1000S.DBGrid3KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (Shift = [ssCtrl]) and (Key = VK_Control) then
   begin
      with TDBGrid(Sender) do
         if SelectedIndex < (FieldCount - 1) then
            SelectedIndex := SelectedIndex + 1
         else
            SelectedIndex := 0;
   end;
end;

procedure TTMGA1000S.bbt_clearClick(Sender: TObject);
begin
   //keybd_event
   try
      Screen.Cursor := crHourGlass; //모래시계시작

      qry_find('', Sender);

      ed_ID.Clear;
      ed_ID.Visible := True;
      dbed_ID.Visible := False;
      dbed_ID.Enabled := True;

      pc_1.ActivePage := TabSheet0;
      ed_ID.SetFocus;
      pc_1.Visible := true;
      pc_1.Enabled := True;

   finally
      Screen.Cursor := crDefault; //모래시계끝
      //개인번호를 제외한 판넬을 Enabled 시킨다.
      pn_1.Enabled := False;
      pn_2.Enabled := False;
      pc_1.Visible := False;
      pc_1.Enabled := False;
   end;

end;

procedure TTMGA1000S.DBGrid1DrawColumnCell(Sender: TObject;
   const Rect: TRect; DataCol: Integer; Column: TColumn;
   State: TGridDrawState);
begin
   if s_INSA_CLS = '2' then
      Exit;
end;


procedure SimulateKeystroke(VirtualKey: byte; ScanCode: DWORD);
begin
   // keybd_event 함수를 사용한 키 조합(down, up) 발생
   keybd_event(VirtualKey, // 키의 down
      ScanCode,
      0,
      0);
   keybd_event(VirtualKey, // 키의 up
      ScanCode,
      KEYEVENTF_KEYUP,
      0);
end;

procedure SimulateKeyDown(Key: byte);
begin
   // keybd_event 함수를 사용한 키 down 발생
   keybd_event(Key, 0, 0, 0);
end;

procedure SimulateKeyUp(Key: byte);
begin
   // keybd_event 함수를 사용한 키 up 발생
   keybd_event(Key, 0, KEYEVENTF_KEYUP, 0);
end;

procedure TTMGA1000S.bbt_zipClick(Sender: TObject);
var
   sString: string;
begin
   if (ed_dong.Text = '') then
   begin
      MessageDlg('해당 동을 입력하세요 !', mtWarning, [mbOk], 0);
      ed_dong.SetFocus;
      exit;
   end;

   try
      Screen.Cursor := crHourGlass;

      GA9810S := TGA9810S.create(nil);

      GA9810S.CDSetzip.Close;
      GA9810S.CDSetzip.SQL.Clear;

      sString := ' SELECT ZIPCODE, ZIPNM + '' '' + BUNJI + '' '' + HO ZIPNM FROM GAZIPNOT '
         + ' WHERE AREANAME LIKE ''%' + Trim(ed_dong.Text) + '%'' '
         + ' ORDER BY ZIPCODE';

      GA9810S.CDSetzip.SQL.Text := sString;
      GA9810S.CDSetzip.Open;

      Screen.Cursor := crDefault;

      if GA9810S.showModal = mrOk then
      begin
         CDSetnm.Edit;
         CDSetnm.FieldByName('ADDR_ZIP').Value := GA9810S.CDSetzip.FieldByName('ZIPCODE').Value;
      end;

   finally
      GA9810S.Free;
      Screen.Cursor := crDefault;
   end;
end;

procedure TTMGA1000S.ed_dongKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   //enter 키 눌렀을때
   if (key = vk_return) then
      bbt_zipClick(Sender);
end;



procedure TTMGA1000S.FormActivate(Sender: TObject);
begin
   if chk_form <> 'ok' then
      exit;

   try
      Screen.Cursor := crsqlwait;

      sysdelay(1);

      //직책을 ADD 아이템한다.
      with GADMCOS.CDSet008 do
      begin
         First;
         while not Eof do
         begin
            if (GADMCOS.CDSet008.FieldByName('YN').AsString = 'Y') then
            begin
               cbb_DUTY1.Items.Add(FieldByName('CODNAME').AsString);
               cbb_DUTY2.Items.Add(FieldByName('CODNAME').AsString);
               cbb_DUTY3.Items.Add(FieldByName('CODNAME').AsString);
               cbb_DUTY4.Items.Add(FieldByName('CODNAME').AsString);
               cbb_DUTY5.Items.Add(FieldByName('CODNAME').AsString);
               st_DUTYCd.Add(FieldByName('CCD').AsString);
               Next;
            end
            else
            begin
               Next;
            end;
         end;
      end;

      CDSetnm.SQL.Clear;
      CDSetnm.SQL.Text := 'SELECT * FROM GAINSAMT WHERE ID = ''1'' ';
      CDSetnm.Open;

      //ed_ID.SetFocus ;
      chk_form := '';

   finally
      Screen.Cursor := crdefault;
   end;
end;

procedure TTMGA1000S.bbt_update11Click(Sender: TObject);
begin
   if (dbed_ID.Text = '') then
      Exit;

   if (CDSet11.RecordCount = 0) then
   begin
      ShowMessage('수정할 발령사항이 없습니다');
      Exit;
   end;

   if (CDSetnm.Modified) or (CDSetnm.State in [dsEdit, dsInsert]) or
      (CDSet2.Modified) or (CDSet2.State in [dsEdit, dsInsert]) or
      (CDSet7.Modified) or (CDSet7.State in [dsEdit, dsInsert]) or
      (CDSet11.Modified) or (CDSet11.State in [dsEdit, dsInsert]) then
   begin
      ShowMessage('변경된 내용이 있습니다 ! 변경된 내용을 먼저 저장하세요...');
      bbt_save.SetFocus;
      Exit;
   end;

   //화면을 활성화
   sFlag := 'update';
   GA3010S := TGA3010S.create(nil);
   try
      if GA3010S.showModal = mrOk then
      begin
      end;

   finally
      GA3010S.Free;
   end;

   sFlag := '';
end;

procedure TTMGA1000S.DBGrid7DblClick(Sender: TObject);
begin
   if s_INSA_CLS <> '2' then
      bbt_update11Click(Sender);
end;

procedure TTMGA1000S.DBGrid4ColEnter(Sender: TObject);
begin
//// 2007-12-03 (-)
{
   if (DBGrid4.SelectedIndex <> 0) and (cbb_Licen.Visible) then
      cbb_Licen.Visible := False;
}
////////////////
end;

procedure TTMGA1000S.DBGrid1ColEnter(Sender: TObject);
var
   sString: string;
begin
////////// 2007-12-03 (-)
{
   //(DBGrid1.SelectedIndex = 1) or
   if  (DBGrid1.SelectedIndex = 4) or
      (DBGrid1.SelectedIndex = 5) then
   begin
      //cbb_School.Visible := True;
      cbb_School.Clear;
      st_SchoolCd.Clear;
      with CDSet12 do
      begin
         Sql.Clear;
         sString := ' SELECT '
            + '    CCD,      '
            + '    CODEGUBN, '
            + '    CODNAME,  '
            + '    ETC       '
            + 'FROM CCCODEST ';
         if DBGrid1.SelectedIndex = 1 then
            sString := sString + ' WHERE CODEGUBN = ''001'' ' // 학교
         else if (DBGrid1.SelectedIndex = 4) or (DBGrid1.SelectedIndex = 5) then
            sString := sString + ' WHERE CODEGUBN = ''023'' '; // 학과
         sString := sString + ' ORDER BY CODNAME';

         Sql.Text := sString;
         Open;

         while not Eof do
         begin
            cbb_School.Items.Add(FieldByName('CODNAME').AsString);
            st_SchoolCd.Add(FieldByName('CCD').AsString);
            Next;
         end;
      end;
      if DBGrid1.SelectedIndex = 1 then
      begin
         cbb_School.Text := CDSet3.FieldByName('CODNAME').AsString;
      end
      else if DBGrid1.SelectedIndex = 4 then
      begin
         cbb_School.Text := CDSet3.FieldByName('SUBJECT_NM').AsString;
      end
      else if DBGrid1.SelectedIndex = 5 then
      begin
         cbb_School.Text := CDSet3.FieldByName('MAJ2_NM').AsString;
      end;

   end
   else
      cbb_School.Visible := False;
}
end;

procedure TTMGA1000S.dbed_Lu_DUTY_CD1Enter(Sender: TObject);
var
   ctrl: TComponent;
begin
   if (Sender as TDBEdit).Tag = 1000 then
      ctrl := cbb_DUTY1
   else if (Sender as TDBEdit).Tag = 1001 then
      ctrl := cbb_DUTY2
   else if (Sender as TDBEdit).Tag = 1002 then
      ctrl := cbb_DUTY3
   else if (Sender as TDBEdit).Tag = 1003 then
      ctrl := cbb_DUTY4
   else if (Sender as TDBEdit).Tag = 1004 then
      ctrl := cbb_DUTY5;

   if length((Sender as TDBEdit).Text) > 0 then
   begin
      if (Sender as TDBEdit).Tag = 1000 then
         cbb_DUTY1.ItemIndex := st_DUTYCd.IndexOf(CDSetnm.FieldByName('DUTY_CD1').AsString)
      else if (Sender as TDBEdit).Tag = 1001 then
         cbb_DUTY2.ItemIndex := st_DUTYCd.IndexOf(CDSetnm.FieldByName('DUTY_CD2').AsString)
      else if (Sender as TDBEdit).Tag = 1002 then
         cbb_DUTY3.ItemIndex := st_DUTYCd.IndexOf(CDSetnm.FieldByName('DUTY_CD3').AsString)
      else if (Sender as TDBEdit).Tag = 1003 then
         cbb_DUTY4.ItemIndex := st_DUTYCd.IndexOf(CDSetnm.FieldByName('DUTY_CD4').AsString)
      else if (Sender as TDBEdit).Tag = 1004 then
         cbb_DUTY5.ItemIndex := st_DUTYCd.IndexOf(CDSetnm.FieldByName('DUTY_CD5').AsString);
   end
   else
      (ctrl as TComboBox).ItemIndex := -1;

   (ctrl as TComboBox).Tag := (Sender as TDBEdit).Tag;
   (ctrl as TComboBox).Top := (Sender as TDBEdit).Top;
   (ctrl as TComboBox).Left := (Sender as TDBEdit).Left;
   (ctrl as TComboBox).Visible := True;
   (Sender as TDBEdit).Visible := False;
   (ctrl as TComboBox).SetFocus;
end;

procedure TTMGA1000S.cbb_DUTY1Change(Sender: TObject);
var
   ctrl: TComponent;
begin
   if (Sender as TComboBox).Tag = 1000 then
      ctrl := cbb_DUTY1
   else if (Sender as TComboBox).Tag = 1001 then
      ctrl := cbb_DUTY2
   else if (Sender as TComboBox).Tag = 1002 then
      ctrl := cbb_DUTY3
   else if (Sender as TComboBox).Tag = 1003 then
      ctrl := cbb_DUTY4
   else if (Sender as TComboBox).Tag = 1004 then
      ctrl := cbb_DUTY5;

   if not (ctrl as TComboBox).Droppeddown then
   begin
      if (ctrl as TComboBox).ItemIndex >= 0 then
      begin
         CDSetnm.Edit;
         if (ctrl as TComboBox).Tag = 1000 then
            CDSetnm.FieldByName('DUTY_CD1').AsString := st_DUTYCd[(ctrl as TComboBox).ItemIndex]
         else if (ctrl as TComboBox).Tag = 1001 then
            CDSetnm.FieldByName('DUTY_CD2').AsString := st_DUTYCd[(ctrl as TComboBox).ItemIndex]
         else if (ctrl as TComboBox).Tag = 1002 then
            CDSetnm.FieldByName('DUTY_CD3').AsString := st_DUTYCd[(ctrl as TComboBox).ItemIndex]
         else if (ctrl as TComboBox).Tag = 1003 then
            CDSetnm.FieldByName('DUTY_CD4').AsString := st_DUTYCd[(ctrl as TComboBox).ItemIndex]
         else if (ctrl as TComboBox).Tag = 1004 then
            CDSetnm.FieldByName('DUTY_CD5').AsString := st_DUTYCd[(ctrl as TComboBox).ItemIndex];
         //(ctrl as TComboBox).ItemIndex := -1;
      end;
   end;

end;

procedure TTMGA1000S.cbb_DUTY1Exit(Sender: TObject);
var
   ctrl: TComponent;
begin
   if (Sender as TComboBox).Tag = 1000 then
      ctrl := cbb_DUTY1
   else if (Sender as TComboBox).Tag = 1001 then
      ctrl := cbb_DUTY2
   else if (Sender as TComboBox).Tag = 1002 then
      ctrl := cbb_DUTY3
   else if (Sender as TComboBox).Tag = 1003 then
      ctrl := cbb_DUTY4
   else if (Sender as TComboBox).Tag = 1004 then
      ctrl := cbb_DUTY5;

   if (ctrl as TComboBox).ItemIndex >= 0 then
   begin
      CDSetnm.Edit;
      if (ctrl as TComboBox).Tag = 1000 then
         CDSetnm.FieldByName('DUTY_CD1').AsString := st_DUTYCd[(ctrl as TComboBox).ItemIndex]
      else if (ctrl as TComboBox).Tag = 1001 then
         CDSetnm.FieldByName('DUTY_CD2').AsString := st_DUTYCd[(ctrl as TComboBox).ItemIndex]
      else if (ctrl as TComboBox).Tag = 1002 then
         CDSetnm.FieldByName('DUTY_CD3').AsString := st_DUTYCd[(ctrl as TComboBox).ItemIndex]
      else if (ctrl as TComboBox).Tag = 1003 then
         CDSetnm.FieldByName('DUTY_CD4').AsString := st_DUTYCd[(ctrl as TComboBox).ItemIndex]
      else if (ctrl as TComboBox).Tag = 1004 then
         CDSetnm.FieldByName('DUTY_CD5').AsString := st_DUTYCd[(ctrl as TComboBox).ItemIndex];
   end;

   if Length(Trim((ctrl as TComboBox).Text)) = 0 then
   begin
      CDSetnm.Edit;
      if (ctrl as TComboBox).Tag = 1000 then
         CDSetnm.FieldByName('DUTY_CD1').AsString := ''
      else if (ctrl as TComboBox).Tag = 1001 then
         CDSetnm.FieldByName('DUTY_CD2').AsString := ''
      else if (ctrl as TComboBox).Tag = 1002 then
         CDSetnm.FieldByName('DUTY_CD3').AsString := ''
      else if (ctrl as TComboBox).Tag = 1003 then
         CDSetnm.FieldByName('DUTY_CD4').AsString := ''
      else if (ctrl as TComboBox).Tag = 1004 then
         CDSetnm.FieldByName('DUTY_CD5').AsString := ''
   end;

   (ctrl as TComboBox).Visible := False;
   if (ctrl as TComboBox).Tag = 1000 then
      dbed_Lu_DUTY_CD1.Visible := True
   else if (ctrl as TComboBox).Tag = 1001 then
      dbed_Lu_DUTY_CD2.Visible := True
   else if (ctrl as TComboBox).Tag = 1002 then
      dbed_Lu_DUTY_CD3.Visible := True
   else if (ctrl as TComboBox).Tag = 1003 then
      dbed_Lu_DUTY_CD4.Visible := True
   else if (ctrl as TComboBox).Tag = 1004 then
      dbed_Lu_DUTY_CD5.Visible := True;
end;

procedure TTMGA1000S.cbb_DUTY1KeyPress(Sender: TObject; var Key: Char);
var
   ctrl: TComponent;
begin
   if (Sender as TComboBox).Tag = 1000 then
      ctrl := cbb_DUTY1
   else if (Sender as TComboBox).Tag = 1001 then
      ctrl := cbb_DUTY2
   else if (Sender as TComboBox).Tag = 1002 then
      ctrl := cbb_DUTY3
   else if (Sender as TComboBox).Tag = 1003 then
      ctrl := cbb_DUTY4
   else if (Sender as TComboBox).Tag = 1004 then
      ctrl := cbb_DUTY5;

   if Key = #13 then
   begin
      if Length(Trim((ctrl as TComboBox).Text)) = 0 then
         Exit;

      if (ctrl as TComboBox).DroppedDown then
      begin
         if (ctrl as TComboBox).ItemIndex >= 0 then
         begin
            CDSetnm.Edit;
            if (ctrl as TComboBox).Tag = 1000 then
               CDSetnm.FieldByName('DUTY_CD1').AsString := st_DUTYCd[(ctrl as TComboBox).ItemIndex]
            else if (ctrl as TComboBox).Tag = 1001 then
               CDSetnm.FieldByName('DUTY_CD2').AsString := st_DUTYCd[(ctrl as TComboBox).ItemIndex]
            else if (ctrl as TComboBox).Tag = 1002 then
               CDSetnm.FieldByName('DUTY_CD3').AsString := st_DUTYCd[(ctrl as TComboBox).ItemIndex]
            else if (ctrl as TComboBox).Tag = 1003 then
               CDSetnm.FieldByName('DUTY_CD4').AsString := st_DUTYCd[(ctrl as TComboBox).ItemIndex]
            else if (ctrl as TComboBox).Tag = 1004 then
               CDSetnm.FieldByName('DUTY_CD5').AsString := st_DUTYCd[(ctrl as TComboBox).ItemIndex];
         end;
         (ctrl as TComboBox).DroppedDown := False;
      end
      else
      begin
         (ctrl as TComboBox).DroppedDown := True;
         Key := #0;
      end;
   end;
end;

procedure TTMGA1000S.bbt_deleteClick(Sender: TObject);
begin
   if CDSetnm.IsEmpty then
      exit;

   try
      Screen.Cursor := crHourGlass;

      //recordcount가 0보다 큰경우 삭제가 이루어지도록 설정.
      if (not CDSet7.IsEmpty) or
         (not CDSet11.IsEmpty)or (advGASCHOLT.rowcount > 2)
          or (advGAFAMLYT.rowcount > 2) or (advGAQULICT.rowcount > 2)
          or (advGAAWARDT.rowcount > 2) or (advGAPUNSHT.rowcount > 2) then
      begin
         MessageDlg('발령, 학력 및 기타 인사기본정보와 관련된 정보가 있습니다.' + #10#13#10#13 +
            '발령, 학력, 가족사항등을 개별적으로 삭제하시려면 ' + #10#13#10#13 +
            '항목별로 삭제버튼을 클릭하여 삭제하십시오.', mtInformation, [mbOk], 0);
         exit;
      end
      else
      begin
         if (not CDSetnm.IsEmpty) then
         begin
            case MessageDlg('인사기본정보를 삭제하시겠습니까?' + #10#13#10#13 + '삭제하면 복구할 수 없습니다.',
               mtConfirmation, [mbYes, mbNo], 0) of
               mrYes:
                  begin
                     CDSetnm.Delete;
                     ShowMessage('삭제하였습니다.');
                  end;
            end;
         end;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TTMGA1000S.cbx_YNClick(Sender: TObject);
begin
   //정기승급제외
   if cbx_YN.State = cbUnchecked then
   begin
      CDSet11.Active := False;
      CDSet11.Parameters.ParamByName('IN_ID').Value := CDSetnm.FieldByName('ID').AsString;
      CDSet11.Filtered := False;
      CDSet11.Active := True;
   end
   else
   begin
      CDSet11.Active := False;
      CDSet11.Parameters.ParamByName('IN_ID').Value := CDSetnm.FieldByName('ID').AsString;
      CDSet11.Filter := 'CLS_CD <> ''16''';
      CDSet11.Filtered := True;
      CDSet11.Active := True;
   end;
end;

procedure TTMGA1000S.cbx_YN2Click(Sender: TObject);
begin
   //근무지이동제외
   if cbx_YN2.State = cbUnchecked then
   begin
      CDSet11.Active := False;
      CDSet11.Parameters.ParamByName('IN_ID').Value := CDSetnm.FieldByName('ID').AsString;
      CDSet11.Filtered := False;
      CDSet11.Active := True;
   end
   else
   begin
      CDSet11.Active := False;
      CDSet11.Parameters.ParamByName('IN_ID').Value := CDSetnm.FieldByName('ID').AsString;
      CDSet11.Filter := 'CLS_CD <> ''51''';
      CDSet11.Filtered := True;
      CDSet11.Active := True;
   end;
end;

procedure TTMGA1000S.dbed_NMClick(Sender: TObject);
begin
   dbed_NM.SelectAll;
end;

procedure TTMGA1000S.dbed_SSNExit(Sender: TObject);
begin
   //주민등록번호의 유효성을 체크한다.
   if Trim(dbed_SSN.Text) <> '' then
   begin
      SSNcheck(dbed_SSN.Text);
      CDSetnm.Edit;
      CDSetnm.FieldByName('BRTH').AsString := '19' + Copy(dbed_SSN.Field.AsString, 1, 6);
      //dbed_BRTH.Text := '19' + Copy(dbed_SSN.Field.AsString, 1, 6);
   end;
end;

procedure TTMGA1000S.dbed_1Exit(Sender: TObject);
begin
   //날짜의 유효성을 체크한다.
   if Trim(dbed_1.Text) <> '' then
      DATEcheck(dbed_1.Text);
end;

procedure TTMGA1000S.dbed_BRTHExit(Sender: TObject);
begin
   //날짜의 유효성을 체크한다.
   if Trim(dbed_BRTH.Text) <> '' then
      DATEcheck(dbed_BRTH.Text);
end;

procedure TTMGA1000S.dbed_2Exit(Sender: TObject);
begin
   //날짜의 유효성을 체크한다.
   if Trim(dbed_2.Text) <> '' then
      DATEcheck(dbed_2.Text);
end;

procedure TTMGA1000S.dbed_IN_DTEExit(Sender: TObject);
begin
   //날짜의 유효성을 체크한다.
   if Trim(dbed_IN_DTE.Text) <> '' then
      DATEcheck(dbed_IN_DTE.Text);
end;

procedure TTMGA1000S.dblcbx_COST_UNT_CDKeyDown(Sender: TObject;
   var Key: Word; Shift: TShiftState);
begin
   if Key = vk_delete then
      dblcbx_COST_UNT_CD.KeyValue := '';
end;

procedure TTMGA1000S.DBLookupComboBox11Enter(Sender: TObject);
begin
   Remove_Field := (Sender as TDBLookupCombobox).Field;
end;

procedure TTMGA1000S.CDSet3SCHOLAR_CLS_CDChange(Sender: TField);
begin
   if GADMCOS.CDSet021.FieldByName('YN').AsString <> 'Y' then
      ShowMessage('현재 사용하지 않는 코드입니다! ');
end;

procedure TTMGA1000S.PHOTODblClick(Sender: TObject);
begin
   if CDSetnm.IsEmpty then
      Exit;

   try
      Screen.Cursor := crHourGlass;

      if CDSetphoto.IsEmpty then
      begin
         if GA1200S = nil then
         begin
            GA1200S := TGA1200S.create(Application); //인사기본정보화면을 활성화

            GA1200S.ed_ID.Text := CDSetnm.FieldByName('ID').AsString;
            GA1200S.btn_SERACHClick(Sender);
            GA1200S.show;
         end
         else
         begin
            GA1200S.WindowState := wsNormal;
            GA1200S.ed_ID.Text := CDSetnm.FieldByName('ID').AsString;
            GA1200S.btn_SERACHClick(Sender);
            GA1200S.Show;
         end;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TTMGA1000S.CDSetnmBeforePost(DataSet: TDataSet);
var
   iResult: string;
begin
   try
      Screen.Cursor := crHourGlass; //모래시계시작

      GADMCOS.CDSet_Sysdate.Active := True;
      CDSetnm.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
      CDSetnm.FieldByName('EDIT_ID').Value := s_UserId;
      GADMCOS.CDSet_Sysdate.Active := False;
      if Trim(CDSetnm.FieldByName('PWD').AsString) = '' then
         CDSetnm.FieldByName('PWD').AsString := CDSetnm.FieldByName('ID').AsString;

      if CDSetnm.State in [DsInsert] then
         iResult := FAllTableFieldInsertQuery_I(CDSetnm, 'GAINSAMT')
      else if CDSetnm.State in [DsEdit] then
         iResult := FAllTableFieldUpdateQuery_I(CDSetnm, 'GAINSAMT');

      if iResult <> 'OK' then
         CDSetnm.Cancel;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TTMGA1000S.CDSetnmBeforeDelete(DataSet: TDataSet);
var
   iResult: string;
begin
   try
      Screen.Cursor := crHourGlass; //모래시계시작

      iResult := FAllTableFieldDeleteQuery_I(CDSetnm, 'GAINSAMT');

      if iResult <> 'OK' then
         CDSetnm.Cancel;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TTMGA1000S.FormKeyPress(Sender: TObject; var Key: Char);
begin

   if not (ActiveControl is TAdvColumnGrid) and (key = #13) then
   begin
      SelectNext(ActiveControl as TWinControl, True, True);
      //key := #0;
   end;
end;

procedure TTMGA1000S.DBGrid7KeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
      SendMessage(DBGrid7.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TTMGA1000S.DBGrid6KeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
      SendMessage(DBGrid6.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TTMGA1000S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (Key = VK_F12) then
   begin
      if Memo1.Visible = True then
         Memo1.Visible := False
      else
         Memo1.Visible := True;
   end;
end;

procedure TTMGA1000S.Btn3000Click(Sender: TObject);
label
   NoPYSTEM;
begin
   if (dbed_ID.Text = '') then
      Exit;

   if (CDSetnm.Modified) or (CDSetnm.State in [dsEdit, dsInsert]) or
      (CDSet2.Modified) or (CDSet2.State in [dsEdit, dsInsert]) or
      (CDSet7.Modified) or (CDSet7.State in [dsEdit, dsInsert]) or
      (CDSet11.Modified) or (CDSet11.State in [dsEdit, dsInsert]) then
   begin
      ShowMessage('변경된 내용이 있습니다 ! 변경된 내용을 먼저 저장하세요...');
      bbt_save.SetFocus;
      Exit;
   end;

   if CDSet11.RecordCount > 0 then
   begin
      TMGA1000S.CDSet11.First;
   end;

   //화면을 활성화
   sFlag := 'insert';

   try
      max_Date := '';

      CDSet11.DisableControls;
      //정기승급제외
      CDSet11.Active := False;
      CDSet11.Parameters.ParamByName('IN_ID').Value := CDSetnm.FieldByName('ID').AsString;
      CDSet11.Filter := 'CLS_CD = ''16''';
      CDSet11.Filtered := True;
      CDSet11.Active := True;

      if CDSet11.IsEmpty then
         goto NoPYSTEM;

      while not CDSet11.Eof do
      begin
         if max_Date < CDSet11.FieldByName('DTE').AsString then
            max_Date := CDSet11.FieldByName('DTE').AsString;

         CDSet11.Next;
      end;

      NoPYSTEM:
      if cbx_YN.State = cbUnchecked then
      begin
         CDSet11.Active := False;
         CDSet11.Parameters.ParamByName('IN_ID').Value := CDSetnm.FieldByName('ID').Value;
         CDSet11.Filtered := False;
         CDSet11.Active := True;
      end
      else
      begin
         CDSet11.Active := False;
         CDSet11.Parameters.ParamByName('IN_ID').Value := CDSetnm.FieldByName('ID').Value;
         CDSet11.Filter := 'CLS_CD <> ''16''';
         CDSet11.Filtered := True;
         CDSet11.Active := True;
      end;

   finally
      TMGA1000S.CDSet11.EnableControls;
   end;

   GA3010S := TGA3010S.create(nil);
   try
      if GA3010S.showModal = mrOk then
      begin
      end;

   finally
      GA3010S.Free;
      APPLICATION.ProcessMessages;
   end;

   sFlag := '';
end;

procedure TTMGA1000S.TApoint_UPClick(Sender: TObject);
var
   nSEQ: Integer;
   {iResult, }
   s_ID: string;
begin
   begin_work(ADOQuery2);
   with ADOQuery do
   begin
      Sql.Clear;
      Sql.Add('SELECT ID FROM GAINSAMT');
      Sql.Add('WHERE RET_DTE IS NULL ');
      Open;
      First;
      while not Eof do
      begin
         //GAAPOINT3010_U1(FieldByName('ID').AsString);
         with ADOQuery1 do
         begin
            Sql.Clear;
            Sql.Add('EXEC  PRC_GAAPOINT ' + '''' + Trim(ADOQuery.FieldByName('ID').AsString) + ''' ');
            ExecSql;
         end;
         Next;
      end;
   end;
   commit_work(ADOQuery2);
   EXIT;

   begin_work(ADOQuery2);
   with ADOQuery1 do
   begin
      Sql.Clear;
      Sql.Add('SELECT ID,DTE,SEQ FROM GAAPOINT');
      //Sql.Add('WHERE ID = ' + '''' + Trim(ADOQuery.FieldByName('ID').AsString) + ''' ');
      Sql.Add('where ID = ''02109'' ');
      Sql.Add('  ORDER BY ID,DTE ');
      Open;

      nSEQ := 1;
      First;
      s_ID := FieldByName('ID').AsString;
      while not Eof do
      begin
         with ADOQuery1 do
         begin
            Sql.Clear;
            Sql.Add('SELECT PRC_GAAPOINT ' + '''' + Trim(FieldByName('ID').AsString) + ''' ');
            ExecSql;
         end;
         (*
                 if s_ID <> FieldByName('ID').AsString then  nSEQ := 1 ;
                 iResult := GAAPOINTSEQ_U1(FieldByName('ID').AsString,FieldByName('DTE').AsString,FieldByName('SEQ').AsString,IntToStr(nSEQ));
                 if iResult <> 'OK' then
                 begin
                   //ShowMessage(FieldByName('ID').AsString + '  ' + FieldByName('DTE').AsString + '   ' + FieldByName('SEQ').AsString + '   '  + IntToStr(nSEQ));
                   ListBox1.Items.Add(FieldByName('ID').AsString + '  ' + FieldByName('DTE').AsString + '   ' + FieldByName('SEQ').AsString + '   '  + IntToStr(nSEQ));
                   ListBox1.Repaint;
                 end;
                 ADOQuery1.Edit;
                 ADOQuery1.FieldByName('SEQ').AsInteger := nSEQ;
                 ADOQuery1.Post;
                 INC(nSEQ);
                 s_ID := FieldByName('ID').AsString;
         *)
         Next;
      end;
   end;
   commit_work(ADOQuery2);
end;

function TTMGA1000S.GAWOIWKTSEQ_Return(ID: string): Integer;
var
   iResult: integer;
begin
   iResult := 0;
   with ADOQuery2 do
   begin
      try
         Sql.Clear;
         Sql.Add('  SELECT ISNULL(MAX(SEQ),0) FROM  GAWOIWKT ');
         Sql.Add('  WHERE ID = ' + '''' + Trim(ID) + ''' ');
         Open;
         if Fields[0].AsInteger <= 0 then
            iResult := 1
         else
            iResult := Fields[0].AsInteger + 1;
      except
         on E: Exception do
         begin
            Result := 1;
            Close;
         end;
      end;
   end;
   Result := iResult;
end;

function TTMGA1000S.GAAPOINTSEQ_U1(ID, DTE, U_SEQ, SEQ: string): string;
begin
   Result := 'OK';
   with ADOQuery2 do
   begin
      try
         Sql.Clear;
         Sql.Add('  UPDATE GAAPOINT  SET ');
         Sql.Add('  SEQ = ' + SEQ + '  ');
         Sql.Add('  WHERE ID = ' + '''' + Trim(ID) + ''' ');
         Sql.Add('    AND DTE = ' + '''' + Trim(DTE) + ''' ');
         Sql.Add('    AND SEQ = ' + U_SEQ + '  ');
         ExecSql;
      except
         on E: Exception do
         begin
            Result := 'False';
            Close;
         end;
      end;
   end;
end;

procedure TTMGA1000S.DBGrid7Enter(Sender: TObject);
begin
   TMGA1000S.KeyPreview := False;
end;

procedure TTMGA1000S.DBGrid7Exit(Sender: TObject);
begin
   TMGA1000S.KeyPreview := True;
end;

procedure TTMGA1000S.DBGrid1Exit(Sender: TObject);
begin
   TMGA1000S.KeyPreview := True;
end;

procedure TTMGA1000S.DBGrid1Enter(Sender: TObject);
begin
   TMGA1000S.KeyPreview := False;
end;

procedure TTMGA1000S.DBGrid2Enter(Sender: TObject);
begin
   TMGA1000S.KeyPreview := False;
end;

procedure TTMGA1000S.DBGrid2Exit(Sender: TObject);
begin
   TMGA1000S.KeyPreview := True;
end;

procedure TTMGA1000S.DBGrid4Enter(Sender: TObject);
begin
   TMGA1000S.KeyPreview := False;
end;

procedure TTMGA1000S.DBGrid4Exit(Sender: TObject);
begin
   TMGA1000S.KeyPreview := True;
end;

procedure TTMGA1000S.DBGrid6Exit(Sender: TObject);
begin
   TMGA1000S.KeyPreview := True;
end;

procedure TTMGA1000S.DBGrid6Enter(Sender: TObject);
begin
   TMGA1000S.KeyPreview := False;
end;

procedure TTMGA1000S.Gainsamt_Search(sID: string);
var
   sString: string;
begin
   ed_patno.text := dbed_NM.Text;

   GA1001S := TGA1001S.Create(Application);
   GA1001S.CDSetnm.Close;
   GA1001S.CDSetnm.SQL.Clear;

   sString := ' SELECT                            '
            + '    ID,	                          '//*Y*//*개인번호*/
            + '    NM,		                        '//*성명*//
            + '    SSN,		      									'//*주민등록번호*/
            + '    JOBTYPE_CD,         	  	  	  '//*현재직종코드*/
            + '    POSRK_CD,	                    '//*현재직급코드*/
            + '    DEPT_CD,                       '
            + '    RET_DTE                        '
            + 'FROM GAINSAMT                      '
            + 'WHERE (ID = ''' + Trim(sID) + '''  '
              + '    OR NM = ''' + Trim(sID) + ''') ';

   GA1001S.CDSetnm.SQL.Text := sString;
   GA1001S.CDSetnm.Open;

   if GA1001S.CDSetnm.IsEmpty then
   begin
      ShowMessage('동일명이 없습니다 !');
      GA1001S.Free;
      Exit;
   end;

   //동명이인이 없을경우 조회한다
   if (GA1001S.CDSetnm.RecordCount = 1) then
   begin
      CDSetnm.Edit;
      dbed_ID.Text := GA1001S.CDSetnm.FieldByName('ID').AsString;
      sed_ID := GA1001S.CDSetnm.FieldByName('ID').AsString;
      GA1001S.Free;
   end
      //동명이인이 있을 경우 화면을 띄운다
   else if GA1001S.ShowModal = mrOk then
   begin
      CDSetnm.Edit;
      dbed_ID.Text := GA1001S.CDSetnm.FieldByName('ID').AsString;
      sed_ID := GA1001S.CDSetnm.FieldByName('ID').AsString;
      GA1001S.Free;
   end
//2008.12.17김준형선생님 요청
   else
   begin
     CDSetnm.Close;
     CDSetnm.SQL.Clear;
     sID :=ed_patno.text ;
     sString := ' SELECT     *                    '
            + 'FROM GAINSAMT                      '
            + 'WHERE (ID = ''' + Trim(sID) + '''  '
            + '    OR NM = ''' + Trim(sID) + ''') ';
   CDSetnm.SQL.Text := sString;
   CDSetnm.Open;
   dbed_ID.Text := CDSetnm.FieldByName('ID').AsString;
   sed_ID       := CDSetnm.FieldByName('ID').AsString;
   ed_patno.text :='';
   end ;
end;

procedure TTMGA1000S.SpeedButton1Click(Sender: TObject);
begin
   if ((Trim(CDSetnm.FieldByName('SUSPN_FROM').AsString) <> '') or
      (Trim(CDSetnm.FieldByName('SUSPN_TO').AsString) <> '') or
      (Cls_Change_Value = True) ) then
   begin
      if Panel2.Visible = False then
         Panel2.Visible := True
      else
         Panel2.Visible := False;
   end;
end;

procedure TTMGA1000S.Update_gbsalbct(id, FDte, TDte, Code: string);
var
   Madv: string;
begin
   with ADOQuery do
   begin
      Sql.Clear;
      Sql.Add('UPDATE GBSALBCT SET ');
      Sql.Add('  WK_SUS_FDT = ' + QuotedStr(FDte) + ', ');
      Sql.Add('  WK_SUS_TDT = ' + QuotedStr(TDte) + ', ');
      Sql.Add('  WK_SUS_CLS = ' + QuotedStr(Code) + ' ');
      Sql.Add('WHERE ID = ' + QuotedStr(id) + ' ');
      try
         ExecSql;
         Cls_Change_Value := False;
      except
         on E: Exception do
            Madv := E.Message;
      end;
   end;
end;
procedure TTMGA1000S.dbed_SUSPN_FROMChange(Sender: TObject);
begin
  Cls_Change_Value := True;
end;


///// 2007-09-28 (+)
function TTMGA1000S.CanFind(ID: string): Boolean;
begin
   Result := True;
   if Trim(ID) = '' then exit;
   if AnsiCompareText(Trim(Application.Title), '교육연구실') = 0 then
   begin
      if AnsiCompareText(Copy(Trim(ID), 1, 1), 'D') = 0 then
      begin
         Result := False;
      end;
   end;
end;
///////////////////

//////////// 2007-12-03 (*)

function TTMGA1000S.GetSysTime: String;
begin
   Result := '';
   if GADMCOS.CDSet_Sysdate.Active then
      GADMCOS.CDSet_Sysdate.Close;
   GADMCOS.CDSet_Sysdate.Open;
   Result := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
   GADMCOS.CDSet_Sysdate.Close;
end;


function GetDuplicatedQry(aTblNm: String; sKeyList: TStringList): String;
var
  i: Integer;
  tmpStr, tmpWhere: String;
begin
   Result := '';
   if not Assigned(sKeyList) or (sKeyList.Count <= 0) then exit;
   tmpStr := 'SELECT '; tmpWhere := ' WHERE ';
   for i:=0 to sKeyList.Count-1 do
   begin
      tmpStr := tmpStr + Trim(sKeyList.Strings[i]);
      if (i < sKeyList.Count-1) then
         tmpStr := tmpStr + ', ';

      tmpWhere := tmpWhere + Trim(sKeyList.Strings[i]) + ' = :' + Trim(sKeyList.Strings[i]);
      if (i < sKeyList.Count-1) then
         tmpWhere := tmpWhere + ' and ';
   end;
   Result := tmpStr + ' From ' + Trim(aTblNm) + tmpWhere;
end;

procedure FillQryData(aQry, aDataQry: TADOQuery; sKeyList: TStringList);
var
  i: Integer;
  sKeyName: String;
begin
   if not Assigned(sKeyList) or (sKeyList.Count <= 0) then exit;

   for i:=0 to sKeyList.Count-1 do
   begin
      sKeyName := Trim(sKeyList.Strings[i]);
//      aQry.Parameters.ParamByName(skeyName).Value := aDataQry.FieldByName(sKeyName).Value;
      if aDataQry.FieldByName(sKeyName).DataType in [ftInteger, ftFloat] then
         aQry.Parameters.ParamByName(skeyName).Value := aDataQry.FieldByName(sKeyName).AsInteger
      else
         aQry.Parameters.ParamByName(skeyName).Value := aDataQry.FieldByName(sKeyName).AsString;
   end;
end;

function IsEditKey(aDataQry: TADOQuery; sKeyList: TStringList): Boolean;
var
  i: Integer;
  sKeyName: String;
begin
   Result := False;
   if not Assigned(sKeyList) or (sKeyList.Count <= 0) then exit;
   for i:=0 to sKeyList.Count-1 do
   begin
      sKeyName := Trim(sKeyList.Strings[i]);
      if AnsiCompareText(sKeyName, 'ID') = 0 then continue;

      if AnsiCompareText(Trim(aDataQry.FieldByName(sKeyName).AsString),
                         Trim(aDataQry.FieldByName('org' + sKeyName).AsString)) <> 0 then
      begin
         Result := True;
         exit;
      end;
   end;

end;

function TTMGA1000S.Isduplicated(aDataQry: TADOQuery; aTblNm, aKeyStr: String; var rKeyEdit: Boolean): Boolean;
var
  i: Integer;
  tmpStr: String;
  sKeyList: TStringList;
begin
   Result   := False;
   rKeyEdit := False;
   if Trim(aKeyStr) = '' then exit;
   sKeyList := TStringList.Create;
   sKeyList.CommaText := aKeyStr;
   if (aDataQry.State = dsEdit) then
      rKeyEdit := IsEditKey(aDataQry, sKeyList);
   if (aDataQry.State = dsEdit) and not rKeyEdit then exit;
   try
      with tmpQry do
      begin
         Close;
         SQL.Clear;
         tmpStr := GetDuplicatedQry(aTblNm, sKeyList);
         if Trim(tmpStr) = '' then exit;
         tmpQry.SQL.TExt := tmpStr;
         FillQryData(tmpQry, aDataQry, sKeyList);
         Open;

         if RecordCount <= 0 then exit;
         Result := True;
      end;
   finally
      if Assigned(sKeyList) then sKeyList.Free;
   end;
end;

procedure TTMGA1000S.DispMsg(aGrid: TDBGrid; aKeyField: TStringField; aMsg: String);
begin
   MessageDlg(aMsg, mtWarning, [mbOk], 0);
   aGrid.SelectedField := aKeyField;
//   aGrid.EditorMode := True;
   if aGrid.CanFocus then aGrid.SetFocus;
end;


Function TTMGA1000S.FAllTableFieldUpdateQuery_I(AQuery : TADOQuery ; m_sTableName: String;
                                     ExceptIdxField: String='') : String;
   function IsExceptKey(aFieldNm, aExceptStr: String): Boolean;
   begin
      Result := (Pos(UpperCase(aFieldNm), UpperCase(aExceptStr)) > 0 );
   end;
var
  i, j: integer;
  Sql_Text, nValue, index_String: String;
  Index_StringList,FieldString_List,FieldType_List: TStringList;
  Table1: TADOTable;
  Query1: TADOQuery;
  bRtnCondition: Boolean;
  tmpFieldNm, tmpValueNm: String;
begin
   Sql_Text := '';
   //// 인덱스필드를 가져온다.
   Index_StringList := TStringList.Create;
   FieldString_List := TStringList.Create;
   FieldType_List := TStringList.Create;
   Table1 := TADOTable.Create(Application);
   Table1.Connection := GADMCOS.ADOConn;
   Table1.TableName := m_sTableName;
   Table1.Open;
   for i := 0 to Table1.IndexDefs.Count - 1 do
   begin
      index_String := index_String + Table1.IndexDefs.Items[i].Fields + ';';
   end;
   Split(index_String, ';', Index_StringList);

   Query1 := TADOQuery.Create(Application);
   Query1.Connection := GADMCOS.ADOConn;
   with Query1 do
   begin
      Sql.Clear;
      Sql.Add(' SELECT * FROM ' + m_sTableName );
      Open;
      for i := 0 to Query1.FieldCount - 1 do
      begin
         if Query1.Fields.Fields[i].DataType = ftString then
            FieldType_List.Add('S')
         else  if Query1.Fields.Fields[i].DataType = ftFloat then
            FieldType_List.Add('N')
         else  if Query1.Fields.Fields[i].DataType = ftInteger then
            FieldType_List.Add('I')
         else
            FieldType_List.Add('I');
         FieldString_List.Add(Query1.FieldList.Fields[i].DisplayName);
      end;
   end;

   With Query1 do
   begin
      Try
         Sql.Clear;
         j := 0;
         Sql.Add('  UPDATE ' + m_sTableName + ' SET  ');
         for i := 0 to AQuery.FieldCount - 1 do
         begin
            if FieldString_List.IndexOf(AQuery.Fields.Fields[i].FieldName) <> -1 then
            begin
               Sql_Text := '';

////// 2007-12-03 (*)
//               if Index_StringList.IndexOf(AQuery.Fields.Fields[i].FieldName) < 0 then
               if Trim(ExceptIdxField) = '' then
                  bRtnCondition := (Index_StringList.IndexOf(AQuery.Fields.Fields[i].FieldName) < 0)
               else
                  bRtnCondition := ((Index_StringList.IndexOf(AQuery.Fields.Fields[i].FieldName) < 0) or
                                     IsExceptKey(Trim(AQuery.Fields.Fields[i].FieldName), Trim(ExceptIdxField)));
               if bRtnCondition then
//////////////////////////////////////////////////////////////
               begin
                  if AQuery.Fields.Fields[i].FieldKind = fkData then
                  begin
                     if AQuery.Fields.Fields[i].DataType = ftString  then
                     begin
///// 2007-12-03 (*)
//                        if (i <> 1) and ( j <> 0 ) then
                        if (j > 0 ) then
////////////////////////
                           Sql_Text := Sql_Text + ' ,' + AQuery.Fields.Fields[i].FieldName +  ' =  RTRIM(' + '''' + Trim(AQuery.Fields.Fields[i].AsString) + '''' +  ')'
                        else
                           Sql_Text := Sql_Text + '  ' + AQuery.Fields.Fields[i].FieldName +  ' =  RTRIM(' + '''' + Trim(AQuery.Fields.Fields[i].AsString)  + '''' +  ') ';
                        INC(j);
                     end
                     else
                     begin
                        if Trim(AQuery.Fields.Fields[i].AsString) = '' then
                           nValue := '0'
                        else
                           nValue := Trim(AQuery.Fields.Fields[i].AsString);
///// 2007-12-03 (*)
//                        if (i <> 1) and ( j <> 0 ) then
                        if (j > 0 ) then
////////////////////////////
                           Sql_Text := Sql_Text + ' ,' + Trim(AQuery.Fields.Fields[i].FieldName) +  ' =  ' + Trim(nValue)
                        else
                           Sql_Text := Sql_Text + '  ' + Trim(AQuery.Fields.Fields[i].FieldName) +  ' =  ' + Trim(nValue);
                        INC(j);
                     end;
                     Sql.Add(Sql_Text);
                  end;
               end;
            end;
         end;
         Sql.Add('WHERE 1  =  1');
         Sql_Text := '';
         For i := 0 to   Index_StringList.Count - 1 do
         begin
////////////////////// 2007-12-03(*)
{
            if  FieldType_List.Strings[FieldString_List.IndexOf(Index_StringList.Strings[i])] = 'S' then
               Sql_Text := Sql_Text + ' AND ' + Index_StringList.Strings[i] + '  =   ' + '''' + Trim(AQuery.FieldByName(Index_StringList.Strings[i]).AsString) + ''''
            else
               Sql_Text := Sql_Text + ' AND ' + Index_StringList.Strings[i] + '  =   ' + Trim(AQuery.FieldByname(Index_StringList.Strings[i]).AsString);
}
            tmpFieldNm := Trim(Index_StringList.Strings[i]);
            if (Trim(ExceptIdxField) <> '') and IsExceptKey(tmpFieldNm, Trim(ExceptIdxField)) then
               tmpValueNm := 'org' + tmpFieldNm
            else
               tmpValueNm := tmpFieldNm;
            if  FieldType_List.Strings[FieldString_List.IndexOf(tmpFieldNm)] = 'S' then
               Sql_Text := Sql_Text + ' AND ' + tmpFieldNm + '  =   ' + '''' + Trim(AQuery.FieldByName(tmpValueNm).AsString) + ''''
            else
               Sql_Text := Sql_Text + ' AND ' + tmpFieldNm + '  =   ' + Trim(AQuery.FieldByname(tmpValueNm).AsString);
/////////////////////////////////////////////////////
         end;
         Sql.Add(Sql_Text);
         ExecSql;
         //MessageDlg('저장되었습니다 !', mtInformation, [mbOk], 0);
         Index_StringList.Free;
         FieldString_List.Free;
         FieldType_List.Free;
         Table1.Free;
         Close; Free;
         Result := 'OK';
      Except
         on E: Exception do begin
//            pub_ErrMadv := E.Message;
            MessageDlg(E.Message, mtInformation, [mbOK], 0);
            //MessageDlg('저장되지않았습니다. !', mtInformation, [mbOk], 0);
            Close; Free;
            Index_StringList.Free;
            FieldString_List.Free;
            FieldType_List.Free;
            Table1.Free;
            //Result := Sql.Text;
            Result := 'Faile';
         end;
      end;
   end;
end;

procedure TTMGA1000S.Btn101_SClick(Sender: TObject);
var
  aQry: TADOQuery;
begin
   IsSaved := False;
   if not (Sender is TBitBtn) then exit;
///2008.12.18
{   if AnsiCompareText((Sender as TBitBtn).Name, 'Btn101_S' ) = 0 then       // 학력
      aQry := CDSet3
   else
    if AnsiCompareText((Sender as TBitBtn).Name, 'Btn102_S' ) = 0 then  // 가족
      aQry := CDSet4
   else if AnsiCompareText((Sender as TBitBtn).Name, 'Btn103_S' ) = 0 then  // 자격 및 면허
      aQry := CDSet5
   else if AnsiCompareText((Sender as TBitBtn).Name, 'Btn106_S' ) = 0 then  // 상훈
      aQry := CDSet8
   else if AnsiCompareText((Sender as TBitBtn).Name, 'Btn107_S' ) = 0 then  // 징계
      aQry := CDSet9;
   }if AnsiCompareText((Sender as TBitBtn).Name, 'Btn105_S' ) = 0 then  // 본원외 경력
      aQry := CDSet7  ;


   if aQry.State in [dsEdit,DsInsert] then
      aQry.Post;

//   if IsSaved then
   MessageDlg('저장되었습니다', mtInformation, [mbOk], 0);
end;
/////////////////////////////////////////


procedure TTMGA1000S.advGASCHOLTGetEditorType(Sender: TObject; ACol,
  ARow: Integer; var AEditor: TEditorType);
var
i :integer ;
begin
   if (ACol=0) then begin
      AEditor := edComboEdit ;
      advGASCHOLT.ClearComboString ;

     AQuery := TADOQuery.Create(Application);
     AQuery.Connection := GADMCOS.ADOConn;
        With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add(' SELECT CODNAME , CCD,ISNULL(SORT, 0) SORT   ');
          SQl.Add('FROM CCCODEST                                ');
          SQl.Add('WHERE CODEGUBN = ''021''                     ');
          SQl.Add('AND   ISNULL(YN,''Y'') =''Y''                ');
          SQl.Add('ORDER BY SORT                                ');

         Open;

        if  AQuery.RecordCount = 0 then
         begin
         showmessage('존재하지않는학력구분입니다!!');
         end;

         If AQuery.RecordCount > 0 Then
           Repeat
              advGASCHOLT.AddComboString(AQuery.Fields[0].AsString);
              AQuery.Next;
            Until AQuery.Eof;
        END;
        AQuery.Close;
        AQuery.Free;
   end;


    if (ACol=4) or (ACol=5) then begin
     AEditor := edComboEdit ;
      advGASCHOLT.ClearComboString ;

     AQuery := TADOQuery.Create(Application);
     AQuery.Connection := GADMCOS.ADOConn;
        With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add(' SELECT CODNAME , CCD,ISNULL(SORT, 0) SORT   ');
          SQl.Add('FROM CCCODEST                                ');
          SQl.Add('WHERE CODEGUBN = ''023''                     ');
          SQl.Add('AND   ISNULL(YN,''Y'') =''Y''                ');
          SQl.Add('ORDER BY SORT                                ');

         Open;
        if  AQuery.RecordCount = 0 then
         begin
         showmessage('존재하지않는 전공학과 입니다!!');
         end;


         If AQuery.RecordCount > 0 Then
           Repeat
              advGASCHOLT.AddComboString(AQuery.Fields[0].AsString);
              AQuery.Next;
            Until AQuery.Eof;
        END;
        AQuery.Close;
        AQuery.Free;
   end;
      if (ACol=6)  then
      AEditor := edComboList ;

end;





procedure TTMGA1000S.Button1Click(Sender: TObject);
begin
  AQuery := TADOQuery.Create(Application);
  AQuery.Connection := GADMCOS.ADOConn;

   advGASCHOLT.row:=0;
   advGASCHOLT.ClearNormalCells;

   advGASCHOLT.ClearRows(1, advGASCHOLT.RowCount-1);

   advGASCHOLT.Cells[0,0] :='학력구분'  ;
   advGASCHOLT.Cells[1,0] :='학교명'    ;
   advGASCHOLT.Cells[2,0] :='시작일'    ;
   advGASCHOLT.Cells[3,0] :='종료일'    ;
   advGASCHOLT.Cells[4,0] :='전공학과'  ;
   advGASCHOLT.Cells[5,0] :='부전공학과';
   advGASCHOLT.Cells[6,0] :='야간여부'  ;

    With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('SELECT      ID,                                      ');
          SQl.Add('            B.CODNAME,                               ');
          SQl.Add('            SCHOOL_NM_CD,                            ');
          SQl.Add('            SCHOLAR_SDTE,                            ');
          SQl.Add('            SCHOLAR_EDTE,                            ');
          SQl.Add('            C.CODNAME,                               ');
          SQl.Add('            D.CODNAME,                               ');
          SQl.Add('            DAY_NHT_CD,                              ');
          SQl.Add('            LECTURE_DUE_DTE,                         ');
          SQl.Add('            SCHOLAR_CLS_CD,                          ');
          SQl.Add('            SUBJECT_CD,                              ');
          SQl.Add('            MAJ2_CD                                  ');
          SQl.Add('FROM GASCHOLT ,CCCODEST  B, CCCODEST C,CCCODEST D    ');
          SQl.Add('where ID =''' + Trim(dbed_ID.TEXT) + '''             ');
          SQl.Add('AND   SCHOLAR_CLS_CD =B.CCD                          ');
          SQl.Add('AND   B.CODEGUBN = ''021''                           ');
          SQl.Add('AND   SUBJECT_CD *=C.CCD                             ');
          SQl.Add('AND   C.CODEGUBN = ''023''                           ');
          SQl.Add('AND   MAJ2_CD *=D.CCD                                ');
          SQl.Add('AND   D.CODEGUBN = ''023''                           ');
          SQl.Add('order by  SCHOLAR_CLS_CD                             ');
          Open;

         first;

           if AQuery.RecordCount <= 0 then
              advGASCHOLT.RowCount := 2
           else
              advGASCHOLT.RowCount :=  1;


           If AQuery.RecordCount > 0 Then
           Repeat
              advGASCHOLT.RowCount:=advGASCHOLT.RowCount + 1;
              advGASCHOLT.Cells[0,advGASCHOLT.RowCount-1] := AQuery.Fields[1].AsString;
              advGASCHOLT.Cells[1,advGASCHOLT.RowCount-1] := AQuery.Fields[2].AsString;
              advGASCHOLT.Cells[2,advGASCHOLT.RowCount-1] := copy(AQuery.Fields[3].AsString,1,4) +'-'+copy(AQuery.Fields[3].AsString,5,2) +'-'+copy(AQuery.Fields[3].AsString,7,2)   ;
              advGASCHOLT.Cells[3,advGASCHOLT.RowCount-1] := copy(AQuery.Fields[4].AsString,1,4) +'-'+copy(AQuery.Fields[4].AsString,5,2) +'-'+copy(AQuery.Fields[4].AsString,7,2)   ;
              advGASCHOLT.Cells[4,advGASCHOLT.RowCount-1] := AQuery.Fields[5].AsString;
              advGASCHOLT.Cells[5,advGASCHOLT.RowCount-1] := AQuery.Fields[6].AsString;
              advGASCHOLT.Cells[6,advGASCHOLT.RowCount-1] := AQuery.Fields[7].AsString;
              advGASCHOLT.Cells[7,advGASCHOLT.RowCount-1] := AQuery.Fields[9].AsString;
              advGASCHOLT.Cells[8,advGASCHOLT.RowCount-1] := AQuery.Fields[10].AsString;
              advGASCHOLT.Cells[9,advGASCHOLT.RowCount-1] := AQuery.Fields[11].AsString;

              AQuery.Next;
            Until AQuery.Eof;
      END;
      AQuery.Close;
      AQuery.Free;
end;


procedure TTMGA1000S.Button3Click(Sender: TObject);
begin
    if advGASCHOLT.RowCount = 2 then
     begin
        if advGASCHOLT.Cells[0, 1] = '' then
            select_row := 1
        else
        begin
            Button2Click(sender);
            select_row := advGASCHOLT.RowCount;
            advGASCHOLT.RowCount := advGASCHOLT.RowCount + 1;
        end;
     end
    else
     begin
        Button2Click(sender);
        select_row := advGASCHOLT.RowCount;
        advGASCHOLT.RowCount := advGASCHOLT.RowCount + 1;
     end;

    advGASCHOLT.Cells[0, select_row] := '';
    advGASCHOLT.Cells[1, select_row] := '';
    advGASCHOLT.Cells[2, select_row] := '';
    advGASCHOLT.Cells[3, select_row] := '';
    advGASCHOLT.Cells[4, select_row] := '';
    advGASCHOLT.Cells[5, select_row] := '';
    advGASCHOLT.Cells[6, select_row] := '';
    advGASCHOLT.SetFocus;
    advGASCHOLT.row := select_row;
    advGASCHOLT.Col := 0;

end;


procedure TTMGA1000S.Button2Click(Sender: TObject);
begin
 IF  advGASCHOLT.Cells[0,advGASCHOLT.Row]  <> '' THEN
  BEGIN
  b_Query := TADOQuery.Create(Application);
  b_Query.Connection := GADMCOS.ADOConn;



 advGASCHOLT.Cells[10,advGASCHOLT.Row]  :=StringReplace(advGASCHOLT.Cells[2,advGASCHOLT.Row], '-', '', [rfReplaceAll ]);
 advGASCHOLT.Cells[11,advGASCHOLT.Row]  :=StringReplace(advGASCHOLT.Cells[3,advGASCHOLT.Row], '-', '', [rfReplaceAll ]);

     With b_Query Do
        Begin
          Close;
          sql.Clear;
          Sql.Add('IF NOT EXISTS  (                                                                ');
          sql.Add('   SELECT  SCHOLAR_CLS_CD                                                       ');
          sql.Add('   FROM GASCHOLT                                                                ');
          sql.Add('   WHERE ID = ''' + Trim(dbed_ID.TEXT) + '''                                    ');
          sql.Add('   AND   SCHOLAR_CLS_CD =''' +advGASCHOLT.Cells[7,advGASCHOLT.Row] + '''        ');
          sql.Add('   AND   SCHOLAR_SDTE   =''' +advGASCHOLT.Cells[10,advGASCHOLT.Row] + '''  )    ');
          sql.Add('Begin                                                                           ');
          sql.Add('INSERT INTO GASCHOLT (ID,                                                       ');
          sql.Add('                      SCHOLAR_CLS_CD,                                           ');
          sql.Add('                      SCHOLAR_SDTE,                                             ');
          sql.Add('                      SCHOLAR_EDTE,                                             ');
          sql.Add('                      SCHOOL_NM_CD,                                             ');
          sql.Add('                      SUBJECT_CD,                                               ');
          sql.Add('                      MAJ2_CD,                                                  ');
          sql.Add('                      DAY_NHT_CD,                                               ');
          sql.Add('                      EDIT_ID ,EDIT_DTE )                                       ');
          sql.Add('    VALUES (  ''' + Trim(dbed_ID.TEXT) + '''  ,                                 ');
          sql.Add('              ''' +advGASCHOLT.Cells[7,advGASCHOLT.Row] + '''  ,                ');
          sql.Add('              ''' +advGASCHOLT.Cells[10,advGASCHOLT.Row] + '''  ,               ');
          sql.Add('              ''' +advGASCHOLT.Cells[11,advGASCHOLT.Row] + '''  ,               ');
          sql.Add('              ''' +advGASCHOLT.Cells[1,advGASCHOLT.Row] + '''  ,                ');
          sql.Add('              ''' +advGASCHOLT.Cells[8,advGASCHOLT.Row] + '''  ,                ');
          sql.Add('              ''' +advGASCHOLT.Cells[9,advGASCHOLT.Row] + '''  ,                ');
          sql.Add('              ''' +advGASCHOLT.Cells[6,advGASCHOLT.Row] + '''  ,                ');
          sql.Add('              :v_EDIT_ID, :v_EDIT_DTE                           )               ');
          sql.Add('    RETURN                                                                      ');
          sql.Add(' End                                                                            ');
          sql.Add(' ELSE BEGIN                                                                     ');
          sql.Add('  UPDATE  GASCHOLT                                                              ');
          sql.Add('  SET     SCHOOL_NM_CD = ''' +advGASCHOLT.Cells[1,advGASCHOLT.Row] + ''',       ');
          sql.Add('          SCHOLAR_EDTE = ''' +advGASCHOLT.Cells[11,advGASCHOLT.Row] + ''',      ');
          sql.Add('          SUBJECT_CD   = ''' +advGASCHOLT.Cells[8,advGASCHOLT.Row] + '''  ,     ');
          sql.Add('          MAJ2_CD      = ''' +advGASCHOLT.Cells[9,advGASCHOLT.Row] + '''  ,     ');
          sql.Add('          EDIT_ID=:v_EDIT_ID1, EDIT_DTE=:v_EDIT_DTE1                            ');
          sql.Add('   WHERE ID = ''' + Trim(dbed_ID.TEXT) + '''                                    ');
          sql.Add('   AND   SCHOLAR_CLS_CD =''' +advGASCHOLT.Cells[7,advGASCHOLT.Row] + '''        ');
          sql.Add('   AND   SCHOLAR_SDTE   =''' +advGASCHOLT.Cells[10,advGASCHOLT.Row] + '''        ');
          sql.Add('  RETURN                                                                        ');
          sql.Add('End                                                                             ');

           Parameters.ParamByName('v_EDIT_ID').Value    := s_UserId;
           Parameters.ParamByName('v_EDIT_DTE').Value   := GetSysTime;
           Parameters.ParamByName('v_EDIT_ID1').Value   := s_UserId;
           Parameters.ParamByName('v_EDIT_DTE1').Value  := GetSysTime;
         ExecSQL;
     End;
       b_Query.Close;
       b_Query.Free;

    Button1Click(sender);
 END;
end;


procedure TTMGA1000S.Button4Click(Sender: TObject);
begin

 advGASCHOLT.Cells[10,advGASCHOLT.Row]  :=StringReplace(advGASCHOLT.Cells[2,advGASCHOLT.Row], '-', '', [rfReplaceAll ]);
 advGASCHOLT.Cells[11,advGASCHOLT.Row]  :=StringReplace(advGASCHOLT.Cells[3,advGASCHOLT.Row], '-', '', [rfReplaceAll ]);

  b_Query := TADOQuery.Create(Application);
  b_Query.Connection := GADMCOS.ADOConn;

     With b_Query Do
        Begin

          sql.Add('   DELETE FROM GASCHOLT                                                         ');
          sql.Add('   WHERE ID = ''' + Trim(dbed_ID.TEXT) + '''                                    ');
          sql.Add('   AND   SCHOLAR_CLS_CD =''' +advGASCHOLT.Cells[7,advGASCHOLT.Row] + '''        ');
          sql.Add('   AND   SCHOLAR_SDTE   =''' +advGASCHOLT.Cells[10,advGASCHOLT.Row] + '''       ');
         ExecSQL;

     End;
       b_Query.Close;
       b_Query.Free;

    Button1Click(sender);

end;

procedure TTMGA1000S.Button5Click(Sender: TObject);
begin
  AQuery := TADOQuery.Create(Application);
  AQuery.Connection := GADMCOS.ADOConn;

   advGAFAMLYT.row:=0;
   advGAFAMLYT.ClearNormalCells;
   advGAFAMLYT.ClearRows(1, advGAFAMLYT.RowCount-1);

   advGAFAMLYT.Cells[0,0] :='가족성명'  ;
   advGAFAMLYT.Cells[1,0] :='주민등록번호'    ;
   advGAFAMLYT.Cells[2,0] :='가족관계'    ;
   advGAFAMLYT.Cells[3,0] :='직업'    ;
   advGAFAMLYT.Cells[4,0] :='학력'  ;

    With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('         SELECT ID,                                  ');
          SQl.Add('            FAMLY_NM,                                ');
          SQl.Add('            SSN,                                     ');
          SQl.Add('            C.CODNAME, JOB,                          ');
          SQl.Add('            B.CODNAME,                               ');
          SQl.Add('              FAMLY_CD,SCHOLAR_CD , C.SORT           ');
          SQl.Add('FROM GAFAMLYT ,CCCODEST  B, CCCODEST C               ');
          SQl.Add('where ID =''' + Trim(dbed_ID.TEXT) + '''             ');
          SQl.Add('AND   SCHOLAR_CD *=B.CCD                             ');
          SQl.Add('AND   B.CODEGUBN = ''021''                           ');
          SQl.Add('AND   FAMLY_CD *=C.CCD                               ');
          SQl.Add('AND   C.CODEGUBN = ''012''                           ');
          SQl.Add('order by  C.SORT ,  FAMLY_CD,SSN                     ');

          Open;

         first;

           if AQuery.RecordCount <= 0 then
              advGAFAMLYT.RowCount := 2
           else
              advGAFAMLYT.RowCount :=  1;



           If AQuery.RecordCount > 0 Then
           Repeat
              advGAFAMLYT.RowCount:=advGAFAMLYT.RowCount + 1;
              advGAFAMLYT.Cells[0,advGAFAMLYT.RowCount-1] := AQuery.Fields[1].AsString;
              advGAFAMLYT.Cells[1,advGAFAMLYT.RowCount-1] := copy(AQuery.Fields[2].AsString,1,6) +'-'+copy(AQuery.Fields[2].AsString,7,7) ;
              advGAFAMLYT.Cells[2,advGAFAMLYT.RowCount-1] := AQuery.Fields[3].AsString;
              advGAFAMLYT.Cells[3,advGAFAMLYT.RowCount-1] := AQuery.Fields[4].AsString;
              advGAFAMLYT.Cells[4,advGAFAMLYT.RowCount-1] := AQuery.Fields[5].AsString;
              advGAFAMLYT.Cells[5,advGAFAMLYT.RowCount-1] := AQuery.Fields[6].AsString;
              advGAFAMLYT.Cells[6,advGAFAMLYT.RowCount-1] := AQuery.Fields[7].AsString;
                                                       
              AQuery.Next;
            Until AQuery.Eof;
      END;
      AQuery.Close;
      AQuery.Free;


end;

procedure TTMGA1000S.advGAFAMLYTGetEditorType(Sender: TObject; ACol,
  ARow: Integer; var AEditor: TEditorType);
VAR
i :integer ;
begin
   if (ACol=2) then begin
      AEditor := edComboEdit ;
      advGAFAMLYT.ClearComboString ;

     AQuery := TADOQuery.Create(Application);
     AQuery.Connection := GADMCOS.ADOConn;
        With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add(' SELECT CODNAME , CCD,ISNULL(SORT, 0) SORT   ');
          SQl.Add('FROM CCCODEST                                ');
          SQl.Add('WHERE CODEGUBN = ''012''                     ');
          SQl.Add('ORDER BY SORT                                ');

         Open;

       if  AQuery.RecordCount = 0 then
         begin
         showmessage('존재하지않는 가족관계과입니다!!');
         end;


         If AQuery.RecordCount > 0 Then
           Repeat
              advGAFAMLYT.AddComboString(AQuery.Fields[0].AsString);
              AQuery.Next;
            Until AQuery.Eof;
        END;
        AQuery.Close;
        AQuery.Free;
   end;

     if (ACol=4) then begin
      AEditor := edComboEdit ;
      advGAFAMLYT.ClearComboString ;

     AQuery := TADOQuery.Create(Application);
     AQuery.Connection := GADMCOS.ADOConn;
        With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add(' SELECT CODNAME , CCD,ISNULL(SORT, 0) SORT   ');
          SQl.Add('FROM CCCODEST                                ');
          SQl.Add('WHERE CODEGUBN = ''021''                     ');
          SQl.Add('ORDER BY SORT                                ');

         Open;

       if  AQuery.RecordCount = 0 then
         begin
         showmessage('존재하지않는 가족관계입니다!!');
         end;

         If AQuery.RecordCount > 0 Then
           Repeat
              advGAFAMLYT.AddComboString(AQuery.Fields[0].AsString);
              AQuery.Next;
            Until AQuery.Eof;
        END;
        AQuery.Close;
        AQuery.Free;
   end;

end;


procedure TTMGA1000S.Button6Click(Sender: TObject);
begin

    if advGAFAMLYT.RowCount = 2 then
     begin
        if advGAFAMLYT.Cells[0, 1] = '' then
            select_row := 1
        else
        begin
            Button7Click(sender);
            select_row := advGAFAMLYT.RowCount;
            advGAFAMLYT.RowCount := advGAFAMLYT.RowCount + 1;
        end;
     end
   else
       begin
        Button7Click(sender);
        select_row := advGAFAMLYT.RowCount;
        advGAFAMLYT.RowCount := advGAFAMLYT.RowCount + 1;
     end;

    advGAFAMLYT.Cells[0, select_row] := '';
    advGAFAMLYT.Cells[1, select_row] := '';
    advGAFAMLYT.Cells[2, select_row] := '';
    advGAFAMLYT.Cells[3, select_row] := '';
    advGAFAMLYT.Cells[4, select_row] := '';
 
    advGAFAMLYT.SetFocus;
    advGAFAMLYT.Col := 0;
    advGAFAMLYT.row := select_row;
end;

procedure TTMGA1000S.Button7Click(Sender: TObject);
begin
 IF  advGAFAMLYT.Cells[0,advGAFAMLYT.Row]  <> '' THEN
  BEGIN
  advGAFAMLYT.Cells[7,advGAFAMLYT.Row]  :=StringReplace(advGAFAMLYT.Cells[1,advGAFAMLYT.Row], '-', '', [rfReplaceAll ]);

  b_Query := TADOQuery.Create(Application);
  b_Query.Connection := GADMCOS.ADOConn;

     With b_Query Do
        Begin
          Close;
          sql.Clear;
          Sql.Add('IF NOT EXISTS  (                                                                ');
          sql.Add('   SELECT  FAMLY_NM                                                             ');
          sql.Add('   FROM GAFAMLYT                                                                ');
          sql.Add('   WHERE ID         = ''' + Trim(dbed_ID.TEXT) + '''                            ');
          sql.Add('   AND  SSN          =''' +advGAFAMLYT.Cells[7,advGAFAMLYT.Row] + '''   )        ');
          sql.Add('Begin                                                                           ');
          sql.Add('INSERT INTO GAFAMLYT (ID,                                                       ');
          sql.Add('                      FAMLY_NM,                                                 ');
          sql.Add('                      SSN,                                                      ');
          sql.Add('                      FAMLY_CD,                                                 ');
          sql.Add('                      SCHOLAR_CD,                                               ');
          sql.Add('                      JOB,                                                      ');
          sql.Add('                      EDIT_ID ,EDIT_DTE )                                       ');
          sql.Add('    VALUES (  ''' + Trim(dbed_ID.TEXT) + '''  ,                                 ');
          sql.Add('              ''' +advGAFAMLYT.Cells[0,advGAFAMLYT.Row] + '''  ,                ');
          sql.Add('              ''' +advGAFAMLYT.Cells[7,advGAFAMLYT.Row] + '''  ,                ');
          sql.Add('              ''' +advGAFAMLYT.Cells[5,advGAFAMLYT.Row] + '''  ,                ');
          sql.Add('              ''' +advGAFAMLYT.Cells[6,advGAFAMLYT.Row] + '''  ,                ');
          sql.Add('              ''' +advGAFAMLYT.Cells[3,advGAFAMLYT.Row] + '''  ,                ');
          sql.Add('              :v_EDIT_ID, :v_EDIT_DTE                           )               ');
          sql.Add('    RETURN                                                                      ');
          sql.Add(' End                                                                            ');
          sql.Add(' ELSE BEGIN                                                                     ');
          sql.Add('  UPDATE  GAFAMLYT                                                              ');
          sql.Add('  SET     FAMLY_NM   = ''' +advGAFAMLYT.Cells[0,advGAFAMLYT.Row] + ''',         ');
          sql.Add('          FAMLY_CD   = ''' +advGAFAMLYT.Cells[5,advGAFAMLYT.Row] + ''',         ');
          sql.Add('          SCHOLAR_CD = ''' +advGAFAMLYT.Cells[6,advGAFAMLYT.Row] + '''  ,       ');
          sql.Add('          JOB        = ''' +advGAFAMLYT.Cells[3,advGAFAMLYT.Row] + '''  ,       ');
          sql.Add('          EDIT_ID=:v_EDIT_ID1, EDIT_DTE=:v_EDIT_DTE1                            ');
          sql.Add('   WHERE ID = ''' + Trim(dbed_ID.TEXT) + '''                                    ');
          sql.Add('   AND   SSN =''' +advGAFAMLYT.Cells[7,advGAFAMLYT.Row] + '''                   ');
          sql.Add('  RETURN                                                                        ');
          sql.Add('End                                                                             ');

           Parameters.ParamByName('v_EDIT_ID').Value    := s_UserId;
           Parameters.ParamByName('v_EDIT_DTE').Value   := GetSysTime;
           Parameters.ParamByName('v_EDIT_ID1').Value    := s_UserId;
           Parameters.ParamByName('v_EDIT_DTE1').Value   := GetSysTime;
         ExecSQL;
     End;
       b_Query.Close;
       b_Query.Free;

      Button5Click(sender);
  END;
end;

procedure TTMGA1000S.Button8Click(Sender: TObject);
begin

 advGAFAMLYT.Cells[7,advGAFAMLYT.Row]  :=StringReplace(advGAFAMLYT.Cells[1,advGAFAMLYT.Row], '-', '', [rfReplaceAll ]);

  b_Query := TADOQuery.Create(Application);
  b_Query.Connection := GADMCOS.ADOConn;

     With b_Query Do
        Begin
          Close;
          sql.Clear;
          sql.Add('   DELETE FROM GAFAMLYT                                                         ');
          sql.Add('   WHERE ID         = ''' + Trim(dbed_ID.TEXT) + '''                            ');
          sql.Add('   AND  FAMLY_CD     =''' +advGAFAMLYT.Cells[5,advGAFAMLYT.Row] + '''           ');
          sql.Add('   AND  SSN          =''' +advGAFAMLYT.Cells[7,advGAFAMLYT.Row] + '''           ');
         ExecSQL;
     End;
       b_Query.Close;
       b_Query.Free;
  Button5Click(sender);
end;

procedure TTMGA1000S.Button12Click(Sender: TObject);
begin
  AQuery := TADOQuery.Create(Application);
  AQuery.Connection := GADMCOS.ADOConn;

   advGAQULICT.row:=0;
   advGAQULICT.ClearNormalCells;
   advGAQULICT.ClearRows(1, advGAQULICT.RowCount-1);

   advGAQULICT.Cells[0,0] :='자격면허명'      ;
   advGAQULICT.Cells[1,0] :='취득일자'        ;
   advGAQULICT.Cells[2,0] :='자격면허인가번호';
   advGAQULICT.Cells[3,0] :='발행기관'        ;

    With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('SELECT ID,                              ');
          SQl.Add('      C.CODNAME,                        ');
          SQl.Add('      LIC_ACQ_DTE,                      ');
          SQl.Add('      LIC_NO,                           ');
          SQl.Add('      ORGN_NM,                          ');
          SQl.Add('      EDIT_DTE,                         ');
          SQl.Add('      EDIT_ID,                          ');
          SQl.Add('      LIC_CD                            ');
          SQl.Add('FROM GAQULICT A  ,CCCODEST  C           ');
          SQl.Add('where ID =''' + Trim(dbed_ID.TEXT) + '''');
          SQl.Add('AND    LIC_CD *=C.CCD                   ');
          SQl.Add('AND   C.CODEGUBN = ''024''              ');
          SQl.Add('order by  A.LIC_ACQ_DTE                 ');

          Open;

         first;

          if AQuery.RecordCount <= 0 then
              advGAQULICT.RowCount := 2
           else
              advGAQULICT.RowCount :=  1;


           If AQuery.RecordCount > 0 Then
           Repeat
              advGAQULICT.RowCount:=advGAQULICT.RowCount + 1;
              advGAQULICT.Cells[0,advGAQULICT.RowCount-1] := AQuery.Fields[1].AsString;
              advGAQULICT.Cells[1,advGAQULICT.RowCount-1] := copy(AQuery.Fields[2].AsString,1,4) +'-'+copy(AQuery.Fields[2].AsString,5,2) +'-'+copy(AQuery.Fields[2].AsString,7,2)   ;
              advGAQULICT.Cells[2,advGAQULICT.RowCount-1] := AQuery.Fields[3].AsString;
              advGAQULICT.Cells[3,advGAQULICT.RowCount-1] := AQuery.Fields[4].AsString;
              advGAQULICT.Cells[4,advGAQULICT.RowCount-1] := AQuery.Fields[7].AsString;
                                                       
              AQuery.Next;
            Until AQuery.Eof;
      END;
      AQuery.Close;
      AQuery.Free;


end;

procedure TTMGA1000S.Button10Click(Sender: TObject);
begin

 IF  advGAQULICT.Cells[0,advGAQULICT.Row]  <> '' THEN
  BEGIN
  advGAQULICT.Cells[5,advGAQULICT.Row]  :=StringReplace(advGAQULICT.Cells[1,advGAQULICT.Row], '-', '', [rfReplaceAll ]);
  b_Query := TADOQuery.Create(Application);
  b_Query.Connection := GADMCOS.ADOConn;

     With b_Query Do
        Begin
          Close;
          sql.Clear;
          Sql.Add('IF NOT EXISTS  (                                                                ');
          sql.Add('   SELECT  LIC_CD                                                               ');
          sql.Add('   FROM GAQULICT                                                                ');
          sql.Add('   WHERE ID         = ''' + Trim(dbed_ID.TEXT) + '''                            ');
          sql.Add('   AND   LIC_CD     =''' +advGAQULICT.Cells[4,advGAQULICT.Row] + '''  )         ');
          sql.Add('Begin                                                                           ');
          sql.Add('INSERT INTO GAQULICT (ID,                                                       ');
          sql.Add('                      LIC_CD,                                                   ');
          sql.Add('                      LIC_ACQ_DTE,                                              ');
          sql.Add('                      LIC_NO,                                                   ');
          sql.Add('                      ORGN_NM,                                                  ');
          sql.Add('                      EDIT_ID ,EDIT_DTE )                                       ');
          sql.Add('    VALUES (  ''' + Trim(dbed_ID.TEXT) + '''  ,                                 ');
          sql.Add('              ''' +advGAQULICT.Cells[4,advGAQULICT.Row] + '''  ,                ');
          sql.Add('              ''' +advGAQULICT.Cells[5,advGAQULICT.Row] + '''  ,                ');
          sql.Add('              ''' +advGAQULICT.Cells[2,advGAQULICT.Row] + '''  ,                ');
          sql.Add('              ''' +advGAQULICT.Cells[3,advGAQULICT.Row] + '''  ,                ');
          sql.Add('              :v_EDIT_ID, :v_EDIT_DTE                           )               ');
          sql.Add('    RETURN                                                                      ');
          sql.Add(' End                                                                            ');
          sql.Add(' ELSE BEGIN                                                                     ');
          sql.Add('  UPDATE  GAQULICT                                                              ');
          sql.Add('  SET     LIC_ACQ_DTE   = ''' +advGAQULICT.Cells[5,advGAQULICT.Row] + ''',      ');
          sql.Add('          LIC_NO        = ''' +advGAQULICT.Cells[2,advGAQULICT.Row] + '''  ,    ');
          sql.Add('          ORGN_NM       = ''' +advGAQULICT.Cells[3,advGAQULICT.Row] + '''  ,    ');
          sql.Add('          EDIT_ID=:v_EDIT_ID1, EDIT_DTE=:v_EDIT_DTE1                            ');
          sql.Add('   WHERE ID    = ''' + Trim(dbed_ID.TEXT) + '''                                 ');
          sql.Add('   AND   LIC_CD =''' +advGAQULICT.Cells[4,advGAQULICT.Row] + '''                ');
          sql.Add('  RETURN                                                                        ');
          sql.Add('End                                                                             ');

           Parameters.ParamByName('v_EDIT_ID').Value    := s_UserId;
           Parameters.ParamByName('v_EDIT_DTE').Value   := GetSysTime;
           Parameters.ParamByName('v_EDIT_ID1').Value    := s_UserId;
           Parameters.ParamByName('v_EDIT_DTE1').Value   := GetSysTime;
         ExecSQL;
     End;
       b_Query.Close;
       b_Query.Free;

      Button12Click(sender);
  END;
end;

procedure TTMGA1000S.Button11Click(Sender: TObject);
begin
 advGAQULICT.Cells[5,advGAQULICT.Row]  :=StringReplace(advGAQULICT.Cells[1,advGAQULICT.Row], '-', '', [rfReplaceAll ]);

  b_Query := TADOQuery.Create(Application);
  b_Query.Connection := GADMCOS.ADOConn;

     With b_Query Do
        Begin
          Close;
          sql.Clear;
          sql.Add('   DELETE FROM GAQULICT                                                         ');
          sql.Add('   WHERE ID         = ''' + Trim(dbed_ID.TEXT) + '''                            ');
          sql.Add('   AND  LIC_CD      = ''' +advGAQULICT.Cells[4,advGAQULICT.Row] + '''           ');
         ExecSQL;
     End;
       b_Query.Close;
       b_Query.Free;
      Button12Click(sender);
end;

procedure TTMGA1000S.Button9Click(Sender: TObject);
begin

    if advGAQULICT.RowCount = 2 then
     begin
        if advGAQULICT.Cells[0, 1] = '' then
            select_row := 1
        else
        begin
            Button10Click(sender);
            select_row := advGAQULICT.RowCount;
            advGAQULICT.RowCount := advGAQULICT.RowCount + 1;
        end;
     end
    else
     begin
        Button10Click(sender);
        select_row := advGAQULICT.RowCount;
        advGAQULICT.RowCount := advGAQULICT.RowCount + 1;
     end;

    advGAQULICT.Cells[0, select_row] := '';
    advGAQULICT.Cells[1, select_row] := '';
    advGAQULICT.Cells[2, select_row] := '';
    advGAQULICT.Cells[3, select_row] := '';
    advGAQULICT.SetFocus;
    advGAQULICT.Col := 0;
    advGAQULICT.row := select_row;
end;

procedure TTMGA1000S.advGAQULICTGetEditorType(Sender: TObject; ACol,
  ARow: Integer; var AEditor: TEditorType);
begin
   if (ACol=0) then begin
      AEditor := edComboEdit ;
      advGAQULICT.ClearComboString ;

     AQuery := TADOQuery.Create(Application);
     AQuery.Connection := GADMCOS.ADOConn;
        With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add(' SELECT CODNAME , CCD,ISNULL(SORT, 0) SORT   ');
          SQl.Add('FROM CCCODEST                                ');
          SQl.Add('WHERE CODEGUBN = ''024''                     ');
          SQl.Add('AND   ISNULL(YN,''Y'') =''Y''                ');
          SQl.Add('ORDER BY SORT                                ');

         Open;
         if  AQuery.RecordCount = 0 then
         begin
         showmessage('존재하지않는 자격면허입니다!!');
         end;

         If AQuery.RecordCount > 0 Then
           Repeat
              advGAQULICT.AddComboString(AQuery.Fields[0].AsString);
              AQuery.Next;
            Until AQuery.Eof;
        END;
        AQuery.Close;
        AQuery.Free;
   end;


end;

procedure TTMGA1000S.Button16Click(Sender: TObject);
begin
  AQuery := TADOQuery.Create(Application);
  AQuery.Connection := GADMCOS.ADOConn;

   advGAAWARDT.row:=0;
   advGAAWARDT.ClearNormalCells;
   advGAAWARDT.ClearRows(1, advGAAWARDT.RowCount-1);

   advGAAWARDT.Cells[0,0] :='수여일자'  ;
   advGAAWARDT.Cells[1,0] :='상훈명'    ;
   advGAAWARDT.Cells[2,0] :='수여기관'  ;
   advGAAWARDT.Cells[3,0] :='가점'      ;
   advGAAWARDT.Cells[4,0] :='당시직종'  ;
   advGAAWARDT.Cells[5,0] :='당시직급'  ;
   advGAAWARDT.Cells[6,0] :='소속부서'  ;
   advGAAWARDT.Cells[7,0] :='비고'      ;

    With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('SELECT      A.ID,                        ');
          SQl.Add('            A.GIV_DTE,                   ');
          SQl.Add('            B.CODNAME ,                  ');
          SQl.Add('            C.CODNAME ,                  ');
          SQl.Add('            A.ADDPTS,                    ');
          SQl.Add('            D.CODNAME ,                  ');
          SQl.Add('            E.CODNAME ,                  ');
          SQl.Add('            F.DEPT_NM ,                  ');
          SQl.Add('            A.REM,                       ');
          SQl.Add('            A.AWARD_CD,                  ');
          SQl.Add('            A.GIV_ORGN_CD,               ');
          SQl.Add('            A.THN_JOBTYPE_CD,            ');
          SQl.Add('            A.THN_POSRK_CD,              ');
          SQl.Add('            A.THN_DEPT_CD                ');
          SQl.Add('FROM GAAWARDT A, CCCODEST  B, CCCODEST C,');
          SQl.Add('     CCCODEST  D, CCCODEST E ,CCDEPART F ');
          SQl.Add('where ID =''' + Trim(dbed_ID.TEXT) + ''' ');
          SQl.Add('AND   A.AWARD_CD *=B.CCD                 ');
          SQl.Add('AND   B.CODEGUBN = ''044''               ');
          SQl.Add('AND  A.GIV_ORGN_CD *=C.CCD               ');
          SQl.Add('AND  C.CODEGUBN = ''032''                ');
          SQl.Add('AND  A.THN_JOBTYPE_CD *=D.CCD            ');
          SQl.Add('AND  D.CODEGUBN = ''005''                ');
          SQl.Add('AND  A.THN_POSRK_CD *=E.CCD              ');
          SQl.Add('AND  E.CODEGUBN = ''007''                ');
          SQl.Add('AND  A.THN_DEPT_CD *=F.DEPT_CD           ');
          SQl.Add('order by  A.GIV_DTE                      ');

          Open;

         first;
           if AQuery.RecordCount <= 0 then
              advGAAWARDT.RowCount := 2
           else
              advGAAWARDT.RowCount :=  1;

           If AQuery.RecordCount > 0 Then
           Repeat
              advGAAWARDT.RowCount:=advGAAWARDT.RowCount + 1;
              advGAAWARDT.Cells[0,advGAAWARDT.RowCount-1] := copy(AQuery.Fields[1].AsString,1,4) +'-'+copy(AQuery.Fields[1].AsString,5,2) +'-'+copy(AQuery.Fields[1].AsString,7,2)   ;
              advGAAWARDT.Cells[1,advGAAWARDT.RowCount-1] := AQuery.Fields[2].AsString;
              advGAAWARDT.Cells[2,advGAAWARDT.RowCount-1] := AQuery.Fields[3].AsString;
              advGAAWARDT.Cells[3,advGAAWARDT.RowCount-1] := AQuery.Fields[4].AsString;
              advGAAWARDT.Cells[4,advGAAWARDT.RowCount-1] := AQuery.Fields[5].AsString;
              advGAAWARDT.Cells[5,advGAAWARDT.RowCount-1] := AQuery.Fields[6].AsString;
              advGAAWARDT.Cells[6,advGAAWARDT.RowCount-1] := AQuery.Fields[7].AsString;
              advGAAWARDT.Cells[7,advGAAWARDT.RowCount-1] := AQuery.Fields[8].AsString;
              advGAAWARDT.Cells[8,advGAAWARDT.RowCount-1] := AQuery.Fields[9].AsString;
              advGAAWARDT.Cells[9,advGAAWARDT.RowCount-1] := AQuery.Fields[10].AsString;
              advGAAWARDT.Cells[10,advGAAWARDT.RowCount-1]:= AQuery.Fields[11].AsString;
              advGAAWARDT.Cells[11,advGAAWARDT.RowCount-1]:= AQuery.Fields[12].AsString;
              advGAAWARDT.Cells[12,advGAAWARDT.RowCount-1]:= AQuery.Fields[13].AsString;

              AQuery.NexT;
            Until AQuery.Eof;
      END;
      AQuery.Close;
      AQuery.Free;


end;

procedure TTMGA1000S.Button13Click(Sender: TObject);
begin
   if advGAAWARDT.RowCount = 2 then
     begin
        if advGAAWARDT.Cells[0, 1] = '' then
            select_row := 1
        else
        begin
            Button14Click(sender);
            select_row := advGAAWARDT.RowCount;
            advGAAWARDT.RowCount := advGAAWARDT.RowCount + 1;
        end;
     end
    else
     begin
        Button14Click(sender);
        select_row := advGAAWARDT.RowCount;
        advGAAWARDT.RowCount := advGAAWARDT.RowCount + 1;
     end;

    advGAAWARDT.Cells[0, select_row] := '';
    advGAAWARDT.Cells[1, select_row] := '';
    advGAAWARDT.Cells[2, select_row] := '';
    advGAAWARDT.Cells[3, select_row] := '';
    advGAAWARDT.Cells[4, select_row] := '';
    advGAAWARDT.Cells[5, select_row] := '';
    advGAAWARDT.Cells[6, select_row] := '';
    advGAAWARDT.Cells[7, select_row] := '';
    advGAAWARDT.SetFocus;
    advGAAWARDT.Col := 0;
    advGAAWARDT.row := select_row;
end;

procedure TTMGA1000S.Button14Click(Sender: TObject);
var
v_CNT,v_CNT1 : integer ;
begin
 IF  advGAAWARDT.Cells[0,advGAAWARDT.Row]  <> '' THEN
  BEGIN
  b_Query := TADOQuery.Create(Application);
  b_Query.Connection := GADMCOS.ADOConn;



 advGAAWARDT.Cells[13,advGAAWARDT.Row]  :=StringReplace(advGAAWARDT.Cells[0,advGAAWARDT.Row], '-', '', [rfReplaceAll ]);

     With b_Query Do
        Begin
          Close;
          sql.Clear;
          Sql.Add('IF NOT EXISTS  (                                                                ');
          sql.Add('   SELECT  AWARD_CD                                                             ');
          sql.Add('   FROM advGAAWARDT                                                                ');
          sql.Add('   WHERE ID       = ''' + Trim(dbed_ID.TEXT) + '''                              ');
          sql.Add('   AND   AWARD_CD =''' +advGAAWARDT.Cells[8,advGAAWARDT.Row] + '''    )         ');
          sql.Add('Begin                                                                           ');
          sql.Add('INSERT INTO advGAAWARDT (ID,                                                       ');
          sql.Add('                      GIV_DTE,                                                  ');
          sql.Add('                      REM,                                                      ');
          sql.Add('                      AWARD_CD,                                                 ');
          sql.Add('                      GIV_ORGN_CD,                                              ');
          sql.Add('                      THN_JOBTYPE_CD,                                           ');
          sql.Add('                      THN_POSRK_CD,                                             ');
          sql.Add('                      THN_DEPT_CD,                                              ');
          sql.Add('                      ADDPTS,                                                   ');
          sql.Add('                      EDIT_ID ,EDIT_DTE )                                       ');
          sql.Add('    VALUES (  ''' + Trim(dbed_ID.TEXT) + '''  ,                                 ');
          sql.Add('              ''' +advGAAWARDT.Cells[13,advGAAWARDT.Row] + '''  ,               ');
          sql.Add('              ''' +advGAAWARDT.Cells[7,advGAAWARDT.Row] + '''  ,                ');
          sql.Add('              ''' +advGAAWARDT.Cells[8,advGAAWARDT.Row] + '''  ,                ');
          sql.Add('              ''' +advGAAWARDT.Cells[9,advGAAWARDT.Row] + '''  ,                ');
          sql.Add('              ''' +advGAAWARDT.Cells[10,advGAAWARDT.Row] + '''  ,               ');
          sql.Add('              ''' +advGAAWARDT.Cells[11,advGAAWARDT.Row] + '''  ,               ');
          sql.Add('              ''' +advGAAWARDT.Cells[12,advGAAWARDT.Row] + '''  ,               ');
          sql.Add('              :v_CNT  ,                                                         ');
          sql.Add('              :v_EDIT_ID, :v_EDIT_DTE                           )               ');
          sql.Add('    RETURN                                                                      ');
          sql.Add(' End                                                                            ');
          sql.Add(' ELSE BEGIN                                                                     ');
          sql.Add('  UPDATE  advGAAWARDT                                                              ');
          sql.Add('  SET     GIV_ORGN_CD    = ''' +advGAAWARDT.Cells[9,advGAAWARDT.Row] + ''',     ');
          sql.Add('          THN_JOBTYPE_CD = ''' +advGAAWARDT.Cells[10,advGAAWARDT.Row] + ''',    ');
          sql.Add('          THN_POSRK_CD   = ''' +advGAAWARDT.Cells[11,advGAAWARDT.Row] + '''  ,  ');
          sql.Add('          THN_DEPT_CD    = ''' +advGAAWARDT.Cells[12,advGAAWARDT.Row] + '''  ,  ');
          sql.Add('          GIV_DTE        = ''' +advGAAWARDT.Cells[13,advGAAWARDT.Row] + '''  ,  ');
          sql.Add('          ADDPTS    = :v_CNT1 ,                                                 ');
          sql.Add('          EDIT_ID=:v_EDIT_ID1, EDIT_DTE=:v_EDIT_DTE1                            ');
          sql.Add('   WHERE ID = ''' + Trim(dbed_ID.TEXT) + '''                                    ');
          sql.Add('   AND   AWARD_CD =''' +advGAAWARDT.Cells[8,advGAAWARDT.Row] + '''              ');
           sql.Add('  RETURN                                                                        ');
          sql.Add('End                                                                             ');

           Parameters.ParamByName('v_EDIT_ID').Value    := s_UserId;
           Parameters.ParamByName('v_EDIT_DTE').Value   := GetSysTime;
           Parameters.ParamByName('v_EDIT_ID1').Value    := s_UserId;
           Parameters.ParamByName('v_EDIT_DTE1').Value   := GetSysTime;

           if advGAAWARDT.Cells[3,advGAAWARDT.Row] =''  then advGAAWARDT.Cells[3,advGAAWARDT.Row] :='0' ;
           Parameters.ParamByName('v_CNT').Value        := StrToFloat(advGAAWARDT.Cells[3,advGAAWARDT.Row]);
           Parameters.ParamByName('v_CNT1').Value       := StrToFloat(advGAAWARDT.Cells[3,advGAAWARDT.Row]);

         ExecSQL;
     End;
       b_Query.Close;
       b_Query.Free;

    Button16Click(sender);
 END;
end;

procedure TTMGA1000S.Button15Click(Sender: TObject);
begin

  advGAAWARDT.Cells[13,advGAAWARDT.Row]  :=StringReplace(advGAAWARDT.Cells[0,advGAAWARDT.Row], '-', '', [rfReplaceAll ]);
  b_Query := TADOQuery.Create(Application);
  b_Query.Connection := GADMCOS.ADOConn;

     With b_Query Do
        Begin
          Close;
          sql.Clear;
          sql.Add('   DELETE FROM advGAAWARDT                                                         ');
          sql.Add('   WHERE ID = ''' + Trim(dbed_ID.TEXT) + '''                                    ');
          sql.Add('   AND   AWARD_CD =''' +advGAAWARDT.Cells[8,advGAAWARDT.Row] + '''             ');
          sql.Add('   AND   GIV_DTE   =''' +advGAAWARDT.Cells[13,advGAAWARDT.Row] + '''            ');
         ExecSQL;
     End;
       b_Query.Close;
       b_Query.Free;
   Button16Click(sender);
end;

procedure TTMGA1000S.advGAAWARDTGetEditorType(Sender: TObject; ACol,
  ARow: Integer; var AEditor: TEditorType);
begin
   if (ACol=1) then begin
      AEditor := edComboEdit ;
      advGAAWARDT.ClearComboString ;

     AQuery := TADOQuery.Create(Application);
     AQuery.Connection := GADMCOS.ADOConn;
        With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add(' SELECT CODNAME , CCD,ISNULL(SORT, 0) SORT   ');
          SQl.Add('FROM CCCODEST                                ');
          SQl.Add('WHERE CODEGUBN = ''044''                     ');
          SQl.Add('AND   ISNULL(YN,''Y'') =''Y''                ');
          SQl.Add('ORDER BY SORT                                ');

         Open;
        if  AQuery.RecordCount = 0 then
         begin
         showmessage('존재하지않는 상훈입니다!!');
         end;


         If AQuery.RecordCount > 0 Then
           Repeat
              advGAAWARDT.AddComboString(AQuery.Fields[0].AsString);
              AQuery.Next;
            Until AQuery.Eof;
        END;
        AQuery.Close;
        AQuery.Free;
   end;


   if (ACol=2) then begin
      AEditor := edComboEdit ;
      advGAAWARDT.ClearComboString ;

     AQuery := TADOQuery.Create(Application);
     AQuery.Connection := GADMCOS.ADOConn;
        With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add(' SELECT CODNAME , CCD,ISNULL(SORT, 0) SORT   ');
          SQl.Add('FROM CCCODEST                                ');
          SQl.Add('WHERE CODEGUBN = ''032''                     ');
          SQl.Add('AND   ISNULL(YN,''Y'') =''Y''                ');
          SQl.Add('ORDER BY SORT                                ');
         Open;

        if  AQuery.RecordCount = 0 then
         begin
         showmessage('존재하지않는 직종입니다!!');
         end;

         If AQuery.RecordCount > 0 Then
           Repeat
              advGAAWARDT.AddComboString(AQuery.Fields[0].AsString);
              AQuery.Next;
            Until AQuery.Eof;
        END;
        AQuery.Close;
        AQuery.Free;
     end;

    if (ACol=4) then begin
      AEditor := edComboEdit ;
      advGAAWARDT.ClearComboString ;

     AQuery := TADOQuery.Create(Application);
     AQuery.Connection := GADMCOS.ADOConn;
        With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add(' SELECT CODNAME , CCD,ISNULL(SORT, 0) SORT   ');
          SQl.Add('FROM CCCODEST                                ');
          SQl.Add('WHERE CODEGUBN = ''005''                     ');
          SQl.Add('AND   ISNULL(YN,''Y'') =''Y''                ');
          SQl.Add('ORDER BY SORT                                ');

         Open;
        if  AQuery.RecordCount = 0 then
         begin
         showmessage('존재하지않는 직급입니다!!');
         end;


         If AQuery.RecordCount > 0 Then
           Repeat
              advGAAWARDT.AddComboString(AQuery.Fields[0].AsString);
              AQuery.Next;
            Until AQuery.Eof;
        END;
        AQuery.Close;
        AQuery.Free;
     end;

    if (ACol=5) then begin
      AEditor := edComboEdit ;
      advGAAWARDT.ClearComboString ;

     AQuery := TADOQuery.Create(Application);
     AQuery.Connection := GADMCOS.ADOConn;
        With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add(' SELECT CODNAME , CCD,ISNULL(SORT, 0) SORT   ');
          SQl.Add('FROM CCCODEST                                ');
          SQl.Add('WHERE CODEGUBN = ''007''                     ');
          SQl.Add('AND   ISNULL(YN,''Y'') =''Y''                ');
          SQl.Add('ORDER BY SORT                                ');

         Open;

     if  AQuery.RecordCount = 0 then
         begin
         showmessage('존재하지않는 부서입니다!!');
         end;

         If AQuery.RecordCount > 0 Then
           Repeat
              advGAAWARDT.AddComboString(AQuery.Fields[0].AsString);
              AQuery.Next;
            Until AQuery.Eof;
        END;
        AQuery.Close;
        AQuery.Free;
     end;


    if (ACol=6) then begin
      AEditor := edComboEdit ;
      advGAAWARDT.ClearComboString ;

     AQuery := TADOQuery.Create(Application);
     AQuery.Connection := GADMCOS.ADOConn;
        With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add(' SELECT DEPT_NM , DEPT_CD	   ');
          SQl.Add('FROM CCDEPART                 ');
          SQl.Add('WHERE GA_YN IS NOT NULL       ');

         Open;

         If AQuery.RecordCount > 0 Then
           Repeat
              advGAAWARDT.AddComboString(AQuery.Fields[0].AsString);
              AQuery.Next;
            Until AQuery.Eof;
        END;
        AQuery.Close;
        AQuery.Free;
     end;

end;

procedure TTMGA1000S.Button20Click(Sender: TObject);
begin
  AQuery := TADOQuery.Create(Application);
  AQuery.Connection := GADMCOS.ADOConn;

   advGAPUNSHT.row:=0;
   advGAPUNSHT.ClearNormalCells;
   advGAPUNSHT.ClearRows(1, advGAPUNSHT.RowCount-1);

   advGAPUNSHT.Cells[0,0] :='징계일자'  ;
   advGAPUNSHT.Cells[1,0] :='징계구분'  ;
   advGAPUNSHT.Cells[2,0] :='징계종료'  ;
   advGAPUNSHT.Cells[3,0] :='당시직종'  ;
   advGAPUNSHT.Cells[4,0] :='당시직급'  ;
   advGAPUNSHT.Cells[5,0] :='소속부서'  ;
   advGAPUNSHT.Cells[6,0] :='징계내역'  ;

    With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('SELECT      A.ID,                                                       ');
          SQl.Add('            A.DTE,                                                      ');
          SQl.Add('            B.CODNAME ,                                                 ');
          SQl.Add('            A.EDTE,                                                     ');
          SQl.Add('            D.CODNAME ,                                                 ');
          SQl.Add('            E.CODNAME ,                                                 ');
          SQl.Add('            F.DEPT_NM ,                                                 ');
          SQl.Add('            A.CTNT,                                                     ');
          SQl.Add('            A.CD,                                                       ');
          SQl.Add('            A.JOBTYPE_CD,                                               ');
          SQl.Add('            A.POSRK_CD,                                                 ');
          SQl.Add('            A.DEPT_CD                                                   ');
          SQl.Add('FROM GAPUNSHT A, CCCODEST  B,CCCODEST  D, CCCODEST E ,  CCDEPART F      ');
          SQl.Add('where A.ID = ''' + Trim(dbed_ID.TEXT) + '''                             ');
          SQl.Add('AND   A.CD *=B.CCD                                                      ');
          SQl.Add('AND   B.CODEGUBN = ''033''                                              ');
          SQl.Add('AND  A.JOBTYPE_CD *=D.CCD                                               ');
          SQl.Add('AND  D.CODEGUBN = ''005''                                               ');
          SQl.Add('AND  A.POSRK_CD *=E.CCD                                                 ');
          SQl.Add('AND  E.CODEGUBN = ''007''                                               ');
          SQl.Add('AND  A.DEPT_CD *=F.DEPT_CD                                              ');
          SQl.Add('order by  A.DTE                                                         ');

          Open;

         first;

           if AQuery.RecordCount <= 0 then
              advGAPUNSHT.RowCount := 2
           else
              advGAPUNSHT.RowCount :=  1;

           If AQuery.RecordCount > 0 Then
           Repeat
              advGAPUNSHT.RowCount:=advGAPUNSHT.RowCount + 1;
              advGAPUNSHT.Cells[0,advGAPUNSHT.RowCount-1] := copy(AQuery.Fields[1].AsString,1,4) +'-'+copy(AQuery.Fields[1].AsString,5,2) +'-'+copy(AQuery.Fields[1].AsString,7,2)   ;
              advGAPUNSHT.Cells[1,advGAPUNSHT.RowCount-1] := AQuery.Fields[2].AsString;
              advGAPUNSHT.Cells[2,advGAPUNSHT.RowCount-1] := copy(AQuery.Fields[3].AsString,1,4) +'-'+copy(AQuery.Fields[3].AsString,5,2) +'-'+copy(AQuery.Fields[3].AsString,7,2)   ;
              advGAPUNSHT.Cells[3,advGAPUNSHT.RowCount-1] := AQuery.Fields[4].AsString;
              advGAPUNSHT.Cells[4,advGAPUNSHT.RowCount-1] := AQuery.Fields[5].AsString;
              advGAPUNSHT.Cells[5,advGAPUNSHT.RowCount-1] := AQuery.Fields[6].AsString;
              advGAPUNSHT.Cells[6,advGAPUNSHT.RowCount-1] := AQuery.Fields[7].AsString;
              advGAPUNSHT.Cells[7,advGAPUNSHT.RowCount-1] := AQuery.Fields[8].AsString;
              advGAPUNSHT.Cells[8,advGAPUNSHT.RowCount-1] := AQuery.Fields[9].AsString;
              advGAPUNSHT.Cells[9,advGAPUNSHT.RowCount-1] := AQuery.Fields[10].AsString;
              advGAPUNSHT.Cells[10,advGAPUNSHT.RowCount-1]:= AQuery.Fields[11].AsString;
                                                        
              AQuery.NexT;
            Until AQuery.Eof;
      END;
      AQuery.Close;
      AQuery.Free;


end;

procedure TTMGA1000S.Button17Click(Sender: TObject);
begin
   if advGAPUNSHT.RowCount = 2 then
     begin
        if advGAPUNSHT.Cells[0, 1] = '' then
            select_row := 1
        else
        begin
            Button18Click(sender);
            select_row := advGAPUNSHT.RowCount;
            advGAPUNSHT.RowCount := advGAPUNSHT.RowCount + 1;
        end;
     end
    else
     begin
         Button18Click(sender);
        select_row := advGAPUNSHT.RowCount;
        advGAPUNSHT.RowCount := advGAPUNSHT.RowCount + 1;
     end;

    advGAPUNSHT.Cells[0, select_row] := '';
    advGAPUNSHT.Cells[1, select_row] := '';
    advGAPUNSHT.Cells[2, select_row] := '';
    advGAPUNSHT.Cells[3, select_row] := '';
    advGAPUNSHT.Cells[4, select_row] := '';
    advGAPUNSHT.Cells[5, select_row] := '';
    advGAPUNSHT.Cells[6, select_row] := '';
    advGAPUNSHT.SetFocus;
    advGAPUNSHT.Col := 0;
    advGAPUNSHT.row := select_row;
end;

procedure TTMGA1000S.Button18Click(Sender: TObject);
begin
 IF  advGAPUNSHT.Cells[0,advGAPUNSHT.Row]  <> '' THEN
  BEGIN
  b_Query := TADOQuery.Create(Application);
  b_Query.Connection := GADMCOS.ADOConn;

 advGAPUNSHT.Cells[11,advGAPUNSHT.Row]  :=StringReplace(advGAPUNSHT.Cells[0,advGAPUNSHT.Row], '-', '', [rfReplaceAll ]);
 advGAPUNSHT.Cells[12,advGAPUNSHT.Row]  :=StringReplace(advGAPUNSHT.Cells[2,advGAPUNSHT.Row], '-', '', [rfReplaceAll ]);

     With b_Query Do
        Begin
          Close;
          sql.Clear;
          Sql.Add('IF NOT EXISTS  (                                                                ');
          sql.Add('   SELECT  CD                                                                   ');
          sql.Add('   FROM GAPUNSHT                                                                ');
          sql.Add('   WHERE ID       = ''' + Trim(dbed_ID.TEXT) + '''                              ');
          sql.Add('   AND   CD =''' +advGAPUNSHT.Cells[7,advGAPUNSHT.Row] + '''                    ');
          sql.Add('   AND   DTE =''' +advGAPUNSHT.Cells[11,advGAPUNSHT.Row] + '''    )             ');
          sql.Add('Begin                                                                           ');
          sql.Add('INSERT INTO GAPUNSHT (ID,                                                       ');
          sql.Add('                      DTE,                                                      ');
          sql.Add('                      CTNT,                                                     ');
          sql.Add('                      EDTE,                                                     ');
          sql.Add('                      CD,                                                       ');
          sql.Add('                      JOBTYPE_CD,                                               ');
          sql.Add('                      POSRK_CD,                                                 ');
          sql.Add('                      DEPT_CD,                                                  ');
          sql.Add('                      EDIT_ID ,EDIT_DTE )                                       ');
          sql.Add('    VALUES (  ''' + Trim(dbed_ID.TEXT) + '''  ,                                 ');
          sql.Add('              ''' +advGAPUNSHT.Cells[11,advGAPUNSHT.Row] + '''  ,               ');
          sql.Add('              ''' +advGAPUNSHT.Cells[6,advGAPUNSHT.Row] + '''  ,                ');
          sql.Add('              ''' +advGAPUNSHT.Cells[12,advGAPUNSHT.Row] + '''  ,               ');
          sql.Add('              ''' +advGAPUNSHT.Cells[7,advGAPUNSHT.Row] + '''  ,                ');
          sql.Add('              ''' +advGAPUNSHT.Cells[8,advGAPUNSHT.Row] + '''  ,                ');
          sql.Add('              ''' +advGAPUNSHT.Cells[9,advGAPUNSHT.Row] + '''  ,                ');
          sql.Add('              ''' +advGAPUNSHT.Cells[10,advGAPUNSHT.Row] + '''  ,               ');
          sql.Add('              :v_EDIT_ID, :v_EDIT_DTE                           )               ');
          sql.Add('    RETURN                                                                      ');
          sql.Add(' End                                                                            ');
          sql.Add(' ELSE BEGIN                                                                     ');
          sql.Add('  UPDATE  GAPUNSHT                                                              ');
          sql.Add('  SET     JOBTYPE_CD = ''' +advGAPUNSHT.Cells[8,advGAPUNSHT.Row] + ''',         ');
          sql.Add('          POSRK_CD   = ''' +advGAPUNSHT.Cells[9,advGAPUNSHT.Row] + '''  ,       ');
          sql.Add('          DEPT_CD    = ''' +advGAPUNSHT.Cells[10,advGAPUNSHT.Row] + ''' ,       ');
          sql.Add('          EDIT_ID=:v_EDIT_ID1, EDIT_DTE=:v_EDIT_DTE1                            ');
          sql.Add('   WHERE ID = ''' + Trim(dbed_ID.TEXT) + '''                                    ');
          sql.Add('   AND   CD =''' +advGAPUNSHT.Cells[7,advGAPUNSHT.Row] + '''                    ');
          sql.Add('   AND   DTE =''' +advGAPUNSHT.Cells[11,advGAPUNSHT.Row] + '''                  ');
           sql.Add('  RETURN                                                                       ');
          sql.Add('End                                                                             ');

           Parameters.ParamByName('v_EDIT_ID').Value    := s_UserId;
           Parameters.ParamByName('v_EDIT_DTE').Value   := GetSysTime;
           Parameters.ParamByName('v_EDIT_ID1').Value    := s_UserId;
           Parameters.ParamByName('v_EDIT_DTE1').Value   := GetSysTime;

         ExecSQL;
     End;
       b_Query.Close;
       b_Query.Free;

    Button20Click(sender);
 END;
end;

procedure TTMGA1000S.Button19Click(Sender: TObject);
begin

  advGAPUNSHT.Cells[11,advGAPUNSHT.Row]  :=StringReplace(advGAPUNSHT.Cells[0,advGAPUNSHT.Row], '-', '', [rfReplaceAll ]);
  b_Query := TADOQuery.Create(Application);
  b_Query.Connection := GADMCOS.ADOConn;

     With b_Query Do
        Begin
          Close;
          sql.Clear;
          sql.Add('   DELETE FROM GAPUNSHT                                                         ');
          sql.Add('   WHERE ID = ''' + Trim(dbed_ID.TEXT) + '''                                    ');
          sql.Add('   AND   CD =''' +advGAPUNSHT.Cells[7,advGAPUNSHT.Row] + '''                    ');
          sql.Add('   AND   DTE =''' +advGAPUNSHT.Cells[11,advGAPUNSHT.Row] + '''                  ');
         ExecSQL;
     End;
       b_Query.Close;
       b_Query.Free;
     Button20Click(sender);
end;

procedure TTMGA1000S.advGAPUNSHTGetEditorType(Sender: TObject; ACol,
  ARow: Integer; var AEditor: TEditorType);
begin
   if (ACol=1) then begin
      AEditor := edComboEdit ;
      advGAPUNSHT.ClearComboString ;

     AQuery := TADOQuery.Create(Application);
     AQuery.Connection := GADMCOS.ADOConn;
        With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add(' SELECT CODNAME , CCD,ISNULL(SORT, 0) SORT   ');
          SQl.Add('FROM CCCODEST                                ');
          SQl.Add('WHERE CODEGUBN = ''033''                     ');
          SQl.Add('AND   ISNULL(YN,''Y'') =''Y''                ');
          SQl.Add('ORDER BY SORT                                ');

         Open;
       if  AQuery.RecordCount = 0 then
         begin
         showmessage('존재하지않는 징계입니다!!');
         end;

         If AQuery.RecordCount > 0 Then
           Repeat
              advGAPUNSHT.AddComboString(AQuery.Fields[0].AsString);
              AQuery.Next;
            Until AQuery.Eof;
        END;
        AQuery.Close;
        AQuery.Free;
   end;



    if (ACol=3) then begin
      AEditor := edComboEdit ;
      advGAPUNSHT.ClearComboString ;

     AQuery := TADOQuery.Create(Application);
     AQuery.Connection := GADMCOS.ADOConn;
        With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add(' SELECT CODNAME , CCD,ISNULL(SORT, 0) SORT   ');
          SQl.Add('FROM CCCODEST                                ');
          SQl.Add('WHERE CODEGUBN = ''005''                     ');
          SQl.Add('AND   ISNULL(YN,''Y'') =''Y''                ');
          SQl.Add('ORDER BY SORT                                ');

         Open;
     if  AQuery.RecordCount = 0 then
         begin
         showmessage('존재하지않는 직종입니다!!');
         end;

         If AQuery.RecordCount > 0 Then
           Repeat
              advGAPUNSHT.AddComboString(AQuery.Fields[0].AsString);
              AQuery.Next;
            Until AQuery.Eof;
        END;
        AQuery.Close;
        AQuery.Free;
     end;

    if (ACol=4) then begin
      AEditor := edComboEdit ;
      advGAPUNSHT.ClearComboString ;

     AQuery := TADOQuery.Create(Application);
     AQuery.Connection := GADMCOS.ADOConn;
        With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add(' SELECT CODNAME , CCD,ISNULL(SORT, 0) SORT   ');
          SQl.Add('FROM CCCODEST                                ');
          SQl.Add('WHERE CODEGUBN = ''007''                     ');
          SQl.Add('AND   ISNULL(YN,''Y'') =''Y''                ');
          SQl.Add('ORDER BY SORT                                ');

         Open;
         if  AQuery.RecordCount = 0 then
         begin
         showmessage('존재하지않는 직급입니다!!');
         end;

         If AQuery.RecordCount > 0 Then
           Repeat
              advGAPUNSHT.AddComboString(AQuery.Fields[0].AsString);
              AQuery.Next;
            Until AQuery.Eof;
        END;
        AQuery.Close;
        AQuery.Free;
     end;


    if (ACol=5) then begin
      AEditor := edComboEdit ;
      advGAPUNSHT.ClearComboString ;

     AQuery := TADOQuery.Create(Application);
     AQuery.Connection := GADMCOS.ADOConn;
        With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add(' SELECT DEPT_NM , DEPT_CD	   ');
          SQl.Add('FROM CCDEPART                 ');
          SQl.Add('WHERE GA_YN IS NOT NULL       ');

         Open;
        if  AQuery.RecordCount = 0 then
         begin
         showmessage('존재하지않는 부서입니다!!');
         end;

         If AQuery.RecordCount > 0 Then
           Repeat
              advGAPUNSHT.AddComboString(AQuery.Fields[0].AsString);
              AQuery.Next;
            Until AQuery.Eof;
        END;
        AQuery.Close;
        AQuery.Free;
     end;

end;

procedure TTMGA1000S.advGASCHOLTCanEditCell(Sender: TObject; ARow, ACol: Integer; var CanEdit: Boolean);
var
  Mode: HIMC;
begin
{  if (CanEdit) then begin
    Mode := ImmGetContext(Application.Handle);
    ImmSetConversionStatus(Mode, IME_CMODE_HANGEUL, IME_SMODE_NONE);
  end;
}
  CanEdit := true ;
 if (CanEdit) then begin
    Mode := ImmGetContext(advGASCHOLT.Handle);
    ImmSetConversionStatus(Mode, IME_CMODE_HANGEUL, IME_SMODE_NONE);
  end;
end;

procedure TTMGA1000S.advGASCHOLTEditCellDone(Sender: TObject; ACol,
  ARow: Integer);
begin
  if (ACol =0) and (advGASCHOLT.Cells[0,ARow]<> '')  then
   begin
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GADMCOS.ADOConn ;

       With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('SELECT     CCD                                                      ');
          SQl.Add('FROM   CCCODEST                                                     ');
          SQl.Add('where CODNAME =''' +Trim(advGASCHOLT.Cells[0,advGASCHOLT.Row]) + '''');
          SQl.Add('AND  CODEGUBN = ''021''                                             ');
        open;

        if  AQuery.RecordCount = 0 then
         begin
         showmessage('존재하지않는 학력구분값입니다!!');
         end;


        If AQuery.RecordCount > 0 Then
           Repeat
              advGASCHOLT.Cells[7, advGASCHOLT.row] := AQuery.Fields[0].AsString;
              AQuery.Next;
           Until AQuery.Eof;
      END;
      AQuery.Close;
      AQuery.Free;
   end  ;

     if (ACol =4) and (advGASCHOLT.Cells[4,ARow]<> '') then
     begin
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GADMCOS.ADOConn ;

       With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('SELECT     CCD                                                      ');
          SQl.Add('FROM   CCCODEST                                                     ');
          SQl.Add('where CODNAME =''' +Trim(advGASCHOLT.Cells[4,advGASCHOLT.Row]) + '''');
          SQl.Add('AND  CODEGUBN = ''023''                                             ');
        open;

        if  AQuery.RecordCount = 0 then
         begin
         showmessage('존재하지않는 전공학과값입니다!!');
         end;


        If AQuery.RecordCount > 0 Then
           Repeat
              advGASCHOLT.Cells[8, advGASCHOLT.row] := AQuery.Fields[0].AsString;
              AQuery.Next;
           Until AQuery.Eof;
      END;
      AQuery.Close;
      AQuery.Free;
     end ;

     if  (ACol =5) and  (advGASCHOLT.Cells[5,ARow]<> '') then
     begin
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GADMCOS.ADOConn ;

       With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('SELECT     CCD                                                      ');
          SQl.Add('FROM   CCCODEST                                                     ');
          SQl.Add('where CODNAME =''' +Trim(advGASCHOLT.Cells[5,advGASCHOLT.Row]) + '''');
          SQl.Add('AND  CODEGUBN = ''023''                                             ');
        open;

   if  AQuery.RecordCount = 0 then
         begin
         showmessage('존재하지않는 전공학과값입니다!!');
         end;


        If AQuery.RecordCount > 0 Then
           Repeat
              advGASCHOLT.Cells[9, advGASCHOLT.row] := AQuery.Fields[0].AsString;
              AQuery.Next;
           Until AQuery.Eof;
      END;
      AQuery.Close;
      AQuery.Free;
     end ;


end;

procedure TTMGA1000S.advGAFAMLYTEditCellDone(Sender: TObject; ACol,
  ARow: Integer);
begin
 if  (advGAFAMLYT.Cells[2,ARow]<> '') and (ACol =2) then
     begin
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GADMCOS.ADOConn ;

       With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('SELECT     CCD                                                      ');
          SQl.Add('FROM   CCCODEST                                                     ');
          SQl.Add('where CODNAME =''' +Trim(advGAFAMLYT.Cells[2,advGAFAMLYT.Row]) + '''');
          SQl.Add('AND  CODEGUBN = ''012''                                             ');
        open;

      if  AQuery.RecordCount = 0 then
         begin
         showmessage('존재하지않는 가족관계값입니다!!');
         end;


        If AQuery.RecordCount > 0 Then
           Repeat
              advGAFAMLYT.Cells[5, advGAFAMLYT.row] := AQuery.Fields[0].AsString;
              AQuery.Next;
           Until AQuery.Eof;
      END;
      AQuery.Close;
      AQuery.Free;
     end  ;

     if (advGAFAMLYT.Cells[4,ARow]<> '') and (ACol =4) then
     begin
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GADMCOS.ADOConn ;

       With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('SELECT     CCD                                                      ');
          SQl.Add('FROM   CCCODEST                                                     ');
          SQl.Add('where CODNAME =''' +Trim(advGAFAMLYT.Cells[4,advGAFAMLYT.Row]) + '''');
          SQl.Add('AND  CODEGUBN = ''021''                                             ');
        open;
        If AQuery.RecordCount > 0 Then
           Repeat
              advGAFAMLYT.Cells[6, advGAFAMLYT.row] := AQuery.Fields[0].AsString;
              AQuery.Next;
           Until AQuery.Eof;
      END;
      AQuery.Close;
      AQuery.Free;
     end ;

end;

procedure TTMGA1000S.advGAQULICTEditCellDone(Sender: TObject; ACol,
  ARow: Integer);
begin
 if (advGAQULICT.Cells[0,ARow]<> '') and (ACol =0) then
     begin
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GADMCOS.ADOConn ;

       With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('SELECT  CCD                                                         ');
          SQl.Add('FROM   CCCODEST                                                     ');
          SQl.Add('where CODNAME =''' +Trim(advGAQULICT.Cells[0,advGAQULICT.Row]) + '''');
          SQl.Add('AND  CODEGUBN = ''024''                                             ');
        open;

      if  AQuery.RecordCount = 0 then
         begin
         showmessage('존재하지않는 자격면허입니다!!');
         end;
        If AQuery.RecordCount > 0 Then
           Repeat
              advGAQULICT.Cells[4, advGAQULICT.row] := AQuery.Fields[0].AsString;
              AQuery.Next;
           Until AQuery.Eof;
      END;
      AQuery.Close;
      AQuery.Free;
     end  ;
end;

procedure TTMGA1000S.advGAAWARDTEditCellDone(Sender: TObject; ACol,
  ARow: Integer);
begin
  if (advGAAWARDT.Cells[1,ARow]<> '') and (ACol  =1) then
     begin
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GADMCOS.ADOConn ;

       With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('SELECT     CCD                                                      ');
          SQl.Add('FROM   CCCODEST                                                     ');
          SQl.Add('where CODNAME =''' +Trim(advGAAWARDT.Cells[1,advGAAWARDT.Row]) + '''');
          SQl.Add('AND  CODEGUBN = ''044''                                             ');
        open;

      if  AQuery.RecordCount = 0 then
         begin
         showmessage('존재하지않는 상훈명입니다!!');
         end;


        If AQuery.RecordCount > 0 Then
           Repeat
              advGAAWARDT.Cells[8, advGAAWARDT.row] := AQuery.Fields[0].AsString;
              AQuery.Next;
           Until AQuery.Eof;
      END;
      AQuery.Close;
      AQuery.Free;
     end  ;

     if (advGAAWARDT.Cells[2,ARow]<> '') and (ACol  =2) then
     begin
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GADMCOS.ADOConn ;

       With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('SELECT     CCD                                                      ');
          SQl.Add('FROM   CCCODEST                                                     ');
          SQl.Add('where CODNAME =''' +Trim(advGAAWARDT.Cells[2,advGAAWARDT.Row]) + '''');
          SQl.Add('AND  CODEGUBN = ''032''                                             ');
        open;

      if  AQuery.RecordCount = 0 then
         begin
         showmessage('존재하지않는 상훈명입니다!!');
         end;


        If AQuery.RecordCount > 0 Then
           Repeat
              advGAAWARDT.Cells[9, advGAAWARDT.row] := AQuery.Fields[0].AsString;
              AQuery.Next;
           Until AQuery.Eof;
      END;
      AQuery.Close;
      AQuery.Free;
     end  ;

    if (advGAAWARDT.Cells[4,ARow]<> '') and (ACol  =4) then
     begin
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GADMCOS.ADOConn ;

       With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('SELECT     CCD                                                      ');
          SQl.Add('FROM   CCCODEST                                                     ');
          SQl.Add('where CODNAME =''' +Trim(advGAAWARDT.Cells[4,advGAAWARDT.Row]) + '''');
          SQl.Add('AND  CODEGUBN = ''005''                                             ');
        open;

      if  AQuery.RecordCount = 0 then
         begin
         showmessage('존재하지않는 직종명입니다!!');
         end;


        If AQuery.RecordCount > 0 Then
           Repeat
              advGAAWARDT.Cells[10, advGAAWARDT.row] := AQuery.Fields[0].AsString;
              AQuery.Next;
           Until AQuery.Eof;
      END;
      AQuery.Close;
      AQuery.Free;
     end  ;

  if (advGAAWARDT.Cells[5,ARow]<> '') and (ACol  =5) then
     begin
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GADMCOS.ADOConn ;

       With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('SELECT     CCD                                                      ');
          SQl.Add('FROM   CCCODEST                                                     ');
          SQl.Add('where CODNAME =''' +Trim(advGAAWARDT.Cells[5,advGAAWARDT.Row]) + '''');
          SQl.Add('AND  CODEGUBN = ''007''                                             ');
        open;

      if  AQuery.RecordCount = 0 then
         begin
         showmessage('존재하지않는 직급명입니다!!');
         end;


        If AQuery.RecordCount > 0 Then
           Repeat
              advGAAWARDT.Cells[11, advGAAWARDT.row] := AQuery.Fields[0].AsString;
              AQuery.Next;
           Until AQuery.Eof;
      END;
      AQuery.Close;
      AQuery.Free;
     end  ;

   if (advGAAWARDT.Cells[6,ARow]<> '') and (ACol  =6) then
     begin
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GADMCOS.ADOConn ;

       With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add(' SELECT  DEPT_CD	,DEPT_NM    ');
          SQl.Add('FROM CCDEPART                 ');
          SQl.Add('WHERE GA_YN IS NOT NULL       ');
          SQl.Add('AND DEPT_NM =''' +Trim(advGAAWARDT.Cells[6,advGAAWARDT.Row]) + '''');
        open;

      if  AQuery.RecordCount = 0 then
         begin
         showmessage('존재하지않는 부서명입니다!!');
         end;


        If AQuery.RecordCount > 0 Then
           Repeat
              advGAAWARDT.Cells[12, advGAAWARDT.row] := AQuery.Fields[0].AsString;
              AQuery.Next;
           Until AQuery.Eof;
      END;
      AQuery.Close;
      AQuery.Free;
     end  ;
end;

procedure TTMGA1000S.advGAPUNSHTEditCellDone(Sender: TObject; ACol,
  ARow: Integer);
begin
  if (advGAPUNSHT.Cells[1,ARow]<> '') and (ACol  =1) then
     begin
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GADMCOS.ADOConn ;

       With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('SELECT     CCD                                                      ');
          SQl.Add('FROM   CCCODEST                                                     ');
          SQl.Add('where CODNAME =''' +Trim(advGAPUNSHT.Cells[1,advGAPUNSHT.Row]) + '''');
          SQl.Add('AND  CODEGUBN = ''033''                                             ');
        open;

      if  AQuery.RecordCount = 0 then
         begin
         showmessage('존재하지않는 징계구분명입니다!!');
         end;


        If AQuery.RecordCount > 0 Then
           Repeat
              advGAPUNSHT.Cells[7, advGAPUNSHT.row] := AQuery.Fields[0].AsString;
              AQuery.Next;
           Until AQuery.Eof;
      END;
      AQuery.Close;
      AQuery.Free;
     end  ;

    if (advGAPUNSHT.Cells[3,ARow]<> '') and (ACol  =3) then
     begin
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GADMCOS.ADOConn ;

       With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('SELECT     CCD                                                      ');
          SQl.Add('FROM   CCCODEST                                                     ');
          SQl.Add('where CODNAME =''' +Trim(advGAPUNSHT.Cells[3,advGAPUNSHT.Row]) + '''');
          SQl.Add('AND  CODEGUBN = ''005''                                             ');
        open;

      if  AQuery.RecordCount = 0 then
         begin
         showmessage('존재하지않는 직종명입니다!!');
         end;


        If AQuery.RecordCount > 0 Then
           Repeat
              advGAPUNSHT.Cells[8, advGAPUNSHT.row] := AQuery.Fields[0].AsString;
              AQuery.Next;
           Until AQuery.Eof;
      END;
      AQuery.Close;
      AQuery.Free;
     end  ;

  if (advGAPUNSHT.Cells[4,ARow]<> '') and (ACol  =4) then
     begin
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GADMCOS.ADOConn ;

       With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('SELECT     CCD                                                      ');
          SQl.Add('FROM   CCCODEST                                                     ');
          SQl.Add('where CODNAME =''' +Trim(advGAPUNSHT.Cells[4,advGAPUNSHT.Row]) + '''');
          SQl.Add('AND  CODEGUBN = ''007''                                             ');
        open;

      if  AQuery.RecordCount = 0 then
         begin
         showmessage('존재하지않는 직급명입니다!!');
         end;


        If AQuery.RecordCount > 0 Then
           Repeat
              advGAPUNSHT.Cells[9, advGAPUNSHT.row] := AQuery.Fields[0].AsString;
              AQuery.Next;
           Until AQuery.Eof;
      END;
      AQuery.Close;
      AQuery.Free;
     end  ;

   if (advGAPUNSHT.Cells[5,ARow]<> '') and (ACol  =5) then
     begin
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GADMCOS.ADOConn ;

       With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add(' SELECT  DEPT_CD,DEPT_NM 	   ');
          SQl.Add('FROM CCDEPART                 ');
          SQl.Add('WHERE GA_YN IS NOT NULL       ');
          SQl.Add('AND DEPT_NM =''' +Trim(advGAPUNSHT.Cells[5,advGAPUNSHT.Row]) + '''');
        open;

      if  AQuery.RecordCount = 0 then
         begin
         showmessage('존재하지않는 부서명입니다!!');
         end;


        If AQuery.RecordCount > 0 Then
           Repeat
              advGAPUNSHT.Cells[10, advGAPUNSHT.row] := AQuery.Fields[0].AsString;
              AQuery.Next;
           Until AQuery.Eof;
      END;
      AQuery.Close;
      AQuery.Free;
     end  ;
end;

procedure TTMGA1000S.StringGrid1CanClickCell(Sender: TObject; ARow,
  ACol: Integer; var Allow: Boolean);
var
  Mode: HIMC;
begin

end;

procedure TTMGA1000S.advGASCHOLTKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if not (Sender is TAdvColumnGrid) then
    Exit;

  if Key >= 128 then begin
     if not TAdvColumnGrid(Sender).EditorMode then
        TAdvColumnGrid(Sender).EditorMode := True;
  end;
end;

end.


