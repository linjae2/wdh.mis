unit GADMCOT;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBClient, ADODB;

type
  TGADMCOS = class(TDataModule)
    DS: TDataSource;
    DS001: TDataSource;
    DS023: TDataSource;
    DS_jobtype: TDataSource;
    DS003: TDataSource;
    DS006: TDataSource;
    DS007: TDataSource;
    DS008: TDataSource;
    DS009: TDataSource;
    DS010: TDataSource;
    DS012: TDataSource;
    DS013: TDataSource;
    DS015: TDataSource;
    DS014: TDataSource;
    DS016: TDataSource;
    DS017: TDataSource;
    DS018: TDataSource;
    DS019: TDataSource;
    DS021: TDataSource;
    DS022: TDataSource;
    DS025: TDataSource;
    DS024: TDataSource;
    DS026: TDataSource;
    DS027: TDataSource;
    DS028: TDataSource;
    DS029: TDataSource;
    DS030: TDataSource;
    DS031: TDataSource;
    DS032: TDataSource;
    DS033: TDataSource;
    DS035: TDataSource;
    DS034: TDataSource;
    DS036: TDataSource;
    DS037: TDataSource;
    DS038: TDataSource;
    DS039: TDataSource;
    DS040: TDataSource;
    DS041: TDataSource;
    DS042: TDataSource;
    DS043: TDataSource;
    DScom: TDataSource;
    DS044: TDataSource;
    DS045: TDataSource;
    DSZIP: TDataSource;
    DS005: TDataSource;
    DS0507: TDataSource;
    DSNM: TDataSource;
    DS003r: TDataSource;
    DSga7code: TDataSource;
    DS099: TDataSource;
    DS_Sysdate: TDataSource;
    DS005Z: TDataSource;
    DS_dept: TDataSource;
    DS047: TDataSource;
    DS_edu: TDataSource;
    DS048: TDataSource;
    DS049: TDataSource;
    DS050: TDataSource;
    DS051: TDataSource;
    DS0011: TDataSource;
    CDSetcom: TADOQuery;
    CDSetcomCOMM_CD: TStringField;
    CDSetcomCOMM_NM: TStringField;
    CDSetcomMOFCOMM_CAP: TStringField;
    CDSetcomMOFCOMM_1: TStringField;
    CDSetcomMOFCOMM_2: TStringField;
    CDSetcomMOFCOMM_3: TStringField;
    CDSetcomMOFCOMM_4: TStringField;
    CDSetcomMOFCOMM_5: TStringField;
    CDSetcomMOFCOMM_6: TStringField;
    CDSetcomMOFCOMM_7: TStringField;
    CDSetcomMOFCOMM_8: TStringField;
    CDSetcomMOFCOMM_9: TStringField;
    CDSetcomMOFCOMM_10: TStringField;
    CDSetcomOUTCOMM_1: TStringField;
    CDSetcomOUTCOMM_2: TStringField;
    CDSetcomCOMMENTS: TStringField;
    CDSetcomMNGR: TStringField;
    ADOConn: TADOConnection;
    CDSet001: TADOQuery;
    CDSet001CCD: TStringField;
    CDSet001CODEGUBN: TStringField;
    CDSet001CODNAME: TStringField;
    CDSet001ETC: TStringField;
    CDSet005: TADOQuery;
    CDSet005CCD: TStringField;
    CDSet005CODEGUBN: TStringField;
    CDSet005CODNAME: TStringField;
    CDSet005ETC: TStringField;
    CDSet005YN: TStringField;
    CDSet0507: TADOQuery;
    CDSet0507JOBTYPE_CD: TStringField;
    CDSet0507POSRK_CD: TStringField;
    CDSet0507NM: TStringField;
    CDSet007: TADOQuery;
    CDSet007CCD: TStringField;
    CDSet007CODEGUBN: TStringField;
    CDSet007CODNAME: TStringField;
    CDSet007ETC: TStringField;
    CDSet007YN: TStringField;
    CDSet007CODNM2: TStringField;
    CDSet008: TADOQuery;
    CDSet008CCD: TStringField;
    CDSet008CODEGUBN: TStringField;
    CDSet008CODNAME: TStringField;
    CDSet008ETC: TStringField;
    CDSet008YN: TStringField;
    CDSet008CODNM2: TStringField;
    CDSet: TADOQuery;
    CDSetCCD: TStringField;
    CDSetCODEGUBN: TStringField;
    CDSetCODNAME: TStringField;
    CDSetETC: TStringField;
    CDSetYN: TStringField;
    CDSetCODNM2: TStringField;
    CDSet003: TADOQuery;
    CDSet003CCD: TStringField;
    CDSet003CODEGUBN: TStringField;
    CDSet003CODNAME: TStringField;
    CDSet003ETC: TStringField;
    CDSet003YN: TStringField;
    CDSetga7code: TADOQuery;
    CDSetga7codeCODEGUBN: TStringField;
    CDSetga7codeCODNAME: TStringField;
    CDSetga7codeCLASS: TStringField;
    CDSetga7codeJOBID: TStringField;
    CDSet003r: TADOQuery;
    CDSet003rCLS_CD: TStringField;
    CDSet003rRSN_CD: TStringField;
    CDSet003rRSN_NM: TStringField;
    CDSet003rKYUNGJO_NM: TStringField;
    CDSet005Z: TADOQuery;
    CDSet005ZCCD: TStringField;
    CDSet005ZCODEGUBN: TStringField;
    CDSet005ZCODNAME: TStringField;
    CDSet005ZETC: TStringField;
    CDSet005ZYN: TStringField;
    CDSet023: TADOQuery;
    CDSetZIP: TADOQuery;
    CDSet_Sysdate: TADOQuery;
    CDSet_SysdateSYS_DATE: TStringField;
    CDSet_SysdateSYS_Y: TStringField;
    CDSet_SysdateSYS_M: TStringField;
    CDSet_SysdateSYS_D: TStringField;
    CDSetLogDept: TADOQuery;
    CDSetLogDeptNM: TStringField;
    CDSetLogDeptDEPT_CD: TStringField;
    CDSetLogDeptPWD: TStringField;
    CDSetLogDeptINSA_CLS: TStringField;
    CDSetLogDeptID: TStringField;
    CDSetLogDeptLu_DEPT_CD: TStringField;
    CDSet099: TADOQuery;
    CDSet099CCD: TStringField;
    CDSet099CODNAME: TStringField;
    CDSet_dept: TADOQuery;
    CDSet_deptCCD: TStringField;
    CDSet_deptCODNAME: TStringField;
    CDSet_deptYN: TStringField;
    CDSet_jobtype: TADOQuery;
    CDSet_jobtypeCCD: TStringField;
    CDSet_jobtypeCODEGUBN: TStringField;
    CDSet_jobtypeCODNAME: TStringField;
    CDSet_jobtypeETC: TStringField;
    CDSet_jobtypeYN: TStringField;
    CDSet006: TADOQuery;
    CDSet006CCD: TStringField;
    CDSet006CODEGUBN: TStringField;
    CDSet006CODNAME: TStringField;
    CDSet006ETC: TStringField;
    CDSet006YN: TStringField;
    CDSet009: TADOQuery;
    CDSet009CCD: TStringField;
    CDSet009CODEGUBN: TStringField;
    CDSet009CODNAME: TStringField;
    CDSet009ETC: TStringField;
    CDSet009YN: TStringField;
    CDSet010: TADOQuery;
    CDSet010CCD: TStringField;
    CDSet010CODEGUBN: TStringField;
    CDSet010CODNAME: TStringField;
    CDSet010ETC: TStringField;
    CDSet010YN: TStringField;
    CDSet011: TADOQuery;
    CDSet011CCD: TStringField;
    CDSet011CODEGUBN: TStringField;
    CDSet011CODNAME: TStringField;
    CDSet011ETC: TStringField;
    CDSet011YN: TStringField;
    CDSet012: TADOQuery;
    CDSet012CCD: TStringField;
    CDSet012CODEGUBN: TStringField;
    CDSet012CODNAME: TStringField;
    CDSet012ETC: TStringField;
    CDSet012YN: TStringField;
    CDSet013: TADOQuery;
    CDSet013CCD: TStringField;
    CDSet013CODEGUBN: TStringField;
    CDSet013CODNAME: TStringField;
    CDSet013ETC: TStringField;
    CDSet013YN: TStringField;
    CDSet014: TADOQuery;
    CDSet014CCD: TStringField;
    CDSet014CODEGUBN: TStringField;
    CDSet014CODNAME: TStringField;
    CDSet014ETC: TStringField;
    CDSet014YN: TStringField;
    CDSet015: TADOQuery;
    CDSet015CCD: TStringField;
    CDSet015CODEGUBN: TStringField;
    CDSet015CODNAME: TStringField;
    CDSet015ETC: TStringField;
    CDSet015YN: TStringField;
    CDSet016: TADOQuery;
    CDSet016CCD: TStringField;
    CDSet016CODEGUBN: TStringField;
    CDSet016CODNAME: TStringField;
    CDSet016ETC: TStringField;
    CDSet016YN: TStringField;
    CDSet017: TADOQuery;
    CDSet017CCD: TStringField;
    CDSet017CODEGUBN: TStringField;
    CDSet017CODNAME: TStringField;
    CDSet017ETC: TStringField;
    CDSet017YN: TStringField;
    CDSet018: TADOQuery;
    CDSet018CCD: TStringField;
    CDSet018CODEGUBN: TStringField;
    CDSet018CODNAME: TStringField;
    CDSet018ETC: TStringField;
    CDSet018YN: TStringField;
    CDSet019: TADOQuery;
    CDSet019CCD: TStringField;
    CDSet019CODEGUBN: TStringField;
    CDSet019CODNAME: TStringField;
    CDSet019ETC: TStringField;
    CDSet019YN: TStringField;
    CDSet021: TADOQuery;
    CDSet021CCD: TStringField;
    CDSet021CODEGUBN: TStringField;
    CDSet021CODNAME: TStringField;
    CDSet021ETC: TStringField;
    CDSet021YN: TStringField;
    CDSet022: TADOQuery;
    CDSet022CCD: TStringField;
    CDSet022CODEGUBN: TStringField;
    CDSet022CODNAME: TStringField;
    CDSet022ETC: TStringField;
    CDSet022YN: TStringField;
    CDSet024: TADOQuery;
    CDSet024CCD: TStringField;
    CDSet024CODEGUBN: TStringField;
    CDSet024CODNAME: TStringField;
    CDSet024ETC: TStringField;
    CDSet024YN: TStringField;
    CDSet025: TADOQuery;
    CDSet025CCD: TStringField;
    CDSet025CODEGUBN: TStringField;
    CDSet025CODNAME: TStringField;
    CDSet025ETC: TStringField;
    CDSet025YN: TStringField;
    CDSet026: TADOQuery;
    CDSet026CCD: TStringField;
    CDSet026CODEGUBN: TStringField;
    CDSet026CODNAME: TStringField;
    CDSet026ETC: TStringField;
    CDSet026YN: TStringField;
    CDSet027: TADOQuery;
    CDSet027CCD: TStringField;
    CDSet027CODEGUBN: TStringField;
    CDSet027CODNAME: TStringField;
    CDSet027ETC: TStringField;
    CDSet027YN: TStringField;
    CDSet028: TADOQuery;
    CDSet028CCD: TStringField;
    CDSet028CODEGUBN: TStringField;
    CDSet028CODNAME: TStringField;
    CDSet028ETC: TStringField;
    CDSet028YN: TStringField;
    CDSet029: TADOQuery;
    CDSet029CCD: TStringField;
    CDSet029CODEGUBN: TStringField;
    CDSet029CODNAME: TStringField;
    CDSet029ETC: TStringField;
    CDSet029YN: TStringField;
    CDSet030: TADOQuery;
    CDSet030CCD: TStringField;
    CDSet030CODEGUBN: TStringField;
    CDSet030CODNAME: TStringField;
    CDSet030ETC: TStringField;
    CDSet030YN: TStringField;
    CDSet031: TADOQuery;
    CDSet033: TADOQuery;
    CDSet031CCD: TStringField;
    CDSet031CODEGUBN: TStringField;
    CDSet031CODNAME: TStringField;
    CDSet031ETC: TStringField;
    CDSet031YN: TStringField;
    CDSet032: TADOQuery;
    CDSet032CCD: TStringField;
    CDSet032CODEGUBN: TStringField;
    CDSet032CODNAME: TStringField;
    CDSet032ETC: TStringField;
    CDSet032YN: TStringField;
    CDSet033CCD: TStringField;
    CDSet033CODEGUBN: TStringField;
    CDSet033CODNAME: TStringField;
    CDSet033ETC: TStringField;
    CDSet033YN: TStringField;
    CDSet034: TADOQuery;
    CDSet034CCD: TStringField;
    CDSet034CODEGUBN: TStringField;
    CDSet034CODNAME: TStringField;
    CDSet034ETC: TStringField;
    CDSet034YN: TStringField;
    CDSet036: TADOQuery;
    CDSet036CCD: TStringField;
    CDSet036CODEGUBN: TStringField;
    CDSet036CODNAME: TStringField;
    CDSet036ETC: TStringField;
    CDSet036YN: TStringField;
    CDSet037: TADOQuery;
    CDSet037CCD: TStringField;
    CDSet037CODEGUBN: TStringField;
    CDSet037CODNAME: TStringField;
    CDSet037ETC: TStringField;
    CDSet037YN: TStringField;
    CDSet035: TADOQuery;
    CDSet035CCD: TStringField;
    CDSet035CODEGUBN: TStringField;
    CDSet035CODNAME: TStringField;
    CDSet035ETC: TStringField;
    CDSet035YN: TStringField;
    CDSet038: TADOQuery;
    CDSet038CCD: TStringField;
    CDSet038CODEGUBN: TStringField;
    CDSet038CODNAME: TStringField;
    CDSet038ETC: TStringField;
    CDSet038YN: TStringField;
    CDSet039: TADOQuery;
    CDSet039CCD: TStringField;
    CDSet039CODEGUBN: TStringField;
    CDSet039CODNAME: TStringField;
    CDSet039ETC: TStringField;
    CDSet039YN: TStringField;
    CDSet040: TADOQuery;
    CDSet040CCD: TStringField;
    CDSet040CODEGUBN: TStringField;
    CDSet040CODNAME: TStringField;
    CDSet040ETC: TStringField;
    CDSet040YN: TStringField;
    CDSet_edu: TADOQuery;
    CDSet_eduEDU_CRSE_CD: TStringField;
    CDSet_eduEDU_CRSE_NM: TStringField;
    CDSetNM: TADOQuery;
    CDSetNMID: TStringField;
    CDSetNMNM: TStringField;
    CDSet041: TADOQuery;
    CDSet043: TADOQuery;
    CDSet044: TADOQuery;
    CDSet045: TADOQuery;
    CDSet047: TADOQuery;
    CDSet048: TADOQuery;
    CDSet049: TADOQuery;
    CDSet050: TADOQuery;
    CDSet042: TADOQuery;
    CDSet041CCD: TStringField;
    CDSet041CODEGUBN: TStringField;
    CDSet041CODNAME: TStringField;
    CDSet041ETC: TStringField;
    CDSet041SORT: TIntegerField;
    CDSet041YN: TStringField;
    CDSet042CCD: TStringField;
    CDSet042CODEGUBN: TStringField;
    CDSet042CODNAME: TStringField;
    CDSet042ETC: TStringField;
    CDSet042YN: TStringField;
    CDSet043CCD: TStringField;
    CDSet043CODEGUBN: TStringField;
    CDSet043CODNAME: TStringField;
    CDSet043ETC: TStringField;
    CDSet043YN: TStringField;
    CDSet044CCD: TStringField;
    CDSet044CODEGUBN: TStringField;
    CDSet044CODNAME: TStringField;
    CDSet044ETC: TStringField;
    CDSet044YN: TStringField;
    CDSet045CCD: TStringField;
    CDSet045CODEGUBN: TStringField;
    CDSet045CODNAME: TStringField;
    CDSet045ETC: TStringField;
    CDSet045YN: TStringField;
    CDSet047CCD: TStringField;
    CDSet047CODEGUBN: TStringField;
    CDSet047CODNAME: TStringField;
    CDSet047ETC: TStringField;
    CDSet047YN: TStringField;
    CDSet048CCD: TStringField;
    CDSet048CODEGUBN: TStringField;
    CDSet048CODNAME: TStringField;
    CDSet048ETC: TStringField;
    CDSet048YN: TStringField;
    CDSet049CCD: TStringField;
    CDSet049CODEGUBN: TStringField;
    CDSet049CODNAME: TStringField;
    CDSet049ETC: TStringField;
    CDSet049YN: TStringField;
    CDSet050CCD: TStringField;
    CDSet050CODEGUBN: TStringField;
    CDSet050CODNAME: TStringField;
    CDSet050ETC: TStringField;
    CDSet050YN: TStringField;
    CDSet051: TADOQuery;
    CDSet051CCD: TStringField;
    CDSet051CODEGUBN: TStringField;
    CDSet051CODNAME: TStringField;
    CDSet051ETC: TStringField;
    CDSet051YN: TStringField;
    CDSet007SORT: TBCDField;
    CDSet005SORT: TBCDField;
    CDSet003SORT: TBCDField;
    CDSet008SORT: TFloatField;
    CDSet003rMONY: TBCDField;
    CDSet042SORT: TBCDField;
    CDSet043SORT: TBCDField;
    CDSet044CODNM2: TStringField;
    CDSet044SORT: TBCDField;
    CDSet043CODNM2: TStringField;
    CDSet042CODNM2: TStringField;
    CDSet045SORT: TBCDField;
    CDSet045CODNM2: TStringField;
    CDSet047SORT: TBCDField;
    CDSet047CODNM2: TStringField;
    CDSet048SORT: TBCDField;
    CDSet048CODNM2: TStringField;
    CDSet049SORT: TBCDField;
    CDSet049CODNM2: TStringField;
    CDSet050SORT: TBCDField;
    CDSet050CODNM2: TStringField;
    CDSet051SORT: TBCDField;
    CDSet051CODNM2: TStringField;
    CDSet040SORT: TBCDField;
    CDSet040CODNM2: TStringField;
    CDSet039SORT: TBCDField;
    CDSet039CODNM2: TStringField;
    CDSet038SORT: TBCDField;
    CDSet037SORT: TBCDField;
    CDSet037CODNM2: TStringField;
    CDSet036SORT: TBCDField;
    CDSet036CODNM2: TStringField;
    CDSet035SORT: TBCDField;
    CDSet035CODNM2: TStringField;
    CDSet034SORT: TBCDField;
    CDSet034CODNM2: TStringField;
    CDSet033SORT: TBCDField;
    CDSet033CODNM2: TStringField;
    CDSet032SORT: TBCDField;
    CDSet032CODNM2: TStringField;
    CDSet031SORT: TBCDField;
    CDSet031CODNM2: TStringField;
    CDSet030SORT: TBCDField;
    CDSet030CODNM2: TStringField;
    CDSet029SORT: TBCDField;
    CDSet029CODNM2: TStringField;
    CDSet028SORT: TBCDField;
    CDSet028CODNM2: TStringField;
    CDSet027SORT: TBCDField;
    CDSet027CODNM2: TStringField;
    CDSet026SORT: TBCDField;
    CDSet026CODNM2: TStringField;
    CDSet025SORT: TBCDField;
    CDSet025CODNM2: TStringField;
    CDSet024SORT: TBCDField;
    CDSet024CODNM2: TStringField;
    CDSet022SORT: TBCDField;
    CDSet022CODNM2: TStringField;
    CDSet021SORT: TBCDField;
    CDSet021CODNM2: TStringField;
    CDSet019SORT: TBCDField;
    CDSet019CODNM2: TStringField;
    CDSet018SORT: TBCDField;
    CDSet018CODNM2: TStringField;
    CDSet017SORT: TBCDField;
    CDSet017CODNM2: TStringField;
    CDSet016SORT: TBCDField;
    CDSet016CODNM2: TStringField;
    CDSet015SORT: TBCDField;
    CDSet015CODNM2: TStringField;
    CDSet014SORT: TBCDField;
    CDSet014CODNM2: TStringField;
    CDSet013SORT: TBCDField;
    CDSet013CODNM2: TStringField;
    CDSet012SORT: TBCDField;
    CDSet012CODNM2: TStringField;
    CDSet011SORT: TBCDField;
    CDSet011CODNM2: TStringField;
    CDSet010SORT: TFloatField;
    CDSet010CODNM2: TStringField;
    CDSet009SORT: TFloatField;
    CDSet009CODNM2: TStringField;
    CDSet006SORT: TBCDField;
    CDSet006CODNM2: TStringField;
    CDSet_jobtypeCODNM2: TStringField;
    CDSet_jobtypeSORT: TBCDField;
    CDSetSORT: TBCDField;
    CDSet003CODNM2: TStringField;
    CDSet023CCD: TStringField;
    CDSet023CODEGUBN: TStringField;
    CDSet023CODNAME: TStringField;
    CDSet023ETC: TStringField;
    CDSet023SORT: TBCDField;
    CDSet023YN: TStringField;
    CDSet005ZSORT: TBCDField;
    CDSet001SORT: TBCDField;
    CDSet001YN: TStringField;
    DSLU_INSAMSTQUERY: TDataSource;
    LU_INSAMSTQUERY: TADOQuery;
    LU_INSAMSTQUERYID: TStringField;
    LU_INSAMSTQUERYNM: TStringField;
    LU_INSAMSTQUERYSSN: TStringField;
    LU_INSAMSTQUERYBRTH: TStringField;
    LU_INSAMSTQUERYHANMUN_NM: TStringField;
    LU_INSAMSTQUERYJOBTYPE_CD: TStringField;
    LU_INSAMSTQUERYJOBTYPE_NAME: TStringField;
    LU_INSAMSTQUERYPOSRK_CD: TStringField;
    LU_INSAMSTQUERYPOSRK_NAME: TStringField;
    LU_INSAMSTQUERYJOB_CD: TStringField;
    LU_INSAMSTQUERYJOB_NAME: TStringField;
    LU_INSAMSTQUERYDEPT_CD: TStringField;
    LU_INSAMSTQUERYDEPT_NAME: TStringField;
    LU_INSAMSTQUERYCOST_UNT_CD: TStringField;
    LU_INSAMSTQUERYZIPCODE: TStringField;
    LU_INSAMSTQUERYZIPNAME: TStringField;
    LU_INSAMBT_VIEW: TADOQuery;
    LU_INSAMBT_VIEWID: TStringField;
    LU_INSAMBT_VIEWNM: TStringField;
    LU_INSAMBT_VIEWSSN: TStringField;
    LU_INSAMBT_VIEWENG_NM: TStringField;
    LU_INSAMBT_VIEWHANMUN_NM: TStringField;
    LU_INSAMBT_VIEWJOBTYPE_CD: TStringField;
    LU_INSAMBT_VIEWJOBTYPE_NAME: TStringField;
    LU_INSAMBT_VIEWPOSRK_CD: TStringField;
    LU_INSAMBT_VIEWPOSRK_NAME: TStringField;
    LU_INSAMBT_VIEWDEPT_CD: TStringField;
    LU_INSAMBT_VIEWDEPT_NAME: TStringField;
    LU_INSAMBT_VIEWCOST_UNT_CD: TStringField;
    LU_INSAMBT_VIEWZIPCODE: TStringField;
    LU_INSAMBT_VIEWZIPNAME: TStringField;
    DSINSAMBT_VIEW: TDataSource;
    CDSet007Z: TADOQuery;
    StringField11: TStringField;
    StringField12: TStringField;
    StringField13: TStringField;
    StringField14: TStringField;
    IntegerField3: TIntegerField;
    StringField15: TStringField;
    DS007Z: TDataSource;
    procedure GADMCOSCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GADMCOS: TGADMCOS;
  s_UserId, s_PassWord, s_PassWrdInsa, s_UserDept, s_Insa_Cls, s_UserNm, s_UserDeptNm : String;

implementation
uses
    mUtils
    ;

{$R *.DFM}

procedure TGADMCOS.GADMCOSCreate(Sender: TObject);
begin
      Try
          ADOConn.Connected := False;
          ADOConn.ConnectionString := '';
          ADOConn.ConnectionString := OleProvider_Returnn_Value;
          ADOConn.DefaultDatabase := DataBaseString_Returnn_Value;
          ADOConn.LoginPrompt := False;
          ADOConn.Connected := True;
      Except
          on E: Exception  do begin
          end;
      end;
{
   CDSetLogDept.Active := False;    // 공통부서
   EPLogInfor.SelectRPC.Params.ParamByName('iID').Value := s_Userid;
   CDSetLogDept.Active := True;

   s_UserDept := CDSetLogDept.FieldByName('DEPT_CD').AsString;
   s_PassWrdInsa := CDSetLogDept.FieldByName('PWD').AsString;
   s_Insa_Cls := CDSetLogDept.FieldByName('INSA_CLS').AsString;
   s_UserNm := CDSetLogDept.FieldByName('NM').AsString;
   s_UserDeptNm  := CDSetLogDept.FieldByName('Lu_DEPT_CD').AsString;
////////////////////////*********************
   if ( Application.Title = '인사관리' ) or
      ( Application.Title = '교육연구부' ) then
   begin
      if s_PassWrdInsa = '' then
      begin
//       sysDelay(2);
       ShowMessage('인사 사용자관리에 등록되지 않았습니다 !'+#13+'프로그램을 종료합니다...');
       Application.Terminate;
       Exit;
      end;

      if (GA0000S.Tag = 0) then
      begin
       if s_Insa_Cls <> '0' then
       begin
//         sysDelay(2);
         ShowMessage('인사관리 프로그램 사용권한이 없습니다 !'+#13+'프로그램을 종료합니다...');
         Application.Terminate;
         Exit;
       end;
      end
      else if (GA0000S.Tag = 1) then
      begin
       if (s_Insa_Cls <> '1') and (s_Insa_Cls <> '0') then
       begin
         sysDelay(2);
         ShowMessage('교육연구부 프로그램 사용권한이 없습니다 !'+#13+'프로그램을 종료합니다...');
         Application.Terminate;
         Exit;
       end;
      end
      else if (GA0000S.Tag = 2) then
      begin
       if (s_Insa_Cls <> '2') and (s_Insa_Cls <> '0') then
       begin
         sysDelay(2);
         ShowMessage('간호부 프로그램 사용권한이 없습니다 !'+#13+'프로그램을 종료합니다...');
         Application.Terminate;
         Exit;
       end;
      end;
   end;
}
///////////////////////////****************************
//  EC.ConfigFile := '..\ENV\gaa_d_00.env'; //실행화일 생성시에.. 코딩시에는 해제

   ADOConn.Connected := True;
   CDSet_Sysdate.Active := False;
   CDSet_Sysdate.Active := True;
   
   CDSet.Active := False;       // 인사공통코드
   CDSet.Active := True;

   CDSet099.Active := False;    //공통부서 (인사 사용중인것만 가져온다)
   CDSet099.Active := True;

   CDSet_dept.Active := False;  //공통부서 (전부 join 할때 사용 해야한다)
   CDSet_dept.Active := True;

   CDSet005.Active := False;    // 직원직종
   CDSet005.Active := True;

   CDSet0507.Active := False;   // 직종직급
   CDSet0507.Active := True;
(*
   if ( Application.Title = '인사관리' ) or
      ( Application.Title = '교육연구부' ) then
   begin
      CDSetZIP.Active := False;    // 우편번호
      CDSetZIP.Active := True;
   end;

   if ( Application.Title = '인사관리' ) or
      ( Application.Title = '교육연구부' ) or
      ( Application.Title = '채용관리' ) then
   begin
      CDSet001.Active := False;    // 학교명
      CDSet001.Active := True;
   end;

   if ( Application.Title = '인사관리' ) or
      ( Application.Title = '교육연구부' ) or
      ( Application.Title = '채용관리' ) then
   begin
      CDSet023.Active := False;    // 전공학과
      CDSet023.Active := True;
   end;

   if ( Application.Title = '인사관리' ) or
      ( Application.Title = '교육연구부' ) then
   begin
      CDSetcom.Active := False;    // 위원회 공통코드아님
      CDSetcom.Active := True;
   end;

   if ( Application.Title = '교육관리' ) then
   begin
      //교육과정코드
      CDSet_edu.Active := False;
      CDSet_edu.Active := True;
   end;
*)
end;

end.


{//------------------------------------------------------------------------------
   CDSet003.Filter := 'CODEGUBN = ''003''';   // 근태구분

   CDSet_jobtype.Filter := 'CODEGUBN = ''005''';   // 직종

   CDSet006.Filter := 'CODEGUBN = ''006''';   // 채용분야

   CDSet007.Filter := 'CODEGUBN = ''007''';   // 직급

   CDSet008.Filter := 'CODEGUBN = ''008''';   // 직책

   CDSet009.Filter := 'CODEGUBN = ''009''';   // 직무

   CDSet010.Filter := 'CODEGUBN = ''010''';   // 발령구분

   CDSet011.Filter := 'CODEGUBN = ''011''';   // 부문소속

   CDSet012.Filter := 'CODEGUBN = ''012''';   // 가족관계

   CDSet013.Filter := 'CODEGUBN = ''013''';   // 군별

   CDSet014.Filter := 'CODEGUBN = ''014''';   // 병과주특기

   CDSet015.Filter := 'CODEGUBN = ''015''';   // 계급

   CDSet016.Filter := 'CODEGUBN = ''016''';   // 제대구분

   CDSet017.Filter := 'CODEGUBN = ''017''';   // 역종

   CDSet018.Filter := 'CODEGUBN = ''018''';   // 병역미필사유

   CDSet019.Filter := 'CODEGUBN = ''019''';   // 휴직사유

   CDSet021.Filter := 'CODEGUBN = ''021''';   // 학력구분

   CDSet022.Filter := 'CODEGUBN = ''022''';   // 학위구분

   CDSet024.Filter := 'CODEGUBN = ''024''';   // 자격면허

   CDSet025.Filter := 'CODEGUBN = ''025''';   // 외국어

   CDSet026.Filter := 'CODEGUBN = ''026''';   // 시험과목

   CDSet027.Filter := 'CODEGUBN = ''027''';   // 종교

   CDSet028.Filter := 'CODEGUBN = ''028''';   // 취미

   CDSet029.Filter := 'CODEGUBN = ''029''';   // 직업

   CDSet031.Filter := 'CODEGUBN = ''031''';   // 위원회직위

   CDSet032.Filter := 'CODEGUBN = ''032''';   // 수여기관

   CDSet033.Filter := 'CODEGUBN = ''033''';   // 징계명

   CDSet034.Filter := 'CODEGUBN = ''034''';   // 자격면허

   CDSet035.Filter := 'CODEGUBN = ''035''';   // 민방위동원인력용직종

   CDSet036.Filter := 'CODEGUBN = ''036''';   // 민방위부대편성

   CDSet037.Filter := 'CODEGUBN = ''037''';   // 교육구분

   CDSet038.Filter := 'CODEGUBN = ''038''';   // 연수종류

   CDSet039.Filter := 'CODEGUBN = ''039''';   // 경비부담

   CDSet040.Filter := 'CODEGUBN = ''040''';   // 원적

   CDSet041.Filter := 'CODEGUBN = ''041''';   // 파견지명

   CDSet042.Filter := 'CODEGUBN = ''042''';   // 보훈대상자등급

   CDSet043.Filter := 'CODEGUBN = ''043''';   // 장애대상자등급

   CDSet044.Filter := 'CODEGUBN = ''044''';   // 상훈

   CDSet045.Filter := 'CODEGUBN = ''045''';   // 장애유형

   CDSet047.Filter := 'CODEGUBN = ''047''';   // 국외여행목적

   CDSet048.Filter := 'CODEGUBN = ''048''';   // 과구분

   CDSet049.Filter := 'CODEGUBN = ''049''';   // 인턴배치과구분

   CDSet050.Filter := 'CODEGUBN = ''050''';   // 수련과목구분

   CDSet051.Filter := 'CODEGUBN = ''051''';   // 인력자원동원구분
-----------------------------------------------------------------------------//}
