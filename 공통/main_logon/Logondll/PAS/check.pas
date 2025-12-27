unit check;

interface
uses
  SysUtils, Messages, Classes, Dialogs, Forms, DBTables, BDE; //, UserInfo;

  (*
type
  TUserInfo = class(IUserInfo)
    private
      { private declarations }
      FUserId, FPassWord, FUserName: String;

    public
      { public declarations }
      constructor Create; override;

      function getUserId: String; override;
      procedure setUserId(const Value: String); override;
      function getPassWord: String; override;
      procedure setPassWord(const Value: String); override;
      function UserCheck: Boolean; override;
      function getUserName: String; override;
      procedure setUserName(const Value: String); override;
  end;
*)

procedure Check_Jinlyo_Reqt(AppHwnd: THandle; var Conect_String: string; {p: Pointer} in_hosptype: string); stdcall;
{
function LogIn(AppHwnd: THandle; DBHandle: hDBIDb; const UserID, AppName, UserIp, PCName: String;
  var LoginTime: String): Boolean; stdcall;

function LogOut(AppHwnd: THandle; DBHandle: hDBIDb; const UserID, AppName,
  LoginTime: String): Boolean; stdcall;
}

function LogIn(AppHwnd: THandle; var Conect_String: string; const UserID, AppName, UserIp, PCName: string;
   var LoginTime: string): Boolean; stdcall;

function LogOut(AppHwnd: THandle; var Conect_String: string; const UserID, AppName,
   LoginTime: string): Boolean; stdcall;


function Check_User_Pass(AppHwnd: THandle; var Conect_String: String;
                         var UserId: string;
                         var UserName: string;
                         var Password: string;
                         var Grade: string;
                         var Hosptype: string;
                         var Groupw: string;
                         var Groupb: string;
                         var Secret: string;
                         var Pwupdtt: string;
                         var Workdept: string): Boolean; stdcall;

function Check_User(AppHwnd: THandle; var Conect_String: string;
                    var UserId: string;
                    var UserName: string;
                    var Password: string;
                    var Grade: string;
                    var Hosptype: string;
                    var Groupw: string;
                    var Groupb: string;
                    var Secret: string;
                    var Pwupdtt: string;
                    var Workdept: string): Boolean; stdcall;

function Check_User_Exec(AppHwnd: THandle; var Conect_String: string;
                         UserId: string;
                         var ExecName: Variant;
                         var ExecDesc: Variant): Boolean; stdcall;                    

var
//  g_UserInfo: TUserInfo;
  g_DataBase: TDataBase;

implementation

uses ulogon, chkureqt, Comfunc, lgn_dta_m01_c, DMUnit;

{ TUserInfo }

//constructor TUserInfo.Create;
//begin
//     inherited;
//
//end;
{
function TUserInfo.getPassWord: String;
begin
     Result := FPassWord;
end;

function TUserInfo.getUserId: String;
begin
     Result := FUserId;
end;

function TUserInfo.getUserName: String;
begin
     Result := FUserName;
end;

procedure TUserInfo.setPassWord(const Value: String);
begin
     inherited;
     
     FPassWord := Value;
end;

procedure TUserInfo.setUserId(const Value: String);
begin
     inherited;
     
     if Value = '' then begin
        FUserID := Value;
     end
     
     else if (Value <> '') and (FUserID <> Value) then begin
          FUserId := Value;
          f_cousermt_s01(self);
     end;
end;

procedure TUserInfo.setUserName(const Value: String);
begin
     inherited;
     FUserName := Value;
end;
}

function Check_User_Pass(AppHwnd: THandle; var Conect_String: String;
                         var UserId: string;
                         var UserName: string;
                         var Password: string;
                         var Grade: string;
                         var Hosptype: string;
                         var Groupw: string;
                         var Groupb: string;
                         var Secret: string;
                         var Pwupdtt: string;
                         var Workdept: string): Boolean;
var
   v_ID: Variant;
   v_HNAME: Variant;
   v_PASSWORD: Variant;
   v_GRADE: Variant;
   v_HOSPTYPE: Variant;
   v_GROUPW: Variant;
   v_GROUPB: Variant;
   v_SECRET: Variant;
   v_PWUPDTT: Variant;
   v_WORKDEPT: Variant;
begin
     Result := False;

     Application.Handle := AppHwnd;

     DM := TDM.Create(Application);
     DM.ADOConnection1.Close;
     DM.ADOConnection1.ConnectionString := Conect_String;
     DM.ADOConnection1.LoginPrompt := False;
     DM.ADOConnection1.Connected := True;
     // DM.Database := TDatabase(p^);
     if not DM.ADOConnection1.Connected then
        Exit;


     try
        res := LGN_DTA_COUSERMT_QRY01(UserId,
                                      v_ID,
                                      v_HNAME,
                                      v_PASSWORD,
                                      v_HOSPTYPE,
                                      v_GROUPW,
                                      v_GROUPB,
                                      v_GRADE,
                                      v_SECRET,
                                      v_PWUPDTT,
                                      v_WORKDEPT);
        if IsError then begin
           Result := False;
           Exit;
        end;


        if res = 0 then begin
           exit;
        end;

        if v_PASSWORD[0] = Password then begin
           UserName := v_HNAME[0];
           Hosptype := v_HOSPTYPE[0];
           Groupw := v_GROUPW[0];
           Groupb := v_GROUPB[0];
           Grade := v_GRADE[0];
           Secret := v_SECRET[0];
           Pwupdtt := v_PWUPDTT[0];
           Workdept := v_WORKDEPT[0];
           Result := True;
        end;
     finally
            FreeAndNil(DM);
     end;
end;

{
function TUserInfo.UserCheck: Boolean;
var
   fLogon: TfLogon;
begin
     Result := False;

     fLogon := TfLogon.Create(Application);
     fLogon.ShowModal;
     if fLogon.IsVerifiedUser then begin
        Result := True;
     end;
end;
}

function Check_User(AppHwnd: THandle; var Conect_String: string;
                    var UserId: string;
                    var UserName: string;
                    var Password: string;
                    var Grade: string;
                    var Hosptype: string;
                    var Groupw: string;
                    var Groupb: string;
                    var Secret: string;
                    var Pwupdtt: string;
                    var Workdept: string): Boolean; stdcall;
var
   fLogon: TfLogon;
begin
     Application.Handle := AppHwnd;

     fLogon := TfLogon.Create(Application);
     try
        DM := TDM.Create(Application);
        DM.ADOConnection1.Close;
        DM.ADOConnection1.ConnectionString :=
           //'Provider=Sybase.ASEOLEDBProvider.2;Password=jmis123;User ID=jmis;Persist Security Info=True;Server Name=172.16.90.236;Server Port Address=3000';
           'Provider=Sybase.ASEOLEDBProvider.2;Password=jmis123;User ID=jmis;Persist Security Info=True;Server Name=192.168.2.168;Server Port Address=3000';
        DM.ADOConnection1.DefaultDatabase := 'jmis';
        DM.ADOConnection1.LoginPrompt := False;

      try
         DM.ADOConnection1.Connected := True;
      except 
            Showmessage(DM.ADOConnection1.ConnectionString);
         end;
         // DM.Database := TDatabase(p^);
         if not DM.ADOConnection1.Connected then
            Exit;

         fLogon.ShowModal;
         if fLogon.IsVerifiedUser then
         begin
            Userid   := fLogon.Userid;
            UserName := fLogon.Name;
            Password := fLogon.PASSWORD;
            Grade    := fLogon.GRADE;
            Hosptype := fLogon.HOSPTYPE;
            Groupw   := fLogon.GROUPW;
            Groupb   := fLogon.GROUPB;
            Secret   := fLogon.SECRET;
            Pwupdtt  := fLogon.PWUPDTT;
            Workdept := fLogon.WORKDEPT;
            Result   := True;
            {
            dce_close_env;
            }
         end;
      finally
         {
         dce_close_env;
         }
         fLogon.Free;
         FreeAndNil(DM);
      end;
end;

function Check_User_Exec(AppHwnd: THandle; var Conect_String: string;
                         UserId: string;
                         var ExecName: Variant;
                         var ExecDesc: Variant): Boolean;
begin
     Application.Handle := AppHwnd;

     DM := TDM.Create(Application);
     DM.ADOConnection1.Close;
     DM.ADOConnection1.ConnectionString := Conect_String;
     DM.ADOConnection1.LoginPrompt := False;
     DM.ADOConnection1.Connected := True;

     if not DM.ADOConnection1.Connected then begin
        Result := False;
        Exit;
     end;

     try
        res := LGN_DTA_COEXUSRT_QRY01(UserId, ExecName, ExecDesc);
        if IsError then begin
           Result := False;
           exit;
        end;

        if res = 0 then begin
           Result := False;
           exit;
        end;

        Result := True;
     finally
            FreeAndNil(DM);
     end;
end;

procedure Check_Jinlyo_Reqt(AppHwnd: THandle; var Conect_String: string;  in_hosptype: string); stdcall;
var
   CHKFREQT: TCHKFREQT;
   v_PATNO: Variant;
   v_DESCTXT: Variant;
   i: integer;
begin
     Application.Handle := AppHwnd;

     DM := TDM.Create(Application);
     DM.ADOConnection1.Close;
     DM.ADOConnection1.ConnectionString := Conect_String;
     DM.ADOConnection1.LoginPrompt := False;
     DM.ADOConnection1.Connected := True;

     if not DM.ADOConnection1.Connected then
        Exit;

     try
        res := LGN_DTA_APIMOVET_QRY01(in_hosptype, v_PATNO, v_DESCTXT);
        if IsError then begin
           Exit;
        end;

        if res = 0 then begin
           Exit;
        end;

        CHKFREQT := TCHKFREQT.Create(nil);
        try
           CHKFREQT.UltraGridREQT.RowCount := res + 1;
           for i := 0 to res - 1 do  begin
               CHKFREQT.UltraGridREQT.Cells[0, i+1] := v_PATNO[i];
               CHKFREQT.UltraGridREQT.Cells[1, i+1] := v_DESCTXT[i];
           end;
           CHKFREQT.ShowModal;
        finally
               CHKFREQT.Free;
        end;
     finally
           FreeAndNil(DM);
     end;
end;
{
function LogIn(AppHwnd: THandle; DBHandle: hDBIDb;
               const UserID,
                     AppName,
                     UserIp,
                     PCName: String;
               var LoginTime: String): Boolean; stdcall;
var
  tmpAppName: String;
  v_sysdate: Variant;
begin
  Application.Handle := AppHwnd;

  tmpAppName := StringReplace(AppName, ExtractFileExt(AppName), '', [rfReplaceAll]);
  tmpAppName := UpperCase(tmpAppName);
  if Trim(tmpAppName) = '' then begin
     Result := False;
     Exit;
  end;

  DM := TDM.Create(Application);
  DM.Database1.Handle := DBHandle;
  if not DM.Database1.Connected then begin
     Result := False;
     Exit;
  end;
  
  try
    res := LGN_DTA_SYSDATE_QRY01(v_sysdate);
    if IsError then begin
       Result := False;
       Exit;
    end;

    LoginTime := v_sysdate[0];

    res := LGN_DTA_COLGHIST_INS01(UserID, tmpAppName, UserIp, Copy(PCName, 1, 20),
                        LoginTime);
    if IsError then begin
       Result := False;
       Exit;
    end;

    Result := True;
  finally
    FreeAndNil(DM);
  end;
end;

function LogOut(AppHwnd: THandle; DBHandle: hDBIDb; const UserID, AppName,
  LoginTime: String): Boolean; stdcall;
var
  tmpAppName: String;
begin
  Application.Handle := AppHwnd;

  DM := TDM.Create(Application);
  DM.Database1.Handle := DBHandle;
  if not DM.Database1.Connected then begin
     Result := False;
     Exit;
  end;
  
  try
    tmpAppName := StringReplace(AppName, ExtractFileExt(AppName), '', [rfReplaceAll]);
    tmpAppName := UpperCase(tmpAppName);

    res := LGN_DTA_COLGHIST_UPD01(UserID, tmpAppName, LoginTime);
    if IsError then begin
       Result := False;
       Exit;
    end;

    Result := True;
  finally
    FreeAndNil(DM);
  end;
end;
}
function LogIn(AppHwnd: THandle; var Conect_String: string; const UserID, AppName, UserIp, PCName: string;
   var LoginTime: string): Boolean; stdcall;
var
   tmpAppName: string;
   v_sysdate: Variant;
begin
   Application.Handle := AppHwnd;

   tmpAppName := StringReplace(AppName, ExtractFileExt(AppName), '', [rfReplaceAll]);
   tmpAppName := UpperCase(tmpAppName);
   if Trim(tmpAppName) = '' then
      Exit;

   DM := TDM.Create(Application);
   DM.ADOConnection1.Close;
   DM.ADOConnection1.ConnectionString := Conect_String;
   DM.ADOConnection1.LoginPrompt := False;
   DM.ADOConnection1.Connected := True;
   // DM.Database := TDatabase(p^);
   if not DM.ADOConnection1.Connected then
      Exit;

   try
      res := LGN_DTA_SYSDATE_QRY01(v_sysdate);
      if IsError then
         Exit;

      LoginTime := v_sysdate[0];

      res := LGN_DTA_COLGHIST_INS01(UserID, tmpAppName, UserIp, Copy(PCName, 1, 20),
         LoginTime);
      if IsError then
         Exit;

      Result := True;
   finally
      FreeAndNil(DM);
   end;
end;

function LogOut(AppHwnd: THandle; var Conect_String: string; const UserID, AppName,
   LoginTime: string): Boolean; stdcall;
var
   tmpAppName: string;
begin
   Application.Handle := AppHwnd;

   DM := TDM.Create(Application);
   DM.ADOConnection1.Close;
   DM.ADOConnection1.ConnectionString := Conect_String;
   DM.ADOConnection1.LoginPrompt := False;
   DM.ADOConnection1.Connected := True;
   // DM.Database := TDatabase(p^);
   if not DM.ADOConnection1.Connected then
      Exit;
   try
      tmpAppName := StringReplace(AppName, ExtractFileExt(AppName), '', [rfReplaceAll]);
      tmpAppName := UpperCase(tmpAppName);

      res := LGN_DTA_COLGHIST_UPD01(UserID, tmpAppName, LoginTime);
      if IsError then
         Exit;

      Result := True;
   finally
      FreeAndNil(DM);
   end;
end;
end.

