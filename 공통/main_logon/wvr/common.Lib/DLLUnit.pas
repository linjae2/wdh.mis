unit DLLUnit;

interface

uses Forms, BDE;

  { Logon.dll 함수 Wrapping }
//  function LoginWrite(const ModuleName: String; var LoginTime: String): Boolean;
//  function LogoutWrite(const ModuleName, LoginTime: String): Boolean;

  { Logon.dll 함수 선언 }
  function Check_User(AppHwnd: THandle; var Conect_String: string;  var UserId: string; var UserName: string;
    var Password: string; var Grade: string;
    var Hosptype: string; var Groupw: string;
    var Groupb: string; var Secret: string;
    var Pwupdtt: string; var workdept): Boolean; stdcall; external '..\dll\Logon.dll';

  function Check_User_Pass(AppHwnd: THandle; var Conect_String: string ; var UserId: string;
    var UserName: string; var Password: string; var Grade: string; var Hosptype: string;
    var Groupw: string; var Groupb: string; var Secret: string;
    var Pwupdtt: string; var workdept): Boolean; stdcall; external '..\dll\Logon.dll';

  function LogIn(AppHwnd: THandle; var Conect_String: string;  const UserID, AppName, UserIp, PCName: String;
    var LoginTime: String): Boolean; stdcall; external '..\dll\Logon.dll';

  function LogOut(AppHwnd: THandle; var Conect_String: string ; const UserID, AppName,
    LoginTime: String): Boolean; stdcall; external '..\dll\Logon.dll';
      
  {
  function Check_User(AppHwnd: THandle; DBHandle: HDBIDb; var UserId: string; var UserName: string;
    var Password: string; var Grade: string;
    var Hosptype: string; var Groupw: string;
    var Groupb: string; var Secret: string;
    var Pwupdtt: string; var workdept): Boolean; stdcall; external '..\dll\Logon.dll';
  function Check_User_Pass(AppHwnd: THandle; DBHandle: HDBIDb; var UserId: string;
    var UserName: string; var Password: string; var Grade: string; var Hosptype: string;
    var Groupw: string; var Groupb: string; var Secret: string;
    var Pwupdtt: string; var workdept): Boolean; stdcall; external '..\dll\Logon.dll';

  function LogIn(AppHwnd: THandle; DBHandle: hDBIDb; const UserID, AppName, UserIp, PCName: String;
    var LoginTime: String): Boolean; stdcall; external '..\dll\Logon.dll';
  function LogOut(AppHwnd: THandle; DBHandle: hDBIDb; const UserID, AppName,
    LoginTime: String): Boolean; stdcall; external '..\dll\Logon.dll';
  }
implementation

uses UDm, UResources;
{
function LoginWrite(const ModuleName: String; var LoginTime: String): Boolean;
begin
  Result := Login(Application.Handle, DM.ADOConnection1.Handle, g_UserId, ModuleName, g_IpAddr,
                    g_ComputerName, LoginTime);
end;

function LogoutWrite(const ModuleName, LoginTime: String): Boolean;
begin
  Result := Logout(Application.Handle, DM.ADOConnection1.Handle, g_userid, ModuleName, LoginTime);
end;
}
end.
