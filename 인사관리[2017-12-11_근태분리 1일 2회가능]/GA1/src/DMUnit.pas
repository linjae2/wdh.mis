unit DMUnit;

interface

uses
  SysUtils, Classes, DB, DBTables, Forms,Windows,IniFiles;

type
  TDM = class(TDataModule)
    Database1: TDatabase;
    Qry: TQuery;
    SEL: TQuery;
    IUD: TQuery;
    procedure DataModuleCreate(Sender: TObject);
    procedure QryAfterOpen(DataSet: TDataSet);
    procedure SELAfterOpen(DataSet: TDataSet);
  private
    { Private declarations }
     procedure Connect();
     procedure Disconnect();
  public
    { Public declarations }
  end;

var
  DM: TDM;

implementation

uses
    mUtils    ;
{$R *.dfm}
resourcestring
   rs_ERROR_CONNECTION = '다음에서 오류가 발생하여 접속이 실패하였습니다.'#13#13'[ %s ]';
   rs_ERROR_CAPTION = '오류';


procedure TDM.DataModuleCreate(Sender: TObject);
begin
    Connect();
end;

procedure TDM.QryAfterOpen(DataSet: TDataSet);
begin
        TQuery(DataSet).FetchAll;
end;

procedure TDM.Connect;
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
   with Database1 do
   begin
      try
         Close();
         Params.Clear();
         Params.LoadFromFile(ExtractFilePath(Application.ExeName) +'..\cfg\Connect.cfg');
         // Sybase에 로그인하는 모듈명
         Params.Values['APPLICATION NAME'] :=
            UpperCase(ChangeFileExt(ExtractFileName(Application.ExeName), ''));
         // Sybase에 로그인하는 IP(IP는 이전에 구해져 있어야 한다.)
//         Params.Values['HOST NAME'] := IPConvert(GetIPAddress);

         DatabaseName := Params.Values['DATABASE NAME'];

         Open();

         Qry.DatabaseName := DatabaseName;
         SEL.DatabaseName := DatabaseName;
         IUD.DatabaseName := DatabaseName;
      except
         on E: Exception do
         begin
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
procedure TDM.SELAfterOpen(DataSet: TDataSet);
begin
   TQuery(DataSet).FetchAll;
end;

end.
