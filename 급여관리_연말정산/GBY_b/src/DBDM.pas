unit DBDM;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   Db, DBClient, DBTables,  ADODB, IniFiles;

type
  TGDBM = class(TDataModule)
    Lockup_Query: TADOQuery;
    Lockup_QueryID: TStringField;
    Lockup_QueryNM: TStringField;
    Lockup_QuerySSN: TStringField;
    Lockup_QueryENG_NM: TStringField;
    Lockup_QueryHANMUN_NM: TStringField;
    Lockup_QueryJOBTYPE_CD: TStringField;
    Lockup_QueryJOBTYPE_NAME: TStringField;
    Lockup_QueryPOSRK_CD: TStringField;
    Lockup_QueryPOSRK_NAME: TStringField;
    Lockup_QueryDEPT_CD: TStringField;
    Lockup_QueryDEPT_NAME: TStringField;
    Lockup_QueryCOST_UNT_CD: TStringField;
    Lockup_QueryCOST_UNT_NAME: TStringField;
    Lockup_QueryZIPCODE: TStringField;
    Lockup_QueryZIPNAME: TStringField;
    ADOConnection1: TADOConnection;
    CDSet_Sysdate: TADOQuery;
    CDSet_SysdateSYS_DATE: TStringField;
    CDSet_SysdateSYS_Y: TStringField;
    CDSet_SysdateSYS_M: TStringField;
    CDSet_SysdateSYS_D: TStringField;
    DS_Sysdate: TDataSource;
    CDSet_Pw_Pla: TADOQuery;
    DS_Pw_Pla: TDataSource;
    CDSet012: TADOQuery;
    DataSource012: TDataSource;
    CDSet_Comm: TADOQuery;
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
    CDSet_CommLu_CostUntNm: TStringField;
    CDSet_CommLu_JikGub: TStringField;
    CDSet_CommLu_JikJong: TStringField;
    DS_Comm: TDataSource;
    CDSet005: TADOQuery;
    CDSet007: TADOQuery;
    DataSource005: TDataSource;
    DataSource007: TDataSource;
    CDSet098: TADOQuery;
    DataSource098: TDataSource;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GDBM: TGDBM;

  {사용자ID와 password를 받기위한 전역변수}
  s_UserId, s_PassWord,s_SysDate,S_Dept_cd,S_Dept_Nm,pub_ErrMsg : String;
  s_PassWrdInsa, s_UserDept, s_Power_Cls, s_UserNm : String;
  s_ZipName,s_ZipCode : String;


implementation

{$R *.dfm}

uses mutils;

procedure TGDBM.DataModuleCreate(Sender: TObject);
begin
      Try
          ADOConnection1.Connected := False;
          ADOConnection1.ConnectionString := '';
          ADOConnection1.ConnectionString := OleProvider_Returnn_Value;
          ADOConnection1.DefaultDatabase := DataBaseString_Returnn_Value;
          ADOConnection1.LoginPrompt := False;
          ADOConnection1.Connected := True;
      Except
          on E: Exception  do begin
               pub_ErrMsg := E.Message;
               ShowMessage('데이타 베이스 접속 에러...' + #13+#13 + '프로그램 관리자에게 연락하시기 바랍니다.');
               Application.Terminate;
          end;
      end;

end;

end.
