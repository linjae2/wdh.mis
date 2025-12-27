// 프로그램명 : 인사기본정보관리(GA1000S)

unit GA1000T;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   Buttons, ExtCtrls, StdCtrls, ComCtrls, Mask, Grids, Menus, DBGrids, Spin,
   DBCtrls, DBTables, Db, DBCGrids, DBGridEH, NumEdit, OleCtrls, ADODB,
   BaseGrid, AdvGrid, AdvCGrid, RzTabs, AdvObj;

type
   TGA1000S = class(TForm)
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
      DBLookupComboBox13: TDBLookupComboBox;
      dbed_BOHUN_ORG: TDBEdit;
      dbed_PYSTEP_DTE: TDBEdit;
      dbed_PTM_WKTM: TDBEdit;
      dbed_BRTH: TDBEdit;
      bbt_input: TBitBtn;
      bbt_find: TBitBtn;
      bbt_save: TBitBtn;
      bbt_close: TBitBtn;
      DSphoto: TDataSource;
      PHOTO: TDBImage;
      Label87: TLabel;
      dbed_BONKWAN: TDBEdit;
      lb_brth: TLabel;
      DBCheckBox4: TDBCheckBox;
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
      dblcbx_JOB_CD: TDBLookupComboBox;
      dbed_JOBTYPE_ENM: TDBEdit;
      dbed_HOBBY: TDBEdit;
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
       tmpQry: TADOQuery;
       ed_patno: TEdit;
       Button1: TButton;
       Button5: TButton;
       Button12: TButton;
       Button16: TButton;
       Button20: TButton;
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
       DS2: TDataSource;
       aQuery: TADOQuery;
       b_Query: TADOQuery;
       bbChkID: TBitBtn;
       Panel20: TPanel;
       SpeedButton3: TSpeedButton;
       AdvColumnGrid1: TAdvColumnGrid;
       CheckBox6: TCheckBox;
       CDSetnmINTERN_YN: TStringField;
       Label67: TLabel;
       pc_1: TRzPageControl;
       TabSheet0: TRzTabSheet;
       advGAAPOINT: TAdvColumnGrid;
       Panel4: TPanel;
       bbt_del11: TBitBtn;
       bbt_update11: TBitBtn;
       Btn3000: TBitBtn;
       GroupBox2: TGroupBox;
       cbx_YN: TCheckBox;
       cbx_YN2: TCheckBox;
       TabSheet1: TRzTabSheet;
       advGASCHOLT: TAdvColumnGrid;
       Panel12: TPanel;
       Button2: TButton;
       Button3: TButton;
       Button4: TButton;
       TabSheet2: TRzTabSheet;
       advGAFAMLYT: TAdvColumnGrid;
       Panel14: TPanel;
       Button6: TButton;
       Button8: TButton;
       Button7: TButton;
       TabSheet3: TRzTabSheet;
       advGAQULICT: TAdvColumnGrid;
       Panel16: TPanel;
       Button9: TButton;
       Button10: TButton;
       Button11: TButton;
       TabSheet4: TRzTabSheet;
       advGAWOIWKT: TAdvColumnGrid;
       Panel6: TPanel;
       Btn105_D: TBitBtn;
       Btn105_I: TBitBtn;
       Btn105_S: TBitBtn;
       TabSheet5: TRzTabSheet;
       advGAAWARDT: TAdvColumnGrid;
       Panel8: TPanel;
       Button13: TButton;
       Button14: TButton;
       Button15: TButton;
       TabSheet6: TRzTabSheet;
       advGAPUNSHT: TAdvColumnGrid;
       Panel10: TPanel;
       Button17: TButton;
       Button18: TButton;
       Button19: TButton;
       TabSheet8: TRzTabSheet;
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
       TabSheet9: TRzTabSheet;
       advGATOURTT: TAdvColumnGrid;
       TabSheet10: TRzTabSheet;
       advGAINSURT: TAdvColumnGrid;
       Panel22: TPanel;
       Button24: TButton;
       Button25: TButton;
       Button26: TButton;
       TabSheet11: TRzTabSheet;
       advGACOMSATT: TAdvColumnGrid;
       Memo1: TMemo;
       Label68: TLabel;
       Label69: TLabel;
       Label70: TLabel;
    ed_juso: TEdit;
    fQuery: TADOQuery;
    CDSetnmJUSO: TStringField;
    ed_ADDR_ZIP: TEdit;
      procedure bbt_closeClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_findClick(Sender: TObject);
      procedure bbt_saveClick(Sender: TObject);
      procedure bbt_inputClick(Sender: TObject);
      procedure Btn105_IClick(Sender: TObject);
      procedure Btn105_DClick(Sender: TObject);
      procedure bbt_del11Click(Sender: TObject);
      procedure dblcbx_9KeyDown(Sender: TObject; var Key: Word;  Shift: TShiftState);
      procedure dblcbx_SRVCECLS_CDEnter(Sender: TObject);
      procedure DSnmDataChange(Sender: TObject; Field: TField);
      procedure ed_InputKeyPress(Sender: TObject; var Key: Char);
      procedure ed_InputExit(Sender: TObject);
      procedure ed_IDKeyPress(Sender: TObject; var Key: Char);
      procedure FormKeyUp(Sender: TObject; var Key: Word;  Shift: TShiftState);
      procedure DBGrid1KeyDown(Sender: TObject; var Key: Word;  Shift: TShiftState);
      procedure cbb_DeptKeyPress(Sender: TObject; var Key: Char);
      procedure cbb_DeptExit(Sender: TObject);
      procedure cbb_Dept2Exit(Sender: TObject);
      procedure cbb_Dept2KeyPress(Sender: TObject; var Key: Char);
      procedure dblcbx_9Enter(Sender: TObject);
      procedure bbt_clearClick(Sender: TObject);
      procedure DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;  DataCol: Integer; Column: TColumn; State: TGridDrawState);
      procedure bbt_zipClick(Sender: TObject);
      procedure ed_dongKeyDown(Sender: TObject; var Key: Word;  Shift: TShiftState);
      procedure FormActivate(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure bbt_update11Click(Sender: TObject);
      procedure DBGrid7DblClick(Sender: TObject);
      procedure cbx_YNClick(Sender: TObject);
      procedure dbed_Lu_DUTY_CD1Enter(Sender: TObject);
      procedure cbb_DUTY1Change(Sender: TObject);
      procedure cbb_DUTY1Exit(Sender: TObject);
      procedure cbb_DUTY1KeyPress(Sender: TObject; var Key: Char);
      procedure bbt_deleteClick(Sender: TObject);
      procedure dbed_NMClick(Sender: TObject);
      procedure dbed_SSNExit(Sender: TObject);
      procedure dbed_1Exit(Sender: TObject);
      procedure dbed_BRTHExit(Sender: TObject);
      procedure dbed_2Exit(Sender: TObject);
      procedure dbed_IN_DTEExit(Sender: TObject);
      procedure dblcbx_COST_UNT_CDKeyDown(Sender: TObject; var Key: Word;  Shift: TShiftState);
      procedure DBLookupComboBox11Enter(Sender: TObject);
      procedure CDSet3SCHOLAR_CLS_CDChange(Sender: TField);
      procedure PHOTODblClick(Sender: TObject);
      procedure CDSetnmBeforePost(DataSet: TDataSet);
      procedure CDSetnmBeforeDelete(DataSet: TDataSet);
      procedure FormKeyPress(Sender: TObject; var Key: Char);
      procedure FormKeyDown(Sender: TObject; var Key: Word;  Shift: TShiftState);
      procedure Btn3000Click(Sender: TObject);
      procedure TApoint_UPClick(Sender: TObject);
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
      procedure advGASCHOLTGetEditorType(Sender: TObject; ACol, ARow: Integer; var AEditor: TEditorType);
      procedure Button1Click(Sender: TObject);
      procedure Button3Click(Sender: TObject);
      procedure Button2Click(Sender: TObject);
      procedure Button4Click(Sender: TObject);
      procedure Button5Click(Sender: TObject);
      procedure advGAFAMLYTGetEditorType(Sender: TObject; ACol,  ARow: Integer; var AEditor: TEditorType);
      procedure Button6Click(Sender: TObject);
      procedure Button7Click(Sender: TObject);
      procedure Button8Click(Sender: TObject);
      procedure Button12Click(Sender: TObject);
      procedure Button10Click(Sender: TObject);
      procedure Button11Click(Sender: TObject);
      procedure Button9Click(Sender: TObject);
      procedure advGAQULICTGetEditorType(Sender: TObject; ACol,ARow: Integer; var AEditor: TEditorType);
      procedure Button16Click(Sender: TObject);
      procedure Button13Click(Sender: TObject);
      procedure Button14Click(Sender: TObject);
      procedure Button15Click(Sender: TObject);
      procedure advGAAWARDTGetEditorType(Sender: TObject; ACol,  ARow: Integer; var AEditor: TEditorType);
      procedure Button20Click(Sender: TObject);
      procedure Button17Click(Sender: TObject);
      procedure Button18Click(Sender: TObject);
      procedure advGAPUNSHTGetEditorType(Sender: TObject; ACol,  ARow: Integer; var AEditor: TEditorType);
      procedure advGASCHOLTCanEditCell(Sender: TObject; ARow, ACol: Integer; var CanEdit: Boolean);
      procedure advGASCHOLTEditCellDone(Sender: TObject; ACol, ARow: Integer);
      procedure advGAFAMLYTEditCellDone(Sender: TObject; ACol, ARow: Integer);
      procedure advGAQULICTEditCellDone(Sender: TObject; ACol,  ARow: Integer);
      procedure advGAAWARDTEditCellDone(Sender: TObject; ACol, ARow: Integer);
      procedure advGAPUNSHTEditCellDone(Sender: TObject; ACol,   ARow: Integer);
      procedure advGASCHOLTKeyDown(Sender: TObject; var Key: Word;  Shift: TShiftState);
      procedure advGAAPOINTDblClickCell(Sender: TObject; ARow,  ACol: Integer);
      procedure CDSet2BeforePost(DataSet: TDataSet);
      procedure CDSet2NewRecord(DataSet: TDataSet);
      procedure Button24Click(Sender: TObject);
      procedure Button26Click(Sender: TObject);
      procedure Button25Click(Sender: TObject);
      procedure advGAINSURTEditCellDone(Sender: TObject; ACol, ARow: Integer);
      procedure SpeedButton3Click(Sender: TObject);
      procedure AdvColumnGrid1DblClick(Sender: TObject);
      procedure bbChkIDClick(Sender: TObject);

   private
      { Private declarations }
      select_row : Integer;

      st_DUTYCd, st_DeptCd, st_SchoolCd, st_LicenCd: TStringList;
      st_DeptCd2: TStringList;
      sed_ID: string;
      Cls_Change_Value : Boolean;
      IsSaved: Boolean;
      procedure qry_find(sID: string; Sender: TObject);
      procedure qry_Clear;
      function GAAPOINTSEQ_U1(ID, DTE, U_SEQ, SEQ: string): string;
      function GAWOIWKTSEQ_Return(ID: string): Integer;
      procedure Gainsamt_Search(sID: string);
      procedure Update_gbsalbct(id, FDte, TDte, Code: string);

      function CanFind(ID: string): Boolean;
      function  GetSysTime: String;
      function  Isduplicated(aDataQry: TAdoQuery; aTblNm, aKeyStr: String; var rKeyEdit: Boolean): Boolean;
      procedure DispMsg(aGrid: TDBGrid; aKeyField: TStringField; aMsg: String);
      procedure InitGrid(advGrid: TAdvColumnGrid);
      procedure InitControl;
      procedure Disp_GAAPOINT(IsExpectPromotion: Boolean=False; IsExpectMoveWork: Boolean=False);  // 발령
      procedure Disp_GASCHOLT;   // 학력
      procedure Disp_GAFAMLYT;   // 가족
      procedure Disp_GAQULICT;   // 자격및면허
      procedure Disp_GAWOIWKT;   // 본원외 경력
      procedure Disp_GAAWARDT;   // 상훈
      procedure Disp_GAPUNSHT;   // 징계
      procedure Disp_GACOMSATT;  // 위원회
      procedure Disp_GATOURTT;   // 출장정보
      procedure Disp_GAINSURT;   // 보증보험

      function IsValidGASCHOLT(advGrid: TAdvColumnGrid):  Boolean;
      function IsValidGAFAMLYT(advGrid: TAdvColumnGrid):  Boolean;
      function IsValidGAQULICT(advGrid: TAdvColumnGrid):  Boolean;
      function IsValidGAWOIWKT(advGrid: TAdvColumnGrid):  Boolean;
      function IsValidGAAWARDT(advGrid: TAdvColumnGrid):  Boolean;
      function IsValidGAPUNSHT(advGrid: TAdvColumnGrid):  Boolean;
      function IsValidGAINSURT(advGrid: TAdvColumnGrid):  Boolean;

      procedure SaveGASCHOLT;
      procedure SaveGAFAMLYT;
      procedure SaveGAQULICT;
      procedure SaveGAWOIWKT;
      procedure SaveGAAWARDT;
      procedure SaveGAPUNSHT;
      procedure SaveGAINSURT;

      procedure DeleteGAAPOINT;
      procedure DeleteGASCHOLT;
      procedure DeleteGAFAMLYT;
      procedure DeleteGAQULICT;
      procedure DeleteGAWOIWKT;
      procedure DeleteGAAWARDT;
      procedure DeleteGAPUNSHT;
      procedure DeleteGAINSURT;

      procedure Disp_GA3010(sState: String; aRow: Integer=0);

      function  GetCDNMToCD(aCdNM, GUBN: String; var CD: String): Boolean;
      function  GetDeptNMToCD(aDeptNm: String; var DeptCD: String): Boolean;

      function  GetCDList(advGrid: TAdvColumnGrid; CDGUBN: String): Boolean;
      function  GetDeptList(advGrid: TAdvColumnGrid): Boolean;

      procedure AppendInputControl(advGrid: TAdvColumnGrid; withNew: Boolean=True);

      function  StrToDateStr(aStr: String): String;
      function  RtnCombo(aTag: Integer): TComponent;
      function  RepStr(aDest, aFind, aRepStr: String): String;

      procedure DispMaxIDInfo;


   public
      { Public declarations }
      Remove_Field: TField; {콤보박스의 내용을 지우기 위한 필드}
      sFlag: string;
      max_Date: string;
   end;

Function FAllTableFieldUpdateQuery_I(AQuery : TADOQuery ; m_sTableName: String;
                                     ExceptIdxField: String=''): String; overload;
var
   GA1000S: TGA1000S;

   sInsert_chk: string;

const
   TIDLEN = 7;
   GIDLEN = 6;
procedure SimulateKeystroke(VirtualKey: byte; ScanCode: DWORD);
procedure SimulateKeyDown(Key: byte);
procedure SimulateKeyUp(Key: byte);

implementation

uses
   imm    ,GA1001T,GA1200T, GA3010T,GA9810T,
   GADMCOT,PCLASS2,GALOGNT, mUtils  , Road;

{$R *.DFM}

function TGA1000S.RepStr(aDest, aFind, aRepStr: String): String;
begin
   Result := StringReplace(aDest, aFind, aRepStr, [rfReplaceAll ]);
end;

procedure TGA1000S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGA1000S.FormClose(Sender: TObject; var Action: TCloseAction);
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
   GA1000S := nil;
end;

procedure TGA1000S.FormShow(Sender: TObject);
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
                               + ' WHERE CODEGUBN = ''008'''
                               + ' ORDER BY CODNAME';
            CDSet008.Open;
         end;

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

         if CDSet_jobtype.Active = False then
            CDSet_jobtype.Active := True;
         if CDSet007.Active = False then
            CDSet007.Active := True;
         if CDSet009.Active = False then
            CDSet009.Active := True;

         if CDSet033.Active = False then  // 징계구분
            CDSet033.Active := True;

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
      chk_form := '';

   finally
      Screen.Cursor := crDefault;
   end;

   InitControl;
end;

procedure TGA1000S.FormCreate(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass; //모래시계시작
      st_SchoolCd   := TStringList.Create;
      st_LicenCd    := TStringList.Create;
      st_DeptCd     := TStringList.Create;
      st_DUTYCd     := TStringList.Create;

      Top  := 0;
      Left := 0;

      if (s_INSA_CLS = '2') then
      begin
         bbt_Save.Enabled     := False;
         bbt_Save.Visible     := False;
         bbt_Update11.Enabled := False;
         Btn105_D.Enabled     := False;
         Btn105_I.Enabled     := False;
         Btn3000.Enabled      := False;
         bbt_del11.Enabled    := False;
         dbed_MIL_NO.Enabled  := False;
         dbed_1.Enabled       := False;
         dbed_2.Enabled       := False;
         dblcbx_RK_CD.Enabled := False;
         bbt_delete.Visible   := False;

         dblcbx_MIL_NO_CD.Enabled     := False;
         dblcbx_SRVCECLS_CD.Enabled   := False;
         dblcbx_MIL_CLS_CD.Enabled    := False;
         dblcbx_MIL_OJT_CD.Enabled    := False;
         dblcbx_MILDIS_CLS_CD.Enabled := False;


         bbt_clear.Left := 137;
         bbt_close.Left := 265;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA1000S.bbt_findClick(Sender: TObject);
var
v_ADDR_ZIP :string;
begin
   try
      Screen.Cursor := crHourGlass;

      sed_ID := '';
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

         if not CanFind(Trim(dbed_ID.Text)) then
         begin
            MessageDlg('일반직 직원은 조회할 수 없습니다.', mtInformation, [mbOK], 0);
            dbed_ID.SelectAll;
            dbed_ID.SetFocus;
            exit;
         end;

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

         if not CanFind(Trim(ed_ID.Text)) then
         begin
            MessageDlg('일반직 직원은 조회할 수 없습니다.', mtInformation, [mbOK], 0);
            ed_ID.SelectAll;
            ed_ID.SetFocus;
            exit;
         end;

         if dbed_ID.Visible then
            sed_ID := dbed_ID.Text
         else
            sed_ID := ed_ID.Text;

         Gainsamt_Search(sed_ID);

         if not CanFind(Trim(sed_ID)) then
         begin
            MessageDlg('일반직 직원은 조회할 수 없습니다.', mtInformation, [mbOK], 0);
            ed_ID.SelectAll;
            ed_ID.SetFocus;
            exit;
         end;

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
            dbed_RET_DTE.Color   := clSilver;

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
               pn_1.Enabled    := True;
               pn_2.Enabled    := True;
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


       //2017.10.23 도로명-start
       v_ADDR_ZIP :=trim(StringReplace(dbed_ADDR_ZIP.Text, '-', '', [rfReplaceAll ]) );

       IF length(v_ADDR_ZIP) = 6 THEN
       BEGIN

        fQuery := TADOQuery.Create(Application);
        fQuery.Connection := GADMCOS.ADOConn;

         With fQuery Do
         Begin
         Sql.Clear;
         Sql.ADD('select zipcode ZIPCODE , address  ZIPNM , 1 gunun  FROM jocs.dbo.gazipnotEx ');
         Sql.ADD('where zipcode ='''+ Trim(dbed_ADDR_ZIP.Text) + '''             ');
         Sql.ADD('union                                                           ');
         Sql.ADD('SELECT ZIPCODE, ZIPNM + '' '' + BUNJI + '' '' + HO ZIPNM  ,2 gunun  FROM GAZIPNOT  ');
         Sql.ADD('WHERE ZIPCODE  ='''+ Trim(dbed_ADDR_ZIP.Text) + '''    ');
         Sql.ADD('ORDER BY gunun           ');
         Open;
         if fQuery.RecordCount > 0 then
         begin
           ed_juso.Text:= fQuery.FieldByName('ZIPNM').AsString
         end;
        end;
        fQuery.Close;
        fQuery.Free;
       END ;

       IF length(v_ADDR_ZIP) = 5 THEN
       BEGIN

        fQuery := TADOQuery.Create(Application);
        fQuery.Connection := GADMCOS.ADOConn;

         With fQuery Do
         Begin
         Sql.Clear;
         Sql.ADD('SELECT ADDR_ZIP ZIPCODE,  JUSO  ZIPNM  FROM GAINSAMT  ');
         Sql.ADD('WHERE ID  = ' + QuotedStr(sed_ID) + ' ');
         Open;
         if fQuery.RecordCount > 0 then
         begin
           dbed_ADDR_ZIP.Text := fQuery.FieldByName('ZIPCODE').AsString ;
           ed_ADDR_ZIP.Text   := fQuery.FieldByName('ZIPCODE').AsString ;
           ed_juso.Text       := fQuery.FieldByName('ZIPNM').AsString   ;
         end;
        end;
        fQuery.Close;
        fQuery.Free;
       END ;
       //2017.10.23 도로명-end

       //2017.10.23 도로명-end



      Disp_GAAPOINT(cbx_YN.Checked, cbx_YN2.Checked);   // 발령
      Disp_GASCHOLT;   // 학력
      Disp_GAFAMLYT;   // 가족
      Disp_GAQULICT;   // 자격및면허
      Disp_GAWOIWKT;   // 본원외 경력
      Disp_GAAWARDT;   // 상훈
      Disp_GAPUNSHT;   // 징계
      Disp_GACOMSATT;  // 위원회
      Disp_GATOURTT;   // 출장
      Disp_GAINSURT;   // 보증보험
   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA1000S.qry_find(sID: string; Sender: TObject);
var
   sed_ID: string;
begin
   try
      Screen.Cursor := crHourGlass; //모래시계시작

      ed_dong.Clear;

      sed_ID := sID;

      CDSetnm.SQL.Clear;
      CDSetnm.SQL.Text := ' SELECT * FROM GAINSAMT '
                        + ' WHERE ID = ''' + sed_ID + ''' '
                        + '    OR NM = ''' + sed_ID + ''' ';
      CDSetnm.Open;

      CDSet2.Active := False;
      CDSetgb.Active := False;

      InitGrid(advGAAPOINT);
      InitGrid(advGASCHOLT);
      InitGrid(advGAFAMLYT);
      InitGrid(advGAQULICT);
      InitGrid(advGAWOIWKT);
      InitGrid(advGAAWARDT);
      InitGrid(advGAPUNSHT);
      InitGrid(advGACOMSATT);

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

            bbChkID.Visible := True;
            sInsert_chk := 'insertNO';
            Exit;
         end
         else
         begin // YES  신규입력 할때

          if not(Trim(ed_ID.Text)[1] in ['A', 'B'])and not(Trim(ed_ID.Text)[1] in ['1'..'5']) then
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
         bbChkID.Visible := False;
      end;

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

      CheckBox6.Checked := (Trim(CDSetnm.FieldByName('INTERN_YN').AsString) = 'Y');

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

   finally
      Screen.Cursor := crDefault; //모래시계끝
   end;
end;

procedure TGA1000S.qry_Clear;
var
   sed_ID: string;
begin
   try
      ed_dong.Clear;

      CheckBox1.Checked := False;
      CheckBox2.Checked := False;
      CheckBox3.Checked := False;
      CheckBox4.Checked := False;
      CheckBox6.Checked := False;

      CheckBox5.Checked := False;
      cbx_YN.Checked := False;

      Screen.Cursor := crHourGlass; //모래시계시작

      CDSetnm.Append;
      CDSetnm.FieldByName('ID').AsString := ed_ID.Text;

      Screen.Cursor := crHourGlass; //모래시계시작

      //파라미터의 대입 (사진정보)
      CDSetphoto.Active := False;
      CDSetphoto.Parameters.ParamByName('IN_ID').Value := sed_ID;
      CDSetphoto.Active := True;

      CDSet2.Active := False;
      CDSet2.Parameters.ParamByName('IN_ID').Value := ed_ID.Text;
      CDSet2.Active := True;

   finally
      Screen.Cursor := crDefault; //모래시계끝
   end;
end;

procedure TGA1000S.bbt_saveClick(Sender: TObject);
var
 v_ADDR_ZIP :string;
begin
   if (dblcbx_JobType.KeyValue <> '') and (sUserID = '54321') and
      (not (StrToInt(dblcbx_JobType.KeyValue) in [14, 15, 16, 80, 91, 92, 95, 96, 97])) then
   begin
      ShowMessage('사용권한이 없습니다 !');
      exit;
   end;

   if Length(Trim(ed_ID.Text)) > 0 then
      begin
      dbed_ID.Text := ed_ID.Text ;
      end;

   if Length(Trim(dbed_ID.Text)) = 0 then
   begin
      ShowMessage('개인번호를 입력하세요 !');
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

   // 인턴여부
   if CheckBox6.State = cbChecked then
   begin
      CDSetnm.Edit;
      CDSetnm.FieldByName('INTERN_YN').AsString := 'Y';
   end
   else
   begin
      CDSetnm.Edit;
      CDSetnm.FieldByName('INTERN_YN').AsString := 'N';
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

  //2017.10.23 도로명주소-start
   v_ADDR_ZIP :=trim(StringReplace(ed_ADDR_ZIP.Text, '-', '', [rfReplaceAll ]) );
   if length(v_ADDR_ZIP) = 6 then
    begin
      CDSetnm.Edit;
      CDSetnm.FieldByName('ADDR_ZIP').AsString := v_ADDR_ZIP;
    end
   else if  length(v_ADDR_ZIP) = 5 then
    begin
      CDSetnm.Edit;
      CDSetnm.FieldByName('ADDR_ZIP').AsString := v_ADDR_ZIP;
      CDSetnm.FieldByName('JUSO').AsString     := ed_juso.Text;
    end ;
  //2017.10.23 도로명주소-end


   try
      Screen.Cursor := crSqlWait;

      try
         with CDSet2 do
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
         ed_ID.Visible   := True;
         dbed_ID.Visible := False;
         dbed_ID.Enabled := False;
         ShowMessage('저장하였습니다 !');
         pc_1.Visible := true;
         pc_1.Enabled := True;
         dbed_RET_DTE.Enabled := True;
         dbed_RET_DTE.Color   := clWindow;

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

procedure TGA1000S.bbt_inputClick(Sender: TObject);
begin
   //개인번호를 제외한 판넬을 Enabled 시킨다.
   pn_1.Enabled := True;
   pn_2.Enabled := True;
   pc_1.Enabled := True;

   if (CDSetnm.Modified) or (CDSetnm.State in [dsEdit, dsInsert]) or
      (CDSet2.Modified)  or (CDSet2.State  in [dsEdit, dsInsert]) then
   begin
      ShowMessage('변경된 내용이 있습니다 ! 변경된 내용을 먼저 저장하세요...');
      bbt_save.SetFocus;
      Exit;
   end;

   dbed_ID.Enabled := True;
   ed_ID.Visible   := False;
   dbed_ID.Visible := True;

   qry_Clear;

   dbed_ID.SetFocus;
end;

procedure TGA1000S.bbt_del11Click(Sender: TObject);
begin
   DeleteGAAPOINT;
end;

procedure TGA1000S.Btn105_IClick(Sender: TObject);
begin
   if (Trim(advGAWOIWKT.Cells[0, advGAWOIWKT.RowCount-1]) = '') or
      (Trim(advGAWOIWKT.Cells[2, advGAWOIWKT.RowCount-1]) = '') then
      AppendInputControl(advGAWOIWKT, False)
   else begin
      SaveGAWOIWKT;
      AppendInputControl(advGAWOIWKT);
   end;
end;

procedure TGA1000S.Btn105_DClick(Sender: TObject);
begin
   DeleteGAWOIWKT;
end;

procedure TGA1000S.dblcbx_9KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = vk_delete then
   begin
      CDSetnm.Edit;
      Remove_Field.Value := '';
   end;
end;

procedure TGA1000S.dblcbx_SRVCECLS_CDEnter(Sender: TObject);
begin
   Remove_Field := (Sender as TDBLookupCombobox).Field;
end;

procedure TGA1000S.DSnmDataChange(Sender: TObject; Field: TField);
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

procedure TGA1000S.ed_InputKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      if Length(Trim(ed_Input.Text)) = 0 then
         ed_Input.Visible := False
   end;
end;

procedure TGA1000S.ed_InputExit(Sender: TObject);
begin
   ed_Input.Visible := False;
end;

procedure TGA1000S.ed_IDKeyPress(Sender: TObject; var Key: Char);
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

procedure TGA1000S.FormKeyUp(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (key = vk_F1) then
   begin
      pc_1.ActivePage := TabSheet0;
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
      pc_1.ActivePage := TabSheet8;
      dbed_MIL_NO.SetFocus;
   end
   else if (key = vk_F9) then
   begin
      pc_1.ActivePage := TabSheet9;
   end
   else if (key = vk_F10) then
   begin
      pc_1.ActivePage := TabSheet10;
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

procedure TGA1000S.DBGrid1KeyDown(Sender: TObject; var Key: Word;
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

procedure TGA1000S.cbb_DeptKeyPress(Sender: TObject; var Key: Char);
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
         // index를 리턴한다
         cbb_Dept.DroppedDown := True;
         Key := #0;
      end;
   end;
end;

procedure TGA1000S.cbb_DeptExit(Sender: TObject);
begin
   CDSetnm.Edit;

   if (cbb_Dept.ItemIndex >= 0) then
      CDSetnm.FieldByName('DEPT_CD').AsString := st_DeptCD[cbb_Dept.ItemIndex];

   cbb_Dept.Visible := False;
   dblcbx_DEPT.Visible := True;
end;

procedure TGA1000S.cbb_Dept2Exit(Sender: TObject);
begin
   if cbb_Dept2.ItemIndex < 0 then   exit;

   CDSetnm.Edit;

   if (cbb_Dept2.ItemIndex >= 0) then
      CDSetnm.FieldByName('COST_UNT_CD').AsString := st_DeptCD2[cbb_Dept2.ItemIndex];

   cbb_Dept2.Visible := False;
   dblcbx_COST_UNT_CD.Visible := True;

   GADMCOS.CDSet_dept.Locate('CCD', st_DeptCd2[cbb_Dept2.ItemIndex], [loCaseInsensitive]);

   if GADMCOS.CDSet_dept.FieldByName('YN').AsString <> 'Y' then
      ShowMessage('현재 사용하지 않는 부서입니다!  확인하십시오');

end;

procedure TGA1000S.cbb_Dept2KeyPress(Sender: TObject; var Key: Char);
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

procedure TGA1000S.dblcbx_9Enter(Sender: TObject);
begin
   if (dblcbx_COST_UNT_CD.Text <> '') then
      cbb_Dept2.ItemIndex := st_DeptCd2.IndexOf(dblcbx_COST_UNT_CD.KeyValue)
   else
      cbb_Dept2.ItemIndex := -1;

   cbb_Dept2.Visible := True;
   dblcbx_COST_UNT_CD.Visible := False;
   cbb_Dept2.SetFocus;
end;

procedure TGA1000S.bbt_clearClick(Sender: TObject);
begin
   try
      Screen.Cursor   := crHourGlass; //모래시계시작
      bbChkID.Visible := True;
      qry_find('', Sender);

      ed_ID.Clear;
      ed_ID.Visible   := True;
      dbed_ID.Visible := False;
      dbed_ID.Enabled := True;

      pc_1.ActivePage := TabSheet0;
      ed_ID.SetFocus;
      pc_1.Visible := true;
      pc_1.Enabled := True;

      if not bbChkID.Visible then
         bbChkID.Visible := True;

   finally
      Screen.Cursor := crDefault; //모래시계끝
      //개인번호를 제외한 판넬을 Enabled 시킨다.
      pn_1.Enabled := False;
      pn_2.Enabled := False;
      pc_1.Visible := False;
      pc_1.Enabled := False;
   end;

end;

procedure TGA1000S.DBGrid1DrawColumnCell(Sender: TObject;
   const Rect: TRect; DataCol: Integer; Column: TColumn;
   State: TGridDrawState);
begin
   if s_INSA_CLS = '2' then
      Exit;
end;


procedure SimulateKeystroke(VirtualKey: byte; ScanCode: DWORD);
begin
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
   keybd_event(Key, 0, 0, 0);
end;

procedure SimulateKeyUp(Key: byte);
begin
   keybd_event(Key, 0, KEYEVENTF_KEYUP, 0);
end;

procedure TGA1000S.bbt_zipClick(Sender: TObject);
var
   sString: string;
begin


 if RoadU = nil then
 begin
    RoadU := TRoadU.create(Application);
    RoadU.show;
 end
 else
 begin
    RoadU.WindowState := wsNormal;
    RoadU.Show;
 end;

{//2017.10.23까지 사용본-start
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

   //2013.11.18까지 사용본 -start
   // sString := ' SELECT ZIPCODE, ZIPNM + '' '' + BUNJI + '' '' + HO ZIPNM FROM GAZIPNOT '
   //            + ' WHERE AREANAME LIKE ''%' + Trim(ed_dong.Text) + '%'' '
   //            + ' ORDER BY ZIPCODE';
   //2013.11.18까지 사용본 -end
      sString := 'SELECT zipcode ZIPCODE , address  ZIPNM FROM jocs.dbo.gazipnotEx '
         + ' WHERE address LIKE ''%' + Trim(ed_dong.Text) + '%'' '
         + ' UNION    '
         + ' SELECT ZIPCODE, ZIPNM + '''' + BUNJI + '''' + HO ZIPNM   '
         + ' FROM GAZIPNOT   '
         + ' WHERE ZIPNM + '''' + BUNJI + '''' + HO like ''%' + Trim(ed_dong.Text) + '%'' '
         + ' ORDER BY ZIPCODE';


      GA9810S.CDSetzip.SQL.Text := sString;
      GA9810S.CDSetzip.Open;

      Screen.Cursor := crDefault;

      if GA9810S.showModal = mrOk then
      begin
         CDSetnm.Edit;
         CDSetnm.FieldByName('ADDR_ZIP').Value := GA9810S.CDSetzip.FieldByName('ZIPCODE').Value;
         ed_juso.Text  := GA9810S.CDSetzip.FieldByName('ZIPNM').Value ;
      end;

   finally
      GA9810S.Free;
      Screen.Cursor := crDefault;
   end;
//2017.10.23까지 사용본-end}
end;

procedure TGA1000S.ed_dongKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (key = vk_return) then
      bbt_zipClick(Sender);
end;

procedure TGA1000S.FormActivate(Sender: TObject);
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

      chk_form := '';

   finally
      Screen.Cursor := crdefault;
   end;
end;

procedure TGA1000S.bbt_update11Click(Sender: TObject);
begin
   if (dbed_ID.Text = '') then
      Exit;

   if (advGAAPOINT.RowCount = 2) and (Trim(advGAAPOINT.Cells[0,1]) = '') then
   begin
      MessageDlg('수정할 발령사항이 없습니다.', mtWarning, [mbOk], 0);
      Exit;
   end;


   if (CDSetnm.Modified) or (CDSetnm.State in [dsEdit, dsInsert]) or
      (CDSet2.Modified)  or (CDSet2.State  in [dsEdit, dsInsert]) then
   begin
      ShowMessage('변경된 내용이 있습니다 ! 변경된 내용을 먼저 저장하세요...');
      bbt_save.SetFocus;
      Exit;
   end;

   Disp_GA3010('update', advGAAPOINT.Row);
   sFlag := '';
end;

procedure TGA1000S.DBGrid7DblClick(Sender: TObject);
begin
   if s_INSA_CLS <> '2' then
      bbt_update11Click(Sender);
end;

function TGA1000S.RtnCombo(aTag: Integer): TComponent;
begin
   if aTag = 1000 then
      Result := cbb_DUTY1
   else if aTag = 1001 then
      Result := cbb_DUTY2
   else if aTag = 1002 then
      Result := cbb_DUTY3
   else if aTag = 1003 then
      Result := cbb_DUTY4
   else if aTag = 1004 then
      Result := cbb_DUTY5
   else
      Result := nil;
end;

procedure TGA1000S.dbed_Lu_DUTY_CD1Enter(Sender: TObject);
var
   ctrl: TComponent;
begin
   ctrl := RtnCombo((Sender as TDBEdit).Tag);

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

   (ctrl as TComboBox).Tag  := (Sender as TDBEdit).Tag;
   (ctrl as TComboBox).Top  := (Sender as TDBEdit).Top;
   (ctrl as TComboBox).Left := (Sender as TDBEdit).Left;
   (ctrl as TComboBox).Visible := True;
   (Sender as TDBEdit).Visible := False;
   (ctrl as TComboBox).SetFocus;
end;

procedure TGA1000S.cbb_DUTY1Change(Sender: TObject);
var
   ctrl: TComponent;
begin
   ctrl := RtnCombo((Sender as TDBEdit).Tag);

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
      end;
   end;

end;

procedure TGA1000S.cbb_DUTY1Exit(Sender: TObject);
var
   ctrl: TComponent;
begin
   ctrl := RtnCombo((Sender as TDBEdit).Tag);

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

procedure TGA1000S.cbb_DUTY1KeyPress(Sender: TObject; var Key: Char);
var
   ctrl: TComponent;
begin
   ctrl := RtnCombo((Sender as TDBEdit).Tag);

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

procedure TGA1000S.bbt_deleteClick(Sender: TObject);
begin
   if CDSetnm.IsEmpty then
      exit;

   try
      Screen.Cursor := crHourGlass;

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

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA1000S.cbx_YNClick(Sender: TObject);
begin
   Disp_GAAPOINT(cbx_YN.Checked, cbx_YN2.Checked);
end;

procedure TGA1000S.dbed_NMClick(Sender: TObject);
begin
   dbed_NM.SelectAll;
end;

procedure TGA1000S.dbed_SSNExit(Sender: TObject);
begin
   //주민등록번호의 유효성을 체크한다.
   if Trim(dbed_SSN.Text) <> '' then
   begin
      SSNcheck(dbed_SSN.Text);
      CDSetnm.Edit;
      if copy(dbed_SSN.Text, 0, 2) >= '50' then    //23.12.19 2000년생 강지혜선생님 입사로 생년월일 표현 구분되게 변경
          CDSetnm.FieldByName('BRTH').AsString := '19' + Copy(dbed_SSN.Field.AsString, 1, 6)
      else
          CDSetnm.FieldByName('BRTH').AsString := '20' + Copy(dbed_SSN.Field.AsString, 1, 6)
   end;
end;

procedure TGA1000S.dbed_1Exit(Sender: TObject);
begin
   //날짜의 유효성을 체크한다.
   if Trim(dbed_1.Text) <> '' then
      DATEcheck(dbed_1.Text);
end;

procedure TGA1000S.dbed_BRTHExit(Sender: TObject);
begin
   //날짜의 유효성을 체크한다.
   if Trim(dbed_BRTH.Text) <> '' then
      DATEcheck(dbed_BRTH.Text);
end;

procedure TGA1000S.dbed_2Exit(Sender: TObject);
begin
   //날짜의 유효성을 체크한다.
   if Trim(dbed_2.Text) <> '' then
      DATEcheck(dbed_2.Text);
end;

procedure TGA1000S.dbed_IN_DTEExit(Sender: TObject);
begin
   //날짜의 유효성을 체크한다.
   if Trim(dbed_IN_DTE.Text) <> '' then
      DATEcheck(dbed_IN_DTE.Text);
end;

procedure TGA1000S.dblcbx_COST_UNT_CDKeyDown(Sender: TObject;
   var Key: Word; Shift: TShiftState);
begin
   if Key = vk_delete then
      dblcbx_COST_UNT_CD.KeyValue := '';
end;

procedure TGA1000S.DBLookupComboBox11Enter(Sender: TObject);
begin
   Remove_Field := (Sender as TDBLookupCombobox).Field;
end;

procedure TGA1000S.CDSet3SCHOLAR_CLS_CDChange(Sender: TField);
begin
   if GADMCOS.CDSet021.FieldByName('YN').AsString <> 'Y' then
      ShowMessage('현재 사용하지 않는 코드입니다! ');
end;

procedure TGA1000S.PHOTODblClick(Sender: TObject);
begin
   if CDSetnm.IsEmpty then
      Exit;

   try
      Screen.Cursor := crHourGlass;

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

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA1000S.CDSetnmBeforePost(DataSet: TDataSet);
var
   iResult: string;
begin
   try
      Screen.Cursor := crHourGlass; //모래시계시작

      GADMCOS.CDSet_Sysdate.Active          := True;
      CDSetnm.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
      CDSetnm.FieldByName('EDIT_ID').Value  := s_UserId;
      GADMCOS.CDSet_Sysdate.Active          := False;
      if Trim(CDSetnm.FieldByName('PWD').AsString) = '' then
         CDSetnm.FieldByName('PWD').AsString := CDSetnm.FieldByName('ID').AsString;

      if CDSetnm.State in [DsInsert] then
         iResult := FAllTableFieldInsertQuery_I(CDSetnm, 'GAINSAMT')
      else if CDSetnm.State in [DsEdit] then
         iResult := FAllTableFieldUpdateQuery_I(CDSetnm, 'GAINSAMT');

      if iResult <> 'OK' then CDSetnm.Cancel;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA1000S.CDSetnmBeforeDelete(DataSet: TDataSet);
var
   iResult: string;
begin
   try
      Screen.Cursor := crHourGlass; //모래시계시작

      iResult := FAllTableFieldDeleteQuery_I(CDSetnm, 'GAINSAMT');

      if iResult <> 'OK' then    CDSetnm.Cancel;
   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA1000S.FormKeyPress(Sender: TObject; var Key: Char);
begin
   if not (ActiveControl is TAdvColumnGrid) and (key = #13) then
   begin
      SelectNext(ActiveControl as TWinControl, True, True);
   end;
end;

procedure TGA1000S.FormKeyDown(Sender: TObject; var Key: Word;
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

procedure TGA1000S.Btn3000Click(Sender: TObject);
begin
   if (sed_ID = '') then
      Exit;

   if (CDSetnm.Modified) or (CDSetnm.State in [dsEdit, dsInsert]) or
      (CDSet2.Modified)  or (CDSet2.State  in [dsEdit, dsInsert]) then
   begin
      ShowMessage('변경된 내용이 있습니다 ! 변경된 내용을 먼저 저장하세요...');
      if bbt_Save.CanFocus then bbt_save.SetFocus;
      Exit;
   end;


   //화면을 활성화
   Disp_GA3010('insert');
end;

procedure TGA1000S.TApoint_UPClick(Sender: TObject);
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
         Next;
      end;
   end;
   commit_work(ADOQuery2);
end;

function TGA1000S.GAWOIWKTSEQ_Return(ID: string): Integer;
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

function TGA1000S.GAAPOINTSEQ_U1(ID, DTE, U_SEQ, SEQ: string): string;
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

procedure TGA1000S.DBGrid1Exit(Sender: TObject);
begin
   GA1000S.KeyPreview := True;
end;

procedure TGA1000S.DBGrid1Enter(Sender: TObject);
begin
   GA1000S.KeyPreview := False;
end;

procedure TGA1000S.DBGrid2Enter(Sender: TObject);
begin
   GA1000S.KeyPreview := False;
end;

procedure TGA1000S.DBGrid2Exit(Sender: TObject);
begin
   GA1000S.KeyPreview := True;
end;

procedure TGA1000S.DBGrid4Enter(Sender: TObject);
begin
   GA1000S.KeyPreview := False;
end;

procedure TGA1000S.DBGrid4Exit(Sender: TObject);
begin
   GA1000S.KeyPreview := True;
end;

procedure TGA1000S.DBGrid6Exit(Sender: TObject);
begin
   GA1000S.KeyPreview := True;
end;

procedure TGA1000S.DBGrid6Enter(Sender: TObject);
begin
   GA1000S.KeyPreview := False;
end;

procedure TGA1000S.Gainsamt_Search(sID: string);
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
      GA1001S.CDSetnm.Edit;
      dbed_ID.Text := GA1001S.CDSetnm.FieldByName('ID').AsString;
      sed_ID := GA1001S.CDSetnm.FieldByName('ID').AsString;
      GA1001S.Free;
   end
      //동명이인이 있을 경우 화면을 띄운다
   else if GA1001S.ShowModal = mrOk then
   begin
      GA1001S.CDSetnm.Edit;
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
     sString := ' SELECT     *                        '
              + '   FROM GAINSAMT                     '
              + '  WHERE (ID = ''' + Trim(sID) + '''  '
              + '     OR NM = ''' + Trim(sID) + ''')  ';
   CDSetnm.SQL.Text := sString;
   CDSetnm.Open;
   dbed_ID.Text := CDSetnm.FieldByName('ID').AsString;
   sed_ID       := CDSetnm.FieldByName('ID').AsString;
   ed_patno.text :='';
   end ;
end;

procedure TGA1000S.SpeedButton1Click(Sender: TObject);
begin
   if ((Trim(CDSetnm.FieldByName('SUSPN_FROM').AsString) <> '') or
       (Trim(CDSetnm.FieldByName('SUSPN_TO').AsString)   <> '') or
       (Cls_Change_Value)) then
       Panel2.Visible := not Panel2.Visible;
end;

procedure TGA1000S.Update_gbsalbct(id, FDte, TDte, Code: string);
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
procedure TGA1000S.dbed_SUSPN_FROMChange(Sender: TObject);
begin
  Cls_Change_Value := True;
end;


function TGA1000S.CanFind(ID: string): Boolean;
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

function TGA1000S.GetSysTime: String;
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

function TGA1000S.Isduplicated(aDataQry: TADOQuery; aTblNm, aKeyStr: String; var rKeyEdit: Boolean): Boolean;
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

procedure TGA1000S.DispMsg(aGrid: TDBGrid; aKeyField: TStringField; aMsg: String);
begin
   MessageDlg(aMsg, mtWarning, [mbOk], 0);
   aGrid.SelectedField := aKeyField;
   if aGrid.CanFocus then aGrid.SetFocus;
end;


Function FAllTableFieldUpdateQuery_I(AQuery : TADOQuery ; m_sTableName: String;
                                     ExceptIdxField: String='') : String;
   function IsExceptKey(aFieldNm, aExceptStr: String): Boolean;
   begin
      Result := (Pos(UpperCase(aFieldNm), UpperCase(aExceptStr)) > 0 );
   end;
var
  i, j: integer;
  Sql_Text, nValue, index_String: String;
  FildName: String;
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
      Sql.Add(' SELECT * FROM ' + m_sTableName + ' WHERE 1 = 2');
      Open;
      for i := 0 to Query1.FieldCount - 1 do
      begin
            FildName := Query1.FieldList.Fields[i].DisplayName;
            if (AQuery.Fields.FindField(FildName) <> Nil) then begin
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

               if Trim(ExceptIdxField) = '' then
                  bRtnCondition := (Index_StringList.IndexOf(AQuery.Fields.Fields[i].FieldName) < 0)
               else
                  bRtnCondition := ((Index_StringList.IndexOf(AQuery.Fields.Fields[i].FieldName) < 0) or
                                     IsExceptKey(Trim(AQuery.Fields.Fields[i].FieldName), Trim(ExceptIdxField)));
               if bRtnCondition then
               begin
                  if AQuery.Fields.Fields[i].FieldKind = fkData then
                  begin
                     if AQuery.Fields.Fields[i].DataType = ftString  then
                     begin
                        if (j > 0 ) then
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
                        if (j > 0 ) then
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
            tmpFieldNm := Trim(Index_StringList.Strings[i]);
            if (Trim(ExceptIdxField) <> '') and IsExceptKey(tmpFieldNm, Trim(ExceptIdxField)) then
               tmpValueNm := 'org' + tmpFieldNm
            else
               tmpValueNm := tmpFieldNm;
            if  FieldType_List.Strings[FieldString_List.IndexOf(tmpFieldNm)] = 'S' then
               Sql_Text := Sql_Text + ' AND ' + tmpFieldNm + '  =   ' + '''' + Trim(AQuery.FieldByName(tmpValueNm).AsString) + ''''
            else
               Sql_Text := Sql_Text + ' AND ' + tmpFieldNm + '  =   ' + Trim(AQuery.FieldByname(tmpValueNm).AsString);
         end;
         Sql.Add(Sql_Text);
         ExecSql;
         Index_StringList.Free;
         FieldString_List.Free;
         FieldType_List.Free;
         Table1.Free;
         Close; Free;
         Result := 'OK';
      Except
         on E: Exception do begin
            MessageDlg(E.Message, mtInformation, [mbOK], 0);
            Close; Free;
            Index_StringList.Free;
            FieldString_List.Free;
            FieldType_List.Free;
            Table1.Free;
            Result := 'Faile';
         end;
      end;
   end;
end;

procedure TGA1000S.Btn101_SClick(Sender: TObject);
begin
   SaveGAWOIWKT;
end;


procedure TGA1000S.advGASCHOLTGetEditorType(Sender: TObject; ACol,
  ARow: Integer; var AEditor: TEditorType);
begin

   if (ACol = 0) then
   begin
      AEditor := edComboEdit ;

      if not GetCDList(advGASCHOLT, '021') then
         MessageDlg('존재하지않는학력구분입니다!!', mtInformation, [mbOK], 0);
   end;


   if (ACol = 4) or (ACol = 5) then begin
      AEditor := edComboEdit;

      if not GetCDList(advGASCHOLT, '023') then
         MessageDlg('존재하지않는 전공학과 입니다!!', mtInformation, [mbOK], 0);
   end;

   if (ACol = 6)  then
   AEditor := edComboList ;

end;

procedure TGA1000S.Button1Click(Sender: TObject);
begin
   Disp_GASCHOLT;
end;

procedure TGA1000S.Button3Click(Sender: TObject);
begin
   if (Trim(advGASCHOLT.Cells[0, advGASCHOLT.RowCount-1]) = '') or
      (Trim(advGASCHOLT.Cells[1, advGASCHOLT.RowCount-1]) = '') or
      (Trim(advGASCHOLT.Cells[2, advGASCHOLT.RowCount-1]) = '') then
      AppendInputControl(advGASCHOLT, False)
   else begin
      SaveGASCHOLT;
      AppendInputControl(advGASCHOLT);
   end;
end;


procedure TGA1000S.Button2Click(Sender: TObject);
begin
   SaveGASCHOLT;
end;


procedure TGA1000S.Button4Click(Sender: TObject);
begin
   DeleteGASCHOLT;
end;

procedure TGA1000S.Button5Click(Sender: TObject);
begin
   Disp_GAFAMLYT;
end;

procedure TGA1000S.advGAFAMLYTGetEditorType(Sender: TObject; ACol,
  ARow: Integer; var AEditor: TEditorType);
begin
   if (ACol = 2) then
   begin
      AEditor := edComboEdit ;

      if not GetCDList(advGAFAMLYT, '012') then
         MessageDlg('존재하지않는 가족관계과입니다!!', mtInformation, [mbOK], 0);
   end;

   if (ACol = 4) then
   begin
      AEditor := edComboEdit ;

      if not GetCDList(advGAFAMLYT, '021') then
         MessageDlg('존재하지않는학력구분입니다!!', mtInformation, [mbOK], 0);
   end;

end;


procedure TGA1000S.Button6Click(Sender: TObject);
begin
   if (Trim(advGAFAMLYT.Cells[0, advGAFAMLYT.RowCount-1]) = '') or
      (Trim(advGAFAMLYT.Cells[1, advGAFAMLYT.RowCount-1]) = '') or
      (Trim(advGAFAMLYT.Cells[2, advGAFAMLYT.RowCount-1]) = '') then
      AppendInputControl(advGAFAMLYT, False)
   else begin
      SaveGAFAMLYT;
      AppendInputControl(advGAFAMLYT);
   end;

end;

procedure TGA1000S.Button7Click(Sender: TObject);     // ID, SSN
begin
   SaveGAFAMLYT;
end;

procedure TGA1000S.Button8Click(Sender: TObject);
begin
   DeleteGAFAMLYT;
end;

procedure TGA1000S.Button12Click(Sender: TObject);
begin
   Disp_GAQULICT;
end;

procedure TGA1000S.Button10Click(Sender: TObject);  // ID, LIC_CD
begin
   SaveGAQULICT;
end;

procedure TGA1000S.Button11Click(Sender: TObject);
begin
   DeleteGAQULICT;
end;

procedure TGA1000S.Button9Click(Sender: TObject);
begin
   if (Trim(advGAQULICT.Cells[0, advGAQULICT.RowCount-1]) = '') then
      AppendInputControl(advGAQULICT, False)
   else begin
      SaveGAQULICT;
      AppendInputControl(advGAQULICT);
   end;

end;

procedure TGA1000S.advGAQULICTGetEditorType(Sender: TObject; ACol,
  ARow: Integer; var AEditor: TEditorType);
begin
   if (ACol = 0) then
   begin
      AEditor := edComboEdit ;

      if not GetCDList(advGAQULICT, '024') then
         MessageDlg('존재하지않는 자격면허입니다!!', mtInformation, [mbOK], 0);
   end;
end;

procedure TGA1000S.Button16Click(Sender: TObject);
begin
   Disp_GAAWARDT;
end;

procedure TGA1000S.Button13Click(Sender: TObject);
begin
   if (Trim(advGAAWARDT.Cells[0, advGAAWARDT.RowCount-1]) = '') or
      (Trim(advGAAWARDT.Cells[1, advGAAWARDT.RowCount-1]) = '') then
      AppendInputControl(advGAAWARDT, False)
   else begin
      SaveGAAWARDT;
      AppendInputControl(advGAAWARDT);
   end;

end;

procedure TGA1000S.Button14Click(Sender: TObject);   
begin
   SaveGAAWARDT;
end;

procedure TGA1000S.Button15Click(Sender: TObject);
begin
   DeleteGAAWARDT;
end;

procedure TGA1000S.advGAAWARDTGetEditorType(Sender: TObject; ACol,
  ARow: Integer; var AEditor: TEditorType);
begin
   if (ACol = 1) then
   begin
      AEditor := edComboEdit ;

      if not GetCDList(advGAAWARDT, '044') then
         MessageDlg('존재하지않는 상훈입니다!!', mtInformation, [mbOK], 0);
   end;

   if (ACol = 2) then
   begin
      AEditor := edComboEdit ;

      if not GetCDList(advGAAWARDT, '032') then
         MessageDlg('존재하지않는 수여기관입니다!!', mtInformation, [mbOK], 0);
   end;

   if (ACol = 4) then
   begin
      AEditor := edComboEdit ;

      if not GetCDList(advGAAWARDT, '005') then
         MessageDlg('존재하지않는 직종입니다!!', mtInformation, [mbOK], 0);
   end;


   if (ACol = 5) then
   begin
      AEditor := edComboEdit ;

      if not GetCDList(advGAAWARDT, '007') then
         MessageDlg('존재하지않는 직급입니다!!', mtInformation, [mbOK], 0);
   end;

   if (ACol = 6) then
   begin
      AEditor := edComboEdit ;

      if not GetDeptList(advGAAWARDT) then
         MessageDlg('존재하지않는 부서입니다!!', mtInformation, [mbOK], 0);
   end;

end;

procedure TGA1000S.Button20Click(Sender: TObject);
begin
   Disp_GAPUNSHT;
end;

procedure TGA1000S.Button17Click(Sender: TObject);
begin
   if (Trim(advGAPUNSHT.Cells[0, advGAPUNSHT.RowCount-1]) = '') or
      (Trim(advGAPUNSHT.Cells[1, advGAPUNSHT.RowCount-1]) = '') then
      AppendInputControl(advGAPUNSHT, False)
   else begin
      SaveGAPUNSHT;
      AppendInputControl(advGAPUNSHT);
   end;
end;

procedure TGA1000S.Button18Click(Sender: TObject);    // ID, DTE, CD
begin
   SaveGAPUNSHT;
end;

procedure TGA1000S.advGAPUNSHTGetEditorType(Sender: TObject; ACol,
  ARow: Integer; var AEditor: TEditorType);
begin
   if (ACol = 1) then
   begin
      AEditor := edComboEdit ;

      if not GetCDList(advGAPUNSHT, '033') then
         MessageDlg('존재하지않는 징계입니다!!', mtInformation, [mbOK], 0);
   end;

   if (ACol = 3) then
   begin
      AEditor := edComboEdit ;

      if not GetCDList(advGAPUNSHT, '005') then
         MessageDlg('존재하지않는 직종입니다!!', mtInformation, [mbOK], 0);
   end;

   if (ACol = 4) then
   begin
      AEditor := edComboEdit ;

      if not GetCDList(advGAPUNSHT, '007') then
         MessageDlg('존재하지않는 직급입니다!!', mtInformation, [mbOK], 0);
   end;

   if (ACol = 5) then
   begin
      AEditor := edComboEdit ;

      if not GetDeptList(advGAPUNSHT) then
         MessageDlg('존재하지않는 부서입니다!!', mtInformation, [mbOK], 0);
   end;
end;

procedure TGA1000S.advGASCHOLTCanEditCell(Sender: TObject; ARow, ACol: Integer; var CanEdit: Boolean);
var
  Mode: HIMC;
begin
   CanEdit := true ;
   if (CanEdit) then begin
      Mode := ImmGetContext(advGASCHOLT.Handle);
      ImmSetConversionStatus(Mode, IME_CMODE_HANGEUL, IME_SMODE_NONE);
   end;
end;

procedure TGA1000S.advGASCHOLTEditCellDone(Sender: TObject; ACol,
  ARow: Integer);
var
   tmpStr : string;
begin
   if (ACol = 0) and (advGASCHOLT.Cells[0,ARow] <> '')  then
   begin
      if GetCDNMToCD(Trim(advGASCHOLT.Cells[0,advGASCHOLT.Row]), '021', tmpStr) then
         advGASCHOLT.Cells[7, advGASCHOLT.row] := tmpStr
      else begin
         MessageDlg('존재하지않는 학력구분값입니다!!' + #13#10, mtInformation, [mbOk], 0);
         advGASCHOLT.Cells[0, advGASCHOLT.Row] := '';
         advGASCHOLT.Col := ACol;
         exit;
      end;
   end;

   if (ACol = 4) and (advGASCHOLT.Cells[4, ARow]<> '') then
   begin
      if GetCDNMToCD(Trim(advGASCHOLT.Cells[4,advGASCHOLT.Row]), '023', tmpStr) then
         advGASCHOLT.Cells[8, advGASCHOLT.row] := tmpStr
      else begin
         MessageDlg('존재하지않는 전공학과값입니다!!' + #13#10, mtInformation, [mbOk], 0);
         advGASCHOLT.Cells[4, advGASCHOLT.Row] := '';
         advGASCHOLT.Col := ACol;
         exit;
      end;
   end;

   if  (ACol = 5) and  (advGASCHOLT.Cells[5, ARow]<> '') then
   begin
      if GetCDNMToCD(Trim(advGASCHOLT.Cells[5,advGASCHOLT.Row]), '023', tmpStr) then
         advGASCHOLT.Cells[9, advGASCHOLT.row] := tmpStr
      else begin
         MessageDlg('존재하지않는 전공학과값입니다!!' + #13#10, mtInformation, [mbOk], 0);
         advGASCHOLT.Cells[5, advGASCHOLT.Row] := '';
         advGASCHOLT.Col := ACol;
         exit;
      end;
   end;
end;

procedure TGA1000S.advGAFAMLYTEditCellDone(Sender: TObject; ACol,
  ARow: Integer);
var
  tmpStr: String;
begin
   if  (advGAFAMLYT.Cells[2, ARow] <> '') and (ACol = 2) then
   begin
      if GetCDNMToCD(Trim(advGAFAMLYT.Cells[2, advGAFAMLYT.Row]), '012', tmpStr) then
         advGAFAMLYT.Cells[5, advGAFAMLYT.row] := tmpStr
      else begin
         MessageDlg('존재하지않는 가족관계값입니다!!' + #13#10, mtInformation, [mbOk], 0);
         advGAFAMLYT.Cells[2, advGAFAMLYT.Row] := '';
         advGAFAMLYT.Col := ACol;
         exit;
      end;
   end;

   if  (advGAFAMLYT.Cells[4, ARow]<> '') and (ACol = 4) then
   begin
      if GetCDNMToCD(Trim(advGAFAMLYT.Cells[4,advGAFAMLYT.Row]), '021', tmpStr) then
         advGAFAMLYT.Cells[6, advGAFAMLYT.row] := tmpStr
      else begin
         MessageDlg('존재하지않는  학력구분값입니다!!' + #13#10, mtInformation, [mbOk], 0);
         advGAFAMLYT.Cells[4, advGAFAMLYT.Row] := '';
         advGAFAMLYT.Col := ACol;
         exit;
      end;
   end;
end;

procedure TGA1000S.advGAQULICTEditCellDone(Sender: TObject; ACol,
  ARow: Integer);
var
  tmpStr: String;
begin
   if (advGAQULICT.Cells[0, ARow]<> '') and (ACol = 0) then
   begin
      if GetCDNMToCD(Trim(advGAQULICT.Cells[0,advGAQULICT.Row]), '024', tmpStr) then
         advGAQULICT.Cells[4, advGAQULICT.row] := tmpStr
      else begin
         MessageDlg('존재하지않는 자격면허입니다!!' + #13#10, mtInformation, [mbOk], 0);
         advGAQULICT.Cells[0, advGAQULICT.Row] := '';
         advGAQULICT.Col := ACol;
         exit;
      end;
   end;
end;

procedure TGA1000S.advGAAWARDTEditCellDone(Sender: TObject; ACol,
  ARow: Integer);
var
  tmpStr: String;
begin
   if (advGAAWARDT.Cells[1, ARow]<> '') and (ACol = 1) then
   begin
      if GetCDNMToCD(Trim(advGAAWARDT.Cells[1, advGAAWARDT.Row]), '044', tmpStr) then
         advGAAWARDT.Cells[8, advGAAWARDT.row] := tmpStr
      else begin
         MessageDlg('존재하지않는 상훈명입니다!!' + #13#10, mtInformation, [mbOk], 0);
         advGAAWARDT.Cells[1, advGAAWARDT.Row] := '';
         advGAAWARDT.Col := ACol;
         exit;
      end;
   end;

   if (advGAAWARDT.Cells[2, ARow]<> '') and (ACol = 2) then
   begin
      if GetCDNMToCD(Trim(advGAAWARDT.Cells[2, advGAAWARDT.Row]), '032', tmpStr) then
         advGAAWARDT.Cells[9, advGAAWARDT.row] := tmpStr
      else begin
         MessageDlg('존재하지않는 수여기관입니다!!' + #13#10, mtInformation, [mbOk], 0);
         advGAAWARDT.Cells[2, advGAAWARDT.Row] := '';
         advGAAWARDT.Col := ACol;
         exit;
      end;
   end;

   if (advGAAWARDT.Cells[4, ARow]<> '') and (ACol = 4) then
   begin
      if GetCDNMToCD(Trim(advGAAWARDT.Cells[4, advGAAWARDT.Row]), '005', tmpStr) then
         advGAAWARDT.Cells[10, advGAAWARDT.row] := tmpStr
      else begin
         MessageDlg('존재하지않는 직종명입니다!!' + #13#10, mtInformation, [mbOk], 0);
         advGAAWARDT.Cells[4, advGAAWARDT.Row] := '';
         advGAAWARDT.Col := ACol;
         exit;
      end;
   end;

   if (advGAAWARDT.Cells[5, ARow]<> '') and (ACol = 5) then
   begin
      if GetCDNMToCD(Trim(advGAAWARDT.Cells[5, advGAAWARDT.Row]), '007', tmpStr) then
         advGAAWARDT.Cells[11, advGAAWARDT.row] := tmpStr
      else begin
         MessageDlg('존재하지않는 직급명입니다!!' + #13#10, mtInformation, [mbOk], 0);
         advGAAWARDT.Cells[5, advGAAWARDT.Row] := '';
         advGAAWARDT.Col := ACol;
         exit;
      end;
   end;

   if (advGAAWARDT.Cells[6, ARow]<> '') and (ACol = 6) then
   begin
      if GetDeptNMToCD(Trim(advGAAWARDT.Cells[6, advGAAWARDT.Row]), tmpStr) then
         advGAAWARDT.Cells[12, advGAAWARDT.row] := tmpStr
      else begin
         MessageDlg('존재하지않는 부서명입니다!!' + #13#10, mtInformation, [mbOk], 0);
         advGAAWARDT.Cells[6, advGAAWARDT.Row] := '';
         advGAAWARDT.Col := ACol;
         exit;
      end;
   end;
end;

procedure TGA1000S.advGAPUNSHTEditCellDone(Sender: TObject; ACol,
  ARow: Integer);
var
  tmpStr: String;
begin
  if (advGAPUNSHT.Cells[1, ARow] <> '') and (ACol  = 1) then
   begin
      if GetCDNMToCD(Trim(advGAPUNSHT.Cells[1,advGAPUNSHT.Row]), '033', tmpStr) then
         advGAPUNSHT.Cells[7, advGAPUNSHT.row] := tmpStr
      else begin
         MessageDlg('존재하지않는 징계구분명입니다!!' + #13#10, mtInformation, [mbOk], 0);
         advGAPUNSHT.Cells[1, advGAPUNSHT.Row] := '';
         advGAPUNSHT.Col := ACol;
         exit;
      end;
   end;

   if (advGAPUNSHT.Cells[3, ARow] <> '') and (ACol = 3) then
   begin
      if GetCDNMToCD(Trim(advGAPUNSHT.Cells[3,advGAPUNSHT.Row]), '005', tmpStr) then
         advGAPUNSHT.Cells[8, advGAPUNSHT.row] := tmpStr
      else begin
         MessageDlg('존재하지않는 직종명입니다!!' + #13#10, mtInformation, [mbOk], 0);
         advGAPUNSHT.Cells[3, advGAPUNSHT.Row] := '';
         advGAPUNSHT.Col := ACol;
         exit;
      end;
   end;

   if (advGAPUNSHT.Cells[4, ARow]<> '') and (ACol = 4) then
   begin
      if GetCDNMToCD(Trim(advGAPUNSHT.Cells[4,advGAPUNSHT.Row]), '007', tmpStr) then
         advGAPUNSHT.Cells[9, advGAPUNSHT.row] := tmpStr
      else begin
         MessageDlg('존재하지않는 직급명입니다!!' + #13#10, mtInformation, [mbOk], 0);
         advGAPUNSHT.Cells[4, advGAPUNSHT.Row] := '';
         advGAPUNSHT.Col := ACol;
         exit;
      end;
   end;

   if (advGAPUNSHT.Cells[5, ARow]<> '') and (ACol = 5) then
   begin
      if GetDeptNMToCD(Trim(advGAPUNSHT.Cells[5,advGAPUNSHT.Row]), tmpStr) then
         advGAPUNSHT.Cells[10, advGAPUNSHT.row] := tmpStr
      else begin
         MessageDlg('존재하지않는 부서명입니다!!' + #13#10, mtInformation, [mbOk], 0);
         advGAPUNSHT.Cells[5, advGAPUNSHT.Row] := '';
         advGAPUNSHT.Col := ACol;
         exit;
      end;
   end;
end;

procedure TGA1000S.advGASCHOLTKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if not (Sender is TAdvColumnGrid) then
    Exit;

  if Key >= 128 then begin
     if not TAdvColumnGrid(Sender).EditorMode then
        TAdvColumnGrid(Sender).EditorMode := True;
  end;
end;

procedure TGA1000S.InitControl;
begin
   aQuery.Connection := GADMCOS.ADOConn;
end;

procedure TGA1000S.InitGrid(advGrid: TAdvColumnGrid);
begin
   advGrid.row := 0;
   advGrid.ClearNormalCells;
   advGrid.ClearRows(1, advGrid.RowCount-1);
   advGrid.RowCount := 2;
end;

function RtnSelection(IsTrue: Boolean; rTrue, rFalse: String): String;
begin
   if IsTrue then
      Result := rTrue
   else
      Result := rFalse;
end;

procedure TGA1000S.Disp_GAAPOINT(IsExpectPromotion: Boolean=False; IsExpectMoveWork: Boolean=False);
var
  i: Integer;
begin
   InitGrid(advGAAPOINT);

   with AQuery do
   begin
      Close;
      SQL.Clear;
      SQL.Add('   SELECT  a.ID,                                    ');
      SQL.Add('           a.DTE,                                   '); //발령일
      SQL.Add('           a.EDTE,                                  '); //발령종료일
      SQL.Add('           a.CLS_CD,                                '); //발령구분
      SQL.Add('           b.CLS_NM,                                ');
      SQL.Add('           a.JOBTYPE_CD,                            '); //발령직종
      SQL.Add('           c.JOBTYPE_NM,                            ');
      SQL.Add('           a.POSRK_CD,                              '); //발령직급
      SQL.Add('           d.POSRK_NM,                              ');
      SQL.Add('           a.DUTY_CD,                               '); //발령직책
      SQL.Add('           e.DUTY_NM,                               ');
      SQL.Add('           a.PYSTEP,                                '); //호봉
      SQL.Add('           a.BLN_CD,                                '); //발령소속부서
      SQL.Add('           f.BLN_NM,                                ');
      SQL.Add('           a.WKAT_CD,                               '); //근무지명
      SQL.Add('           g.WKAT_NM,                               ');
      SQL.Add('           a.JOB_CD,                                '); // 직무
      SQL.Add('           h.JOB_NM,                                ');
      SQL.Add('           a.CTNT,                                  '); // 발령내역
      SQL.Add('           a.SEQ,                                   ');
      SQL.Add('           ''''  NAME                               ');
      SQL.Add('      FROM GAAPOINT a,                              ');
      SQL.Add('          (SELECT CCD, CODNAME CLS_NM               ');
      SQL.Add('             FROM CCCODEST                          ');
      SQL.Add('            WHERE CODEGUBN = ''010''                ');
      SQL.Add('              AND YN  = ''Y'') b,                   ');
      SQL.Add('          (SELECT CCD, CODNAME JOBTYPE_NM           ');
      SQL.Add('             FROM CCCODEST                          ');
      SQL.Add('            WHERE CODEGUBN = ''005''                ');
      SQL.Add('              AND YN = ''Y'') c,                    ');
      SQL.Add('          (SELECT CCD, CODNAME POSRK_NM             ');
      SQL.Add('             FROM CCCODEST                          ');
      SQL.Add('            WHERE CODEGUBN = ''007''                ');
      SQL.Add('              AND YN  = ''Y'') d,                   ');
      SQL.Add('          (SELECT CCD, CODNAME DUTY_NM              ');
      SQL.Add('             FROM CCCODEST                          ');
      SQL.Add('            WHERE CODEGUBN = ''008''                ');
      SQL.Add('              AND YN = ''Y'') e,                    ');
      SQL.Add('          (SELECT DEPT_CD CCD, DEPT_NM  BLN_NM      ');
      SQL.Add('             FROM CCDEPART                          ');
      SQL.Add('            WHERE GA_YN IS NOT NULL) f,             ');
      SQL.Add('          (SELECT DEPT_CD CCD, DEPT_NM WKAT_NM      ');
      SQL.Add('             FROM CCDEPART                          ');
      SQL.Add('            WHERE GA_YN IS NOT NULL) g,             ');
      SQL.Add('          (SELECT CCD, CODNAME JOB_NM               ');
      SQL.Add('             FROM CCCODEST                          ');
      SQL.Add('            WHERE CODEGUBN = ''009''                ');
      SQL.Add('              AND YN = ''Y'') h,                    ');
      SQL.Add('            GAINSAMT i                              ');
      SQL.Add('      WHERE i.ID = :ID                              ');
      SQL.Add('        AND i.ID = a.ID                             ');
      SQL.Add('        AND a.CLS_CD NOT IN (:Promotion, :MoveWork )'); //'16', '50')
      SQL.Add('        AND a.CLS_CD     *= b.CCD                   ');
      SQL.Add('        AND a.JOBTYPE_CD *= c.CCD                   ');
      SQL.Add('        AND a.POSRK_CD   *= d.CCD                   ');
      SQL.Add('        AND a.DUTY_CD    *= e.CCD                   ');
      SQL.Add('        AND a.BLN_CD     *= f.CCD                   ');
      SQL.Add('        AND a.WKAT_CD    *= g.CCD                   ');
      SQL.Add('        AND a.JOB_CD     *= h.CCD                   ');
      SQL.Add('      ORDER BY a.DTE DESC, a.SEQ DESC               ');

      Parameters.ParamByName('ID').Value        := Trim(dbed_ID.TEXT);
      Parameters.ParamByName('Promotion').Value := RtnSelection(IsExpectPromotion, '16', '');
      Parameters.ParamByName('MoveWork').Value  := RtnSelection(IsExpectMoveWork,  '50', '');

      Open;

      first;

      if AQuery.RecordCount > 0 then
         advGAAPOINT.RowCount := AQuery.RecordCount + 1;

      for i:=0 to AQuery.RecordCount-1 do
      begin
         advGAAPOINT.Cells[0, i+1] := StrToDateStr(Trim(AQuery.Fields[1].AsString));
         advGAAPOINT.Cells[1, i+1] := StrToDateStr(Trim(AQuery.Fields[2].AsString));
         advGAAPOINT.Cells[2, i+1] := AQuery.Fields[4].AsString;
         advGAAPOINT.Cells[3, i+1] := AQuery.Fields[6].AsString;
         advGAAPOINT.Cells[4, i+1] := AQuery.Fields[8].AsString;
         advGAAPOINT.Cells[5, i+1] := AQuery.Fields[10].AsString;
         advGAAPOINT.Cells[6, i+1] := AQuery.Fields[11].AsString;
         advGAAPOINT.Cells[7, i+1] := AQuery.Fields[13].AsString;
         advGAAPOINT.Cells[8, i+1] := AQuery.Fields[15].AsString;
         advGAAPOINT.Cells[9, i+1] := AQuery.Fields[17].AsString;
         advGAAPOINT.Cells[10,i+1] := AQuery.Fields[18].AsString;
         advGAAPOINT.Cells[11,i+1] := IntToStr(AQuery.Fields[19].asInteger);
         advGAAPOINT.Cells[12,i+1] := AQuery.Fields[3].AsString;   //CLS_CD
         advGAAPOINT.Cells[13,i+1] := IntToStr(AQuery.Fields[19].asInteger);

         AQuery.Next;
      end;
   end;
end;

procedure TGA1000S.Disp_GASCHOLT;
var
  i: Integer;
begin
   InitGrid(advGASCHOLT);

   with AQuery do
   begin
      Close;
      SQL.Clear;
      SQL.Add('  SELECT      ID,                                      ');
      SQL.Add('              B.CODNAME,                               ');
      SQL.Add('              SCHOOL_NM_CD,                            ');
      SQL.Add('              SCHOLAR_SDTE,                            ');
      SQL.Add('              SCHOLAR_EDTE,                            ');
      SQL.Add('              C.CODNAME,                               ');
      SQL.Add('              D.CODNAME,                               ');
      SQL.Add('              DAY_NHT_CD,                              ');
      SQL.Add('              LECTURE_DUE_DTE,                         ');
      SQL.Add('              SCHOLAR_CLS_CD,                          ');
      SQL.Add('              SUBJECT_CD,                              ');
      SQL.Add('              MAJ2_CD                                  ');
      SQL.Add('  FROM GASCHOLT ,CCCODEST  B, CCCODEST C,CCCODEST D    ');
      SQL.Add('  where ID =''' + Trim(dbed_ID.TEXT) + '''             ');
      SQL.Add('  AND   SCHOLAR_CLS_CD =B.CCD                          ');
      SQL.Add('  AND   B.CODEGUBN = ''021''                           ');
      SQL.Add('  AND   SUBJECT_CD *=C.CCD                             ');
      SQL.Add('  AND   C.CODEGUBN = ''023''                           ');
      SQL.Add('  AND   MAJ2_CD *=D.CCD                                ');
      SQL.Add('  AND   D.CODEGUBN = ''023''                           ');
      SQL.Add('  order by  SCHOLAR_CLS_CD                             ');
      Open;

      first;

       if AQuery.RecordCount > 0 then
          advGASCHOLT.RowCount := AQuery.RecordCount + 1;

       for i:=0 to AQuery.RecordCount-1 do
       begin
          advGASCHOLT.Cells[0, i+1] := AQuery.Fields[1].AsString;
          advGASCHOLT.Cells[1, i+1] := AQuery.Fields[2].AsString;
          advGASCHOLT.Cells[2, i+1] := StrToDateStr(Trim(AQuery.Fields[3].AsString));
          advGASCHOLT.Cells[3, i+1] := StrToDateStr(Trim(AQuery.Fields[4].AsString));
          advGASCHOLT.Cells[4, i+1] := AQuery.Fields[5].AsString;
          advGASCHOLT.Cells[5, i+1] := AQuery.Fields[6].AsString;
          advGASCHOLT.Cells[6, i+1] := AQuery.Fields[7].AsString;
          advGASCHOLT.Cells[7, i+1] := AQuery.Fields[9].AsString;      // SCHOLAR_CLS_CD    11(12)
          advGASCHOLT.Cells[8, i+1] := AQuery.Fields[10].AsString;     // SUBJECT_CD
          advGASCHOLT.Cells[9, i+1] := AQuery.Fields[11].AsString;     // MAJ2_CD

          AQuery.Next;
       end;
   end;
end;

procedure TGA1000S.Disp_GAFAMLYT;
var
  i: Integer;
begin
   InitGrid(advGAFAMLYT);

   with AQuery do
   begin
      Close;
      SQL.Clear;
      SQL.Add('  SELECT ID,                                   ');
      SQL.Add('         FAMLY_NM,                             ');
      SQL.Add('         SSN,                                  ');
      SQL.Add('         C.CODNAME, JOB,                       ');
      SQL.Add('         B.CODNAME,                            ');
      SQL.Add('         FAMLY_CD,                             ');
      SQL.Add('         SCHOLAR_CD,                           ');
      SQL.Add('         C.SORT                                ');
      SQL.Add('    FROM GAFAMLYT ,CCCODEST  B, CCCODEST C     ');
      SQL.Add('   WHERE ID =''' + Trim(dbed_ID.TEXT) + '''    ');
      SQL.Add('     AND SCHOLAR_CD *=B.CCD                    ');
      SQL.Add('     AND B.CODEGUBN  = ''021''                 ');
      SQL.Add('     AND FAMLY_CD   *= C.CCD                   ');
      SQL.Add('     AND C.CODEGUBN  = ''012''                 ');
      SQL.Add('  ORDER BY  C.SORT,  FAMLY_CD,SSN              ');

      Open;

      First;

      if AQuery.RecordCount > 0 then
         advGAFAMLYT.RowCount := AQuery.RecordCount + 1;

      for i:=0 to AQuery.RecordCount-1 do
      begin
         advGAFAMLYT.Cells[0, i+1] := AQuery.Fields[1].AsString;                 // 7(8)
         advGAFAMLYT.Cells[1, i+1] := copy(AQuery.Fields[2].AsString,1,6) +'-'+copy(AQuery.Fields[2].AsString,7,7) ;
         advGAFAMLYT.Cells[2, i+1] := AQuery.Fields[3].AsString;
         advGAFAMLYT.Cells[3, i+1] := AQuery.Fields[4].AsString;
         advGAFAMLYT.Cells[4, i+1] := AQuery.Fields[5].AsString;     // FAMLY_CD
         advGAFAMLYT.Cells[5, i+1] := AQuery.Fields[6].AsString;     // SCHOLAR_CD
         advGAFAMLYT.Cells[6, i+1] := AQuery.Fields[7].AsString;     // SORT

         AQuery.Next;
      end;
   end;
end;

procedure TGA1000S.Disp_GAQULICT;
var
  i: Integer;
begin
   InitGrid(advGAQULICT);

   with AQuery do
   begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT ID,                              ');
      SQL.Add('      C.CODNAME,                        ');
      SQL.Add('      LIC_ACQ_DTE,                      ');
      SQL.Add('      LIC_NO,                           ');
      SQL.Add('      ORGN_NM,                          ');
      SQL.Add('      EDIT_DTE,                         ');
      SQL.Add('      EDIT_ID,                          ');
      SQL.Add('      LIC_CD                            ');
      SQL.Add('FROM GAQULICT A  ,CCCODEST  C           ');
      SQL.Add('where ID =''' + Trim(dbed_ID.TEXT) + '''');
      SQL.Add('AND    LIC_CD *=C.CCD                   ');
      SQL.Add('AND   C.CODEGUBN = ''024''              ');
      SQL.Add('order by  A.LIC_ACQ_DTE                 ');
      Open;

      first;

      if AQuery.RecordCount > 0 then
         advGAQULICT.RowCount := AQuery.RecordCount + 1;

      for i:=0 to AQuery.RecordCount-1 do
      begin
         advGAQULICT.Cells[0, i+1] := AQuery.Fields[1].AsString;
         advGAQULICT.Cells[1, i+1] := StrToDateStr(Trim(AQuery.Fields[2].AsString));
         advGAQULICT.Cells[2, i+1] := AQuery.Fields[3].AsString;
         advGAQULICT.Cells[3, i+1] := AQuery.Fields[4].AsString;
         advGAQULICT.Cells[4, i+1] := AQuery.Fields[7].AsString;           // LIC_CD  5(6)

         AQuery.Next;
      end;
   end;
end;

procedure TGA1000S.Disp_GAWOIWKT;
var
  i: Integer;
begin
   InitGrid(advGAWOIWKT);

   with AQuery do
   begin
      Close;
      SQL.Clear;
      SQl.Add('SELECT ID,                              ');
      SQl.Add('       CRR_SDTE,                        ');
      SQl.Add('       CRR_EDTE,                        ');
      SQl.Add('       WKAT_NM,                         ');
      SQl.Add('       JOB,                             ');
      SQl.Add('       CONV_RAT,                        ');
      SQl.Add('       SEQ                              ');
      SQl.Add('FROM GAWOIWKT                           ');
      SQl.Add('where ID =''' + Trim(dbed_ID.TEXT) + '''');
      SQl.Add('order by  CRR_SDTE                      ');

      Open;

      first;
      if AQuery.RecordCount > 0 then
         advGAWOIWKT.RowCount := AQuery.RecordCount + 1;

      for i:=0 to aQuery.RecordCount-1 do
      begin
         advGAWOIWKT.Cells[0, i+1] := StrToDateStr(Trim(AQuery.Fields[1].AsString));
         advGAWOIWKT.Cells[1, i+1] := StrToDateStr(Trim(AQuery.Fields[2].AsString));
         advGAWOIWKT.Cells[2, i+1] := AQuery.Fields[3].AsString;
         advGAWOIWKT.Cells[3, i+1] := AQuery.Fields[4].AsString;
         advGAWOIWKT.Cells[4, i+1] := IntToStr(AQuery.Fields[5].AsInteger);
         advGAWOIWKT.Cells[5, i+1] := IntToStr(AQuery.Fields[6].AsInteger);

         AQuery.Next;
      end;
   end;

end;


procedure TGA1000S.Disp_GAAWARDT;
var
  i: Integer;
begin
   InitGrid(advGAAWARDT);

   with AQuery do
   begin
      Close;
      SQL.Clear;
      SQL.Add('  SELECT A.ID,                               ');
      SQL.Add('         A.GIV_DTE,                          ');
      SQL.Add('         B.CODNAME ,                         ');
      SQL.Add('         C.CODNAME ,                         ');
      SQL.Add('         A.ADDPTS,                           ');
      SQL.Add('         D.CODNAME ,                         ');
      SQL.Add('         E.CODNAME ,                         ');
      SQL.Add('         F.DEPT_NM ,                         ');
      SQL.Add('         A.REM,                              ');
      SQL.Add('         A.AWARD_CD,                         ');
      SQL.Add('         A.GIV_ORGN_CD,                      ');
      SQL.Add('         A.THN_JOBTYPE_CD,                   ');
      SQL.Add('         A.THN_POSRK_CD,                     ');
      SQL.Add('         A.THN_DEPT_CD                       ');
      SQL.Add('  FROM GAAWARDT A, CCCODEST  B, CCCODEST C,  ');
      SQL.Add('       CCCODEST  D, CCCODEST E ,CCDEPART F   ');
      SQL.Add('  where ID =''' + Trim(dbed_ID.TEXT) + '''   ');
      SQL.Add('    AND A.AWARD_CD *=B.CCD                   ');
      SQL.Add('    AND B.CODEGUBN = ''044''                 ');
      SQL.Add('    AND A.GIV_ORGN_CD *=C.CCD                ');
      SQL.Add('    AND C.CODEGUBN = ''032''                 ');
      SQL.Add('    AND A.THN_JOBTYPE_CD *=D.CCD             ');
      SQL.Add('    AND D.CODEGUBN = ''005''                 ');
      SQL.Add('    AND A.THN_POSRK_CD *=E.CCD               ');
      SQL.Add('    AND E.CODEGUBN = ''007''                 ');
      SQL.Add('    AND A.THN_DEPT_CD *=F.DEPT_CD            ');
      SQL.Add('  order by  A.GIV_DTE                        ');

      Open;

      first;
      if AQuery.RecordCount > 0 then
         advGAAWARDT.RowCount := AQuery.RecordCount + 1;

      for i:=0 to aQuery.RecordCount-1 do
      begin
         advGAAWARDT.Cells[0, i+1] := StrToDateStr(Trim(AQuery.Fields[1].AsString));
         advGAAWARDT.Cells[1, i+1] := AQuery.Fields[2].AsString;
         advGAAWARDT.Cells[2, i+1] := AQuery.Fields[3].AsString;
         advGAAWARDT.Cells[3, i+1] := AQuery.Fields[4].AsString;
         advGAAWARDT.Cells[4, i+1] := AQuery.Fields[5].AsString;
         advGAAWARDT.Cells[5, i+1] := AQuery.Fields[6].AsString;
         advGAAWARDT.Cells[6, i+1] := AQuery.Fields[7].AsString;
         advGAAWARDT.Cells[7, i+1] := AQuery.Fields[8].AsString;
         advGAAWARDT.Cells[8, i+1] := AQuery.Fields[9].AsString;     // AWARD_CD
         advGAAWARDT.Cells[9, i+1] := AQuery.Fields[10].AsString;    // GIV_ORGN_CD
         advGAAWARDT.Cells[10,i+1] := AQuery.Fields[11].AsString;    // THN_JOBTYPE_CD
         advGAAWARDT.Cells[11,i+1] := AQuery.Fields[12].AsString;    // THN_POSRK_Cd
         advGAAWARDT.Cells[12,i+1] := AQuery.Fields[13].AsString;    // THN_DEPT_CD   13(14)

         AQuery.Next;
      end;
   end;
end;

procedure TGA1000S.Disp_GACOMSATT;
var
  i: Integer;
begin
   InitGrid(advGACOMSATT);

   with AQuery do
   begin
      Close;
      SQL.Clear;

      SQL.Add(' SELECT A.COMM_CD,                                                    ');
      SQL.Add('        B.COMM_NM,                                                    ');
      SQL.Add('        D.CODNAME,                                                    ');
      SQL.Add('        A.TERM_SDTE,                                                  ');
      SQL.Add('        A.TERM_EDTE,                                                  ');
      SQL.Add('        A.B_REM                                                       ');
      SQL.Add('   FROM GACOMSATT A,                                                  ');
      SQL.Add('        CCDEPART C,                                                   ');
      SQL.Add('        (SELECT SUBSTRING(CODEGUBN,2,2)||CCD COMM_CD,CODNAME COMM_NM  ');
      SQL.Add('           FROM CCCODEST                                              ');
      SQL.Add('          WHERE CODEGUBN = ''030'' ) B,                               ');
      SQL.Add('        (SELECT CCD ,CODNAME                                          ');
      SQL.Add('           FROM CCCODEST                                              ');
      SQL.Add('          WHERE CODEGUBN = ''008'') D                                 ');
      SQL.Add('  WHERE A.COMM_CD *= B.COMM_CD                                        ');
      SQL.Add('    AND A.COMM_DEPT *= DEPT_CD                                        ');
      SQL.Add('    AND A.COMM_DUTYCD *= D.CCD                                        ');
      SQL.Add('    AND A.COMM_ID = :ID                                               ');
      SQL.Add(' ORDER BY A.COMM_CD,SEQ                                               ');

      Parameters.ParamByName('ID').Value := Trim(dbed_ID.TEXT);

      Open;

      first;

      if AQuery.RecordCount > 0 then
         advGACOMSATT.RowCount := AQuery.RecordCount + 1;

      for i:=0 to AQuery.RecordCount-1 do
      begin
         advGACOMSATT.Cells[0, i+1] := AQuery.Fields[0].AsString;
         advGACOMSATT.Cells[1, i+1] := AQuery.Fields[1].AsString;
         advGACOMSATT.Cells[2, i+1] := AQuery.Fields[2].AsString;
         advGACOMSATT.Cells[3, i+1] := StrToDateStr(Trim(AQuery.Fields[3].AsString));
         advGACOMSATT.Cells[4, i+1] := StrToDateStr(Trim(AQuery.Fields[4].AsString));
         advGACOMSATT.Cells[5, i+1] := AQuery.Fields[5].AsString;

         AQuery.Next;
      end;
   end;
end;

procedure TGA1000S.Disp_GAPUNSHT;
var
  i: Integer;
begin
   InitGrid(advGAPUNSHT);

   with AQuery do
   begin
      Close;
      SQL.Clear;
      SQL.Add('  SELECT A.ID,                                                            ');
      SQL.Add('         A.DTE,                                                           ');
      SQL.Add('         B.CODNAME ,                                                      ');
      SQL.Add('         A.EDTE,                                                          ');
      SQL.Add('         D.CODNAME ,                                                      ');
      SQL.Add('         E.CODNAME ,                                                      ');
      SQL.Add('         F.DEPT_NM ,                                                      ');
      SQL.Add('         A.CTNT,                                                          ');
      SQL.Add('         A.CD,                                                            ');
      SQL.Add('         A.JOBTYPE_CD,                                                    ');
      SQL.Add('         A.POSRK_CD,                                                      ');
      SQL.Add('         A.DEPT_CD                                                        ');
      SQL.Add('    FROM GAPUNSHT A, CCCODEST  B,CCCODEST  D, CCCODEST E ,  CCDEPART F    ');
      SQL.Add('   WHERE A.ID = ''' + Trim(dbed_ID.TEXT) + '''                            ');
      SQL.Add('     AND A.CD *=B.CCD                                                     ');
      SQL.Add('     AND B.CODEGUBN = ''033''                                             ');
      SQL.Add('     AND A.JOBTYPE_CD *=D.CCD                                             ');
      SQL.Add('     AND D.CODEGUBN = ''005''                                             ');
      SQL.Add('     AND A.POSRK_CD *=E.CCD                                               ');
      SQL.Add('     AND E.CODEGUBN = ''007''                                             ');
      SQL.Add('     AND A.DEPT_CD *=F.DEPT_CD                                            ');
      SQL.Add('  order by  A.DTE                                                         ');

      Open;

      first;

      if AQuery.RecordCount > 0 then
         advGAPUNSHT.RowCount := AQuery.RecordCount + 1;

      for i:=0 to AQuery.RecordCount-1 do
      begin
         advGAPUNSHT.Cells[0, i+1] := StrToDateStr(Trim(AQuery.Fields[1].AsString));
         advGAPUNSHT.Cells[1, i+1] := AQuery.Fields[2].AsString;
         advGAPUNSHT.Cells[2, i+1] := StrToDateStr(Trim(AQuery.Fields[3].AsString));
         advGAPUNSHT.Cells[3, i+1] := AQuery.Fields[4].AsString;
         advGAPUNSHT.Cells[4, i+1] := AQuery.Fields[5].AsString;
         advGAPUNSHT.Cells[5, i+1] := AQuery.Fields[6].AsString;
         advGAPUNSHT.Cells[6, i+1] := AQuery.Fields[7].AsString;
         advGAPUNSHT.Cells[7, i+1] := AQuery.Fields[8].AsString;  // CD               // 12(13)
         advGAPUNSHT.Cells[8, i+1] := AQuery.Fields[9].AsString;  // JOBTYPE_CD
         advGAPUNSHT.Cells[9, i+1] := AQuery.Fields[10].AsString; // POSRK_CD
         advGAPUNSHT.Cells[10,i+1] := AQuery.Fields[11].AsString; // DEPT_CD

         AQuery.Next;
      end;
   end;
end;

procedure TGA1000S.Disp_GATOURTT;
var
  i: Integer;
begin
   InitGrid(advGATOURTT);

   with AQuery do
   begin
      Close;
      SQL.Clear;

      SQL.Add('SELECT  A.ID,                                     ');
      SQL.Add('        A.CNTRYNM,                                ');
      SQL.Add('        A.APPR_SDTE,                              ');
      SQL.Add('        A.APPR_EDTE,                              ');
      SQL.Add('        B.CODNAME    PRPSENM,                     ');
      SQL.Add('        A.REGIONNM                                ');
      SQL.Add('  FROM  GATOURTT A,                               ');
      SQL.Add('        CCCODEST B                                ');
      SQL.Add(' WHERE A.ID       = ''' + Trim(dbed_ID.TEXT) + '''');
      SQL.Add('   AND B.CODEGUBN = ''047''                       ');
      SQL.Add('   AND A.PRPSE_CD *= B.CCD                        ');

      Open;

      first;

      if AQuery.RecordCount > 0 then
         advGATOURTT.RowCount := AQuery.RecordCount + 1;

      for i:=0 to AQuery.RecordCount-1 do
      begin
         advGATOURTT.Cells[0, i+1] := AQuery.Fields[1].AsString;
         advGATOURTT.Cells[1, i+1] := StrToDateStr(Trim(AQuery.Fields[2].AsString));
         advGATOURTT.Cells[2, i+1] := StrToDateStr(Trim(AQuery.Fields[3].AsString));
         advGATOURTT.Cells[3, i+1] := AQuery.Fields[4].AsString;
         advGATOURTT.Cells[4, i+1] := AQuery.Fields[5].AsString;

         AQuery.Next;
      end;
   end;
end;

procedure TGA1000S.Disp_GAINSURT;
var
  i: Integer;
begin
   InitGrid(advGAINSURT);

   with AQuery do
   begin
      Close;
      SQL.Clear;

      SQL.Add(' SELECT ID,                                ');
      SQL.Add('        INSURNO,                           ');
      SQL.Add('        AU_STM,                            ');
      SQL.Add('        AU_ETM,                            ');
      SQL.Add('        INSURAMT,                          ');
      SQL.Add('        ASSURAMT,                          ');
      SQL.Add('        INSURCO                            ');
      SQL.Add('   FROM GAINSURT                           ');
      SQL.Add('  WHERE ID = ''' + Trim(dbed_ID.TEXT) + '''');

      Open;

      first;

      if AQuery.RecordCount > 0 then
         advGAINSURT.RowCount := AQuery.RecordCount + 1;

      for i:=0 to AQuery.RecordCount-1 do
      begin
         advGAINSURT.Cells[0, i+1] := AQuery.Fields[1].AsString;
         advGAINSURT.Cells[1, i+1] := StrToDateStr(Trim(AQuery.Fields[2].AsString));
         advGAINSURT.Cells[2, i+1] := StrToDateStr(Trim(AQuery.Fields[3].AsString));
         advGAINSURT.Cells[3, i+1] := FormatFloat('#,##0', AQuery.Fields[4].AsInteger);
         advGAINSURT.Cells[4, i+1] := FormatFloat('#,##0', AQuery.Fields[5].AsInteger);
         advGAINSURT.Cells[5, i+1] := AQuery.Fields[6].AsString;

         AQuery.Next;
      end;
   end;
end;

function TGA1000S.IsValidGASCHOLT(advGrid: TAdvColumnGrid): Boolean;
begin
   Result := False;
   if (Trim(advGASCHOLT.Cells[0, advGASCHOLT.RowCount-1]) = '') then
   begin
      MessageDlg('학력구분을 입력하세요', mtInformation, [mbOK], 0);
      advGASCHOLT.Col := 0;
      exit;
   end;

   if (Trim(advGASCHOLT.Cells[1, advGASCHOLT.RowCount-1]) = '') then
   begin
      MessageDlg('학교명을 입력하세요', mtInformation, [mbOK], 0);
      advGASCHOLT.Col := 1;
      exit;
   end;

   if (Trim(advGASCHOLT.Cells[2, advGASCHOLT.RowCount-1]) = '') then
   begin
      MessageDlg('시작일을 입력하세요', mtInformation, [mbOK], 0);
      advGASCHOLT.Col := 2;
      exit;
   end;
   Result := True;

end;

function TGA1000S.IsValidGAFAMLYT(advGrid: TAdvColumnGrid): Boolean;
begin
// ID, SSN

   Result := False;
   if (Trim(advGAFAMLYT.Cells[0, advGAFAMLYT.RowCount-1]) = '') then
   begin
      MessageDlg('가족성명을 입력하세요', mtInformation, [mbOK], 0);
      advGAFAMLYT.Col := 0;
      exit;
   end;

   if (Trim(advGAFAMLYT.Cells[1, advGAFAMLYT.RowCount-1]) = '') then
   begin
      MessageDlg('주민등록번호를 입력하세요', mtInformation, [mbOK], 0);
      advGAFAMLYT.Col := 1;
      exit;
   end;

   if (Trim(advGAFAMLYT.Cells[2, advGAFAMLYT.RowCount-1]) = '') then
   begin
      MessageDlg('가족관계를 입력하세요', mtInformation, [mbOK], 0);
      advGAFAMLYT.Col := 2;
      exit;
   end;
   Result := True;
end;

function TGA1000S.IsValidGAQULICT(advGrid: TAdvColumnGrid): Boolean;
begin
// ID, LIC_CD
   Result := False;
   if (Trim(advGAQULICT.Cells[0, advGAQULICT.RowCount-1]) = '') then
   begin
      MessageDlg('자격면허명을 입력하세요', mtInformation, [mbOK], 0);
      advGAQULICT.Col := 0;
      exit;
   end;

   Result := True;
end;

function TGA1000S.IsValidGAWOIWKT(advGrid: TAdvColumnGrid): Boolean;
begin
   Result := False;
   if (Trim(advGAWOIWKT.Cells[0, advGAWOIWKT.RowCount-1]) = '') then
   begin
      MessageDlg('시작일자를 입력하세요', mtInformation, [mbOK], 0);
      advGAWOIWKT.Col := 0;
      exit;
   end;

   if (Trim(advGAWOIWKT.Cells[1, advGAWOIWKT.RowCount-1]) = '') then
   begin
      MessageDlg('종료일자를 입력하세요', mtInformation, [mbOK], 0);
      advGAWOIWKT.Col := 1;
      exit;
   end;

   if (Trim(advGAWOIWKT.Cells[2, advGAWOIWKT.RowCount-1]) = '') then
   begin
      MessageDlg('근무처명을 입력하세요', mtInformation, [mbOK], 0);
      advGAWOIWKT.Col := 2;
      exit;
   end;

   Result := True;
end;


function TGA1000S.IsValidGAAWARDT(advGrid: TAdvColumnGrid): Boolean;
begin
//ID, GIV_DTE(수여일자), AWARD_CD(상훈코드)

   Result := False;
   if (Trim(advGAAWARDT.Cells[0, advGAAWARDT.RowCount-1]) = '') then
   begin
      MessageDlg('수여일자를 입력하세요', mtInformation, [mbOK], 0);
      advGAAWARDT.Col := 0;
      exit;
   end;

   if (Trim(advGAAWARDT.Cells[1, advGAAWARDT.RowCount-1]) = '') then
   begin
      MessageDlg('상훈명을 입력하세요', mtInformation, [mbOK], 0);
      advGAAWARDT.Col := 1;
      exit;
   end;

   Result := True;
end;


function TGA1000S.IsValidGAPUNSHT(advGrid: TAdvColumnGrid): Boolean;
begin
 // ID, DTE, CD
   Result := False;
   if (Trim(advGAPUNSHT.Cells[0, advGAPUNSHT.RowCount-1]) = '') then
   begin
      MessageDlg('징계일자를 입력하세요', mtInformation, [mbOK], 0);
      advGAPUNSHT.Col := 0;
      exit;
   end;

   if (Trim(advGAPUNSHT.Cells[1, advGAPUNSHT.RowCount-1]) = '') then
   begin
      MessageDlg('징계구분을 입력하세요', mtInformation, [mbOK], 0);
      advGAPUNSHT.Col := 1;
      exit;
   end;

   Result := True;
end;

function TGA1000S.IsValidGAINSURT(advGrid: TAdvColumnGrid):  Boolean;
begin
end;

procedure TGA1000S.SaveGASCHOLT;
begin
   if (advGASCHOLT.RowCount <= 1) then exit;
   if not IsValidGASCHOLT(advGASCHOLT) then exit;

   advGASCHOLT.Cells[10,advGASCHOLT.Row] := RepStr(advGASCHOLT.Cells[2,advGASCHOLT.Row], '-', '');
   advGASCHOLT.Cells[11,advGASCHOLT.Row] := RepStr(advGASCHOLT.Cells[3,advGASCHOLT.Row], '-', '');

   With AQuery Do
   begin
      Close;
      sqL.Clear;
      SqL.Add('IF NOT EXISTS  (                                                                ');
      sqL.Add('   SELECT  SCHOLAR_CLS_CD                                                       ');
      sqL.Add('   FROM GASCHOLT                                                                ');
      sqL.Add('   WHERE ID = ''' + Trim(dbed_ID.TEXT) + '''                                    ');
      sqL.Add('   AND   SCHOLAR_CLS_CD =''' + advGASCHOLT.Cells[7,advGASCHOLT.Row]  + '''      ');
      sqL.Add('   AND   SCHOLAR_SDTE   =''' + advGASCHOLT.Cells[10,advGASCHOLT.Row] + '''  )   ');
      sqL.Add('Begin                                                                           ');
      sqL.Add('INSERT INTO GASCHOLT (ID,                                                       ');
      sqL.Add('                      SCHOLAR_CLS_CD,                                           ');
      sqL.Add('                      SCHOLAR_SDTE,                                             ');
      sqL.Add('                      SCHOLAR_EDTE,                                             ');
      sqL.Add('                      SCHOOL_NM_CD,                                             ');
      sqL.Add('                      SUBJECT_CD,                                               ');
      sqL.Add('                      MAJ2_CD,                                                  ');
      sqL.Add('                      DAY_NHT_CD,                                               ');
      sqL.Add('                      EDIT_ID ,EDIT_DTE )                                       ');
      sqL.Add('    VALUES (  ''' + Trim(dbed_ID.TEXT) + '''  ,                                 ');
      sqL.Add('              ''' + advGASCHOLT.Cells[7,advGASCHOLT.Row]  + ''' ,               ');
      sqL.Add('              ''' + advGASCHOLT.Cells[10,advGASCHOLT.Row] + ''' ,               ');
      sqL.Add('              ''' + advGASCHOLT.Cells[11,advGASCHOLT.Row] + ''' ,               ');
      sqL.Add('              ''' + advGASCHOLT.Cells[1,advGASCHOLT.Row]  + ''' ,               ');
      sqL.Add('              ''' + advGASCHOLT.Cells[8,advGASCHOLT.Row]  + ''' ,               ');
      sqL.Add('              ''' + advGASCHOLT.Cells[9,advGASCHOLT.Row]  + ''' ,               ');
      sqL.Add('              ''' + advGASCHOLT.Cells[6,advGASCHOLT.Row]  + ''' ,               ');
      sqL.Add('              :v_EDIT_ID, :v_EDIT_DTE                           )               ');
      sqL.Add('    RETURN                                                                      ');
      sqL.Add(' End                                                                            ');
      sqL.Add(' ELSE BEGIN                                                                     ');
      sqL.Add('  UPDATE  GASCHOLT                                                              ');
      sqL.Add('  SET     SCHOOL_NM_CD = ''' + advGASCHOLT.Cells[1,advGASCHOLT.Row]  + ''',     ');
      sqL.Add('          SCHOLAR_EDTE = ''' + advGASCHOLT.Cells[11,advGASCHOLT.Row] + ''',     ');
      sqL.Add('          SUBJECT_CD   = ''' + advGASCHOLT.Cells[8,advGASCHOLT.Row]  + ''',     ');
      sqL.Add('          MAJ2_CD      = ''' + advGASCHOLT.Cells[9,advGASCHOLT.Row]  + ''',     ');
      sqL.Add('          EDIT_ID=:v_EDIT_ID1, EDIT_DTE=:v_EDIT_DTE1                            ');
      sqL.Add('   WHERE ID = ''' + Trim(dbed_ID.TEXT) + '''                                    ');
      sqL.Add('   AND   SCHOLAR_CLS_CD =''' + advGASCHOLT.Cells[7,advGASCHOLT.Row]  + '''      ');
      sqL.Add('   AND   SCHOLAR_SDTE   =''' + advGASCHOLT.Cells[10,advGASCHOLT.Row] + '''      ');
      sqL.Add('  RETURN                                                                        ');
      sqL.Add('End                                                                             ');

      Parameters.ParamByName('v_EDIT_ID').Value    := s_UserId;
      Parameters.ParamByName('v_EDIT_DTE').Value   := GetSysTime;
      Parameters.ParamByName('v_EDIT_ID1').Value   := s_UserId;
      Parameters.ParamByName('v_EDIT_DTE1').Value  := GetSysTime;
      ExecSQL;
   end;

   Disp_GASCHOLT;
end;

procedure TGA1000S.SaveGAFAMLYT;
begin
   if (advGAFAMLYT.RowCount <= 1) then exit;
   if not IsValidGAFAMLYT(advGAFAMLYT) then exit;

   advGAFAMLYT.Cells[7,advGAFAMLYT.Row] := RepStr(advGAFAMLYT.Cells[1,advGAFAMLYT.Row], '-', '');

   With AQuery do
   begin
      Close;
      sqL.Clear;
      SqL.Add('  IF NOT EXISTS  (                                                                ');
      sqL.Add('     SELECT  FAMLY_NM                                                             ');
      sqL.Add('     FROM GAFAMLYT                                                                ');
      sqL.Add('     WHERE ID         = ''' + Trim(dbed_ID.TEXT) + '''                            ');
      sqL.Add('     AND  SSN          =''' +advGAFAMLYT.Cells[7,advGAFAMLYT.Row] + '''   )       ');
      sqL.Add('  Begin                                                                           ');
      sqL.Add('  INSERT INTO GAFAMLYT (ID,                                                       ');
      sqL.Add('                        FAMLY_NM,                                                 ');
      sqL.Add('                        SSN,                                                      ');
      sqL.Add('                        FAMLY_CD,                                                 ');
      sqL.Add('                        SCHOLAR_CD,                                               ');
      sqL.Add('                        JOB,                                                      ');
      sqL.Add('                        EDIT_ID ,EDIT_DTE )                                       ');
      sqL.Add('      VALUES (  ''' + Trim(dbed_ID.TEXT) + '''  ,                                 ');
      sqL.Add('                ''' + advGAFAMLYT.Cells[0,advGAFAMLYT.Row] + '''  ,               ');
      sqL.Add('                ''' + advGAFAMLYT.Cells[7,advGAFAMLYT.Row] + '''  ,               ');
      sqL.Add('                ''' + advGAFAMLYT.Cells[5,advGAFAMLYT.Row] + '''  ,               ');
      sqL.Add('                ''' + advGAFAMLYT.Cells[6,advGAFAMLYT.Row] + '''  ,               ');
      sqL.Add('                ''' + advGAFAMLYT.Cells[3,advGAFAMLYT.Row] + '''  ,               ');
      sqL.Add('                :v_EDIT_ID, :v_EDIT_DTE                           )               ');
      sqL.Add('      RETURN                                                                      ');
      sqL.Add('   End                                                                            ');
      sqL.Add('   ELSE BEGIN                                                                     ');
      sqL.Add('    UPDATE  GAFAMLYT                                                              ');
      sqL.Add('    SET     FAMLY_NM   = ''' + advGAFAMLYT.Cells[0,advGAFAMLYT.Row] + ''',        ');
      sqL.Add('            FAMLY_CD   = ''' + advGAFAMLYT.Cells[5,advGAFAMLYT.Row] + ''',        ');
      sqL.Add('            SCHOLAR_CD = ''' + advGAFAMLYT.Cells[6,advGAFAMLYT.Row] + '''  ,      ');
      sqL.Add('            JOB        = ''' + advGAFAMLYT.Cells[3,advGAFAMLYT.Row] + '''  ,      ');
      sqL.Add('            EDIT_ID=:v_EDIT_ID1, EDIT_DTE=:v_EDIT_DTE1                            ');
      sqL.Add('     WHERE ID = ''' + Trim(dbed_ID.TEXT) + '''                                    ');
      sqL.Add('     AND   SSN =''' +advGAFAMLYT.Cells[7,advGAFAMLYT.Row] + '''                   ');
      sqL.Add('    RETURN                                                                        ');
      sqL.Add('  End                                                                             ');

      Parameters.ParamByName('v_EDIT_ID').Value     := s_UserId;
      Parameters.ParamByName('v_EDIT_DTE').Value    := GetSysTime;
      Parameters.ParamByName('v_EDIT_ID1').Value    := s_UserId;
      Parameters.ParamByName('v_EDIT_DTE1').Value   := GetSysTime;
      ExecSQL;
   end;

   Disp_GAFAMLYT;
end;

procedure TGA1000S.SaveGAQULICT;
begin
   if (advGAQULICT.RowCount <= 1) then exit;
   if not IsValidGAQULICT(advGAQULICT) then exit;
   advGAQULICT.Cells[5,advGAQULICT.Row] := RepStr(advGAQULICT.Cells[1,advGAQULICT.Row], '-', '');

   With b_Query Do
   Begin
      Close;
      sqL.Clear;
      SqL.Add('  IF NOT EXISTS  (                                                                ');
      sqL.Add('     SELECT  LIC_CD                                                               ');
      sqL.Add('     FROM GAQULICT                                                                ');
      sqL.Add('     WHERE ID         = ''' + Trim(dbed_ID.TEXT) + '''                            ');
      sqL.Add('     AND   LIC_CD     = '''  + advGAQULICT.Cells[4,advGAQULICT.Row] + '''  )      ');
      sqL.Add('  Begin                                                                           ');
      sqL.Add('  INSERT INTO GAQULICT (ID,                                                       ');
      sqL.Add('                        LIC_CD,                                                   ');
      sqL.Add('                        LIC_ACQ_DTE,                                              ');
      sqL.Add('                        LIC_NO,                                                   ');
      sqL.Add('                        ORGN_NM,                                                  ');
      sqL.Add('                        EDIT_ID ,EDIT_DTE )                                       ');
      sqL.Add('      VALUES (  ''' + Trim(dbed_ID.TEXT) + '''  ,                                 ');
      sqL.Add('                ''' + advGAQULICT.Cells[4,advGAQULICT.Row] + '''  ,               ');
      sqL.Add('                ''' + advGAQULICT.Cells[5,advGAQULICT.Row] + '''  ,               ');
      sqL.Add('                ''' + advGAQULICT.Cells[2,advGAQULICT.Row] + '''  ,               ');
      sqL.Add('                ''' + advGAQULICT.Cells[3,advGAQULICT.Row] + '''  ,               ');
      sqL.Add('                :v_EDIT_ID, :v_EDIT_DTE                           )               ');
      sqL.Add('      RETURN                                                                      ');
      sqL.Add('   End                                                                            ');
      sqL.Add('   ELSE BEGIN                                                                     ');
      sqL.Add('    UPDATE  GAQULICT                                                              ');
      sqL.Add('    SET     LIC_ACQ_DTE   = ''' + advGAQULICT.Cells[5,advGAQULICT.Row] + ''',     ');
      sqL.Add('            LIC_NO        = ''' + advGAQULICT.Cells[2,advGAQULICT.Row] + '''  ,   ');
      sqL.Add('            ORGN_NM       = ''' + advGAQULICT.Cells[3,advGAQULICT.Row] + '''  ,   ');
      sqL.Add('            EDIT_ID=:v_EDIT_ID1, EDIT_DTE=:v_EDIT_DTE1                            ');
      sqL.Add('     WHERE ID    = ''' + Trim(dbed_ID.TEXT) + '''                                 ');
      sqL.Add('     AND   LIC_CD =''' + advGAQULICT.Cells[4,advGAQULICT.Row] + '''               ');
      sqL.Add('    RETURN                                                                        ');
      sqL.Add('  End                                                                             ');

      Parameters.ParamByName('v_EDIT_ID').Value   := s_UserId;
      Parameters.ParamByName('v_EDIT_DTE').Value  := GetSysTime;
      Parameters.ParamByName('v_EDIT_ID1').Value  := s_UserId;
      Parameters.ParamByName('v_EDIT_DTE1').Value := GetSysTime;
      ExecSQL;
   end;

   Disp_GAQULICT;
end;

procedure TGA1000S.SaveGAWOIWKT;
var
  iSeq: Integer;
begin
   if (advGAWOIWKT.RowCount <= 1) then exit;
   if not IsValidGAWOIWKT(advGAWOIWKT) then exit;

   if Trim(advGAWOIWKT.Cells[5,advGAWOIWKT.Row]) = '' then
      iSeq := GAWOIWKTSEQ_Return(Trim(dbed_ID.TEXT))
   else
      iSeq := StrToIntDef(Trim(advGAWOIWKT.Cells[5,advGAWOIWKT.Row]), 0);

   if iSeq = 0 then
   begin
      MessageDlg('저장중 오류가 발생했습니다(Error SEQ)', mtError, [mbOK], 0);
      exit;
   end;

   With AQuery do
   Begin
       Close;
       sqL.Clear;
       SqL.Add(' IF NOT EXISTS  (                                                                                         ');
       sqL.Add('    SELECT SEQ                                                                                            ');
       sqL.Add('      FROM GAWOIWKT                                                                                       ');
       sqL.Add('     WHERE ID  = ''' + Trim(dbed_ID.TEXT)                                                           + ''' ');
       sqL.Add('       AND SEQ = '   + IntToStr(iSeq)                                                               + ')  ');
       sqL.Add(' Begin                                                                                                    ');
       sqL.Add(' INSERT INTO GAWOIWKT (ID,                                                                                ');
       sqL.Add('                       SEQ,                                                                               ');
       sqL.Add('                       CRR_SDTE,                                                                          ');
       sqL.Add('                       CRR_EDTE,                                                                          ');
       sqL.Add('                       WKAT_NM,                                                                           ');
       sqL.Add('                       JOB,                                                                               ');
       sqL.Add('                       CONV_RAT,                                                                          ');
       sqL.Add('                       EDIT_ID,                                                                           ');
       sqL.Add('                       EDIT_DTE )                                                                         ');
       sqL.Add('     VALUES ( ''' + Trim(dbed_ID.TEXT)                                                             + ''', ');
       sqL.Add('                ' + IntToStr(iSeq)                                                                 + ',   ');
       sqL.Add('              ''' + RepStr(advGAWOIWKT.Cells[0,advGAWOIWKT.Row], '-', '')                          + ''', ');
       sqL.Add('              ''' + RepStr(advGAWOIWKT.Cells[1,advGAWOIWKT.Row], '-', '')                          + ''', ');
       sqL.Add('              ''' + advGAWOIWKT.Cells[2,advGAWOIWKT.Row]                                           + ''', ');
       sqL.Add('              ''' + advGAWOIWKT.Cells[3,advGAWOIWKT.Row]                                           + ''', ');
       sqL.Add('              '   + IntToStr(StrToIntDef(Trim(advGAWOIWKT.Cells[4,advGAWOIWKT.Row]),0))            + ',   ');
       sqL.Add('              ''' + s_UserId                                                                       + ''', ');
       sqL.Add('              ''' + GetSysTime                                                                     + ''') ');
       sqL.Add('     RETURN                                                                                               ');
       sqL.Add('  End                                                                                                     ');
       sqL.Add('  ELSE BEGIN                                                                                              ');
       sqL.Add('   UPDATE  GAWOIWKT                                                                                       ');
       sqL.Add('   SET     CRR_SDTE = ''' + RepStr(advGAWOIWKT.Cells[0,advGAWOIWKT.Row], '-', '')                  + ''', ');
       sqL.Add('           CRR_EDTE = ''' + RepStr(advGAWOIWKT.Cells[1,advGAWOIWKT.Row], '-', '')                  + ''', ');
       sqL.Add('           WKAT_NM  = ''' + advGAWOIWKT.Cells[2,advGAWOIWKT.Row]                                   + ''', ');
       sqL.Add('           JOB      = ''' + advGAWOIWKT.Cells[3,advGAWOIWKT.Row]                                   + ''', ');
       sqL.Add('           CONV_RAT = '   + IntToStr(StrToIntDef(Trim(advGAWOIWKT.Cells[4,advGAWOIWKT.Row]),0))    +   ', ');
       sqL.Add('           EDIT_ID  = ''' + s_UserId                                                               + ''', ');
       sqL.Add('           EDIT_DTE = ''' + GetSysTime                                                             + '''  ');
       sqL.Add('    WHERE ID  = '''       + Trim(dbed_ID.TEXT)                                                     + '''  ');
       sqL.Add('      AND SEQ =   '       + IntToStr(iSeq)                                                         + '    ');
       sqL.Add('  RETURN                                                                                                  ');
       sqL.Add(' End                                                                                                      ');

      ExecSQL;
    End;

   Disp_GAWOIWKT;
end;

procedure TGA1000S.SaveGAAWARDT;
begin
   if (advGAAWARDT.RowCount <= 1) then exit;
   if not IsValidGAAWARDT(advGAAWARDT) then exit;
   
   advGAAWARDT.Cells[13,advGAAWARDT.Row] := RepStr(advGAAWARDT.Cells[0,advGAAWARDT.Row], '-', '');

   With AQuery do
   Begin
       Close;
       sqL.Clear;
       SqL.Add(' IF NOT EXISTS  (                                                                ');
       sqL.Add('    SELECT  AWARD_CD                                                             ');
       sqL.Add('      FROM  GAAWARDT                                                             ');
       sqL.Add('     WHERE ID       = '''  + Trim(dbed_ID.TEXT) + '''                            ');
       sqL.Add('       AND  GIV_DTE = ''' + advGAAWARDT.Cells[13,advGAAWARDT.Row] + '''          ');
       sqL.Add('       AND   AWARD_CD =''' + advGAAWARDT.Cells[8,advGAAWARDT.Row] + '''    )     ');
       sqL.Add(' Begin                                                                           ');
       sqL.Add(' INSERT INTO GAAWARDT (ID,                                                       ');
       sqL.Add('                       GIV_DTE,                                                  ');
       sqL.Add('                       REM,                                                      ');
       sqL.Add('                       AWARD_CD,                                                 ');
       sqL.Add('                       GIV_ORGN_CD,                                              ');
       sqL.Add('                       THN_JOBTYPE_CD,                                           ');
       sqL.Add('                       THN_POSRK_CD,                                             ');
       sqL.Add('                       THN_DEPT_CD,                                              ');
       sqL.Add('                       ADDPTS,                                                   ');
       sqL.Add('                       EDIT_ID ,EDIT_DTE )                                       ');
       sqL.Add('     VALUES (  ''' + Trim(dbed_ID.TEXT) + '''  ,                                 ');
       sqL.Add('               ''' + advGAAWARDT.Cells[13,advGAAWARDT.Row] + '''  ,              ');
       sqL.Add('               ''' + advGAAWARDT.Cells[7,advGAAWARDT.Row]  + '''  ,              ');
       sqL.Add('               ''' + advGAAWARDT.Cells[8,advGAAWARDT.Row]  + '''  ,              ');
       sqL.Add('               ''' + advGAAWARDT.Cells[9,advGAAWARDT.Row]  + '''  ,              ');
       sqL.Add('               ''' + advGAAWARDT.Cells[10,advGAAWARDT.Row] + '''  ,              ');
       sqL.Add('               ''' + advGAAWARDT.Cells[11,advGAAWARDT.Row] + '''  ,              ');
       sqL.Add('               ''' + advGAAWARDT.Cells[12,advGAAWARDT.Row] + '''  ,              ');
       sqL.Add('               :v_CNT  ,                                                         ');
       sqL.Add('               :v_EDIT_ID, :v_EDIT_DTE                           )               ');
       sqL.Add('     RETURN                                                                      ');
       sqL.Add('  End                                                                            ');
       sqL.Add('  ELSE BEGIN                                                                     ');
       sqL.Add('   UPDATE  GAAWARDT                                                              ');
       sqL.Add('   SET     GIV_ORGN_CD    = ''' +advGAAWARDT.Cells[9,advGAAWARDT.Row] + ''',     ');
       sqL.Add('           REM            = ''' +advGAAWARDT.Cells[ 7,advGAAWARDT.Row] + ''',    ');
       sqL.Add('           THN_JOBTYPE_CD = ''' +advGAAWARDT.Cells[10,advGAAWARDT.Row] + ''',    ');
       sqL.Add('           THN_POSRK_CD   = ''' +advGAAWARDT.Cells[11,advGAAWARDT.Row] + '''  ,  ');
       sqL.Add('           THN_DEPT_CD    = ''' +advGAAWARDT.Cells[12,advGAAWARDT.Row] + '''  ,  ');
      // sqL.Add('           GIV_DTE        = ''' +advGAAWARDT.Cells[13,advGAAWARDT.Row] + '''  ,  ');
       sqL.Add('           ADDPTS    = :v_CNT1 ,                                                 ');
       sqL.Add('           EDIT_ID=:v_EDIT_ID1, EDIT_DTE=:v_EDIT_DTE1                            ');
       sqL.Add('    WHERE ID = ''' + Trim(dbed_ID.TEXT) + '''                                    ');
       sqL.Add('    AND   AWARD_CD =''' +advGAAWARDT.Cells[8,advGAAWARDT.Row] + '''              ');
       sqL.Add('    AND   GIV_DTE = ''' +advGAAWARDT.Cells[13,advGAAWARDT.Row] + '''             ');
       sqL.Add('  RETURN                                                                         ');
       sqL.Add(' End                                                                             ');

       Parameters.ParamByName('v_EDIT_ID').Value    := s_UserId;
       Parameters.ParamByName('v_EDIT_DTE').Value   := GetSysTime;
       Parameters.ParamByName('v_EDIT_ID1').Value   := s_UserId;
       Parameters.ParamByName('v_EDIT_DTE1').Value  := GetSysTime;

       if advGAAWARDT.Cells[3, advGAAWARDT.Row] = ''  then
          advGAAWARDT.Cells[3, advGAAWARDT.Row] := '0' ;
       Parameters.ParamByName('v_CNT').Value  := StrToFloat(advGAAWARDT.Cells[3, advGAAWARDT.Row]);
       Parameters.ParamByName('v_CNT1').Value := StrToFloat(advGAAWARDT.Cells[3, advGAAWARDT.Row]);

      ExecSQL;
    End;

   Disp_GAAWARDT;
end;

procedure TGA1000S.SaveGAPUNSHT;
begin
   if (advGAPUNSHT.RowCount <= 1) then exit;
   if not IsValidGAPUNSHT(advGAPUNSHT) then exit;
   advGAPUNSHT.Cells[11, advGAPUNSHT.Row] := RepStr(advGAPUNSHT.Cells[0,advGAPUNSHT.Row], '-', '');
   advGAPUNSHT.Cells[12, advGAPUNSHT.Row] := RepStr(advGAPUNSHT.Cells[2,advGAPUNSHT.Row], '-', '');

   With AdoQuery do
   begin
       Close;
       sqL.Clear;
       SqL.Add('  IF NOT EXISTS  (                                                                ');
       sqL.Add('     SELECT  CD                                                                   ');
       sqL.Add('     FROM GAPUNSHT                                                                ');
       sqL.Add('     WHERE ID       = ''' + Trim(dbed_ID.TEXT) + '''                              ');
       sqL.Add('     AND   CD ='''  + advGAPUNSHT.Cells[7,advGAPUNSHT.Row] + '''                  ');
       sqL.Add('     AND   DTE =''' + advGAPUNSHT.Cells[11,advGAPUNSHT.Row] + '''    )            ');
       sqL.Add('  Begin                                                                           ');
       sqL.Add('  INSERT INTO GAPUNSHT (ID,                                                       ');
       sqL.Add('                        DTE,                                                      ');
       sqL.Add('                        CTNT,                                                     ');
       sqL.Add('                        EDTE,                                                     ');
       sqL.Add('                        CD,                                                       ');
       sqL.Add('                        JOBTYPE_CD,                                               ');
       sqL.Add('                        POSRK_CD,                                                 ');
       sqL.Add('                        DEPT_CD,                                                  ');
       sqL.Add('                        EDIT_ID ,EDIT_DTE )                                       ');
       sqL.Add('      VALUES (  ''' + Trim(dbed_ID.TEXT) + '''  ,                                 ');
       sqL.Add('                ''' + advGAPUNSHT.Cells[11,advGAPUNSHT.Row] + '''  ,              ');
       sqL.Add('                ''' + advGAPUNSHT.Cells[6,advGAPUNSHT.Row]  + '''  ,              ');
       sqL.Add('                ''' + advGAPUNSHT.Cells[12,advGAPUNSHT.Row] + '''  ,              ');
       sqL.Add('                ''' + advGAPUNSHT.Cells[7,advGAPUNSHT.Row]  + '''  ,              ');
       sqL.Add('                ''' + advGAPUNSHT.Cells[8,advGAPUNSHT.Row]  + '''  ,              ');
       sqL.Add('                ''' + advGAPUNSHT.Cells[9,advGAPUNSHT.Row]  + '''  ,              ');
       sqL.Add('                ''' + advGAPUNSHT.Cells[10,advGAPUNSHT.Row] + '''  ,              ');
       sqL.Add('                :v_EDIT_ID, :v_EDIT_DTE                           )               ');
       sqL.Add('      RETURN                                                                      ');
       sqL.Add('   End                                                                            ');
       sqL.Add('   ELSE BEGIN                                                                     ');
       sqL.Add('    UPDATE  GAPUNSHT SET                                                          ');
       sqL.Add('            JOBTYPE_CD = ''' +advGAPUNSHT.Cells[8,advGAPUNSHT.Row] + ''',         ');
       sqL.Add('            POSRK_CD   = ''' +advGAPUNSHT.Cells[9,advGAPUNSHT.Row] + '''  ,       ');
       sqL.Add('            DEPT_CD    = ''' +advGAPUNSHT.Cells[10,advGAPUNSHT.Row] + ''' ,       ');
       sqL.Add('            EDTE       = ''' +advGAPUNSHT.Cells[12,advGAPUNSHT.Row] + ''' ,       ');
       sqL.Add('            EDIT_ID=:v_EDIT_ID1, EDIT_DTE=:v_EDIT_DTE1                            ');
       sqL.Add('     WHERE ID = ''' + Trim(dbed_ID.TEXT) + '''                                    ');
       sqL.Add('     AND   CD ='''  + advGAPUNSHT.Cells[7,advGAPUNSHT.Row] + '''                  ');
       sqL.Add('     AND   DTE =''' + advGAPUNSHT.Cells[11,advGAPUNSHT.Row] + '''                 ');
       sqL.Add('    RETURN                                                                        ');
       sqL.Add('  End                                                                             ');

       Parameters.ParamByName('v_EDIT_ID').Value   := s_UserId;
       Parameters.ParamByName('v_EDIT_DTE').Value  := GetSysTime;
       Parameters.ParamByName('v_EDIT_ID1').Value  := s_UserId;
       Parameters.ParamByName('v_EDIT_DTE1').Value := GetSysTime;

       ExecSQL;
   end;
   Disp_GAPUNSHT;
end;

procedure TGA1000S.SaveGAINSURT;
begin

   if (advGAINSURT.RowCount <= 1) then exit;
   if not IsValidGAINSURT(advGAINSURT) then exit;

   With AdoQuery do
   begin
       Close;
       sqL.Clear;
       SqL.Add('  IF NOT EXISTS  (                                                                         ');
       sqL.Add('     SELECT INSURNO                                                                        ');
       sqL.Add('       FROM GAINSURT                                                                       ');
       sqL.Add('      WHERE ID      = ''' + Trim(dbed_ID.TEXT) + '''                                       ');
       sqL.Add('        AND INSURNO = ''' + advGAINSURT.Cells[0, advGAINSURT.Row] + '''                    ');
       sqL.Add('        AND AU_STM  = ''' + RepStr(advGAINSURT.Cells[1, advGAINSURT.Row], '-', '') + ''' ) ');
       sqL.Add('  Begin                                                                                    ');
       sqL.Add('  INSERT INTO GAINSURT (ID,                                                                ');
       sqL.Add('                        INSURNO,                                                           ');
       sqL.Add('                        AU_STM,                                                            ');
       sqL.Add('                        AU_ETM,                                                            ');
       sqL.Add('                        INSURAMT,                                                          ');
       sqL.Add('                        ASSURAMT,                                                          ');
       sqL.Add('                        INSURCO,                                                           ');
       sqL.Add('                        EDIT_ID ,                                                          ');
       sqL.Add('                        EDIT_DTE )                                                         ');
       sqL.Add('      VALUES (  ''' + Trim(dbed_ID.TEXT) + '''  ,                                          ');
       sqL.Add('                ''' + advGAINSURT.Cells[0,advGAINSURT.Row]  + '''  ,                       ');
       sqL.Add('                ''' + RepStr(advGAINSURT.Cells[1,advGAINSURT.Row], '-', '')  + ''',        ');
       sqL.Add('                ''' + RepStr(advGAINSURT.Cells[2,advGAINSURT.Row], '-', '')  + ''',        ');
       sqL.Add('                '   + RepStr(advGAINSURT.Cells[3,advGAINSURT.Row], ',', '')  + ',          ');
       sqL.Add('                '   + RepStr(advGAINSURT.Cells[4,advGAINSURT.Row], ',', '')  + ',          ');
       sqL.Add('                ''' + advGAINSURT.Cells[5,advGAINSURT.Row]  + '''  ,                       ');
       sqL.Add('                ''' + s_UserId                                               + '''  ,      ');
       sqL.Add('                ''' + GetSysTime                                             + '''  )      ');
       sqL.Add('      RETURN                                                                               ');
       sqL.Add('   End                                                                                     ');
       sqL.Add('   ELSE BEGIN                                                                              ');
       sqL.Add('    UPDATE  GAINSURT SET                                                                   ');
       sqL.Add('            INSURNO    = ''' + advGAINSURT.Cells[0,advGAINSURT.Row] + ''',                 ');
       sqL.Add('            AU_STM     = ''' + RepStr(advGAINSURT.Cells[1,advGAINSURT.Row], '-', '') + ''',');
       sqL.Add('            AU_ETM     = ''' + RepStr(advGAINSURT.Cells[2,advGAINSURT.Row], '-', '') + ''',');
       sqL.Add('            INSURAMT   = '   + RepStr(advGAINSURT.Cells[3,advGAINSURT.Row], ',', '') + ',  ');
       sqL.Add('            ASSURAMT   = '   + RepStr(advGAINSURT.Cells[4,advGAINSURT.Row], ',', '') + ',  ');
       sqL.Add('            INSURCO    = ''' + advGAINSURT.Cells[5,advGAINSURT.Row] + ''' ,                ');
       sqL.Add('            EDIT_ID    = ''' + s_UserId                                              + ''',');
       sqL.Add('            EDIT_DTE   = ''' + GetSysTime                                            + ''' ');
       sqL.Add('     WHERE ID = '''      + Trim(dbed_ID.TEXT) + '''                                        ');
       sqL.Add('     AND   INSURNO ='''  + advGAINSURT.Cells[0,advGAINSURT.Row] + '''                      ');
       sqL.Add('     AND   AU_STM ='''   + RepStr(advGAINSURT.Cells[1,advGAINSURT.Row], '-','') + '''      ');
       sqL.Add('    RETURN                                                                                 ');
       sqL.Add('  End                                                                                      ');

       ExecSQL;
   end;
   Disp_GAINSURT;

end;

procedure TGA1000S.DeleteGAAPOINT;
var
   sA_ID,
   sA_DTE,
   sA_CLS_CD: String;
   iA_SEQ: integer;
   tmp_Date: TDate;
label
   NoPYSTEM;

begin
   if (Trim(dbed_ID.Text) = '') then
      Exit;

   if (advGAAPOINT.RowCount = 2) and (Trim(advGAAPOINT.Cells[0,1]) = '') then
   begin
      MessageDlg('삭제할 발령사항이 없습니다', mtWarning, [mbOk], 0);
      Exit;
   end;


   if (CDSetnm.Modified) or (CDSetnm.State in [dsEdit, dsInsert]) or
      (CDSet2.Modified) or (CDSet2.State in [dsEdit, dsInsert]) then
//      (CDSet7.Modified) or (CDSet7.State in [dsEdit, dsInsert]) or
//      (CDSet11.Modified) or (CDSet11.State in [dsEdit, dsInsert]) then
   begin
      MessageDlg('변경된 내용이 있습니다 ! 변경된 내용을 먼저 저장하세요...', mtWarning, [mbOk], 0);
      bbt_save.SetFocus;
      Exit;
   end;

   try
      Screen.Cursor := crDefault; //모래시계끝

      max_Date := '';

      if not (StrToIntDef(Trim(advGAAPOINT.Cells[12, advGAAPOINT.row]),0) in [37, 38, 81, 82, 83, 84, 85, 86, 87, 88, 89, 34]) then
         goto NoPYSTEM;


      if Trim(CDSetnm.FieldByName('PYSTEP_DTE').AsString) <> '' then   // 호봉승급 기준월
         max_Date := CDSetnm.FieldByName('PYSTEP_DTE').AsString + '01';

      if Trim(max_Date) <> '' then
         tmp_Date := StrToDate2(max_Date)
      else
         goto NoPYSTEM;

      case (StrToIntDef(Trim(advGAAPOINT.Cells[12, advGAAPOINT.row]),0))  of
         37: tmp_Date := IncMonth(tmp_Date, -19); // 견책
         38: tmp_Date := IncMonth(tmp_Date, -19); // 파면
         81: tmp_Date := IncMonth(tmp_Date, -25); // 감봉 1월
         82: tmp_Date := IncMonth(tmp_Date, -25); // 감봉 2월
         83: tmp_Date := IncMonth(tmp_Date, -25); // 감봉 3월
         84: tmp_Date := IncMonth(tmp_Date, -31); // 감봉 4월
         85: tmp_Date := IncMonth(tmp_Date, -31); // 감봉 5월
         86: tmp_Date := IncMonth(tmp_Date, -31); // 감봉 6월
         87: tmp_Date := IncMonth(tmp_Date, -31); // 정직 1월
         88: tmp_Date := IncMonth(tmp_Date, -31); // 정직 2월
         89: tmp_Date := IncMonth(tmp_Date, -31); // 정직 3월
         34: tmp_Date := IncMonth(tmp_Date, -16); // '대기'
      end;

      max_Date := FormatDateTime('yyyymm', tmp_Date);

      ////호봉승급기준월
      if (Trim(max_Date) <> '') and (max_Date <> CDSetnm.FieldByName('PYSTEP_DTE').AsString) then
      begin
         case MessageDlg('호봉승급기준월을 ' + Copy(GA1000S.max_Date, 1, 4) + '-' + Copy(GA1000S.max_Date, 5, 2) +
                         '으로 변경하시겠습니까 ?', mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
            mrNo: max_Date := '';
            mrCancel: Exit;
         end;
      end;

      NoPYSTEM:

      //발령사항을 assign
      sA_ID     := CDSetnm.FieldByName('ID').AsString;                     //개인번호
      sA_DTE    := RepStr(advGAAPOINT.Cells[0, advGAAPOINT.row], '-', ''); //발령일자
      sA_CLS_CD := Trim(advGAAPOINT.Cells[12, advGAAPOINT.row]);           //발령구분


      if MessageDlg('삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
         exit;

      iA_SEQ := StrToIntDef(Trim(advGAAPOINT.Cells[13, advGAAPOINT.row]), 0);

      aQuery.SQL.Clear;
      aQuery.SQL.Text := ' DELETE GAAPOINT                  '
                       + '  WHERE ID =  ''' + sA_ID + '''   '
                       + '    AND DTE = ''' + sA_DTE + '''  '
                       + '    AND SEQ =   ' + IntToStr(iA_SEQ);
      aQuery.ExecSQL;


      aQuery.SQL.Clear;
      aQuery.SQL.Text := 'EXEC PRC_GAAPOINT ''' + sA_ID + ''' ';
      aQuery.ExecSQL;


      if StrToIntDef(SA_CLS_CD, 0) in [28, 29, 30, 31, 32, 33, 61, 62] then
         Update_gbsalbct(sA_ID,'','','');

      if Trim(max_Date) <> '' then
      begin
         CDSetnm.Edit;
         CDSetnm.FieldByName('PYSTEP_DTE').AsString := max_Date;
         CDSetnm.Post;
      end;
      GAAPOINT3010_U1(sA_ID);

      MessageDlg('발령사항 삭제가 완료되었습니다.', mtWarning, [mbOk], 0);

      bbt_findClick(nil);

   finally
      Screen.Cursor := crDefault;
   end;

end;

procedure TGA1000S.DeleteGASCHOLT;
begin
   if MessageDlg(Format('%s(%s)을 삭제하시겠습니까?', [advGASCHOLT.Cells[1,advGASCHOLT.Row],
                                                       advGASCHOLT.Cells[0,advGASCHOLT.Row]]),
                  mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      exit;

   advGASCHOLT.Cells[10,advGASCHOLT.Row] := RepStr(advGASCHOLT.Cells[2,advGASCHOLT.Row], '-', '');
   advGASCHOLT.Cells[11,advGASCHOLT.Row] := RepStr(advGASCHOLT.Cells[3,advGASCHOLT.Row], '-', '');

   With AQuery Do
   begin
      sqL.Add(' DELETE FROM GASCHOLT                                                         ');
      sqL.Add('  WHERE ID = ''' + Trim(dbed_ID.TEXT) + '''                                   ');
      sqL.Add('    AND SCHOLAR_CLS_CD =''' + advGASCHOLT.Cells[7,advGASCHOLT.Row]  + '''       ');
      sqL.Add('    AND SCHOLAR_SDTE   =''' + advGASCHOLT.Cells[10,advGASCHOLT.Row] + '''      ');

      ExecSQL;
   end;

   Disp_GASCHOLT;

end;

procedure TGA1000S.DeleteGAFAMLYT;
begin
   if MessageDlg(Format('%s(%s)을 삭제하시겠습니까?', [advGAFAMLYT.Cells[0,advGASCHOLT.Row],
                                                       advGAFAMLYT.Cells[2,advGASCHOLT.Row]]),
                  mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      exit;


   advGAFAMLYT.Cells[7,advGAFAMLYT.Row] := RepStr(advGAFAMLYT.Cells[1,advGAFAMLYT.Row], '-', '');

   with AQuery do
   begin
      Close;
      sqL.Clear;
      sqL.Add(' DELETE FROM GAFAMLYT                                                  ');
      sqL.Add('  WHERE ID         = ''' + Trim(dbed_ID.TEXT) + '''                    ');
      sqL.Add('    AND FAMLY_CD   =''' +advGAFAMLYT.Cells[5,advGAFAMLYT.Row] + '''    ');
      sqL.Add('    AND SSN        =''' +advGAFAMLYT.Cells[7,advGAFAMLYT.Row] + '''    ');
      ExecSQL;
   end;

   Disp_GAFAMLYT;
end;

procedure TGA1000S.DeleteGAQULICT;
begin
   if MessageDlg(Format('%s을 삭제하시겠습니까?', [advGAQULICT.Cells[0,advGAQULICT.Row]]),
                  mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      exit;


   advGAQULICT.Cells[5, advGAQULICT.Row] := RepStr(advGAQULICT.Cells[1, advGAQULICT.Row], '-', '');
   with AQuery do
   begin
      Close;
      sqL.Clear;
      sqL.Add(' DELETE FROM GAQULICT                                              ');
      sqL.Add('  WHERE ID     = ''' + Trim(dbed_ID.TEXT) + '''                    ');
      sqL.Add('    AND LIC_CD = ''' + advGAQULICT.Cells[4, advGAQULICT.Row] + ''' ');
      ExecSQL;
   end;
   Disp_GAQULICT;
end;

procedure TGA1000S.DeleteGAWOIWKT;
begin
   if MessageDlg(Format('%s (%s - %s)을 삭제하시겠습니까?', [advGAWOIWKT.Cells[2,advGAWOIWKT.Row],
                                                             advGAWOIWKT.Cells[0,advGAWOIWKT.Row],
                                                             advGAWOIWKT.Cells[1,advGAWOIWKT.Row]]),
                  mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      exit;

   with AQuery do
   begin
      Close;
      sqL.Clear;
      sqL.Add(' DELETE FROM GAWOIWKT                                           ');
      sqL.Add('  WHERE ID  = ''' + Trim(dbed_ID.TEXT) + '''                    ');
      sqL.Add('    AND SEQ = ''' + advGAWOIWKT.Cells[5, advGAWOIWKT.Row] + ''' ');
      ExecSQL;
   end;
   Disp_GAWOIWKT;
end;

procedure TGA1000S.DeleteGAAWARDT;
begin
   if MessageDlg(Format('%s(%s)을 삭제하시겠습니까?', [advGAAWARDT.Cells[1,advGAAWARDT.Row],
                                                       advGAAWARDT.Cells[0,advGAAWARDT.Row]]),
                  mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      exit;

   advGAAWARDT.Cells[13, advGAAWARDT.Row] := RepStr(advGAAWARDT.Cells[0, advGAAWARDT.Row], '-', '');

   with AQuery do
   begin
      Close;
      sqL.Clear;
      sqL.Add(' DELETE FROM GAAWARDT                                                    ');
      sqL.Add('  WHERE ID = ''' + Trim(dbed_ID.TEXT) + '''                              ');
      sqL.Add('    AND AWARD_CD = ''' + advGAAWARDT.Cells[8, advGAAWARDT.Row] + '''     ');
      sqL.Add('    AND GIV_DTE  = ''' + advGAAWARDT.Cells[13, advGAAWARDT.Row] + '''    ');
      ExecSQL;
   End;

   Disp_GAAWARDT;
end;

procedure TGA1000S.DeleteGAPUNSHT;
begin
   if MessageDlg(Format('%s(%s)을 삭제하시겠습니까?', [advGAPUNSHT.Cells[1,advGAPUNSHT.Row],
                                                       advGAPUNSHT.Cells[0,advGAPUNSHT.Row]]),
                  mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      exit;

   advGAPUNSHT.Cells[11, advGAPUNSHT.Row] := RepStr(advGAPUNSHT.Cells[0, advGAPUNSHT.Row], '-', '');

   With AQuery Do
   begin
      Close;
      sqL.Clear;
      sqL.Add(' DELETE FROM GAPUNSHT                                             ');
      sqL.Add(' WHERE ID = '''  + Trim(dbed_ID.TEXT) + '''                       ');
      sqL.Add('   AND CD = '''  + advGAPUNSHT.Cells[7, advGAPUNSHT.Row] + '''    ');
      sqL.Add('   AND DTE = ''' + advGAPUNSHT.Cells[11, advGAPUNSHT.Row] + '''   ');
      ExecSQL;
   end;

   Disp_GAPUNSHT;
end;

procedure TGA1000S.DeleteGAINSURT;
begin
   if MessageDlg(Format('%s(%s) %s~%s을 삭제하시겠습니까?', [advGAINSURT.Cells[0,advGAINSURT.Row],
                                                             advGAINSURT.Cells[5,advGAINSURT.Row],
                                                             advGAINSURT.Cells[1,advGAINSURT.Row],
                                                             advGAINSURT.Cells[2,advGAINSURT.Row]]),
                  mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      exit;

   With AQuery Do
   begin
      Close;
      sqL.Clear;
      sqL.Add(' DELETE FROM GAINSURT                                                                 ');
      sqL.Add(' WHERE ID      = ''' + Trim(dbed_ID.TEXT) + '''                                       ');
      sqL.Add('   AND INSURNO = ''' + advGAINSURT.Cells[0, advGAINSURT.Row] + '''                    ');
      sqL.Add('   AND AU_STM  = ''' + RepStr(advGAINSURT.Cells[1, advGAINSURT.Row], '-', '') + '''   ');
      ExecSQL;
   end;

   Disp_GAINSURT;
end;

function TGA1000S.GetCDNMToCD(aCdNM, GUBN: String; var CD: String): Boolean;
var
  i: Integer;
begin
   Result := False;
   CD := '';
   if (aCdNM = '') or (GUBN = '') then exit;

   try
      With AQuery Do Begin
         Close;
         SQL.Clear;
         SQL.Add('SELECT CCD                           ');
         SQL.Add('  FROM CCCODEST                      ');
         SQL.Add(' WHERE CODNAME  = :CODNAME           ');
         SQL.Add('   AND CODEGUBN = :GUBN              ');

         Parameters.ParamByName('CODNAME').Value := aCdNM;
         Parameters.ParamByName('GUBN').Value    := GUBN;
         Open;

         if AQuery.RecordCount <= 0 then exit;

         First;
         for i:=0 to AQuery.RecordCount-1 do
         begin
            CD := FieldByName('CCD').AsString;
            Result := True;
         end;
      end;
   except
   end;
end;

function TGA1000S.GetDeptNMToCD(aDeptNm: String; var DeptCD: String): Boolean;
var
  i: Integer;
begin
   Result := False;
   DeptCD := '';
   if (aDeptNm = '') then exit;

   try
      With AQuery Do Begin
         Close;
         SQL.Clear;
         SQL.Add('  SELECT  DEPT_CD	,DEPT_NM              ');
         SQL.Add('    FROM CCDEPART                       ');
         SQL.Add('   WHERE GA_YN IS NOT NULL              ');
         SQL.Add('     AND DEPT_NM = :DEPT_NM             ');

         Parameters.ParamByName('DEPT_NM').Value := aDeptNm;
         Open;

         if AQuery.RecordCount <= 0 then exit;

         First;
         for i:=0 to AQuery.RecordCount-1 do
         begin
            DeptCD := FieldByName('DEPT_CD').AsString;
            Result := True;
         end;
      end;
   except
   end;
end;

function TGA1000S.StrToDateStr(aStr: String): String;
begin
   Result := '    -  -  ';
   if Trim(aStr) = '' then
      exit;
   Result := Copy(aStr, 1, 4) + '-' + Copy(aStr, 5, 2) + '-' + Copy(aStr, 7, 2);
end;

function TGA1000S.GetCDList(advGrid: TAdvColumnGrid; CDGUBN: String): Boolean;
var
  i: Integer;
begin
   Result := False;
   advGrid.ClearComboString;

   try
      with aQuery do
      begin
         Close;
         SqL.Clear;
         SqL.Text := ' SELECT CODNAME, CCD,ISNULL(SORT, 0) SORT   '
                   + '   FROM CCCODEST                             '
                   + '  WHERE CODEGUBN = :CDGUBN                   '
                   + '    AND   ISNULL(YN,''Y'') =''Y''            '
                   + ' ORDER BY SORT                               ';

         Parameters.ParamByName('CDGUBN').Value := CDGUBN;
         Open;

         if aQuery.RecordCount <= 0 then
            exit;

         Result := True;

         First;
         for i:=0 to aQuery.RecordCount-1 do
         begin
            advGrid.AddComboString(aQuery.Fields[0].AsString);
            Next;
         end;
   end
   except
   end;
end;


function TGA1000S.GetDeptList(advGrid: TAdvColumnGrid): Boolean;
var
  i: Integer;
begin
   Result := False;
   advGrid.ClearComboString;
   try
      with aQuery do
      begin
         Close;
         SqL.Clear;
         SqL.Text := ' SELECT DEPT_NM , DEPT_CD	     '
                   + '   FROM CCDEPART               '
                   + '  WHERE GA_YN IS NOT NULL      ' ;
         Open;

         if aQuery.RecordCount <= 0 then
            exit;

         Result := True;

         First;
         for i:=0 to aQuery.RecordCount-1 do
         begin
            advGrid.AddComboString(aQuery.Fields[0].AsString);
            Next;
         end;
   end
   except
   end;
end;

procedure TGA1000S.AppendInputControl(advGrid: TAdvColumnGrid; withNew: Boolean=True);
var
  i: Integer;
begin
   if withNew then
   begin
      advGrid.RowCount := advGrid.RowCount + 1;

      for i:=0 to advGrid.ColCount-1 do
         advGrid.Cells[i, advGrid.RowCount-1] := '';
   end;

   if advGrid.CanFocus then
      advGrid.SetFocus;

   advGrid.Col := 0;
   advGrid.Row := advGrid.RowCount-1;
end;


procedure TGA1000S.advGAAPOINTDblClickCell(Sender: TObject; ARow,
  ACol: Integer);
begin
   if (dbed_ID.Text = '') then
      Exit;

   if (advGAAPOINT.RowCount = 2) and (Trim(advGAAPOINT.Cells[0,1]) = '') then
   begin
      MessageDlg('수정할 발령사항이 없습니다.', mtWarning, [mbOk], 0);
      Exit;
   end;

   if (CDSetnm.Modified) or (CDSetnm.State in [dsEdit, dsInsert]) or
      (CDSet2.Modified) or (CDSet2.State in [dsEdit, dsInsert]) then
//      (CDSet7.Modified) or (CDSet7.State in [dsEdit, dsInsert]) or
//      (CDSet11.Modified) or (CDSet11.State in [dsEdit, dsInsert]) then
   begin
      ShowMessage('변경된 내용이 있습니다 ! 변경된 내용을 먼저 저장하세요...');
      if bbt_save.CanFocus then bbt_save.SetFocus;
      Exit;
   end;

   Disp_GA3010('update', ARow);
end;

procedure TGA1000S.Disp_GA3010(sState: String; aRow: Integer=0);
var
  iModalResult: Integer;
begin
   //화면을 활성화
   try
       Screen.Cursor := crHourGlass;
       GA3010S := TGA3010S.create(nil);
       GA3010S.State := sState;
       GA3010S.InitControl;
       GA3010S.ID  := Trim(sed_ID);
       GA3010S.NM  := Trim(dbed_NM.Text);

       if AnsiCompareText(sState, 'update') = 0 then
       begin
          GA3010S.DTE := RepStr(advGAAPOINT.Cells[0, aRow], '-', '');
          GA3010S.SEQ := Trim(advGAAPOINT.Cells[13, ARow]);
          GA3010S.DispGAAPOINT;
       end;
   finally
      Screen.Cursor := crDefault;
   end;

   try
      iModalResult := GA3010S.showModal;
   finally
      GA3010S.Free;
      Application.ProcessMessages;
   end;

   if iModalResult = mrOK then
   begin
      qry_find(sed_ID, nil);
      Disp_GAAPOINT(cbx_YN.Checked, cbx_YN2.Checked);
   end;
end;

procedure TGA1000S.CDSet2BeforePost(DataSet: TDataSet);
begin
   CDSet2.FieldByName('ID').Value := CDSetnm.FieldByName('ID').Value;
end;

procedure TGA1000S.CDSet2NewRecord(DataSet: TDataSet);
begin
   if Length(CDSetnm.FieldByName('ID').AsString) = 0 then
   begin
      ShowMessage('인사기본정보 사번이 입력이 안되어 있습니다 !');

      if (CDSet2.Modified) or (CDSet2.State in [dsEdit, dsInsert]) then
         CDSet2.CancelUpdates;

      Exit;
   end;
end;

procedure TGA1000S.Button24Click(Sender: TObject);
begin
   if (Trim(advGAINSURT.Cells[0, advGAINSURT.RowCount-1]) = '') or
      (Trim(advGAINSURT.Cells[1, advGAINSURT.RowCount-1]) = '') or
      (Trim(advGAINSURT.Cells[2, advGAINSURT.RowCount-1]) = '') or
      (Trim(advGAINSURT.Cells[3, advGAINSURT.RowCount-1]) = '') then
      AppendInputControl(advGAINSURT, False)
   else begin
      SaveGAINSURT;
      AppendInputControl(advGAINSURT);
   end;
end;

procedure TGA1000S.Button26Click(Sender: TObject);
begin
   SaveGAINSURT;
end;

procedure TGA1000S.Button25Click(Sender: TObject);
begin
   DeleteGAINSURT;
end;

procedure TGA1000S.advGAINSURTEditCellDone(Sender: TObject; ACol,
  ARow: Integer);
var
   tmpStr : string;
begin
   if (ACol in [3,4]) then
   begin
      advGAINSURT.Cells[ACol, ARow] := FormatFloat('#,##0', StrToIntDef(RepStr(advGAINSURT.Cells[ACol, ARow], ',', ''), 0));
   end;
end;

procedure TGA1000S.DispMaxIDInfo;
var
  i: Integer;
  sTmp: String;

const
   TIDLEN = 7;
begin
   InitGrid(AdvColumnGrid1);
   with ADOQuery1 do
   begin
      Close;
      SQL.Clear;
{
      SQL.Add(' SELECT b.CLS||b.YR||REPLICATE(''0'', b.SPC-LEN(RTRIM(b.SEQ)))||b.SEQ MAXID                                                    ');
      SQL.Add(' FROM(                                                                                                                         ');
      SQL.Add('     SELECT NULL CLS,                                                                                                          ');
      SQL.Add('                     CONVERT(VARCHAR(4), GETDATE(), 112) YR,                                                                   ');
      SQL.Add('                     CONVERT(VARCHAR(3), CONVERT(INTEGER, ISNULL(SUBSTRING(RTRIM(a.GID),5,LEN(RTRIM(a.GID))), ''0''))+1) SEQ,  ');
      SQL.Add('                     3 SPC                                                                                                     ');
      SQL.Add('               FROM(                                                                                                           ');
      SQL.Add('                    SELECT MAX(ID) GID                                                                                         ');
      SQL.Add('                      FROM GAINSAMT                                                                                            ');
      SQL.Add('                     WHERE SUBSTRING(ID,1,4) = CONVERT(VARCHAR(4), GETDATE(), 112)                                             ');
      SQL.Add('                    ) a                                                                                                        ');
      SQL.Add('              UNION                                                                                                            ');
      SQL.Add('              SELECT ''A'' CLS,                                                                                                ');
      SQL.Add('                     CONVERT(VARCHAR(4), GETDATE(), 112) YR,                                                                   ');
      SQL.Add('                     CONVERT(VARCHAR(2), CONVERT(INTEGER, ISNULL(SUBSTRING(RTRIM(a.GID),6,LEN(RTRIM(a.GID))), ''0''))+1) SEQ,  ');
      SQL.Add('                     2   SPC                                                                                                   ');
      SQL.Add('               FROM(                                                                                                           ');
      SQL.Add('                    SELECT MAX(ID) GID                                                                                         ');
      SQL.Add('                      FROM GAINSAMT                                                                                            ');
      SQL.Add('                     WHERE SUBSTRING(ID,1,4) = CONVERT(VARCHAR(4), GETDATE(), 112)                                             ');
      SQL.Add('                    ) a                                                                                                        ');
      SQL.Add('    ) b                                                                                                                        ');
}


      SQL.Add(' SELECT b.CLS||b.YR||REPLICATE(''0'', b.SPC-LEN(RTRIM(b.SEQ)))||b.SEQ MAXID                                                   ');
      SQL.Add(' FROM(                                                                                                                        ');
      SQL.Add('     SELECT NULL CLS,                                                                                                         ');
      SQL.Add('                     CONVERT(VARCHAR(4), GETDATE(), 112) YR,                                                                  ');
      SQL.Add('                     CONVERT(VARCHAR(3), CONVERT(INTEGER, ISNULL(SUBSTRING(RTRIM(a.GID),5,LEN(RTRIM(a.GID))), ''0''))+1) SEQ, ');
      SQL.Add('                     3 SPC                                                                                                    ');
      SQL.Add('               FROM(                                                                                                          ');
      SQL.Add('                    SELECT MAX(ID) GID                                                                                        ');
      SQL.Add('                      FROM GAINSAMT                                                                                           ');
      SQL.Add('                     WHERE SUBSTRING(ID,1,4) = CONVERT(VARCHAR(4), GETDATE(), 112)                                            ');
      SQL.Add('                    ) a                                                                                                       ');
      SQL.Add('              UNION                                                                                                           ');
      SQL.Add('              SELECT ''A'' CLS,                                                                                               ');
      SQL.Add('                     CONVERT(VARCHAR(4), GETDATE(), 112) YR,                                                                  ');
      SQL.Add('                     CONVERT(VARCHAR(2), CONVERT(INTEGER, ISNULL(SUBSTRING(RTRIM(a.GID),6,LEN(RTRIM(a.GID))), ''0''))+1) SEQ, ');
      SQL.Add('                     2   SPC                                                                                                  ');
      SQL.Add('               FROM(                                                                                                          ');
      SQL.Add('                    SELECT MAX(ID) GID                                                                                        ');
      SQL.Add('                      FROM GAINSAMT                                                                                           ');
      SQL.Add('                     WHERE SUBSTRING(ID,1,5) = ''A''||CONVERT(VARCHAR(4), GETDATE(), 112)                                     ');
      SQL.Add('                       AND LEN(ID) = 7                                                                                        ');
      SQL.Add('                    ) a                                                                                                       ');
      SQL.Add('                                                                                                                              ');
      SQL.Add('              UNION                                                                                                           ');
      SQL.Add('              SELECT ''B'' CLS,                                                                                               ');
      SQL.Add('                     CONVERT(VARCHAR(4), GETDATE(), 112) YR,                                                                  ');
      SQL.Add('                     CONVERT(VARCHAR(2), CONVERT(INTEGER, ISNULL(SUBSTRING(RTRIM(a.GID),6,LEN(RTRIM(a.GID))), ''0''))+1) SEQ, ');
      SQL.Add('                     2   SPC                                                                                                  ');
      SQL.Add('               FROM(                                                                                                          ');
      SQL.Add('                    SELECT MAX(ID) GID                                                                                        ');
      SQL.Add('                      FROM GAINSAMT                                                                                           ');
      SQL.Add('                     WHERE SUBSTRING(ID,1,5) = ''B''||CONVERT(VARCHAR(4), GETDATE(), 112)                                     ');
      SQL.Add('                       AND LEN(ID) = 7                                                                                        ');
      SQL.Add('                    ) a                                                                                                       ');
      SQL.Add('                                                                                                                              ');
      SQL.Add('    ) b                                                                                                                       ');

      Open;

      if RecordCount < 1 then
      begin
         AdvColumnGrid1.RowCount := 2;
         exit;
      end;

      AdvColumnGrid1.RowCount := RecordCount + 1;

      First;
      for i:=0 to RecordCount-1 do
      begin
         AdvColumnGrid1.Cells[0,i+1] := Trim(FieldByName('MAXID').AsString);
         if Length(Trim(FieldByName('MAXID').AsString)) > TIDLEN then
            AdvColumnGrid1.FontColors[0,i+1] := clRed
         else
            AdvColumnGrid1.FontColors[0,i+1] := clBlack;

         ADOQuery1.Next;
      end;
   end;
end;

procedure TGA1000S.SpeedButton3Click(Sender: TObject);
begin
   Panel20.Visible := False;
end;

procedure TGA1000S.AdvColumnGrid1DblClick(Sender: TObject);
begin
   if (AdvColumnGrid1.Row > 0) and (Trim(AdvColumnGrid1.Cells[0, AdvColumnGrid1.Row]) <> '') then
   begin
      if AdvColumnGrid1.FontColors[0, AdvColumnGrid1.Row] = clRed then exit;
      ed_ID.Text := AdvColumnGrid1.Cells[0, AdvColumnGrid1.Row];
      Panel20.Visible := False;
   end;

end;

procedure TGA1000S.bbChkIDClick(Sender: TObject);
begin
   DispMaxIDInfo;
   Panel20.Visible := True;
end;

end.


