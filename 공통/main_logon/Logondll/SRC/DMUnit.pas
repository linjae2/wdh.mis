unit DMUnit;

interface

uses
  SysUtils, Classes, Forms, Windows, Dialogs, DB, ADODB;

type
  TDM = class(TDataModule)
    ADOQuery1: TADOQuery;
    ADOConnection1: TADOConnection;
    procedure DataModuleCreate(Sender: TObject);
  private
  public
  end;

var
  DM: TDM;

const
   //MIS_DATABASE = 'Provider=Sybase.ASEOLEDBProvider.2;Password=jmis123;User ID=jmis;Persist Security Info=True;Server Name=172.16.90.236;Server Port Address=3000';
   MIS_DATABASE = 'Provider=Sybase.ASEOLEDBProvider.2;Password=jmis123;User ID=jmis;Persist Security Info=True;Server Name=192.168.2.168;Server Port Address=3000';


implementation

{$R *.dfm}

procedure TDM.DataModuleCreate(Sender: TObject);
begin
   try
      ADOConnection1.Connected := False;
      //ADOConnection1.ConnectionString := '';
      ADOConnection1.DefaultDatabase := 'jmis';
      ADOConnection1.ConnectionString := MIS_DATABASE;
      ADOConnection1.LoginPrompt := False;
      ADOConnection1.Connected := True;
   except
      on E: Exception do begin
         ShowMessage('데이타 베이스 접속 에러...' + #13 + #13 + '프로그램 관리자에게 연락하시기 바랍니다.');
         Application.Terminate;
      end;
   end;
end;

end.

