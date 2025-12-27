unit check;

interface
uses
   SysUtils, Messages, Classes, Dialogs, Forms;

function Check_User(AppHwnd: THandle; var Conect_String: string {p: Pointer}; var UserId: string; var UserName: string;
   var Password: string; var Grade: string;
   var Hosptype: string; var Groupw: string;
   var Groupb: string; var Secret: string;
   var Pwupdtt: string; var Workdept: string): Boolean; stdcall;

function Check_User_Pass(AppHwnd: THandle; var Conect_String: string {p: Pointer}; var UserId: string; var UserName:
   string;
   var Password: string; var Grade: string;
   var Hosptype: string; var Groupw: string;
   var Groupb: string; var Secret: string;
   var Pwupdtt: string; var Workdept: string): Boolean; stdcall;

function Check_User_Exec(AppHwnd: THandle; var Conect_String: string {p: Pointer}; UserId: string; var ExecName:
   Variant; var ExecDesc:
   Variant): Boolean; stdcall;

procedure Check_Jinlyo_Reqt(AppHwnd: THandle; var Conect_String: string {p: Pointer}; in_hosptype: string); stdcall;

function LogIn(AppHwnd: THandle; var Conect_String: string; const UserID, AppName, UserIp, PCName: string;
   var LoginTime: string): Boolean; stdcall;

function LogOut(AppHwnd: THandle; var Conect_String: string; const UserID, AppName,
   LoginTime: string): Boolean; stdcall;

implementation

uses ulogon, chkureqt, {odet3020, } Comfunc, lgn_dta_m01_c, DMUnit;

function Check_User(AppHwnd: THandle; var Conect_String: string {p: Pointer}; var UserId: string; var UserName: string;
   var Password: string; var Grade: string;
   var Hosptype: string; var Groupw: string;
   var Groupb: string; var Secret: string;
   var Pwupdtt: string; var Workdept: string): Boolean;
var
   fLogon: TfLogon;
begin
   Result := False;

   Application.Handle := AppHwnd;

   fLogon := TfLogon.Create(Application);
   try
      DM := TDM.Create(Application);
      DM.ADOConnection1.Close;
      DM.ADOConnection1.ConnectionString :=
         'Provider=Sybase.ASEOLEDBProvider.2;Password=mis123;User ID=mis;Persist Security Info=True;Server Name=172.16.90.236;Server Port Address=3000';
      DM.ADOConnection1.DefaultDatabase := 'mis';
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
            Userid := fLogon.EditUserid.Text;
            UserName := fLogon.EditName.Text;
            Password := fLogon.EditPASSWORD.Text;
            Grade := fLogon.EditGRADE.Text;
            Hosptype := fLogon.EditHOSPTYPE.Text;
            Groupw := fLogon.EditGROUPW.Text;
            Groupb := fLogon.EditGROUPB.Text;
            Secret := fLogon.EditSECRET.Text;
            Pwupdtt := fLogon.EditPWUPDTT.Text;
            Workdept := fLogon.EditWORKDEPT.Text;
            Result := True;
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

function Check_User_Pass(AppHwnd: THandle; var Conect_String: string {p: Pointer}; var UserId: string; var UserName:
   string;
   var Password: string; var Grade: string;
   var Hosptype: string; var Groupw: string;
   var Groupb: string; var Secret: string;
   var Pwupdtt: string; var Workdept: string): Boolean;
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
   {
   try
   rv := dce_setenv('..\env\logon.env',nil,nil);
   except
      showmessage('step 1 error');
   end;

   if rv = 0 then
   begin
      rv := dce_error(msg);
      MessageDlg('TCP Error:' + msg, mtInformation, [mbOK], 0);
      dce_close_env;
      exit;
   end;
   }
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
      if IsError then
      begin
         // dce_close_env;
         exit;
      end;

      if res = 0 then
      begin
         // dce_close_env;
         exit;
      end;

      if v_PASSWORD[0] = Password then
      begin
         {
         if (v_GROUPW[0] = 'WO') or
           (v_GROUPW[0] = 'ME') or //건진센터에서 수가작업할 수 있도록(2000/02/17)
         (v_GROUPW[0] = 'K1') or
           (Userid = '980503E') then //이학용병원장님(2000/01/10)
         begin
         }
         UserName := v_HNAME[0];
         Hosptype := v_HOSPTYPE[0];
         Groupw := v_GROUPW[0];
         Groupb := v_GROUPB[0];
         Grade := v_GRADE[0];
         Secret := v_SECRET[0];
         Pwupdtt := v_PWUPDTT[0];
         Workdept := v_WORKDEPT[0];
         Result := True;
         {
         end
         else
         begin
           ShowMessage('원무시스템 작업권한이 없습니다!');
           //dce_close_env;
           exit;
         end;
         }
      end;
   finally
      //dce_close_env;
      FreeAndNil(DM);
   end;
end;

function Check_User_Exec(AppHwnd: THandle; var Conect_String: string {p: Pointer}; UserId: string; var ExecName:
   Variant; var ExecDesc:
   Variant): Boolean;
begin
   Result := False;
   {
   try
   rv := dce_setenv('..\env\logon.env',nil,nil);
   except
      showmessage('step 1 error');
   end;

   if rv = 0 then
   begin
      rv := dce_error(msg);
      MessageDlg('TCP Error:' + msg, mtInformation, [mbOK], 0);
      dce_close_env;
      exit;
   end;
   }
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
      res := LGN_DTA_COEXUSRT_QRY01(UserId, ExecName, ExecDesc);
      if IsError then
      begin
         //dce_close_env;
         exit;
      end;

      if res = 0 then
      begin
         //dce_close_env;
         exit;
      end;
      Result := True;
   finally
      FreeAndNil(DM);
      //dce_close_env;
   end;
end;

procedure Check_Jinlyo_Reqt(AppHwnd: THandle; var Conect_String: string {p: Pointer}; in_hosptype: string); stdcall;
var
   CHKFREQT: TCHKFREQT;
   v_PATNO: Variant;
   v_DESCTXT: Variant;
   i: integer;
begin
   {
   rv := dce_setenv('..\env\logon.env',nil,nil);
   if rv = 0 then
   begin
      rv := dce_error(msg);
      MessageDlg('TCP Error:' + msg, mtInformation, [mbOK], 0);
      dce_close_env;
      exit;
   end;
   }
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
      res := LGN_DTA_APIMOVET_QRY01(in_hosptype, v_PATNO, v_DESCTXT);
      if IsError then
      begin
         // dce_close_env;
         exit;
      end;

      if res = 0 then
      begin
         // dce_close_env;
         exit;
      end;

      CHKFREQT := TCHKFREQT.Create(nil);
      try
         CHKFREQT.UltraGridREQT.RowCount := res + 1;
         for i := 0 to res - 1 do
         begin
            CHKFREQT.UltraGridREQT.Cells[0, i + 1] := v_PATNO[i];
            CHKFREQT.UltraGridREQT.Cells[1, i + 1] := v_DESCTXT[i];
         end;
         CHKFREQT.ShowModal;
         // dce_close_env;
      finally
         // dce_close_env;
         CHKFREQT.Free;
      end;
   finally
      FreeAndNil(DM);
   end;
end;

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

