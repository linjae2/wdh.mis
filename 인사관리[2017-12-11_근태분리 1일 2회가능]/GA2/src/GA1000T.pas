//------------------------------------------------------------------------------
// 프로그램명 : 인사기본정보관리(GA1000S)
// 서버명     :
// 개발일자   : 2004.03.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA1000T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Buttons, ExtCtrls, StdCtrls, ComCtrls, Mask, Grids, Menus, DBGrids, Spin,
  DBCtrls, DBTables, Db, DBClient, Provider, DBCGrids, DBGridEH, NumEdit, 
  OleCtrls, ADODB, Variants, AdvCombo, Lucombo, dblucomb, ColCombo;

type
  TGA1000S = class(TForm)
    pc_1: TPageControl;
    TabSheet8: TTabSheet;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    TabSheet3: TTabSheet;
    TabSheet4: TTabSheet;
    TabSheet5: TTabSheet;
    TabSheet6: TTabSheet;
    TabSheet7: TTabSheet;
    Panel1: TPanel;
    Btn101_D: TBitBtn;
    Btn103_I: TBitBtn;
    Btn103_D: TBitBtn;
    Btn105_D: TBitBtn;
    Btn106_D: TBitBtn;
    Btn107_D: TBitBtn;
    Btn101_I: TBitBtn;
    Btn105_I: TBitBtn;
    Btn106_I: TBitBtn;
    Btn107_I: TBitBtn;
    pn_1: TPanel;
    DBGrid10: TDBGrid;
    DBGrid11: TDBGrid;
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
    TabSheet0: TTabSheet;
    Btn3000: TBitBtn;
    bbt_del11: TBitBtn;
    Label1: TLabel;
    Label2: TLabel;
    Label49: TLabel;
    DSnm: TDataSource;
    dbed_HANMUN_NM: TDBEdit;
    dbed_ENG_NM: TDBEdit;
    dbed_SSN: TDBEdit;
    DS10: TDataSource;
    DBGrid3: TDBGrid;
    dbed_MIL_NO: TDBEdit;
    DS2: TDataSource;
    dblcbx_SRVCECLS_CD: TDBLookupComboBox;
    dblcbx_RK_CD: TDBLookupComboBox;
    dblcbx_MIL_CLS_CD: TDBLookupComboBox;
    dblcbx_MIL_OJT_CD: TDBLookupComboBox;
    dblcbx_MIL_NO_CD: TDBLookupComboBox;
    dblcbx_MILDIS_CLS_CD: TDBLookupComboBox;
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
    DS11: TDataSource;
    DS8: TDataSource;
    dbed_BOHUN_ORG: TDBEdit;
    dbed_PYSTEP_DTE: TDBEdit;
    dbed_PTM_WKTM: TDBEdit;
    DBGrid4: TDBGrid;
    dbed_BRTH: TDBEdit;
    dbed_1: TDBEdit;
    dbed_2: TDBEdit;
    DBGrid6: TDBGrid;
    dbed_ADDRZIP: TDBEdit;
    DBGrid2: TDBGrid;
    Btn102_I: TBitBtn;
    Btn102_D: TBitBtn;
    bbt_input: TBitBtn;
    bbt_find: TBitBtn;
    bbt_save: TBitBtn;
    bbt_close: TBitBtn;
    DBGrid7: TDBGrid;
    DS9: TDataSource;
    DSphoto: TDataSource;
    PHOTO: TDBImage;
    Label87: TLabel;
    dbed_BONKWAN: TDBEdit;
    lb_brth: TLabel;
    DBCheckBox4: TDBCheckBox;
    DS12: TDataSource;
    DBGrid1: TDBGrid;
    cbb_Licen: TComboBox;
    CheckBox1: TCheckBox;
    CheckBox2: TCheckBox;
    CheckBox3: TCheckBox;
    CheckBox4: TCheckBox;
    cbb_School: TComboBox;
    bbt_clear: TBitBtn;
    ed_dong: TEdit;
    bbt_zip: TBitBtn;
    Label55: TLabel;
    DBCBx_ABO: TDBComboBox;
    dbed_ID: TDBEdit;
    ed_ID: TEdit;
    bbt_update11: TBitBtn;
    dbed_NM: TDBEdit;
    cbx_YN: TCheckBox;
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
    CheckBox5: TCheckBox;
    DSgb: TDataSource;
    bbt_delete: TBitBtn;
    cbx_YN2: TCheckBox;
    DBGrid5: TDBGrid;
    DS91: TDataSource;
    dbed_JOBTYPE_ENM: TDBEdit;
    dbed_HOBBY: TDBEdit;
    GroupBox1: TGroupBox;
    Label62: TLabel;
    Label63: TLabel;
    Label64: TLabel;
    dbed_SOMEA: TDBEdit;
    dbed_GAUN: TDBEdit;
    dbed_GIJANG: TDBEdit;
    CDSetnm: TADOQuery;
    CDSetphoto: TADOQuery;
    CDSetphotoID: TStringField;
    CDSetphotoPHOTO: TBlobField;
    CDSetphotoEDIT_DTE: TStringField;
    CDSetphotoEDIT_ID: TStringField;
    CDSetgb: TADOQuery;
    CDSetgbUNFEE_DEDCD: TStringField;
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
    CDSet3: TADOQuery;
    CDSet4: TADOQuery;
    CDSet4FAMLY_NM: TStringField;
    CDSet4SSN: TStringField;
    CDSet4Lu_FAMLY_CD: TStringField;
    CDSet4BRTH: TStringField;
    CDSet4Lu_SCHOLAR_CD: TStringField;
    CDSet4ID: TStringField;
    CDSet4SCHOLAR_CD: TStringField;
    CDSet4Lu_JOB_CD: TStringField;
    CDSet4JOB_CD: TStringField;
    CDSet4FAMLY_CD: TStringField;
    CDSet4FSPRT_YN: TStringField;
    CDSet4MONY_DSC_YN: TStringField;
    CDSet4CRIPPLE_YN: TStringField;
    CDSet4OLD_SPRT_YN: TStringField;
    CDSet4INS_CRDNO: TStringField;
    CDSet4ORGN_CD: TStringField;
    CDSet5: TADOQuery;
    CDSet5LIC_ACQ_DTE: TStringField;
    CDSet5LIC_NO: TStringField;
    CDSet5Lu_ORGN_CD: TStringField;
    CDSet5ID: TStringField;
    CDSet5LIC_CD: TStringField;
    CDSet5ORGN_CD: TStringField;
    CDSet7: TADOQuery;
    CDSet7ID: TStringField;
    CDSet7CRR_SDTE: TStringField;
    CDSet7CRR_EDTE: TStringField;
    CDSet7WKAT_NM: TStringField;
    CDSet7JOB: TStringField;
    CDSet7CONV_RAT: TFloatField;
    CDSet7MON_CNT: TIntegerField;
    CDSet8: TADOQuery;
    CDSet8GIV_DTE: TStringField;
    CDSet8Lu_AWARD_CD: TStringField;
    CDSet8Lu_GIV_ORGN_CD: TStringField;
    CDSet8ADDPTS: TFloatField;
    CDSet8Lu_THN_POSRK_CD: TStringField;
    CDSet8Lu_THN_DEPT_CD: TStringField;
    CDSet8Lu_THN_JOBTYPE_CD: TStringField;
    CDSet8REM: TStringField;
    CDSet8ID: TStringField;
    CDSet8THN_JOBTYPE_CD: TStringField;
    CDSet8THN_DEPT_CD: TStringField;
    CDSet8THN_POSRK_CD: TStringField;
    CDSet8GIV_ORGN_CD: TStringField;
    CDSet8AWARD_CD: TStringField;
    CDSet9: TADOQuery;
    CDSet9DTE: TStringField;
    CDSet9Lu_CD: TStringField;
    CDSet9EDTE: TStringField;
    CDSet9Lu_DEPT_CD: TStringField;
    CDSet9Lu_POSRK_CD: TStringField;
    CDSet9CTNT: TStringField;
    CDSet9POSRK_CD: TStringField;
    CDSet9DEPT_CD: TStringField;
    CDSet9ID: TStringField;
    CDSet9CD: TStringField;
    CDSet10: TADOQuery;
    CDSet10COMM_CD: TStringField;
    CDSet10Lu_COMM_CD: TStringField;
    CDSet10COMM_TITL: TStringField;
    CDSet10TERM_SDTE: TStringField;
    CDSet10TERM_EDTE: TStringField;
    CDSet10REM: TStringField;
    CDSet10ID: TStringField;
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
    CDSet12: TADOQuery;
    CDSet4JOB: TStringField;
    CDSet5LIC_NM: TStringField;
    SelectQuery: TADOQuery;
    cbb_DUTY1: TComboBox;
    dbed_Lu_DUTY_CD1: TDBEdit;
    cbb_DUTY2: TComboBox;
    dbed_Lu_DUTY_CD2: TDBEdit;
    cbb_DUTY5: TComboBox;
    cbb_DUTY4: TComboBox;
    cbb_DUTY3: TComboBox;
    dbed_Lu_DUTY_CD3: TDBEdit;
    dbed_Lu_DUTY_CD4: TDBEdit;
    dbed_Lu_DUTY_CD5: TDBEdit;
    cbb_Dept2: TComboBox;
    cbb_Dept: TComboBox;
    dblcbx_ENTR_CLS_CD: TDBLookupComboBox;
    dblcbx_POSRK_CD: TDBLookupComboBox;
    dblcbx_JobType: TDBLookupComboBox;
    dblcbx_JOB_CD: TDBLookupComboBox;
    dblcbx_7: TDBLookupComboBox;
    dblcbx_8: TDBLookupComboBox;
    dblcbx_9: TDBLookupComboBox;
    DBLookupComboBox10: TDBLookupComboBox;
    DBLookupComboBox13: TDBLookupComboBox;
    DBLookupComboBox12: TDBLookupComboBox;
    DBLookupComboBox11: TDBLookupComboBox;
    ADOTable: TADOTable;
    CDSet3Field2: TStringField;
    CDSet3SCHOLAR_SDTE: TStringField;
    CDSet3SCHOLAR_EDTE: TStringField;
    CDSet3DAY_NHT_CD: TStringField;
    CDSet3SCHOOL_NM_CD: TStringField;
    CDSet3SUBJECT_CD: TStringField;
    CDSet3MAJ2_CD: TStringField;
    CDSet3SCHOLAR_CLS_CD: TStringField;
    CDSet3CODNAME: TStringField;
    CDSet3MAJ2_NM: TStringField;
    CDSet3SUBJECT_NM: TStringField;
    CDSetnmID: TStringField;
    CDSetnmNM: TStringField;
    CDSetnmENG_NM: TStringField;
    CDSetnmHANMUN_NM: TStringField;
    CDSetnmSSN: TStringField;
    CDSetnmBRTH: TStringField;
    CDSetnmBRTH_CLS: TStringField;
    CDSetnmSEX_CLS: TStringField;
    CDSetnmJOBTYPE_CD: TStringField;
    CDSetnmPOSRK_CD: TStringField;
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
    CDSetnmCOST_UNT_CD: TStringField;
    CDSetnmENTR_CLS_CD: TStringField;
    CDSetnmPYSTEP_DTE: TStringField;
    CDSetnmIN_DTE: TStringField;
    CDSetnmBLN_DTE: TStringField;
    CDSetnmPOSRK_DTE: TStringField;
    CDSetnmBOHUN_CD: TStringField;
    CDSetnmBOHUN_NO: TStringField;
    CDSetnmBOHUN_ORG: TStringField;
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
    CDSetnmHGHT: TFloatField;
    CDSetnmBWT: TFloatField;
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
    CDSetnmPTM_WKTM: TFloatField;
    CDSetnmLICNO: TStringField;
    CDSetnmREGIT_NO: TStringField;
    CDSetnmEMAIL_ADDR: TStringField;
    CDSetnmJOBTYPE_ENM: TStringField;
    CDSetnmGIJANG: TStringField;
    CDSetnmGUNBO: TFloatField;
    CDSetnmSOMEA: TStringField;
    CDSetnmGAUN: TStringField;
    CDSetnmPOS_SDTE1: TStringField;
    CDSetnmPOS_SDTE2: TStringField;
    CDSetnmPOS_SDTE3: TStringField;
    CDSetnmPOS_SDTE4: TStringField;
    CDSetnmPOS_SDTE5: TStringField;
    CDSetnmEDIT_DTE: TStringField;
    CDSetnmEDIT_ID: TStringField;
    CDSetnmGUN_BO: TStringField;
    dblcbx_DEPT: TDBEdit;
    dblcbx_COST_UNT_CD: TDBEdit;
    DBEdit1: TDBEdit;
    DBE_JOBTYPE: TDBEdit;
    DBE_POSRK_CD: TDBEdit;
    DBEdit4: TDBEdit;
    DBEdit5: TDBEdit;
    DBEdit6: TDBEdit;
    DBEdit7: TDBEdit;
    DBEdit8: TDBEdit;
    DBEdit9: TDBEdit;
    DBEdit2: TDBEdit;
    CDSet3ID: TStringField;
    CDSet3LECTURE_DUE_DTE: TBCDField;
    CDSet3EDIT_DTE: TStringField;
    CDSet3EDIT_ID: TStringField;
    CDSet5EDIT_DTE: TStringField;
    CDSet5EDIT_ID: TStringField;
    CDSet7SEQ: TBCDField;
    CDSet7EDIT_DTE: TStringField;
    CDSet7EDIT_ID: TStringField;
    procedure BitBtn1Click(Sender: TObject);
    procedure bbt_closeClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Btn102_IClick(Sender: TObject);
    procedure Btn103_IClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure bbt_inputClick(Sender: TObject);
    procedure Btn101_IClick(Sender: TObject);
    procedure Btn102_DClick(Sender: TObject);
    procedure Btn101_DClick(Sender: TObject);
    procedure Btn103_DClick(Sender: TObject);
    procedure CDSet5BeforePost(DataSet: TDataSet);
    procedure CDSet3BeforePost(DataSet: TDataSet);
    procedure CDSet4BeforePost(DataSet: TDataSet);
    procedure Btn105_IClick(Sender: TObject);
    procedure Btn105_DClick(Sender: TObject);
    procedure CDSet7BeforePost(DataSet: TDataSet);
    procedure CDSet2BeforePost(DataSet: TDataSet);
    procedure CDSet11BeforePost(DataSet: TDataSet);
    procedure bbt_del11Click(Sender: TObject);
    procedure CDSet8BeforePost(DataSet: TDataSet);
    procedure Btn106_IClick(Sender: TObject);
    procedure Btn106_DClick(Sender: TObject);
    procedure Btn107_DClick(Sender: TObject);
    procedure CDSet9BeforePost(DataSet: TDataSet);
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
    procedure CDSet2NewRecord(DataSet: TDataSet);
    procedure CDSet3NewRecord(DataSet: TDataSet);
    procedure CDSet4NewRecord(DataSet: TDataSet);
    procedure CDSet5NewRecord(DataSet: TDataSet);
    procedure CDSet7NewRecord(DataSet: TDataSet);
    procedure CDSet8NewRecord(DataSet: TDataSet);
    procedure CDSet9NewRecord(DataSet: TDataSet);
    procedure CDSet11NewRecord(DataSet: TDataSet);
    procedure EP3UpdateError(DataSet: TClientDataSet; E: EDatabaseError;
      UpdateKind: TUpdateKind; var Response: TResolverResponse);
    procedure ed_IDKeyPress(Sender: TObject; var Key: Char);
    procedure DBGrid4DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure FormKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CDSet2CalcFields(DataSet: TDataSet);
    procedure DBGrid2DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure DBGrid6DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure DBGrid10DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure DBGrid11DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure DBGrid3DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure DBGrid7DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure DBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbb_SchoolKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbb_LicenKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGrid4KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbb_DeptKeyPress(Sender: TObject; var Key: Char);
    procedure cbb_DeptExit(Sender: TObject);
    procedure cbb_Dept2Exit(Sender: TObject);
    procedure cbb_Dept2KeyPress(Sender: TObject; var Key: Char);
    procedure DBGrid2KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGrid6KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGrid10KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGrid11KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGrid3KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGrid7KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbt_clearClick(Sender: TObject);
    procedure DBGrid1ColExit(Sender: TObject);
    procedure DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure DBGrid4ColExit(Sender: TObject);
    procedure bbt_zipClick(Sender: TObject);
    procedure ed_dongKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CDSet5BeforeInsert(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure bbt_update11Click(Sender: TObject);
    procedure DBGrid7DblClick(Sender: TObject);
    procedure dbed_NMKeyPress(Sender: TObject; var Key: Char);
    procedure cbx_YNClick(Sender: TObject);
    procedure DBGrid4ColEnter(Sender: TObject);
    procedure DBGrid1ColEnter(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure cbx_YN2Click(Sender: TObject);
    procedure dbed_NMClick(Sender: TObject);
    procedure dbed_SSNExit(Sender: TObject);
    procedure dbed_1Exit(Sender: TObject);
    procedure dbed_BRTHExit(Sender: TObject);
    procedure CDSet91CalcFields(DataSet: TDataSet);
    procedure dbed_2Exit(Sender: TObject);
    procedure dbed_IN_DTEExit(Sender: TObject);
    procedure CDSet3SCHOLAR_CLS_CDChange(Sender: TField);
    procedure FormActivate(Sender: TObject);
    procedure cbb_DUTY1Change(Sender: TObject);
    procedure cbb_DUTY1Exit(Sender: TObject);
    procedure cbb_DUTY1KeyPress(Sender: TObject; var Key: Char);
    procedure DBLookupComboBox11Enter(Sender: TObject);
    procedure dbed_Lu_DUTY_CD1Enter(Sender: TObject);
    procedure TabSheet5Show(Sender: TObject);
    procedure pc_1Change(Sender: TObject);
    procedure DBGrid7KeyPress(Sender: TObject; var Key: Char);
    procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure DBGrid2KeyPress(Sender: TObject; var Key: Char);
    procedure DBGrid4KeyPress(Sender: TObject; var Key: Char);
    procedure DBGrid6KeyPress(Sender: TObject; var Key: Char);
    procedure DBGrid10KeyPress(Sender: TObject; var Key: Char);
    procedure DBGrid11KeyPress(Sender: TObject; var Key: Char);
    procedure DBGrid3KeyPress(Sender: TObject; var Key: Char);
    procedure Btn107_IClick(Sender: TObject);
    procedure CDSet7AfterInsert(DataSet: TDataSet);
  private
    st_DeptCd2 : TStringList;
    st_DUTYCd,st_DeptCd,st_SchoolCd,st_LicenCd : TStringList;
    procedure qry_find(sID : String;Sender :TObject);
    procedure qry_Clear;
    procedure CDSet2_Open_Procedure(sID : Variant); //// 병역
    procedure CDSet3_Open_Procedure(sID : Variant); ////학력
    procedure CDSet4_Open_Procedure(sID : Variant); ///가족
    procedure CDSet5_Open_Procedure(sID : Variant); ///자격면허
    procedure CDSet7_Open_Procedure(sID : Variant); ///  경력
    procedure CDSet8_Open_Procedure(sID : Variant); ///  상훈
    procedure CDSet9_Open_Procedure(sID : Variant); ///  징계
    procedure CDSet10_Open_Procedure(sID : Variant); ///위원회
    procedure CDSet11_Open_Procedure(sID : Variant); ///발령
    Function CDSetMaster_Insert_Procedure : integer;   ////인사기본자료 추가...
    Function CDSetMaster_Update_Procedure : integer;   ////인사기본자료 수정...
    Function CDSetMaster_Delete_Procedure(m_ID : Variant) : integer;
    { Private declarations }
  public
    Remove_Field : TField; {콤보박스의 내용을 지우기 위한 필드}
    sFlag : string ;
    max_Date : String;
    { Public declarations }
  end;

var
  GA1000S: TGA1000S;

  sInsert_chk : string;
  procedure PostKeyEx( hWindow: HWnd; key: Word; Const shift: TShiftState; Specialkey: Boolean );
  procedure SimulateKeystroke(VirtualKey: byte;  ScanCode: DWORD);
  procedure SimulateKeyDown(Key : byte);
  procedure SimulateKeyUp(Key : byte);


implementation

uses
    GA1001T,
    GA3010T,
    GA9810T,
    GADMCOT,
    //GALOGNT,
    mUtils
    //gaa_p_1000_c
    ;

{$R *.DFM}


procedure TGA1000S.FormShow(Sender: TObject);
begin
   chk_form := 'ok' ;

   st_DeptCd2 := TStringList.Create;

   if GADMCOS.CDSet_dept.Active = False then GADMCOS.CDSet_dept.Active := True;
   GADMCOS.CDSet_dept.First;
   With GADMCOS.CDSet_dept do
   begin
      While Not Eof do
      begin
         cbb_Dept2.Items.Add(FieldByName('CODNAME').AsString);
         st_DeptCd2.Add(FieldByName('CCD').AsString);
         Next;
      end;
   end;

   sysdelay(1);
   //직책을 ADD 아이템한다.

   ed_ID.SetFocus ;

   chk_form := '';

   Screen.Cursor := crdefault;
     //---------------------------------------------------------------------------
     // Description	: 직책을 공통테이블에서 조회한다.    008
     // Relational Table: CCCODEST
     //---------------------------------------------------------------------------
     if GADMCOS.CDSet008.Active = False then GADMCOS.CDSet008.Active := True;
     //---------------------------------------------------------------------------
     // Description	: 우편번호테이블을 조회한다.
     // Relational Table: GAZIPNOT
     //---------------------------------------------------------------------------
     if GADMCOS.CDSetZIP.Active = False then GADMCOS.CDSetZIP.Active := True;
     //---------------------------------------------------------------------------
     // Description	: 장애대상자등급을 공통코드테이블에서 조회한다.   043
     // Relational Table: CCCODEST
     //---------------------------------------------------------------------------
     if GADMCOS.CDSet043.Active = False then GADMCOS.CDSet043.Active := True;
     //---------------------------------------------------------------------------
     // Description	: 장애유형을 공통코드테이블에서 조회한다.   045
     // Relational Table: CCCODEST
     //---------------------------------------------------------------------------
     if GADMCOS.CDSet045.Active = False then GADMCOS.CDSet045.Active := True;
     //---------------------------------------------------------------------------
     // Description	: 전공학과을 공통코드테이블에서 조회한다.   023
     // Relational Table: CCCODEST
     //---------------------------------------------------------------------------
     if GADMCOS.CDSet023.Active = False then GADMCOS.CDSet023.Active := True;   //전공학과구분
     if GADMCOS.CDSet021.Active = False then GADMCOS.CDSet021.Active := True;   //학력구분
     if GADMCOS.CDSet034.Active = False then GADMCOS.CDSet034.Active := True;   // 자격면허
     if GADMCOS.CDSet027.Active = False then GADMCOS.CDSet027.Active := True;   // 종교
     if GADMCOS.CDSet028.Active = False then GADMCOS.CDSet028.Active := True;   // 취미
     if GADMCOS.CDSet042.Active = False then GADMCOS.CDSet042.Active := True;   // 보훈대상자등급
     if GADMCOS.CDSet012.Active = False then GADMCOS.CDSet012.Active := True;   // 가족관계
     if GADMCOS.CDSet040.Active = False then GADMCOS.CDSet040.Active := True;   // 원적
     if GADMCOS.CDSet001.Active = False then GADMCOS.CDSet001.Active := True;   // 학교
end;

procedure TGA1000S.FormCreate(Sender: TObject);
begin
  Screen.Cursor := crHourGlass ;//모래시계시작
  
  Top := 0;
  Left := 0;
  if (s_INSA_CLS = '2') then
  begin
    DBGrid1.Options  := DBGrid1.Options + [dgRowSelect];
    DBGrid2.Options  := DBGrid2.Options + [dgRowSelect];
    DBGrid3.Options  := DBGrid3.Options + [dgRowSelect];
    DBGrid4.Options  := DBGrid4.Options + [dgRowSelect];
    DBGrid6.Options  := DBGrid6.Options + [dgRowSelect];
    DBGrid10.Options := DBGrid10.Options + [dgRowSelect];
    DBGrid11.Options := DBGrid11.Options + [dgRowSelect];

    bbt_Save.Enabled := False;
    bbt_Update11.Enabled := False;

    bbt_clear.Left := 137;
    bbt_close.Left := 265;
    Screen.Cursor := crDefault ;//모래시계끝
  end;
end;

procedure TGA1000S.BitBtn1Click(Sender: TObject);
var
  i : integer ;
  tmp_Date : TDate;
  label NoPYSTEM;
begin
   if ( dbed_ID.Text = '' ) then
     Exit;

   if (CDSetnm.Modified) or ( CDSetnm.State in [dsEdit, dsInsert] ) or
     (CDSet2.Modified) or ( CDSet2.State in [dsEdit, dsInsert] ) or
     (CDSet3.Modified) or ( CDSet3.State in [dsEdit, dsInsert] ) or
     (CDSet4.Modified) or ( CDSet4.State in [dsEdit, dsInsert] ) or
     (CDSet5.Modified) or ( CDSet5.State in [dsEdit, dsInsert] ) or
     (CDSet7.Modified) or ( CDSet7.State in [dsEdit, dsInsert] ) or
     (CDSet8.Modified) or ( CDSet8.State in [dsEdit, dsInsert] ) or
     (CDSet9.Modified) or ( CDSet9.State in [dsEdit, dsInsert] ) or
     (CDSet11.Modified) or ( CDSet11.State in [dsEdit, dsInsert] ) then
   begin
      ShowMessage('변경된 내용이 있습니다 ! 변경된 내용을 먼저 저장하세요...');
      bbt_save.SetFocus;
      Exit;
   end;

   if CDSet11.RecordCount > 0 then
   begin
      GA1000S.CDSet11.First;
   end;

   //화면을 활성화
   sFlag := 'insert';

   try
     max_Date := '';

     with  CDSet11 do
     begin
          DisableControls;
          First;
          While not CDSet11.Eof do
          begin
               if max_Date < FieldByName('DTE').AsString then
                    max_Date := FieldByName('DTE').AsString;
               Next;
          end;
     end;
   finally
          CDSet11.EnableControls;
   end;

   GA3010S := TGA3010S.create(nil);
   try
     if GA3010S.showModal = mrOk then
     begin
     end;

   finally
      GA3010S.Free;
      //APPLICATION.ProcessMessages;
   end;

   sFlag := '';

end;

//종료버튼클릭시
procedure TGA1000S.bbt_closeClick(Sender: TObject);
begin
   GA1000S.Close;
end;

procedure TGA1000S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   st_SchoolCd.Destroy;
   st_LicenCd.Destroy;
   st_DeptCd.Destroy;
   st_DUTYCd.Destroy;
   GA1000S := nil;
   Action := caFree;
end;

procedure TGA1000S.Btn102_IClick(Sender: TObject);
begin
//Insert 혹은 Append를 사용하여 새로운 데이터를 추가한다.
//ApplyUpdates를 호출하기 전에는 DB에 반영되지 않는다.
   CDSet4.Append;
   DBGrid2.SetFocus;
   DBGrid2.SelectedIndex := 0;
end;

procedure TGA1000S.Btn103_IClick(Sender: TObject);
begin
//Insert 혹은 Append를 사용하여 새로운 데이터를 추가한다.
//ApplyUpdates를 호출하기 전에는 DB에 반영되지 않는다.
   CDSet5.Append;
   DBGrid4.SetFocus;
   DBGrid4.SelectedIndex := 0;
end;

procedure TGA1000S.bbt_findClick(Sender: TObject);
var
   sed_ID : String;
begin
   if dbed_ID.Visible then
   begin
      if Length(Trim(dbed_ID.Text)) = 0  then
      begin
         MessageDlg('개인번호를 입력하세요 !', mtWarning, [mbOk], 0);
         dbed_ID.SetFocus;
         Exit;
      end;

      if Length(Trim(dbed_ID.Text))  < 4  then
      begin
         MessageDlg('개인번호는 4자리 이상입니다 !', mtWarning, [mbOk], 0);
         dbed_ID.SelectAll;
         dbed_ID.SetFocus;
         Exit;
      end;

      sed_ID := Trim(dbed_ID.Text);
      ed_ID.Text := sed_ID;
      qry_find(sed_ID,Sender);
   end
   else
   begin
      if Length(Trim(ed_ID.Text)) = 0  then
      begin
         MessageDlg('개인번호를 입력하세요 !', mtWarning, [mbOk], 0);
         ed_ID.SetFocus;

         Exit;
      end;

      if Length(Trim(ed_ID.Text)) < 4  then
      begin
         MessageDlg('개인번호는 4자리 이상입니다 !', mtWarning, [mbOk], 0);
         ed_ID.SelectAll;
         ed_ID.SetFocus;

         Exit;
      end;

      if dbed_ID.Visible then
         sed_ID := dbed_ID.Text
      else
         sed_ID := ed_ID.Text;

      qry_find(sed_ID,Sender);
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
          pc_1Change(pc_1);
       end;
     end;
   end;
end;

procedure TGA1000S.CDSet2_Open_Procedure(sID : Variant);
begin
   //---------------------------------------------------------------------------
	 // Description	: 병역예비군민방위동원사항테이블을 조회한다.
   // Relational Table: GAMILSET
   // 파라미터의 대입 (병역사항)
   //---------------------------------------------------------------------------
    with CDSet2 do
    begin
      Active:= False;
      Parameters.ParamByName('ID_IN').Value := sID;
      Active:= True;
    end;
end;



procedure TGA1000S.CDSet3_Open_Procedure(sID : Variant);
begin
   //---------------------------------------------------------------------------
	 // Description	: 학력사항테이블을 조회한다.
   // Relational Table: GASCHOLT
   //파라미터의 대입 (학력사항)
   //---------------------------------------------------------------------------
    with CDSet3 do
    begin
      Active:= False;
      Parameters.ParamByName('ID_IN').Value := sID;
      Active:= True;
    end;
end;



procedure TGA1000S.CDSet4_Open_Procedure(sID : Variant);
begin
   //---------------------------------------------------------------------------
	 // Description	: 가족사항테이블을 조회한다.
   // Relational Table: GAFAMLYT
   //파라미터의 대입 (가족사항)
   //---------------------------------------------------------------------------
    with CDSet4 do
    begin
      Active:= False;
      Parameters.ParamByName('ID_IN').Value := sID;
      Active:= True;
    end;
end;


procedure TGA1000S.CDSet5_Open_Procedure(sID : Variant);
begin
   //---------------------------------------------------------------------------
	 // Description	: 자격및면허사항테이블을 조회한다.
   // Relational Table: GAQULICT
   //파라미터의 대입 (자격면허사항)
   //---------------------------------------------------------------------------
    with CDSet5 do
    begin
      Active:= False;
      Parameters.ParamByName('ID_IN').Value := sID;
      Active:= True;
    end;
end;


procedure TGA1000S.CDSet7_Open_Procedure(sID : Variant);
begin
   //---------------------------------------------------------------------------
	 // Description	: 본원외경력사항테이블을 조회한다.
   // Relational Table: GAWOIWKT
   //파라미터의 대입 (본원외경력사항)
   //---------------------------------------------------------------------------
    with CDSet7 do
    begin
      Active:= False;
      Parameters.ParamByName('ID_IN').Value := sID;
      Active:= True;
    end;
end;


procedure TGA1000S.CDSet8_Open_Procedure(sID : Variant);
begin
   //---------------------------------------------------------------------------
	 // Description	: 상훈사항테이블을 조회한다.
   // Relational Table: GAAWARDT
   //파라미터의 대입 (상훈사항)
   //---------------------------------------------------------------------------
    with CDSet8 do
    begin
      Active:= False;
      Parameters.ParamByName('ID_IN').Value := sID;
      Active:= True;
    end;
end;

procedure TGA1000S.CDSet9_Open_Procedure(sID : Variant);
begin
   //---------------------------------------------------------------------------
	 // Description	: 징계사항테이블을 조회한다.
   // Relational Table: GAPUNSHT
   //파라미터의 대입 (징계사항)
   //---------------------------------------------------------------------------
    with CDSet9 do
    begin
      Active:= False;
      Parameters.ParamByName('ID_IN').Value := sID;
      Active:= True;
    end;
end;

procedure TGA1000S.CDSet11_Open_Procedure(sID : Variant);
begin
   //---------------------------------------------------------------------------
	 // Description	: 발령사항테이블을 조회한다.
   // Relational Table: GAAPOINT
   //파라미터의 대입 (발령사항) //
   //---------------------------------------------------------------------------
    with CDSet11 do
    begin
          Active := False;
          if cbx_YN2.State  =  cbChecked  then
               Filter   := 'CLS_CD = ''51'''
          else  if cbx_YN.State  =  cbChecked  then
               Filter   := 'CLS_CD = ''16'''
          else
               Filter   := '';
          Parameters.ParamByName('ID_IN').Value := sID;
          Active := True;
          Filtered := True;
    end;
end;


procedure TGA1000S.CDSet10_Open_Procedure(sID : Variant);
begin
   //---------------------------------------------------------------------------
	 // Description	: 위원회사항테이블을 조회한다.(개인별)
   // Relational Table: GACOMSAT
   //파라미터의 대입 (위원회사항)
   //---------------------------------------------------------------------------
    with CDSet10 do
    begin
      Active:= False;
      Parameters.ParamByName('ID_IN').Value := sID;
      Active:= True;
    end;
end;


procedure TGA1000S.qry_find(sID : String;Sender :TObject);
var
   sed_ID : String;
begin
  try
    cbb_School.Visible := False;
    cbb_Licen.Visible  := False;
    ed_dong.Clear;
    Screen.Cursor := crHourGlass ;//모래시계시작
    //클라이언트 데이터셋을 초기화하기 위해 닫는다.

   //---------------------------------------------------------------------------
	 // Description	: 직원테이블을 조회한다.
   // Relational Table: GAINSAMT
   //파라미터의 대입 (인사기본정보)
   //---------------------------------------------------------------------------
    with CDSetnm do
    begin
          Sql.Clear;
          Sql.Add('  SELECT * FROM GAINSAMT  ');
          Sql.Add('  WHERE ID =:ID_IN        ');
(*
          Sql.Add('  SELECT	ID,	/*Y*/	/*개인번호*/                     ');
          Sql.Add('  		NM,		/*성명*/                              ');
          Sql.Add('  		ENG_NM,		/*영문성명*/                     ');
          Sql.Add('  		HANMUN_NM,	/*한문성명*/                     ');
          Sql.Add('  		SSN,		/*주민등록번호*/                      ');
          Sql.Add('  		BRTH,		/*생년월일*/                     ');
          Sql.Add('  		BRTH_CLS,                                       ');
          Sql.Add('  		SEX_CLS,		/*성별구분*/                     ');
          Sql.Add('  		JOBTYPE_CD,	/*현재직종코드*/                 ');
          Sql.Add('  		JOBTYPE_ENM,	/*현재직종코드*/                 ');
          Sql.Add('  		POSRK_CD,		/*현재직급코드*/                 ');
          Sql.Add('  		PYSTEP,		/*현재호봉*/                     ');
          Sql.Add('  		DUTY_CD1,		/*현재직책코드1*/                ');
          Sql.Add('  		POS_DTE1,		/*현재직책일자1*/                ');
          Sql.Add('  		POS_EDTE1,                                      ');
          Sql.Add('  		DUTY_CD2,		/*현재직책코드2*/                ');
          Sql.Add('  		POS_DTE2,		/*현재직책일자2*/                ');
          Sql.Add('  		POS_EDTE2,                                      ');
          Sql.Add('  		DUTY_CD3,		/*현재직책코드3*/                ');
          Sql.Add('  		POS_DTE3,		/*현재직책일자3*/                ');
          Sql.Add('  		POS_EDTE3,                                      ');
          Sql.Add('  		DUTY_CD4,		/*현재직책코드4*/                ');
          Sql.Add('  		POS_DTE4,		/*현재직책일자4*/                ');
          Sql.Add('  		POS_EDTE4,                                      ');
          Sql.Add('  		DUTY_CD5,		/*현재직책코드5*/                ');
          Sql.Add('  		POS_DTE5,		/*현재직책일자5*/                ');
          Sql.Add('  		POS_EDTE5,                                      ');
          Sql.Add('  		POS_SDTE1,                                      ');
          Sql.Add('  		POS_SDTE2,                                      ');
          Sql.Add('  		POS_SDTE3,                                      ');
          Sql.Add('  		POS_SDTE4,                                      ');
          Sql.Add('  		POS_SDTE5,                                      ');
          Sql.Add('  		JOB_CD,		/*현재직무코드*/                 ');
          Sql.Add('  		JIK_CD,		/*현재직명코드*/                 ');
          Sql.Add('  		BRANCH_CD,	/*부문소속코드*/                 ');
          Sql.Add('  		COST_UNT_CD,	/*책임회계단위코드*/             ');
          Sql.Add('  		ENTR_CLS_CD,	/*발령구분코드*/                 ');
          Sql.Add('  		PYSTEP_DTE,	/*호봉승급기준월*/               ');
          Sql.Add('  		IN_DTE,		/*입사일자*/                     ');
          Sql.Add('  		BLN_DTE,		/*현소속발령일자*/               ');
          Sql.Add('  		POSRK_DTE,	/*현직급발령일자*/               ');
          Sql.Add('  		BOHUN_CD,		/*보훈대상자등급코드*/           ');
          Sql.Add('  		BOHUN_NO,		/*보훈번호*/                     ');
          Sql.Add('  		BOHUN_ORG,	/*보훈지청*/                     ');
          Sql.Add('  		HDC_CD,	/*장애대상자등급코드*/                ');
          Sql.Add('  		HDC_TYPE,		/*장애유형*/                     ');
          Sql.Add('  		RET_DTE,		/*퇴직일자*/                     ');
          Sql.Add('  		ADDR1_CD,		/*원적코드*/                     ');
          Sql.Add('  		HOUSE_HNM,	/*호주성명*/                     ');
          Sql.Add('  		RELA_HCD,		/*호주와의관계코드*/             ');
          Sql.Add('  		HOUSEH_NAM,	/*세대주성명*/                   ');
          Sql.Add('  		BONKWAN,		/*본관*/                         ');
          Sql.Add('  		RLIGN_NM,		/*종교코드*/                     ');
          Sql.Add('  		HOBBY_CD,		/*취미코드*/                     ');
          Sql.Add('  		HOUSING_YN,	/*주택소유무*/                   ');
          Sql.Add('  		MRY,                                            ');
          Sql.Add('  		HGHT,                                           ');
          Sql.Add('  		BWT,		/*체중*/                              ');
          Sql.Add('  		ABO,		/*혈액형*/                            ');
          Sql.Add('  		ADDR,		/*현주소지*/                     ');
          Sql.Add('  		ADDR_ZIP,		/*현주소지우편번호*/             ');
          Sql.Add('  		HOUSE_TEL,	/*거주지전화번호*/               ');
          Sql.Add('  		DEPT_CD,		/*부서코드*/                     ');
          Sql.Add('  		PA_DUTY_YN,	/*파견근무여부*/                 ');
          Sql.Add('  		PA_PLACE_CD,	/*파견지코드*/                   ');
          Sql.Add('  		PA_FROM,		/*파견근무from*/                 ');
          Sql.Add('  		PA_TO,		/*파견근무to*/                   ');
          Sql.Add('  		SUSPN_YN,		/*휴직여부*/                     ');
          Sql.Add('  		SUSPN_FROM,	/*휴직from*/                     ');
          Sql.Add('  		SUSPN_TO,		/*휴직to*/                       ');
          Sql.Add('  		PPTIME_FROM,	/*촉탁시간제계약기간from*/       ');
          Sql.Add('  		PPTIME_TO,	/*촉탁시간제계약기간to*/         ');
          Sql.Add('  		INTEL,		/*원내전화번호*/                 ');
          Sql.Add('  		PAGER_NO,		/*호출기번호*/                   ');
          Sql.Add('  		HPHONE_NO,	/*휴대폰번호*/                   ');
          Sql.Add('  		ADDR2,		/*본적*/                         ');
          Sql.Add('  		PREV_ID,		/*전번개인번호*//*노조가입여부*/ ');
          Sql.Add('  		UNION_YN,                                       ');
          Sql.Add('  		PTM_WKTM,		/*시간제계약근무시간*/           ');
          Sql.Add('  		LICNO,		/*면허번호*/                     ');
          Sql.Add('  		REGIT_NO,		/*전공의등록번호*/               ');
          Sql.Add('  		EMAIL_ADDR,                                     ');
          Sql.Add('  		GAUN,		                                 ');
          Sql.Add('  		GUN_BO,		                                 ');
          Sql.Add('  		GIJANG,		                                 ');
          Sql.Add('  		EDIT_DTE,		                                 ');
          Sql.Add('  		EDIT_ID,		                                 ');
          Sql.Add('  		SOMEA                                           ');
          Sql.Add('  FROM GAINSAMT                                            ');
          Sql.Add('  WHERE ID =:ID_IN                                         ');
*)          
          Parameters.ParamByName('ID_IN').Value := sID;
          Open;
    end;

    //쿼리문을 실행하여 클라이언트 데이터셋을 구축한다.
    if (Length(sID) > 0) and (CDSetnm.IsEmpty) and (s_INSA_CLS <> '2') then
    begin
       sInsert_chk := '';

       if Messagedlg('직원이 없습니다. 신규 입력하시겠습니까 ?',mtConfirmation,[mbYes,mbNo],0) = mrNo then
       begin // NO   신규입력하지 않을때
         ed_ID.Clear;
         ed_ID.setfocus;
         dbed_RET_DTE.Color := clWindow;
         sInsert_chk := 'insertNO';
         Exit;
       end
       else
       begin // YES  신규입력 할때
         GA1000S.Height := 465;
         ed_ID.Visible := False;
         dbed_ID.Visible := True;
         bbt_inputClick(Sender);
         dbed_RET_DTE.Color := clSilver;
         sInsert_chk := 'insert';
         Exit;
       end;
    end
    else
    begin
      GA1000S.Height := 695;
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
    end;

    //if (dblcbx_JobType.KeyValue <> '') and (s_INSA_CLS = '1') and
    //     (Not (StrToInt(dblcbx_JobType.KeyValue) in [14,15,16,80,91,92,95,96,97])) then
    if (Trim(DBE_JOBTYPE.Text) <> '') and (s_INSA_CLS = '1') and
       (Not (StrToInt(DBE_JOBTYPE.Text) in [14,15,16,80,91,92,95,96,97])) then
    begin
      MessageDlg('사용권한이 없습니다 !', mtWarning, [mbOk], 0);
      ed_ID.Clear;
      ed_ID.SetFocus;
      pn_1.Enabled := False;
      pn_2.Enabled := False;
      pc_1.Enabled := False;
      Exit;
    end
    else if (Trim(DBE_JOBTYPE.Text) <> '') and (s_INSA_CLS = '2') and
       (Not StrToInt(DBE_JOBTYPE.Text) in [32,43,72]) then
    begin
      MessageDlg('사용권한이 없습니다 !', mtWarning, [mbOk], 0);
      ed_ID.Clear;
      ed_ID.SetFocus;
      pn_1.Enabled := False;
      pn_2.Enabled := False;
      pc_1.Enabled := False;
      Exit;
    end;

    if (s_INSA_CLS = '2') then
    begin
      pn_1.Enabled := False;
      pn_2.Enabled := False;
      pc_1.Enabled := True;
    end;

   //양력음력 조회시
   with CDSetnm do
   begin
     if FieldByName('BRTH_CLS').AsString  = '양' then
     begin
        lb_brth.Caption := '';
     end;

     if FieldByName('BRTH_CLS').AsString  = '' then
     begin
        lb_brth.Caption := '';
     end;

     if FieldByName('BRTH_CLS').AsString  = '음' then
       CheckBox4.Checked := True
     else
       CheckBox4.Checked := False;

     if FieldByName('HOUSING_YN').AsString  = '1' then
       CheckBox1.Checked := True
     else
       CheckBox1.Checked := False;

     if FieldByName('MRY').AsString  = '1' then
       CheckBox2.Checked := True
     else
       CheckBox2.Checked := False;

     if FieldByName('GUN_BO').AsString  = '1' then
       CheckBox5.Checked := True
     else
       CheckBox5.Checked := False;
   end;

   //---------------------------------------------------------------------------
	 // Description	: 노조사항을 조회한다.
   // Relational Table: GBSALBCT
   // 파라미터의 대입 (노조가입여부}
   //---------------------------------------------------------------------------
   with CDSetgb do
   begin
     Active:= False;
     Parameters.ParamByName('IN_ID').Value := sID;
     Active:= True;

     if FieldByName('UNFEE_DEDCD').AsString  = 'T' then
       CheckBox3.Checked := True
     else
       CheckBox3.Checked := False;
    end;

    Screen.Cursor := crHourGlass ;//모래시계시작
    
   //---------------------------------------------------------------------------
	 // Description	: 인사사진정보테이블을 조회한다.
   // Relational Table: GAPHOTOT
   // 파라미터의 대입 (사진정보}
   //---------------------------------------------------------------------------
    with CDSetphoto do
    begin
      Active:= False;
      Parameters.ParamByName('IN_ID').Value := sID;
      Active:= True;
    end;
   finally
     Screen.Cursor := crDefault ;//모래시계끝
   end;
end;

//------------------------------------------------------------------------------
// 발령, 학력, 가족, 자격및면허, 경력, 상훈, 징계, 위원회, 병역의 사항을 조회
//------------------------------------------------------------------------------
procedure TGA1000S.qry_Clear;
var
   sed_ID : String;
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

    Screen.Cursor := crHourGlass ;//모래시계시작



   //---------------------------------------------------------------------------
	 // Description	: 인사사진정보테이블을 조회한다.
   // Relational Table: GAPHOTOT
   // 파라미터의 대입 (사진정보}
   //---------------------------------------------------------------------------
    with CDSetphoto do
    begin
      Active:= False;
      Parameters.ParamByName('IN_ID').Value := sed_ID;
      Active:= True;
    end;

   //---------------------------------------------------------------------------
	 // Description	: 병역예비군민방위동원사항테이블을 조회한다.
   // Relational Table: GAMILSET
   // 파라미터의 대입 (병역사항)
   //---------------------------------------------------------------------------
    with CDSet2 do
    begin
      Active:= False;
      Parameters.ParamByName('IN_ID').Value := sed_ID;
      Active:= True;
    end;

    with GADMCOS do
    begin
      //---------------------------------------------------------
      // Description	: 공통코드테이블에서 학력구분을 조회한다.
      // Relational Table: GASCHOLT
      //---------------------------------------------------------
      CDSet021.Active := False;
      CDSet021.Active := True;

      // 학교명
      CDSet001.Active := False;
      CDSet001.Active := True;

      CDSet3.Active:= False;
      CDSet3.Parameters.ParamByName('IN_ID').Value := sed_ID;
      CDSet3.Active:= True;

      //------------------------------------------------------------------------
      // Description	: 가족사항테이블을 조회한다.
      // Relational Table: GAFAMLYT
      //파라미터의 대입 (가족사항)
      //------------------------------------------------------------------------

      // 가족관계
      CDSet012.Active := False;
      CDSet012.Active := True;

      // 학력구분
      CDSet021.Active := False;
      CDSet021.Active := True;

      // 직업
      CDSet029.Active := False;
      CDSet029.Active := True;

      CDSet4.Active:= False;
      CDSet4.Parameters.ParamByName('IN_ID').Value := sed_ID;
      CDSet4.Active:= True;

      //---------------------------------------------------------------------------
      // Description	: 자격및면허사항테이블을 조회한다.
      // Relational Table: GAQULICT
      //파라미터의 대입 (자격면허사항)
      //---------------------------------------------------------------------------

      // 수여기관
      CDSet032.Active := False;
      CDSet032.Active := True;

      CDSet5.Active:= False;
      CDSet5.Parameters.ParamByName('IID').Value := sed_ID;
      CDSet5.Active:= True;
    end;

   //---------------------------------------------------------------------------
	 // Description	: 본원외경력사항테이블을 조회한다.
   // Relational Table: GAWOIWKT
   //파라미터의 대입 (본원외경력사항)
   //---------------------------------------------------------------------------
    with CDSet7 do
    begin
      Active:= False;
      Parameters.ParamByName('IID').Value := sed_ID;
      Active:= True;
    end;

   //---------------------------------------------------------------------------
	 // Description	: 상훈사항테이블을 조회한다.
   // Relational Table: GAAWARDT
   //파라미터의 대입 (상훈사항)
   //---------------------------------------------------------------------------
    with GADMCOS do
    begin
      // 상훈
      CDSet044.Active := False;
      CDSet044.Active := True;

      // 수여기관
      CDSet032.Active := False;
      CDSet032.Active := True;

      // 직급
      CDSet007.Active := False;
      CDSet007.Active := True;

      // 부서
      CDSet_dept.Active := False;
      CDSet_dept.Active := True;

      // 직종
      CDSet_jobtype.Active := False;
      CDSet_jobtype.Active := True;

      CDSet8.Active:= False;
      CDSet8.Parameters.ParamByName('IID').Value := sed_ID;
      CDSet8.Active:= True;
    end;

   //---------------------------------------------------------------------------
	 // Description	: 징계사항테이블을 조회한다.
   // Relational Table: GAPUNSHT
   //파라미터의 대입 (징계사항)
   //---------------------------------------------------------------------------
    with GADMCOS do
    begin
      // 징계명
      CDSet033.Active := False;
      CDSet033.Active := True;

      // 부서
      CDSet_dept.Active := False;
      CDSet_dept.Active := True;

      // 직급
      CDSet007.Active := False;
      CDSet007.Active := True;

      CDSet9.Active:= False;
      CDSet9.Parameters.ParamByName('IID').Value := sed_ID;
      CDSet9.Active:= True;

      //------------------------------------------------------------------------
      // Description	: 위원회사항테이블을 조회한다.(개인별)
      // Relational Table: GACOMSAT
      //파라미터의 대입 (위원회사항)
      //------------------------------------------------------------------------

      // 위원회명
      CDSetcom.Active := False;
      CDSetcom.Active := True;

      CDSet10.Active:= False;
      CDSet10.Parameters.ParamByName('IID').Value := sed_ID;
      CDSet10.Active:= True;

      //---------------------------------------------------------------------------
      // Description	: 발령사항테이블을 조회한다.
      // Relational Table: GAAPOINT
      //파라미터의 대입 (발령사항) //
      //---------------------------------------------------------------------------

      // 발령구분
      CDSet010.Active := False;
      CDSet010.Active := True;

      // 직종
      CDSet_jobtype.Active := False;
      CDSet_jobtype.Active := True;

      // 직급
      CDSet007.Active := False;
      CDSet007.Active := True;

      // 직책
      CDSet008.Active := False;
      CDSet008.Active := True;

      // 부서
      CDSet_dept.Active := False;
      CDSet_dept.Active := True;

      // 직무
      CDSet009.Active := False;
      CDSet009.Active := True;

      if cbx_YN2.State  =  cbUnchecked  then
      begin
        CDSet011.Active := False;
        CDSet011.Parameters.ParamByName('IID').Value := sed_ID;
        CDSet011.Active := True;
      end
      else
      begin
        CDSet011.Parameters.ParamByName('IN_ID').Value := CDSetnm.Fields.Fields[1].AsString;
        CDSet011.Active   := False;
        CDSet011.Filter   := 'CLS_CD = ''51''';
        CDSet011.Filtered := True;
        CDSet011.Active   := True;
      end;
    end;

    CDSetnm.Append;
    CDSetnm.FieldByName('ID').Value := ed_ID.Text;

   finally
     Screen.Cursor := crDefault ;//모래시계끝
   end;
end;

procedure TGA1000S.bbt_saveClick(Sender: TObject);
var
   oerrmsg : String;
   iResult : integer;
begin

   if (dblcbx_JobType.KeyValue <> '') and (sUserID = '54321') and
     (Not (StrToInt(dblcbx_JobType.KeyValue) in [14,15,16,80,91,92,95,96,97])) then
   begin
      MessageDlg('사용권한이 없습니다 !', mtWarning, [mbOk], 0);
      Exit;
   end;

   if Length(Trim(dbed_ID.Text)) = 0 then
   begin
      MessageDlg('개인번호를 입력하십시오 !', mtWarning, [mbOk], 0);
      Exit;
   end;

   if Length(Trim(dbed_NM.Text)) = 0 then
   begin
      MessageDlg('성명을 입력하세요 !', mtWarning, [mbOk], 0);
      dbed_NM.SetFocus;
      Exit;
   end;

   if Length(Trim(dbed_SSN.Text)) = 0 then
   begin
      MessageDlg('주민등록번호를 입력하세요 !', mtWarning, [mbOk], 0);
      dbed_SSN.SetFocus;
      Exit;
   end;

   if Length(Trim(dbed_IN_DTE.Text)) = 0 then
   begin
      MessageDlg('입사일자를 확인하세요 !', mtWarning, [mbOk], 0);
      dbed_IN_DTE.SetFocus;
      Exit;
   end;

   if Length(Trim(dbed_PYSTEP_DTE.Text)) = 0 then
   begin
      MessageDlg('호봉승급기준월을 확인하세요 !', mtWarning, [mbOk], 0);
   end;

   with CDSetnm do
   begin
          if CDSetnm.State in [dsEdit,dsInsert] then
          begin
               if CheckBox4.State = cbChecked then
                    FieldByName('BRTH_CLS').AsString := '음'
               else
                    FieldByName('BRTH_CLS').AsString := '양';

               if CheckBox1.State = cbChecked then
                    FieldByName('HOUSING_YN').AsString := '1'
               else
                    FieldByName('HOUSING_YN').AsString := '0';

               if CheckBox2.State = cbChecked then
                    FieldByName('MRY').AsString := '1'
               else
                    FieldByName('MRY').AsString := '0';

               if CheckBox5.State = cbChecked then
                    FieldByName('GUN_BO').AsString := '1'
               else
                    FieldByName('GUN_BO').AsString := '0';
          end;
   end;
     iResult := 0;
     Try
          if  CDSetnm.State in [DsEdit,DsInsert] then
          begin
               Screen.Cursor := crSqlWait;
               ed_ID.Text := CDSetnm.FieldByName('ID').AsString;
               if CDSetnm.State in [DsInsert] then iResult := CDSetMaster_Insert_Procedure
               else iResult := CDSetMaster_Update_Procedure;
               if iResult < 0 then exit;
               CDSetnm.Post;
               ed_ID.Visible := True;
               dbed_ID.Visible := False;
               dbed_ID.Enabled := False;
               dbed_RET_DTE.Color := clWindow;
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

  if (CDSetnm.Modified) or ( CDSetnm.State in [dsEdit, dsInsert] ) or
     (CDSet2.Modified) or ( CDSet2.State in [dsEdit, dsInsert] ) or
     (CDSet3.Modified) or ( CDSet3.State in [dsEdit, dsInsert] ) or
     (CDSet4.Modified) or ( CDSet4.State in [dsEdit, dsInsert] ) or
     (CDSet5.Modified) or ( CDSet5.State in [dsEdit, dsInsert] ) or
     (CDSet7.Modified) or ( CDSet7.State in [dsEdit, dsInsert] ) or
     (CDSet8.Modified) or ( CDSet8.State in [dsEdit, dsInsert] ) or
     (CDSet9.Modified) or ( CDSet9.State in [dsEdit, dsInsert] ) or
     (CDSet11.Modified) or ( CDSet11.State in [dsEdit, dsInsert] ) then
  begin
    MessageDlg('변경된 내용이 있습니다 ! 변경된 내용을 먼저 저장하세요...', mtWarning, [mbOk], 0);
    bbt_save.SetFocus;
    Exit;
  end;
  CDSetnm.Append;
  CDSetnm.FieldByName('ID').AsVariant := Trim(ed_ID.Text);
  //dbed_ID.Text := Trim(ed_ID.Text);
  dbed_NM.SetFocus;
end;

procedure TGA1000S.Btn101_IClick(Sender: TObject);
begin
//Insert 혹은 Append를 사용하여 새로운 데이터를 추가한다.
//ApplyUpdates를 호출하기 전에는 DB에 반영되지 않는다.
   CDSet3.Append;
   DBGrid1.SetFocus;
   DBGrid1.SelectedIndex := 0;
end;

procedure TGA1000S.Btn102_DClick(Sender: TObject);
begin
   //recordcount가 0보다 큰경우 삭제가 이루어지도록 설정.
   if CDSet4.RecordCount > 0 then
   begin
      case MessageDlg('삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) of
        mrYes :
        begin
          CDSet4.Delete;
//          CDSet4.ApplyUpdates(0);
        end
      end;
   end;
end;

procedure TGA1000S.Btn101_DClick(Sender: TObject);
begin
   //recordcount가 0보다 큰경우 삭제가 이루어지도록 설정.
   if CDSet3.RecordCount > 0 then
   begin
      case MessageDlg('삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) of
        mrYes :
        begin
           CDSet3.Delete;
//           CDSet3.ApplyUpdates(0);
        end
      end;
   end;
end;

procedure TGA1000S.Btn103_DClick(Sender: TObject);
begin
   //recordcount가 0보다 큰경우 삭제가 이루어지도록 설정.
   if CDSet5.RecordCount > 0 then
   begin
      case MessageDlg('삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) of
        mrYes :
        begin
          CDSet5.Delete;
//          CDSet5.ApplyUpdates(0);
          DBGrid4.SelectedIndex := 0;
          cbb_Licen.Visible := False;
        end;
      end;
   end;
{  try
    try
      // Delete를 사용하여 데이터를 삭제한다.
      //ApplyUpdates를 호출하기 전에는 DB에 반영되지 않는다.
      if MessageDlg('삭제하시겠습니까 ?',mtConfirmation,[mbYes,mbNo],0) = mrNo then
        Exit;
      CDSet5.Delete;
      DBGrid4.SelectedIndex := 0;
      cbb_Licen.Visible := False;
    except
    end;
  finally
  end;
}
end;

procedure TGA1000S.CDSet2BeforePost(DataSet: TDataSet);
begin
//개인번호를 받아온다
   CDSet2.FieldByName('ID').Value := CDSetnm.FieldByName('ID').Value;
end;

procedure TGA1000S.CDSet3BeforePost(DataSet: TDataSet);
begin
//개인번호를 받아온다
     GADMCOS.CDSet_Sysdate.Active := False;
     GADMCOS.CDSet_Sysdate.Active := True;

     CDSet3.FieldByName('ID').Value := CDSetnm.FieldByName('ID').Value;
     CDSet3.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString;
     CDSet3.FieldByName('EDIT_ID').Value := '11111';
     CDSet3.FieldByName('LECTURE_DUE_DTE').Value := 0;
end;

procedure TGA1000S.CDSet4BeforePost(DataSet: TDataSet);
begin
     GADMCOS.CDSet_Sysdate.Active := False;
     GADMCOS.CDSet_Sysdate.Active := True;

     CDSet4.FieldByName('ID').Value := CDSetnm.FieldByName('ID').Value;
     CDSet4.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString;
     CDSet4.FieldByName('EDIT_ID').Value := '11111';
end;

procedure TGA1000S.CDSet5BeforePost(DataSet: TDataSet);
begin
     GADMCOS.CDSet_Sysdate.Active := False;
     GADMCOS.CDSet_Sysdate.Active := True;

     CDSet5.FieldByName('ID').Value := CDSetnm.FieldByName('ID').Value;
     CDSet5.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString;
     CDSet5.FieldByName('EDIT_ID').Value := '11111';
end;

procedure TGA1000S.CDSet7BeforePost(DataSet: TDataSet);
begin
     GADMCOS.CDSet_Sysdate.Active := False;
     GADMCOS.CDSet_Sysdate.Active := True;

     CDSet7.FieldByName('ID').Value := CDSetnm.FieldByName('ID').Value;
     CDSet7.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString;
     CDSet7.FieldByName('EDIT_ID').Value := '11111';
end;

procedure TGA1000S.CDSet8BeforePost(DataSet: TDataSet);
begin
     GADMCOS.CDSet_Sysdate.Active := False;
     GADMCOS.CDSet_Sysdate.Active := True;

     CDSet7.FieldByName('ID').Value := CDSetnm.FieldByName('ID').Value;
     CDSet7.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString;
     CDSet7.FieldByName('EDIT_ID').Value := '11111';
end;

procedure TGA1000S.CDSet11BeforePost(DataSet: TDataSet);
begin
//개인번호를 받아온다
   CDSet11.FieldByName('ID').Value := CDSetnm.FieldByName('ID').Value;
end;

procedure TGA1000S.Btn105_IClick(Sender: TObject);
begin
//Insert 혹은 Append를 사용하여 새로운 데이터를 추가한다.
//ApplyUpdates를 호출하기 전에는 DB에 반영되지 않는다.
   CDSet7.Append;
   DBGrid6.SetFocus;
   DBGrid6.SelectedIndex := 1;
end;

procedure TGA1000S.Btn105_DClick(Sender: TObject);
begin
   //recordcount가 0보다 큰경우 삭제가 이루어지도록 설정.
   if CDSet7.RecordCount > 0 then
   begin
     case MessageDlg('삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) of
       mrYes :
       begin
         CDSet7.Delete;
//          CDSet7.ApplyUpdates(0);
       end;
     end;
   end;
end;

procedure TGA1000S.bbt_del11Click(Sender: TObject);
var
   oerrmsg : String;
   sState,sA_ID,sA_DTE,sA_CLS_CD,sA_JOBTYPE_CD,sA_POSRK_CD,sA_DUTY_CD :String;
   sA_PYSTEP,sA_BLN_CD,sA_WKAT_CD,sA_CTNT,sA_EDTE,sA_JOB_CD,sA_EDIT_ID :String;
   iA_SEQ : integer;
   sJOBTYPE_CD: String;
   sPOSRK_CD: String;
   sPYSTEP: String;
   sDUTY_CD1: String;
   sPOS_DTE1: String;
   sPOS_EDTE1: String;
   sDUTY_CD2: String;
   sPOS_DTE2: String;
   sPOS_EDTE2: String;
   sDUTY_CD3: String;
   sPOS_DTE3: String;
   sPOS_EDTE3: String;
   sDUTY_CD4: String;
   sPOS_DTE4: String;
   sPOS_EDTE4: String;
   sDUTY_CD5: String;
   sPOS_DTE5: String;
   sPOS_EDTE5: String;
   sJOB_CD: String;
   sBRANCH_CD: String;
   sCOST_UNT_CD: String;
   sENTR_CLS_CD: String;
   sPYSTEP_DTE: String;
   sDEPT_CD: String;
   sEDIT_ID: String;
   sID: String;
   rv     : LongInt;
   i,j,k : integer;
   chk_up : string;

   tmp_Date : TDate;
   Chk : Boolean;

   label NoPYSTEM;

begin
   if ( dbed_ID.Text = '' ) then
      Exit;

   if (CDSet11.RecordCount = 0) then
   begin
      MessageDlg('삭제할 발령사항이 없습니다', mtWarning, [mbOk], 0);
      Exit;
   end;

  if (CDSetnm.Modified) or ( CDSetnm.State in [dsEdit, dsInsert] ) or
     (CDSet2.Modified) or ( CDSet2.State in [dsEdit, dsInsert] ) or
     (CDSet3.Modified) or ( CDSet3.State in [dsEdit, dsInsert] ) or
     (CDSet4.Modified) or ( CDSet4.State in [dsEdit, dsInsert] ) or
     (CDSet5.Modified) or ( CDSet5.State in [dsEdit, dsInsert] ) or
     (CDSet7.Modified) or ( CDSet7.State in [dsEdit, dsInsert] ) or
     (CDSet8.Modified) or ( CDSet8.State in [dsEdit, dsInsert] ) or
     (CDSet9.Modified) or ( CDSet9.State in [dsEdit, dsInsert] ) or
     (CDSet11.Modified) or ( CDSet11.State in [dsEdit, dsInsert] ) then
   begin
      MessageDlg('변경된 내용이 있습니다 ! 변경된 내용을 먼저 저장하세요...', mtWarning, [mbOk], 0);
      bbt_save.SetFocus;
      Exit;
   end;

   try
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
       max_Date := CDSetnm.FieldByName('PYSTEP_DTE').AsString+'01'
     else
       max_Date := '';

     if Length(max_Date) > 0 then
       tmp_Date := StrToDate2(max_Date)
     else
      begin
        GA1000S.max_Date := '';
        goto NoPYSTEM;
      end;

     Case CDSet11.FieldByName('CLS_CD').Value of
       37 : begin
              tmp_Date := IncMonth(tmp_Date,-19);
            end;
       38 : begin
              tmp_Date := IncMonth(tmp_Date,-19);
            end;
       81 : begin
              tmp_Date := IncMonth(tmp_Date,-25);
            end;
       82 : begin
              tmp_Date := IncMonth(tmp_Date,-25);
            end;
       83 : begin
              tmp_Date := IncMonth(tmp_Date,-25);
            end;
       84 : begin
              tmp_Date := IncMonth(tmp_Date,-31);
            end;
       85 : begin
              tmp_Date := IncMonth(tmp_Date,-31);
            end;
       86 : begin
              tmp_Date := IncMonth(tmp_Date,-31);
            end;
       87 : begin
              tmp_Date := IncMonth(tmp_Date,-31);
            end;
       88 : begin
              tmp_Date := IncMonth(tmp_Date,-31);
            end;
       89 : begin
              tmp_Date := IncMonth(tmp_Date,-31);
            end;
       34 : begin
              tmp_Date := IncMonth(tmp_Date,-16);
            end;
     end;

     GA1000S.max_Date := FormatDateTime('yyyymm',tmp_Date);

   ////호봉승급기준월
   if (length(GA1000S.max_Date) <> 0) and (GA1000S.max_Date <> GA1000S.CDSetnm.FieldByName('PYSTEP_DTE').Value) then
   begin
     Case MessageDlg('호봉승급기준월을 '+Copy(GA1000S.max_Date,1,4)+'-'+Copy(GA1000S.max_Date,5,2)+
       '으로 변경하시겠습니까 ?',mtConfirmation,[mbYes,mbNo,mbCancel],0) of
       mrNo : GA1000S.max_Date := '';
       mrCancel : Exit;
     end;
   end;
NoPYSTEM:

   finally
     GA1000S.CDSet11.EnableControls;
   end;

//발령사항을 assign
   //개인번호
   sA_ID :=  CDSet11.FieldByName('ID').AsString;
   //발령일자를 받아온다.
   sA_DTE := CDSet11.FieldByName('DTE').AsString;
   //발령구분을 받아온다.
   sA_CLS_CD := CDSet11.FieldByName('CLS_CD').AsString;
   //발령직종을 받아온다. (필요없으므로 null로 보낸다)
   sA_JOBTYPE_CD := '';
   //발령직급을 받아온다. (필요없으므로 null로 보낸다)
   sA_POSRK_CD := '';
   //발령직책을 받아온다.
   sA_DUTY_CD := CDSet11.FieldByName('DUTY_CD').AsString;
   //발령호봉을 받아온다. (필요없으므로 null로 보낸다)
   sA_PYSTEP := '';
   //발령소속을 받아온다. (필요없으므로 null로 보낸다)
   sA_BLN_CD := '';
   //발령근무지를 받아온다.(필요없으므로 null로 보낸다)
   sA_WKAT_CD := '';
   //발령내역을 받아온다. (필요없으므로 null로 보낸다)
   sA_CTNT := '';
   //발령종료일자를 받아온다.
   sA_EDTE := CDSet11.FieldByName('EDTE').AsString;
   //발령직무를 받아온다. (필요없으므로 null로 보낸다)
   sA_JOB_CD := '';
   //수정자 (필요없으므로 null로 보낸다)
   sA_EDIT_ID := '';

//직원마스터 갱신
////직원테이블을 갱신한다.
   //발령구분
   ///*sENTR_CLS_CD := CDSet11.FieldByName('CLS_CD').AsString;
   sENTR_CLS_CD := ''; //(필요없으므로 null로 보낸다)
   //개인번호
   sID := CDSet11.FieldByName('ID').Value;
   //직종
   sJOBTYPE_CD := ''; //(필요없으므로 null로 보낸다)
   //직급
   sPOSRK_CD := '';   //(필요없으므로 null로 보낸다)
   //호봉
   sPYSTEP := '';     //(필요없으므로 null로 보낸다)
   //직무
   sJOB_CD := '';     //(필요없으므로 null로 보낸다)
   //소속부서
   sDEPT_CD := '';    //(필요없으므로 null로 보낸다)
   //근무지
   sCOST_UNT_CD := '';//(필요없으므로 null로 보낸다)
   ////호봉승급기준월
   sPYSTEP_DTE := Trim(CDSetnm.FieldByName('PYSTEP_DTE').AsString);
   //부문소속
   sBRANCH_CD  := Trim(CDSetnm.FieldByName('BRANCH_CD').AsString);

   //수정자
   sEDIT_ID := '' ;

   //직책 (직원마스타의 직책코드, 발령일자, 종료일 조회)
   sDUTY_CD1  :=  Trim(CDSetnm.FieldByName('DUTY_CD1').AsString) ;
   sPOS_DTE1  :=  Trim(CDSetnm.FieldByName('POS_DTE1').AsString) ;
   sPOS_EDTE1 :=  Trim(CDSetnm.FieldByName('POS_EDTE1').AsString) ;
   sDUTY_CD2  :=  Trim(CDSetnm.FieldByName('DUTY_CD2').AsString) ;
   sPOS_DTE2  :=  Trim(CDSetnm.FieldByName('POS_DTE2').AsString) ;
   sPOS_EDTE2 :=  Trim(CDSetnm.FieldByName('POS_EDTE2').AsString) ;
   sDUTY_CD3  :=  Trim(CDSetnm.FieldByName('DUTY_CD3').AsString) ;
   sPOS_DTE3  :=  Trim(CDSetnm.FieldByName('POS_DTE3').AsString) ;
   sPOS_EDTE3 :=  Trim(CDSetnm.FieldByName('POS_EDTE3').AsString) ;
   sDUTY_CD4  :=  Trim(CDSetnm.FieldByName('DUTY_CD4').AsString) ;
   sPOS_DTE4  :=  Trim(CDSetnm.FieldByName('POS_DTE4').AsString) ;
   sPOS_EDTE4 :=  Trim(CDSetnm.FieldByName('POS_EDTE4').AsString) ;
   sDUTY_CD5  :=  Trim(CDSetnm.FieldByName('DUTY_CD5').AsString) ;
   sPOS_DTE5  :=  Trim(CDSetnm.FieldByName('POS_DTE5').AsString) ;
   sPOS_EDTE5 :=  Trim(CDSetnm.FieldByName('POS_EDTE5').AsString) ;

   //발령사항을 삭제한다.
   sState := 'delete';

   iA_SEQ :=  GA1000S.CDSet11.FieldByName('SEQ').AsInteger;

//PC 서버 실행
{
   rv := gaa_calc1000_proc(oerrmsg,     //var oerrmsg: String;
              sState,
              sA_ID,
              sA_DTE,
              sA_CLS_CD,
              sA_JOBTYPE_CD,
              sA_POSRK_CD,
              sA_DUTY_CD,
              sA_PYSTEP,
              sA_BLN_CD,
              sA_WKAT_CD,
              sA_CTNT,
              sA_EDTE,
              sA_JOB_CD,
              sA_EDIT_ID,
              IntToStr(iA_SEQ),
              sJOBTYPE_CD,
              sPOSRK_CD,
              sPYSTEP,
              sDUTY_CD1,
              sPOS_DTE1,
              sPOS_EDTE1,
              sDUTY_CD2,
              sPOS_DTE2,
              sPOS_EDTE2,
              sDUTY_CD3,
              sPOS_DTE3,
              sPOS_EDTE3,
              sDUTY_CD4,
              sPOS_DTE4,
              sPOS_EDTE4,
              sDUTY_CD5,
              sPOS_DTE5,
              sPOS_EDTE5,
              sJOB_CD,
              sBRANCH_CD,
              sCOST_UNT_CD,
              sENTR_CLS_CD,
              sPYSTEP_DTE,
              sDEPT_CD,
              sEDIT_ID,
              sID )  ;

   Screen.Cursor := crDefault ;//모래시계끝

   if rv <> 0 then
     ShowMessage( '오류가 발생되어 삭제가 취소되었습니다 ! (ERROR CODE :'+oerrmsg+')' )
   else
   begin
     if Length(max_Date) > 0 then
     begin
       CDSetnm.Edit;
       CDSetnm.FieldByName('PYSTEP_DTE').AsString := max_Date;
       rc := CDSetnm.ApplyUpdates(0);
       if rc <> 0 then
       begin
         CDSetnm.UndoLastChange(True) ;
       end;
     end;
   end;
}
     MessageDlg( '발령사항 삭제가 완료되었습니다.', mtWarning, [mbOk], 0);

//다시조회한다
   try
     Screen.Cursor := crSqlWait;
     //파라미터의 대입
     //CDSetnm.Parameters.ParamByName('iID').Value := dbed_ID.Text;
     //클라이언트 데이터셋을 초기화하기 위해 닫는다.
     //CDSetnm.Active:= False;
     //쿼리문을 실행하여 클라이언트 데이터셋을 구축한다.
     //CDSetnm.Active:= True;

     //CDSet11.Parameters.ParamByName('iID').Value := dbed_ID.Text;
     //클라이언트 데이터셋을 초기화하기 위해 닫는다.
     //CDSet11.Active:= False;
     //쿼리문을 실행하여 클라이언트 데이터셋을 구축한다.
     //CDSet11.Active:= True;
     
   finally
     Screen.Cursor := crDefault;
   end;
end;

procedure TGA1000S.Btn106_IClick(Sender: TObject);
begin
//Insert 혹은 Append를 사용하여 새로운 데이터를 추가한다.
//ApplyUpdates를 호출하기 전에는 DB에 반영되지 않는다.
   CDSet8.Append;
   DBGrid10.SetFocus;
   DBGrid10.SelectedIndex := 0;
end;

procedure TGA1000S.Btn106_DClick(Sender: TObject);
begin
   //recordcount가 0보다 큰경우 삭제가 이루어지도록 설정.
   if CDSet8.RecordCount > 0 then
   begin
      case MessageDlg('삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) of
        mrYes :
        begin
          CDSet8.Delete;
//          CDSet8.ApplyUpdates(0);
        end;
      end;
   end;
end;

procedure TGA1000S.Btn107_DClick(Sender: TObject);
begin
   //recordcount가 0보다 큰경우 삭제가 이루어지도록 설정.
   if CDSet9.RecordCount > 0 then
   begin
      case MessageDlg('삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) of
        mrYes :
        begin
          CDSet9.Delete;
//          CDSet9.ApplyUpdates(0);
        end;
      end;
   end;
end;

procedure TGA1000S.CDSet9BeforePost(DataSet: TDataSet);
begin
     GADMCOS.CDSet_Sysdate.Active := False;
     GADMCOS.CDSet_Sysdate.Active := True;

     CDSet7.FieldByName('ID').Value := CDSetnm.FieldByName('ID').Value;
     CDSet7.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString;
     CDSet7.FieldByName('EDIT_ID').Value := '11111';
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

procedure TGA1000S.dblcbx_SRVCECLS_CDKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = vk_delete then
  begin
    CDSet2.Edit;
    Remove_Field.Value := '';
  end;
end;

procedure TGA1000S.DSnmDataChange(Sender: TObject; Field: TField);
var
   sBirth, sNew_Date, sCur_Date, sLun_Y : string;
begin
(*
   if CDSetnm.FieldByName('BRTH_CLS').AsString  = '음' then
   begin
      GADMCOS.CDSet_Sysdate.Active := False;
      GADMCOS.CDSet_Sysdate.Active := True;
      sCur_Date:= GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString;

      //해당해의 음력설을 찾는다
      sNew_Date := Lunar2Solar(GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').AsString+'0101',0);
      if sCur_Date < sNew_Date then
      begin
        //설이전일때
        sLun_Y := IntToStr(StrToInt(Copy(sCur_Date,1,4))-1);
      end
      else
      begin
        //설이후일때
        sLun_Y := Copy(sCur_Date,1,4);
      end;
      sBirth :=  sLun_Y
               + copy(CDSetnm.FieldByName('BRTH').AsString,5,4);
      sBirth :=  Copy(Lunar2Solar(sBirth,0),5,4);
      Insert('월 ', sBirth, 3);
      Insert('일', sBirth,8);
      lb_brth.Caption := sBirth;
   end
   else
   begin
      lb_brth.Caption := '';
   end;
*)   
end;

procedure TGA1000S.cbb_SchoolKeyPress(Sender: TObject; var Key: Char);
var
  S : array[0..255] of Char;
  sText : String;
begin
  if Length(Trim(cbb_School.Text)) = 0 then
    Exit;

  if (Length(Trim(cbb_School.Text)) > 0) and (Key = #13) then
  begin
    if (cbb_School.ItemIndex >= 0) and (cbb_School.DroppedDown) then
    begin
      cbb_School.DroppedDown := False;
      cbb_School.Visible := False;
      if DBGrid1.SelectedIndex = 2 then
        DBGrid1.SelectedIndex := 3
      else if DBGrid1.SelectedIndex = 5 then
        DBGrid1.SelectedIndex := 6
      else if DBGrid1.SelectedIndex = 6 then
        DBGrid1.SelectedIndex := 7;
      DBGrid1.SetFocus;
      Exit;
    end;

    sText := cbb_School.Text+'%';
    cbb_School.Clear;
    st_SchoolCd.Clear;

    With CDSet12 do
    begin
      Active:= False;
      if DBGrid1.SelectedIndex = 2 then
        Parameters.ParamByName('IN_CODEGUBN').Value := '001'     // 학교
      else if (DBGrid1.SelectedIndex = 5) or (DBGrid1.SelectedIndex = 6) then
        Parameters.ParamByName('IN_CODEGUBN').Value := '023'; // 학과

      Parameters.ParamByName('IN_CODNAME').Value := sText;
      Active:= True;
      
      While Not Eof do
      begin
        cbb_School.Items.Add(FieldByName('CODNAME').AsString);
        st_SchoolCd.Add(FieldByName('CCD').AsString);
        Next;
      end;
    end;

    if CDSet12.IsEmpty then
    begin
      cbb_School.Text := Copy(sText,1,Length(sText)-1);
      MessageDlg('검색대상이 없습니다 !', mtWarning, [mbOk], 0);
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
    With CDSet3 do
    begin
      //if not (State in [dsEdit, dsInsert] ) then
      Edit;

      // 학교
      if DBGrid1.SelectedIndex = 2 then
      begin
        FieldByName('SCHOOL_NM_CD').AsString := st_SchoolCd[cbb_School.ItemIndex];
        FieldByName('CODNAME').AsString := cbb_School.Text;
      end
      // 전공
      else if (DBGrid1.SelectedIndex = 5) then
      begin
        FieldByName('SUBJECT_CD').AsString := st_SchoolCd[cbb_School.ItemIndex];
        FieldByName('SUBJECT_NM').AsString := cbb_School.Text;
      end
      // 부전공
      else if (DBGrid1.SelectedIndex = 6) then
      begin
        FieldByName('MAJ2_CD').AsString := st_SchoolCd[cbb_School.ItemIndex];
        FieldByName('MAJ2_NM').AsString := cbb_School.Text;
      end;
    end;

    cbb_School.DroppedDown := True;
    //SendMessage(cbb_School.Handle, CB_SHOWDROPDOWN, Integer(True), 0);

    Key := #0;
  end;
end;

procedure TGA1000S.cbb_SchoolExit(Sender: TObject);
begin
  if (DBGrid1.SelectedIndex = 0) or (DBGrid1.SelectedIndex = 1) then
  begin
    if cbb_School.Text <> CDSet3.FieldByName('CODNAME').AsString then
    begin
      if Length(Trim(cbb_School.Text)) = 0 then
      begin
        //if not (CDSet3.State in [dsEdit,dsInsert]) then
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
        //if not (CDSet3.State in [dsEdit,dsInsert]) then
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
  else if (DBGrid1.SelectedIndex = 5)  then
  begin
    if cbb_School.Text <> CDSet3.FieldByName('MAJ2_NM').AsString then
    begin
      if Length(Trim(cbb_School.Text)) = 0 then
      begin
        //if not (CDSet3.State in [dsEdit,dsInsert]) then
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

  //SendMessage(cbb_School.handle, CB_SHOWDROPDOWN, Integer(False), 0);
end;

procedure TGA1000S.cbb_LicenExit(Sender: TObject);
begin
  if (DBGrid4.SelectedIndex = 0) or (DBGrid4.SelectedIndex = 1) then
  begin
    //if cbb_Licen.Text <> CDSet5.FieldByName('LIC_NM').AsString then
    begin
      if Length(Trim(cbb_Licen.Text)) = 0 then
      begin
        //if not (CDSet5.State in [dsEdit,dsInsert]) then
        CDSet5.Edit;
        CDSet5.FieldByName('LIC_CD').AsString := '';
        CDSet5.FieldByName('LIC_NM').AsString := '';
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
end;

procedure TGA1000S.cbb_LicenKeyPress(Sender: TObject; var Key: Char);
var
  S : array[0..255] of Char;
  sText : String;
begin
  if Length(Trim(cbb_Licen.Text)) = 0 then
    Exit;

  if (Length(Trim(cbb_Licen.Text)) > 0) and (Key = #13) then
  begin
    if (cbb_Licen.ItemIndex >= 0) and (cbb_Licen.DroppedDown) then
    begin
      cbb_Licen.DroppedDown := False;
      cbb_Licen.Visible := False;
      DBGrid4.SelectedIndex := 2;
      DBGrid4.SetFocus;
      Exit;
    end;

    sText := cbb_Licen.Text+'%';
    cbb_Licen.Clear;
    st_LicenCd.Clear;

    With CDSet12 do
    begin
      Active:= False;
      Parameters.ParamByName('IN_CODEGUBN').Value := '024';    // 자격면허
      Parameters.ParamByName('IN_CODNAME').Value := sText;
      Active:= True;

      While Not Eof do
      begin
        cbb_Licen.Items.Add(FieldByName('CODNAME').AsString);
        st_LicenCd.Add(FieldByName('CCD').AsString);
        Next;
      end;
    end;

    if CDSet12.IsEmpty then
    begin
      cbb_Licen.Text := Copy(sText,1,Length(sText)-1);
      MessageDlg('검색대상이 없습니다 !', mtWarning, [mbOk], 0);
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

    With CDSet5 do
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
end;

procedure TGA1000S.CDSet2NewRecord(DataSet: TDataSet);
begin
  if Length(CDSetnm.FieldByName('ID').AsString) = 0 then
  begin
    MessageDlg('인사기본정보 사번이 입력이 안되어 있습니다 !', mtWarning, [mbOk], 0);
    if (CDSet2.Modified) or ( CDSet2.State in [dsEdit, dsInsert] ) then
      CDSet2.CancelUpdates;

    Exit;
  end;
end;

procedure TGA1000S.CDSet3NewRecord(DataSet: TDataSet);
begin
  if Length(CDSetnm.FieldByName('ID').AsString) = 0 then
  begin
    MessageDlg('인사기본정보 사번이 입력이 안되어 있습니다 !', mtWarning, [mbOk], 0);
    if (CDSet3.Modified) or ( CDSet3.State in [dsEdit, dsInsert] ) then
      CDSet3.Cancel;
    Exit;
  end;
end;

procedure TGA1000S.CDSet4NewRecord(DataSet: TDataSet);
begin
  if Length(CDSetnm.FieldByName('ID').AsString) = 0 then
  begin
    MessageDlg('인사기본정보 사번이 입력이 안되어 있습니다 !', mtWarning, [mbOk], 0);
    if (CDSet4.Modified) or ( CDSet4.State in [dsEdit, dsInsert] ) then
      CDSet4.CancelUpdates;

    Exit;
  end;
end;

procedure TGA1000S.CDSet5NewRecord(DataSet: TDataSet);
begin
  if Length(CDSetnm.FieldByName('ID').AsString) = 0 then
  begin
    MessageDlg('인사기본정보 사번이 입력이 안되어 있습니다 !', mtWarning, [mbOk], 0);
    if (CDSet5.Modified) or ( CDSet5.State in [dsEdit, dsInsert] ) then
      CDSet5.CancelUpdates;

    Exit;
  end;

  //발행기관을 보건복지부로
  CDSet5.FieldByName('ORGN_CD').Value := '323';

end;

procedure TGA1000S.CDSet7NewRecord(DataSet: TDataSet);
begin
  if Length(CDSetnm.FieldByName('ID').AsString) = 0 then
  begin
    MessageDlg('인사기본정보 사번이 입력이 안되어 있습니다 !', mtWarning, [mbOk], 0);
    if (CDSet7.Modified) or ( CDSet7.State in [dsEdit, dsInsert] ) then
      CDSet7.CancelUpdates;

    Exit;
  end;
end;

procedure TGA1000S.CDSet8NewRecord(DataSet: TDataSet);
begin
  if Length(CDSetnm.FieldByName('ID').AsString) = 0 then
  begin
    MessageDlg('인사기본정보 사번이 입력이 안되어 있습니다 !', mtWarning, [mbOk], 0);
    if (CDSet8.Modified) or ( CDSet8.State in [dsEdit, dsInsert] ) then
      CDSet8.CancelUpdates;

    Exit;
  end;

  CDSet8.FieldByName('THN_JOBTYPE_CD').AsString := CDSetnm.FieldByName('JOBTYPE_CD').AsString;
  CDSet8.FieldByName('THN_POSRK_CD').AsString   := CDSetnm.FieldByName('POSRK_CD').AsString;
  CDSet8.FieldByName('THN_DEPT_CD').AsString    := CDSetnm.FieldByName('DEPT_CD').AsString;
end;

procedure TGA1000S.CDSet9NewRecord(DataSet: TDataSet);
begin
  if Length(CDSetnm.FieldByName('ID').AsString) = 0 then
  begin
    MessageDlg('인사기본정보 사번이 입력이 안되어 있습니다 !', mtWarning, [mbOk], 0);
    if (CDSet9.Modified) or ( CDSet9.State in [dsEdit, dsInsert] ) then
      CDSet9.CancelUpdates;
    Exit;
  end;

  CDSet9.FieldByName('POSRK_CD').AsString := CDSetnm.FieldByName('POSRK_CD').AsString;
  CDSet9.FieldByName('DEPT_CD').AsString := CDSetnm.FieldByName('DEPT_CD').AsString;
end;

procedure TGA1000S.CDSet11NewRecord(DataSet: TDataSet);
begin
  if Length(CDSetnm.FieldByName('ID').AsString) = 0 then
  begin
    MessageDlg('인사기본정보 사번이 입력이 안되어 있습니다 !', mtWarning, [mbOk], 0);
    if (CDSet11.Modified) or ( CDSet11.State in [dsEdit, dsInsert] ) then
      CDSet11.CancelUpdates;
    Exit;
  end;
end;

procedure TGA1000S.EP3UpdateError(DataSet: TClientDataSet;
  E: EDatabaseError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  MessageDlg('입력오류 입니다!', mtWarning, [mbOk], 0);
  Response := rrSkip;
end;

procedure TGA1000S.ed_IDKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      if Length(Trim(ed_ID.Text)) = 0 then
      begin
         MessageDlg('개인번호를 입력하세요 !', mtWarning, [mbOk], 0);
         Exit;
      end;
      bbt_findClick(Sender);
   end;
end;

procedure TGA1000S.DBGrid4DrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if s_INSA_CLS = '2' then
    Exit;
(*
  if (Column.Index = 0) then
  begin
    with (Sender as TDBGrid).Canvas do begin
      Brush.Color := $00CEFFFF;
      FillRect(Rect);
      TextOut(Rect.Left, Rect.Top, Column.Field.AsString);
    end;
  end;
*)
       if ( gdSelected in State ) and (DBGrid4.SelectedIndex = 0) and (not CDSet5.IsEmpty) then
       begin
         cbb_Licen.Text := CDSet5.FieldByName('LIC_NM').AsString;
         with cbb_Licen do begin
           Left    := Rect.Left   + DBGrid4.Left;
           Top     := Rect.Top    + DBGrid4.Top;
           Width   := Rect.Right  - Rect.Left+4;
           cbb_Licen.Visible := True;
           cbb_Licen.SetFocus;
         end;
       end;
end;

procedure TGA1000S.FormKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  //F4 눌렀을때 화면 클리어한다

  if (key = vk_F1)  then
  begin
    pc_1.ActivePage := TabSheet0;
    DBGrid7.SelectedIndex := 0;
    DBGrid7.SetFocus;
  end
  else if (key = vk_F2)  then
  begin
    pc_1.ActivePage := TabSheet1;
    DBGrid1.SelectedIndex := 0;
    DBGrid1.SetFocus;
  end
  else if (key = vk_F3)  then
  begin
    pc_1.ActivePage := TabSheet2;
    DBGrid2.SelectedIndex := 0;
    DBGrid2.SetFocus;
  end
  else if (key = vk_F4)  then
  begin
    pc_1.ActivePage := TabSheet3;
    DBGrid4.SelectedIndex := 0;
    DBGrid4.SetFocus;
  end
  else if (key = vk_F5)  then
  begin
    pc_1.ActivePage := TabSheet4;
    DBGrid6.SelectedIndex := 0;
    DBGrid6.SetFocus;
  end
  else if (key = vk_F6)  then
  begin
    pc_1.ActivePage := TabSheet5;
    DBGrid10.SelectedIndex := 0;
    DBGrid10.SetFocus;
  end
  else if (key = vk_F7)  then
  begin
    pc_1.ActivePage := TabSheet6;
    DBGrid11.SelectedIndex := 0;
    DBGrid11.SetFocus;
  end
  else if (key = vk_F8)  then
  begin
    pc_1.ActivePage := TabSheet7;
    DBGrid3.SelectedIndex := 0;
    DBGrid3.SetFocus;
  end
  else if (key = vk_F9)  then
  begin
    pc_1.ActivePage := TabSheet8;
    dbed_MIL_NO.SetFocus;
  end
  else if (key = vk_F10)  then
  begin

  end
  else if (key = vk_F11)  then
  begin
     bbt_clearClick(Sender);
  end
  else if (key = vk_F12) and (s_INSA_CLS <> '2') then
  begin
    bbt_saveClick(Sender);
  end;

end;

procedure TGA1000S.CDSet2CalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('SERIALNO').AsInteger := DataSet.RecNo;
end;

procedure TGA1000S.DBGrid2DrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if (Column.Index = 0) then
  begin
    with (Sender as TDBGrid).Canvas do begin
      Brush.Color := $00CEFFFF;
      FillRect(Rect);
      TextOut(Rect.Left, Rect.Top, Column.Field.AsString);
    end;
  end;
end;

procedure TGA1000S.DBGrid6DrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if (Column.Index = 0) then
  begin
    with (Sender as TDBGrid).Canvas do begin
      Brush.Color := $00CEFFFF;
      FillRect(Rect);
      TextOut(Rect.Left, Rect.Top, Column.Field.AsString);
    end;
  end;
end;

procedure TGA1000S.DBGrid10DrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
(*
  if (Column.Index = 0) then
  begin
    with (Sender as TDBGrid).Canvas do begin
      Brush.Color := $00CEFFFF;
      FillRect(Rect);
      TextOut(Rect.Left, Rect.Top, Column.Field.AsString);
    end;
  end;
*)  
end;

procedure TGA1000S.DBGrid11DrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
(*
  if (Column.Index = 0) then
  begin
    with (Sender as TDBGrid).Canvas do begin
      Brush.Color := $00CEFFFF;
      FillRect(Rect);
      TextOut(Rect.Left, Rect.Top, Column.Field.AsString);
    end;
  end;
*)
end;

procedure TGA1000S.DBGrid3DrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
(*
  if (Column.Index = 0) then
  begin
    with (Sender as TDBGrid).Canvas do begin
      Brush.Color := $00CEFFFF;
      FillRect(Rect);
      TextOut(Rect.Left, Rect.Top, Column.Field.AsString);
    end;
  end;
*)
end;

procedure TGA1000S.DBGrid7DrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
(*
  if (Column.Index = 0) then
  begin
    with (Sender as TDBGrid).Canvas do begin
      Brush.Color := $00CEFFFF;
      FillRect(Rect);
      TextOut(Rect.Left, Rect.Top, Column.Field.AsString);
    end;
  end;
*)  
end;

procedure TGA1000S.DBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  W: HWnd;
begin
  if (DBGrid1.SelectedIndex = 1) and
     (Key = VK_Return ) then
  begin
    //SimulateKeyDown($80);
    //SimulateKeystroke(VK_DOWN, 0);
    //SimulateKeyUp($80);

    //W := DBGrid1.Handle;
    //PostKeyEx( W, VK_DOWN, [ssAlt], False );
    {
    // 전체 선택
    PostKeyEx( W, Ord('C'), [ssCtrl], False );
    // 클립보드로 복사
    PostKeyEx( W, Ord('C'), [ssShift], False );
    // "C"로 치환
    PostKeyEx( W, VK_RETURN, [], False );
    // 엔터키(새라인)
    PostKeyEx( W, VK_END, [], False );
    // 라인의 끝으로
    PostKeyEx( W, Ord('V'), [ssCtrl], False );
    // 붙여넣기
    }
  end;

  if (Shift = [ssCtrl]) and (Key = VK_Control) then
  begin
    with TDBGrid(Sender) do
    if SelectedIndex < (FieldCount -1) then
      SelectedIndex := SelectedIndex + 1
    else
      SelectedIndex := 0;
    cbb_School.Visible := False;
  end;
end;

procedure TGA1000S.cbb_SchoolKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Shift = [ssCtrl]) and (Key = VK_Control) then
  begin
  {
    With CDSet3 do
    begin
      // 학교
      if (DBGrid1.SelectedIndex = 2) and (cbb_School.ItemIndex >= 0) then
      begin
        Edit;
        FieldByName('SCHOOL_NM_CD').AsString := st_SchoolCd[cbb_School.ItemIndex];
        FieldByName('CODNAME').AsString := cbb_School.Text;
      end
      // 전공
      else if (DBGrid1.SelectedIndex = 5) and (cbb_School.ItemIndex >= 0) then
      begin
        Edit;
        FieldByName('SUBJECT_CD').AsString := st_SchoolCd[cbb_School.ItemIndex];
        FieldByName('SUBJECT_NM').AsString := cbb_School.Text;
      end
      // 부전공
      else if (DBGrid1.SelectedIndex = 6) and (cbb_School.ItemIndex >= 0) then
      begin
        Edit;
        FieldByName('MAJ2_CD').AsString := st_SchoolCd[cbb_School.ItemIndex];
        FieldByName('MAJ2_NM').AsString := cbb_School.Text;
      end;
    end;
  }
    cbb_School.Visible := False;
    cbb_School.DroppedDown;
    with DBGrid1 do
    if SelectedIndex < (FieldCount -1) then
      SelectedIndex := SelectedIndex + 1
    else
      SelectedIndex := 0;

    //cbb_School.Clear;

    //SendMessage(cbb_School.Handle, CB_SHOWDROPDOWN, Integer(False), 0);
    DBGrid1.SetFocus;
  end;
end;

procedure TGA1000S.cbb_LicenKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Shift = [ssCtrl]) and (Key = VK_Control) then
  begin
    With CDSet5 do
    begin
      Edit;

      // 학교
      if (DBGrid4.SelectedIndex = 1) and (cbb_Licen.ItemIndex > 0) then
      begin
        FieldByName('LIC_CD').AsString := st_LicenCD[cbb_Licen.ItemIndex];
        FieldByName('LIC_NM').AsString := cbb_Licen.Text;
      end;
    end;

    cbb_Licen.DroppedDown := False;
    cbb_Licen.Visible := False;
    with DBGrid4 do
    if SelectedIndex < (FieldCount -1) then
      SelectedIndex := SelectedIndex + 1
    else
      SelectedIndex := 0;

    //SendMessage(cbb_Licen.Handle, CB_SHOWDROPDOWN, Integer(False), 0);
    DBGrid4.SetFocus;
  end;
end;

procedure TGA1000S.DBGrid4KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Shift = [ssCtrl]) and (Key = VK_Control) then
  begin
    with DBGrid4 do
    if SelectedIndex < (FieldCount -1) then
      SelectedIndex := SelectedIndex + 1
    else
      SelectedIndex := 0;
    cbb_Licen.Visible := False;
  end;

  if (key = VK_delete) and (DBGrid4.SelectedIndex = 3) then
  begin
      CDSet5.Edit;
      CDSet5.FieldByName('ORGN_CD').Value := '';
      //ShowMessage('ORGN_CD');
  end;


end;

procedure TGA1000S.cbb_DeptKeyPress(Sender: TObject; var Key: Char);
var
  S : array[0..255] of Char;
  sText : String;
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
      //SendMessage(cbb_Dept.Handle, CB_SHOWDROPDOWN, Integer(True), 0);
      //cbb_Dept.ItemIndex := cbb_Dept.Perform(LB_SELECTSTRING, 0, LongInt(@S));
      Key := #0;
    end;
  end;
end;

procedure TGA1000S.cbb_DeptExit(Sender: TObject);
begin
  CDSetnm.Edit;
  if (cbb_Dept.ItemIndex >= 0) then
  begin
    CDSetnm.FieldByName('DEPT_CD').AsString := st_DeptCD[cbb_Dept.ItemIndex];
  end
  else
    CDSetnm.FieldByName('DEPT_CD').AsString := '';
end;

procedure TGA1000S.cbb_Dept2Exit(Sender: TObject);
begin
   CDSetnm.Edit;
   if (cbb_Dept2.ItemIndex >= 0) then
   begin
      CDSetnm.FieldByName('COST_UNT_CD').AsString := st_DeptCD2[cbb_Dept2.ItemIndex];
   end
   else
      CDSetnm.FieldByName('COST_UNT_CD').AsString := '';

   GADMCOS.CDSet_dept.Locate('CCD',st_DeptCd2[cbb_Dept2.ItemIndex],[loCaseInsensitive]);

   if GADMCOS.CDSet_dept.FieldByName('YN').AsString <> 'Y' then
     MessageDlg('현재 사용하지 않는 부서입니다!  확인하십시요', mtWarning, [mbOk], 0);

end;

procedure TGA1000S.cbb_Dept2KeyPress(Sender: TObject; var Key: Char);
var
  S : array[0..255] of Char;
  sText : String;
begin
{  if Key = #13 then
  begin
    if Length(Trim(cbb_Dept2.Text)) = 0 then
      Exit;

    if cbb_Dept2.DroppedDown then
      cbb_Dept2.DroppedDown := False
    else
    begin
      sText := cbb_Dept2.Text;
      StrPCopy(S, sText);
      // LB_SELECTSTRING message는 S(Edit1.Text)에 가장 근접한 list item의
      // index를 리턴한다
      cbb_Dept2.DroppedDown := True;
      //SendMessage(cbb_Dept2.Handle, CB_SHOWDROPDOWN, Integer(True), 0);
      //cbb_Dept2.ItemIndex := cbb_Dept2.Perform(LB_SELECTSTRING, 0, LongInt(@S));
      Key := #0;
    end;
  end;
}
  if Key = #13 then
  begin
    if Length(Trim(cbb_Dept2.Text)) = 0 then
      Exit;
  end;
end;

procedure TGA1000S.DBGrid2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Shift = [ssCtrl]) and (Key = VK_Control) then
  begin
    with TDBGrid(Sender) do
    if SelectedIndex < (FieldCount -1) then
      SelectedIndex := SelectedIndex + 1
    else
      SelectedIndex := 0;
  end;
end;

procedure TGA1000S.DBGrid6KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Shift = [ssCtrl]) and (Key = VK_Control) then
  begin
    with TDBGrid(Sender) do
    if SelectedIndex < (FieldCount -1) then
      SelectedIndex := SelectedIndex + 1
    else
      SelectedIndex := 1;
  end;
end;

procedure TGA1000S.DBGrid10KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Shift = [ssCtrl]) and (Key = VK_Control) then
  begin
    with TDBGrid(Sender) do
    if SelectedIndex < (FieldCount -1) then
      SelectedIndex := SelectedIndex + 1
    else
      SelectedIndex := 0;
  end;
end;

procedure TGA1000S.DBGrid11KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Shift = [ssCtrl]) and (Key = VK_Control) then
  begin
    with TDBGrid(Sender) do
    if SelectedIndex < (FieldCount -1) then
      SelectedIndex := SelectedIndex + 1
    else
      SelectedIndex := 0;
  end;
end;

procedure TGA1000S.DBGrid3KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Shift = [ssCtrl]) and (Key = VK_Control) then
  begin
    with TDBGrid(Sender) do
    if SelectedIndex < (FieldCount -1) then
      SelectedIndex := SelectedIndex + 1
    else
      SelectedIndex := 0;
  end;        
end;

procedure TGA1000S.DBGrid7KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Shift = [ssCtrl]) and (Key = VK_Control) then
  begin
    with TDBGrid(Sender) do
    if SelectedIndex < (FieldCount -1) then
      SelectedIndex := SelectedIndex + 1
    else
      SelectedIndex := 0;
  end;
end;

procedure TGA1000S.bbt_clearClick(Sender: TObject);
begin
//keybd_event
  try
    Screen.Cursor := crHourGlass ;//모래시계시작
    qry_find('',Sender);

    ed_ID.Clear;
    ed_ID.Visible   := True;
    dbed_ID.Visible := False;
    dbed_ID.Enabled := True;

    pc_1.ActivePage := TabSheet0;
    ed_ID.SetFocus;
    pc_1.Visible    := true;
    pc_1.Enabled    := True;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
    //개인번호를 제외한 판넬을 Enabled 시킨다.
    pn_1.Enabled  := False;
    pn_2.Enabled  := False;
    pc_1.Enabled  := False;
  end;
end;

procedure TGA1000S.DBGrid1ColExit(Sender: TObject);
begin
  if (DBGrid1.SelectedIndex = 0) or (DBGrid1.SelectedIndex = 3) or
     (DBGrid1.SelectedIndex = 2) or
     (DBGrid1.SelectedIndex = 4) or (DBGrid1.SelectedIndex = 6) then
    DBGrid1.Options := DBGrid1.Options - [dgAlwaysShowEditor]
  else
    DBGrid1.Options := DBGrid1.Options + [dgAlwaysShowEditor];
end;

procedure TGA1000S.DBGrid1DrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if s_INSA_CLS = '2' then
    Exit;
(*
  if (Column.Index = 0) then
  begin
    with (Sender as TDBGrid).Canvas do begin
      Brush.Color := $00CEFFFF;
      FillRect(Rect);
      TextOut(Rect.Left, Rect.Top, Column.Field.AsString);
    end;
  end;
*)
  if ( gdSelected in State ) and (DBGrid1.SelectedIndex = 1) and (not CDSet3.IsEmpty) then
  begin
    cbb_School.Text := CDSet3.FieldByName('CODNAME').AsString;
    with cbb_School do begin
      Left    := Rect.Left   + DBGrid1.Left;
      Top     := Rect.Top    + DBGrid1.Top;
      Width   := Rect.Right  - Rect.Left+4;
      cbb_School.Visible := True;
      cbb_School.SetFocus;
    end;
  end
  //else if (DBGrid1.SelectedIndex = 5) then
  else if ( gdSelected in State ) and (DBGrid1.SelectedIndex = 4) and (not CDSet3.IsEmpty) then
  //else if ( [] = State ) and (DBGrid1.SelectedIndex = 5) then
  begin
    cbb_School.Text := CDSet3.FieldByName('SUBJECT_NM').AsString;
    with cbb_School do begin
      Left    := Rect.Left   + DBGrid1.Left;
      Top     := Rect.Top    + DBGrid1.Top;
      Width   := Rect.Right  - Rect.Left+4;
      cbb_School.Visible := True;
      cbb_School.SetFocus;
    end;
  end
  else if ( gdSelected in State ) and (DBGrid1.SelectedIndex = 5) and (not CDSet3.IsEmpty) then
  begin
    cbb_School.Text := CDSet3.FieldByName('MAJ2_NM').AsString;
    with cbb_School do begin
      Left    := Rect.Left   + DBGrid1.Left;
      Top     := Rect.Top    + DBGrid1.Top;
      Width   := Rect.Right  - Rect.Left+4;
      cbb_School.Visible := True;
      cbb_School.SetFocus;
    end;
  end;
end;

procedure TGA1000S.DBGrid4ColExit(Sender: TObject);
begin
  DBGrid4.Options := DBGrid4.Options + [dgAlwaysShowEditor];
  DBGrid4.Options := DBGrid4.Options - [dgAlwaysShowEditor];
//
{
  if (DBGrid4.SelectedIndex = 0) or (DBGrid4.SelectedIndex = 2) then
    DBGrid4.Options := DBGrid4.Options-[dgAlwaysShowEditor]
  else
    DBGrid4.Options := DBGrid4.Options+[dgAlwaysShowEditor];
}
end;

procedure PostKeyEx( hWindow: HWnd; key: Word; Const shift: TShiftState; Specialkey: Boolean );
type
  TBuffers = Array [0..1] of TKeyboardState;
var
  pKeyBuffers : ^TBuffers;
  lparam: LongInt;
begin
  if IsWindow( hWindow ) then
   begin
     pKeyBuffers := nil;
     lparam := MakeLong( 0, MapVirtualKey( key, 0 ) );
     if Specialkey then
        lparam := lparam or $1000000;
     New( pKeyBuffers );
     try
       GetKeyboardState( pKeyBuffers^[1] );
       FillChar( pKeyBuffers^[0],Sizeof( TKeyboardState ), 0 );
       if ssShift In shift then
          pKeyBuffers^[0][VK_SHIFT] := $80;
       if ssAlt In shift then
        begin
          pKeyBuffers^[0][VK_MENU] := $80;
          lparam := lparam or $20000000;
        end;
       if ssCtrl in shift then
          pKeyBuffers^[0][VK_CONTROL] := $80;
       if ssLeft in shift then
          pKeyBuffers^[0][VK_LBUTTON] := $80;
       If ssRight  in shift then
          pKeyBuffers^[0][VK_RBUTTON] := $80;
       if ssMiddle in shift then
          pKeyBuffers^[0][VK_MBUTTON] := $80;

       SetKeyboardState( pKeyBuffers^[0] );

       if ssAlt in shift then
        begin
          PostMessage( hWindow, WM_SYSKEYDOWN, key, lparam);
          PostMessage( hWindow, WM_SYSKEYUP, key, lparam or $C0000000);
        end
       else
        begin
          PostMessage( hWindow, WM_KEYDOWN, key, lparam);
          PostMessage( hWindow, WM_KEYUP, key, lparam or $C0000000);
        end;

        Application.ProcessMessages;
        SetKeyboardState( pKeyBuffers^[1] );
     finally
       if pKeyBuffers <> nil then 
          Dispose( pKeyBuffers );
     end; 
  end; 
end; { PostKeyEx }


procedure SimulateKeystroke(VirtualKey: byte;  ScanCode: DWORD);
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

procedure SimulateKeyDown(Key : byte);
begin
 // keybd_event 함수를 사용한 키 down 발생
 keybd_event(Key, 0, 0, 0);
end;

procedure SimulateKeyUp(Key : byte);
begin
 // keybd_event 함수를 사용한 키 up 발생
 keybd_event(Key, 0, KEYEVENTF_KEYUP, 0);
end;

procedure TGA1000S.bbt_zipClick(Sender: TObject);
var
  sString : String;
begin
   if ( ed_dong.Text = '' ) then
      exit;

   Try
     Screen.Cursor := crHourGlass;

     GA9810S := TGA9810S.create(nil);

     GA9810S.CDSetzip.Close;
     GA9810S.CDSetzip.SQL.Clear;

     sString := ' SELECT ZIPCODE, ZIPNM FROM GAZIPNOT '
               +' WHERE ZIPNM LIKE ''%' + Trim(ed_dong.Text) + '%'' '
               +' ORDER BY ZIPNM';

     GA9810S.CDSetzip.SQL.Text := sString;
     GA9810S.CDSetzip.Open;

     Screen.Cursor := crDefault;

     if GA9810S.showModal = mrOk then
     begin
       CDSetnm.Edit;
       CDSetnm.FieldByName('ADDR_ZIP').Value :=  GA9810S.CDSetzip.FieldByName('ZIPCODE').Value ;
     end;

   finally
     GA9810S.Free;
     Screen.Cursor := crDefault;
   end;
end;

procedure TGA1000S.ed_dongKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   //enter 키 눌렀을때
   if ( key = vk_return )  then
      bbt_zipClick(Sender);
end;

procedure TGA1000S.CDSet5BeforeInsert(DataSet: TDataSet);
begin
   cbb_Licen.Visible := False;
   DBGrid4.SelectedIndex := 0;
   DBGrid4.Options := DBGrid4.Options-[dgAlwaysShowEditor];
   DBGrid4.SelectedIndex := 1;
end;

procedure TGA1000S.bbt_update11Click(Sender: TObject);
begin
   if ( dbed_ID.Text = '' ) then
     Exit;

   if (CDSet11.RecordCount = 0) then
   begin
      MessageDlg('수정할 발령사항이 없습니다', mtWarning, [mbOk], 0);
      Exit;
   end;

   if (CDSetnm.Modified) or ( CDSetnm.State in [dsEdit, dsInsert] ) or
     (CDSet2.Modified) or ( CDSet2.State in [dsEdit, dsInsert] ) or
     (CDSet3.Modified) or ( CDSet3.State in [dsEdit, dsInsert] ) or
     (CDSet4.Modified) or ( CDSet4.State in [dsEdit, dsInsert] ) or
     (CDSet5.Modified) or ( CDSet5.State in [dsEdit, dsInsert] ) or
     (CDSet7.Modified) or ( CDSet7.State in [dsEdit, dsInsert] ) or
     (CDSet8.Modified) or ( CDSet8.State in [dsEdit, dsInsert] ) or
     (CDSet9.Modified) or ( CDSet9.State in [dsEdit, dsInsert] ) or
     (CDSet11.Modified) or ( CDSet11.State in [dsEdit, dsInsert] ) then
   begin
      MessageDlg('변경된 내용이 있습니다 ! 변경된 내용을 먼저 저장하세요...', mtWarning, [mbOk], 0);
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

procedure TGA1000S.DBGrid7DblClick(Sender: TObject);
begin
   if s_INSA_CLS <> '2' then
     bbt_update11Click(Sender);
end;

procedure TGA1000S.dbed_NMKeyPress(Sender: TObject; var Key: Char);
begin
   if (Key = #13) and (Length(Trim(dbed_NM.Text)) > 0) then
   begin
        with  SelectQuery do
        begin
          Sql.Clear;
          Sql.Add(' SELECT * FROM GAINSAMT ');
          Sql.Add(' WHERE NM LIKE :IN_NM ||''%'' ');
          Parameters.ParamByName('IN_NM').Value := Trim(dbed_NM.Text) + '%';
          Open;
        end;
        if SelectQuery.RecordCount > 0 then
        begin
          GA1001S := TGA1001S.Create(Self);
          with GA1001S.CDSetnm do
          begin
               Active:= False;
               Parameters.ParamByName('IN_NM').Value := Trim(dbed_NM.Text) + '%';
               Active:= True;
               //동명이인이 있을 경우 화면을 띄운다
               if GA1001S.ShowModal = mrOk then
               begin
                    if dbed_ID.Visible then
                    begin
                         dbed_ID.Text := FieldByName('ID').AsString;
                    end
                    else
                    begin
                         ed_ID.Text   := FieldByName('ID').AsString;
                    end;
                    GA1001S.Free;
                    bbt_findClick(Sender);
               end;
          end;
        end;
   end;
end;

procedure TGA1000S.DBGrid4ColEnter(Sender: TObject);
begin
  if (DBGrid4.SelectedIndex <> 0) and (cbb_Licen.Visible) then
    cbb_Licen.Visible := False;
end;

procedure TGA1000S.DBGrid1ColEnter(Sender: TObject);
begin
  if (DBGrid1.SelectedIndex <> 1) and (DBGrid1.SelectedIndex <> 4) and
     (DBGrid1.SelectedIndex <> 5) and (cbb_School.Visible) then
    cbb_School.Visible := False;
end;

procedure TGA1000S.bbt_deleteClick(Sender: TObject);
var  iResult : integer;
begin
   //recordcount가 0보다 큰경우 삭제가 이루어지도록 설정.
   if CDSetnm.RecordCount > 0 then
   begin
      case MessageDlg('인사기본정보를 삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) of
        mrYes :
        begin
          iResult := CDSetMaster_Delete_Procedure(CDSetnm.FieldByName('ID').AsString);
          if iResult > -1 then
               CDSetnm.Delete;

//          CDSetnm.ApplyUpdates(0);
        end
      end;
   end;
end;

procedure TGA1000S.cbx_YNClick(Sender: TObject);
begin
     CDSet11_Open_Procedure(Trim(dbed_ID.Text));
end;

procedure TGA1000S.cbx_YN2Click(Sender: TObject);
begin
   //근무지이동제외
   CDSet11_Open_Procedure(Trim(dbed_ID.Text));
end;

procedure TGA1000S.dbed_NMClick(Sender: TObject);
begin
   dbed_NM.SelectAll;
end;

procedure TGA1000S.dbed_SSNExit(Sender: TObject);
begin
   //주민등록번호의 유효성을 체크한다.
   //SSNcheck(dbed_SSN.Text);
end;

procedure TGA1000S.dbed_1Exit(Sender: TObject);
begin
   //날짜의 유효성을 체크한다.
   DATEcheck(dbed_1.Text);
end;

procedure TGA1000S.dbed_BRTHExit(Sender: TObject);
begin
   //날짜의 유효성을 체크한다.
   //DATEcheck(dbed_BRTH.Text);
end;

procedure TGA1000S.CDSet91CalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('SERIALNO').AsInteger := DataSet.RecNo;
end;

procedure TGA1000S.dbed_2Exit(Sender: TObject);
begin
   //날짜의 유효성을 체크한다.
   DATEcheck(dbed_2.Text);
end;

procedure TGA1000S.dbed_IN_DTEExit(Sender: TObject);
begin
   //날짜의 유효성을 체크한다.
   //DATEcheck(dbed_IN_DTE.Text);
end;

procedure TGA1000S.CDSet3SCHOLAR_CLS_CDChange(Sender: TField);
begin
   if GADMCOS.CDSet021.FieldByName('YN').AsString <> 'Y' then
     MessageDlg('현재 사용하지 않는 코드입니다! ', mtWarning, [mbOk], 0);
end;

Function TGA1000S.CDSetMaster_Insert_Procedure : integer;
var   i,iResult : integer;
     Sql_Text,nValue : String;
begin
     With SelectQuery do
     begin
          Try
               iResult := 0;
               Sql.Clear;
               Sql.Add('  INSERT INTO  GAINSAMT  (');
               for i := 0 to CDSetnm.FieldCount - 1 do
               begin
                    Sql_Text := '';
                    if CDSetnm.Fields.Fields[i].FieldKind = fkData then
                    begin
                              if i <> 0 then
                                   Sql_Text := Sql_Text + ' ,' + CDSetnm.Fields.Fields[i].FieldName
                              else
                                   Sql_Text := Sql_Text + '  ' + CDSetnm.Fields.Fields[i].FieldName;
                    end;
                    Sql.Add(Sql_Text);
               end;
               Sql.Add(' )  VALUES  (    ');
               for i := 0 to CDSetnm.FieldCount - 1 do
               begin
                    if CDSetnm.Fields.Fields[i].FieldKind = fkData then
                    begin
                         Sql_Text := '';
                         if CDSetnm.Fields.Fields[i].DataType = ftString  then
                         begin
                              if i <> 0 then
                                   Sql_Text := Sql_Text + ', RTRIM(' + '''' + CDSetnm.Fields.Fields[i].AsString + '''' +  ')'
                              else
                                   Sql_Text := Sql_Text + '  RTRIM(' + '''' + CDSetnm.Fields.Fields[i].AsString  + '''' +  ')';
                         end
                         else if CDSetnm.Fields.Fields[i].DataType = ftFloat  then
                         begin
                              if Trim(CDSetnm.Fields.Fields[i].AsString) = '' then
                                   nValue := '0'
                              else
                                   nValue := Trim(CDSetnm.Fields.Fields[i].AsString);
                              if i <> 0 then
                                   Sql_Text := Sql_Text + ' ,' + nValue
                              else
                                   Sql_Text := Sql_Text + '  ' + nValue;
                         end;
                         Sql.Add(Sql_Text);
                    end;
               end;
               Sql.Add(')');
               ExecSql;
               MessageDlg('저장되었습니다 !', mtInformation, [mbOk], 0);
          Except
               iResult := -1;
               MessageDlg('저장되지않았습니다. !', mtInformation, [mbOk], 0);
          end;
     end;
end;

Function TGA1000S.CDSetMaster_UpDate_Procedure : integer;
var   i,iResult : integer;
     Sql_Text,nValue : String;
begin
     With SelectQuery do
     begin
          Try
               iResult := 0;
               Sql.Clear;
               Sql.Add('  UPDATE GAINSAMT SET  ');
               for i := 1 to CDSetnm.FieldCount - 1 do
               begin
                    Sql_Text := '';
                    if CDSetnm.Fields.Fields[i].FieldKind = fkData then
                    begin
                         if CDSetnm.Fields.Fields[i].DataType = ftString  then
                         begin
                              if i <> 0 then
                                   Sql_Text := Sql_Text + ' ,' + CDSetnm.Fields.Fields[i].FieldName +  ' =  RTRIM(' + '''' + CDSetnm.Fields.Fields[i].AsString + '''' +  ')'
                              else
                                   Sql_Text := Sql_Text + '  ' + CDSetnm.Fields.Fields[i].FieldName +  ' =  RTRIM(' + '''' + CDSetnm.Fields.Fields[i].AsString  + '''' +  ') ';
                         end
                         else //if CDSetnm.Fields.Fields[i].DataType = ftFloat  then
                         begin
                              if Trim(CDSetnm.Fields.Fields[i].AsString) = '' then
                                   nValue := '0'
                              else
                                   nValue := Trim(CDSetnm.Fields.Fields[i].AsString);
                              if i <> 0 then
                                   Sql_Text := Sql_Text + ' ,' + CDSetnm.Fields.Fields[i].FieldName +  ' =  ' + nValue
                              else
                                   Sql_Text := Sql_Text + '  ' + CDSetnm.Fields.Fields[i].FieldName +  ' =  ' + nValue;
                         end;
                    end;
                    Sql.Add(Sql_Text);
               end;
               Sql.Add('WHERE ID = ' + '''' + CDSetnm.Fields.Fields[0].AsString + '''' );
               ExecSql;
               MessageDlg('저장되었습니다 !', mtInformation, [mbOk], 0);
          Except
               iResult := -1;
               MessageDlg('저장되지않았습니다. !', mtInformation, [mbOk], 0);
          end;
     end;
end;


Function TGA1000S.CDSetMaster_Delete_Procedure(m_ID : Variant) : integer;
var   i,iResult : integer;
     Sql_Text : String;
begin
     With SelectQuery do
     begin
          Try
               Sql_Text := '';
               iResult := 0;
               Sql.Clear;
               Sql.Add('  DELETE FROM GAINSAMT ');
               Sql.Add(' WHERE ID = ' + '''' + m_ID + '''' );
               ExecSql;
               MessageDlg('삭제되었습니다 !', mtInformation, [mbOk], 0);
          Except
               //FDATAROLLBACKTRANS;
               iResult := -1;
               MessageDlg('삭제되지않았습니다. !', mtInformation, [mbOk], 0);
          end;
     end;
end;

procedure TGA1000S.FormActivate(Sender: TObject);
begin
   if chk_form <> 'ok' then
     exit;

   Screen.Cursor := crsqlwait;

   sysdelay(1);

   st_SchoolCd := TStringList.Create;
   st_LicenCd := TStringList.Create;
   st_DeptCd := TStringList.Create;
   st_DUTYCd := TStringList.Create;

   //직책을 ADD 아이템한다.
   With GADMCOS.CDSet008 do
   begin
      if GADMCOS.CDSet008.Active = False then GADMCOS.CDSet008.Active := True;
      First;
      While Not Eof do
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
   end;end;

procedure TGA1000S.cbb_DUTY1Change(Sender: TObject);
var
  ctrl : TComponent;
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

procedure TGA1000S.cbb_DUTY1Exit(Sender: TObject);
var
  ctrl : TComponent;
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

procedure TGA1000S.cbb_DUTY1KeyPress(Sender: TObject; var Key: Char);
var
  ctrl : TComponent;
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

procedure TGA1000S.DBLookupComboBox11Enter(Sender: TObject);
begin
     Remove_Field := (Sender as TDBLookupCombobox).Field;
end;

procedure TGA1000S.dbed_Lu_DUTY_CD1Enter(Sender: TObject);
var
  ctrl : TComponent;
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

procedure TGA1000S.TabSheet5Show(Sender: TObject);
begin
     with CDSet91 do
     begin
         Close;
         Parameters.ParamByName('ID_IN').Value := Trim(dbed_ID.Text);
         Open;
     end;
end;

procedure TGA1000S.pc_1Change(Sender: TObject);
begin
     if Trim(dbed_ID.Text) <> '' then
     begin
          Case pc_1.ActivePageIndex of
               0 : CDSet11_Open_Procedure(Trim(dbed_ID.Text));
               1 : CDSet3_Open_Procedure(Trim(dbed_ID.Text));
               2 : CDSet4_Open_Procedure(Trim(dbed_ID.Text));
               3 : CDSet5_Open_Procedure(Trim(dbed_ID.Text));
               4 : CDSet7_Open_Procedure(Trim(dbed_ID.Text));
               5 : CDSet8_Open_Procedure(Trim(dbed_ID.Text));
               6 : CDSet9_Open_Procedure(Trim(dbed_ID.Text));
               7 : CDSet10_Open_Procedure(Trim(dbed_ID.Text));
               8 : CDSet2_Open_Procedure(Trim(dbed_ID.Text));
          end;
     end;
end;

procedure TGA1000S.DBGrid7KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    SendMessage(DBGrid7.Handle, WM_KEYDOWN, VK_TAB, 0 );
end;


procedure TGA1000S.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    SendMessage(DBGrid1.Handle, WM_KEYDOWN, VK_TAB, 0 );

end;

procedure TGA1000S.DBGrid2KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    SendMessage(DBGrid2.Handle, WM_KEYDOWN, VK_TAB, 0 );
end;

procedure TGA1000S.DBGrid4KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    SendMessage(DBGrid4.Handle, WM_KEYDOWN, VK_TAB, 0 );
end;

procedure TGA1000S.DBGrid6KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    SendMessage(DBGrid6.Handle, WM_KEYDOWN, VK_TAB, 0 );
end;

procedure TGA1000S.DBGrid10KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    SendMessage(DBGrid10.Handle, WM_KEYDOWN, VK_TAB, 0 );
end;

procedure TGA1000S.DBGrid11KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    SendMessage(DBGrid1.Handle, WM_KEYDOWN, VK_TAB, 0 );
end;

procedure TGA1000S.DBGrid3KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    SendMessage(DBGrid3.Handle, WM_KEYDOWN, VK_TAB, 0 );
end;

procedure TGA1000S.Btn107_IClick(Sender: TObject);
begin
   CDSet9.Append;
   DBGrid11.SetFocus;
   DBGrid11.SelectedIndex := 0;
end;

procedure TGA1000S.CDSet7AfterInsert(DataSet: TDataSet);
begin
     with SelectQuery do
     begin
          Sql.Clear;
          Sql.Add(' SELECT MAX(SEQ) ACOUNT FROM GAWOIWKT ');
          Sql.Add(' WHERE ID = :ID');
          Parameters.ParamByName('ID').Value := CDSetnm.FieldByName('ID').Value;
          Open;
          if RecordCount > 0 then
               CDSet7.FieldByName('SEQ').Value := FieldByName('ACOUNT').AsInteger + 1
          else
               CDSet7.FieldByName('SEQ').Value := 1;
          Close;
     end;
end;

end.


