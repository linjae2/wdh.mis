program GC9;

uses
  Forms,
  SysUtils,
  Messages,
  Dialogs,
  GC9000T in 'GC9000T.pas' {GC9000S},
  GC9100T in 'GC9100T.pas' {GC9100S},
  GCCMNDMT in '..\comm\src\GCCMNDMT.pas' {GCCmnDMS: TDataModule},
  GC7DMT in '..\comm\src\GC7DMT.pas' {GC7DMS: TDataModule},
  GeFunc in '..\comm\pas\GeFunc.pas',
  mUtils in '..\comm\pas\mUtils.pas',
  GCCommon in '..\comm\pas\GCCommon.pas',
  myDialogs in '..\comm\pas\myDialogs.pas',
  uAppEvents in '..\comm\pas\uAppEvents.pas',
  DBT0 in '..\comm\src\DBT0.pas' {DM0: TDataModule},
  GEPassword in '..\comm\src\GEPassword.pas' {frmPassword},
  GEWait in '..\comm\src\GEWait.pas' {GEWaitFrm},
  uError in '..\comm\src\uError.pas' {frmError},
  GC9110T in 'GC9110T.pas' {GC9110S},
  GC9110T1 in 'GC9110T1.pas' {GC9110S1},
  myQRPrev in '..\comm\src\myQRPrev.pas' {myQRPreview},
  GeCommon in '..\comm\pas\GeCommon.pas',
  uBoard in '..\comm\src\uBoard.pas' {frmBoard},
  GC7420T in 'GC7420T.pas' {GC7420S},
  GC7420T1 in 'GC7420T1.pas' {GC7420S1};

{$R *.res}

procedure EnvironmentChecking;
begin
   gbDebug := UserIPExistsINDevIP(GetUserIP, DEVELOPER_IP);

   if ParamCount >= 2 then
   begin
      s_UserID := ParamStr(1);                    // 로그인id
      s_PassWord := ParamStr(2);                  // 로그인암호
      s_DEPT_CD := ParamStr(3);                   // 로그인부서
      s_Dept_Nm := ParamStr(4);                   // 로그인부서명
      s_UserNM := ParamStr(5);                    // 로그인명
      s_UserGn := ParamStr(6);                    // 부서행정업무구분
   end
   else
   begin
      MessageDlg('로그인 화면을 통해서 사용하십시요.', MTWARNING, [mbOK], 0);
      Application.Terminate;
      Exit;
   end;

   if not gbDebug and                             // 개발실 ip주소이고..
   (s_UserID <> gsAdmin) and                      // 사용자 아이디가 us001이 아니고..
   (pos(gsTestServerIP, OleProvider_Returnn_Value) > 0) and
      (uppercase(DataBaseString_Returnn_Value) <> 'MIS') then // 데이터베이스가 정규가 아니면..
   begin
      if not UserIPExistsINDevIP(GetUserIP, TESTER_IP) then
      begin
         showmessage('Server환경이 개발환경입니다.' + #13#10 + '개발실 문의 바랍니다. (내선번호 : 3360, 0935) ');
         Application.Terminate;
         Exit;
      end;
   end;

end;

begin
   if not DupRunChk('TGC9000S') then
      exit;

   EnvironmentChecking;
   Application.Initialize;

   //'02260 08820 22BB 원무과 윤원팔';
   // 40327 12345
   // 02260 2 22BB 원무과 윤원팔
   // P0043 2 22CB 의료정보팀 김준열

   Application.CreateForm(TGCCmnDMS, GCCmnDMS);
  Application.CreateForm(TGC7DMS, GC7DMS);
  Application.CreateForm(TDM0, DM0);
  Application.CreateForm(TGC9000S, GC9000S);
  Application.Title := '고정자산시스템';
   Application.Run;

end.

{
begin
  Application.Initialize;
  Application.CreateForm(TGC9000S, GC9000S);
  Application.CreateForm(TGCCmnDMS, GCCmnDMS);
  Application.CreateForm(TGC7DMS, GC7DMS);
  Application.CreateForm(TDM0, DM0);
  Application.Run;
end.
}
