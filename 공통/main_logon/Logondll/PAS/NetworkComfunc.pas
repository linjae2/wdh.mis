unit NetworkComfunc;

interface

uses WinSock , Registry , Windows , SysUtils ;

function GetIPAddress: String;
function GetIPAddress_Part(Ip1,Ip2,Ip3,Ip4:string): Boolean;
function GetWorkGroupAndComputerName(var WorkGroup : string; var ComputerName: String): Boolean;

implementation

function GetIPAddress: String;
var
  HostName : PChar;
  pHostEnt_ : PHostEnt;
  wVersionRequested : WORD;
  wsaData : TWSADATA;
  szAddr : String;
begin
  Result := '';
  wVersionRequested := MAKEWORD(1, 1);
  HostName := NIL;
  if WSAStartup(wVersionRequested, wsaData) <> 0 then exit;
  // HostName을 얻어오기위해 반드시 수행해야함.
  try
     HostName := AllocMem(255);
     if Winsock.gethostname(Hostname, 255) <> 0 then exit;
     pHostEnt_  := Winsock.gethostbyname(HostName);
     if pHostEnt_ = Nil then exit;
     szAddr := IntToStr(Ord((pHostEnt_^.h_addr_list^)^)) + '.';
     szAddr := szAddr + IntToStr(Ord((pHostEnt_^.h_addr_list^ +1)^)) + '.';
     szAddr := szAddr + IntToStr(Ord((pHostEnt_^.h_addr_list^ +2)^)) + '.';
     szAddr := szAddr + IntToStr(Ord((pHostEnt_^.h_addr_list^ +3)^));
     Result := szAddr;
  finally   
     if HostName <> NIL then FreeMem(HostName);
  end;
end;

function GetIPAddress_Part(Ip1,Ip2,Ip3,Ip4:string): Boolean;
var
  HostName : PChar;
  pHostEnt_ : PHostEnt;
  wVersionRequested : WORD;
  wsaData : TWSADATA;
  szAddr : String;
begin
  Result := False;
  wVersionRequested := MAKEWORD(1, 1);
  HostName := NIL;
  if WSAStartup(wVersionRequested, wsaData) <> 0 then exit;
  // HostName을 얻어오기위해 반드시 수행해야함.
  try
     HostName := AllocMem(255);
     if Winsock.gethostname(Hostname, 255) <> 0 then exit;
     pHostEnt_  := Winsock.gethostbyname(HostName);
     if pHostEnt_ = Nil then exit;
     Ip1 := IntToStr(Ord((pHostEnt_^.h_addr_list^)^));
     Ip2 := IntToStr(Ord((pHostEnt_^.h_addr_list^ +1)^));
     Ip3 := IntToStr(Ord((pHostEnt_^.h_addr_list^ +2)^));
     Ip4 := IntToStr(Ord((pHostEnt_^.h_addr_list^ +3)^));
     Result := True;
  finally
     if HostName <> NIL then FreeMem(HostName);
  end;
end;

function GetWorkGroupAndComputerName(var WorkGroup : string; var ComputerName: String): Boolean;
var AppRegistry: TRegistry;
begin
   AppRegistry := TRegistry.Create;
   AppRegistry.RootKey := HKEY_LOCAL_MACHINE;
   if (AppRegistry.OpenKey('\System\CurrentControlSet\Services\VxD\VNETSUP',False)) then
   begin
      WorkGroup := AppRegistry.ReadString('Workgroup');
      ComputerName := AppRegistry.ReadString('ComputerName');
      Result := True;
   end
   else
   begin
      WorkGroup := '';
      ComputerName := '';
      Result := False;
   end;
end;

end.
 