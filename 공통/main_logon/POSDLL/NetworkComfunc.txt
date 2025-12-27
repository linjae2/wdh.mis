unit NetworkComfunc;

interface

uses WinSock, Registry, Windows, SysUtils, Dialogs;

type
  PWKSTA_INFO_101 = ^WKSTA_INFO_101;
  WKSTA_INFO_101 = record
    wki101_platform_id: DWORD;
    wki101_computername: LPWSTR;
    wki101_langroup: LPWSTR;
    wki101_ver_major: DWORD;
    wki101_ver_minor: DWORD;
    wki101_lanroot: LPWSTR;
  end;

  // defines a Workstation Level 102 structure
  PWKSTA_INFO_102 = ^WKSTA_INFO_102;
  WKSTA_INFO_102 = record
    wki102_platform_id: DWORD;
    wki102_computername: LPWSTR;
    wki102_langroup: LPWSTR;
    wki102_ver_major: DWORD;
    wki102_ver_minor: DWORD;
    wki102_lanroot: LPWSTR;
    wki102_logged_on_users: DWORD;
  end;

const
  NERR_SUCCESS = 0;

function GetIPAddress: string;
function GetWorkGroupAndComputerName( var WorkGroup: string; var ComputerName: string ): Boolean;
function GetIPAddress_Part( var Ip1, Ip2, Ip3, Ip4: string ): Boolean;

{
function NetWkstaGetInfo( Server: PChar; Level: DWORD; BufPtr: Pointer ): LongInt;
stdcall; external 'netapi32.dll' name 'NetWkstaGetInfo';
function NetApiBufferFree(Buffer:Pointer):LongInt;
stdcall; external 'netapi32.dll' name 'NetApiBufferFree';
}

implementation

uses ShellAPI;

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
    HostName := AllocMem( 255 );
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

function GetWorkGroupAndComputerName( var WorkGroup: string; var ComputerName: string ): Boolean;
const
  DWLEVEL = 102;
type
  TNetWkstaGetInfo = function(Server: PChar; Level: DWORD; BufPtr: Pointer ): LongInt; stdcall;
  TNetApiBufferFree = function(Buffer:Pointer):LongInt; stdcall;
var
  AppRegistry: TRegistry;
  Info: PWKSTA_INFO_102;
  DLLHandle: THandle;
  NetWkstaGetInfo: TNetWkstaGetInfo;
  NetApiBufferFree: TNetApiBufferFree;
begin
  Result := False;

  // NT 버전 OS
  if (GetVersion and $80000000) = 0 then begin
    ComputerName := '';
    WorkGroup := '';
    
    DLLHandle := LoadLibrary('netapi32.dll');
    try
      if DLLHandle <= HINSTANCE_ERROR then Exit;
      @NetWkstaGetInfo := GetProcAddress(DLLHandle, 'NetWkstaGetInfo');
      if @NetWkstaGetInfo = nil then Exit;
      @NetApiBufferFree := GetProcAddress(DLLHandle, 'NetApiBufferFree');
      if @NetApiBufferFree = nil then Exit;
      
      if NetWkstaGetInfo(nil, DWLEVEL, @Info) = NERR_SUCCESS then begin
        try
          ComputerName := String(WideString(Info^.wki102_computername));
          WorkGroup := String(WideString(Info^.wki102_langroup));
          
          Result := True;
        finally
          NetApiBufferFree(Info);
        end;
      end;      
    finally
      FreeLibrary(DLLHandle);
    end;
  end
  else begin
    AppRegistry := TRegistry.Create;
    try
      AppRegistry.RootKey := HKEY_LOCAL_MACHINE;
      if (AppRegistry.OpenKey('\System\CurrentControlSet\Services\VxD\VNETSUP',False)) then
      begin
        WorkGroup := AppRegistry.ReadString('Workgroup');
        ComputerName := AppRegistry.ReadString('ComputerName');
        Result := True;
      end
      else begin
        WorkGroup := '';
        ComputerName := '';
        Result := False;
      end;
    finally
      AppRegistry.Free;
    end;
  end;
end;

function GetIPAddress_Part( var Ip1, Ip2, Ip3, Ip4: string ): Boolean;
var
  HostName: PChar;
  pHostEnt_: PHostEnt;
  wVersionRequested: WORD;
  wsaData: TWSADATA;
  szAddr: string;
begin
  Result := False;
  wVersionRequested := MAKEWORD( 1, 1 );
  HostName := nil;
  if WSAStartup( wVersionRequested, wsaData ) <> 0 then exit;
  // HostName을 얻어오기위해 반드시 수행해야함.
  try
    HostName := AllocMem( 255 );
    if Winsock.gethostname( Hostname, 255 ) <> 0 then exit;
    pHostEnt_ := Winsock.gethostbyname( HostName );
    if pHostEnt_ = nil then exit;
    Ip1 := IntToStr( Ord( ( pHostEnt_^.h_addr_list^ )^ ) );
    Ip2 := IntToStr( Ord( ( pHostEnt_^.h_addr_list^ + 1 )^ ) );
    Ip3 := IntToStr( Ord( ( pHostEnt_^.h_addr_list^ + 2 )^ ) );
    Ip4 := IntToStr( Ord( ( pHostEnt_^.h_addr_list^ + 3 )^ ) );
    Result := True;
  finally
    if HostName <> nil then FreeMem( HostName );
  end;
end;

end.

 