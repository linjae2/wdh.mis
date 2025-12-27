//------------------------------------------------------------------------------
// 프로그램명 : 동원인력자원현황인쇄(GA9620S)
// 서버명     :
// 개발일자   : 2004.03.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA9620T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, ComCtrls, Db, DBClient, Grids, DBGrids, Mask,
  DBCtrls, ADODB;

type
  TGA9620S = class(TForm)
    Panel2: TPanel;
    bbt_close: TBitBtn;
    rg_1: TRadioGroup;
    bbt_Preview: TBitBtn;
    bbt_print: TBitBtn;
    DS1: TDataSource;
    DS2: TDataSource;
    DS3: TDataSource;
    DS4: TDataSource;
    DS5: TDataSource;
    GB_3: TGroupBox;
    Label9: TLabel;
    Edit1: TEdit;
    DTP1: TDateTimePicker;
    Label1: TLabel;
    GB_5: TGroupBox;
    Label2: TLabel;
    DTP5: TDateTimePicker;
    Edit5: TEdit;
    Label3: TLabel;
    Label85: TLabel;
    dbed_NM: TDBEdit;
    bbt_delete: TBitBtn;
    DS3_1: TDataSource;
    pl_Wait2: TPanel;
    Label17: TLabel;
    Animate1: TAnimate;
    DBGrid1: TDBGrid;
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
    CDSet2Lu_APP_LIC_CD: TStringField;
    CDSet3_1: TADOQuery;
    CDSet3_1Ca_DEPT_CD: TStringField;
    CDSet3_1Lu_APP_JOBTYPE_CD: TStringField;
    CDSet3_1Lu_APP_LIC_ORG: TStringField;
    CDSet3_1Lu_ADDR_ZIP: TStringField;
    CDSet3_1Ca_ADDR_ZIP: TStringField;
    CDSet3_1Lu_APP_LIC_CD: TStringField;
    CDSet3: TADOQuery;
    CDSet3Lu_ADDR_ZIP: TStringField;
    CDSet3Ca_ADDR_ZIP: TStringField;
    CDSet3Lu_MIN_UNIT_CD: TStringField;
    CDSet3Lu_DEPT_CD: TStringField;
    CDSet3Lu_APP_LIC_CD: TStringField;
    CDSet3Lu_APP_JOBTYPE_CD: TStringField;
    CDSet3Lu_APP_LIC_ORG: TStringField;
    CDSet3Ca_No: TIntegerField;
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
    ed_ID: TEdit;
    CDSet3_1ID: TStringField;
    CDSet3_1MILSERVE_SDTE: TStringField;
    CDSet3_1MILSERVE_EDTE: TStringField;
    CDSet3_1MIL_CLS_CD: TStringField;
    CDSet3_1MIL_OJT_CD: TStringField;
    CDSet3_1RK_CD: TStringField;
    CDSet3_1MIL_NO: TStringField;
    CDSet3_1MILDIS_CLS_CD: TStringField;
    CDSet3_1MIL_NO_CD: TStringField;
    CDSet3_1SRVCECLS_CD: TStringField;
    CDSet3_1EXEMP_GRD: TStringField;
    CDSet3_1EXEMP_DTE: TStringField;
    CDSet3_1VET_CLS: TStringField;
    CDSet3_1CALL_UNT_NM: TStringField;
    CDSet3_1MIL_DIS_UNT: TStringField;
    CDSet3_1MIL_DIS_ORD: TStringField;
    CDSet3_1MIL_DIS_DUTY: TStringField;
    CDSet3_1MIN_JOB_CD: TStringField;
    CDSet3_1MIN_UNIT_CD: TStringField;
    CDSet3_1MIN_APP_YN: TStringField;
    CDSet3_1MIN_CHEM_YN: TStringField;
    CDSet3_1DTL_DEPT_NM: TStringField;
    CDSet3_1DONG_CD: TStringField;
    CDSet3_1APP_JOBTYPE_CD: TStringField;
    CDSet3_1APP_LIC_CD: TStringField;
    CDSet3_1APP_LIC_ORG: TStringField;
    CDSet3_1APP_LIC_YR: TStringField;
    CDSet3_1VET_IN_DTE: TStringField;
    CDSet3_1VET_OUT_DTE: TStringField;
    CDSet3_1MIN_NEW_DTE: TStringField;
    CDSet3_1MIN_IN_DTE: TStringField;
    CDSet3_1MIN_OUT_DTE: TStringField;
    CDSet3_1CALL_MAN_IDTE: TStringField;
    CDSet3_1CALL_MAN_ODTE: TStringField;
    CDSet3_1TEL: TStringField;
    CDSet3_1APP_LIC_NO: TStringField;
    CDSet3_1EDIT_DTE: TStringField;
    CDSet3_1EDIT_ID: TStringField;
    CDSet3_1FLAG: TStringField;
    CDSet3_1APP_CLS: TStringField;
    CDSet3_1MIN_YR: TIntegerField;
    CDSet3_1ADDR: TStringField;
    CDSet3_1MIN_DUTY: TStringField;
    CDSet3_1MIL_OJT_NM: TStringField;
    CDSet3_1ADDR_ZIP: TStringField;
    CDSet3_1ADDR_1: TStringField;
    CDSet3_1NM: TStringField;
    CDSet3_1SSN: TStringField;
    CDSet3_1DEPT_CD: TStringField;
    CDSet3_1JOBTYPE_CD: TStringField;
    CDSet3_1HOUSEH_NAM: TStringField;
    CDSet3_1IN_DTE: TStringField;
    CDSet3_1RET_DTE: TStringField;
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
    CDSet3EDIT_DTE: TStringField;
    CDSet3EDIT_ID: TStringField;
    CDSet3FLAG: TStringField;
    CDSet3APP_CLS: TStringField;
    CDSet3MIN_YR: TIntegerField;
    CDSet3ADDR: TStringField;
    CDSet3MIN_DUTY: TStringField;
    CDSet3MIL_OJT_NM: TStringField;
    CDSet3ADDR_ZIP: TStringField;
    CDSet3ADDR_1: TStringField;
    CDSet3NM: TStringField;
    CDSet3SSN: TStringField;
    CDSet3DEPT_CD: TStringField;
    CDSet3JOBTYPE_CD: TStringField;
    CDSet3HOUSEH_NAM: TStringField;
    CDSet3IN_DTE: TStringField;
    CDSet3RET_DTE: TStringField;
    CDSet3Lu_APP_ADDR_ZIP: TStringField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_printClick(Sender: TObject);
    procedure CDSet2CalcFields(DataSet: TDataSet);
    procedure CDSet3CalcFields(DataSet: TDataSet);
    procedure FormCreate(Sender: TObject);
    procedure rg_1Click(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure dbed_NMKeyPress(Sender: TObject; var Key: Char);
    procedure CDSet3_1CalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA9620S: TGA9620S;

implementation

uses
    GA1001T,
    GADMCOT,
    GA8965B,
    GA8964B,
    GA8960B,
    GA8966B,
    GA8963B,
    mUtils
    ;

{$R *.DFM}

procedure TGA9620S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA9620S := nil;
   Action := caFree;
end;

procedure TGA9620S.bbt_closeClick(Sender: TObject);
begin
   GA9620S.Close;
   GA9620S.Free;
end;

procedure TGA9620S.FormCreate(Sender: TObject);
var
  sString : String;
begin
  try
    Screen.Cursor := crSqlWait;

    GADMCOS.CDSet_Sysdate.Active := False;
    GADMCOS.CDSet_Sysdate.Active := True;

    DTP1.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
    DTP5.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);

    CDSet3.Close;
    CDSet3.SQL.Clear;

    sString := ' SELECT '
              +'  A.*,                        '
              +'  B.ADDR_ZIP		ADDR_ZIP,     '
              +'  B.ADDR			ADDR,           '
              +'  B.NM			NM,               '
              +'  B.SSN			SSN,              '
              +'  B.DEPT_CD		DEPT_CD,        '
              +'  B.JOBTYPE_CD		JOBTYPE_CD, '
              +'  B.HOUSEH_NAM		HOUSEH_NAM, '
              +'  B.IN_DTE		IN_DTE,         '
              +'  B.RET_DTE		RET_DTE         '
              +' FROM GAMILSET A, GAINSAMT B  '
              +' WHERE A.ID = B.ID            '
              +' AND	A.ID = ''1'' '
              +' ORDER BY B.ID';

    CDSet3.SQL.Text := sString;
    CDSet3.Open;

    CDSet3_1.SQL.Clear;
    CDSet3_1.SQL.Text := ' SELECT A.*, '
                        +'   B.ADDR_ZIP		ADDR_ZIP,  '
                        +'   B.ADDR			  ADDR,      '
                        +'   B.NM			    NM,        '
                        +'   B.SSN			  SSN,       '
                        +'   B.DEPT_CD		DEPT_CD,   '
                        +'   B.JOBTYPE_CD	JOBTYPE_CD, '
                        +'   B.HOUSEH_NAM	HOUSEH_NAM, '
                        +'   B.IN_DTE		  IN_DTE,     '
                        +'   B.RET_DTE		RET_DTE     '
                        +' FROM GAMILSET A, GAINSAMT B '
                        +' WHERE A.ID = B.ID '
                        +' AND A.ID = ''1'' ';
    CDSet3_1.Open;
        
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9620S.bbt_printClick(Sender: TObject);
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
                +'     ISNULL(A.TOTALCNT,0) TOTALCNT, '
                +'     ISNULL(B.APPCNT,0)		APPCNT,   '
                +'     ISNULL(C.NOAPPCNT,0)	NOAPCNT,  '
                +'     ISNULL(D.DTE01,0)		DTE01,    '
                +'     ISNULL(D.DTE02,0) 	  DTE02,    '
                +'     ISNULL(D.DTE03,0)		DTE03,    '
                +'     ISNULL(D.DTE04,0)		DTE04,    '
                +'     ISNULL(D.DTE05,0)		DTE05,    '
                +'     ISNULL(D.YEARCNT,0)	YEARCNT,  '
                +'     ISNULL(E.CHEMCNT,0)	CHEMCNT   '
                +' FROM                               '
                +' (                                  '
                +'   SELECT                           '
                +'       COUNT(ID) TOTALCNT           '
                +'   FROM GAMILSET                    '
                +'   WHERE FLAG = ''M''               '
                +' ) A,                               '
                +' (                                  '
                +'   SELECT                           '
                +'       COUNT(ID) APPCNT             '
                +'   FROM GAMILSET                    '
                +'   WHERE FLAG = ''M''               '
                +'   AND   MIN_APP_YN = ''Y''         '
                +' ) B,                               '
                +' (                                  '
                +'   SELECT                           '
                +'       COUNT(ID) NOAPPCNT           '
                +'   FROM GAMILSET                    '
                +'   WHERE FLAG = ''M''               '
                +'   AND   MIN_APP_YN <> ''Y''        '
                +' ) C,                               '
                +' (                                  '
                +'   SELECT                           '
                +'       ISNULL(SUM(CASE DATEDIFF(YY, CONVERT(DATETIME,MIN_NEW_DTE), GETDATE()) WHEN 00 THEN 1 END), 0)	DTE01, '
                +'       ISNULL(SUM(CASE DATEDIFF(YY, CONVERT(DATETIME,MIN_NEW_DTE), GETDATE()) WHEN 01 THEN 1 END), 0)	DTE02, '
                +'       ISNULL(SUM(CASE DATEDIFF(YY, CONVERT(DATETIME,MIN_NEW_DTE), GETDATE()) WHEN 02 THEN 1 END), 0)	DTE03, '
                +'       ISNULL(SUM(CASE DATEDIFF(YY, CONVERT(DATETIME,MIN_NEW_DTE), GETDATE()) WHEN 03 THEN 1 END), 0)	DTE04, '
                +'       ISNULL(SUM(CASE DATEDIFF(YY, CONVERT(DATETIME,MIN_NEW_DTE), GETDATE()) WHEN 04 THEN 1 END), 0)	DTE05, '
                +'   COUNT(ID) YEARCNT                '
                +'   FROM                             '
                +'     GAMILSET                       '
                +'   WHERE FLAG = ''M''               '
                +'   AND   MIN_CHEM_YN <> ''Y''       '
                +' ) D,                               '
                +' (                                  '
                +'   SELECT                           '
                +'   COUNT(ID) CHEMCNT                '
                +'   FROM                             '
                +'     GAMILSET                       '
                +'   WHERE FLAG = ''M''               '
                +'   AND   MIN_CHEM_YN = ''Y''        '
                +' ) E                                ';

      CDSet1.SQL.Text := sString;
      CDSet1.Open;

      if CDSet1.IsEmpty then
      begin
        pl_Wait2.Visible := False;
        ShowMessage('출력할 내용이 없습니다 !');
        Exit;
      end;

      if GADMCOS.CDSet_Sysdate.Active = False then
        GADMCOS.CDSet_Sysdate.Active := True;

      GA8960R := TGA8960R.create(Application);

      if (Sender as TBitBtn).Tag = 1 then
      begin
        Screen.Cursor := crDefault;
        GA8960R.QuickRep1.preview;
      end
      else if (Sender as TBitBtn).Tag = 2 then
        GA8960R.QuickRep1.Print;

      GA8960R.Close;
    end;

    1 : begin
      //------------------------------------------------------------------------
      //	RPC Name	: gaa_sel_GAMILSET9622					|
      //	Description	: 인력동원대상자명부.					|
      //	Relational Table: GAMILSET						|
      //------------------------------------------------------------------------
      CDSet2.Close;
      CDSet2.SQL.Clear;
      sString := ' select '
                +'	A.ID			ID,	                   '   //*Y*/	/*개인번호*/
                +'	A.MILSERVE_SDTE		MILSERVE_SDTE, '	 //*복무기간from*/
                +'	A.MILSERVE_EDTE		MILSERVE_EDTE, '	 //*복무기간to*/
                +'	A.MIL_CLS_CD		  MIL_CLS_CD,		 '   //*군별코드*/
                +'	A.MIL_OJT_CD		  MIL_OJT_CD,		 '   //*병과주특기코드*/
                +'	A.RK_CD			      RK_CD,		     '   //*계급코드*/
                +'	A.MIL_NO		      MIL_NO,		     '   //*군번*/
                +'	A.MILDIS_CLS_CD		MILDIS_CLS_CD, '	 //*제대구분코드*/
                +'	A.MIL_NO_CD		    MIL_NO_CD,		 '   //*병역미필사유코드*/
                +'	A.SRVCECLS_CD		  SRVCECLS_CD,	 '	 //*역종코드*/
                +'	A.EXEMP_GRD		    EXEMP_GRD,		 '   //*면제등급*/
                +'	A.EXEMP_DTE		    EXEMP_DTE,		 '   //*면제일자*/
                +'	A.VET_CLS		      VET_CLS,		   '   //*예비군동원구분*/
                +'	A.CALL_UNT_NM		  CALL_UNT_NM,	 '	 //*동원소집부대명*/
                +'	A.MIL_DIS_UNT		  MIL_DIS_UNT,	 '	 //*전역시부대명*/
                +'	A.MIL_DIS_ORD		  MIL_DIS_ORD,	 '	 //*전역명령근거*/
                +'	A.MIL_DIS_DUTY		MIL_DIS_DUTY,	 '	 //*전역시복무직책*/
                +'	A.MIN_JOB_CD		  MIN_JOB_CD,		 '   //*민방위동원인력용직종코드*/
                +'	A.MIN_UNIT_CD		  MIN_UNIT_CD,	 '	 //*민방위부대편성코드*/
                +'	A.MIN_APP_YN		  MIN_APP_YN,		 '   //*민방위지원여부*/
                +'	A.MIN_CHEM_YN		  MIN_CHEM_YN,	 '	 //*민방위화생방여부*/
                +'	A.DTL_DEPT_NM		  DTL_DEPT_NM,	 '	 //*상세부서명*/
                +'	A.DONG_CD		      DONG_CD,		   '   //*주소행정동코드*/
                +'	A.APP_JOBTYPE_CD	APP_JOBTYPE_CD,'	 //*자원직종코드*/
                +'	A.APP_LIC_CD		  APP_LIC_CD,		 '   //*자원자격면허코드*/
                +'	A.APP_LIC_ORG		  APP_LIC_ORG,	 '	 //*자원자격면허발행기관*/
                +'	A.APP_LIC_YR		  APP_LIC_YR,		 '   //*자원자격면허취득년도*/
                +'	A.VET_IN_DTE		  VET_IN_DTE,		 '   //*예비군전입일자*/
                +'	A.VET_OUT_DTE		  VET_OUT_DTE,	 '	 //*예비군전출일자*/
                +'	A.MIN_NEW_DTE		  MIN_NEW_DTE,	 '	 //*민방위신규편성일자*/
                +'	A.MIN_IN_DTE		  MIN_IN_DTE,		 '   //*민방위전입일자*/
                +'	A.MIN_OUT_DTE		  MIN_OUT_DTE,	 '	 //*민방위전출일자*/
                +'	A.CALL_MAN_IDTE		CALL_MAN_IDTE, '	 //*동원인력전입일자*/
                +'	A.CALL_MAN_ODTE		CALL_MAN_ODTE, '
                +'	A.TEL			        TEL,           '
                +'	A.APP_LIC_NO		  APP_LIC_NO,    '
                +'	A.FLAG			      FLAG,          '
                +'	A.ADDR			      APP_ADDR,      '
                +'  B.ADDR_ZIP	      ADDR_ZIP,      '
                +'  B.ADDR			      ADDR,          '
                +'  B.NM			        NM,            '
                +'  B.SSN			        SSN,           '
                +'  B.DEPT_CD		      DEPT_CD,       '
                +'  B.HOUSEH_NAM		  HOUSEH_NAM,    '
                +'  B.IN_DTE		      IN_DTE,        '
                +'  B.RET_DTE		      RET_DTE        '
                +' from GAMILSET A, GAINSAMT B       '
                +' where A.ID = B.ID                 '
                +' and	APP_LIC_CD is not null       '
                +' order by B.DEPT_CD,B.ID           ';

      CDSet2.SQL.Text := sString;
      CDSet2.Open;

      if CDSet2.IsEmpty then
      begin
        pl_Wait2.Visible := False;
        ShowMessage('출력할 내용이 없습니다 !');
        Exit;
      end;
      GA8965R := TGA8965R.create(Application);

      if (Sender as TBitBtn).Tag = 1 then
      begin
        Screen.Cursor := crDefault;
        GA8965R.QuickRep1.preview;
      end  
      else if (Sender as TBitBtn).Tag = 2 then
        GA8965R.QuickRep1.Print;

      GA8965R.Close;
    end;

    2 : begin
      //------------------------------------------------------------------------------+
      //	RPC Name	: gaa_sel_GAMILSET9623					|
      //	Description	: 인력관리대상자통보서				|
      //	Relational Table: GAMILSET						|
      //------------------------------------------------------------------------------+

      if CDSet3_1.IsEmpty then
      begin
        pl_Wait2.Visible := False;
        ShowMessage('출력할 내용이 없습니다 !'+#13#13+'출력할 대상을 입력하세요...');
        dbed_NM.SetFocus;
        Exit;
      end;

      GA8966R := TGA8966R.create(Application);

      GA8966R.QRLabel7.Caption := Copy(DateToStr2(DTP1.Date),1,4)+'년 '+
                                  Copy(DateToStr2(DTP1.Date),5,2)+'월 '+
                                  Copy(DateToStr2(DTP1.Date),7,2)+'일';
      GA8966R.QRLabel27.Caption := Edit1.Text;

      if (Sender as TBitBtn).Tag = 1 then
      begin
        Screen.Cursor := crDefault;
        GA8966R.QuickRep1.preview;
      end
      else if (Sender as TBitBtn).Tag = 2 then
        GA8966R.QuickRep1.Print;

      GA8966R.Close;
    end;
{
    // 중점관리대상업체인력현황표
    3 : begin
      //------------------------------------------------------------------------
      //	RPC Name	: gaa_sel_GAMILSET9523					|
      //	Description	: 교육훈련소집통지서를 조회한다.			|
      //	Relational Table: GAMILSET						|
      //------------------------------------------------------------------------
      CDSet4.Active := False;
      sString := 'SELECT  '
                +'   A.*, '
                +'   B.ADDR_ZIP	ADDR_ZIP, '
                +'   B.ADDR			ADDR,     '
                +'   B.NM			  NM,       '
                +'   B.SSN			SSN,      '
                +'   B.DEPT_CD	DEPT_CD   '
                +' FROM GAMILSET A, GAINSAMT B '
                +' WHERE A.ID = B.ID  '
//                +' AND	A.ID = :IN_ID '
                +' AND	A.MIN_IN_DTE IS NOT NULL '
                +' AND A.MIN_OUT_DTE IS NULL     '
                +' ORDER BY B.NM ';

      CDSet4.SQL.Text := sString;
      CDSet4.Active := True;

      if CDSet4.IsEmpty then
      begin
        pl_Wait2.Visible := False;
        ShowMessage('출력할 내용이 없습니다 !');
        Exit;
      end;

      GA8963R := TGA8963R.create(Application);
      GA8963R.QRLabel87.Caption := Copy(DateToStr2(DTP5.Date),1,4)+'년 '+
                                  Copy(DateToStr2(DTP5.Date),5,2)+'월 '+
                                  Copy(DateToStr2(DTP5.Date),7,2)+'일';
      GA8963R.QRLabel90.Caption := Edit5.Text;

      if (Sender as TBitBtn).Tag = 1 then
      begin
        Screen.Cursor := crDefault;
        GA8963R.QuickRep1.preview;
      end
      else if (Sender as TBitBtn).Tag = 2 then
        GA8963R.QuickRep1.Print;

      GA8963R.Close;
    end;

    //기술인력직종별현황
    4 : begin
      //------------------------------------------------------------------------
      //	RPC Name	: gaa_sel_GAMILSET9524					|
      //	Description	: 민방위부대편성표를조회한다.			|
      //	Relational Table: GAMILSET						|
      //------------------------------------------------------------------------
      CDSet5.Close;
      CDSet5.SQL.Clear;
      
      sString := ' SELECT '
                +'   	A.ID			ID,                     '
                +'   	A.MILSERVE_SDTE		MILSERVE_SDTE,	'	 //*복무기간from*/
                +'   	A.MILSERVE_EDTE		MILSERVE_EDTE,	'	 //*복무기간to*/
                +'   	A.MIL_CLS_CD		MIL_CLS_CD,		    '  //*군별코드*/
                +'   	A.MIL_OJT_CD		MIL_OJT_CD,		    '  //*병과주특기코드*/
                +'   	A.RK_CD			RK_CD,		            '  //*계급코드*/
                +'   	A.MIL_NO		MIL_NO,		            '  //*군번*/
                +'   	A.MILDIS_CLS_CD		MILDIS_CLS_CD,	'	 //*제대구분코드*/
                +'   	A.MIL_NO_CD		MIL_NO_CD,		      '  //*병역미필사유코드*/
                +'   	A.SRVCECLS_CD		SRVCECLS_CD,		  '  //*역종코드*/
                +'   	A.EXEMP_GRD		EXEMP_GRD,		      '  //*면제등급*/
                +'   	A.EXEMP_DTE		EXEMP_DTE,		      '  //*면제일자*/
                +'   	A.VET_CLS		VET_CLS,		          '  //*예비군동원구분*/
                +'   	A.CALL_UNT_NM		CALL_UNT_NM,		  '  //*동원소집부대명*/
                +'   	A.MIL_DIS_UNT		MIL_DIS_UNT,		  '  //*전역시부대명*/
                +'   	A.MIL_DIS_ORD		MIL_DIS_ORD,		  '  //*전역명령근거*/
                +'   	A.MIL_DIS_DUTY		MIL_DIS_DUTY,		'  //*전역시복무직책*/
                +'   	A.MIN_JOB_CD		MIN_JOB_CD,		    '  //*민방위동원인력용직종코드*/
                +'   	A.MIN_UNIT_CD		MIN_UNIT_CD,		  '  //*민방위부대편성코드*/
                +'   	A.MIN_APP_YN		MIN_APP_YN,		    '  //*민방위지원여부*/
                +'   	A.MIN_CHEM_YN		MIN_CHEM_YN,		  '  //*민방위화생방여부*/
                +'   	A.DTL_DEPT_NM		DTL_DEPT_NM,		  '  //*상세부서명*/
                +'   	A.DONG_CD		DONG_CD,		          '  //*주소행정동코드*/
                +'   	A.APP_JOBTYPE_CD	APP_JOBTYPE_CD,	'	 //*자원직종코드*/
                +'   	A.APP_LIC_CD		APP_LIC_CD,		    '  //*자원자격면허코드*/
                +'   	A.APP_LIC_ORG		APP_LIC_ORG,		  '  //*자원자격면허발행기관*/
                +'   	A.APP_LIC_YR		APP_LIC_YR,		    '  //*자원자격면허취득년도*/
                +'   	A.VET_IN_DTE		VET_IN_DTE,		    '  //*예비군전입일자*/
                +'   	A.VET_OUT_DTE		VET_OUT_DTE,		  '  //*예비군전출일자*/
                +'   	A.MIN_NEW_DTE		MIN_NEW_DTE,		  '  //*민방위신규편성일자*/
                +'   	A.MIN_IN_DTE		MIN_IN_DTE,		    '  //*민방위전입일자*/
                +'   	A.MIN_OUT_DTE		MIN_OUT_DTE,		  '  //*민방위전출일자*/
                +'   	A.CALL_MAN_IDTE		CALL_MAN_IDTE,	'	 //*동원인력전입일자*/
                +'   	A.CALL_MAN_ODTE		CALL_MAN_ODTE,  '
                +'   	A.TEL			TEL,                    '
                +'   	A.APP_LIC_NO		APP_LIC_NO,       '
                +'   	A.FLAG			FLAG,                 '
                +'    B.ADDR_ZIP		ADDR_ZIP,           '
                +'    B.ADDR			ADDR,                 '
                +'    B.NM			NM,                     '
                +'    B.SSN			SSN,                    '
                +'    B.DEPT_CD		DEPT_CD               '
                +' FROM GAMILSET A, GAINSAMT B          '
                +' WHERE A.ID = B.ID                    '
                +' AND 	A.FLAG = ''M''                  '
                +' ORDER BY B.NM';

      CDSet5.SQL.Text := sString;
      CDSet5.Open;

      if CDSet5.IsEmpty then
      begin
        pl_Wait2.Visible := False;
        ShowMessage('출력할 내용이 없습니다 !');
        Exit;
      end;

      GA8964R := TGA8964R.create(Application);

      if (Sender as TBitBtn).Tag = 1 then
      begin
        Screen.Cursor := crDefault;
        GA8964R.QuickRep1.preview;
      end
      else if (Sender as TBitBtn).Tag = 2 then
        GA8964R.QuickRep1.Print;

      GA8964R.Close;
    end;
}    
  end;  

  finally
    pl_Wait2.Visible := False;
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9620S.CDSet2CalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('Ca_ADDR_ZIP').AsString := DataSet.FieldByName('Lu_ADDR_ZIP').AsString+' '+
                                                 DataSet.FieldByName('ADDR').AsString;
end;

procedure TGA9620S.CDSet3CalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('Ca_ADDR_ZIP').AsString := DataSet.FieldByName('Lu_ADDR_ZIP').AsString+' '+
                                                 DataSet.FieldByName('ADDR').AsString;

  //DataSet.FieldByName('Ca_NO').AsInteger := DataSet.RecNo;

end;

procedure TGA9620S.rg_1Click(Sender: TObject);
begin
  GB_3.Visible := False;
  GB_5.Visible := False;

  Case rg_1.ItemIndex of
    2 : begin
          GB_3.Visible := True;
        end;
    3 : begin
          GB_5.Visible := True;
        end;
  end;
end;

procedure TGA9620S.bbt_deleteClick(Sender: TObject);
begin
  if CDSet3_1.IsEmpty then
  begin
    ShowMessage('입력된 내용이 없습니다 !');
    Exit;
  end;
  CDSet3_1.Delete;
end;

procedure TGA9620S.dbed_NMKeyPress(Sender: TObject; var Key: Char);
var
  sNM, sString : String;
begin
  if Key <> #13 then
    Exit;

  if Length(dbed_NM.Text) = 0 then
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
      ed_ID.Clear;    
      ed_ID.Text := GA1001S.CDSetnm.FieldByName('ID').AsString;
      GA1001S.Free;
    end;
    //동명이인이 있을 경우 화면을 띄운다
    if GA1001S.ShowModal = mrOk then
    begin
      ed_ID.Clear;
      ed_ID.Text := GA1001S.CDSetnm.FieldByName('ID').AsString;
      GA1001S.Free;
    end;

    //------------------------------------------------------------------------------+
    //	RPC Name	: gaa_sel_GAMILSET9623					|
    //	Description	: 인력관리대상자통보서				|
    //	Relational Table: GAMILSET						|
    //------------------------------------------------------------------------------+
    CDSet3.Close;
    CDSet3.SQL.Clear;

    sString := '';
    sString := ' SELECT '
              +'  A.*,                        '
              +'  B.ADDR_ZIP		ADDR_ZIP,     '
              +'  B.ADDR			ADDR,           '
              +'  B.NM			NM,               '
              +'  B.SSN			SSN,              '
              +'  B.DEPT_CD		DEPT_CD,        '
              +'  B.JOBTYPE_CD		JOBTYPE_CD, '
              +'  B.HOUSEH_NAM		HOUSEH_NAM, '
              +'  B.IN_DTE		IN_DTE,         '
              +'  B.RET_DTE		RET_DTE         '
              +' FROM GAMILSET A, GAINSAMT B  '
              +' WHERE A.ID = B.ID            '
              +' AND	 A.ID = ''' + ed_ID.Text + ''' '
              +' ORDER BY B.ID';

    CDSet3.SQL.Text := sString;
    CDSet3.Open;

    if CDSet3.IsEmpty then
    begin
      Screen.Cursor := crDefault;
      ShowMessage('인력동원관리에 입력이 않되었습니다 !');
      dbed_NM.SelectAll;
      dbed_NM.SetFocus;
      Exit;
    end;

    if CDSet3_1.Locate('ID', ed_ID.Text, []) then
    begin
      ShowMessage('입력된 사번입니다 !');
      dbed_NM.SelectAll;
      dbed_NM.SetFocus;
      Exit;
    end;

    CDSet3_1.Append;
    CDSet3_1.FieldByName('ID').AsString         := CDSet3.FieldByName('ID').AsString;
    CDSet3_1.FieldByName('DEPT_CD').AsString    := CDSet3.FieldByName('DEPT_CD').AsString;
    CDSet3_1.FieldByName('NM').AsString         := CDSet3.FieldByName('NM').AsString;
    CDSet3_1.FieldByName('HOUSEH_NAM').AsString := CDSet3.FieldByName('HOUSEH_NAM').AsString;
    CDSet3_1.FieldByName('SSN').AsString        := CDSet3.FieldByName('SSN').AsString;
    CDSet3_1.FieldByName('ADDR_ZIP').AsString   := CDSet3.FieldByName('ADDR_ZIP').AsString;
    CDSet3_1.FieldByName('IN_DTE').AsString     := CDSet3.FieldByName('IN_DTE').AsString;
    CDSet3_1.FieldByName('RET_DTE').AsString    := CDSet3.FieldByName('RET_DTE').AsString;
    CDSet3_1.FieldByName('APP_LIC_CD').AsString := CDSet3.FieldByName('APP_LIC_CD').AsString;
    CDSet3_1.FieldByName('APP_LIC_ORG').AsString:= CDSet3.FieldByName('APP_LIC_ORG').AsString;
    CDSet3_1.FieldByName('APP_LIC_YR').AsString := CDSet3.FieldByName('APP_LIC_YR').AsString;
    CDSet3_1.FieldByName('APP_JOBTYPE_CD').AsString := CDSet3.FieldByName('APP_JOBTYPE_CD').AsString;
    CDSet3_1.FieldByName('DONG_CD').AsString    := CDSet3.FieldByName('DONG_CD').AsString;
    CDSet3_1.FieldByName('ADDR').AsString       := CDSet3.FieldByName('ADDR').AsString;
//    CDSet3_1.FieldByName('MIL_DIS_DUTY').AsString := '';

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9620S.CDSet3_1CalcFields(DataSet: TDataSet);
begin
//  if Length(DataSet.FieldByName('DONG_CD').AsString) > 0 then
//  begin
//    DataSet.FieldByName('Ca_ADDR_ZIP').AsString :=  DataSet.FieldByName('Lu_APP_ADDR_ZIP').AsString+' '+
//                                                    DataSet.FieldByName('APP_ADDR').AsString
//  end
//  else
//  begin
    DataSet.FieldByName('Ca_ADDR_ZIP').AsString :=  DataSet.FieldByName('Lu_ADDR_ZIP').AsString+' '+
                                                    DataSet.FieldByName('ADDR').AsString;
//  end;
end;

end.
