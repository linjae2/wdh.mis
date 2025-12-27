// 프로그램명 : 인사통계현황인쇄(GA1800S)
unit GA1800T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, DBCtrls, Spin, Db, DBClient, ComCtrls, Grids,
  DBGrids, NumEdit, Variants, ADODB;

type
  TGA1800S = class(TForm)
    Panel2: TPanel;
    bbt_close: TBitBtn;
    bbt_print: TBitBtn;
    rg_1: TRadioGroup;
    GroupBox1: TGroupBox;
    Label8: TLabel;
    SpinEdit7: TSpinEdit;
    DS2: TDataSource;
    Label1: TLabel;
    Label2: TLabel;
    DBLCBox005: TDBLookupComboBox;
    Label3: TLabel;
    Label4: TLabel;
    DBLCBox0507: TDBLookupComboBox;
    DBLCBox009: TDBLookupComboBox;
    Label10: TLabel;
    DS4: TDataSource;
    DS6: TDataSource;
    DS1: TDataSource;
    DS3: TDataSource;
    DBLCBox099: TDBLookupComboBox;
    DTP1: TDateTimePicker;
    cbb_Dept: TComboBox;
    gbx_3401B: TGroupBox;
    Label9: TLabel;
    Label13: TLabel;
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
    Bevel1: TBevel;
    pn_Seq2: TPanel;
    Panel5: TPanel;
    Panel1: TPanel;
    Label16: TLabel;
    DS5: TDataSource;
    DS7: TDataSource;
    cbx_jobtype: TCheckBox;
    cbx_5: TCheckBox;
    gbx_YY: TGroupBox;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    SpinEditMin: TSpinEdit;
    SpinEditMax: TSpinEdit;
    Panel4: TPanel;
    CDSet1: TADOQuery;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1Lu_JOBTYPE_CD: TStringField;
    CDSet1Lu_POSRK_CD: TStringField;
    CDSet1Y00: TIntegerField;
    CDSet1Y01: TIntegerField;
    CDSet1Y02: TIntegerField;
    CDSet1Y03: TIntegerField;
    CDSet1Y04: TIntegerField;
    CDSet1Y05: TIntegerField;
    CDSet1Y06: TIntegerField;
    CDSet1Y07: TIntegerField;
    CDSet1Y08: TIntegerField;
    CDSet1Y09: TIntegerField;
    CDSet1Y10: TIntegerField;
    CDSet1Y11: TIntegerField;
    CDSet1Y12: TIntegerField;
    CDSet1Y13: TIntegerField;
    CDSet1Y14: TIntegerField;
    CDSet1Y15: TIntegerField;
    CDSet1Y16: TIntegerField;
    CDSet1Y17: TIntegerField;
    CDSet1Y18: TIntegerField;
    CDSet1Y19: TIntegerField;
    CDSet1Y20: TIntegerField;
    CDSet1Y21: TIntegerField;
    CDSet1Y22: TIntegerField;
    CDSet1Y23: TIntegerField;
    CDSet1Y24: TIntegerField;
    CDSet1Y25: TIntegerField;
    CDSet1Y26: TIntegerField;
    CDSet1Y27: TIntegerField;
    CDSet1Y28: TIntegerField;
    CDSet1Y29: TIntegerField;
    CDSet1Ca_Y0Y: TIntegerField;
    CDSet1Ca_Y1Y: TIntegerField;
    CDSet1Ca_Y2Y: TIntegerField;
    CDSet1Ca_Y04: TIntegerField;
    CDSet1Ca_Y09: TIntegerField;
    CDSet1Ca_Y14: TIntegerField;
    CDSet1Ca_Y19: TIntegerField;
    CDSet1Ca_Y24: TIntegerField;
    CDSet1Ca_Y29: TIntegerField;
    CDSet1Ca_YYY: TIntegerField;
    CDSet2: TADOQuery;
    CDSet2JOBTYPE_CD: TStringField;
    CDSet2NM: TStringField;
    CDSet2POSRK_CD: TStringField;
    CDSet2ID: TStringField;
    CDSet2DUTY_CD1: TStringField;
    CDSet2SSN: TStringField;
    CDSet2JOB_CD: TStringField;
    CDSet2PYSTEP: TStringField;
    CDSet2DEPT_CD: TStringField;
    CDSet2IN_DTE: TStringField;
    CDSet2BLN_DTE: TStringField;
    CDSet2POSRK_DTE: TStringField;
    CDSet2Lu_JOBTYPE_CD: TStringField;
    CDSet2Lu_POSRK_CD: TStringField;
    CDSet2Lu_JOB_CD: TStringField;
    CDSet2Lu_DUTY_CD1: TStringField;
    CDSet2Lu_DEPT_CD: TStringField;
    CDSet3: TADOQuery;
    CDSet3JOBTYPE_CD: TStringField;
    CDSet3POSRK_CD: TStringField;
    CDSet3Lu_JOBTYPE_CD: TStringField;
    CDSet3Lu_POSRK_CD: TStringField;
    CDSet3Y00: TIntegerField;
    CDSet3Y01: TIntegerField;
    CDSet3Y02: TIntegerField;
    CDSet3Y03: TIntegerField;
    CDSet3Y04: TIntegerField;
    CDSet3Y05: TIntegerField;
    CDSet3Y06: TIntegerField;
    CDSet3Y07: TIntegerField;
    CDSet3Y08: TIntegerField;
    CDSet3Y09: TIntegerField;
    CDSet3Y10: TIntegerField;
    CDSet3Y11: TIntegerField;
    CDSet3Y12: TIntegerField;
    CDSet3Y13: TIntegerField;
    CDSet3Y14: TIntegerField;
    CDSet3Y15: TIntegerField;
    CDSet3Y16: TIntegerField;
    CDSet3Y17: TIntegerField;
    CDSet3Y18: TIntegerField;
    CDSet3Y19: TIntegerField;
    CDSet3Y20: TIntegerField;
    CDSet3Y21: TIntegerField;
    CDSet3Y22: TIntegerField;
    CDSet3Y23: TIntegerField;
    CDSet3Y24: TIntegerField;
    CDSet3Y25: TIntegerField;
    CDSet3Y26: TIntegerField;
    CDSet3Y27: TIntegerField;
    CDSet3Y28: TIntegerField;
    CDSet3Y29: TIntegerField;
    CDSet3Ca_Y0Y: TIntegerField;
    CDSet3Ca_Y1Y: TIntegerField;
    CDSet3Ca_Y2Y: TIntegerField;
    CDSet3Ca_Y04: TIntegerField;
    CDSet3Ca_Y09: TIntegerField;
    CDSet3Ca_Y14: TIntegerField;
    CDSet3Ca_Y19: TIntegerField;
    CDSet3Ca_Y24: TIntegerField;
    CDSet3Ca_Y29: TIntegerField;
    CDSet3Ca_YYY: TIntegerField;
    CDSet4: TADOQuery;
    CDSet4JOBTYPE_CD: TStringField;
    CDSet4NM: TStringField;
    CDSet4POSRK_CD: TStringField;
    CDSet4ID: TStringField;
    CDSet4DUTY_CD1: TStringField;
    CDSet4SSN: TStringField;
    CDSet4JOB_CD: TStringField;
    CDSet4PYSTEP: TStringField;
    CDSet4DEPT_CD: TStringField;
    CDSet4IN_DTE: TStringField;
    CDSet4BLN_DTE: TStringField;
    CDSet4POSRK_DTE: TStringField;
    CDSet4Lu_JOBTYPE_CD: TStringField;
    CDSet4Lu_POSRK_CD: TStringField;
    CDSet4Lu_JOB_CD: TStringField;
    CDSet4Lu_DUTY_CD1: TStringField;
    CDSet4Lu_DEPT_CD: TStringField;
    CDSet5: TADOQuery;
    CDSet5JOBTYPE_CD: TStringField;
    CDSet5POSRK_CD: TStringField;
    CDSet5Lu_JOBTYPE_CD: TStringField;
    CDSet5Lu_POSRK_CD: TStringField;
    CDSet5Lu_DEPT_CD: TStringField;
    CDSet5DEPT_CD: TStringField;
    CDSet5Y00: TIntegerField;
    CDSet5Y01: TIntegerField;
    CDSet5Y02: TIntegerField;
    CDSet5Y03: TIntegerField;
    CDSet5Y04: TIntegerField;
    CDSet5Y05: TIntegerField;
    CDSet5Y06: TIntegerField;
    CDSet5Y07: TIntegerField;
    CDSet5Y08: TIntegerField;
    CDSet5Y09: TIntegerField;
    CDSet5Y10: TIntegerField;
    CDSet5Y11: TIntegerField;
    CDSet5Y12: TIntegerField;
    CDSet5Y13: TIntegerField;
    CDSet5Y14: TIntegerField;
    CDSet5Y15: TIntegerField;
    CDSet5Y16: TIntegerField;
    CDSet5Y17: TIntegerField;
    CDSet5Y18: TIntegerField;
    CDSet5Y19: TIntegerField;
    CDSet5Y20: TIntegerField;
    CDSet5Y21: TIntegerField;
    CDSet5Y22: TIntegerField;
    CDSet5Y23: TIntegerField;
    CDSet5Y24: TIntegerField;
    CDSet5Y25: TIntegerField;
    CDSet5Y26: TIntegerField;
    CDSet5Y27: TIntegerField;
    CDSet5Y28: TIntegerField;
    CDSet5Y29: TIntegerField;
    CDSet5Ca_Y0Y: TIntegerField;
    CDSet5Ca_Y1Y: TIntegerField;
    CDSet5Ca_Y2Y: TIntegerField;
    CDSet5Ca_Y04: TIntegerField;
    CDSet5Ca_Y09: TIntegerField;
    CDSet5Ca_Y14: TIntegerField;
    CDSet5Ca_Y19: TIntegerField;
    CDSet5Ca_Y24: TIntegerField;
    CDSet5Ca_Y29: TIntegerField;
    CDSet5Ca_YYY: TIntegerField;
    CDSet5YYY: TIntegerField;
    CDSet6: TADOQuery;
    CDSet6JOBTYPE_CD: TStringField;
    CDSet6NM: TStringField;
    CDSet6POSRK_CD: TStringField;
    CDSet6ID: TStringField;
    CDSet6DUTY_CD1: TStringField;
    CDSet6SSN: TStringField;
    CDSet6JOB_CD: TStringField;
    CDSet6PYSTEP: TStringField;
    CDSet6DEPT_CD: TStringField;
    CDSet6IN_DTE: TStringField;
    CDSet6BLN_DTE: TStringField;
    CDSet6POSRK_DTE: TStringField;
    CDSet6Lu_JOBTYPE_CD: TStringField;
    CDSet6Lu_POSRK_CD: TStringField;
    CDSet6Lu_JOB_CD: TStringField;
    CDSet6Lu_DUTY_CD1: TStringField;
    CDSet6Lu_DEPT_CD: TStringField;
    CDSet4YEAR: TStringField;
    CDSet6YEAR: TStringField;
    BitBtn6: TBitBtn;
    Memo1: TMemo;
    CDSet2GI: TIntegerField;
    CDSet2GIMON: TIntegerField;
    CDSet2YEAR: TIntegerField;
    CDSet7: TADOQuery;
    CDSet7JOB_NM: TStringField;
    CDSet7POSRK_NM: TStringField;
    CDSet7Y18: TIntegerField;
    CDSet7Y19: TIntegerField;
    CDSet7Y20: TIntegerField;
    CDSet7Y21: TIntegerField;
    CDSet7Y22: TIntegerField;
    CDSet7Y23: TIntegerField;
    CDSet7Y24: TIntegerField;
    CDSet7Y25: TIntegerField;
    CDSet7Y26: TIntegerField;
    CDSet7Y27: TIntegerField;
    CDSet7Y28: TIntegerField;
    CDSet7Y29: TIntegerField;
    CDSet7Y30: TIntegerField;
    CDSet7Y31: TIntegerField;
    CDSet7Y32: TIntegerField;
    CDSet7Y33: TIntegerField;
    CDSet7Y34: TIntegerField;
    CDSet7Y35: TIntegerField;
    CDSet7Y36: TIntegerField;
    CDSet7Y37: TIntegerField;
    CDSet7Y38: TIntegerField;
    CDSet7Y39: TIntegerField;
    CDSet7Y40: TIntegerField;
    CDSet7Y41: TIntegerField;
    CDSet7Y42: TIntegerField;
    CDSet7Y43: TIntegerField;
    CDSet7Y44: TIntegerField;
    CDSet7Y45: TIntegerField;
    CDSet7Y46: TIntegerField;
    CDSet7Y47: TIntegerField;
    CDSet7Y48: TIntegerField;
    CDSet7Y49: TIntegerField;
    CDSet7Y50: TIntegerField;
    CDSet7Y51: TIntegerField;
    CDSet7Y52: TIntegerField;
    CDSet7Y53: TIntegerField;
    CDSet7Y54: TIntegerField;
    CDSet7Y55: TIntegerField;
    CDSet7Y56: TIntegerField;
    CDSet7Y57: TIntegerField;
    CDSet7Y58: TIntegerField;
    CDSet7Y59: TIntegerField;
    CDSet7Y60: TIntegerField;
    CDSet7Y61: TIntegerField;
    CDSet7Y62: TIntegerField;
    CDSet7Y63: TIntegerField;
    CDSet7Y64: TIntegerField;
    CDSet7Y65: TIntegerField;
    CDSet7Y66: TIntegerField;
    CDSet7Y67: TIntegerField;
    CDSet7Y68: TIntegerField;
    CDSet7Y69: TIntegerField;
    CDSet7YYY: TIntegerField;
    CDSet7JOBTYPE_CD: TStringField;
    CDSet7POSRK_CD: TStringField;
    CDSet7Ca_18: TIntegerField;
    CDSet7Ca_19: TIntegerField;
    CDSet7Ca_20: TIntegerField;
    CDSet7Ca_21: TIntegerField;
    CDSet7Ca_22: TIntegerField;
    CDSet7Ca_23: TIntegerField;
    CDSet7Ca_24: TIntegerField;
    CDSet7Ca_25: TIntegerField;
    CDSet7Ca_26: TIntegerField;
    CDSet7Ca_27: TIntegerField;
    CDSet7Ca_28: TIntegerField;
    CDSet7Ca_29: TIntegerField;
    CDSet7Ca_30: TIntegerField;
    CDSet7Ca_31: TIntegerField;
    CDSet7Ca_32: TIntegerField;
    CDSet7Ca_33: TIntegerField;
    CDSet7Ca_34: TIntegerField;
    CDSet7Ca_35: TIntegerField;
    CDSet7Ca_36: TIntegerField;
    CDSet7Ca_37: TIntegerField;
    CDSet7Ca_38: TIntegerField;
    CDSet7Ca_39: TIntegerField;
    CDSet7Ca_40: TIntegerField;
    CDSet7Ca_41: TIntegerField;
    CDSet7Ca_42: TIntegerField;
    CDSet7Ca_43: TIntegerField;
    CDSet7Ca_44: TIntegerField;
    CDSet7Ca_45: TIntegerField;
    CDSet7Ca_46: TIntegerField;
    CDSet7Ca_47: TIntegerField;
    CDSet7Ca_48: TIntegerField;
    CDSet7Ca_49: TIntegerField;
    CDSet7Ca_50: TIntegerField;
    CDSet7Ca_51: TIntegerField;
    CDSet7Ca_52: TIntegerField;
    CDSet7Ca_53: TIntegerField;
    CDSet7Ca_54: TIntegerField;
    CDSet7Ca_55: TIntegerField;
    CDSet7Ca_56: TIntegerField;
    CDSet7Ca_57: TIntegerField;
    CDSet7Ca_58: TIntegerField;
    CDSet7Ca_59: TIntegerField;
    CDSet7Ca_60: TIntegerField;
    CDSet7Ca_61: TIntegerField;
    CDSet7Ca_62: TIntegerField;
    CDSet7Ca_63: TIntegerField;
    CDSet7Ca_64: TIntegerField;
    CDSet7Ca_65: TIntegerField;
    CDSet7Lu_JOBTYPE_CD: TStringField;
    CDSet7Lu_Posrk_CD: TStringField;
    CDSet7Ca_Total: TIntegerField;
    procedure bbt_printClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure CDSet3CalcFields(DataSet: TDataSet);
    procedure DBLCBox005Click(Sender: TObject);
    procedure DBLCBox099KeyDown(Sender: TObject; var Key: Word;  Shift: TShiftState);
    procedure DBLCBox005KeyDown(Sender: TObject; var Key: Word;  Shift: TShiftState);
    procedure DBLCBox0507KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure DBLCBox009KeyDown(Sender: TObject; var Key: Word;  Shift: TShiftState);
    procedure DBLCBox099Enter(Sender: TObject);
    procedure cbb_DeptKeyPress(Sender: TObject; var Key: Char);
    procedure cbb_DeptExit(Sender: TObject);
    procedure cbx_Dept_cdClick(Sender: TObject);
    procedure CDSet5CalcFields(DataSet: TDataSet);
    procedure cbx_jobtypeClick(Sender: TObject);
    procedure rg_1Click(Sender: TObject);
    procedure CDSet7CalcFields(DataSet: TDataSet);
    procedure BitBtn6Click(Sender: TObject);
  private
    { Private declarations }
    SeqCaption, SeqName, Index_String : String;  {출력순서를 받기위한 변수}
    procedure CDSet1_Open_procedure;
    procedure CDSet2_Open_procedure;
    procedure CDSet3_Open_procedure;
    procedure CDSet4_Open_procedure;
    procedure CDSet5_Open_procedure;
    procedure CDSet6_Open_procedure;
    procedure CDSet7_Open_procedure;
  public
    { Public declarations }
    st_DeptCd : TStringList;
  end;

var
  GA1800S: TGA1800S;

implementation

uses
    GA8160B, GA8162B, GA8180B , GA8182B , GA8200B,
    GA8202B, GA8240B, GA8160B5, GA8180B5, GA8200B5,
    GADMCOT, mUtils ;

{$R *.DFM}


procedure TGA1800S.FormShow(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;

    cbx_5.Enabled  := False;
    gbx_YY.Visible :=  False;

    st_DeptCd := TStringList.Create;

    //----------------------------------------------------------------------
    // Description	: 공통부서테이블을 조회한다.(인사사용만)
    // Relational Table: CCDEPART
    //----------------------------------------------------------------------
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

    // 현재날짜로 세팅
    with GADMCOS do
    begin
      // 직급
      CDSet007.Active := False;
      CDSet007.Active := True;
      // 직책
      CDSet008.Active := False;
      CDSet008.Active := True;
      // 직무
      CDSet009.Active := False;
      CDSet009.Active := True;

      CDSet_dept.Active := False;
      CDSet_dept.Active := True;

      CDSet_jobtype.Active := False;
      CDSet_jobtype.Active := True;

      CDSet_Sysdate.Active := False;
      CDSet_Sysdate.Active := True;
      DTP1.Date := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
    end;

  finally
    Screen.Cursor := crDefault;
  end;    
end;

procedure TGA1800S.CDSet1_Open_procedure;
var
  sString : String;
begin
      sString := '';
          CDSet1.Active := False;
          CDSet1.SQL.Clear;

           sString := ' SELECT A.JOBTYPE_CD, A.POSRK_CD POSRK_CD, '
                     +'    ISNULL(SUM(CASE A.YEAR WHEN ''0'' THEN 1 END),0) Y00,  '
                     +'    ISNULL(SUM(CASE A.YEAR WHEN ''1'' THEN 1 END),0) Y01,  '
                     +'    ISNULL(SUM(CASE A.YEAR WHEN ''2'' THEN 1 END),0) Y02,  '
                     +'    ISNULL(SUM(CASE A.YEAR WHEN ''3'' THEN 1 END),0) Y03,  '
                     +'    ISNULL(SUM(CASE A.YEAR WHEN ''4'' THEN 1 END),0) Y04,  '
                     +'    ISNULL(SUM(CASE A.YEAR WHEN ''5'' THEN 1 END),0) Y05,  '
                     +'    ISNULL(SUM(CASE A.YEAR WHEN ''6'' THEN 1 END),0) Y06,  '
                     +'    ISNULL(SUM(CASE A.YEAR WHEN ''7'' THEN 1 END),0) Y07,  '
                     +'    ISNULL(SUM(CASE A.YEAR WHEN ''8'' THEN 1 END),0) Y08,  '
                     +'    ISNULL(SUM(CASE A.YEAR WHEN ''9'' THEN 1 END),0) Y09,  '
                     +'    ISNULL(SUM(CASE A.YEAR WHEN ''10'' THEN 1 END),0) Y10, '
                     +'    ISNULL(SUM(CASE A.YEAR WHEN ''11'' THEN 1 END),0) Y11, '
                     +'    ISNULL(SUM(CASE A.YEAR WHEN ''12'' THEN 1 END),0) Y12, '
                     +'    ISNULL(SUM(CASE A.YEAR WHEN ''13'' THEN 1 END),0) Y13, '
                     +'    ISNULL(SUM(CASE A.YEAR WHEN ''14'' THEN 1 END),0) Y14, '
                     +'    ISNULL(SUM(CASE A.YEAR WHEN ''15'' THEN 1 END),0) Y15, '
                     +'    ISNULL(SUM(CASE A.YEAR WHEN ''16'' THEN 1 END),0) Y16, '
                     +'    ISNULL(SUM(CASE A.YEAR WHEN ''17'' THEN 1 END),0) Y17, '
                     +'    ISNULL(SUM(CASE A.YEAR WHEN ''18'' THEN 1 END),0) Y18, '
                     +'    ISNULL(SUM(CASE A.YEAR WHEN ''19'' THEN 1 END),0) Y19, '
                     +'    ISNULL(SUM(CASE A.YEAR WHEN ''20'' THEN 1 END),0) Y20, '
                     +'    ISNULL(SUM(CASE A.YEAR WHEN ''21'' THEN 1 END),0) Y21, '
                     +'    ISNULL(SUM(CASE A.YEAR WHEN ''22'' THEN 1 END),0) Y22, '
                     +'    ISNULL(SUM(CASE A.YEAR WHEN ''23'' THEN 1 END),0) Y23, '
                     +'    ISNULL(SUM(CASE A.YEAR WHEN ''24'' THEN 1 END),0) Y24, '
                     +'    ISNULL(SUM(CASE A.YEAR WHEN ''25'' THEN 1 END),0) Y25, '
                     +'    ISNULL(SUM(CASE A.YEAR WHEN ''26'' THEN 1 END),0) Y26, '
                     +'    ISNULL(SUM(CASE A.YEAR WHEN ''27'' THEN 1 END),0) Y27, '
                     +'    ISNULL(SUM(CASE A.YEAR WHEN ''28'' THEN 1 END),0) Y28, '
                     +'    ISNULL(SUM(CASE A.YEAR WHEN ''29'' THEN 1 END),0) Y29, '
                     +'    ISNULL(SUM(CASE A.YEAR WHEN ''30'' THEN 1 END),0) Y30, '
                     +'    ISNULL(SUM(CASE A.YEAR WHEN ''31'' THEN 1 END),0) Y31, '
                     +'    ISNULL(SUM(CASE A.YEAR WHEN ''32'' THEN 1 END),0) Y32, '
                     +'    ISNULL(SUM(CASE A.YEAR WHEN ''33'' THEN 1 END),0) Y33, '
                     +'    ISNULL(SUM(CASE A.YEAR WHEN ''34'' THEN 1 END),0) Y34, '
                     +'    ISNULL(SUM(CASE A.YEAR WHEN ''35'' THEN 1 END),0) Y35, '
                     +'    ISNULL(SUM(CASE A.YEAR WHEN ''36'' THEN 1 END),0) Y36, '
                     +'    ISNULL(SUM(CASE A.YEAR WHEN ''37'' THEN 1 END),0) Y37, '
                     +'    ISNULL(SUM(CASE A.YEAR WHEN ''38'' THEN 1 END),0) Y38, '
                     +'    ISNULL(SUM(CASE A.YEAR WHEN ''39'' THEN 1 END),0) Y39, '
                     +'    ISNULL(SUM(1),0) YYY '
                     +' FROM '
                    +'( SELECT  h.JOBTYPE1_CD'
                    +'       , a.ID '
                    +'       , a.NM '
                    +'       , substring(a.SSN,1,6)+''-''+ substring(a.SSN,7,7)    SSN1  '
                    +'       , substring(a.IN_DTE,1,4)+''-''+ substring(a.IN_DTE,5,2)+''-''+substring(a.IN_DTE,7,2)  IN_DTE1'
                    +'       , a.JOBTYPE_CD             '
                    +'       , b.CODNAME AS JOB_NM      '
                    +'       , a.POSRK_CD               '
                    +'       , c.CODNAME AS POSRK_NM    '
                    +'       , a.PYSTEP                 '
                    +'       , a.DEPT_CD                '
                    +'       , d.DEPT_NM AS DEPT_NM     '
                    +'       /* , e.DEPT_NM AS COST_UNT_NM*/ '
                    +'       , case  when  ((a.POS_EDTE1 >=''' + DateToStr2(DTP1.Date) + ''') or (isnull(a.POS_EDTE1,'''') = '''')) then   f.CODNAME  else '''' end DUTY_NM  '
                    +'       , case  when  ((a.POS_EDTE1 >=''' + DateToStr2(DTP1.Date) + ''') or (isnull(a.POS_EDTE1,'''') = '''')) then   a.DUTY_CD1  else ''''end DUTY_CD1 '
                    +'       , ISNULL(CONVERT(VARCHAR, DATEDIFF(YY, CONVERT(DATETIME, a.IN_DTE),CONVERT(DATETIME, ''' + DateToStr2(DTP1.Date) + '''))), ''0'') YEAR '
                    +'       , substring(a.BLN_DTE,1,4)+''-''+ substring(a.BLN_DTE,5,2)+''-''+substring(a.BLN_DTE,7,2)  BLN_DTE1 '
                    +'       , substring(a.POSRK_DTE,1,4)+''-''+ substring(a.POSRK_DTE,5,2)+''-''+substring(a.POSRK_DTE,7,2)  POSRK_DTE1 '
                    +'       , a.JOB_CD '
                    +'       ,g.CODNAME  JOBNM '
                    +'       ,a.BRANCH_CD  ,a.SSN, a.IN_DTE ,a.BLN_DTE ,a.POSRK_DTE '
                    +'FROM GAINSAMT a , CCCODEST b , CCCODEST  c'
                    +'    ,CCDEPART d /* CCDEPART e*/  '
                    +'    ,CCCODEST f , CCCODEST g  , GBSALBCT h '
                  // 이렇게하면 텍스트로 인지하여 < >에서 누락이 있음  convert int로 바꿈 소속부서발령일이라    BLN_DTE
                  //  +'WHERE CONVERT(VARCHAR, DATEDIFF(YY, CONVERT(DATETIME, a.BLN_DTE),CONVERT(DATETIME, ''' + DateToStr2(DTP1.Date) + '''))) BETWEEN ''0'' AND ''40'' '
                  //  +'WHERE convert(int,(CONVERT(VARCHAR, DATEDIFF(YY, CONVERT(DATETIME, a.IN_DTE),CONVERT(DATETIME, ''' + DateToStr2(DTP1.Date) + '''))))) BETWEEN 0 AND 40 '


                    +'  WHERE a.JOBTYPE_CD = b.CCD '
                    +'  AND b.CODEGUBN = ''005'' '
                    +'  AND a.POSRK_CD  = c.CCD  '
                    +'  AND c.CODEGUBN = ''007'' '
                    +'  AND a.DEPT_CD   *= d.DEPT_CD '
                    +'  /*AND a.BRANCH_CD *= e.DEPT_CD*/   '
                    +'  AND  a.DUTY_CD1 *=f.CCD   '
                    +'  AND  f.CODEGUBN = ''008'' '
                    +'  AND  f.YN = ''Y''         '
                    +'  AND  g.CODEGUBN = ''009'' '
                    +'  AND  a.JOB_CD *= g.CCD    '
                    +'  AND  substring(a.ID,1,1) not in (''T'',''Y'',''U'')';

            //일반직에 체크되었을때 일반직종만 조회
            //out join 이라    JOBTYPE1_CD조건절이 먹지않으므로 일반직만 구할때는   a.ID     = h.ID
              if cbx_jobtype.State = cbchecked then
                begin
                sString := sString + '  AND  a.ID     = h.ID  AND h.JOBTYPE1_CD =''1'' ';
                end
              else
                begin
                sString := sString + ' AND  a.ID     *= h.ID  ';
                end;

            // 소속
            if (DBLCBox099.Text <> '') then
              sString := sString + ' AND a.DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ';
            // 직급
            if (DBLCBox0507.Text <> '') then
              sString := sString + ' AND a.POSRK_CD = ''' + DBLCBox0507.KeyValue + ''' ';
            // 직종
            if (DBLCBox005.Text <> '') then
              sString := sString + ' AND a.JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ';
            // 직무
            if (DBLCBox009.Text <> '') then
              sString := sString + ' AND a.JOB_CD = ''' + DBLCBox009.KeyValue + ''' ';


           sString := sString  + '  AND a.RET_DTE IS NULL  ) A ';

           sString := sString +' GROUP BY A.JOBTYPE_CD, A.POSRK_CD ';
            CDSet1.SQL.Text := sString;
            Memo1.Text      :=CDSet1.SQL.Text ;

           CDSet1.Active:= True;

           if CDSet1.IsEmpty then
           begin
             MessageDlg('자료가 없습니다.', mtWarning, [mbOk], 0);
             Exit;
           end;


{      sString := '';
          CDSet1.Active := False;
          CDSet1.SQL.Clear;

          sString := ' SELECT JOBTYPE_CD, POSRK_CD POSRK_CD, '
                     +'    ISNULL(SUM(CASE YEAR WHEN ''0'' THEN 1 END),0) Y00,  '
                     +'    ISNULL(SUM(CASE YEAR WHEN ''1'' THEN 1 END),0) Y01,  '
                     +'    ISNULL(SUM(CASE YEAR WHEN ''2'' THEN 1 END),0) Y02,  '
                     +'    ISNULL(SUM(CASE YEAR WHEN ''3'' THEN 1 END),0) Y03,  '
                     +'    ISNULL(SUM(CASE YEAR WHEN ''4'' THEN 1 END),0) Y04,  '
                     +'    ISNULL(SUM(CASE YEAR WHEN ''5'' THEN 1 END),0) Y05,  '
                     +'    ISNULL(SUM(CASE YEAR WHEN ''6'' THEN 1 END),0) Y06,  '
                     +'    ISNULL(SUM(CASE YEAR WHEN ''7'' THEN 1 END),0) Y07,  '
                     +'    ISNULL(SUM(CASE YEAR WHEN ''8'' THEN 1 END),0) Y08,  '
                     +'    ISNULL(SUM(CASE YEAR WHEN ''9'' THEN 1 END),0) Y09,  '
                     +'    ISNULL(SUM(CASE YEAR WHEN ''10'' THEN 1 END),0) Y10, '
                     +'    ISNULL(SUM(CASE YEAR WHEN ''11'' THEN 1 END),0) Y11, '
                     +'    ISNULL(SUM(CASE YEAR WHEN ''12'' THEN 1 END),0) Y12, '
                     +'    ISNULL(SUM(CASE YEAR WHEN ''13'' THEN 1 END),0) Y13, '
                     +'    ISNULL(SUM(CASE YEAR WHEN ''14'' THEN 1 END),0) Y14, '
                     +'    ISNULL(SUM(CASE YEAR WHEN ''15'' THEN 1 END),0) Y15, '
                     +'    ISNULL(SUM(CASE YEAR WHEN ''16'' THEN 1 END),0) Y16, '
                     +'    ISNULL(SUM(CASE YEAR WHEN ''17'' THEN 1 END),0) Y17, '
                     +'    ISNULL(SUM(CASE YEAR WHEN ''18'' THEN 1 END),0) Y18, '
                     +'    ISNULL(SUM(CASE YEAR WHEN ''19'' THEN 1 END),0) Y19, '
                     +'    ISNULL(SUM(CASE YEAR WHEN ''20'' THEN 1 END),0) Y20, '
                     +'    ISNULL(SUM(CASE YEAR WHEN ''21'' THEN 1 END),0) Y21, '
                     +'    ISNULL(SUM(CASE YEAR WHEN ''22'' THEN 1 END),0) Y22, '
                     +'    ISNULL(SUM(CASE YEAR WHEN ''23'' THEN 1 END),0) Y23, '
                     +'    ISNULL(SUM(CASE YEAR WHEN ''24'' THEN 1 END),0) Y24, '
                     +'    ISNULL(SUM(CASE YEAR WHEN ''25'' THEN 1 END),0) Y25, '
                     +'    ISNULL(SUM(CASE YEAR WHEN ''26'' THEN 1 END),0) Y26, '
                     +'    ISNULL(SUM(CASE YEAR WHEN ''27'' THEN 1 END),0) Y27, '
                     +'    ISNULL(SUM(CASE YEAR WHEN ''28'' THEN 1 END),0) Y28, '
                     +'    ISNULL(SUM(CASE YEAR WHEN ''29'' THEN 1 END),0) Y29, '
                     +'    ISNULL(SUM(1),0) YYY '
                     +' FROM '
                     +'   ( SELECT JOBTYPE_CD, POSRK_CD POSRK_CD, '
                     +'        CONVERT(VARCHAR, DATEDIFF(YY, CONVERT(DATETIME, IN_DTE ), CONVERT(DATETIME, ''' + DateToStr2(DTP1.Date) + '''))) YEAR '
                     +'     FROM GAINSAMT '
                     +'     WHERE RET_DTE IS NULL ';
           // 소속
           if (DBLCBox099.Text <> '') then
             sString := sString + ' AND DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ';
           // 직급
           if (DBLCBox0507.Text <> '') then
             sString := sString + ' AND POSRK_CD = ''' + DBLCBox0507.KeyValue + ''' ';
           // 직종
           if (DBLCBox005.Text <> '') then
             sString := sString + ' AND JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ';
           // 직무
           if (DBLCBox009.Text <> '') then
             sString := sString + ' AND JOB_CD = ''' + DBLCBox009.KeyValue + ''' ';

           sString := sString + ' ) A ';

           //일반직에 체크되었을때 일반직종만 조회
           if cbx_jobtype.State = cbchecked then
           begin
             sString := sString + ' WHERE JOBTYPE_CD IN (''02'', ''31'', ';
             sString := sString + '    ''32'',''33'',''34'',''35'', '     ;
             sString := sString + '    ''36'',''37'',''38'',''40'',''41'', ';
             sString := sString + '    ''42'',''43'',''45'',''46'',''47'', ';
             sString := sString + '    ''48'',''51'',''52'',''63'',''71'', ';
             sString := sString + '    ''72'',''73'',''74'',''75'',''76'', ';
             sString := sString + '    ''77'',''78'',''79'',''80'',''81'', ''99'') ';
           end;

           sString := sString +' GROUP BY JOBTYPE_CD, POSRK_CD ';
           CDSet1.SQL.Text := sString;
           CDSet1.Active:= True;

           if CDSet1.IsEmpty then
           begin
             MessageDlg('자료가 없습니다.', mtWarning, [mbOk], 0);
             Exit;
           end;
}
end;

procedure TGA1800S.CDSet2_Open_procedure;
var
  sString : String;
begin
         sString := '';
          CDSet2.Active := False;
          CDSet2.SQL.Clear;

          sString :=  'select  x.JOBTYPE1_CD  '
                    +'       ,x.ID           '
                    +'       ,x.NM           '
                    +'       ,x.SSN1         '
                    +'       ,x.IN_DTE1      '
                    +'       ,x.JOBTYPE_CD   '
                    +'       ,x.JOB_NM       '
                    +'       ,x.POSRK_CD     '
                    +'       ,x.POSRK_NM     '
                    +'       ,x.PYSTEP       '
                    +'       ,x.DEPT_CD      '
                    +'       ,x.DEPT_NM      '
                    +'       ,x.DUTY_NM      '
                    +'       ,x.DUTY_CD1     '
                    +'       ,x.GI           '      //*근무기간*/
                    +'       ,x.YEAR       '      //*근무년*/
                    +'       ,x.GI -(x.YEAR*12) GIMON '  //*근무월*/
                    +'       ,x.BLN_DTE1    '
                    +'       ,x.POSRK_DTE1  '
                    +'       ,x.JOB_CD       '
                    +'       ,x.JOBNM       '
                    +'       ,x.BRANCH_CD   '
                    +'       ,x.SSN         '
                    +'       ,x.IN_DTE      '
                    +'       ,x.BLN_DTE     '
                    +'       ,x.POSRK_DTE   '
                    +'from (                '
                    +'SELECT  h.JOBTYPE1_CD'
                    +'       , a.ID '
                    +'       , a.NM '
                    +'       , substring(a.SSN,1,6)+''-''+ substring(a.SSN,7,7)    SSN1  '
                    +'       , substring(a.IN_DTE,1,4)+''-''+ substring(a.IN_DTE,5,2)+''-''+substring(a.IN_DTE,7,2)  IN_DTE1'
                    +'       , a.JOBTYPE_CD             '
                    +'       , b.CODNAME AS JOB_NM      '
                    +'       , a.POSRK_CD               '
                    +'       , c.CODNAME AS POSRK_NM    '
                    +'       , a.PYSTEP                 '
                    +'       , a.DEPT_CD                '
                    +'       , d.DEPT_NM AS DEPT_NM     '
                    +'       /* , e.DEPT_NM AS COST_UNT_NM*/ '
                    +'       , case  when  ((a.POS_EDTE1 >=''' + DateToStr2(DTP1.Date) + ''') or (isnull(a.POS_EDTE1,'''') = '''')) then   f.CODNAME  else '''' end DUTY_NM  '
                    +'       , case  when  ((a.POS_EDTE1 >=''' + DateToStr2(DTP1.Date) + ''') or (isnull(a.POS_EDTE1,'''') = '''')) then   a.DUTY_CD1  else ''''end DUTY_CD1 '

                    +'      ,  datediff(mm,convert(date,IN_DTE),''' + DateToStr2(DTP1.Date) + ''')          GI     '
                    +'      , ((datediff(mm,convert(date,IN_DTE),''' + DateToStr2(DTP1.Date) + ''') )/12)    YEAR'

//                    +'       , ISNULL(CONVERT(VARCHAR, DATEDIFF(YY, CONVERT(DATETIME, a.IN_DTE),CONVERT(DATETIME, ''' + DateToStr2(DTP1.Date) + '''))), ''0'') YEAR '
                    +'       , substring(a.BLN_DTE,1,4)+''-''+ substring(a.BLN_DTE,5,2)+''-''+substring(a.BLN_DTE,7,2)  BLN_DTE1 '
                    +'       , substring(a.POSRK_DTE,1,4)+''-''+ substring(a.POSRK_DTE,5,2)+''-''+substring(a.POSRK_DTE,7,2)  POSRK_DTE1 '
                    +'       , a.JOB_CD '
                    +'       ,g.CODNAME  JOBNM '
                    +'       ,a.BRANCH_CD  ,a.SSN, a.IN_DTE ,a.BLN_DTE ,a.POSRK_DTE '
                    +'FROM GAINSAMT a , CCCODEST b , CCCODEST  c'
                    +'    ,CCDEPART d /* CCDEPART e*/  '
                    +'    ,CCCODEST f , CCCODEST g  , GBSALBCT h '
                    +' WHERE a.JOBTYPE_CD = b.CCD '
                    +'  AND b.CODEGUBN = ''005'' '
                    +'  AND a.POSRK_CD  = c.CCD  '
                    +'  AND c.CODEGUBN = ''007'' '
                    +'  AND a.DEPT_CD   *= d.DEPT_CD '
                    +'  /*AND a.BRANCH_CD *= e.DEPT_CD*/   '
                    +'  AND  a.DUTY_CD1 *=f.CCD   '
                    +'  AND  f.CODEGUBN = ''008'' '
                    +'  AND  f.YN = ''Y''         '
                    +'  AND  g.CODEGUBN = ''009'' '
                    +'  AND  a.JOB_CD *= g.CCD    '
                    +'  AND  substring(a.ID,1,1) <''A''';

            //일반직에 체크되었을때 일반직종만 조회
            //out join 이라    JOBTYPE1_CD조건절이 먹지않으므로 일반직만 구할때는   a.ID     = h.ID
              if cbx_jobtype.State = cbchecked then
                begin
                sString := sString + '  AND  a.ID     = h.ID  AND h.JOBTYPE1_CD =''1'' ';
                end
              else
                begin
                sString := sString + ' AND  a.ID     *= h.ID  ';
                end;

            // 소속
            if (DBLCBox099.Text <> '') then
              sString := sString + ' AND a.DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ';
            // 직급
            if (DBLCBox0507.Text <> '') then
              sString := sString + ' AND a.POSRK_CD = ''' + DBLCBox0507.KeyValue + ''' ';
            // 직종
            if (DBLCBox005.Text <> '') then
              sString := sString + ' AND a.JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ';
            // 직무
            if (DBLCBox009.Text <> '') then
              sString := sString + ' AND a.JOB_CD = ''' + DBLCBox009.KeyValue + ''' ';


           sString := sString + ' AND  a.IN_DTE  <=''' + DateToStr2(DTP1.Date) + ''' '
                              + ' AND  isNull(rTrim(a.RET_DTE), ''99999999'') >=''' + DateToStr2(DTP1.Date) + '''  ) x';


          // sString := sString  + '  AND a.RET_DTE IS NULL  ';


           if Index_String <> '' then
              sString := sString +' ORDER BY ' + Index_String;

           CDSet2.SQL.Text := sString;
           Memo1.Text      :=CDSet2.SQL.Text ;
           CDSet2.Active   := True;

           if CDSet2.IsEmpty then
           begin
             MessageDlg('자료가 없습니다.', mtWarning, [mbOk], 0);
             Exit;
           end;







{            sString :=  'SELECT  h.JOBTYPE1_CD'
                    +'       , a.ID '
                    +'       , a.NM '
                    +'       , substring(a.SSN,1,6)+''-''+ substring(a.SSN,7,7)    SSN1  '
                    +'       , substring(a.IN_DTE,1,4)+''-''+ substring(a.IN_DTE,5,2)+''-''+substring(a.IN_DTE,7,2)  IN_DTE1'
                    +'       , a.JOBTYPE_CD             '
                    +'       , b.CODNAME AS JOB_NM      '
                    +'       , a.POSRK_CD               '
                    +'       , c.CODNAME AS POSRK_NM    '
                    +'       , a.PYSTEP                 '
                    +'       , a.DEPT_CD                '
                    +'       , d.DEPT_NM AS DEPT_NM     '
                    +'       /* , e.DEPT_NM AS COST_UNT_NM*/ '
                    +'       , case  when  ((a.POS_EDTE1 >=''' + DateToStr2(DTP1.Date) + ''') or (isnull(a.POS_EDTE1,'''') = '''')) then   f.CODNAME  else '''' end DUTY_NM  '
                    +'       , case  when  ((a.POS_EDTE1 >=''' + DateToStr2(DTP1.Date) + ''') or (isnull(a.POS_EDTE1,'''') = '''')) then   a.DUTY_CD1  else ''''end DUTY_CD1 '
                    +'       , ISNULL(CONVERT(VARCHAR, DATEDIFF(YY, CONVERT(DATETIME, a.IN_DTE),CONVERT(DATETIME, ''' + DateToStr2(DTP1.Date) + '''))), ''0'') YEAR '
                    +'       , substring(a.BLN_DTE,1,4)+''-''+ substring(a.BLN_DTE,5,2)+''-''+substring(a.BLN_DTE,7,2)  BLN_DTE1 '
                    +'       , substring(a.POSRK_DTE,1,4)+''-''+ substring(a.POSRK_DTE,5,2)+''-''+substring(a.POSRK_DTE,7,2)  POSRK_DTE1 '
                    +'       , a.JOB_CD '
                    +'       ,g.CODNAME  JOBNM '
                    +'       ,a.BRANCH_CD  ,a.SSN, a.IN_DTE ,a.BLN_DTE ,a.POSRK_DTE '
                    +'FROM GAINSAMT a , CCCODEST b , CCCODEST  c'
                    +'    ,CCDEPART d /* CCDEPART e*/  '
                    +'    ,CCCODEST f , CCCODEST g  , GBSALBCT h '
                  // 이렇게하면 텍스트로 인지하여 < >에서 누락이 있음  convert int로 바꿈 소속부서발령일이라    BLN_DTE
                  //  +'WHERE CONVERT(VARCHAR, DATEDIFF(YY, CONVERT(DATETIME, a.BLN_DTE),CONVERT(DATETIME, ''' + DateToStr2(DTP1.Date) + '''))) BETWEEN ''0'' AND ''40'' '
                     //입사싱링 이상한게 있군..
                  //  +'WHERE convert(int,(CONVERT(VARCHAR, DATEDIFF(YY, CONVERT(DATETIME, a.IN_DTE),CONVERT(DATETIME, ''' + DateToStr2(DTP1.Date) + '''))))) BETWEEN 0 AND 40 '
                    +' WHERE a.JOBTYPE_CD = b.CCD '
                    +'  AND b.CODEGUBN = ''005'' '
                    +'  AND a.POSRK_CD  = c.CCD  '
                    +'  AND c.CODEGUBN = ''007'' '
                    +'  AND a.DEPT_CD   *= d.DEPT_CD '
                    +'  /*AND a.BRANCH_CD *= e.DEPT_CD*/   '
                    +'  AND  a.DUTY_CD1 *=f.CCD   '
                    +'  AND  f.CODEGUBN = ''008'' '
                    +'  AND  f.YN = ''Y''         '
                    +'  AND  g.CODEGUBN = ''009'' '
                    +'  AND  a.JOB_CD *= g.CCD    '
                    +'  AND  substring(a.ID,1,1) not in (''T'',''Y'',''U'')';

            //일반직에 체크되었을때 일반직종만 조회
            //out join 이라    JOBTYPE1_CD조건절이 먹지않으므로 일반직만 구할때는   a.ID     = h.ID
              if cbx_jobtype.State = cbchecked then
                begin
                sString := sString + '  AND  a.ID     = h.ID  AND h.JOBTYPE1_CD =''1'' ';
                end
              else
                begin
                sString := sString + ' AND  a.ID     *= h.ID  ';
                end;

            // 소속
            if (DBLCBox099.Text <> '') then
              sString := sString + ' AND a.DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ';
            // 직급
            if (DBLCBox0507.Text <> '') then
              sString := sString + ' AND a.POSRK_CD = ''' + DBLCBox0507.KeyValue + ''' ';
            // 직종
            if (DBLCBox005.Text <> '') then
              sString := sString + ' AND a.JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ';
            // 직무
            if (DBLCBox009.Text <> '') then
              sString := sString + ' AND a.JOB_CD = ''' + DBLCBox009.KeyValue + ''' ';


           sString := sString  + '  AND a.RET_DTE IS NULL  ';


           if Index_String <> '' then
              sString := sString +' ORDER BY ' + Index_String;

           CDSet2.SQL.Text := sString;
           Memo1.Text      :=CDSet2.SQL.Text ;
           CDSet2.Active   := True;

           if CDSet2.IsEmpty then
           begin
             MessageDlg('자료가 없습니다.', mtWarning, [mbOk], 0);
             Exit;
           end;
}
{      sString := '';
          CDSet2.Active := False;
          CDSet2.SQL.Clear;

          sString := ' SELECT JOBTYPE_CD, NM, POSRK_CD, ID, DUTY_CD1, '
                    +'    SSN, JOB_CD, BRANCH_CD, PYSTEP, DEPT_CD, IN_DTE, '
                    +'    ISNULL(CONVERT(VARCHAR, DATEDIFF(YY, CONVERT(DATETIME, IN_DTE), CONVERT(DATETIME, ''' + DateToStr2(DTP1.Date) + '''))), ''0'') YEAR, '
                    +'    BLN_DTE, POSRK_DTE '
                    +' FROM GAINSAMT '
                    +' WHERE CONVERT(VARCHAR, DATEDIFF(YY, CONVERT(DATETIME, IN_DTE),CONVERT(DATETIME, ''' + DateToStr2(DTP1.Date) + '''))) BETWEEN ''' + SpinEditMin.Text + ''' AND ''' + SpinEditMax.Text + ''' ';

           // 소속
           if (DBLCBox099.Text <> '') then
             sString := sString + ' AND DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ';
           // 직급
           if (DBLCBox0507.Text <> '') then
             sString := sString + ' AND POSRK_CD = ''' + DBLCBox0507.KeyValue + ''' ';
           // 직종
           if (DBLCBox005.Text <> '') then
             sString := sString + ' AND JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ';
           // 직무
           if (DBLCBox009.Text <> '') then
             sString := sString + ' AND JOB_CD = ''' + DBLCBox009.KeyValue + ''' ';

           //일반직에 체크되었을때 일반직종만 조회
           if cbx_jobtype.State = cbchecked then
           begin
             sString := sString + ' AND JOBTYPE_CD IN (''02'', ''31'', ';
             sString := sString + '    ''32'',''33'',''34'',''35'', '     ;
             sString := sString + '    ''36'',''37'',''38'',''40'',''41'', ';
             sString := sString + '    ''42'',''43'',''45'',''46'',''47'', ';
             sString := sString + '    ''48'',''51'',''52'',''63'',''71'', ';
             sString := sString + '    ''72'',''73'',''74'',''75'',''76'', ';
             sString := sString + '    ''77'',''78'',''79'',''80'',''81'', ''99'') ';
           end;

           sString := sString + ' AND RET_DTE IS NULL';

           if Index_String <> '' then
              sString := sString +' ORDER BY ' + Index_String;

           CDSet2.SQL.Text := sString;
           CDSet2.Active   := True;

           if CDSet2.IsEmpty then
           begin
             MessageDlg('자료가 없습니다.', mtWarning, [mbOk], 0);
             Exit;
           end;
          }
end;

procedure TGA1800S.CDSet3_Open_procedure;
var
  sString : String;
begin
          sString := '';
          CDSet3.Active := False;
          CDSet3.SQL.Clear;

          sString := ' SELECT A.JOBTYPE_CD, A.POSRK_CD, '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''0'' THEN 1 END),0) Y00,  '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''1'' THEN 1 END),0) Y01,  '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''2'' THEN 1 END),0) Y02,  '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''3'' THEN 1 END),0) Y03,  '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''4'' THEN 1 END),0) Y04,  '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''5'' THEN 1 END),0) Y05,  '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''6'' THEN 1 END),0) Y06,  '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''7'' THEN 1 END),0) Y07,  '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''8'' THEN 1 END),0) Y08,  '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''9'' THEN 1 END),0) Y09,  '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''10'' THEN 1 END),0) Y10, '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''11'' THEN 1 END),0) Y11, '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''12'' THEN 1 END),0) Y12, '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''13'' THEN 1 END),0) Y13, '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''14'' THEN 1 END),0) Y14, '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''15'' THEN 1 END),0) Y15, '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''16'' THEN 1 END),0) Y16, '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''17'' THEN 1 END),0) Y17, '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''18'' THEN 1 END),0) Y18, '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''19'' THEN 1 END),0) Y19, '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''20'' THEN 1 END),0) Y20, '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''21'' THEN 1 END),0) Y21, '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''22'' THEN 1 END),0) Y22, '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''23'' THEN 1 END),0) Y23, '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''24'' THEN 1 END),0) Y24, '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''25'' THEN 1 END),0) Y25, '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''26'' THEN 1 END),0) Y26, '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''27'' THEN 1 END),0) Y27, '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''28'' THEN 1 END),0) Y28, '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''29'' THEN 1 END),0) Y29, '
                    +'    ISNULL(SUM(1),0) YYY '
                    +' FROM ('
                    +' SELECT  h.JOBTYPE1_CD'
                    +'       , a.ID '
                    +'       , a.NM '
                    +'       , substring(a.SSN,1,6)+''-''+ substring(a.SSN,7,7)    SSN1  '
                    +'       , substring(a.IN_DTE,1,4)+''-''+ substring(a.IN_DTE,5,2)+''-''+substring(a.IN_DTE,7,2)  IN_DTE1'
                    +'       , a.JOBTYPE_CD             '
                    +'       , b.CODNAME AS JOB_NM      '
                    +'       , a.POSRK_CD               '
                    +'       , c.CODNAME AS POSRK_NM    '
                    +'       , a.PYSTEP                 '
                    +'       , a.DEPT_CD                '
                    +'       , d.DEPT_NM AS DEPT_NM     '
                    +'       /* , e.DEPT_NM AS COST_UNT_NM*/ '
                    +'       , case  when  ((a.POS_EDTE1 >=''' + DateToStr2(DTP1.Date) + ''') or (isnull(a.POS_EDTE1,'''') = '''')) then   f.CODNAME  else '''' end DUTY_NM  '
                    +'       , case  when  ((a.POS_EDTE1 >=''' + DateToStr2(DTP1.Date) + ''') or (isnull(a.POS_EDTE1,'''') = '''')) then   a.DUTY_CD1  else ''''end DUTY_CD1 '
                    +'       , ISNULL(CONVERT(VARCHAR, DATEDIFF(YY, CONVERT(DATETIME, a.POSRK_DTE),CONVERT(DATETIME, ''' + DateToStr2(DTP1.Date) + '''))), ''0'') YEAR '
                    +'       , substring(a.BLN_DTE,1,4)+''-''+ substring(a.BLN_DTE,5,2)+''-''+substring(a.BLN_DTE,7,2)  BLN_DTE1 '
                    +'       , substring(a.POSRK_DTE,1,4)+''-''+ substring(a.POSRK_DTE,5,2)+''-''+substring(a.POSRK_DTE,7,2)  POSRK_DTE1 '
                    +'       , a.JOB_CD '
                    +'       ,g.CODNAME  JOBNM '
                    +'       ,a.BRANCH_CD  ,a.SSN, a.IN_DTE ,a.BLN_DTE ,a.POSRK_DTE '
                    +'FROM GAINSAMT a , CCCODEST b , CCCODEST  c'
                    +'    ,CCDEPART d /* CCDEPART e*/  '
                    +'    ,CCCODEST f , CCCODEST g  , GBSALBCT h '
// 이렇게하면 텍스트로 인지하여 < >에서 누락이 있음  convert int로 바꿈    직급발령일이라  POSRK_DTE
//                 +'WHERE CONVERT(VARCHAR, DATEDIFF(YY, CONVERT(DATETIME, a.POSRK_DTE),CONVERT(DATETIME, ''' + DateToStr2(DTP1.Date) + '''))) BETWEEN ''0'' AND ''40'' '
//                 +'WHERE convert(int,(CONVERT(VARCHAR, DATEDIFF(YY, CONVERT(DATETIME, a.POSRK_DTE),CONVERT(DATETIME, ''' + DateToStr2(DTP1.Date) + '''))))) BETWEEN 0 AND 40 '
                    +'WHERE a.JOBTYPE_CD = b.CCD '
                    +'  AND b.CODEGUBN = ''005'' '
                    +'  AND a.POSRK_CD  = c.CCD  '
                    +'  AND c.CODEGUBN = ''007'' '
                    +'  AND a.DEPT_CD   *= d.DEPT_CD '
                    +'  /*AND a.BRANCH_CD *= e.DEPT_CD*/   '
                    +'  AND  a.DUTY_CD1 *=f.CCD   '
                    +'  AND  f.CODEGUBN = ''008'' '
                    +'  AND  f.YN = ''Y''         '
                    +'  AND  g.CODEGUBN = ''009'' '
                    +'  AND  a.JOB_CD *= g.CCD    '
                    +'  AND  substring(a.ID,1,1) not in (''T'',''Y'',''U'')';

            //일반직에 체크되었을때 일반직종만 조회
            //out join 이라    JOBTYPE1_CD조건절이 먹지않으므로 일반직만 구할때는   a.ID     = h.ID
              if cbx_jobtype.State = cbchecked then
                begin
                sString := sString + '  AND  a.ID     = h.ID  AND h.JOBTYPE1_CD =''1'' ';
                end
              else
                begin
                sString := sString + ' AND  a.ID     *= h.ID  ';
                end;

            // 소속
            if (DBLCBox099.Text <> '') then
              sString := sString + ' AND a.DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ';
            // 직급
            if (DBLCBox0507.Text <> '') then
              sString := sString + ' AND a.POSRK_CD = ''' + DBLCBox0507.KeyValue + ''' ';
            // 직종
            if (DBLCBox005.Text <> '') then
              sString := sString + ' AND a.JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ';
            // 직무
            if (DBLCBox009.Text <> '') then
              sString := sString + ' AND a.JOB_CD = ''' + DBLCBox009.KeyValue + ''' ';

           sString := sString  + '  AND a.RET_DTE IS NULL  ) A ';

           sString := sString +' GROUP BY A.JOBTYPE_CD, A.POSRK_CD ';
           sString := sString +' ORDER BY A.JOBTYPE_CD, A.POSRK_CD';

           CDSet3.SQL.Text := sString;
           CDSet3.Active:= True;

           if CDSet3.IsEmpty then
           begin
             MessageDlg('자료가 없습니다.', mtWarning, [mbOk], 0);
             Exit;
           end;

{
          sString := '';
          CDSet3.Active := False;
          CDSet3.SQL.Clear;

          sString := ' SELECT JOBTYPE_CD, POSRK_CD, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''0'' THEN 1 END),0) Y00,  '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''1'' THEN 1 END),0) Y01,  '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''2'' THEN 1 END),0) Y02,  '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''3'' THEN 1 END),0) Y03,  '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''4'' THEN 1 END),0) Y04,  '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''5'' THEN 1 END),0) Y05,  '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''6'' THEN 1 END),0) Y06,  '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''7'' THEN 1 END),0) Y07,  '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''8'' THEN 1 END),0) Y08,  '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''9'' THEN 1 END),0) Y09,  '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''10'' THEN 1 END),0) Y10, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''11'' THEN 1 END),0) Y11, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''12'' THEN 1 END),0) Y12, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''13'' THEN 1 END),0) Y13, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''14'' THEN 1 END),0) Y14, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''15'' THEN 1 END),0) Y15, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''16'' THEN 1 END),0) Y16, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''17'' THEN 1 END),0) Y17, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''18'' THEN 1 END),0) Y18, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''19'' THEN 1 END),0) Y19, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''20'' THEN 1 END),0) Y20, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''21'' THEN 1 END),0) Y21, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''22'' THEN 1 END),0) Y22, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''23'' THEN 1 END),0) Y23, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''24'' THEN 1 END),0) Y24, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''25'' THEN 1 END),0) Y25, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''26'' THEN 1 END),0) Y26, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''27'' THEN 1 END),0) Y27, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''28'' THEN 1 END),0) Y28, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''29'' THEN 1 END),0) Y29, '
                    +'    ISNULL(SUM(1),0) YYY '
                    +' FROM '
                    +'   ( SELECT JOBTYPE_CD, POSRK_CD, '
                    +'        CONVERT(VARCHAR, DATEDIFF(YY, CONVERT(DATETIME, POSRK_DTE), CONVERT(DATETIME, ''' + DateToStr2(DTP1.Date) + '''))) YEAR '
                    +'     FROM GAINSAMT '
                    +'     WHERE RET_DTE IS NULL ';
           // 소속
           if (DBLCBox099.Text <> '') then
             sString := sString + ' AND DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ';
           // 직급
           if (DBLCBox0507.Text <> '') then
             sString := sString + ' AND POSRK_CD = ''' + DBLCBox0507.KeyValue + ''' ';
           // 직종
           if (DBLCBox005.Text <> '') then
             sString := sString + ' AND JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ';
           // 직무
           if (DBLCBox009.Text <> '') then
             sString := sString + ' AND JOB_CD = ''' + DBLCBox009.KeyValue + ''' ';

           sString := sString + ' ) A ';

           //일반직에 체크되었을때 일반직종만 조회
           if cbx_jobtype.State = cbchecked then
           begin
             sString := sString + ' WHERE JOBTYPE_CD IN (''02'', ''31'', ';
             sString := sString + '    ''32'',''33'',''34'',''35'', '     ;
             sString := sString + '    ''36'',''37'',''38'',''40'',''41'', ';
             sString := sString + '    ''42'',''43'',''45'',''46'',''47'', ';
             sString := sString + '    ''48'',''51'',''52'',''63'',''71'', ';
             sString := sString + '    ''72'',''73'',''74'',''75'',''76'', ';
             sString := sString + '    ''77'',''78'',''79'',''80'',''81'', ''99'') ';
           end;

           sString := sString +' GROUP BY JOBTYPE_CD, POSRK_CD ';
           sString := sString +' ORDER BY JOBTYPE_CD, POSRK_CD';

           CDSet3.SQL.Text := sString;
           CDSet3.Active:= True;

           if CDSet3.IsEmpty then
           begin
             MessageDlg('자료가 없습니다.', mtWarning, [mbOk], 0);
             Exit;
           end;
          }
end;

procedure TGA1800S.CDSet4_Open_procedure;
var
  sString : String;
begin
//2012.08.17 현재 재직중인 사람 기준으로 산출
     sString := '';
     CDSet4.Active:= False;
     CDSet4.SQL.Clear;
     sString := 'SELECT  h.JOBTYPE1_CD'
                 +'       , a.ID '
                 +'       , a.NM '
                 +'       , substring(a.SSN,1,6)+''-''+ substring(a.SSN,7,7)    SSN1  '
                 +'       , substring(a.IN_DTE,1,4)+''-''+ substring(a.IN_DTE,5,2)+''-''+substring(a.IN_DTE,7,2)  IN_DTE1'
                 +'       , a.JOBTYPE_CD             '
                 +'       , b.CODNAME AS JOB_NM      '
                 +'       , a.POSRK_CD               '
                 +'       , c.CODNAME AS POSRK_NM    '
                 +'       , a.PYSTEP                 '
                 +'       , a.DEPT_CD                '
                 +'       , d.DEPT_NM AS DEPT_NM     '
                 +'       /* , e.DEPT_NM AS COST_UNT_NM*/ '
                 +'       , case  when  ((a.POS_EDTE1 >=''' + DateToStr2(DTP1.Date) + ''') or (isnull(a.POS_EDTE1,'''') = '''')) then   f.CODNAME  else '''' end DUTY_NM  '
                 +'       , case  when  ((a.POS_EDTE1 >=''' + DateToStr2(DTP1.Date) + ''') or (isnull(a.POS_EDTE1,'''') = '''')) then   a.DUTY_CD1  else ''''end DUTY_CD1 '
                 +'       , ISNULL(CONVERT(VARCHAR, DATEDIFF(YY, CONVERT(DATETIME, a.POSRK_DTE),CONVERT(DATETIME, ''' + DateToStr2(DTP1.Date) + '''))), ''0'') YEAR '
                 +'       , substring(a.BLN_DTE,1,4)+''-''+ substring(a.BLN_DTE,5,2)+''-''+substring(a.BLN_DTE,7,2)  BLN_DTE1 '
                 +'       , substring(a.POSRK_DTE,1,4)+''-''+ substring(a.POSRK_DTE,5,2)+''-''+substring(a.POSRK_DTE,7,2)  POSRK_DTE1 '
                 +'       , a.JOB_CD '
                 +'       ,g.CODNAME  JOBNM '
                 +'       ,a.BRANCH_CD  ,a.SSN, a.IN_DTE ,a.BLN_DTE ,a.POSRK_DTE '
                 +'FROM GAINSAMT a , CCCODEST b , CCCODEST  c'
                 +'    ,CCDEPART d /* CCDEPART e*/  '
                 +'    ,CCCODEST f , CCCODEST g  , GBSALBCT h '
// 이렇게하면 텍스트로 인지하여 < >에서 누락이 있음  convert int로 바꿈    직급발령일이라  POSRK_DTE
//                 +'WHERE CONVERT(VARCHAR, DATEDIFF(YY, CONVERT(DATETIME, a.POSRK_DTE),CONVERT(DATETIME, ''' + DateToStr2(DTP1.Date) + '''))) BETWEEN ''0'' AND ''40'' '
//                 +'WHERE convert(int,(CONVERT(VARCHAR, DATEDIFF(YY, CONVERT(DATETIME, a.POSRK_DTE),CONVERT(DATETIME, ''' + DateToStr2(DTP1.Date) + '''))))) BETWEEN 0 AND 40 '
                 +'WHERE a.RET_DTE IS NULL    '
                 +'  AND a.JOBTYPE_CD = b.CCD '
                 +'  AND b.CODEGUBN = ''005'' '
                 +'  AND a.POSRK_CD  = c.CCD  '
                 +'  AND c.CODEGUBN = ''007'' '
                 +'  AND a.DEPT_CD   *= d.DEPT_CD '
                 +'  /*AND a.BRANCH_CD *= e.DEPT_CD*/   '
                 +'  AND  a.DUTY_CD1 *=f.CCD   '
                 +'  AND  f.CODEGUBN = ''008'' '
                 +'  AND  f.YN = ''Y''         '
                 +'  AND  g.CODEGUBN = ''009'' '
                 +'  AND  a.JOB_CD *= g.CCD    '
                 +'  AND  substring(a.ID,1,1) not in (''T'',''Y'',''U'')';

            //일반직에 체크되었을때 일반직종만 조회
            //out join 이라    JOBTYPE1_CD조건절이 먹지않으므로 일반직만 구할때는   a.ID     = h.ID
              if cbx_jobtype.State = cbchecked then
                begin
                sString := sString + '  AND  a.ID     = h.ID  AND h.JOBTYPE1_CD =''1'' ';
                end
              else
                begin
                sString := sString + ' AND  a.ID     *= h.ID  ';
                end;

            // 소속
            if (DBLCBox099.Text <> '') then
              sString := sString + ' AND a.DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ';
            // 직급
            if (DBLCBox0507.Text <> '') then
              sString := sString + ' AND a.POSRK_CD = ''' + DBLCBox0507.KeyValue + ''' ';
            // 직종
            if (DBLCBox005.Text <> '') then
              sString := sString + ' AND a.JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ';
            // 직무
            if (DBLCBox009.Text <> '') then
              sString := sString + ' AND a.JOB_CD = ''' + DBLCBox009.KeyValue + ''' ';

            if Index_String <> '' then
              sString := sString +' ORDER BY ' + Index_String;

            CDSet4.SQL.Text := sString;
            Memo1.Text      :=CDSet4.SQL.Text ;
            CDSet4.Active   := True;

            if CDSet4.IsEmpty then
            begin
              MessageDlg('자료가 없습니다.', mtWarning, [mbOk], 0);
              Exit;
            end;

{          sString := '';
           CDSet4.Active:= False;
           CDSet4.SQL.Clear;

           sString := ' SELECT JOBTYPE_CD, NM, POSRK_CD, ID, DUTY_CD1, '
                     +'    SSN, JOB_CD, BRANCH_CD, PYSTEP, DEPT_CD, IN_DTE, '
                     +'    ISNULL(CONVERT(VARCHAR, DATEDIFF(YY, CONVERT(DATETIME, POSRK_DTE),CONVERT(DATETIME, ''' + DateToStr2(DTP1.Date) + '''))), ''0'') YEAR, '
                     +'    BLN_DTE, POSRK_DTE '
                     +' FROM GAINSAMT '
                     +' WHERE CONVERT(VARCHAR, DATEDIFF(YY, CONVERT(DATETIME, POSRK_DTE),CONVERT(DATETIME, ''' + DateToStr2(DTP1.Date) + '''))) BETWEEN ''' + SpinEditMin.Text + ''' AND ''' + SpinEditMax.Text + ''' ';

            // 소속
            if (DBLCBox099.Text <> '') then
              sString := sString + ' AND DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ';
            // 직급
            if (DBLCBox0507.Text <> '') then
              sString := sString + ' AND POSRK_CD = ''' + DBLCBox0507.KeyValue + ''' ';
            // 직종
            if (DBLCBox005.Text <> '') then
              sString := sString + ' AND JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ';
            // 직무
            if (DBLCBox009.Text <> '') then
              sString := sString + ' AND JOB_CD = ''' + DBLCBox009.KeyValue + ''' ';

            //일반직에 체크되었을때 일반직종만 조회
            if cbx_jobtype.State = cbchecked then
            begin
              sString := sString + ' AND JOBTYPE_CD IN (''02'', ''31'', ';
              sString := sString + '    ''32'',''33'',''34'',''35'', '     ;
              sString := sString + '    ''36'',''37'',''38'',''40'',''41'', ';
              sString := sString + '    ''42'',''43'',''45'',''46'',''47'', ';
              sString := sString + '    ''48'',''51'',''52'',''63'',''71'', ';
              sString := sString + '    ''72'',''73'',''74'',''75'',''76'', ';
              sString := sString + '    ''77'',''78'',''79'',''80'',''81'', ''99'') ';
            end;

            sString := sString +' AND RET_DTE IS NULL';

            if Index_String <> '' then
              sString := sString +' ORDER BY ' + Index_String;

            CDSet4.SQL.Text := sString;
            CDSet4.Active   := True;

            if CDSet4.IsEmpty then
            begin
              MessageDlg('자료가 없습니다.', mtWarning, [mbOk], 0);
              Exit;
            end;
           CDSet4.Active:= False;
           CDSet4.SQL.Clear;

           sString := ' SELECT JOBTYPE_CD, NM, POSRK_CD, ID, DUTY_CD1, '
                     +'    SSN, JOB_CD, BRANCH_CD, PYSTEP, DEPT_CD, IN_DTE, '
                     +'    ISNULL(CONVERT(VARCHAR, DATEDIFF(YY, CONVERT(DATETIME, POSRK_DTE),CONVERT(DATETIME, ''' + DateToStr2(DTP1.Date) + '''))), ''0'') YEAR, '
                     +'    BLN_DTE, POSRK_DTE '
                     +' FROM GAINSAMT '
                     +' WHERE CONVERT(VARCHAR, DATEDIFF(YY, CONVERT(DATETIME, POSRK_DTE),CONVERT(DATETIME, ''' + DateToStr2(DTP1.Date) + '''))) BETWEEN ''' + SpinEditMin.Text + ''' AND ''' + SpinEditMax.Text + ''' ';

            // 소속
            if (DBLCBox099.Text <> '') then
              sString := sString + ' AND DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ';
            // 직급
            if (DBLCBox0507.Text <> '') then
              sString := sString + ' AND POSRK_CD = ''' + DBLCBox0507.KeyValue + ''' ';
            // 직종
            if (DBLCBox005.Text <> '') then
              sString := sString + ' AND JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ';
            // 직무
            if (DBLCBox009.Text <> '') then
              sString := sString + ' AND JOB_CD = ''' + DBLCBox009.KeyValue + ''' ';

            //일반직에 체크되었을때 일반직종만 조회
            if cbx_jobtype.State = cbchecked then
            begin
              sString := sString + ' AND JOBTYPE_CD IN (''02'', ''31'', ';
              sString := sString + '    ''32'',''33'',''34'',''35'', '     ;
              sString := sString + '    ''36'',''37'',''38'',''40'',''41'', ';
              sString := sString + '    ''42'',''43'',''45'',''46'',''47'', ';
              sString := sString + '    ''48'',''51'',''52'',''63'',''71'', ';
              sString := sString + '    ''72'',''73'',''74'',''75'',''76'', ';
              sString := sString + '    ''77'',''78'',''79'',''80'',''81'', ''99'') ';
            end;

            sString := sString +' AND RET_DTE IS NULL';

            if Index_String <> '' then
              sString := sString +' ORDER BY ' + Index_String;

            CDSet4.SQL.Text := sString;
            CDSet4.Active   := True;

            if CDSet4.IsEmpty then
            begin
              MessageDlg('자료가 없습니다.', mtWarning, [mbOk], 0);
              Exit;
            end;
           }
end;

procedure TGA1800S.CDSet5_Open_procedure;
var
  sString : String;
begin
      sString := '';
           CDSet5.Active:= False;
           CDSet5.SQL.Clear;
           sString :=' SELECT   A.DEPT_CD,  A.JOBTYPE_CD,  A.POSRK_CD , '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''0'' THEN 1 END),0) Y00,  '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''1'' THEN 1 END),0) Y01,  '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''2'' THEN 1 END),0) Y02,  '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''3'' THEN 1 END),0) Y03,  '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''4'' THEN 1 END),0) Y04,  '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''5'' THEN 1 END),0) Y05,  '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''6'' THEN 1 END),0) Y06,  '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''7'' THEN 1 END),0) Y07,  '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''8'' THEN 1 END),0) Y08,  '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''9'' THEN 1 END),0) Y09,  '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''10'' THEN 1 END),0) Y10, '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''11'' THEN 1 END),0) Y11, '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''12'' THEN 1 END),0) Y12, '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''13'' THEN 1 END),0) Y13, '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''14'' THEN 1 END),0) Y14, '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''15'' THEN 1 END),0) Y15, '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''16'' THEN 1 END),0) Y16, '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''17'' THEN 1 END),0) Y17, '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''18'' THEN 1 END),0) Y18, '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''19'' THEN 1 END),0) Y19, '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''20'' THEN 1 END),0) Y20, '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''21'' THEN 1 END),0) Y21, '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''22'' THEN 1 END),0) Y22, '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''23'' THEN 1 END),0) Y23, '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''24'' THEN 1 END),0) Y24, '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''25'' THEN 1 END),0) Y25, '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''26'' THEN 1 END),0) Y26, '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''27'' THEN 1 END),0) Y27, '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''28'' THEN 1 END),0) Y28, '
                    +'    ISNULL(SUM(CASE A.YEAR WHEN ''29'' THEN 1 END),0) Y29, '
                    +'    ISNULL(SUM(1),0) YYY '
                    +' FROM '
                    +'( SELECT  h.JOBTYPE1_CD'
                    +'       , a.ID '
                    +'       , a.NM '
                    +'       , substring(a.SSN,1,6)+''-''+ substring(a.SSN,7,7)    SSN1  '
                    +'       , substring(a.IN_DTE,1,4)+''-''+ substring(a.IN_DTE,5,2)+''-''+substring(a.IN_DTE,7,2)  IN_DTE1'
                    +'       , a.JOBTYPE_CD             '
                    +'       , b.CODNAME AS JOB_NM      '
                    +'       , a.POSRK_CD               '
                    +'       , c.CODNAME AS POSRK_NM    '
                    +'       , a.PYSTEP                 '
                    +'       , a.DEPT_CD                '
                    +'       , d.DEPT_NM AS DEPT_NM     '
                    +'       /* , e.DEPT_NM AS COST_UNT_NM*/ '
                    +'       , case  when  ((a.POS_EDTE1 >=''' + DateToStr2(DTP1.Date) + ''') or (isnull(a.POS_EDTE1,'''') = '''')) then   f.CODNAME  else '''' end DUTY_NM  '
                    +'       , case  when  ((a.POS_EDTE1 >=''' + DateToStr2(DTP1.Date) + ''') or (isnull(a.POS_EDTE1,'''') = '''')) then   a.DUTY_CD1  else ''''end DUTY_CD1 '
                    +'       , ISNULL(CONVERT(VARCHAR, DATEDIFF(YY, CONVERT(DATETIME, a.POSRK_DTE),CONVERT(DATETIME, ''' + DateToStr2(DTP1.Date) + '''))), ''0'') YEAR '
                    +'       , substring(a.BLN_DTE,1,4)+''-''+ substring(a.BLN_DTE,5,2)+''-''+substring(a.BLN_DTE,7,2)  BLN_DTE1 '
                    +'       , substring(a.POSRK_DTE,1,4)+''-''+ substring(a.POSRK_DTE,5,2)+''-''+substring(a.POSRK_DTE,7,2)  POSRK_DTE1 '
                    +'       , a.JOB_CD '
                    +'       ,g.CODNAME  JOBNM '
                    +'       ,a.BRANCH_CD  ,a.SSN, a.IN_DTE ,a.BLN_DTE ,a.POSRK_DTE '
                    +'FROM GAINSAMT a , CCCODEST b , CCCODEST  c'
                    +'    ,CCDEPART d /* CCDEPART e*/  '
                    +'    ,CCCODEST f , CCCODEST g  , GBSALBCT h '
                  // 이렇게하면 텍스트로 인지하여 < >에서 누락이 있음  convert int로 바꿈 소속부서발령일이라    BLN_DTE
                  //  +'WHERE CONVERT(VARCHAR, DATEDIFF(YY, CONVERT(DATETIME, a.BLN_DTE),CONVERT(DATETIME, ''' + DateToStr2(DTP1.Date) + '''))) BETWEEN ''0'' AND ''40'' '
                  //  +'WHERE convert(int,(CONVERT(VARCHAR, DATEDIFF(YY, CONVERT(DATETIME, a.BLN_DTE),CONVERT(DATETIME, ''' + DateToStr2(DTP1.Date) + '''))))) BETWEEN 0 AND 40 '
                    +'WHERE a.JOBTYPE_CD = b.CCD '
                    +'  AND b.CODEGUBN = ''005'' '
                    +'  AND a.POSRK_CD  = c.CCD  '
                    +'  AND c.CODEGUBN = ''007'' '
                    +'  AND a.DEPT_CD   *= d.DEPT_CD '
                    +'  /*AND a.BRANCH_CD *= e.DEPT_CD*/   '
                    +'  AND  a.DUTY_CD1 *=f.CCD   '
                    +'  AND  f.CODEGUBN = ''008'' '
                    +'  AND  f.YN = ''Y''         '
                    +'  AND  g.CODEGUBN = ''009'' '
                    +'  AND  a.JOB_CD *= g.CCD    '
                    +'  AND  substring(a.ID,1,1) not in (''T'',''Y'',''U'')';

            //일반직에 체크되었을때 일반직종만 조회
            //out join 이라    JOBTYPE1_CD조건절이 먹지않으므로 일반직만 구할때는   a.ID     = h.ID
              if cbx_jobtype.State = cbchecked then
                begin
                sString := sString + '  AND  a.ID     = h.ID  AND h.JOBTYPE1_CD =''1'' ';
                end
              else
                begin
                sString := sString + ' AND  a.ID     *= h.ID  ';
                end;

            // 소속
            if (DBLCBox099.Text <> '') then
              sString := sString + ' AND a.DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ';
            // 직급
            if (DBLCBox0507.Text <> '') then
              sString := sString + ' AND a.POSRK_CD = ''' + DBLCBox0507.KeyValue + ''' ';
            // 직종
            if (DBLCBox005.Text <> '') then
              sString := sString + ' AND a.JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ';
            // 직무
            if (DBLCBox009.Text <> '') then
              sString := sString + ' AND a.JOB_CD = ''' + DBLCBox009.KeyValue + ''' ';


            sString := sString  + '  AND a.RET_DTE IS NULL  ) A ';

           sString := sString +' GROUP BY  A.DEPT_CD,  A.JOBTYPE_CD,  A.POSRK_CD   ';
           sString := sString +' ORDER BY  A.DEPT_CD,  A.JOBTYPE_CD,  A.POSRK_CD  ';

            CDSet5.SQL.Text := sString;
            Memo1.Text      :=CDSet5.SQL.Text ;

           CDSet5.Active:= True;

           if CDSet5.IsEmpty then
           begin
             MessageDlg('자료가 없습니다.', mtWarning, [mbOk], 0);
             Exit;
           end;

{      sString := '';
           CDSet5.Active:= False;
           CDSet5.SQL.Clear;
           sString :=' SELECT DEPT_CD, JOBTYPE_CD, POSRK_CD, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''0'' THEN 1 END),0) Y00,  '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''1'' THEN 1 END),0) Y01,  '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''2'' THEN 1 END),0) Y02,  '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''3'' THEN 1 END),0) Y03,  '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''4'' THEN 1 END),0) Y04,  '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''5'' THEN 1 END),0) Y05,  '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''6'' THEN 1 END),0) Y06,  '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''7'' THEN 1 END),0) Y07,  '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''8'' THEN 1 END),0) Y08,  '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''9'' THEN 1 END),0) Y09,  '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''10'' THEN 1 END),0) Y10, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''11'' THEN 1 END),0) Y11, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''12'' THEN 1 END),0) Y12, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''13'' THEN 1 END),0) Y13, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''14'' THEN 1 END),0) Y14, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''15'' THEN 1 END),0) Y15, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''16'' THEN 1 END),0) Y16, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''17'' THEN 1 END),0) Y17, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''18'' THEN 1 END),0) Y18, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''19'' THEN 1 END),0) Y19, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''20'' THEN 1 END),0) Y20, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''21'' THEN 1 END),0) Y21, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''22'' THEN 1 END),0) Y22, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''23'' THEN 1 END),0) Y23, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''24'' THEN 1 END),0) Y24, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''25'' THEN 1 END),0) Y25, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''26'' THEN 1 END),0) Y26, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''27'' THEN 1 END),0) Y27, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''28'' THEN 1 END),0) Y28, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''29'' THEN 1 END),0) Y29, '
                    +'    ISNULL(SUM(1),0) YYY '
                    +' FROM '
                    +'   ( SELECT DEPT_CD, JOBTYPE_CD, POSRK_CD, '
                    +'        CONVERT(VARCHAR, DATEDIFF(YY, CONVERT(DATETIME, BLN_DTE), CONVERT(DATETIME, ''' + DateToStr2(DTP1.Date) + '''))) YEAR '
                    +'     FROM GAINSAMT '
                    +'     WHERE RET_DTE IS NULL ';
           // 소속
           if (DBLCBox099.Text <> '') then
             sString := sString + ' AND DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ';
           // 직급
           if (DBLCBox0507.Text <> '') then
             sString := sString + ' AND POSRK_CD = ''' + DBLCBox0507.KeyValue + ''' ';
           // 직종
           if (DBLCBox005.Text <> '') then
             sString := sString + ' AND JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ';
           // 직무
           if (DBLCBox009.Text <> '') then
             sString := sString + ' AND JOB_CD = ''' + DBLCBox009.KeyValue + ''' ';

           sString := sString + ' ) A ';

           //일반직에 체크되었을때 일반직종만 조회
           if cbx_jobtype.State = cbchecked then
           begin
             sString := sString + ' WHERE JOBTYPE_CD IN (''02'', ''31'', ';
             sString := sString + '    ''32'',''33'',''34'',''35'', '     ;
             sString := sString + '    ''36'',''37'',''38'',''40'',''41'', ';
             sString := sString + '    ''42'',''43'',''45'',''46'',''47'', ';
             sString := sString + '    ''48'',''51'',''52'',''63'',''71'', ';
             sString := sString + '    ''72'',''73'',''74'',''75'',''76'', ';
             sString := sString + '    ''77'',''78'',''79'',''80'',''81'', ''99'') ';
           end;

           sString := sString +' GROUP BY DEPT_CD, JOBTYPE_CD, POSRK_CD ';
           sString := sString +' ORDER BY DEPT_CD, JOBTYPE_CD, POSRK_CD';

           CDSet5.SQL.Text := sString;
           CDSet5.Active:= True;

           if CDSet5.IsEmpty then
           begin
             MessageDlg('자료가 없습니다.', mtWarning, [mbOk], 0);
             Exit;
           end; }
end;

procedure TGA1800S.CDSet6_Open_procedure;
var
  sString : String;
begin
      sString := '';
           CDSet6.Active:= False;
           CDSet6.SQL.Clear;

            sString :=  'SELECT  h.JOBTYPE1_CD'
                    +'       , a.ID '
                    +'       , a.NM '
                    +'       , substring(a.SSN,1,6)+''-''+ substring(a.SSN,7,7)    SSN1  '
                    +'       , substring(a.IN_DTE,1,4)+''-''+ substring(a.IN_DTE,5,2)+''-''+substring(a.IN_DTE,7,2)  IN_DTE1'
                    +'       , a.JOBTYPE_CD             '
                    +'       , b.CODNAME AS JOB_NM      '
                    +'       , a.POSRK_CD               '
                    +'       , c.CODNAME AS POSRK_NM    '
                    +'       , a.PYSTEP                 '
                    +'       , a.DEPT_CD                '
                    +'       , d.DEPT_NM AS DEPT_NM     '
                    +'       /* , e.DEPT_NM AS COST_UNT_NM*/ '
                    +'       , case  when  ((a.POS_EDTE1 >=''' + DateToStr2(DTP1.Date) + ''') or (isnull(a.POS_EDTE1,'''') = '''')) then   f.CODNAME  else '''' end DUTY_NM  '
                    +'       , case  when  ((a.POS_EDTE1 >=''' + DateToStr2(DTP1.Date) + ''') or (isnull(a.POS_EDTE1,'''') = '''')) then   a.DUTY_CD1  else ''''end DUTY_CD1 '
                    +'       , ISNULL(CONVERT(VARCHAR, DATEDIFF(YY, CONVERT(DATETIME, a.POSRK_DTE),CONVERT(DATETIME, ''' + DateToStr2(DTP1.Date) + '''))), ''0'') YEAR '
                    +'       , substring(a.BLN_DTE,1,4)+''-''+ substring(a.BLN_DTE,5,2)+''-''+substring(a.BLN_DTE,7,2)  BLN_DTE1 '
                    +'       , substring(a.POSRK_DTE,1,4)+''-''+ substring(a.POSRK_DTE,5,2)+''-''+substring(a.POSRK_DTE,7,2)  POSRK_DTE1 '
                    +'       , a.JOB_CD '
                    +'       ,g.CODNAME  JOBNM '
                    +'       ,a.BRANCH_CD  ,a.SSN, a.IN_DTE ,a.BLN_DTE ,a.POSRK_DTE , 1 num  '
                    +'FROM GAINSAMT a , CCCODEST b , CCCODEST  c'
                    +'    ,CCDEPART d /* CCDEPART e*/  '
                    +'    ,CCCODEST f , CCCODEST g  , GBSALBCT h '
                  // 이렇게하면 텍스트로 인지하여 < >에서 누락이 있음  convert int로 바꿈 소속부서발령일이라    BLN_DTE
                  //  +'WHERE CONVERT(VARCHAR, DATEDIFF(YY, CONVERT(DATETIME, a.BLN_DTE),CONVERT(DATETIME, ''' + DateToStr2(DTP1.Date) + '''))) BETWEEN ''0'' AND ''40'' '
                     //입사일이상한게 있군..
                  //  +'WHERE convert(int,(CONVERT(VARCHAR, DATEDIFF(YY, CONVERT(DATETIME, a.IN_DTE),CONVERT(DATETIME, ''' + DateToStr2(DTP1.Date) + '''))))) BETWEEN 0 AND 40 '
                    +' WHERE a.JOBTYPE_CD = b.CCD '
                    +'  AND b.CODEGUBN = ''005'' '
                    +'  AND a.POSRK_CD  = c.CCD  '
                    +'  AND c.CODEGUBN = ''007'' '
                    +'  AND a.DEPT_CD   *= d.DEPT_CD '
                    +'  /*AND a.BRANCH_CD *= e.DEPT_CD*/   '
                    +'  AND  a.DUTY_CD1 *=f.CCD   '
                    +'  AND  f.CODEGUBN = ''008'' '
                    +'  AND  f.YN = ''Y''         '
                    +'  AND  g.CODEGUBN = ''009'' '
                    +'  AND  a.JOB_CD *= g.CCD    '
                    +'  AND  substring(a.ID,1,1) not in (''T'',''Y'',''U'')';

            //일반직에 체크되었을때 일반직종만 조회
            //out join 이라    JOBTYPE1_CD조건절이 먹지않으므로 일반직만 구할때는   a.ID     = h.ID
              if cbx_jobtype.State = cbchecked then
                begin
                sString := sString + '  AND  a.ID     = h.ID  AND h.JOBTYPE1_CD =''1'' ';
                end
              else
                begin
                sString := sString + ' AND  a.ID     *= h.ID  ';
                end;

            // 소속
            if (DBLCBox099.Text <> '') then
              sString := sString + ' AND a.DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ';
            // 직급
            if (DBLCBox0507.Text <> '') then
              sString := sString + ' AND a.POSRK_CD = ''' + DBLCBox0507.KeyValue + ''' ';
            // 직종
            if (DBLCBox005.Text <> '') then
              sString := sString + ' AND a.JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ';
            // 직무
            if (DBLCBox009.Text <> '') then
              sString := sString + ' AND a.JOB_CD = ''' + DBLCBox009.KeyValue + ''' ';


           sString := sString  + '  AND a.RET_DTE IS NULL  ';

           sString := sString +' ORDER BY   d.DEPT_NM ';

            if Index_String <> '' then
              sString := sString +',' +Index_String;

            CDSet6.SQL.Text := sString;
            Memo1.Text :=    CDSet6.SQL.Text ;
            CDSet6.Active   := True;

            if CDSet6.IsEmpty then
            begin
              MessageDlg('자료가 없습니다.', mtWarning, [mbOk], 0);
              Exit;
            end;

{      sString := '';
           CDSet6.Active:= False;
           CDSet6.SQL.Clear;

           sString := ' SELECT JOBTYPE_CD, NM, POSRK_CD, ID, DUTY_CD1, '
                     +'    SSN, JOB_CD, BRANCH_CD, PYSTEP, DEPT_CD, IN_DTE, '
                     +'    ISNULL(CONVERT(VARCHAR, DATEDIFF(YY, CONVERT(DATETIME, BLN_DTE),CONVERT(DATETIME, ''' + DateToStr2(DTP1.Date) + '''))), ''0'') YEAR, '
                     +'    BLN_DTE, POSRK_DTE '
                     +' FROM GAINSAMT '
                     +' WHERE CONVERT(VARCHAR, DATEDIFF(YY, CONVERT(DATETIME, BLN_DTE),CONVERT(DATETIME, ''' + DateToStr2(DTP1.Date) + '''))) BETWEEN ''' + SpinEditMin.Text + ''' AND ''' + SpinEditMax.Text + ''' ';

                    // 소속
                    if (DBLCBox099.Text <> '') then
                      sString := sString + ' AND DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ';
                    // 직급
                    if (DBLCBox0507.Text <> '') then
                      sString := sString + ' AND POSRK_CD = ''' + DBLCBox0507.KeyValue + ''' ';
                    // 직종
                    if (DBLCBox005.Text <> '') then
                      sString := sString + ' AND JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ';
                    // 직무
                    if (DBLCBox009.Text <> '') then
                      sString := sString + ' AND JOB_CD = ''' + DBLCBox009.KeyValue + ''' ';

                    //일반직에 체크되었을때 일반직종만 조회
                    if cbx_jobtype.State = cbchecked then
                    begin
                      sString := sString + ' AND JOBTYPE_CD IN (''02'', ''31'', ';
                      sString := sString + '    ''32'',''33'',''34'',''35'', '     ;
                      sString := sString + '    ''36'',''37'',''38'',''40'',''41'', ';
                      sString := sString + '    ''42'',''43'',''45'',''46'',''47'', ';
                      sString := sString + '    ''48'',''51'',''52'',''63'',''71'', ';
                      sString := sString + '    ''72'',''73'',''74'',''75'',''76'', ';
                      sString := sString + '    ''77'',''78'',''79'',''80'',''81'', ''99'') ';
                    end;

            sString := sString +' AND RET_DTE IS NULL ';

            if Index_String <> '' then
              sString := sString +' ORDER BY ' + Index_String;

            CDSet6.SQL.Text := sString;
            CDSet6.Active   := True;

            if CDSet6.IsEmpty then
            begin
              MessageDlg('자료가 없습니다.', mtWarning, [mbOk], 0);
              Exit;
            end;
           }
end;

procedure TGA1800S.CDSet7_Open_procedure;
var
  sString : String;
begin
      sString := '';
           CDSet7.Active:= False;
           CDSet7.SQL.Clear;

           sString :=' SELECT A.JOB_NM, A.POSRK_NM, A.JOBTYPE_CD, A.POSRK_CD, '  // A.DEPT_NM, A.DEPT_CD,
//             sString :=' SELECT A.JOB_NM, A.POSRK_NM,  '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''18'' THEN 1 END),0) Y18,  '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''19'' THEN 1 END),0) Y19,  '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''20'' THEN 1 END),0) Y20,  '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''21'' THEN 1 END),0) Y21,  '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''22'' THEN 1 END),0) Y22,  '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''23'' THEN 1 END),0) Y23,  '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''24'' THEN 1 END),0) Y24,  '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''25'' THEN 1 END),0) Y25,  '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''26'' THEN 1 END),0) Y26,  '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''27'' THEN 1 END),0) Y27,  '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''28'' THEN 1 END),0) Y28, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''29'' THEN 1 END),0) Y29, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''30'' THEN 1 END),0) Y30, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''31'' THEN 1 END),0) Y31, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''32'' THEN 1 END),0) Y32, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''33'' THEN 1 END),0) Y33, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''34'' THEN 1 END),0) Y34, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''35'' THEN 1 END),0) Y35, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''36'' THEN 1 END),0) Y36, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''37'' THEN 1 END),0) Y37, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''38'' THEN 1 END),0) Y38, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''39'' THEN 1 END),0) Y39, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''40'' THEN 1 END),0) Y40, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''41'' THEN 1 END),0) Y41, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''42'' THEN 1 END),0) Y42, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''43'' THEN 1 END),0) Y43, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''44'' THEN 1 END),0) Y44, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''45'' THEN 1 END),0) Y45, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''46'' THEN 1 END),0) Y46, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''47'' THEN 1 END),0) Y47, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''48'' THEN 1 END),0) Y48, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''49'' THEN 1 END),0) Y49, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''50'' THEN 1 END),0) Y50, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''51'' THEN 1 END),0) Y51, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''52'' THEN 1 END),0) Y52, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''53'' THEN 1 END),0) Y53, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''54'' THEN 1 END),0) Y54, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''55'' THEN 1 END),0) Y55, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''56'' THEN 1 END),0) Y56, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''57'' THEN 1 END),0) Y57, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''58'' THEN 1 END),0) Y58, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''59'' THEN 1 END),0) Y59, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''60'' THEN 1 END),0) Y60, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''61'' THEN 1 END),0) Y61, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''62'' THEN 1 END),0) Y62, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''63'' THEN 1 END),0) Y63, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''64'' THEN 1 END),0) Y64, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''65'' THEN 1 END),0) Y65, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''66'' THEN 1 END),0) Y66, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''67'' THEN 1 END),0) Y67, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''68'' THEN 1 END),0) Y68, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''69'' THEN 1 END),0) Y69, '
                    +'    ISNULL(SUM(1),0) YYY '
                    +' FROM '
                    +' ( SELECT  h.JOBTYPE1_CD'
                    +'       , a.ID '
                    +'       , a.NM '
                    +'       , substring(a.SSN,1,6)+''-''+ substring(a.SSN,7,7)    SSN1  '
                    +'       , substring(a.IN_DTE,1,4)+''-''+ substring(a.IN_DTE,5,2)+''-''+substring(a.IN_DTE,7,2)  IN_DTE1'
                    +'       , a.JOBTYPE_CD             '
                    +'       , b.CODNAME AS JOB_NM      '
                    +'       , a.POSRK_CD               '
                    +'       , c.CODNAME AS POSRK_NM    '
                    +'       , a.PYSTEP                 '
                    +'       , a.DEPT_CD                '
                    +'       , d.DEPT_NM AS DEPT_NM     '
                    +'       /* , e.DEPT_NM AS COST_UNT_NM*/ '
                    +'       , case  when  ((a.POS_EDTE1 >=''' + DateToStr2(DTP1.Date) + ''') or (isnull(a.POS_EDTE1,'''') = '''')) then   f.CODNAME  else '''' end DUTY_NM  '
                    +'       , case  when  ((a.POS_EDTE1 >=''' + DateToStr2(DTP1.Date) + ''') or (isnull(a.POS_EDTE1,'''') = '''')) then   a.DUTY_CD1  else ''''end DUTY_CD1 '
                    +'       , case  when substring(a.SSN,7,1) in (''1'',''2'',''5'',''6'')  then  CONVERT(VARCHAR(3), DATEDIFF(YY, CONVERT(DATETIME, ''19''||SUBSTRING(a.SSN, 1,2)), CONVERT(DATETIME, ''' + DateToStr2(DTP1.Date) + '''))) '
                    +'               when substring(a.SSN,7,1) in (''3'',''4'',''7'',''8'')  then  CONVERT(VARCHAR(3), DATEDIFF(YY, CONVERT(DATETIME, ''20''||SUBSTRING(a.SSN, 1,2)), CONVERT(DATETIME, ''' + DateToStr2(DTP1.Date) + '''))) '
                    +'               else  CONVERT(VARCHAR(3), DATEDIFF(YY, CONVERT(DATETIME, ''19''||SUBSTRING(a.SSN, 1,2)), CONVERT(DATETIME, ''' + DateToStr2(DTP1.Date) + '''))) end  YEAR '
                    +'       , substring(a.BLN_DTE,1,4)+''-''+ substring(a.BLN_DTE,5,2)+''-''+substring(a.BLN_DTE,7,2)  BLN_DTE1 '
                    +'       , substring(a.POSRK_DTE,1,4)+''-''+ substring(a.POSRK_DTE,5,2)+''-''+substring(a.POSRK_DTE,7,2)  POSRK_DTE1 '
                    +'       , a.JOB_CD '
                    +'       ,g.CODNAME  JOBNM '
                    +'       ,a.BRANCH_CD  ,a.SSN, a.IN_DTE ,a.BLN_DTE ,a.POSRK_DTE , 1 num  '
                    +'FROM GAINSAMT a , CCCODEST b , CCCODEST  c'
                    +'    ,CCDEPART d /* CCDEPART e*/  '
                    +'    ,CCCODEST f , CCCODEST g  , GBSALBCT h '
                  // 이렇게하면 텍스트로 인지하여 < >에서 누락이 있음  convert int로 바꿈 소속부서발령일이라    BLN_DTE
                  //  +'WHERE CONVERT(VARCHAR, DATEDIFF(YY, CONVERT(DATETIME, a.BLN_DTE),CONVERT(DATETIME, ''' + DateToStr2(DTP1.Date) + '''))) BETWEEN ''0'' AND ''40'' '
                     //입사일이상한게 있군..
                  //  +'WHERE convert(int,(CONVERT(VARCHAR, DATEDIFF(YY, CONVERT(DATETIME, a.IN_DTE),CONVERT(DATETIME, ''' + DateToStr2(DTP1.Date) + '''))))) BETWEEN 0 AND 40 '
                    +' WHERE a.JOBTYPE_CD = b.CCD '
                    +'  AND b.CODEGUBN = ''005'' '
                    +'  AND a.POSRK_CD  = c.CCD  '
                    +'  AND c.CODEGUBN = ''007'' '
                    +'  AND a.DEPT_CD   *= d.DEPT_CD '
                    +'  /*AND a.BRANCH_CD *= e.DEPT_CD*/   '
                    +'  AND  a.DUTY_CD1 *=f.CCD   '
                    +'  AND  f.CODEGUBN = ''008'' '
                    +'  AND  f.YN = ''Y''         '
                    +'  AND  g.CODEGUBN = ''009'' '
                    +'  AND  a.JOB_CD *= g.CCD    '
                    +'  AND  substring(a.ID,1,1) not in (''T'',''Y'',''U'')';

            //일반직에 체크되었을때 일반직종만 조회
            //out join 이라    JOBTYPE1_CD조건절이 먹지않으므로 일반직만 구할때는   a.ID     = h.ID
              if cbx_jobtype.State = cbchecked then
                begin
                sString := sString + '  AND  a.ID     = h.ID  AND h.JOBTYPE1_CD =''1'' ';
                end
              else
                begin
                sString := sString + ' AND  a.ID     *= h.ID  ';
                end;

            // 소속
            if (DBLCBox099.Text <> '') then
              sString := sString + ' AND a.DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ';
            // 직급
            if (DBLCBox0507.Text <> '') then
              sString := sString + ' AND a.POSRK_CD = ''' + DBLCBox0507.KeyValue + ''' ';
            // 직종
            if (DBLCBox005.Text <> '') then
              sString := sString + ' AND a.JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ';
            // 직무
            if (DBLCBox009.Text <> '') then
              sString := sString + ' AND a.JOB_CD = ''' + DBLCBox009.KeyValue + ''' ';


           sString := sString  + '  AND a.RET_DTE IS NULL  ) A ';

           sString := sString +' GROUP BY  A.JOB_NM, A.POSRK_NM, A.JOBTYPE_CD, A.POSRK_CD ';
           sString := sString +' ORDER BY  A.JOB_NM, A.POSRK_NM ';

           CDSet7.SQL.Text := sString;
           CDSet7.SQL.SaveToFile('C:\CDSet7.TXT.');
           CDSet7.Active:= True;
{
      sString := '';
           CDSet7.Active:= False;
           CDSet7.SQL.Clear;

           sString :=' SELECT DEPT_CD, JOBTYPE_CD, POSRK_CD, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''18'' THEN 1 END),0) Y18,  '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''19'' THEN 1 END),0) Y19,  '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''20'' THEN 1 END),0) Y20,  '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''21'' THEN 1 END),0) Y21,  '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''22'' THEN 1 END),0) Y22,  '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''23'' THEN 1 END),0) Y23,  '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''24'' THEN 1 END),0) Y24,  '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''25'' THEN 1 END),0) Y25,  '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''26'' THEN 1 END),0) Y26,  '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''27'' THEN 1 END),0) Y27,  '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''28'' THEN 1 END),0) Y28, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''29'' THEN 1 END),0) Y29, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''30'' THEN 1 END),0) Y30, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''31'' THEN 1 END),0) Y31, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''32'' THEN 1 END),0) Y32, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''33'' THEN 1 END),0) Y33, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''34'' THEN 1 END),0) Y34, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''35'' THEN 1 END),0) Y35, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''36'' THEN 1 END),0) Y36, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''37'' THEN 1 END),0) Y37, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''38'' THEN 1 END),0) Y38, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''39'' THEN 1 END),0) Y39, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''40'' THEN 1 END),0) Y40, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''41'' THEN 1 END),0) Y41, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''42'' THEN 1 END),0) Y42, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''43'' THEN 1 END),0) Y43, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''44'' THEN 1 END),0) Y44, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''45'' THEN 1 END),0) Y45, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''46'' THEN 1 END),0) Y46, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''47'' THEN 1 END),0) Y47, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''48'' THEN 1 END),0) Y48, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''49'' THEN 1 END),0) Y49, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''50'' THEN 1 END),0) Y50, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''51'' THEN 1 END),0) Y51, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''52'' THEN 1 END),0) Y52, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''53'' THEN 1 END),0) Y53, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''54'' THEN 1 END),0) Y54, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''55'' THEN 1 END),0) Y55, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''56'' THEN 1 END),0) Y56, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''57'' THEN 1 END),0) Y57, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''58'' THEN 1 END),0) Y58, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''59'' THEN 1 END),0) Y59, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''60'' THEN 1 END),0) Y60, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''61'' THEN 1 END),0) Y61, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''62'' THEN 1 END),0) Y62, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''63'' THEN 1 END),0) Y63, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''64'' THEN 1 END),0) Y64, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''65'' THEN 1 END),0) Y65, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''66'' THEN 1 END),0) Y66, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''67'' THEN 1 END),0) Y67, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''68'' THEN 1 END),0) Y68, '
                    +'    ISNULL(SUM(CASE YEAR WHEN ''69'' THEN 1 END),0) Y69, '
                    +'    ISNULL(SUM(1),0) YYY '
                    +' FROM '
                    +'   ( SELECT DEPT_CD, JOBTYPE_CD, POSRK_CD, '
                    +'        CONVERT(VARCHAR(3), DATEDIFF(YY, CONVERT(DATETIME, ''19''||SUBSTRING(SSN, 1,2)), GETDATE())) YEAR '
                    +'     FROM GAINSAMT '
                    +'     WHERE RET_DTE IS NULL ';
           // 소속
           if (DBLCBox099.Text <> '') then
             sString := sString + ' AND DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ';
           // 직급
           if (DBLCBox0507.Text <> '') then
             sString := sString + ' AND POSRK_CD = ''' + DBLCBox0507.KeyValue + ''' ';
           // 직종
           if (DBLCBox005.Text <> '') then
             sString := sString + ' AND JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ';
           // 직무
           if (DBLCBox009.Text <> '') then
             sString := sString + ' AND JOB_CD = ''' + DBLCBox009.KeyValue + ''' ';

           sString := sString + ' ) A ';

           //일반직에 체크되었을때 일반직종만 조회
           if cbx_jobtype.State = cbchecked then
           begin
             sString := sString + ' WHERE JOBTYPE_CD IN (''02'', ''31'', ';
             sString := sString + '    ''32'',''33'',''34'',''35'', '     ;
             sString := sString + '    ''36'',''37'',''38'',''40'',''41'', ';
             sString := sString + '    ''42'',''43'',''45'',''46'',''47'', ';
             sString := sString + '    ''48'',''51'',''52'',''63'',''71'', ';
             sString := sString + '    ''72'',''73'',''74'',''75'',''76'', ';
             sString := sString + '    ''77'',''78'',''79'',''80'',''81'', ''99'') ';
           end;

           sString := sString +' GROUP BY DEPT_CD, JOBTYPE_CD, POSRK_CD';

           CDSet7.SQL.Text := sString;
           CDSet7.Active:= True;
}
end;

procedure TGA1800S.bbt_printClick(Sender: TObject);
var
  sString : String;
begin
   if rg_1.ItemIndex = -1 then
   begin
     MessageDlg('출력물을 선택하십시오.', mtWarning, [mbOk], 0);
     Exit;
   end;

   Try
     Screen.Cursor := crHourGlass ;//모래시계시작

     case rg_1.ItemIndex of
     0 :  //직종직급별근속년수현황
        begin
          //--------------------------------------------------------------------
          // Description	: 직종직급별 근속년수현황명세서를 조회한다.1800화면(1)
          // Relational Table: GAINSAMT
          //--------------------------------------------------------------------
          CDSet1_Open_procedure;
           //출력시작
           if cbx_5.State = cbUnchecked then
           begin
              GA8160R := TGA8160R.create(Application);
              // 통계기준일자를 찍는다
              GA8160R.QRLabelDate.Caption :=  DateToStr(DTP1.Date);
              // 조회근속년수를 찍는다
              GA8160R.QRLabelTerm.Caption :=  '0년 ~ '+ '29년';
              // 조회조건을 찍는다
              GA8160R.QRLabelCondition.Caption :=
                                                  DBLCBox099.Text  +'   직종 : ' +
                                                  DBLCBox005.Text  +'   직급 : ' +
                                                  DBLCBox0507.Text +'   직무 : ' + DBLCBox009.Text ;
              Screen.Cursor := crDefault ;
              GA8160R.QuickRep1.preview;
              GA8160R.Close;
           end
           else
           begin
              GA8160R5 := TGA8160R5.create(Application);
              // 통계기준일자를 찍는다
              GA8160R5.QRLabelDate.Caption :=  DateToStr(DTP1.Date);
              // 조회근속년수를 찍는다
              GA8160R5.QRLabelTerm.Caption :=  '0년 ~ '+ '29년';
              // 조회조건을 찍는다
              GA8160R5.QRLabelCondition.Caption :=
                    DBLCBox099.Text +'   직종 : '+
                    DBLCBox005.Text +'   직급 : '+
                    DBLCBox0507.Text +'   직무 : ' + DBLCBox009.Text ;

              Screen.Cursor := crDefault ;//모래시계끝

              GA8160R5.QuickRep1.preview;
              GA8160R5.Close;
           end;
        end;
     1 :  //개인별근속년수명세서
        begin
          GA8162R := TGA8162R.create(Application);

          //--------------------------------------------------------------------
          // Description	: 개인별근속년수명세서를 조회한다.1800화면(2)
          // Relational Table: GAINSAMT
          //--------------------------------------------------------------------
          CDSet2_Open_procedure;

           //기준일자를 찍는다
           GA8162R.QRLabelDate.Caption :=  DateToStr(DTP1.Date);
           //조회근속년수를 찍는다
           GA8162R.QRLabelTerm.Caption :=  SpinEditMin.Text+'년 ~ '+SpinEditMax.Text+'년';
           //조회조건을 찍는다
           if (DBLCBox099.Text <> '' ) then
                GA8162R.QRLblSosok.caption := DBLCBox099.text
           else GA8162R.QRLblSosok.caption := '모든부서';
           if (DBLCBox005.Text <> '' ) then
                GA8162R.QRLblJikjong.caption := DBLCBox005.Text
           else GA8162R.QRLblJikjong.caption := 'ALL';
           if (DBLCBox0507.Text <> '') then
                GA8162R.QRLblJikgub.caption := DBLCBox0507.Text
           else GA8162R.QRLblJikgub.caption := 'ALL';
           if (DBLCBox009.Text <> '' ) then
                GA8162R.QRLblJikmoo.caption := DBLCBox009.Text
           else GA8162R.QRLblJIkmoo.caption := 'ALL';
           //SYSTEM DATE 출력
           GA8162R.QRLblDate.Caption :=   GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value
                                     +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value
                                     +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value;

           {출력순서를 레포트에 보여주는 부분}
           GA8162R.qrlb_Sequence.Caption :=   pn_Seq1.Caption+'  '
                                            + pn_Seq2.Caption+'  '
                                            + pn_Seq3.Caption+'  '
                                            + pn_Seq4.Caption;

           Screen.Cursor := crDefault ;//모래시계끝

           GA8162R.QuickRep1.preview;
           GA8162R.Close;
        end;
     2 :   //현직급년수분포현황
        begin
          //--------------------------------------------------------------------
          // Description	: 현직급년수분포현황명세서를 조회한다.1800화면(3)
          // Relational Table: GAINSAMT
          //--------------------------------------------------------------------
           CDSet3_Open_procedure;
           //출력시작
           if cbx_5.State = cbUnchecked then
           begin
              GA8180R := TGA8180R.create(Application);
              // 통계기준일자를 찍는다
              GA8180R.QRLabelDate.Caption :=  DateToStr(DTP1.Date);
              // 조회근속년수를 찍는다
              GA8180R.QRLabelTerm.Caption :=  '0년 ~ '+ '29년';
              // 조회조건을 찍는다
              GA8180R.QRLabelCondition.Caption :=
                                                 DBLCBox099.Text  +'   직종 : ' +
                                                 DBLCBox005.Text  +'   직급 : ' +
                                                 DBLCBox0507.Text +'   직무 : ' + DBLCBox009.Text ;

              Screen.Cursor := crDefault ;
              GA8180R.QuickRep1.preview;
              GA8180R.Close;
           end
           else
           begin
              GA8180R5 := TGA8180R5.create(Application);
              // 통계기준일자를 찍는다
              GA8180R5.QRLabelDate.Caption :=  DateToStr(DTP1.Date);
              // 조회근속년수를 찍는다
              GA8180R5.QRLabelTerm.Caption :=  '0년 ~ '+ '29년';
              // 조회조건을 찍는다
              GA8180R5.QRLabelCondition.Caption :=
                                                  DBLCBox099.Text  +'   직종 : ' +
                                                  DBLCBox005.Text  +'   직급 : ' +
                                                  DBLCBox0507.Text +'   직무 : ' + DBLCBox009.Text ;

              Screen.Cursor := crDefault ;
              GA8180R5.QuickRep1.preview;
              GA8180R5.Close;
           end;
        end;
     3 :   //개인별직급년수명세서
        begin
           GA8182R := TGA8182R.create(Application);

           //-------------------------------------------------------------------
           // Description	: 개인별직급년수명세서를 조회한다.1800화면(4)
           // Relational Table: GAINSAMT
           //-------------------------------------------------------------------
           CDSet4_Open_procedure;
           //기준일자를 찍는다
           GA8182R.QRLabelDate.Caption :=  DateToStr(DTP1.Date);
           //조회근속년수를 찍는다
           GA8182R.QRLabelTerm.Caption :=  SpinEditMin.Text+'년 ~ '+SpinEditMax.Text+'년';
           //조회조건을 찍는다
           if (DBLCBox099.Text <> '' ) then
                GA8182R.QRLblSosok.caption := DBLCBox099.text
           else GA8182R.QRLblSosok.caption := '모든부서';
           if (DBLCBox005.Text <> '' ) then
                GA8182R.QRLblJikjong.caption := DBLCBox005.Text
           else GA8182R.QRLblJikjong.caption := 'ALL';
           if (DBLCBox0507.Text <> '') then
                GA8182R.QRLblJikgub.caption := DBLCBox0507.Text
           else GA8182R.QRLblJikgub.caption := 'ALL';
           if (DBLCBox009.Text <> '' ) then
                GA8182R.QRLblJikmoo.caption := DBLCBox009.Text
           else GA8182R.QRLblJIkmoo.caption := 'ALL';
           //SYSTEM DATE 출력
           GA8182R.QRLblDate.Caption :=   GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value
                                     +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value
                                     +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value;

           {출력순서를 레포트에 보여주는 부분}
           GA8182R.qrlb_Sequence.Caption :=  pn_Seq1.Caption+'  '
                                            +pn_Seq2.Caption+'  '
                                            +pn_Seq3.Caption+'  '
                                            +pn_Seq4.Caption;

           Screen.Cursor := crDefault ;//모래시계끝

           GA8182R.QuickRep1.preview;
           GA8182R.Close;
        end;
     4 :    //현소속부서근무년수분포현황
        begin
           //-------------------------------------------------------------------
           // Description	: 현소속부서근무년수분포현황명세서를 조회한다.1800화면(5)
           // Relational Table: GAINSAMT
           //-------------------------------------------------------------------
           CDSet5_Open_procedure;
           //출력시작
           if cbx_5.State = cbUnchecked then
           begin
              GA8200R := TGA8200R.create(Application);
              // 통계기준일자를 찍는다
              GA8200R.QRLabelDate.Caption :=  DateToStr(DTP1.Date);
              // 조회근속년수를 찍는다
              GA8200R.QRLabelTerm.Caption :=  '0년 ~ '+ '29년';
              // 조회조건을 찍는다
              GA8200R.QRLabelCondition.Caption :=
                                                  DBLCBox099.Text  +'   직종 : ' +
                                                  DBLCBox005.Text  +'   직급 : ' +
                                                  DBLCBox0507.Text +'   직무 : ' + DBLCBox009.Text ;

              Screen.Cursor := crDefault ;
              GA8200R.QuickRep1.preview;
              GA8200R.Close;
           end
           else
           begin
              GA8200R5 := TGA8200R5.create(Application);
              // 통계기준일자를 찍는다
              GA8200R5.QRLabelDate.Caption :=  DateToStr(DTP1.Date);
              // 조회근속년수를 찍는다
              GA8200R5.QRLabelTerm.Caption :=  '0년 ~ '+ '29년';
              // 조회조건을 찍는다
              GA8200R5.QRLabelCondition.Caption :=
                                                  DBLCBox099.Text  +'   직종 : ' +
                                                  DBLCBox005.Text  +'   직급 : ' +
                                                  DBLCBox0507.Text +'   직무 : ' + DBLCBox009.Text ;

              Screen.Cursor := crDefault ;
              GA8200R5.QuickRep1.preview;
              GA8200R5.Close;
           end;
        end;
     5 :    //부서별개인별근무년수명세서
        begin
           GA8202R := TGA8202R.create(Application);

           //-------------------------------------------------------------------
           // Description	: 부서별개인별근무년수명세서를 조회한다.1800화면(6)
           // Relational Table: GAINSAMT
           //-------------------------------------------------------------------
           CDSet6_Open_procedure;
           //기준일자를 찍는다
           GA8202R.QRLabelDate.Caption :=  DateToStr(DTP1.Date);
           //조회근속년수를 찍는다
           GA8202R.QRLabelTerm.Caption :=  SpinEditMin.Text+'년 ~ '+SpinEditMax.Text+'년';
           //조회조건을 찍는다
           if (DBLCBox099.Text <> '' ) then
                GA8202R.QRLblSosok.caption := DBLCBox099.text
           else GA8202R.QRLblSosok.caption := '모든부서';
           if (DBLCBox005.Text <> '' ) then
                GA8202R.QRLblJikjong.caption := DBLCBox005.Text
           else GA8202R.QRLblJikjong.caption := 'ALL';
           if (DBLCBox0507.Text <> '') then
                GA8202R.QRLblJikgub.caption := DBLCBox0507.Text
           else GA8202R.QRLblJikgub.caption := 'ALL';
           if (DBLCBox009.Text <> '' ) then
                GA8202R.QRLblJikmoo.caption := DBLCBox009.Text
           else GA8202R.QRLblJIkmoo.caption := 'ALL';
           //SYSTEM DATE 출력
           GA8202R.QRLblDate.Caption :=   GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value
                                     +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value
                                     +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value;

           {출력순서를 레포트에 보여주는 부분}
           GA8202R.qrlb_Sequence.Caption := pn_Seq1.Caption+'  '
                                           +pn_Seq2.Caption+'  '
                                           +pn_Seq3.Caption+'  '
                                           +pn_Seq4.Caption;

           Screen.Cursor := crDefault ;
           GA8202R.QuickRep1.preview;
           GA8202R.Close;
        end;
     6 :    //직종별연령분포현황
        begin
           GA8240R := TGA8240R.create(Application);

           //-------------------------------------------------------------------
           // Description	: 직종별연령분포현황명세서를 조회한다.1800화면(7)
           // Relational Table: GAINSAMT
           //-------------------------------------------------------------------
           CDSet7_Open_procedure;

           GA8240R.QRLabelCondition.Caption :=
                                              DBLCBox099.Text +'   직종 : '+
                                              DBLCBox005.Text +'   직급 : '+
                                              DBLCBox0507.Text +'  직무 : ' + DBLCBox009.Text ;

           Screen.Cursor := crDefault ;
           GA8240R.QuickRep1.preview;
           GA8240R.Close;
        end;
     end;

   finally
     Screen.Cursor := crDefault ;
   end;
end;

procedure TGA1800S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   st_DeptCd.Destroy;
   GA1800S := nil;
   Action  := caFree;
end;

procedure TGA1800S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGA1800S.CDSet1CalcFields(DataSet: TDataSet);
begin
   // 0 ~ 4년의 소계
   CDSet1Ca_Y04.Value := CDSet1Y00.Value + CDSet1Y01.Value +
                         CDSet1Y02.Value + CDSet1Y03.Value +
                         CDSet1Y04.Value ;
   // 10 ~ 14년의 소계
   CDSet1Ca_Y14.Value := CDSet1Y10.Value + CDSet1Y11.Value +
                         CDSet1Y12.Value + CDSet1Y13.Value +
                         CDSet1Y14.Value ;
   // 20 ~ 24년의 소계
   CDSet1Ca_Y24.Value := CDSet1Y20.Value + CDSet1Y21.Value +
                         CDSet1Y22.Value + CDSet1Y23.Value +
                         CDSet1Y24.Value ;
   // 5 ~ 9년의 소계
   CDSet1Ca_Y09.Value := CDSet1Y05.Value +
                         CDSet1Y06.Value + CDSet1Y07.Value +
                         CDSet1Y08.Value + CDSet1Y09.Value ;
   // 15 ~ 19년의 소계
   CDSet1Ca_Y19.Value := CDSet1Y15.Value +
                         CDSet1Y16.Value + CDSet1Y17.Value +
                         CDSet1Y18.Value + CDSet1Y19.Value ;
   // 25 ~ 29년의 소계
   CDSet1Ca_Y29.Value := CDSet1Y25.Value +
                         CDSet1Y26.Value + CDSet1Y27.Value +
                         CDSet1Y28.Value + CDSet1Y29.Value ;
   // 0 ~ 9년의 소계
   CDSet1Ca_Y0Y.Value := CDSet1Y00.Value + CDSet1Y01.Value +
                         CDSet1Y02.Value + CDSet1Y03.Value +
                         CDSet1Y04.Value + CDSet1Y05.Value +
                         CDSet1Y06.Value + CDSet1Y07.Value +
                         CDSet1Y08.Value + CDSet1Y09.Value ;
   // 10 ~ 19년의 소계
   CDSet1Ca_Y1Y.Value := CDSet1Y10.Value + CDSet1Y11.Value +
                         CDSet1Y12.Value + CDSet1Y13.Value +
                         CDSet1Y14.Value + CDSet1Y15.Value +
                         CDSet1Y16.Value + CDSet1Y17.Value +
                         CDSet1Y18.Value + CDSet1Y19.Value ;
   // 20 ~ 29년의 소계
   CDSet1Ca_Y2Y.Value := CDSet1Y20.Value + CDSet1Y21.Value +
                         CDSet1Y22.Value + CDSet1Y23.Value +
                         CDSet1Y24.Value + CDSet1Y25.Value +
                         CDSet1Y26.Value + CDSet1Y27.Value +
                         CDSet1Y28.Value + CDSet1Y29.Value ;
   //총계
   CDSet1Ca_YYY.Value := CDSet1Ca_Y0Y.Value + CDSet1Ca_Y1Y.Value +
                         CDSet1Ca_Y2Y.Value ;
end;
procedure TGA1800S.CDSet3CalcFields(DataSet: TDataSet);
begin
   // 0 ~ 4년의 소계
   CDSet3Ca_Y04.Value := CDSet3Y00.Value + CDSet3Y01.Value +
                         CDSet3Y02.Value + CDSet3Y03.Value +
                         CDSet3Y04.Value ;
   // 10 ~ 14년의 소계
   CDSet3Ca_Y14.Value := CDSet3Y10.Value + CDSet3Y11.Value +
                         CDSet3Y12.Value + CDSet3Y13.Value +
                         CDSet3Y14.Value ;
   // 20 ~ 24년의 소계
   CDSet3Ca_Y24.Value := CDSet3Y20.Value + CDSet3Y21.Value +
                         CDSet3Y22.Value + CDSet3Y23.Value +
                         CDSet3Y24.Value ;
   // 5 ~ 9년의 소계
   CDSet3Ca_Y09.Value := CDSet3Y05.Value +
                         CDSet3Y06.Value + CDSet3Y07.Value +
                         CDSet3Y08.Value + CDSet3Y09.Value ;
   // 15 ~ 19년의 소계
   CDSet3Ca_Y19.Value := CDSet3Y15.Value +
                         CDSet3Y16.Value + CDSet3Y17.Value +
                         CDSet3Y18.Value + CDSet3Y19.Value ;
   // 25 ~ 29년의 소계
   CDSet3Ca_Y29.Value := CDSet3Y25.Value +
                         CDSet3Y26.Value + CDSet3Y27.Value +
                         CDSet3Y28.Value + CDSet3Y29.Value ;

   // 0 ~ 9년의 소계
   CDSet3Ca_Y0Y.Value := CDSet3Y00.Value + CDSet3Y01.Value +
                         CDSet3Y02.Value + CDSet3Y03.Value +
                         CDSet3Y04.Value + CDSet3Y05.Value +
                         CDSet3Y06.Value + CDSet3Y07.Value +
                         CDSet3Y08.Value + CDSet3Y09.Value ;
   // 10 ~ 19년의 소계
   CDSet3Ca_Y1Y.Value := CDSet3Y10.Value + CDSet3Y11.Value +
                         CDSet3Y12.Value + CDSet3Y13.Value +
                         CDSet3Y14.Value + CDSet3Y15.Value +
                         CDSet3Y16.Value + CDSet3Y17.Value +
                         CDSet3Y18.Value + CDSet3Y19.Value ;
   // 20 ~ 29년의 소계
   CDSet3Ca_Y2Y.Value := CDSet3Y20.Value + CDSet3Y21.Value +
                         CDSet3Y22.Value + CDSet3Y23.Value +
                         CDSet3Y24.Value + CDSet3Y25.Value +
                         CDSet3Y26.Value + CDSet3Y27.Value +
                         CDSet3Y28.Value + CDSet3Y29.Value ;
   //총계
   CDSet3Ca_YYY.Value := CDSet3Ca_Y0Y.Value + CDSet3Ca_Y1Y.Value +
                         CDSet3Ca_Y2Y.Value ;
end;

procedure TGA1800S.DBLCBox005Click(Sender: TObject);
var
   sKeyValue : String;
begin
   if (DBLCBox005.KeyValue <> null) then
   begin
      //클라이언트 데이터셋을 초기화하기 위해 닫는다.
      GADMCOS.CDSet0507.Active := False;
      //직종콤보에서 직종코드를 얻어온다.
      sKeyValue := DBLCBox005.KeyValue;
      //직종에 대한직급만 선택한다.
      GADMCOS.CDSet0507.Filter   := 'JOBTYPE_CD = '''+sKeyValue+'''';   // 직급
      GADMCOS.CDSet0507.Filtered := True;
      GADMCOS.CDSet0507.Active   := True;
      cbx_jobtype.State          := cbunchecked;
   end;
end;

procedure TGA1800S.DBLCBox099KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
     DBLCBox099.KeyValue := '';
end;

procedure TGA1800S.DBLCBox005KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
   DBLCBox005.KeyValue := '';
end;

procedure TGA1800S.DBLCBox0507KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
   DBLCBox0507.KeyValue := '';
end;

procedure TGA1800S.DBLCBox009KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
   DBLCBox009.KeyValue := '';
end;

procedure TGA1800S.DBLCBox099Enter(Sender: TObject);
begin
  if (DBLCBox099.KeyValue <> null) then
  begin
    cbb_Dept.ItemIndex := st_DeptCd.IndexOf(DBLCBox099.KeyValue);
  end
  else
    cbb_Dept.ItemIndex := -1;

  cbb_Dept.Visible := True;
  DBLCBox099.Visible := False;
  cbb_Dept.SetFocus;
end;

procedure TGA1800S.cbb_DeptKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    if Length(Trim(cbb_Dept.Text)) = 0 then
      Exit;

    if cbb_Dept.DroppedDown then
    begin
      if cbb_Dept.ItemIndex >= 0 then
      begin
        DBLCBox099.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];

      end;
      cbb_Dept.DroppedDown := False;
    end
    else
    begin
      cbb_Dept.DroppedDown := True;
      Key := #0;
    end;
  end;
end;

procedure TGA1800S.cbb_DeptExit(Sender: TObject);
begin
  if cbb_Dept.ItemIndex >= 0 then
  begin
    DBLCBox099.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];
  end;

  if Length(Trim(cbb_Dept.Text)) = 0 then
  begin
    DBLCBox099.KeyValue := '';
  end;

  cbb_Dept.Visible := False;
  DBLCBox099.Visible := True;
end;

procedure TGA1800S.cbx_Dept_cdClick(Sender: TObject);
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

  Index_String := '';
  for i :=1 to 4 do
  begin
        if  (i < 4 ) and (arr_Pn[i + 1 ,2] <> '') then
             Index_String := Index_String + arr_Pn[i ,2] + ','
        else
             Index_String := Index_String + arr_Pn[i ,2];
  end;
end;

procedure TGA1800S.CDSet5CalcFields(DataSet: TDataSet);
begin
   // 0 ~ 4년의 소계
   CDSet5Ca_Y04.Value := CDSet5Y00.Value + CDSet5Y01.Value +
                         CDSet5Y02.Value + CDSet5Y03.Value +
                         CDSet5Y04.Value ;
   // 10 ~ 14년의 소계
   CDSet5Ca_Y14.Value := CDSet5Y10.Value + CDSet5Y11.Value +
                         CDSet5Y12.Value + CDSet5Y13.Value +
                         CDSet5Y14.Value ;
   // 20 ~ 24년의 소계
   CDSet5Ca_Y24.Value := CDSet5Y20.Value + CDSet5Y21.Value +
                         CDSet5Y22.Value + CDSet5Y23.Value +
                         CDSet5Y24.Value ;
   // 5 ~ 9년의 소계
   CDSet5Ca_Y09.Value := CDSet5Y05.Value +
                         CDSet5Y06.Value + CDSet5Y07.Value +
                         CDSet5Y08.Value + CDSet5Y09.Value ;
   // 15 ~ 19년의 소계
   CDSet5Ca_Y19.Value := CDSet5Y15.Value +
                         CDSet5Y16.Value + CDSet5Y17.Value +
                         CDSet5Y18.Value + CDSet5Y19.Value ;
   // 25 ~ 29년의 소계
   CDSet5Ca_Y29.Value := CDSet5Y25.Value +
                         CDSet5Y26.Value + CDSet5Y27.Value +
                         CDSet5Y28.Value + CDSet5Y29.Value ;

   // 0 ~ 9년의 소계
   CDSet5Ca_Y0Y.Value := CDSet5Y00.Value + CDSet5Y01.Value +
                         CDSet5Y02.Value + CDSet5Y03.Value +
                         CDSet5Y04.Value + CDSet5Y05.Value +
                         CDSet5Y06.Value + CDSet5Y07.Value +
                         CDSet5Y08.Value + CDSet5Y09.Value ;
   // 10 ~ 19년의 소계
   CDSet5Ca_Y1Y.Value := CDSet5Y10.Value + CDSet5Y11.Value +
                         CDSet5Y12.Value + CDSet5Y13.Value +
                         CDSet5Y14.Value + CDSet5Y15.Value +
                         CDSet5Y16.Value + CDSet5Y17.Value +
                         CDSet5Y18.Value + CDSet5Y19.Value ;
   // 20 ~ 29년의 소계
   CDSet5Ca_Y2Y.Value := CDSet5Y20.Value + CDSet5Y21.Value +
                         CDSet5Y22.Value + CDSet5Y23.Value +
                         CDSet5Y24.Value + CDSet5Y25.Value +
                         CDSet5Y26.Value + CDSet5Y27.Value +
                         CDSet5Y28.Value + CDSet5Y29.Value ;
   //총계
   CDSet5Ca_YYY.Value := CDSet5Ca_Y0Y.Value + CDSet5Ca_Y1Y.Value +
                         CDSet5Ca_Y2Y.Value ;

end;

procedure TGA1800S.cbx_jobtypeClick(Sender: TObject);
begin
   if cbx_jobtype.State = cbchecked then
   begin
      DBLCBox005.KeyValue := '';
      DBLCBox0507.KeyValue := '';
   end;

end;

procedure TGA1800S.rg_1Click(Sender: TObject);
begin
   SpinEdit7.Enabled := False;
   case rg_1.ItemIndex of
   -1 :
      begin
         cbx_5.Enabled := False;
      end;
   0 :
      begin
         cbx_5.Enabled  := True;
         gbx_YY.Visible := False;

      end;
   1 :
      begin
         cbx_5.Enabled  := False;
         gbx_YY.Visible :=  True;
      end;
   2 :
      begin
         cbx_5.Enabled := True;
         gbx_YY.Visible :=  False;
      end;
   3 :
      begin
         cbx_5.Enabled  := False;
         gbx_YY.Visible :=  True;
      end;
   4 :
      begin
         cbx_5.Enabled  := True;
         gbx_YY.Visible :=  False;
      end;
   5 :
      begin
         cbx_5.Enabled  := False;
         gbx_YY.Visible := True;
      end;
   6 :
      begin
         SpinEdit7.Enabled := True;
         cbx_5.Enabled     := False;
         gbx_YY.Visible    :=  False;
      end;
   end;

end;

procedure TGA1800S.CDSet7CalcFields(DataSet: TDataSet);
var
  i,j : Integer;
  sTerm : Integer;
  sField,sField1 : String;
  nTotal : Integer;
begin

  nTotal := 0;
  sTerm := StrToInt(SpinEdit7.Text);

  i := 18;
  while i < 66 do
  begin
    sField := '';
    for j := i to (sTerm+i-1) do
    begin
      if j > 65 then
        break;

      sField := IntToStr(j);

      if j = i then
        sField1 := 'Ca_'+sField;

      sField := 'Y'+sField;

      DataSet.FieldByName(sField1).AsInteger := DataSet.FieldByName(sField1).AsInteger+DataSet.FieldByName(sField).Value;
      nTotal := nTotal+DataSet.FieldByName(sField).Value;;
    end;
    i := i+sTerm;
  end;
  DataSet.FieldByName('Ca_Total').AsInteger := nTotal;
end;



procedure TGA1800S.BitBtn6Click(Sender: TObject);
begin
  case rg_1.ItemIndex of
     0 :
          begin
            CDSet1_Open_procedure;
            CDSToExcel(CDSet1);
          end;
     1 :
          begin
            CDSet2_Open_procedure;
            CDSToExcel(CDSet2);
          end;
     2 :
          begin
            CDSet3_Open_procedure;
            CDSToExcel(CDSet3);
          end;
     3 :
          begin
            CDSet4_Open_procedure;
            CDSToExcel(CDSet4);
          end;
     4 :
          begin
            CDSet5_Open_procedure;
            CDSToExcel(CDSet5);
          end;
     5 :
          begin
            CDSet6_Open_procedure;
            CDSToExcel(CDSet6);
          end;
     6 :
          begin
            CDSet7_Open_procedure;
            CDSToExcel(CDSet7);
          end;
  end;
end;

end.
