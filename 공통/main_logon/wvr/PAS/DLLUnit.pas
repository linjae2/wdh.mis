unit DLLUnit;

interface

uses Forms, BDE, Windows, SysUtils;

  { Logon.dll 함수 Wrapping }
  function LoginWrite(const ModuleName: String; var LoginTime: String): Boolean;
  function LogoutWrite(const ModuleName, LoginTime: String): Boolean;

resourcestring
  rsLOGWRITE_ERROR = '%s 로그 기록에 실패하였습니다.';

implementation

uses uDM, comfunc;

function LoginWrite(const ModuleName: String; var LoginTime: String): Boolean;
type
  TLogIn = function(AppHwnd: THandle; DBHandle: hDBIDb; const UserID, AppName, UserIp, PCName: String;
    var LoginTime: String): Boolean; stdcall; //external '..\dll\Logon.dll';
var
  LogIn: TLogIn;
  dllHandle: THandle;
begin
  dllHandle := LoadLibrary(PChar(ExtractFilePath(Application.ExeName)+LOGONDLL));
  try
    if dllHandle = HINSTANCE_ERROR then
      raise Exception.Create( 'Cannot load ''logon.dll'' ' );

    @LogIn := GetProcAddress( dllHandle, 'LogIn' );
    if @LogIn <> nil then
      Result := Login(Application.Handle, DM.Database1.Handle, g_UserId, ModuleName, g_IpAddr,
                        g_ComputerName, LoginTime)
    else
      Result := False;
  finally
    FreeLibrary(dllHandle);
  end;
end;

function LogoutWrite(const ModuleName, LoginTime: String): Boolean;
type
  TLogOut = function(AppHwnd: THandle; DBHandle: hDBIDb; const UserID, AppName,
    LoginTime: String): Boolean; stdcall; //external '..\dll\Logon.dll';
var
  LogOut: TLogOut;
  dllHandle: THandle;
begin
  dllHandle := LoadLibrary(PChar(ExtractFilePath(Application.ExeName)+LOGONDLL));
  try
    if dllHandle = HINSTANCE_ERROR then
      raise Exception.Create('Cannot load ''logon.dll'' ');
    @LogOut := GetProcAddress(dllHandle, 'LogOut');
    if @LogOut <> nil then
      Result := Logout(Application.Handle, DM.Database1.Handle, g_userid, ModuleName, LoginTime)
    else
      Result := False;
  finally
    FreeLibrary(dllHandle);
  end;
end;

end.
