unit GBDMT;

interface
                                    
uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBClient, DBTables,SERPCOMM, ADODB, endbclient;

type
  TGBDMS = class(TDataModule)
    ADOConnection1: TADOConnection;
    ADOQuery1: TADOQuery;
    DS_Bank1: TDataSource;
    DS_Svg_Cls: TDataSource;
    DS_Py_Cd: TDataSource;
    DS_Pw_Pla: TDataSource;
    DS_Largrp_Unit: TDataSource;
    DS_Pyitm: TDataSource;
    DS_Middle: TDataSource;
    DS_Pyitm_Sudang: TDataSource;
    DS_Lg_Job: TDataSource;
    DS_Su_Nm: TDataSource;
    DS_Ded_Nm: TDataSource;
    DS_Pyitm_Gongje: TDataSource;
    DS_JobNm: TDataSource;
    DS_High: TDataSource;
    DS_Py_Kind: TDataSource;
    DS_Comm: TDataSource;
    DS_Debt1: TDataSource;
    DS_Debt2: TDataSource;
    DS_Job1: TDataSource;
    DS_Kjo: TDataSource;
    DS_Zip: TDataSource;
    DS_Teach: TDataSource;
    DS_Print: TDataSource;
    DS_Yrmn: TDataSource;
    CDSet_Largrp_Unit: TADOQuery;
    CDSet_Su_Nm: TADOQuery;
    CDSet_Ded_Nm: TADOQuery;
    CDSet_Bank1: TADOQuery;
    CDSet_Svg_Cls: TADOQuery;
    CDSet_Py_Cd: TADOQuery;
    CDSet_Pw_Pla: TADOQuery;
    CDSet_Lg_Job: TADOQuery;
    CDSet_Py_Kind: TADOQuery;
    CDSet_Debt1: TADOQuery;
    CDSet_Debt2: TADOQuery;
    CDSet_Teach: TADOQuery;
    CDSet_Print: TADOQuery;
    CDSet_Yrmn: TADOQuery;
    CDSet_Middle: TADOQuery;
    CDSet_MiddleITM_LAR_CD: TStringField;
    CDSet_MiddleITM_SMA_CD: TStringField;
    CDSet_MiddleITM_MN: TFloatField;
    CDSet_MiddleITM_OLDMN: TFloatField;
    CDSet_MiddleITM_NM: TStringField;
    CDSet_MiddleEDIT_DT: TStringField;
    CDSet_MiddleEDIT_ID: TStringField;
    CDSet_MiddleCa_Display: TStringField;
    CDSet_High: TADOQuery;
    CDSet_HighITM_LAR_CD: TStringField;
    CDSet_HighITM_SMA_CD: TStringField;
    CDSet_HighITM_MN: TFloatField;
    CDSet_HighITM_OLDMN: TFloatField;
    CDSet_HighITM_NM: TStringField;
    CDSet_HighEDIT_DT: TStringField;
    CDSet_HighEDIT_ID: TStringField;
    CDSet_HighCa_Display: TStringField;
    CDSet_Pyitm_Sudang: TADOQuery;
    CDSet_Pyitm_SudangITM_LAR_CD: TStringField;
    CDSet_Pyitm_SudangITM_SMA_CD: TStringField;
    CDSet_Pyitm_SudangITM_MN: TFloatField;
    CDSet_Pyitm_SudangITM_OLDMN: TFloatField;
    CDSet_Pyitm_SudangITM_NM: TStringField;
    CDSet_Pyitm_SudangEDIT_DT: TStringField;
    CDSet_Pyitm_SudangEDIT_ID: TStringField;
    CDSet_Pyitm_SudangCa_Display: TStringField;
    CDSet_Kjo: TADOQuery;
    CDSet_Pyitm: TADOQuery;
    CDSet_PyitmITM_LAR_CD: TStringField;
    CDSet_PyitmITM_SMA_CD: TStringField;
    CDSet_PyitmITM_MN: TFloatField;
    CDSet_PyitmITM_OLDMN: TFloatField;
    CDSet_PyitmITM_NM: TStringField;
    CDSet_PyitmEDIT_DT: TStringField;
    CDSet_PyitmEDIT_ID: TStringField;
    CDSet_PyitmCa_Display: TStringField;
    CDSet_JobNm: TADOQuery;
    CDSet_Code: TADOQuery;
    CDSet_CodeLARGRP_CD: TStringField;
    CDSet_CodeSMAGRP_CD: TStringField;
    CDSet_CodeKOR_NM: TStringField;
    CDSet_CodeREM: TStringField;
    CDSet_CodeEDIT_DT: TStringField;
    CDSet_CodeEDIT_ID: TStringField;
    DS_Code: TDataSource;
    CDSet098: TADOQuery;
    DataSource098: TDataSource;
    CDSet008: TADOQuery;
    DataSource008: TDataSource;
    DataSource507: TDataSource;
    CDSet0507: TADOQuery;
    CDSet_Comm: TADOQuery;
    CDSet_CommLu_JikJong: TStringField;
    CDSet_CommLu_JikGub: TStringField;
    CDSet_CommLu_CostUntNm: TStringField;
    CDSet_CommID: TStringField;
    CDSet_CommJOBTYPE_CD: TStringField;
    CDSet_CommNM: TStringField;
    CDSet_CommENG_NM: TStringField;
    CDSet_CommSSN: TStringField;
    CDSet_CommJOBTYPE1_CD: TStringField;
    CDSet_CommPOSRK_CD: TStringField;
    CDSet_CommNEW_PYSTEP: TStringField;
    CDSet_CommOLD_PYSTEP: TStringField;
    CDSet_CommCU_DUTY_CD: TStringField;
    CDSet_CommCOST_UNT_CD: TStringField;
    CDSet_CommIN_HOSPI_DT: TStringField;
    CDSet_CommSPSE: TStringField;
    CDSet_CommDTAX_SPRT: TIntegerField;
    CDSet_CommSPRT: TIntegerField;
    CDSet_CommROLD_SPRT: TIntegerField;
    CDSet_CommCRIPPLE: TIntegerField;
    CDSet_CommF_HUSEH: TStringField;
    CDSet_CommNO_HOUSE: TStringField;
    CDSet_CommDINCME_D: TStringField;
    CDSet_CommPY_BNK_CD1: TStringField;
    CDSet_CommPY_BOOK_1: TStringField;
    CDSet_CommADDR_ZIP: TStringField;
    CDSet_CommADDR2: TStringField;
    CDSet_CommADDR: TStringField;
    CDSet_CommRET_DT: TStringField;
    CDSet_Job1: TADOQuery;
    CDSet_Job1ID: TStringField;
    CDSet_Job1JOBTYPE_CD: TStringField;
    CDSet_Job1NM: TStringField;
    CDSet_Job1SSN: TStringField;
    CDSet_Job1JOBTYPE1_CD: TStringField;
    CDSet_Job1POSRK_CD: TStringField;
    CDSet_Job1NEW_PYSTEP: TStringField;
    CDSet_Job1COST_UNT_CD: TStringField;
    CDSet_Job1IN_HOSPI_DT: TStringField;
    CDSet_Job1Lu_JikJong: TStringField;
    CDSet_Job1Lu_JikGub: TStringField;
    CDSet_Job1Lu_CostUntNm: TStringField;
    CDSet007: TADOQuery;
    DataSource007: TDataSource;
    CDSet005: TADOQuery;
    DataSource005: TDataSource;
    CDSet_Zip: TADOQuery;
    CDSet_ZipZIPCODE: TStringField;
    CDSet_ZipZIPNM: TStringField;
    CDSet_List: TADOQuery;
    CDSet_ListPY_DT: TStringField;
    CDSet_ListJOBTYPE1_CD: TStringField;
    CDSet_ListPY_CD: TStringField;
    CDSet_ListHOSPI_CLS: TStringField;
    CDSet_ListLu_PY_CD: TStringField;
    CDSet_ListLu_HOSPI_CLS: TStringField;
    CDSet_ListEND_CLS: TStringField;
    CDSet_SasoList: TADOQuery;
    CDSet_SasoListPY_DT: TStringField;
    CDSet_SasoListJOBTYPE1_CD: TStringField;
    CDSet_SasoListPY_CD: TStringField;
    CDSet_SasoListHOSPI_CLS: TStringField;
    CDSet_SasoListLu_PY_CD: TStringField;
    CDSet_SasoListLu_HOSPI_CLS: TStringField;
    CDSet_SasoListEND_CLS: TStringField;
    CDSET_ACCT: TADOQuery;
    DS_ACCT: TDataSource;
    CDSet_Pyitm_Gongje: TADOQuery;
    CDSet_Pyitm_GongjeITM_LAR_CD: TStringField;
    CDSet_Pyitm_GongjeITM_SMA_CD: TStringField;
    CDSet_Pyitm_GongjeITM_MN: TFloatField;
    CDSet_Pyitm_GongjeITM_OLDMN: TFloatField;
    CDSet_Pyitm_GongjeITM_NM: TStringField;
    CDSet_Pyitm_GongjeEDIT_DT: TStringField;
    CDSet_Pyitm_GongjeEDIT_ID: TStringField;
    CDSet_Pyitm_GongjeCa_Display: TStringField;
    Lockup_Query: TADOQuery;
    CDSet101: TADOQuery;
    DataSource101: TDataSource;
    CDSet_Sysdate: TADOQuery;
    CDSet_SysdateSYS_DATE: TStringField;
    CDSet_SysdateSYS_Y: TStringField;
    CDSet_SysdateSYS_M: TStringField;
    CDSet_SysdateSYS_D: TStringField;
    DS_Sysdate: TDataSource;
    CDSET_ACCTACCT_CD: TStringField;
    CDSET_ACCTACCT_BLN: TIntegerField;
    CDSET_ACCTACCT1: TStringField;
    CDSET_ACCTACCT2: TStringField;
    CDSET_ACCTACCT3: TStringField;
    CDSET_ACCTACCT4: TStringField;
    CDSET_ACCTACCT5: TStringField;
    CDSET_ACCTACCT_NM: TStringField;
    CDSET_ACCTVALID: TStringField;
    CDSET_ACCTREGDTE: TStringField;
    CDSET_ACCTREG_USR: TStringField;
    CDSET_ACCTUPDT_DTE: TStringField;
    CDSET_ACCTUPDTPS: TStringField;
    CDSET_ACCTOLD_CD: TStringField;
    CDSET_ACCTCD_YN: TStringField;
    CDSET_ACCTLEVL: TIntegerField;
    CDSET_ACCTD_MONY_CD: TStringField;
    CDSET_ACCTC_MONY_CD: TStringField;
    CDSET_ACCTBIL_CD: TStringField;
    CDSET_ACCTSUP_ACCT_CD: TStringField;
    CDSET_ACCTIN_ACCT_YN: TStringField;
    CDSET_ACCTBS_YN: TStringField;
    CDSET_ACCTPL_YN: TStringField;
    CDSET_ACCTCFLOW_YN: TStringField;
    CDSET_ACCTTB_YN: TStringField;
    CDSET_ACCTBUD_CD: TStringField;
    CDSET_ACCTBUD_AGRE_YN: TStringField;
    CDSET_ACCTVENDOR_YN: TStringField;
    CDSET_ACCTBNK_YN: TStringField;
    CDSET_ACCTACCNO_YN: TStringField;
    CDSET_ACCTMGTNO_YN: TStringField;
    CDSET_ACCTEXC_RAT_YN: TStringField;
    CDSET_ACCTNOFX_ACCT_YN: TStringField;
    CDSET_ACCTSDTE_YN: TStringField;
    CDSET_ACCTEDTE_YN: TStringField;
    CDSET_ACCTMGTITEM1_NM: TStringField;
    CDSET_ACCTMGTITEM2_NM: TStringField;
    CDSET_ACCTMGTITEM3_NM: TStringField;
    CDSET_ACCTD_ACCT_CD: TStringField;
    CDSET_ACCTC_ACCT_CD: TStringField;
    CDSET_ACCTDPRC_YN: TStringField;
    CDSET_ACCTBUD_CALC: TStringField;
    CDSET_ACCTMSTER_CD: TStringField;
    CDSET_ACCTPASS_YN: TStringField;
    CDSET_ACCTLEASE_YN: TStringField;
    CDSET_ACCTRENT_YN: TStringField;
    CDSET_ACCTBUD_YN: TStringField;
    CDSET_ACCTBUD_ACCT_CD: TStringField;
    procedure GBDMSCreate(Sender: TObject);
    procedure CDSet_PyitmCalcFields(DataSet: TDataSet);
    procedure CDSet_MiddleCalcFields(DataSet: TDataSet);
    procedure ADOConnection1AfterConnect(Sender: TObject);
    procedure CDSet_Pyitm_SudangCalcFields(DataSet: TDataSet);
    procedure CDSet_Pyitm_GongjeCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GBDMS: TGBDMS;

  {사용자ID와 password를 받기위한 전역변수}
  s_UserId, s_PassWord,s_SysDate : String;
  s_PassWrdInsa, s_UserDept, s_Power_Cls, s_UserNm : String;

implementation


{$R *.DFM}

procedure TGBDMS.GBDMSCreate(Sender: TObject);
begin
     Try
          ADOConnection1.Connected := False;
          //ADOConnection1.ConnectionString := 'Provider=Sybase.ASEOLEDBProvider.2;Initial Catalog=mis1;Password=mis123;User ID=mis;Data Source=MIS1;Persist Security Info=True';
          ADOConnection1.ConnectionString := 'Provider=Sybase.ASEOLEDBProvider.2;Initial Catalog=mis1;Password=mis123;User ID=mis;Data Source=MIS;Persist Security Info=True';
          ADOConnection1.LoginPrompt := False;
          ADOConnection1.Connected := True;
     Except
          on E: Exception  do begin
               pub_ErrMsg := E.Message;
          end;
     end;
end;

procedure TGBDMS.CDSet_MiddleCalcFields(DataSet: TDataSet);
begin
    DataSet.FieldByName('Ca_Display').Value :=
          DataSet.FieldByName('ITM_SMA_CD').Value+'   '+
          IntToStr(DataSet.FieldByName('ITM_MN').Value);
end;

procedure TGBDMS.CDSet_PyitmCalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('Ca_Display').Value :=
          DataSet.FieldByName('ITM_LAR_CD').Value+
          DataSet.FieldByName('ITM_SMA_CD').Value+' '+
          IntToStr(DataSet.FieldByName('ITM_MN').Value)+' '+
          DataSet.FieldByName('ITM_NM').Value;
end;

procedure TGBDMS.ADOConnection1AfterConnect(Sender: TObject);
begin
(*
  CDSet_Largrp_Unit.Filter := 'LARGRP_CD = ''0''';   // 대분류코드
  CDSet_Su_Nm.Filter := 'LARGRP_CD = ''S''';   // 수당종류
  CDSet_Ded_Nm.Filter := 'LARGRP_CD = ''T''';   // 공제종류
  CDSet_Bank1.Filter := 'LARGRP_CD = ''C''';   // 지급은행1
  CDSet_Svg_Cls.Filter := 'LARGRP_CD = ''D''';   // 저축종류
  CDSet_Py_Cd.Filter := 'LARGRP_CD = ''F''';   // 급여항목
  CDSet_Pw_Pla.Filter := 'LARGRP_CD = ''G''';   // 전근무지,파견병원
  CDSet_Lg_Job.Filter := 'LARGRP_CD = ''H''';   // 직종구분(일반,전공,교수,시간)
  CDSet_Py_Kind.Filter := 'LARGRP_CD = ''B''';   // 급여종류구분(일반급여,특별급여)
  CDSet_Debt1.Filter := 'LARGRP_CD = ''I1''';    // 채무진행구분(가압류,본압류로 전이,가압류 해제,압류및전부,압류및추심 등)
  CDSet_Debt2.Filter := 'LARGRP_CD = ''I2''';    // 채무종류구분(급여,퇴직/ 급여 등)
  CDSet_Teach.Filter := 'LARGRP_CD = ''I3''';    // 교원공제부담금액종류구분(장기급여/대여 등)
  CDSet_Print.Filter := 'LARGRP_CD = ''P''';     // 근로소득 원천징수영수증 등 출력물에 들어갈 급여용 코드
  CDSet_Yrmn.Filter := 'LARGRP_CD = ''J2''';     // 연말정산 추가지급 금액명칭용 코드
  CDSet_Middle.Filter := 'ITM_LAR_CD = ''EG'' and ITM_SMA_CD = ''M*''';   // 중학학자금코드
  CDSet_High.Filter := 'ITM_LAR_CD = ''EG'' and ITM_SMA_CD = ''H*''';     // 고교학자금코드
  CDSet_Kjo.Filter := 'ITM_LAR_CD = ''E3''';     // 경조종류구분(본인결혼, 자녀출산, 부친회갑 등)
  CDSet002.Filter := 'CODEGUBN = ''002''';   // 직명
  CDSet003.Filter := 'CODEGUBN = ''003''';   // 근태구분
  CDSet004.Filter := 'CODEGUBN = ''004''';   // 특근구분
  CDSet005.Filter := 'CODEGUBN = ''005''';   // 직종
  CDSet007.Filter := 'CODEGUBN = ''007''';   // 직급
  CDSet008.Filter := 'CODEGUBN = ''008''';   // 직책
  CDSet009.Filter := 'CODEGUBN = ''009''';   // 직무
  CDSet010.Filter := 'CODEGUBN = ''010''';   // 발령구분
  CDSet011.Filter := 'CODEGUBN = ''011''';   // 부문소속
  CDSet012.Filter := 'CODEGUBN = ''012''';   // 가족관계
  CDSet019.Filter := 'CODEGUBN = ''019''';   // 휴직사유
  CDSet020.Filter := 'CODEGUBN = ''020''';   // 병가사유
  CDSet021.Filter := 'CODEGUBN = ''021''';   // 학력구분
  CDSet024.Filter := 'CODEGUBN = ''024''';   // 자격면허
  CDSet033.Filter := 'CODEGUBN = ''033''';   // 징계명
  CDSet034.Filter := 'CODEGUBN = ''034''';   // 자격면허
  CDSet040.Filter := 'CODEGUBN = ''040''';   // 원적
  CDSet041.Filter := 'CODEGUBN = ''041''';   // 파견지명
  CDSet101.Filter := 'CODEGUBN = ''101''';   // 병원구분코드
  CDSet098                                   //공통부서
  CDSet0507                                  // 직종직급
  CDSet_JobNm      LARGRP_CD = 'H'           /*직종명의 대분코드는 'H'임.*/
  CDSET_ACCT                                 // 계정코드
  CDSet_Comm                                 // 직원자료
  CDSet_Job1  (:ID_IN :JOBTYPE1_CD_IN )      // 직원자료

  *)
end;

procedure TGBDMS.CDSet_Pyitm_SudangCalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('Ca_Display').Value :=
          DataSet.FieldByName('ITM_LAR_CD').Value+
          DataSet.FieldByName('ITM_SMA_CD').Value+' '+
          IntToStr(DataSet.FieldByName('ITM_MN').Value)+' '+
          DataSet.FieldByName('ITM_NM').Value;
end;

procedure TGBDMS.CDSet_Pyitm_GongjeCalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('Ca_Display').Value :=
          DataSet.FieldByName('ITM_LAR_CD').Value+
          DataSet.FieldByName('ITM_SMA_CD').Value+' '+
          IntToStr(DataSet.FieldByName('ITM_MN').Value)+' '+
          DataSet.FieldByName('ITM_NM').Value;
end;

end.
