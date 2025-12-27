unit uDM;

interface

uses
  SysUtils, Classes, DB, DBTables
, Windows, WinSock;

type
  TDM = class(TDataModule)
    sybdb: TDatabase;
    syb: TQuery;
    oradb: TDatabase;
    ora: TQuery;
  private
    { Private declarations }
    FDatabaseName: String;

  public
    { Public declarations }
    function Connect(): Boolean;
    property DatabaseName: String Read FDatabaseName Write FDatabaseName;
  end;

var
  DM: TDM;

implementation

uses Forms, mUtils, IniFiles;

{$R *.dfm}

const
  paramfile = '..\cfg\Connect.cfg';

function GetIPAddress: string;
var
  HostName: PChar;
  pHostEnt_: PHostEnt;
  wVersionRequested: WORD;
  wsaData: TWSADATA;
  szAddr: string;
begin
  Result := '';
  wVersionRequested := MAKEWORD( 1, 1 );
  HostName := nil;
  if WSAStartup( wVersionRequested, wsaData ) <> 0 then exit;
  // HostName을 얻어오기위해 반드시 수행해야함.
  try
    HostName := AllocMem(255);
    if Winsock.gethostname( Hostname, 255 ) <> 0 then exit;
    pHostEnt_ := Winsock.gethostbyname( HostName );
    if pHostEnt_ = nil then exit;
    szAddr := IntToStr( Ord( ( pHostEnt_^.h_addr_list^ )^ ) ) + '.';
    szAddr := szAddr + IntToStr( Ord( ( pHostEnt_^.h_addr_list^ + 1 )^ ) ) + '.';
    szAddr := szAddr + IntToStr( Ord( ( pHostEnt_^.h_addr_list^ + 2 )^ ) ) + '.';
    szAddr := szAddr + IntToStr( Ord( ( pHostEnt_^.h_addr_list^ + 3 )^ ) );
    Result := szAddr;
  finally
    if HostName <> nil then FreeMem( HostName );
  end;
end;

function GetDataBaseName(): String;
const
  query = 'SELECT @@SERVERNAME';    //DEV or SNUDH
begin
  Result := '';
  if DM.syb.Active then DM.syb.Close();
  DM.syb.SQL.Text := query;
  DM.syb.Open;
  Result := DM.syb.Fields[0].AsString;
  if DM.syb.Active then DM.syb.Close();
end;

{ TDM }

function TDM.Connect: Boolean;
  function IPConvert(const g_IpAddr: string): string;
  begin
    if Trim(g_IpAddr) = '' then
      raise Exception.Create('IP ADDRESS가 지정되지 않았습니다.');

    Result := g_IpAddr;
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
const
  query = 'SELECT @@SERVERNAME';
var
  parampath: String;
  SIniFile: TIniFile;
  SDataBaseName: string;

begin
  Result := False;
  servername := '';
  if sybdb.Connected then sybdb.Close();
  parampath := ExtractFilePath(Application.ExeName) + paramfile;   //cfg
  if (FileExists(parampath)) then begin
    sybdb.Params.Clear();
    sybdb.Params.LoadFromFile(parampath);

    // Sybase에 로그인하는 모듈명
    sybdb.Params.Values['APPLICATION NAME'] := UpperCase(ChangeFileExt(ExtractFileName(Application.ExeName), ''));

    // Sybase에 로그인하는 IP(IP는 이전에 구해져 있어야 한다.)
    sybdb.Params.Values['HOST NAME'] := IPConvert(GetIPAddress);
    sybdb.DatabaseName := sybdb.Params.Values['DATABASE NAME'];
    sybdb.Open();
    syb.DatabaseName := sybdb.DatabaseName;
    Result := True;
  end;
  servername := GetDataBaseName();

  //2017.10.18 -start test로 붙일때
   SIniFile := TIniFile.Create ('..\cfg\SNUDH.INI');
   with SIniFile do
   begin
   SDataBaseName := ReadString('CONNECT', 'DATABASE', 'jmis');
   SDataBaseName := LowerCase(SDataBaseName);
   end;
  if  (GetUserIP ='192.168.2.204') and (SDataBaseName ='jmis1') then    servername :='DEV';
  //2017.10.18 -end test로 붙일때




  SetEnvironmentVariable('NLS_LANG', 'KOREAN_KOREA.KO16MSWIN949');
  if (servername = 'SNUDH') then begin
    parampath := ExtractFilePath(Application.ExeName) + '..\cfg\Ora_Connect.cfg';
  end
  else begin
    parampath := ExtractFilePath(Application.ExeName) + '..\cfg\Ora_Connect_Dev.cfg';
  end;

  if (FileExists(parampath)) then begin
    oradb.Params.Clear();
    oradb.Params.LoadFromFile(parampath);

    oradb.DatabaseName := oradb.Params.Values['DATABASE NAME'];
    //if Not oradb.Connected then oradb.Open;
    ora.DatabaseName   := oradb.DatabaseName;
  end;
end;

end.

