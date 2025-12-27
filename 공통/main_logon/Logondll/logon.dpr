library logon;

{ Important note about DLL memory management: ShareMem must be the
  first unit in your library's USES clause AND your project's (select
  View-Project Source) USES clause if your DLL exports any procedures or
  functions that pass strings as parameters or function results. This
  applies to all strings passed to and from your DLL--even those that
  are nested in records and classes. ShareMem is the interface unit to
  the DELPHIMM.DLL shared memory manager, which must be deployed along
  with your DLL. To avoid using DELPHIMM.DLL, pass string information
  using PChar or ShortString parameters. }

uses
  ShareMem,
  Windows,
  Forms,
  SysUtils,
  Classes,
  DBTables,
  BDE,
  ulogon in 'SRC\ulogon.pas' {fLogon},
  ComFunc in 'PAS\comfunc.pas',
  check in 'PAS\check.pas',
  NetworkComfunc in 'PAS\NetworkComfunc.pas',
  chkureqt in 'SRC\chkureqt.pas' {CHKFREQT},
  DMUnit in 'SRC\DMUnit.pas' {DM: TDataModule},
  lgn_dta_m01_c in 'PAS\lgn_dta_m01_c.pas',
  UserInfo in 'PAS\UserInfo.pas',
  GB1112T in 'SRC\GB1112T.pas' {GB1112S};

var
  DLLApp: TApplication;
  DLLScreen: TScreen;
  g_DBHandle: hDBIDb;

procedure logindllinitialize(AApp: TApplication; ADBHandle: hDBIDb); stdcall;
begin
     DLLApp := Application;
     Application := AApp;

     g_DataBase:= TDataBase.Create(Application);
     g_DataBase.DatabaseName := 'jmis';
     g_DBHandle := ADBHandle;
     g_DataBase.Handle := g_DBHandle;
end;

{
function getUserInfo: TUserInfo; stdcall;
begin
     if not Assigned(DLLApp) then begin
        Result := nil;
        Exit;
     end;
  
     if not Assigned(g_UserInfo) then g_UserInfo := TUserInfo.Create;
        Result := g_UserInfo;
end;
}

procedure MyDllProc(const Reason: Integer);
begin
     if Reason = DLL_PROCESS_DETACH then begin
        if Assigned(DLLApp) then
           Application := DLLApp;
        if Assigned(DLLScreen) then
           Screen := DLLScreen;
     end;
end;

exports
       LogIn,
       LogOut,
       Check_User_Pass,
       Check_User,
       Check_User_Exec,
       logindllinitialize;
//       getUserInfo;

begin
     DLLApp    := nil;
     DLLScreen := nil;
     
//     g_UserInfo:= nil;

     DLLProc   := @MyDllProc;
end.
