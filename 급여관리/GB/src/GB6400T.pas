unit GB6400T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBClient, ComCtrls, Grids, DBGridEH, StdCtrls,Buttons, ExtCtrls, ADODB;

type
  TGB6400S = class(TForm)
    Panel2: TPanel;
    spbt_SaveFile: TSpeedButton;
    Label5: TLabel;
    bbt_Query: TBitBtn;
    bbt_Exit: TBitBtn;
    ed_SaveFile: TEdit;
    DBGridEH1: TDBGridEH;
    Label6: TLabel;
    dtp_DT: TDateTimePicker;
    Svdlg_File: TSaveDialog;
    DS1: TDataSource;
    StatusBar1: TStatusBar;
    CDSet1: TADOQuery;
    CDSet1ID: TStringField;
    CDSet1ADJMT_DT: TStringField;
    CDSet1RET_DT: TStringField;
    CDSet1MID_RET_DT: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1Lu_Jobtype_Nm: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1JOBTYPE1_CD: TStringField;
    CDSet1Lu_Job1Nm: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1Lu_PosrkNm: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1Lu_DeptNm: TStringField;
    CDSet1CU_DUTY_CD: TStringField;
    CDSet1PYSTEP: TStringField;
    CDSet1IN_HOSPI_DT: TStringField;
    CDSet1TELEPHONE: TStringField;
    CDSet1ADDR: TStringField;
    CDSet1RET_RSN: TStringField;
    CDSet1T_WK_DAYS: TIntegerField;
    CDSet1RET_ALW: TFloatField;
    CDSet1RET_INCM_D: TFloatField;
    CDSet1RET_INCM_T: TFloatField;
    CDSet1AVR_TAXST: TFloatField;
    CDSet1EXP_WORKAT: TFloatField;
    CDSet1COMPUT_TAX: TFloatField;
    CDSet1TAXD: TFloatField;
    CDSet1GATAX: TFloatField;
    CDSet1RES_TAX: TFloatField;
    CDSet1ACCU_MON: TIntegerField;
    CDSet1ACCU_YR: TIntegerField;
    CDSet1RETMN_APP: TFloatField;
    CDSet1YEAR_YN: TStringField;
    CDSet1HRET_YN: TStringField;
    CDSet1HRET_ALW: TFloatField;
    CDSet1RINSU_MONY: TFloatField;
    CDSet1YMVAC: TFloatField;
    CDSet1AVR_SALARY: TFloatField;
    CDSet1RET_MONY: TFloatField;
    CDSet1B_OTH_PY: TFloatField;
    CDSet1HOLI_PY: TFloatField;
    CDSet1OT_PY: TFloatField;
    CDSet1NGT_PY: TFloatField;
    CDSet1NPEN_BON: TFloatField;
    CDSet1NPEN_PA: TFloatField;
    CDSet1MEAL_SPRT_RET: TFloatField;
    CDSet1TRAF_SPRT_RET: TFloatField;
    CDSet1NOREST_RET: TFloatField;
    CDSet1CAREINS_MN: TFloatField;
    CDSet1PY_RET: TFloatField;
    CDSet1TAX_RET: TFloatField;
    CDSet1CREDIT_ATTMONY: TFloatField;
    CDSet1EMP_INS: TFloatField;
    CDSet1NORMAL_SAL: TFloatField;
    CDSet1REAL_RET_MN: TFloatField;
    CDSet1RPT_ACCU_MON: TIntegerField;
    CDSet1RPT_ACCU_YR: TIntegerField;
    CDSet1RPT_MINUS_MONY: TFloatField;
    CDSet1RPT_MON_MONY: TFloatField;
    CDSet1RPT_RET_ALW_APP: TIntegerField;
    CDSet1RPT_BORA_RET_MONY: TFloatField;
    CDSet1RPT_BORA_RET_ALW: TFloatField;
    CDSet1RPT_BORA_HRET_ALW: TFloatField;
    CDSet1PY_YM_1: TStringField;
    CDSet1BASIC_PY_1: TFloatField;
    CDSet1DUTY_ALW_1: TFloatField;
    CDSet1JOB_ALW_1: TFloatField;
    CDSet1TECH_ALW_1: TFloatField;
    CDSet1LTERM_ALW_1: TFloatField;
    CDSet1SPEC_ALW_1: TFloatField;
    CDSet1DNGR_ALW_1: TFloatField;
    CDSet1TRAF_SPRT_M_1: TFloatField;
    CDSet1TRT_ALW_1: TFloatField;
    CDSet1PRTRT_ALW_1: TFloatField;
    CDSet1MEAL_SPRT_M_1: TFloatField;
    CDSet1LVSPRT_ALW_1: TFloatField;
    CDSet1FXMN_ALW_1: TFloatField;
    CDSet1HOLI_ALW_1: TFloatField;
    CDSet1OT_ALW_1: TFloatField;
    CDSet1NGT_ALW_1: TFloatField;
    CDSet1BNS_1: TFloatField;
    CDSet1NOREST_ALW_1: TFloatField;
    CDSet1SPC_BNS_1: TFloatField;
    CDSet1PTRAIN_MN_1: TFloatField;
    CDSet1ATT_ALW_1: TFloatField;
    CDSet1TVAC_BON_1: TFloatField;
    CDSet1FX_EDU_S_1: TFloatField;
    CDSet1TEXT_RSRCH_1: TFloatField;
    CDSet1PY_YM_2: TStringField;
    CDSet1BASIC_PY_2: TFloatField;
    CDSet1DUTY_ALW_2: TFloatField;
    CDSet1JOB_ALW_2: TFloatField;
    CDSet1TECH_ALW_2: TFloatField;
    CDSet1LTERM_ALW_2: TFloatField;
    CDSet1SPEC_ALW_2: TFloatField;
    CDSet1DNGR_ALW_2: TFloatField;
    CDSet1TRAF_SPRT_M_2: TFloatField;
    CDSet1TRT_ALW_2: TFloatField;
    CDSet1PRTRT_ALW_2: TFloatField;
    CDSet1MEAL_SPRT_M_2: TFloatField;
    CDSet1LVSPRT_ALW_2: TFloatField;
    CDSet1FXMN_ALW_2: TFloatField;
    CDSet1HOLI_ALW_2: TFloatField;
    CDSet1OT_ALW_2: TFloatField;
    CDSet1NGT_ALW_2: TFloatField;
    CDSet1BNS_2: TFloatField;
    CDSet1NOREST_ALW_2: TFloatField;
    CDSet1SPC_BNS_2: TFloatField;
    CDSet1PTRAIN_MN_2: TFloatField;
    CDSet1ATT_ALW_2: TFloatField;
    CDSet1TVAC_BON_2: TFloatField;
    CDSet1FX_EDU_S_2: TFloatField;
    CDSet1TEXT_RSRCH_2: TFloatField;
    CDSet1PY_YM_3: TStringField;
    CDSet1BASIC_PY_3: TFloatField;
    CDSet1DUTY_ALW_3: TFloatField;
    CDSet1JOB_ALW_3: TFloatField;
    CDSet1TECH_ALW_3: TFloatField;
    CDSet1LTERM_ALW_3: TFloatField;
    CDSet1SPEC_ALW_3: TFloatField;
    CDSet1DNGR_ALW_3: TFloatField;
    CDSet1TRAF_SPRT_M_3: TFloatField;
    CDSet1TRT_ALW_3: TFloatField;
    CDSet1PRTRT_ALW_3: TFloatField;
    CDSet1MEAL_SPRT_M_3: TFloatField;
    CDSet1LVSPRT_ALW_3: TFloatField;
    CDSet1FXMN_ALW_3: TFloatField;
    CDSet1HOLI_ALW_3: TFloatField;
    CDSet1OT_ALW_3: TFloatField;
    CDSet1NGT_ALW_3: TFloatField;
    CDSet1BNS_3: TFloatField;
    CDSet1NOREST_ALW_3: TFloatField;
    CDSet1SPC_BNS_3: TFloatField;
    CDSet1PTRAIN_MN_3: TFloatField;
    CDSet1ATT_ALW_3: TFloatField;
    CDSet1TVAC_BON_3: TFloatField;
    CDSet1FX_EDU_S_3: TFloatField;
    CDSet1TEXT_RSRCH_3: TFloatField;
    Memo1: TMemo;
    CDSet1DB_MON_CNT: TBCDField;
    CDSet1PA_MON_CNT: TIntegerField;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure bbt_QueryClick(Sender: TObject);
    procedure spbt_SaveFileClick(Sender: TObject);
    procedure DBGridEH1TitleClick(Column: TColumnEH);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    procedure CDDateSet_CDSet1_Open_Procedure(ID,ADJMT_DT : String);
  public
    { Public declarations }
  end;

var
  GB6400S: TGB6400S;

implementation

uses GBDMT, mUtils, GASPLHT;

{$R *.DFM}

procedure TGB6400S.FormShow(Sender: TObject);
begin
  GBDMS.CDSet_Sysdate.Active := True;
  dtp_DT.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
  GBDMS.CDSet_Sysdate.Active := False;

  spbt_SaveFile.Enabled := False;
end;

procedure TGB6400S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB6400S := nil;
  Action := caFree;
end;

procedure TGB6400S.bbt_ExitClick(Sender: TObject);
begin
  GB6400S.Close;
end;

procedure TGB6400S.bbt_QueryClick(Sender: TObject);
begin
     CDDateSet_CDSet1_Open_Procedure('',  DateToStr2(dtp_DT.DateTime));
     if CDSet1.RecordCount < 1 then {GBSALBCT에 직원 자료가 없다면}
     begin
          MessageDlg('해당 작업일자에 퇴직내역 자료가 없습니다.', mtWarning, [mbOK],0 );
          DBGridEH1.Enabled  := False;
          spbt_SaveFile.Enabled := False;
          Exit;
     end;

     DBGridEH1.Enabled  := True;
     spbt_SaveFile.Enabled := True;
end;

procedure TGB6400S.spbt_SaveFileClick(Sender: TObject);
var
  i_col, i_row : integer;
  outfile : TextFile;
  s_writeln, s_FileName : String;
begin
  Svdlg_File.Options := [ofAllowMultiSelect, ofFileMustExist];
  Svdlg_File.Filter := 'Text files (*.txt)|*.txt';
  Svdlg_File.FilterIndex := 1;

  if Svdlg_File.Execute then
  begin
    if (pos('.txt', Svdlg_File.FileName ) > 0 ) or
       (pos('.TXT', Svdlg_File.FileName ) > 0 ) then
    begin
      s_FileName := Svdlg_File.FileName;
    end
    else
    begin
      s_FileName := Svdlg_File.FileName+'.txt';
    end;

    ed_SaveFile.Text := s_FileName ;

    Screen.Cursor := crHourGlass;
    {작업 중 패널을 보여주고 animate 실행하는 프로시져 실행 - mUtils.pas 참조}
    //prProgressAct( GB6400S, pn_Progress, ani_Save, lb_Save );

    AssignFile( outfile, s_FileName );
    rewrite(outfile);

    {DBGridEH1의 타이틀을 저장주기 위해}
    for i_col := 1 to DBGridEH1.Columns.Count do
    begin
      s_writeln := s_writeln +
                   DBGridEH1.Columns.Items[i_col-1].Title.Caption+ ';';
                        {각 title들의 구분자는 세미콜론이다.}
    end;
    writeln(outfile, s_writeln );

    {ClientDataSet의 첫번째 Row로 이동}
    CDSet1.First;
    //ProgressBar1.Min := 0;
    //ProgressBar1.Max := CDSet1.RecordCount;
    for i_row := 1 to CDSet1.RecordCount  do
    begin
      s_writeln := ''; {행 내용의 초기화}
      for i_col := 1 to DBGridEH1.Columns.Count do
      begin
        s_writeln := s_writeln +
                     DBGridEH1.Fields[i_col-1].AsString + ';';
                        {각 field들의 구분자는 세미콜론이다.}
      end;
      writeln(outfile, s_writeln );
      //ProgressBar1.Position := i_row;
      {ClientDataSet의 Row를 증가}
      CDSet1.Next;
    end;
    CloseFile(outfile);

    {작업 중 패널과 animate 실행을 종료시키는 프로시져 실행 - mUtils.pas 참조}
    //ProgressBar1.Position := 0;
    //prProgressStop( pn_Progress, ani_Save, lb_Save );
    Screen.Cursor := crArrow;
    MessageDlg('조회내용의 PC저장을 완료하였습니다.',mtInformation,[mbOK],0);
    CDSet1.First;
  end;
end;

procedure TGB6400S.DBGridEH1TitleClick(Column: TColumnEH);
begin
  {calculated된 column은 정렬이 안된다.}
  if not ( Column.Field.Calculated or Column.Field.Lookup ) then
  begin
    //prProgressAct( GB6400S, pn_Progress, ani_Sort, lb_Sort );
    //CDSet1.IndexFieldNames := Column.Field.FieldName;
    DBGridEH1.ShowHint := False;
    //prProgressStop( pn_Progress, ani_Sort, lb_Sort );
  end
  else
  begin
    DBGridEH1.ShowHint := True;
    DBGridEH1.Hint := '정렬이 안됩니다.';
  end;
end;

(*#+----------------------------------------------------------------------------+
#|      RPC Name        : gba_sel_GBRETIRT6220                                |
#|      Description     : 퇴직내역테이블을 조회한다.                          |
#|                        퇴직금 산출내역서 레포트에서 필요                   |
#|      Relational Table: GBRETIRT, GBRETMIT, GBRETDTT, GBYRADJT              |
#+----------------------------------------------------------------------------+*)
procedure TGB6400S.CDDateSet_CDSet1_Open_Procedure(ID,ADJMT_DT : String);
begin
     with CDSet1 do
     begin
          Try
               GASPLHS := TGASPLHS.create(Application);
               GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
               GASPLHS.Show;
               GASPLHS.Refresh;
               Sql.Clear;
               Sql.Add('   SELECT       A.ID						/*개인번호*/		ID,            ');
               Sql.Add('   			A.ADJMT_DT				/*작업일자*/		ADJMT_DT,      ');
               Sql.Add('   			MAX(A.RET_DT)				/*퇴직일자*/		RET_DT,        ');
               Sql.Add('   			MAX(A.MID_RET_DT)			/*중간퇴직일자*/	MID_RET_DT,    ');
               Sql.Add('   			MAX(A.JOBTYPE_CD)			/*직종코드*/		JOBTYPE_CD,    ');
               Sql.Add('   			MAX(A.NM)					/*성명*/		     NM,            ');
               Sql.Add('   			MAX(A.SSN)				/*주민등록번호*/	SSN,           ');
               Sql.Add('   			MAX(A.JOBTYPE1_CD)			/*직종구분*/		JOBTYPE1_CD,   ');
               Sql.Add('   			MAX(A.POSRK_CD)			/*직급코드*/		POSRK_CD,      ');
               Sql.Add('   			MAX(A.COST_UNT_CD)			/*책임회계단위코드*/COST_UNT_CD,   ');
               Sql.Add('   			MAX(A.CU_DUTY_CD)			/*현재직책코드*/	CU_DUTY_CD,    ');
               Sql.Add('   			MAX(A.PYSTEP)				/*호봉*/		     PYSTEP,        ');
               Sql.Add('   			MAX(CASE (CASE A.MID_RET_DT WHEN NULL THEN ''Y'' ELSE            ');
               Sql.Add('   			          (CASE A.RET_DT WHEN A.MID_RET_DT THEN ''Y'' ELSE ''N'' END) END) ');
               Sql.Add('   			    WHEN ''Y'' THEN A.IN_HOSPI_DT ');
               Sql.Add('   			    ELSE (CONVERT(CHAR,CONVERT(INTEGER,SUBSTRING(A.MID_RET_DT,1,4)) + 1)||''0101'')  ');
               Sql.Add('   		         END)           				/*입사일자*/		IN_HOSPI_DT,        ');
               Sql.Add('   			MAX(A.TELEPHONE)				/*연락처전화번호*/	TELEPHONE,          ');
               Sql.Add('   			MAX(A.ADDR)					/*주소*/		     ADDR,               ');
               Sql.Add('   			MAX(A.RET_RSN)					/*퇴직사유*/		RET_RSN,            ');
               Sql.Add('   			MAX(A.T_WK_DAYS)				/*총근무일수*/		T_WK_DAYS,          ');
               Sql.Add('   		     MAX(A.RET_ALW)					/*퇴직수당*/		RET_ALW,            ');
               Sql.Add('   		     MAX(A.RET_INCM_D)				/*퇴직소득공제*/	RET_INCM_D,         ');
               Sql.Add('   		     MAX(A.RET_INCM_T)				/*퇴직소득과세표준*/	RET_INCM_T,    ');
               Sql.Add('   		     MAX(A.AVR_TAXST)				/*평균과세표준*/	AVR_TAXST,          ');
               Sql.Add('   		     MAX(A.EXP_WORKAT)				/*연평균산출세액*/	EXP_WORKAT,         ');
               Sql.Add('   		     MAX(A.COMPUT_TAX)				/*산출세액*/		COMPUT_TAX,         ');
               Sql.Add('   		     MAX(A.TAXD)					/*세액공제*/		TAXD,               ');
               Sql.Add('   		     MAX(A.GATAX)					/*갑근세*/		GATAX,              ');
               Sql.Add('   		     MAX(A.RES_TAX)					/*주민세*/		RES_TAX,            ');
               Sql.Add('   			MAX(A.DB_MON_CNT)				/*감액월수*/		DB_MON_CNT,         ');
               Sql.Add('   			MAX(A.PA_MON_CNT)				/*파견월수*/		PA_MON_CNT,         ');
               Sql.Add('   			MAX(A.ACCU_MON)				/*누적월수*/		ACCU_MON,           ');
               Sql.Add('   			MAX(A.ACCU_YR)					/*누적년수*/		ACCU_YR,            ');
               Sql.Add('   		     MAX(A.RETMN_APP)				/*퇴직금적용율*/	RETMN_APP,          ');
               Sql.Add('   			MAX(A.YEAR_YN)					/*잔여개월을 1년으로*/	YEAR_YN,       ');
               Sql.Add('   			MAX(A.HRET_YN)					/*명예퇴직여부*/	HRET_YN,            ');
               Sql.Add('   		     MAX(A.HRET_ALW)				/*명예퇴직수당*/	HRET_ALW,           ');
               Sql.Add('   		     MAX(A.RINSU_MONY)				/*단체퇴직보험금*/	RINSU_MONY,         ');
               Sql.Add('   		     MAX(A.YMVAC)					/*년월차*/		YMVAC,              ');
               Sql.Add('   		     MAX(A.AVR_SALARY)				/*평균임금*/		AVR_SALARY,         ');
               Sql.Add('   		     MAX(A.RET_MONY)				/*퇴직금*/		RET_MONY,           ');
               Sql.Add('   		     MAX(A.B_OTH_PY)				/*상여금별도지급*/	B_OTH_PY,           ');
               Sql.Add('   		     MAX(A.HOLI_PY)					/*휴일별도지급*/	HOLI_PY,            ');
               Sql.Add('   		     MAX(A.OT_PY)					/*시간외별도지급*/	OT_PY,              ');
               Sql.Add('   		     MAX(A.NGT_PY)					/*야간별도지급*/	NGT_PY,             ');
               Sql.Add('   		     MAX(A.NPEN_BON)				/*전환금본원부담*/	NPEN_BON,           ');
               Sql.Add('   		     MAX(A.NPEN_PA)					/*전환금파견부담*/	NPEN_PA,            ');
               Sql.Add('   		     MAX(A.MEAL_SPRT_RET)			/*급식비 환입*/		MEAL_SPRT_RET, ');
               Sql.Add('   		     MAX(A.TRAF_SPRT_RET)			/*교통비 환입*/		TRAF_SPRT_RET, ');
               Sql.Add('   		     MAX(A.NOREST_RET)				/*월차수당 환입*/	NOREST_RET,         ');
               Sql.Add('   		     MAX(A.CAREINS_MN)				/*의료보험료*/		CAREINS_MN,         ');
               Sql.Add('   		     MAX(A.PY_RET)					/*급여 환입*/		PY_RET,             ');
               Sql.Add('   		     MAX(A.TAX_RET)					/*세액공제(환입)*/	TAX_RET,            ');
               Sql.Add('   		     MAX(A.CREDIT_ATTMONY)			/*채권압류금*/		CREDIT_ATTMONY,     ');
               Sql.Add('   		     MAX(A.EMP_INS)					/*고용보험료*/		EMP_INS,            ');
               Sql.Add('   		     MAX(A.NORMAL_SAL)				/*통상임금*/		NORMAL_SAL,         ');
               Sql.Add('   		     MAX(A.REAL_RET_MN - A.CREDIT_ATTMONY)		/*퇴직금실입금액*/	REAL_RET_MN,  ');
               Sql.Add('   			MAX(A.RPT_ACCU_MON)				/*원천징수용 누적월수*/	RPT_ACCU_MON,      ');
               Sql.Add('   			MAX(A.RPT_ACCU_YR)				/*원천징수용 누적년수*/	RPT_ACCU_YR,       ');
               Sql.Add('   		     MAX(A.RPT_MINUS_MONY)			/*감액금액*/		RPT_MINUS_MONY,         ');
               Sql.Add('   		     MAX(A.RPT_MON_MONY)				/*잔여개월분 금액*/	RPT_MON_MONY,           ');
               Sql.Add('   			MAX(A.RPT_96_TERM)				/*96년이후 근무일수*/	RPT_96_TERM,       ');
               Sql.Add('   			MAX(A.RPT_HRET_RMD_MON)			/*정년까지의 월수*/	RPT_HRET_RMD_MON,       ');
               Sql.Add('   			MAX(A.RPT_RET_ALW_APP)			/*퇴직수당 적용율*/	RPT_RET_ALW_APP,        ');
               Sql.Add('   		     MAX(A.RPT_BORA_RET_MONY)			/*보라매부담 퇴직금*/	RPT_BORA_RET_MONY, ');
               Sql.Add('   		     MAX(A.RPT_BORA_RET_ALW)			/*보라매부담 퇴직수당*/	RPT_BORA_RET_ALW,  ');
               Sql.Add('   		     MAX(A.RPT_BORA_HRET_ALW)			/*보라매부담 명퇴수당*/	RPT_BORA_HRET_ALW, ');
               Sql.Add('   		     MAX(A.RPT_BORA_RET_MONY + A.RPT_BORA_HRET_ALW +                                ');
               Sql.Add('   		         A.RPT_BORA_RET_ALW)	/*보라매부담 총액*/	          RPT_BORA_RET_TOT,      ');
               Sql.Add('   		     MAX(CONVERT(INTEGER,((A.AVR_SALARY*A.RETMN_APP+5)/10) * POWER(10,2)/POWER(10,2))*10)	/*퇴직금1*/		RPT_RET_MONY1,    ');
               Sql.Add('   		     MAX(CONVERT(INTEGER,((A.AVR_SALARY*A.RETMN_APP+5)/10)  * POWER(10,2)/POWER(10,2)) *10 +                                         ');
               Sql.Add('   		         RPT_MON_MONY)	/*퇴직금+잔여개월금*/	          RPT_RET_MONY_TOT1,');
               Sql.Add('   		     MAX(CONVERT(INTEGER,((A.AVR_SALARY*A.RETMN_APP+5)/10)  * POWER(10,2)/POWER(10,2)) *10 +                                         ');
               Sql.Add('   		         RPT_MON_MONY  - RPT_MINUS_MONY)/*퇴직금+잔여-감액*/RPT_RET_MONY_TOT2,');
               Sql.Add('   		     MAX(CONVERT(INTEGER,((A.AVR_SALARY*A.RPT_96_TERM/365+5)/10)  * POWER(10,2)/POWER(10,2)) *10)	/*퇴직금2*/	RPT_RET_MONY2,    ');
               Sql.Add('   		     MAX(CONVERT(INTEGER,(ACCU_MON / 12)  * POWER(10,2)/POWER(10,2)))	/*누적월수 / 12 */	     ACCU_MON_DIV,               ');
               Sql.Add('   			MAX(A.ACCU_MON - (CEILING(A.ACCU_MON / 12)))		/*?/12후 잔여개월수*/	ACCU_MON_RMDR,         ');
               //Sql.Add('   			MAX(A.ACCU_MON % 12)		/*?/12후 잔여개월수*/	ACCU_MON_RMDR,         ');

{               Sql.Add('   		     MAX(TRUNC((A.AVR_SALARY*A.RETMN_APP+5)/10)*10)	/*퇴직금1*/		RPT_RET_MONY1,    ');
               Sql.Add('   		     MAX(TRUNC((A.AVR_SALARY*A.RETMN_APP+5)/10)*10 +                                         ');
               Sql.Add('   		         RPT_MON_MONY)	/*퇴직금+잔여개월금*/	          RPT_RET_MONY_TOT1,');
               Sql.Add('   		     MAX(TRUNC((A.AVR_SALARY*A.RETMN_APP+5)/10)*10 +                                         ');
               Sql.Add('   		         RPT_MON_MONY  - RPT_MINUS_MONY)/*퇴직금+잔여-감액*/RPT_RET_MONY_TOT2,');
               Sql.Add('   		     MAX(TRUNC((A.AVR_SALARY*A.RPT_96_TERM/365+5)/10)*10)	/*퇴직금2*/	RPT_RET_MONY2,    ');
               Sql.Add('   		     MAX(TRUNC(ACCU_MON / 12))	/*누적월수 / 12 */	     ACCU_MON_DIV,               ');
               Sql.Add('   			MAX(MOD(A.ACCU_MON,12))		/*?/12후 잔여개월수*/	ACCU_MON_RMDR,         ');
}
               Sql.Add('   		     SUM(B.BASIC_PY  + B.DUTY_ALW    + B.JOB_ALW    +                          ');
               Sql.Add('   	              B.TECH_ALW  + B.LTERM_ALW   + B.SPEC_ALW   +                          ');
               Sql.Add('   	              B.DNGR_ALW  + B.TRAF_SPRT_M + B.TRT_ALW    +                          ');
               Sql.Add('   	              B.PRTRT_ALW + B.MEAL_SPRT_M + B.LVSPRT_ALW +                          ');
               Sql.Add('   	              B.FXMN_ALW  + B.HOLI_ALW    + B.OT_ALW     +                          ');
               Sql.Add('   	              B.NGT_ALW   + B.FX_EDU_S)	/*3개월치급여합계*/	     PY_TOT,       ');
               Sql.Add('   		     SUM(B.BNS       + B.NOREST_ALW  + B.SPC_BNS    +                          ');
               Sql.Add('   	              B.PTRAIN_MN + B.ATT_ALW     + B.TVAC_BON   +                          ');
               Sql.Add('   	              B.TEXT_RSRCH)				/*1년치상여합계*/	BNS_TOT,           ');
               Sql.Add('   			CASE B.GB WHEN 1 THEN B.PY_YM ELSE ''0'' END  		/*1급여지급년월*/	PY_YM_1,        ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 1 THEN B.BASIC_PY ELSE 0 END)		/*1기본급여*/		BASIC_PY_1,     ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 1 THEN B.DUTY_ALW ELSE 0 END)		/*1직책수당*/		DUTY_ALW_1,     ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 1 THEN B.JOB_ALW ELSE 0 END)		/*1대우/전문수당*/	JOB_ALW_1,      ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 1 THEN B.TECH_ALW ELSE 0 END)		/*1기술수당*/		TECH_ALW_1,     ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 1 THEN B.LTERM_ALW ELSE 0 END)		/*1장기근속수당*/	LTERM_ALW_1,    ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 1 THEN B.SPEC_ALW ELSE 0 END)		/*1별정수당*/		SPEC_ALW_1,     ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 1 THEN B.DNGR_ALW ELSE 0 END)		/*1위험수당*/		DNGR_ALW_1,     ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 1 THEN B.TRAF_SPRT_M ELSE 0 END)	/*1교통보조비*/	TRAF_SPRT_M_1,  ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 1 THEN B.TRT_ALW ELSE 0 END)		/*1진료수당*/		TRT_ALW_1,      ');
               Sql.Add('   			SUM(CASE B.GB WHEN 1 THEN B.PRTRT_ALW ELSE 0 END)		/*1지정진료수당*/	PRTRT_ALW_1,    ');
               Sql.Add('   			SUM(CASE B.GB WHEN 1 THEN B.MEAL_SPRT_M ELSE 0 END)	/*1급식보조비*/	MEAL_SPRT_M_1,  ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 1 THEN B.LVSPRT_ALW ELSE 0 END)	/*1가계보조수당*/	LVSPRT_ALW_1,   ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 1 THEN B.FXMN_ALW ELSE 0 END)		/*1정액수당*/		FXMN_ALW_1,     ');
               Sql.Add('   			SUM(CASE B.GB WHEN 1 THEN B.HOLI_ALW ELSE 0 END)		/*1휴일근무수당*/	HOLI_ALW_1,     ');
               Sql.Add('   			SUM(CASE B.GB WHEN 1 THEN B.OT_ALW ELSE 0 END)		/*1시간외/연구보조*/OT_ALW_1,       ');
               Sql.Add('   			SUM(CASE B.GB WHEN 1 THEN B.NGT_ALW ELSE 0 END)		/*1야근+통양/국고*/	NGT_ALW_1,      ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 1 THEN B.BNS ELSE 0 END)			/*1상여금*/		BNS_1,          ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 1 THEN B.NOREST_ALW ELSE 0 END)	/*1연월차수당*/	NOREST_ALW_1,   ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 1 THEN B.SPC_BNS ELSE 0 END)		/*1특별상여금*/	SPC_BNS_1,      ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 1 THEN B.PTRAIN_MN ELSE 0 END)		/*1체력단련비+성과급*/	PTRAIN_MN_1, ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 1 THEN B.ATT_ALW ELSE 0 END)		/*1정근수당*/		ATT_ALW_1,      ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 1 THEN B.TVAC_BON ELSE 0 END)		/*1명절휴가비*/	TVAC_BON_1,     ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 1 THEN B.FX_EDU_S ELSE 0 END)		/*1정액교육지원비*/	FX_EDU_S_1,     ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 1 THEN B.TEXT_RSRCH ELSE 0 END)	/*1교재연구비*/	TEXT_RSRCH_1,   ');
               Sql.Add('   		     CASE B.GB WHEN 2 THEN B.PY_YM ELSE ''0'' END		/*2급여지급년월*/	PY_YM_2,        ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 2 THEN B.BASIC_PY ELSE 0 END)		/*2기본급여*/		BASIC_PY_2,     ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 2 THEN B.DUTY_ALW ELSE 0 END)		/*2직책수당*/		DUTY_ALW_2,     ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 2 THEN B.JOB_ALW ELSE 0 END)		/*2대우/전문수당*/	JOB_ALW_2,      ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 2 THEN B.TECH_ALW ELSE 0 END)		/*2기술수당*/		TECH_ALW_2,     ');
               Sql.Add('   			SUM(CASE B.GB WHEN 2 THEN B.LTERM_ALW ELSE 0 END)		/*2장기근속수당*/	LTERM_ALW_2,      ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 2 THEN B.SPEC_ALW ELSE 0 END)		/*2별정수당*/		SPEC_ALW_2,       ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 2 THEN B.DNGR_ALW ELSE 0 END)		/*2위험수당*/		DNGR_ALW_2,       ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 2 THEN B.TRAF_SPRT_M ELSE 0 END)	/*2교통보조비*/	TRAF_SPRT_M_2,    ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 2 THEN B.TRT_ALW ELSE 0 END)		/*2진료수당*/		TRT_ALW_2,        ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 2 THEN B.PRTRT_ALW ELSE 0 END)		/*2지정진료수당*/	PRTRT_ALW_2,      ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 2 THEN B.MEAL_SPRT_M ELSE 0 END)	/*2급식보조비*/	MEAL_SPRT_M_2,    ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 2 THEN B.LVSPRT_ALW ELSE 0 END)	/*2가계보조수당*/	LVSPRT_ALW_2,     ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 2 THEN B.FXMN_ALW ELSE 0 END)		/*2정액수당*/		FXMN_ALW_2,       ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 2 THEN B.HOLI_ALW ELSE 0 END)		/*2휴일근무수당*/	HOLI_ALW_2,       ');
               Sql.Add('   			SUM(CASE B.GB WHEN 2 THEN B.OT_ALW ELSE 0 END)		/*2시간외/연구보조*/OT_ALW_2,         ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 2 THEN B.NGT_ALW ELSE 0 END)		/*2야근+통양/국고*/	NGT_ALW_2,        ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 2 THEN B.BNS ELSE 0 END)			/*2상여금*/		BNS_2,            ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 2 THEN B.NOREST_ALW ELSE 0 END)	/*2연월차수당*/	NOREST_ALW_2,     ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 2 THEN B.SPC_BNS ELSE 0 END)		/*2특별상여금*/	SPC_BNS_2,        ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 2 THEN B.PTRAIN_MN ELSE 0 END)		/*2체력단련비+성과급*/	PTRAIN_MN_2, ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 2 THEN B.ATT_ALW ELSE 0 END)		/*2정근수당*/		ATT_ALW_2,        ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 2 THEN B.TVAC_BON ELSE 0 END)		/*2명절휴가비*/	TVAC_BON_2,       ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 2 THEN B.FX_EDU_S ELSE 0 END)		/*2정액교육지원비*/	FX_EDU_S_2,       ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 2 THEN B.TEXT_RSRCH ELSE 0 END)	/*2교재연구비*/	TEXT_RSRCH_2,     ');
               Sql.Add('   			CASE B.GB WHEN 3 THEN B.PY_YM ELSE ''0'' END		/*3급여지급년월*/	PY_YM_3,          ');
               Sql.Add('   			SUM(CASE B.GB WHEN 3 THEN B.BASIC_PY ELSE 0 END)		/*3기본급여*/		BASIC_PY_3,       ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 3 THEN B.DUTY_ALW ELSE 0 END)		/*3직책수당*/		DUTY_ALW_3,       ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 3 THEN B.JOB_ALW ELSE 0 END)		/*3대우/전문수당*/	JOB_ALW_3,        ');
               Sql.Add('   			SUM(CASE B.GB WHEN 3 THEN B.TECH_ALW ELSE 0 END)		/*3기술수당*/		TECH_ALW_3,       ');
               Sql.Add('   			SUM(CASE B.GB WHEN 3 THEN B.LTERM_ALW ELSE 0 END)		/*3장기근속수당*/	LTERM_ALW_3,      ');
               Sql.Add('   			SUM(CASE B.GB WHEN 3 THEN B.SPEC_ALW ELSE 0 END)		/*3별정수당*/		SPEC_ALW_3,       ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 3 THEN B.DNGR_ALW ELSE 0 END)		/*3위험수당*/		DNGR_ALW_3,       ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 3 THEN B.TRAF_SPRT_M ELSE 0 END)	/*3교통보조비*/	TRAF_SPRT_M_3,    ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 3 THEN B.TRT_ALW ELSE 0 END)		/*3진료수당*/		TRT_ALW_3,        ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 3 THEN B.PRTRT_ALW ELSE 0 END)		/*3지정진료수당*/	PRTRT_ALW_3,      ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 3 THEN B.MEAL_SPRT_M ELSE 0 END)	/*3급식보조비*/	MEAL_SPRT_M_3,    ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 3 THEN B.LVSPRT_ALW ELSE 0 END)	/*3가계보조수당*/	LVSPRT_ALW_3,     ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 3 THEN B.FXMN_ALW ELSE 0 END)		/*3정액수당*/		FXMN_ALW_3,       ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 3 THEN B.HOLI_ALW ELSE 0 END)		/*3휴일근무수당*/	HOLI_ALW_3,       ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 3 THEN B.OT_ALW ELSE 0 END)		/*3시간외/연구보조*/OT_ALW_3,         ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 3 THEN B.NGT_ALW ELSE 0 END)		/*3야근+통양/국고*/	NGT_ALW_3,        ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 3 THEN B.BNS ELSE 0 END)			/*3상여금*/		BNS_3,            ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 3 THEN B.NOREST_ALW ELSE 0 END)	/*3연월차수당*/	NOREST_ALW_3,     ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 3 THEN B.SPC_BNS ELSE 0 END)		/*3특별상여금*/	SPC_BNS_3,        ');
               Sql.Add('   			SUM(CASE B.GB WHEN 3 THEN B.PTRAIN_MN ELSE 0 END)		/*3체력단련비+성과급*/	PTRAIN_MN_3, ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 3 THEN B.ATT_ALW ELSE 0 END)		/*3정근수당*/		ATT_ALW_3,        ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 3 THEN B.TVAC_BON ELSE 0 END)		/*3명절휴가비*/	TVAC_BON_3,       ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 3 THEN B.FX_EDU_S ELSE 0 END)		/*3정액교육지원비*/	FX_EDU_S_3,       ');
               Sql.Add('   		     SUM(CASE B.GB WHEN 3 THEN B.TEXT_RSRCH ELSE 0 END)	/*3교재연구비*/	TEXT_RSRCH_3      ');
               Sql.Add('   FROM                                           ');
               Sql.Add('   	(  /*퇴직내역*/                             ');
               Sql.Add('   	  SELECT A.*, B.ADDR	ADDR  FROM         ');
               Sql.Add('   	   ( /*중간정산 내역*/                      ');
               Sql.Add('   		SELECT         ID,                     ');
               Sql.Add('   		MID_RET_DT	RET_DT,            ');
               Sql.Add('   					ADJMT_DT,               ');
               Sql.Add('   					MID_RET_DT,             ');
               Sql.Add('   					JOBTYPE_CD,             ');
               Sql.Add('   					NM,                     ');
               Sql.Add('   					SSN,                    ');
               Sql.Add('   					JOBTYPE1_CD,            ');
               Sql.Add('   					POSRK_CD,               ');
               Sql.Add('   					COST_UNT_CD,            ');
               Sql.Add('   					CU_DUTY_CD,             ');
               Sql.Add('   					PYSTEP,                 ');
               Sql.Add('   					IN_HOSPI_DT,            ');
               Sql.Add('   					TELEPHONE,              ');
               Sql.Add('   			ADDR		ADDRESS,                ');
               Sql.Add('   					RET_RSN,                ');
               Sql.Add('   					T_WK_DAYS,              ');
               Sql.Add('   					RET_ALW,                ');
               Sql.Add('   					RET_INCM_D,             ');
               Sql.Add('   					RET_INCM_T,             ');
               Sql.Add('   					AVR_TAXST,              ');
               Sql.Add('   					EXP_WORKAT,             ');
               Sql.Add('   					COMPUT_TAX,             ');
               Sql.Add('   					TAXD,                   ');
               Sql.Add('   					GATAX,                  ');
               Sql.Add('   					RES_TAX,                ');
               Sql.Add('   					DB_MON_CNT,             ');
               Sql.Add('   					PA_MON_CNT,             ');
               Sql.Add('   					ACCU_MON,               ');
               Sql.Add('   					ACCU_YR,                ');
               Sql.Add('   					RETMN_APP,              ');
               Sql.Add('   			''''		YEAR_YN,                ');
               Sql.Add('   			''''		HRET_YN,                ');
               Sql.Add('   			0		HRET_ALW,               ');
               Sql.Add('   					RINSU_MONY,             ');
               Sql.Add('   					YMVAC,                  ');
               Sql.Add('   					AVR_SALARY,             ');
               Sql.Add('   					RET_MONY,               ');
               Sql.Add('   					B_OTH_PY,               ');
               Sql.Add('   					HOLI_PY,                ');
               Sql.Add('   					OT_PY,                  ');
               Sql.Add('   					NGT_PY,                 ');
               Sql.Add('   					NPEN_BON,               ');
               Sql.Add('   					NPEN_PA,                ');
               Sql.Add('   					MEAL_SPRT_RET,          ');
               Sql.Add('   					TRAF_SPRT_RET,          ');
               Sql.Add('   					NOREST_RET,             ');
               Sql.Add('   					CAREINS_MN,             ');
               Sql.Add('   					PY_RET,                 ');
               Sql.Add('   					TAX_RET,                ');
               Sql.Add('   					CREDIT_ATTMONY,         ');
               Sql.Add('   					EMP_INS,                ');
               Sql.Add('   					NORMAL_SAL,             ');
               Sql.Add('   					REAL_RET_MN,            ');
               Sql.Add('   					RPT_ACCU_MON,           ');
               Sql.Add('   					RPT_ACCU_YR,            ');
               Sql.Add('   					RPT_MON_MONY,           ');
               Sql.Add('   					RPT_MINUS_MONY,         ');
               Sql.Add('   			0		RPT_96_TERM,            ');
               Sql.Add('   			0		RPT_HRET_RMD_MON,       ');
               Sql.Add('   					RPT_RET_ALW_APP,        ');
               Sql.Add('   					RPT_BORA_RET_MONY,      ');
               Sql.Add('   					RPT_BORA_RET_ALW,       ');
               Sql.Add('   			0		RPT_BORA_HRET_ALW,      ');
               Sql.Add('   					EDIT_DT,                ');
               Sql.Add('   					EDIT_ID                 ');
               Sql.Add('   		  FROM  GBRETMIT                       ');
               Sql.Add('   		 WHERE  1   =  1 ');
               if Trim(ID) <> '' then
               Sql.Add('   		   AND ID       = ISNULL(' + '''' + Trim(ID) + ''', ID)              ');
               Sql.Add('   		   AND ADJMT_DT LIKE ' + '''' + Trim(ADJMT_DT) + '%''         ');
               Sql.Add('   		UNION                                                  ');
               Sql.Add('   		/*퇴직내역*/                                           ');
               Sql.Add('   		SELECT         ID,                     ');
               Sql.Add('   		       	     RET_DT,            ');
               Sql.Add('   					ADJMT_DT,               ');
               Sql.Add('   					MID_RET_DT,             ');
               Sql.Add('   					JOBTYPE_CD,             ');
               Sql.Add('   					NM,                     ');
               Sql.Add('   					SSN,                    ');
               Sql.Add('   					JOBTYPE1_CD,            ');
               Sql.Add('   					POSRK_CD,               ');
               Sql.Add('   					COST_UNT_CD,            ');
               Sql.Add('   					CU_DUTY_CD,             ');
               Sql.Add('   					PYSTEP,                 ');
               Sql.Add('   					IN_HOSPI_DT,            ');
               Sql.Add('   					TELEPHONE,              ');
               Sql.Add('   			''''  	ADDRESS,                ');
               Sql.Add('   					RET_RSN,                ');
               Sql.Add('   					T_WK_DAYS,              ');
               Sql.Add('   					RET_ALW,                ');
               Sql.Add('   					RET_INCM_D,             ');
               Sql.Add('   					RET_INCM_T,             ');
               Sql.Add('   					AVR_TAXST,              ');
               Sql.Add('   					EXP_WORKAT,             ');
               Sql.Add('   					COMPUT_TAX,             ');
               Sql.Add('   					TAXD,                   ');
               Sql.Add('   					GATAX,                  ');
               Sql.Add('   					RES_TAX,                ');
               Sql.Add('   					DB_MON_CNT,             ');
               Sql.Add('   					PA_MON_CNT,             ');
               Sql.Add('   					ACCU_MON,               ');
               Sql.Add('   					ACCU_YR,                ');
               Sql.Add('   					RETMN_APP,              ');
               Sql.Add('   					YEAR_YN,                ');
               Sql.Add('   					HRET_YN,                ');
               Sql.Add('   					HRET_ALW,               ');
               Sql.Add('   					RINSU_MONY,             ');
               Sql.Add('   					YMVAC,                  ');
               Sql.Add('   					AVR_SALARY,             ');
               Sql.Add('   					RET_MONY,               ');
               Sql.Add('   					B_OTH_PY,               ');
               Sql.Add('   					HOLI_PY,                ');
               Sql.Add('   					OT_PY,                  ');
               Sql.Add('   					NGT_PY,                 ');
               Sql.Add('   					NPEN_BON,               ');
               Sql.Add('   					NPEN_PA,                ');
               Sql.Add('   					MEAL_SPRT_RET,          ');
               Sql.Add('   					TRAF_SPRT_RET,          ');
               Sql.Add('   					NOREST_RET,             ');
               Sql.Add('   					CAREINS_MN,             ');
               Sql.Add('   					PY_RET,                 ');
               Sql.Add('   					TAX_RET,                ');
               Sql.Add('   					CREDIT_ATTMONY,         ');
               Sql.Add('   					EMP_INS,                ');
               Sql.Add('   					NORMAL_SAL,             ');
               Sql.Add('   					REAL_RET_MN,            ');
               Sql.Add('   					RPT_ACCU_MON,           ');
               Sql.Add('   					RPT_ACCU_YR,            ');
               Sql.Add('   					RPT_MON_MONY,           ');
               Sql.Add('   					RPT_MINUS_MONY,         ');
               Sql.Add('   					RPT_96_TERM,            ');
               Sql.Add('   					RPT_HRET_RMD_MON,       ');
               Sql.Add('   					RPT_RET_ALW_APP,        ');
               Sql.Add('   					RPT_BORA_RET_MONY,      ');
               Sql.Add('   					RPT_BORA_RET_ALW,       ');
               Sql.Add('   					RPT_BORA_HRET_ALW,      ');
               Sql.Add('   					EDIT_DT,                ');
               Sql.Add('   					EDIT_ID                 ');
               Sql.Add('   		FROM  GBRETIRT                         '); 
               Sql.Add('   		 WHERE  1   =  1 ');
               if Trim(ID) <> '' then
               Sql.Add('   		   AND ID       = ISNULL(' + '''' + Trim(ID) + ''', ID)  ');
               Sql.Add('   		   AND ADJMT_DT LIKE ' + '''' + Trim(ADJMT_DT) + '%'') A,');
               Sql.Add('   		( /*연말정산 주소*/                                    ');
               Sql.Add('   		  SELECT   ID,                                         ');
               Sql.Add('   			RTRIM(RTRIM(ADDR2)) ||'' ''||  ');
               Sql.Add('   			RTRIM(RTRIM(ADDR))		ADDR  ');
               Sql.Add('   		  FROM GBYRADJT                                        ');
               Sql.Add('   		 WHERE  1   =  1 ');
               if Trim(ID) <> '' then
               Sql.Add('   		   AND ID       = ISNULL(' + '''' + Trim(ID) + ''', ID)  ');
               Sql.Add('   		   AND ADJMT_DT LIKE ' + '''' + Trim(ADJMT_DT) + '%'') B ');
               Sql.Add('   	 WHERE A.ID = B.ID) A,                                      ');
               Sql.Add('   	(/*퇴직금세부내역*/                                         ');
               Sql.Add('   	  SELECT                                                    ');
               Sql.Add('   		CASE PY_YM WHEN B.MAX_YM THEN 1                        ');
               Sql.Add('   		           WHEN B.MIN_YM THEN 3                        ');
               Sql.Add('   		                         ELSE 2 END	GB,            ');
               Sql.Add('   		A.*                                                    ');
               Sql.Add('   	  FROM	GBRETDTT A,                                       ');
               Sql.Add('   	    (/*개인별 급여년월의 처음, 마지막 년월 구하기*/         ');
               Sql.Add('   		 SELECT ID, MAX(PY_YM)	MAX_YM,                       ');
               Sql.Add('   			   MIN(PY_YM)	MIN_YM                             ');
               Sql.Add('   	         FROM GBRETDTT                                      ');
               Sql.Add('   		 WHERE ADJMT_DT LIKE  ' + '''' + Trim(ADJMT_DT) + '%'' ');
               Sql.Add('   	        GROUP BY ID) B                                      ');
               Sql.Add('   	WHERE A.ADJMT_DT LIKE  ' + '''' + Trim(ADJMT_DT) + '%''     ');
               Sql.Add('   	  AND A.ID       = B.ID                                     ');
               Sql.Add('   	  AND A.ID       = ISNULL(' + '''' + Trim(ID) + ''', A.ID)) B ');
               Sql.Add('    WHERE A.ADJMT_DT  *= B.ADJMT_DT                               ');
               Sql.Add('      AND A.ID        *= B.ID                                      ');
               Sql.Add('    GROUP BY A.ID, A.ADJMT_DT                                     ');
               Memo1.Text := '';
               Memo1.Text := Sql.Text;
               Open;
             Finally
               GASPLHS.Hide;
               GASPLHS.Free;
             end;
        end;
end;


procedure TGB6400S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

end.
