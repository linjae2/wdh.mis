unit DMUnit;

interface

uses
  SysUtils, Classes, Forms, Windows, DB, DBTables, ADODB;

type
  TDM = class(TDataModule)
    Query1: TQuery;
    Database1: TDatabase;
    procedure DataModuleCreate(Sender: TObject);
    procedure DataModuleDestroy(Sender: TObject);
  private
  protected
  public
    procedure Connect();
    procedure Disconnect();
  end;

var
  DM: TDM;

implementation

uses Dialogs{$IFDEF DEV}, MainUnit{$ENDIF}, ComFunc;

{$R *.dfm}

resourcestring
  rs_ERROR_CONNECTION = '다음에서 오류가 발생하여 접속이 실패하였습니다.'#13#13'[ %s ]';
  rs_ERROR_CAPTION = '오류';

procedure TDM.DataModuleCreate(Sender: TObject);
begin
  Connect();
end;

procedure TDM.Connect;

  // IP에서 첫번째 자리를 삭제한다. ex) 172.16.95.70 -> 16.95.70
  function IPConvert(const IPAddress: string): string;
  begin
    if Trim(IPAddress) = '' then
      raise Exception.Create('IP ADDRESS가 지정되지 않았습니다.');

    Result := IPAddress;
    while Length(Result) > 0 do
    begin
      if Result[1] = '.' then
      begin
        Delete(Result, 1, 1);
        Break;
      end
      else
        Delete(Result, 1, 1);
    end;
    
    if Trim(Result) = '' then
      raise Exception.Create('IP ADDRESS가 정상적이지 않습니다.');
  end;

begin
  with Database1 do begin
    try
      Close();
      Params.Clear();
      Params.LoadFromFile(ExtractFilePath(Application.ExeName)+CONFIG_FILENAME);
      // Sybase에 로그인하는 Application명
      Params.Values['APPLICATION NAME'] :=
         UpperCase(ChangeFileExt(ExtractFileName(Application.ExeName), ''));
      // Sybase에 로그인하는 IP(IP는 이전에 구해져 있어야 한다.)
      Params.Values['HOST NAME'] := IPConvert( g_IpAddr );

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
  Database1.Params.Clear();
end;

procedure TDM.DataModuleDestroy(Sender: TObject);
begin
  Disconnect();
end;

end.

