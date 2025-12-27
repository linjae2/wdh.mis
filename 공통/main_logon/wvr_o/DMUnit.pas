unit DMUnit;

interface

uses
  SysUtils, Classes, DB, ADODB,Messages,Dialogs, Forms,Windows;

type
  TDM = class(TDataModule)
    ADOConnection1: TADOConnection;
    ADOQuery1: TADOQuery;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DM: TDM;
const
   MIS_DATABASE = 'Provider=Sybase.ASEOLEDBProvider.2;Password=mis123;User ID=mis;Persist Security Info=True;Server Name=172.16.90.236;Server Port Address=3000';
                 //Provider=Sybase.ASEOLEDBProvider.2;Password=mis123;User ID=mis;Persist Security Info=True;Server Name=172.16.90.236;Server Port Address=3000

implementation

{$R *.dfm}

procedure TDM.DataModuleCreate(Sender: TObject);
begin
  EXIT;
   try
      ADOConnection1.Connected := False;
      //ADOConnection1.ConnectionString := '';
      ADOConnection1.DefaultDatabase := 'mis';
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
