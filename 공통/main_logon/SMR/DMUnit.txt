unit DMUnit;

interface

uses
  SysUtils, Classes, Forms, Windows, DB, DBTables;

type
  TDM = class(TDataModule)
    Query1: TQuery;
    Database1: TDatabase;
    procedure DataModuleCreate(Sender: TObject);
    procedure Database1BeforeDisconnect(Sender: TObject);
  private
  public
    procedure Connect();
    procedure Disconnect();
  end;

var
  DM: TDM;

implementation

uses Dialogs, ComFunc;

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
  with Database1 do begin
    try
      Close();
      Params.Clear();
      Params.LoadFromFile('..\cfg\Connect.cfg');
      DatabaseName := Params.Values['DATABASE NAME'];

      Open();

      Query1.DatabaseName := DatabaseName;
    except
      on E: Exception do begin
        Application.MessageBox(PChar(Format(rs_ERROR_CONNECTION, [E.Message])),
          PChar(rs_ERROR_CAPTION), MB_OK + MB_ICONERROR);
      end;
    end;
  end;
end;

procedure TDM.Disconnect;
begin
  Database1.Close();
end;

procedure TDM.Database1BeforeDisconnect(Sender: TObject);
begin
  LogOut(Application.Handle, Database1.Handle, g_userid,
            ExtractFileName(Application.ExeName), g_LoginTime);
end;

end.
