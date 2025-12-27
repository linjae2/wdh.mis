unit DMUnit;

interface

uses
  SysUtils, Classes, Forms, Windows,  ADODB, DB;

type
  TDM = class(TDataModule)
    ADOQuery1: TADOQuery;
    ADOConnection1: TADOConnection;
    procedure DataModuleCreate(Sender: TObject);
    procedure Database1AfterConnect(Sender: TObject);
  private
  public
    procedure Connect();
    procedure Disconnect();
  end;

var
  DM: TDM;

const
  //CONNECT_FILE = '..\cfg\Connect1.cfg';
  //CONNECT_FILE = '..\cfg\Connect.cfg';
  //CONNECT_FILE = 'Provider=Sybase.ASEOLEDBProvider.2;Password=mis123;User ID=mis;Persist Security Info=True;HA Server Name=172.16.90.236;HA Server Port Address=3000';

  MIS_DATABASE = 'Provider=Sybase.ASEOLEDBProvider.2;Password=mis123;User ID=mis;Persist Security Info=True;Server Name=172.16.90.236;Server Port Address=3000';

implementation

uses Dialogs{$IFDEF DEV}, MainUnit{$ENDIF};

{$R *.dfm}

resourcestring
  rs_ERROR_CONNECTION = '다음에서 오류가 발생하여 접속이 실패하였습니다.'#13#13'[ %s ]';
  rs_ERROR_CAPTION = '오류';

procedure TDM.DataModuleCreate(Sender: TObject);
begin
  Connect();
end;

procedure TDM.Connect;
begin
   try
      ADOConnection1.Connected := False;
      ADOConnection1.ConnectionString := '';
      ADOConnection1.DefaultDatabase := 'mis';
      ADOConnection1.ConnectionString := MIS_DATABASE;
      ADOConnection1.LoginPrompt := False;
      ADOConnection1.Connected := True;
      showmessage('ok');
   except
      on E: Exception do begin
         ShowMessage('데이타 베이스 접속 에러...' + #13 + #13 + '프로그램 관리자에게 연락하시기 바랍니다.');
         Application.Terminate;
      end;
   end;
end;

procedure TDM.Disconnect;
begin
  ADOConnection1.Close();
end;

procedure TDM.Database1AfterConnect(Sender: TObject);
begin
//  {$IFDEF DEV}
//    if AnsiUpperCase(Database1.Params.Values['SERVER NAME']) = 'MIS' then
//      MainForm.Label13.Caption := TEST_SERVERNAME
//    else
//      MainForm.Label13.Caption := REAL_SERVERNAME;
//  {$ENDIF}
end;

end.

