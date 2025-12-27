//------------------------------------------------------------------------------
// 프로그램명 : 민방위현황인쇄(GA9520S)
// 서버명     :
// 개발일자   : 2004.03.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA9520T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, DBCtrls, Db, DBClient, Mask, ComCtrls, Spin,
  Grids, DBGrids, ADODB;

type
  TGA9520S = class(TForm)
    Panel2: TPanel;
    bbt_close: TBitBtn;
    rg_1: TRadioGroup;
    DS1: TDataSource;
    bbt_Preview: TBitBtn;
    bbt_print: TBitBtn;
    DS2: TDataSource;
    DS3: TDataSource;
    DS4: TDataSource;
    DS5: TDataSource;
    DS6: TDataSource;
    DSnm: TDataSource;
    GB_3: TGroupBox;
    Label4: TLabel;
    Label5: TLabel;
    Label85: TLabel;
    Label81: TLabel;
    Label84: TLabel;
    Label16: TLabel;
    Label6: TLabel;
    Edit1: TEdit;
    Edit2: TEdit;
    dbed_SSN: TDBEdit;
    dbed_DEPT_CD: TDBEdit;
    DTP1: TDateTimePicker;
    GB_6: TGroupBox;
    GB_2: TGroupBox;
    Label1: TLabel;
    GB_4: TGroupBox;
    Label3: TLabel;
    Label7: TLabel;
    Edit3: TEdit;
    Edit4: TEdit;
    DTP2: TDateTimePicker;
    Label9: TLabel;
    sped1: TSpinEdit;
    sped2: TSpinEdit;
    Label10: TLabel;
    Label11: TLabel;
    DTP3: TDateTimePicker;
    Label13: TLabel;
    sped3: TSpinEdit;
    sped4: TSpinEdit;
    Label14: TLabel;
    Label15: TLabel;
    DTP4: TDateTimePicker;
    Label19: TLabel;
    sped5: TSpinEdit;
    sped6: TSpinEdit;
    Label20: TLabel;
    Label21: TLabel;
    DTP5: TDateTimePicker;
    Label22: TLabel;
    sped7: TSpinEdit;
    sped8: TSpinEdit;
    Label23: TLabel;
    Label24: TLabel;
    rdbtn1: TRadioButton;
    rdbtn2: TRadioButton;
    CBoxYear: TComboBox;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    Label8: TLabel;
    ComboBox1: TComboBox;
    Label12: TLabel;
    Label18: TLabel;
    Label25: TLabel;
    Label26: TLabel;
    Label27: TLabel;
    cbx_Jobtype_Cd: TCheckBox;
    cbx_Nm: TCheckBox;
    cbx_Id: TCheckBox;
    pn_Seq1: TPanel;
    pn_Seq3: TPanel;
    cbx_Dept_cd: TCheckBox;
    cbx_Posrk_cd: TCheckBox;
    pn_Seq4: TPanel;
    pn_Seq2: TPanel;
    Label2: TLabel;
    DBEdit3: TDBEdit;
    bbt_delete: TBitBtn;
    DBGrid2: TDBGrid;
    DS5_1: TDataSource;
    CHK1: TCheckBox;
    CHK2: TCheckBox;
    CHK3: TCheckBox;
    CHK4: TCheckBox;
    Label28: TLabel;
    DTP6: TDateTimePicker;
    Bevel1: TBevel;
    GB_7: TGroupBox;
    Label29: TLabel;
    Label32: TLabel;
    Label33: TLabel;
    Label43: TLabel;
    Label44: TLabel;
    Bevel2: TBevel;
    Edit5: TEdit;
    DTP7: TDateTimePicker;
    sped11: TSpinEdit;
    sped12: TSpinEdit;
    DBEdit21: TDBEdit;
    BitBtn1: TBitBtn;
    DBGrid1: TDBGrid;
    DTP8: TDateTimePicker;
    Label30: TLabel;
    sped9: TSpinEdit;
    sped10: TSpinEdit;
    Label31: TLabel;
    Label34: TLabel;
    Label35: TLabel;
    pl_Wait2: TPanel;
    Label17: TLabel;
    Animate1: TAnimate;
    CDSet1: TADOQuery;
    CDSet1TOTALCNT: TIntegerField;
    CDSet1APPCNT: TIntegerField;
    CDSet1NOAPCNT: TIntegerField;
    CDSet1DTE01: TIntegerField;
    CDSet1DTE02: TIntegerField;
    CDSet1DTE03: TIntegerField;
    CDSet1DTE04: TIntegerField;
    CDSet1DTE05: TIntegerField;
    CDSet1YEARCNT: TIntegerField;
    CDSet1CHEMCNT: TIntegerField;
    CDSet1Ca_DTE06: TIntegerField;
    CDSetnm: TADOQuery;
    CDSetnmLu_JOBTYPE_CD: TStringField;
    CDSetnmLu_POSRK_CD: TStringField;
    CDSetnmLu_JOB_CD: TStringField;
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
    CDSetnmBOHUN_ORG: TStringField;
    CDSetnmJIK_CD: TStringField;
    CDSetnmLu_ADDR_ZIP: TStringField;
    CDSetnmLu_DEPT_CD: TStringField;
    CDSetnmCa_ZIPCODE: TStringField;
    CDSet5_1: TADOQuery;
    CDSet5_1Ca_DEPT_CD: TStringField;
    CDSet5_1Lu_ADDR_ZIP: TStringField;
    CDSet5_1Ca_ADDR_ZIP: TStringField;
    CDSet4: TADOQuery;
    CDSet4ID: TStringField;
    CDSet4MILSERVE_SDTE: TStringField;
    CDSet4MILSERVE_EDTE: TStringField;
    CDSet4MIL_CLS_CD: TStringField;
    CDSet4MIL_OJT_CD: TStringField;
    CDSet4RK_CD: TStringField;
    CDSet4MIL_NO: TStringField;
    CDSet4MILDIS_CLS_CD: TStringField;
    CDSet4MIL_NO_CD: TStringField;
    CDSet4SRVCECLS_CD: TStringField;
    CDSet4EXEMP_GRD: TStringField;
    CDSet4EXEMP_DTE: TStringField;
    CDSet4VET_CLS: TStringField;
    CDSet4CALL_UNT_NM: TStringField;
    CDSet4MIL_DIS_UNT: TStringField;
    CDSet4MIL_DIS_ORD: TStringField;
    CDSet4MIL_DIS_DUTY: TStringField;
    CDSet4MIN_JOB_CD: TStringField;
    CDSet4MIN_UNIT_CD: TStringField;
    CDSet4MIN_APP_YN: TStringField;
    CDSet4MIN_CHEM_YN: TStringField;
    CDSet4DTL_DEPT_NM: TStringField;
    CDSet4DONG_CD: TStringField;
    CDSet4APP_JOBTYPE_CD: TStringField;
    CDSet4APP_LIC_CD: TStringField;
    CDSet4APP_LIC_ORG: TStringField;
    CDSet4APP_LIC_YR: TStringField;
    CDSet4VET_IN_DTE: TStringField;
    CDSet4VET_OUT_DTE: TStringField;
    CDSet4MIN_NEW_DTE: TStringField;
    CDSet4MIN_IN_DTE: TStringField;
    CDSet4MIN_OUT_DTE: TStringField;
    CDSet4CALL_MAN_IDTE: TStringField;
    CDSet4CALL_MAN_ODTE: TStringField;
    CDSet4TEL: TStringField;
    CDSet4APP_LIC_NO: TStringField;
    CDSet4FLAG: TStringField;
    CDSet4ADDR_ZIP: TStringField;
    CDSet4ADDR: TStringField;
    CDSet4NM: TStringField;
    CDSet4SSN: TStringField;
    CDSet4DEPT_CD: TStringField;
    CDSet4Ca_ADDR_ZIP: TStringField;
    CDSet4Lu_ADDR_ZIP: TStringField;
    CDSet4Lu_DEPT_CD: TStringField;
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
    CDSet2FLAG: TStringField;
    CDSet2ADDR_ZIP: TStringField;
    CDSet2ADDR: TStringField;
    CDSet2Lu_ADDR_ZIP: TStringField;
    CDSet2Ca_ADDR_ZIP: TStringField;
    CDSet2Lu_MIN_UNIT_CD: TStringField;
    CDSet2NM: TStringField;
    CDSet2SSN: TStringField;
    CDSet2DEPT_CD: TStringField;
    CDSet2Lu_DEPT_CD: TStringField;
    CDSet2Ca_NO: TIntegerField;
    CDSet3: TADOQuery;
    CDSet3ID: TStringField;
    CDSet3MILSERVE_SDTE: TStringField;
    CDSet3MILSERVE_EDTE: TStringField;
    CDSet3MIL_CLS_CD: TStringField;
    CDSet3MIL_OJT_CD: TStringField;
    CDSet3RK_CD: TStringField;
    CDSet3MIL_NO: TStringField;
    CDSet3MILDIS_CLS_CD: TStringField;
    CDSet3MIL_NO_CD: TStringField;
    CDSet3SRVCECLS_CD: TStringField;
    CDSet3EXEMP_GRD: TStringField;
    CDSet3EXEMP_DTE: TStringField;
    CDSet3VET_CLS: TStringField;
    CDSet3CALL_UNT_NM: TStringField;
    CDSet3MIL_DIS_UNT: TStringField;
    CDSet3MIL_DIS_ORD: TStringField;
    CDSet3MIL_DIS_DUTY: TStringField;
    CDSet3MIN_JOB_CD: TStringField;
    CDSet3MIN_UNIT_CD: TStringField;
    CDSet3MIN_APP_YN: TStringField;
    CDSet3MIN_CHEM_YN: TStringField;
    CDSet3DTL_DEPT_NM: TStringField;
    CDSet3DONG_CD: TStringField;
    CDSet3APP_JOBTYPE_CD: TStringField;
    CDSet3APP_LIC_CD: TStringField;
    CDSet3APP_LIC_ORG: TStringField;
    CDSet3APP_LIC_YR: TStringField;
    CDSet3VET_IN_DTE: TStringField;
    CDSet3VET_OUT_DTE: TStringField;
    CDSet3MIN_NEW_DTE: TStringField;
    CDSet3MIN_IN_DTE: TStringField;
    CDSet3MIN_OUT_DTE: TStringField;
    CDSet3CALL_MAN_IDTE: TStringField;
    CDSet3CALL_MAN_ODTE: TStringField;
    CDSet3TEL: TStringField;
    CDSet3APP_LIC_NO: TStringField;
    CDSet3APP_CLS: TStringField;
    CDSet3FLAG: TStringField;
    CDSet3MIN_YR: TIntegerField;
    CDSet3EDIT_ID: TStringField;
    CDSet2MIN_YR: TIntegerField;
    DBEdit1: TEdit;
    DBEdit2: TEdit;
    CDSet5: TADOQuery;
    CDSet5ID: TStringField;
    CDSet5MILSERVE_SDTE: TStringField;
    CDSet5MILSERVE_EDTE: TStringField;
    CDSet5MIL_CLS_CD: TStringField;
    CDSet5MIL_OJT_CD: TStringField;
    CDSet5RK_CD: TStringField;
    CDSet5MIL_NO: TStringField;
    CDSet5MILDIS_CLS_CD: TStringField;
    CDSet5MIL_NO_CD: TStringField;
    CDSet5SRVCECLS_CD: TStringField;
    CDSet5EXEMP_GRD: TStringField;
    CDSet5EXEMP_DTE: TStringField;
    CDSet5VET_CLS: TStringField;
    CDSet5CALL_UNT_NM: TStringField;
    CDSet5MIL_DIS_UNT: TStringField;
    CDSet5MIL_DIS_ORD: TStringField;
    CDSet5MIL_DIS_DUTY: TStringField;
    CDSet5MIN_JOB_CD: TStringField;
    CDSet5MIN_UNIT_CD: TStringField;
    CDSet5MIN_APP_YN: TStringField;
    CDSet5MIN_CHEM_YN: TStringField;
    CDSet5DTL_DEPT_NM: TStringField;
    CDSet5DONG_CD: TStringField;
    CDSet5APP_JOBTYPE_CD: TStringField;
    CDSet5APP_LIC_CD: TStringField;
    CDSet5APP_LIC_ORG: TStringField;
    CDSet5APP_LIC_YR: TStringField;
    CDSet5VET_IN_DTE: TStringField;
    CDSet5VET_OUT_DTE: TStringField;
    CDSet5MIN_NEW_DTE: TStringField;
    CDSet5MIN_IN_DTE: TStringField;
    CDSet5MIN_OUT_DTE: TStringField;
    CDSet5CALL_MAN_IDTE: TStringField;
    CDSet5CALL_MAN_ODTE: TStringField;
    CDSet5TEL: TStringField;
    CDSet5APP_LIC_NO: TStringField;
    CDSet5FLAG: TStringField;
    CDSet5ADDR_ZIP: TStringField;
    CDSet5ADDR: TStringField;
    CDSet5NM: TStringField;
    CDSet5SSN: TStringField;
    CDSet5DEPT_CD: TStringField;
    CDSet5Lu_MIN_UNIT_CD: TStringField;
    CDSet6: TADOQuery;
    CDSet6ID: TStringField;
    CDSet6MILSERVE_SDTE: TStringField;
    CDSet6MILSERVE_EDTE: TStringField;
    CDSet6MIL_CLS_CD: TStringField;
    CDSet6MIL_OJT_CD: TStringField;
    CDSet6RK_CD: TStringField;
    CDSet6MIL_NO: TStringField;
    CDSet6MILDIS_CLS_CD: TStringField;
    CDSet6MIL_NO_CD: TStringField;
    CDSet6SRVCECLS_CD: TStringField;
    CDSet6EXEMP_GRD: TStringField;
    CDSet6EXEMP_DTE: TStringField;
    CDSet6VET_CLS: TStringField;
    CDSet6CALL_UNT_NM: TStringField;
    CDSet6MIL_DIS_UNT: TStringField;
    CDSet6MIL_DIS_ORD: TStringField;
    CDSet6MIL_DIS_DUTY: TStringField;
    CDSet6MIN_JOB_CD: TStringField;
    CDSet6MIN_UNIT_CD: TStringField;
    CDSet6MIN_APP_YN: TStringField;
    CDSet6MIN_CHEM_YN: TStringField;
    CDSet6DTL_DEPT_NM: TStringField;
    CDSet6DONG_CD: TStringField;
    CDSet6APP_JOBTYPE_CD: TStringField;
    CDSet6APP_LIC_CD: TStringField;
    CDSet6APP_LIC_ORG: TStringField;
    CDSet6APP_LIC_YR: TStringField;
    CDSet6VET_IN_DTE: TStringField;
    CDSet6VET_OUT_DTE: TStringField;
    CDSet6MIN_NEW_DTE: TStringField;
    CDSet6MIN_IN_DTE: TStringField;
    CDSet6MIN_OUT_DTE: TStringField;
    CDSet6CALL_MAN_IDTE: TStringField;
    CDSet6CALL_MAN_ODTE: TStringField;
    CDSet6TEL: TStringField;
    CDSet6APP_LIC_NO: TStringField;
    CDSet6FLAG: TStringField;
    CDSet6ADDR_ZIP: TStringField;
    CDSet6ADDR: TStringField;
    CDSet6NM: TStringField;
    CDSet6SSN: TStringField;
    CDSet6DEPT_CD: TStringField;
    CDSet6Lu_MIN_UNIT_CD: TStringField;
    CDSet6Lu_ADDR_ZIP: TStringField;
    CDSet6Lu_DEPT_CD: TStringField;
    CDSet6Ca_ADDR_ZIP: TStringField;
    dbed_ID: TDBEdit;
    dbed_NM: TDBEdit;
    CDSet5_1ID: TStringField;
    CDSet5_1NM: TStringField;
    CDSet5_1SSN: TStringField;
    CDSet5_1DEPT_CD: TStringField;
    CDSet5_1ADDR_ZIP: TStringField;
    CDSet5_1ADDR: TStringField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure bbt_printClick(Sender: TObject);
    procedure rg_1Click(Sender: TObject);
    procedure CDSet2CalcFields(DataSet: TDataSet);
    procedure CDSet6CalcFields(DataSet: TDataSet);
    procedure cbb_DeptClick(Sender: TObject);
    procedure cbb_DeptExit(Sender: TObject);
    procedure cbb_DeptKeyPress(Sender: TObject; var Key: Char);
    procedure dblkcb_DEPTEnter(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure dbed_NMKeyPress(Sender: TObject; var Key: Char);
    procedure CDSetnmCalcFields(DataSet: TDataSet);
    procedure CDSet4CalcFields(DataSet: TDataSet);
    procedure ComboBox1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbx_Dept_cdClick(Sender: TObject);
    procedure DBEdit1KeyPress(Sender: TObject; var Key: Char);
    procedure CDSet5_1CalcFields(DataSet: TDataSet);
    procedure bbt_deleteClick(Sender: TObject);
    procedure DBEdit2KeyPress(Sender: TObject; var Key: Char);
    procedure CDSet2BeforeClose(DataSet: TDataSet);
  private
    st_DeptCd : TStringList;
    sMIN_YR : String;
    gb_cnt : Integer;
    gb_Chk : Boolean;
    Index_String : String;  {출력순서를 받기위한 변수}
        
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA9520S: TGA9520S;

implementation

uses
    GADMCOT,
    GA8950B,
    GA8951B,
    GA8952B,
    GA8953B,
    GA8955B,
    GA8956B,
    GA8958B,
    mUtils
    , GA1001T;

{$R *.DFM}

procedure TGA9520S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GA9520S := nil;
  st_DeptCd.Destroy;
  Action := caFree;
end;

procedure TGA9520S.bbt_closeClick(Sender: TObject);
begin
     GA9520S.Close;
     GA9520S.Free;
end;

procedure TGA9520S.CDSet1CalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('Ca_DTE06').AsInteger := DataSet.FieldByName('YEARCNT').AsInteger-
                                               DataSet.FieldByName('DTE01').AsInteger+
                                               DataSet.FieldByName('DTE02').AsInteger+
                                               DataSet.FieldByName('DTE03').AsInteger+
                                               DataSet.FieldByName('DTE04').AsInteger+
                                               DataSet.FieldByName('DTE05').AsInteger+
                                               DataSet.FieldByName('CHEMCNT').AsInteger;
end;

procedure TGA9520S.bbt_printClick(Sender: TObject);
var
  sString : String;
begin
  if rg_1.ItemIndex = -1 then
  begin
    ShowMessage('출력물을 선택하세요 !');
    Exit;
  end;

  try
    pl_Wait2.Visible := True;
    Screen.Cursor := crHourGlass;

    Application.ProcessMessages;

    Case rg_1.ItemIndex of
    0 : begin
          //--------------------------------------------------------------------
          //	RPC Name	: gaa_sel_GAMILSET9520					|
          //	Description	: 민방위편성현황을 조회한다.				|
          //	Relational Table: GAMILSET						|
          //--------------------------------------------------------------------
          CDSet1.Close;
          CDSet1.SQL.Clear;
          sString := ' SELECT '
                    +'    ISNULL(A.TOTALCNT,0) 	TOTALCNT, '
                    +'    ISNULL(B.APPCNT,0)		APPCNT,   '
                    +'    ISNULL(C.NOAPPCNT,0)	NOAPCNT,  '
                    +'    ISNULL(D.DTE01,0)		  DTE01,    '
                    +'    ISNULL(D.DTE02,0) 		DTE02,    '
                    +'    ISNULL(D.DTE03,0)		  DTE03,    '
                    +'    ISNULL(D.DTE04,0)		  DTE04,    '
                    +'    ISNULL(D.DTE05,0)		  DTE05,    '
                    +'    ISNULL(D.YEARCNT,0)	  YEARCNT,  '
                    +'    ISNULL(E.CHEMCNT,0)	  CHEMCNT   '
                    +' FROM                               '
                    +' (                                  '
                    +'   SELECT                           '
                    +'       COUNT(ID) TOTALCNT           '
                    +'   FROM GAMILSET                    '
                    +'   WHERE MIN_IN_DTE IS NOT NULL     '
                    +'   AND MIN_OUT_DTE IS NULL          '
                    +' ) A,                               '
                    +' (                                  '
                    +'   SELECT                           '
                    +'       COUNT(ID) APPCNT             '
                    +'   FROM GAMILSET                    '
                    +'   WHERE MIN_IN_DTE IS NOT NULL     '
                    +'   AND MIN_OUT_DTE IS NULL          '
                    +'   AND MIN_APP_YN = ''Y''           '
                    +' ) B,                               '
                    +' (                                  '
                    +'   SELECT                           '
                    +'       COUNT(ID) NOAPPCNT           '
                    +'   FROM GAMILSET                    '
                    +'   WHERE MIN_IN_DTE IS NOT NULL     '
                    +'   AND MIN_OUT_DTE IS NULL          '
                    +'   AND MIN_APP_YN <> ''Y''          '
                    +' ) C,                               '
                    +' (                                  '
                    +'   SELECT                           '
                    +'         ISNULL(SUM(CASE MIN_YR WHEN 1 THEN 1 END), 0)	DTE01, '
                    +'         ISNULL(SUM(CASE MIN_YR WHEN 2 THEN 1 END), 0)	DTE02, '
                    +'         ISNULL(SUM(CASE MIN_YR WHEN 3 THEN 1 END), 0)	DTE03, '
                    +'         ISNULL(SUM(CASE MIN_YR WHEN 4 THEN 1 END), 0)	DTE04, '
                    +'         ISNULL(SUM(CASE MIN_YR WHEN 5 THEN 1 END), 0)	DTE05, '
                    +'         COUNT(ID) YEARCNT          '
                    +'   FROM                             '
                    +'     GAMILSET                       '
                    +'   WHERE MIN_IN_DTE IS NOT NULL     '
                    +'   AND MIN_OUT_DTE IS NULL          '
                    +'   AND MIN_CHEM_YN <> ''Y''         '
                    +'   AND MIN_YR IS NOT NULL           '
                    +' ) D,                               '
                    +' (                                  '
                    +'   SELECT                           '
                    +'       COUNT(ID) CHEMCNT            '
                    +'   FROM GAMILSET                    '
                    +'   WHERE MIN_IN_DTE IS NOT NULL     '
                    +'   AND MIN_OUT_DTE IS NULL          '
                    +'   AND MIN_CHEM_YN = ''Y''          '
                    +' ) E';

          CDSet1.SQL.Text := sString;
          CDSet1.Open;

          if CDSet1.IsEmpty then
          begin
            pl_Wait2.Visible := False;
            Screen.Cursor := crDefault;
            ShowMessage('출력할 내용이 없습니다 !');
            Exit;
          end;

          if GADMCOS.CDSet_Sysdate.Active = False then
            GADMCOS.CDSet_Sysdate.Active := True;

          GA8950R := TGA8950R.create(Application);
          GA8950R.QRLabel_DTE01.Caption := '('+GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value+'년)';
          GA8950R.QRLabel_DTE02.Caption := '('+IntToStr(StrToInt(GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value)-1)+'년)';
          GA8950R.QRLabel_DTE03.Caption := '('+IntToStr(StrToInt(GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value)-2)+'년)';
          GA8950R.QRLabel_DTE04.Caption := '('+IntToStr(StrToInt(GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value)-3)+'년)';
          GA8950R.QRLabel_DTE05.Caption := '('+IntToStr(StrToInt(GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value)-4)+'년)';
          GA8950R.QRLabel_DTE06.Caption := '('+IntToStr(StrToInt(GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value)-5)+'년)';

          if (Sender as TBitBtn).Tag = 1 then
          begin
            Screen.Cursor := crDefault;
            GA8950R.QuickRep1.preview;
          end  
          else if (Sender as TBitBtn).Tag = 2 then
            GA8950R.QuickRep1.Print;

          GA8950R.Close;
        end;
    1 : begin
          sString := '';
          //--------------------------------------------------------------------
          //	RPC Name	: gaa_sel_GAMILSET9521					|
          //	Description	: 민방위대원연명부를조회한다.			|
          //	Relational Table: GAMILSET						|
          //--------------------------------------------------------------------
          gb_Chk := True;

          sString := ' SELECT '
                    +'    A.ID			        ID,	            '  //*개인번호*/
                    +'    A.MILSERVE_SDTE		MILSERVE_SDTE,	'	//*복무기간from*/
                    +'    A.MILSERVE_EDTE		MILSERVE_EDTE,	'	//*복무기간to*/
                    +'    A.MIL_CLS_CD		  MIL_CLS_CD,		  '  //*군별코드*/
                    +'    A.MIL_OJT_CD		  MIL_OJT_CD,		  '  //*병과주특기코드*/
                    +'    A.RK_CD			      RK_CD,		      '  //*계급코드*/
                    +'    A.MIL_NO		      MIL_NO,		      '  //*군번*/
                    +'    A.MILDIS_CLS_CD		MILDIS_CLS_CD,	'	//*제대구분코드*/
                    +'    A.MIL_NO_CD		    MIL_NO_CD,		  '  //*병역미필사유코드*/
                    +'    A.SRVCECLS_CD		  SRVCECLS_CD,		'  //*역종코드*/
                    +'    A.EXEMP_GRD		    EXEMP_GRD,		  '  //*면제등급*/
                    +'    A.EXEMP_DTE		    EXEMP_DTE,		  '  //*면제일자*/
                    +'    A.VET_CLS		      VET_CLS,		    '  //*예비군동원구분*/
                    +'    A.CALL_UNT_NM		CALL_UNT_NM,		  '  //*동원소집부대명*/
                    +'    A.MIL_DIS_UNT		MIL_DIS_UNT,		  '  //*전역시부대명*/
                    +'    A.MIL_DIS_ORD		MIL_DIS_ORD,		  '  //*전역명령근거*/
                    +'    A.MIL_DIS_DUTY		MIL_DIS_DUTY,		'  //*전역시복무직책*/
                    +'    A.MIN_JOB_CD		MIN_JOB_CD,		    '  //*민방위동원인력용직종코드*/
                    +'    A.MIN_UNIT_CD		MIN_UNIT_CD,		  '  //*민방위부대편성코드*/
                    +'    A.MIN_APP_YN		MIN_APP_YN,		    '  //*민방위지원여부*/
                    +'    A.MIN_CHEM_YN		MIN_CHEM_YN,		  '  //*민방위화생방여부*/
                    +'    A.DTL_DEPT_NM		DTL_DEPT_NM,		  '  //*상세부서명*/
                    +'    A.DONG_CD		    DONG_CD,		      '  //*주소행정동코드*/
                    +'    A.APP_JOBTYPE_CD	APP_JOBTYPE_CD,	'	//*자원직종코드*/
                    +'    A.APP_LIC_CD		APP_LIC_CD,		    '  //*자원자격면허코드*/
                    +'    A.APP_LIC_ORG		APP_LIC_ORG,		  '  //*자원자격면허발행기관*/
                    +'    A.APP_LIC_YR		APP_LIC_YR,		    '  //*자원자격면허취득년도*/
                    +'    A.VET_IN_DTE		VET_IN_DTE,		    '  //*예비군전입일자*/
                    +'    A.VET_OUT_DTE		VET_OUT_DTE,		  '  //*예비군전출일자*/
                    +'    A.MIN_NEW_DTE		MIN_NEW_DTE,		  '  //*민방위신규편성일자*/
                    +'    A.MIN_IN_DTE		MIN_IN_DTE,		    '  //*민방위전입일자*/
                    +'    A.MIN_OUT_DTE		MIN_OUT_DTE,		  '  //*민방위전출일자*/
                    +'    A.CALL_MAN_IDTE	CALL_MAN_IDTE,		'  //동원인력전입일자*/
                    +'    A.CALL_MAN_ODTE	CALL_MAN_ODTE,    '
                    +'    A.TEL			      TEL,              '
                    +'    A.APP_LIC_NO		APP_LIC_NO,       '
                    +'    A.FLAG			    FLAG,             '
                    +'    A.MIN_YR		    MIN_YR,           '
                    +'    B.ADDR_ZIP      ADDR_ZIP,         '
                    +'    B.ADDR   			  ADDR,             '
                    +'    B.NM      			NM,               '
                    +'    B.SSN		    	  SSN,              '
                    +'    B.DEPT_CD       DEPT_CD           '
                    +' FROM GAMILSET A, GAINSAMT B          '
                    +' WHERE A.ID = B.ID ';
                            //연차
             if CBoxYear.ItemIndex = 9 then
               sString := sString + ' AND A.MIN_YR >= 9 '
             else if CBoxYear.ItemIndex <> 0 then
               sString := sString + ' AND A.MIN_YR = ' + IntToStr(CBoxYear.ItemIndex) + '';

             sString := sString + ' AND MIN_IN_DTE IS NOT NULL ';
             sString := sString + ' AND MIN_OUT_DTE IS NULL ';
             sString := sString + ' ORDER BY A.MIN_YR, A.ID';

          CDSet2.SQL.Text := sString;
          CDSet2.Open;

          gb_Chk := False;

          if CDSet2.IsEmpty then
          begin
            pl_Wait2.Visible := False;
            Screen.Cursor := crDefault;
            ShowMessage('출력할 내용이 없습니다 !');
            Exit;
          end;

          GA8951R := TGA8951R.create(Application);

          if CBoxYear.ItemIndex = 0 then
          begin
            GA8951R.QRGroup1.Enabled := True;
          end
          else if CBoxYear.ItemIndex = 9 then
          begin
            GA8951R.QRGroup1.Enabled := True;
          end
          else
          begin
            GA8951R.QRGroup1.Enabled := False;
          end;

          if (Sender as TBitBtn).Tag = 1 then
          begin
            Screen.Cursor := crDefault;
            GA8951R.QuickRep1.preview;
          end  
          else if (Sender as TBitBtn).Tag = 2 then
            GA8951R.QuickRep1.Print;

          GA8951R.Close;

        end;
    2 :
        begin
          if CDSetnm.IsEmpty then
          begin
            pl_Wait2.Visible := False;
            Screen.Cursor := crDefault;
            ShowMessage('성명을 입력한 후 Enter키를 누르십시오. !');
            dbed_NM.SetFocus;
            Exit;
          end;

          GA8955R := TGA8955R.create(Application);
          GA8955R.QRLabel22.Caption := Edit1.Text;
          GA8955R.QRLabel23.Caption := Edit2.Text;

          if Length(CDSet3.FieldByName('MIN_OUT_DTE').AsString) > 0 then
          begin
            GA8955R.QRLabel25.Caption := '민방위대원 이동 통보서';
            GA8955R.QRLabel21.Caption := '아래와 같이 이동되었기에 통보합니다.';
            GA8955R.QRLabel7.Caption := '이동';
            GA8955R.QRLabel28.Caption := InsertBar(CDSet3.FieldByName('MIN_OUT_DTE').AsString);
          end
          else
          begin
            GA8955R.QRLabel25.Caption := '민방위대원 편성 통보서';
            GA8955R.QRLabel21.Caption := '아래와 같이 편성되었기에 통보합니다.';
            GA8955R.QRLabel7.Caption := '편성';
            GA8955R.QRLabel28.Caption := InsertBar(CDSet3.FieldByName('MIN_IN_DTE').AsString);
          end;

          // 이동사항
          if Length(CDSet3.FieldByName('MIN_OUT_DTE').AsString) > 0 then
            GA8955R.QRLabel24.Caption := ComboBox1.Text
          else
            GA8955R.QRLabel24.Caption := '';
            
          sString := DateToStr2(DTP1.Date);
          GA8955R.QRLabel_DTE.Caption := Copy(sString,1,4)+'년 '+Copy(sString,5,2)+'월 '+Copy(sString,7,2)+'일';

          if RadioButton1.Checked then
          begin
            GA8955R.QRLabel26.Caption := '○';
            GA8955R.QRLabel27.Caption := '';
          end
          else
          begin
            GA8955R.QRLabel27.Caption := '○';
            GA8955R.QRLabel26.Caption := '';
          end;

          if (Sender as TBitBtn).Tag = 1 then
          begin
            Screen.Cursor := crDefault;
            GA8955R.QuickRep1.preview;
          end
          else if (Sender as TBitBtn).Tag = 2 then
            GA8955R.QuickRep1.Print;

          GA8955R.Close;
        end;

    3 :
        begin
          if Length(Trim(Edit3.Text)) = 0 then
          begin
            pl_Wait2.Visible := False;
            Screen.Cursor := crDefault;
            ShowMessage('소집장소를 입력하세요 !');
            Exit;
          end;

          if CDSet5_1.IsEmpty then
          begin
            pl_Wait2.Visible := False;
            Screen.Cursor := crDefault;
            ShowMessage('출력할 내용이 없습니다 !');
            Exit;
          end;

          GA8956R := TGA8956R.create(Application);

          if rdbtn1.Checked then
          begin
            if CHK1.Checked then
            begin
              GA8956R.QRLabel49.Caption := InsertBar(DateToStr2(DTP2.Date));
              GA8956R.QRLabel50.Caption := sped1.Text;
              GA8956R.QRLabel51.Caption := sped2.Text;
            end
            else
            begin
              GA8956R.QRLabel49.Caption := '';
              GA8956R.QRLabel50.Caption := '';
              GA8956R.QRLabel51.Caption := '';
            end;

            if CHK2.Checked then
            begin
              GA8956R.QRLabel55.Caption := InsertBar(DateToStr2(DTP3.Date));
              GA8956R.QRLabel56.Caption := sped3.Text;
              GA8956R.QRLabel57.Caption := sped4.Text;
            end
            else
            begin
              GA8956R.QRLabel55.Caption := '';
              GA8956R.QRLabel56.Caption := '';
              GA8956R.QRLabel57.Caption := '';
            end;

            GA8956R.QRLabel52.Caption := '';
            GA8956R.QRLabel53.Caption := '';
            GA8956R.QRLabel54.Caption := '';
            GA8956R.QRLabel58.Caption := '';
            GA8956R.QRLabel59.Caption := '';
            GA8956R.QRLabel60.Caption := '';
          end
          else
          begin
            if CHK3.Checked then
            begin
              GA8956R.QRLabel52.Caption := InsertBar(DateToStr2(DTP4.Date));
              GA8956R.QRLabel53.Caption := sped5.Text;
              GA8956R.QRLabel54.Caption := sped6.Text;
            end
            else
            begin
              GA8956R.QRLabel52.Caption := '';
              GA8956R.QRLabel53.Caption := '';
              GA8956R.QRLabel54.Caption := '';
            end;

            if CHK4.Checked then
            begin
              GA8956R.QRLabel58.Caption := InsertBar(DateToStr2(DTP5.Date));
              GA8956R.QRLabel59.Caption := sped7.Text;
              GA8956R.QRLabel60.Caption := sped8.Text;
            end
            else
            begin
              GA8956R.QRLabel58.Caption := '';
              GA8956R.QRLabel59.Caption := '';
              GA8956R.QRLabel60.Caption := '';
            end;

            GA8956R.QRLabel49.Caption := '';
            GA8956R.QRLabel50.Caption := '';
            GA8956R.QRLabel51.Caption := '';
            GA8956R.QRLabel55.Caption := '';
            GA8956R.QRLabel56.Caption := '';
            GA8956R.QRLabel57.Caption := '';
          end;

          GA8956R.QRLabel26.Caption := Copy(DateToStr2(DTP6.Date),1,4)+'년 '+
                                       Copy(DateToStr2(DTP6.Date),5,2)+'월 '+
                                       Copy(DateToStr2(DTP6.Date),7,2)+'일';
          GA8956R.QRLabel61.Caption := Edit3.Text;
          GA8956R.QRLabel62.Caption := Edit4.Text;

          if (Sender as TBitBtn).Tag = 1 then
          begin
            Screen.Cursor := crDefault;
            GA8956R.QuickRep1.preview;
          end  
          else if (Sender as TBitBtn).Tag = 2 then
            GA8956R.QuickRep1.Print;

          GA8956R.Close;
        end;
    4 :
        begin
          if Length(Trim(Edit5.Text)) = 0 then
          begin
            pl_Wait2.Visible := False;
            Screen.Cursor := crDefault;
            ShowMessage('소집장소를 입력하세요 !');
            Exit;
          end;

          if CDSet5_1.IsEmpty then
          begin
            pl_Wait2.Visible := False;
            Screen.Cursor := crDefault;
            ShowMessage('출력할 내용이 없습니다 !');
            Exit;
          end;

          GA8958R := TGA8958R.create(Application);

          GA8958R.QRLabel49.Caption := InsertBar(DateToStr2(DTP7.Date))+' '+sped9.Text;
          GA8958R.QRLabel1.Caption := InsertBar(DateToStr2(DTP7.Date))+' '+sped10.Text;
          GA8958R.QRLabel2.Caption := sped11.Text;
          GA8958R.QRLabel3.Caption := sped12.Text;
          GA8958R.QRLabel13.Caption := Edit5.Text;

          GA8958R.QRLabel4.Caption := InsertBar(DateToStr2(DTP8.Date));

          if (Sender as TBitBtn).Tag = 1 then
          begin
            Screen.Cursor := crDefault;
            GA8958R.QuickRep1.preview ;
          end
          else if (Sender as TBitBtn).Tag = 2 then
            GA8958R.QuickRep1.Print;

          GA8958R.Close;
        end;
    5 : begin
          CDSet5.Active := False;
          //--------------------------------------------------------------------
          //	RPC Name	: gaa_sel_GAMILSET9524					|
          //	Description	: 민방위부대편성표를조회한다.			|
          //	Relational Table: GAMILSET						|
          //--------------------------------------------------------------------
          CDSet5.Active := True;

          if CDSet5.IsEmpty then
          begin
            pl_Wait2.Visible := False;
            ShowMessage('출력할 내용이 없습니다 !');
            Exit;
          end;
          GA8952R := TGA8952R.create(Application);
          GA8952R.QRLabel_DTE.Caption := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value+'-'+
                                         GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value+'-'+
                                         GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value;

          if (Sender as TBitBtn).Tag = 1 then
          begin
            Screen.Cursor := crDefault;
            GA8952R.QuickRep1.preview ;
          end
          else if (Sender as TBitBtn).Tag = 2 then
            GA8952R.QuickRep1.Print;

          GA8952R.Close;
        end;
    6 : begin
          sString := '';
          //--------------------------------------------------------------------
          //	RPC Name	: gaa_sel_GAMILSET9525					|
          //	Description	: 민방위대원연명부를조회한다.			|
          //	Relational Table: GAMILSET						|
          //--------------------------------------------------------------------
          CDSet6.Close;
          CDSet6.SQL.Clear;
          
          sString := ' SELECT  '
                    +'    A.*, '
                    +'    B.ADDR_ZIP		ADDR_ZIP, '
                    +'    B.ADDR			  ADDR,     '
                    +'    B.NM			    NM,       '
                    +'    B.SSN			    SSN,      '
                    +'    B.DEPT_CD		  DEPT_CD   '
                    +' FROM GAMILSET A, GAINSAMT B '
                    +' WHERE A.ID = B.ID          '
                    +' AND A.MIN_IN_DTE IS NOT NULL '
                    +' AND A.MIN_OUT_DTE IS NULL';

            if Index_String <> '' then
              sString := sString + ' ORDER BY ' + Index_String;

          CDSet6.SQL.Text := sString;
          CDSet6.Open;

          if CDSet6.IsEmpty then
          begin
            pl_Wait2.Visible := False;
            Screen.Cursor := crDefault;
            ShowMessage('출력할 내용이 없습니다 !');
            Exit;
          end;

          GA8953R := TGA8953R.create(Application);
          {출력순서를 레포트에 보여주는 부분}
          GA8953R.qrlb_Sequence.Caption := pn_Seq1.Caption+'  '
                                    +pn_Seq2.Caption+'  '
                                    +pn_Seq3.Caption+'  '
                                    +pn_Seq4.Caption;

          GA8953R.QRLabel_DTE.Caption := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value+'-'+
                                         GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value+'-'+
                                         GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value;

          if (Sender as TBitBtn).Tag = 1 then
          begin
            Screen.Cursor := crDefault;
            GA8953R.QuickRep1.preview ;
          end
          else if (Sender as TBitBtn).Tag = 2 then
            GA8953R.QuickRep1.Print;

          GA8953R.Close;
        end;
    end;

  finally
    Screen.Cursor := crDefault;
    pl_Wait2.Visible := False;
  end;
end;

procedure TGA9520S.rg_1Click(Sender: TObject);
begin
  GB_2.Visible := False;
  GB_3.Visible := False;
  GB_6.Visible := False;
  GB_7.Visible := False;
  GB_4.Visible := False;

  Case rg_1.ItemIndex of
    1 : begin
          GB_2.Visible := True;
        end;
    2 : begin
          GB_3.Visible := True;
        end;
    3 : begin
          GB_4.Visible := True;
        end;
    4 : begin
          GB_7.Visible := True;
        end;
    6 : begin
          GB_6.Visible := True;
        end;
  end;
end;

procedure TGA9520S.CDSet2CalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('Ca_ADDR_ZIP').AsString := DataSet.FieldByName('Lu_ADDR_ZIP').AsString+' '+
                                                 DataSet.FieldByName('ADDR').AsString;

  if gb_Chk = False then
    Exit;

  if sMIN_YR <> DataSet.FieldByName('MIN_YR').AsString then
  begin
    gb_cnt := 1;
    sMIN_YR := DataSet.FieldByName('MIN_YR').AsString;
  end;
  
  DataSet.FieldByName('Ca_NO').AsInteger := gb_cnt;
  inc(gb_cnt);
end;

procedure TGA9520S.CDSet6CalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('Ca_ADDR_ZIP').AsString := DataSet.FieldByName('Lu_ADDR_ZIP').AsString+' '+
                                                 DataSet.FieldByName('ADDR').AsString;
end;

procedure TGA9520S.cbb_DeptClick(Sender: TObject);
begin
{  if (cbb_Dept.ItemIndex >= 0) then
  begin
    dblkcb_DEPT.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];
  end;
}
end;

procedure TGA9520S.cbb_DeptExit(Sender: TObject);
begin
{
  if cbb_Dept.ItemIndex >= 0 then
    dblkcb_DEPT.KeyValue := st_DeptCD[cbb_Dept.ItemIndex]
  else
    dblkcb_DEPT.KeyValue := '';
    
  cbb_Dept.Visible := False;
  dblkcb_DEPT.Visible := True;
}
end;

procedure TGA9520S.cbb_DeptKeyPress(Sender: TObject; var Key: Char);
begin
{
  if Key = #13 then
  begin
    if Length(Trim(cbb_Dept.Text)) = 0 then
      Exit;

    if cbb_Dept.DroppedDown then
    begin
      if cbb_Dept.ItemIndex >= 0 then
      begin
        dblkcb_DEPT.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];
      end;
      cbb_Dept.DroppedDown := False;
    end
    else
    begin
      cbb_Dept.DroppedDown := True;
      Key := #0;
    end;
  end;
  }
end;

procedure TGA9520S.dblkcb_DEPTEnter(Sender: TObject);
begin
{
  if (dblkcb_DEPT.KeyValue <> null) then
  begin
    cbb_Dept.ItemIndex := st_DeptCd.IndexOf(dblkcb_DEPT.KeyValue);
  end
  else
    cbb_Dept.ItemIndex := -1;
  cbb_Dept.Visible := True;
  dblkcb_DEPT.Visible := False;
  cbb_Dept.SetFocus;
}
end;

procedure TGA9520S.FormCreate(Sender: TObject);
begin
  try
    Screen.Cursor := crSqlWait;

    with GADMCOS do
    begin
      if CDSet_Sysdate.Active = False then
        CDSet_Sysdate.Active := True;

      DTP1.Date := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
      DTP2.Date := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
      DTP3.Date := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
      DTP4.Date := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
      DTP5.Date := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
      DTP6.Date := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
      DTP7.Date := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
      DTP8.Date := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
    end;

    st_DeptCd := TStringList.Create;

    CBoxYear.ItemIndex := 0;
    sMIN_YR := '';
    gb_cnt := 1;

    {
    With GADMCOS.CDSet099 do
    begin
      First;
      While Not Eof do
      begin
        cbb_Dept.Items.Add(FieldByName('CODNAME').AsString);
        st_DeptCd.Add(FieldByName('CCD').AsString);
        Next;
      end;
    end;
    }

    CDSetnm.Active := False;
    CDSetnm.Parameters.ParamByName('IN_ID').Value := '1';
    CDSetnm.Active := True;

    //--------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GAMILSET9523					|
    //	Description	: 교육훈련소집통지서를 조회한다.			|
    //	Relational Table: GAMILSET						|
    //--------------------------------------------------------------------------
    CDSet4.Active := False;
    CDSet4.Parameters.ParamByName('IN_ID').Value := '1';
    CDSet4.Active := True;

    CDSet5_1.Active := False;
    CDSet5_1.Parameters.ParamByName('IN_ID').Value := '1';
    CDSet5_1.Active := True;

  finally
    Screen.Cursor := crDefault;
  end;    
end;

procedure TGA9520S.dbed_NMKeyPress(Sender: TObject; var Key: Char);
var
  sID, sString : String;
begin
  if Key <> #13 then
    Exit;

  try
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
              +'WHERE NM LIKE ''' + Trim(dbed_NM.Text)+'%''';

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
      dbed_ID.Text := GA1001S.CDSetnm.FieldByName('ID').AsString;
      dbed_NM.Text := GA1001S.CDSetnm.FieldByName('NM').AsString;
      GA1001S.Free;
      Exit;
    end;
    //동명이인이 있을 경우 화면을 띄운다
    if GA1001S.ShowModal = mrOk then
    begin
      CDSetnm.Edit;
      dbed_ID.Text := GA1001S.CDSetnm.FieldByName('ID').AsString;
      dbed_NM.Text := GA1001S.CDSetnm.FieldByName('NM').AsString;
      GA1001S.Free;
    end;

    sID := dbed_ID.Text;

    CDSetnm.Active := False;
    CDSetnm.Parameters.ParamByName('IN_ID').Value := sID;
    CDSetnm.Active := True;

    if CDSetnm.IsEmpty then
    begin
      Screen.Cursor := crDefault;
      ShowMessage('인사정보에 입력되지 않은 사번입니다 !');
    end;

    //--------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GAMILSET					|
    //	Description	: 병역예비군민방위동원사항테이블을 조회한다.		|
    //	Relational Table: GAMILSET						|
    //--------------------------------------------------------------------
    CDSet3.Active:= False;   //(인사기본정보)
    CDSet3.Parameters.ParamByName('IN_ID').Value := Trim(sID);
    CDSet3.Active:= True;    //(인사기본정보)

    if CDSet3.IsEmpty then
    begin
      Screen.Cursor := crDefault;
      ShowMessage('민방위정보에 입력되지 않은 사번입니다 !');
    end;

    dbed_ID.SelectAll;
    dbed_ID.SetFocus;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9520S.CDSetnmCalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('Ca_ZIPCODE').AsString := DataSet.FieldByName('Lu_ADDR_ZIP').AsString+' '+
                                                DataSet.FieldByName('ADDR').AsString;
end;

procedure TGA9520S.CDSet4CalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('Ca_ADDR_ZIP').AsString := DataSet.FieldByName('Lu_ADDR_ZIP').AsString+' '+
                                                 DataSet.FieldByName('ADDR').AsString;
end;

procedure TGA9520S.ComboBox1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_DELETE then
    ComboBox1.ItemIndex := -1;
end;

procedure TGA9520S.cbx_Dept_cdClick(Sender: TObject);
var
  i,j : Shortint;
  arr_Pn : Array[1..4, 1..2] of String; {출력순서를 저장하는 배열}
  SeqCaption, SeqName : String;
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

procedure TGA9520S.DBEdit1KeyPress(Sender: TObject; var Key: Char);
var
  sID, sString : String;
begin
  if Key <> #13 then
    Exit;

  if Length(DBEdit1.Text) = 0 then
    Exit;

  Try
    Screen.Cursor := crSqlWait;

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
              +'WHERE NM LIKE ''' + Trim(DBEdit1.Text)+'%''';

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
      DBEdit1.Text := GA1001S.CDSetnm.FieldByName('ID').AsString;
      GA1001S.Free;
    end;
    //동명이인이 있을 경우 화면을 띄운다
    if GA1001S.ShowModal = mrOk then
    begin
      DBEdit1.Text := GA1001S.CDSetnm.FieldByName('ID').AsString;
      GA1001S.Free;
    end;

    sID := DBEdit1.Text;

    CDSet4.Active := False;
    CDSet4.Parameters.ParamByName('IN_ID').Value := Trim(DBEdit1.Text);
    CDSet4.Active := True;

    if CDSet4.IsEmpty then
    begin
      Screen.Cursor := crDefault;
      ShowMessage('민방위대상에 입력이 안되었습니다 !');
      dbedit1.SelectAll;
      dbedit1.SetFocus;
      Exit;
    end;

    if CDSet5_1.Locate('ID', DBEdit1.Text, []) then
    begin
      ShowMessage('입력된 사번입니다 !');
      DBEdit1.SelectAll;
      DBEdit1.SetFocus;
      Exit;
    end;

    CDSet5_1.Append;
    CDSet5_1.FieldByName('ID').AsString := CDSet4.FieldByName('ID').AsString;
    CDSet5_1.FieldByName('DEPT_CD').AsString := CDSet4.FieldByName('DEPT_CD').AsString;
    CDSet5_1.FieldByName('NM').AsString := CDSet4.FieldByName('NM').AsString;
    CDSet5_1.FieldByName('SSN').AsString := CDSet4.FieldByName('SSN').AsString;
    CDSet5_1.FieldByName('ADDR_ZIP').AsString := CDSet4.FieldByName('ADDR_ZIP').AsString;
    CDSet5_1.FieldByName('ADDR').AsString := CDSet4.FieldByName('ADDR').AsString;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9520S.CDSet5_1CalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('Ca_ADDR_ZIP').AsString := DataSet.FieldByName('Lu_ADDR_ZIP').AsString+' '+
                                                 DataSet.FieldByName('ADDR').AsString;
end;

procedure TGA9520S.bbt_deleteClick(Sender: TObject);
begin
  if CDSet5_1.IsEmpty then
  begin
    ShowMessage('입력된 내용이 없습니다 !');
    Exit;
  end;
  
  CDSet5_1.Delete;
end;

procedure TGA9520S.DBEdit2KeyPress(Sender: TObject; var Key: Char);
var
  sID, sString : String;
begin
  if Key <> #13 then
    Exit;

  if Length(DBEdit2.Text) = 0 then
    Exit;

  try
    Screen.Cursor := crSqlWait;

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
              +'WHERE NM LIKE ''' + Trim(DBEdit2.Text)+'%''';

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
      DBEdit2.Text := GA1001S.CDSetnm.FieldByName('ID').AsString;
      GA1001S.Free;
    end;
    //동명이인이 있을 경우 화면을 띄운다
    if GA1001S.ShowModal = mrOk then
    begin
      DBEdit2.Text := GA1001S.CDSetnm.FieldByName('ID').AsString;
      GA1001S.Free;
    end;

    sID := DBEdit2.Text;

    CDSet4.Active := False;
    CDSet4.Parameters.ParamByName('IN_ID').Value := sID;
    CDSet4.Active := True;

    if CDSet4.IsEmpty then
    begin
      Screen.Cursor := crDefault;
      ShowMessage('민방위대상에 입력이 안되었습니다 !');
      DBEdit2.SelectAll;
      DBEdit2.SetFocus;
      Exit;
    end;

    if CDSet5_1.Locate('ID', sID, []) then
    begin
      ShowMessage('입력된 사번입니다 !');
      DBEdit2.SelectAll;
      DBEdit2.SetFocus;
      Exit;
    end;
    
    CDSet5_1.Append;
    CDSet5_1.FieldByName('ID').AsString      := CDSet4.FieldByName('ID').AsString;
    CDSet5_1.FieldByName('DEPT_CD').AsString := CDSet4.FieldByName('DEPT_CD').AsString;
    CDSet5_1.FieldByName('NM').AsString      := CDSet4.FieldByName('NM').AsString;
    CDSet5_1.FieldByName('SSN').AsString     := CDSet4.FieldByName('SSN').AsString;
    CDSet5_1.FieldByName('ADDR_ZIP').AsString := CDSet4.FieldByName('ADDR_ZIP').AsString;
    CDSet5_1.FieldByName('ADDR').AsString    := CDSet4.FieldByName('ADDR').AsString;
    CDSet5_1.Post;
    
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9520S.CDSet2BeforeClose(DataSet: TDataSet);
begin
  sMIN_YR := '';
  gb_cnt := 1;
end;

end.
