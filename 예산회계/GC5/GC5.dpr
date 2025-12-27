program GC5;

uses
  Forms,
  Messages,
  SysUtils,
  Dialogs,
  DebugPrint in '..\..\..\pkg\DebugPrint.pas',
  uLogger in '..\..\..\pkg\snudh\uLogger.pas',
  uExWatcher in '..\..\..\pkg\snudh\uExWatcher.pas',
  GECommon in '..\comm\pas\GECommon.pas',
  uDM in '..\comm\src\uDM.pas' {DM: TDataModule},
  GC5000T in 'src\GC5000T.pas' {GC5000S},
  GC5030T in 'src\GC5030T.pas' {GC5030S},
  GC5100T in 'src\GC5100T.pas' {GC5100S},
  GC5100T3 in 'src\GC5100T3.pas' {GC5100S3},
  GC5100T8 in 'src\GC5100T8.pas' {GC5100S8},
  GC5101T in 'src\GC5101T.pas' {GC5101S},
  GC5110T in 'src\GC5110T.pas' {GC5110S},
  GC5110T1 in 'src\GC5110T1.pas' {GC5110S1},
  GC5120T in 'src\GC5120T.pas' {GC5120S},
  GC5120T1 in 'src\GC5120T1.pas' {GC5120S1},
  GC5200T in 'src\GC5200T.pas' {GC5200S},
  GC5210T in 'src\GC5210T.pas' {GC5210S},
  GC5211T in 'src\GC5211T.pas' {GC5211S},
  GC5211T1 in 'src\GC5211T1.pas' {GC5211S1},
  GC5220T in 'src\GC5220T.pas' {GC5220S},
  GC5220T1 in 'src\GC5220T1.pas' {GC5220S1},
  GC5220T2 in 'src\GC5220T2.pas' {GC5220S2},
  GC5220T7 in 'src\GC5220T7.pas' {GC5220S7},
  GC5220T5 in 'src\GC5220T5.pas' {GC5220S5},
  GC5220T6 in 'src\GC5220T6.pas' {GC5220S6},
  GC5240T in 'src\GC5240T.pas' {GC5240S},
  GC5240T2 in 'src\GC5240T2.pas' {GC5240S2},
  GC5250T in 'src\GC5250T.pas' {GC5250S},
  GC5250T1 in 'src\GC5250T1.pas' {GC5250S1},
  GC5300T in 'src\GC5300T.pas' {GC5300S},
  GC5300T1 in 'src\GC5300T1.pas' {GC5300S1},
  GC5310T in 'src\GC5310T.pas' {GC5310S},
  GC5310T2 in 'src\GC5310T2.pas' {GC5310S2},
  GC5310T3 in 'src\GC5310T3.pas' {GC5310S3},
  GC5320T in 'src\GC5320T.pas' {GC5320S},
  GC5320T1 in 'src\GC5320T1.pas' {GC5320S1},
  GC5340T in 'src\GC5340T.pas' {GC5340S},
  GC5330T in 'src\GC5330T.pas' {GC5330S},
  GC5330T1 in 'src\GC5330T1.pas' {GC5330S1},
  GC5330T2 in 'src\GC5330T2.pas' {GC5330S2},
  GC5350T in 'src\GC5350T.pas' {GC5350S},
  GC5910T in 'src\GC5910T.pas' {GC5910S},
  GC5910T1 in 'src\GC5910T1.pas' {GC5910S1},
  GC9002T1 in 'src\GC9002T1.pas' {GC9002S1},
  GC9003T1 in 'src\GC9003T1.pas' {GC9003S1},
  mUtils in '..\comm\pas\mUtils.pas',
  GCCommon in '..\comm\pas\GCCommon.pas',
  GCCMNDMT in '..\comm\src\GCCMNDMT.pas' {GCCmnDMS: TDataModule},
  GC5100T6 in 'src\GC5100T6.pas' {GC5100S6},
  GC9004T1 in 'src\GC9004T1.pas' {GC9004S1},
  GC5100T9 in 'src\GC5100T9.pas' {GC5100S9},
  GC5100T2 in 'src\GC5100T2.pas' {GC5100S2},
  GC5220T8 in 'src\GC5220T8.pas' {GC5220S8},
  GC5220T9 in 'src\GC5220T9.pas' {GC5220S9},
  GC9000T in '..\GC1\src\GC9000T.pas' {GC9000S},
  GC8100T in '..\GC2\src\GC8100T.pas' {GC8100S},
  GC8200T in '..\GC2\src\GC8200T.pas' {GC8200S},
  myQRPrev in '..\comm\src\myQRPrev.pas' {myQRPreview},
  GC5220T4 in 'src\GC5220T4.pas' {GC5220S4},
  GC5100T5 in 'src\GC5100T5.pas' {GC5100S5},
  GC7DMT in '..\comm\src\GC7DMT.pas' {GC7DMS: TDataModule},
  uBoard in '..\comm\src\uBoard.pas' {frmBoard},
  GC5100T1 in 'src\GC5100T1.pas' {GC5100S1},
  GC5100T4 in 'src\GC5100T4.pas' {GC5100S4},
  GC5100T7 in 'src\GC5100T7.pas' {GC5100S7},
  uError in '..\comm\src\uError.pas' {frmError},
  uAppEvents in '..\comm\pas\uAppEvents.pas',
  myDialogs in '..\comm\pas\myDialogs.pas',
  GDA019T in '..\GC7\src\GDA019T.pas' {GDA019S},
  GEWait in '..\comm\src\GEWait.pas' {GEWaitFrm},
  GCCMUT01 in '..\comm\src\GCCMUT01.pas' {GCCMFT01},
  GC5110T2 in 'src\GC5110T2.pas' {GC5110S2},
  GC5020T in 'src\GC5020T.pas' {GC5020S},
  GC5010T in 'src\GC5010T.pas' {GC5010S},
  GC5011T in 'src\GC5011T.pas' {GC5011S},
  GC8100T1 in '..\GC2\src\GC8100T1.pas' {GC8100S1},
  GC8000T in '..\GC1\src\GC8000T.pas' {GC8000S},
  GC9001T in '..\GC2\src\GC9001T.pas' {GC9001S},
  GC8700T in '..\GC2\src\GC8700T.pas' {GC8700S},
  GC8700T1 in '..\GC2\src\GC8700T1.pas' {GC8700S1},
  gca_p_80 in '..\comm\pas\gca_p_80.pas',
  GC9003T in '..\GC3\src\GC9003T.pas' {GC9003S},
  GC8100T2 in '..\GC2\src\GC8100T2.pas' {GC8100S2},
  GC8200T1 in '..\GC2\src\GC8200T1.pas' {GC8200S1},
  gca_p_40 in '..\comm\pas\gca_p_40.pas',
  GC1280T in '..\GC1\src\GC1280T.pas' {GC1280S},
  gca_p_30 in '..\comm\pas\gca_p_30.pas',
  GC1230T4 in '..\GC1\src\GC1230T4.pas' {GC1230S4},
  GC1230T in '..\GC1\src\GC1230T.pas' {GC1230S},
  GC1230T1 in '..\GC1\src\GC1230T1.pas' {GC1230S1},
  GC1230T2 in '..\GC1\src\GC1230T2.pas' {GC1230S2},
  GC9000T1 in '..\GC3\src\GC9000T1.pas' {GC9000S1},
  VerCheckTimer in '..\comm\pas\VerCheckTimer.pas',
  GC8100T2N in '..\GC2\src\GC8100T2N.pas' {GC8100S2N},
  GC8300T2N in '..\GC2\src\GC8300T2N.pas' {GC8300S2N};

{GCCmnDMS: TDataModule}

{$R *.RES}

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
      s_UserGn := ParamStr(6);                    // 부서행정구분
   end
   else
   begin
      MessageDlg('로그인 화면을 통해서 사용하십시요.', MTWARNING, [mbOK], 0);
      Application.Terminate;
      Exit;
   end;
   {
   if not gbDebug and                             // 개발실 ip주소이고..
   (s_UserID <> gsAdmin) and                      // 사용자 아이디가 us001이 아니고..
   (uppercase(DataBaseString_Returnn_Value) <> 'MIS') then // 데이터베이스가 정규가 아니면..
   begin
      if not UserIPExistsINDevIP(GetUserIP, TESTER_IP) then
      begin
         showmessage('Server환경이 개발환경입니다.' + #13#10 + '개발실 문의 바랍니다. (내선번호 : 3360, 0935) ');
         Application.Terminate;
         Exit;
      end;
   end;
   }
end;

begin
   if not DupRunChk('TGC5000S') then
      exit;

  EnvironmentChecking;

  Application.Initialize;
  LoggerInitialize(LOGGERDLL);
  if (Logger = Nil) then begin
    ShowMessage('Logger 정보를 초기화 하지 못하였습니다.');
    Application.Terminate;
    Exit;
  end;

  Application.CreateForm(TDM, DM);
  if (DM.Connect()){ and (OraDM.Connect())} then begin
    Application.CreateForm(TGCCmnDMS, GCCmnDMS);
    Application.CreateForm(TGC7DMS, GC7DMS);
    Application.CreateForm(TGC5000S, GC5000S);
    Application.Run;
  end;
  Application.Terminate;
end.

