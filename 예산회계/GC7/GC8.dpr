 program GC8;

{%ToDo 'GC8.todo'}

uses
  Forms,
  SysUtils,
  Messages,
  Dialogs,
  DebugPrint in '..\..\..\pkg\DebugPrint.pas',
  uLogger in '..\..\..\pkg\snudh\uLogger.pas',
  uExWatcher in '..\..\..\pkg\snudh\uExWatcher.pas',
  uDM in '..\comm\src\uDM.pas' {DM: TDataModule},
  VerCheckTimer in '..\comm\pas\VerCheckTimer.pas',
  GC7000T in 'src\GC7000T.pas' {GC7000S},
  GC7100T in 'src\GC7100T.pas' {GC7100S},
  GC7101T in 'src\GC7101T.pas' {GC7101S},
  GC7102T in 'src\GC7102T.pas' {GC7102S},
  GC7102T1 in 'src\GC7102T1.pas' {GC7102S1},
  GC7103T in 'src\GC7103T.pas' {GC7103S},
  GC7104T in 'src\GC7104T.pas' {GC7104S},
  GC7105T in 'src\GC7105T.pas' {GC7105S},
  GC7106T in 'src\GC7106T.pas' {GC7106S},
  GC7106T1 in 'src\GC7106T1.pas' {GC7106S1},
  GC7107T in 'src\GC7107T.pas' {GC7107S},
  GC7107T1 in 'src\GC7107T1.pas' {GC7107S1},
  GC7108T in 'src\GC7108T.pas' {GC7108S},
  GC7109T in 'src\GC7109T.pas' {GC7109S},
  GC7110T2 in 'src\GC7110T2.pas' {GC7110S2},
  GC7110T3 in 'src\GC7110T3.pas' {GC7110S3},
  GC7110TM in 'src\GC7110TM.pas' {GC7110SM},
  GC7110TO in 'src\GC7110TO.pas' {GC7110SO},
  GC7110TU in 'src\GC7110TU.pas' {GC7110SU},
  GC7110TR in 'src\GC7110TR.pas' {GC7110SR},
  GC7111TR in 'src\GC7111TR.pas' {GC7111SR},
  GC7120T1 in 'src\GC7120T1.pas' {GC7120S1},
  GC7120T3 in 'src\GC7120T3.pas' {GC7120S3},
  GC7120TU1 in 'src\GC7120TU1.pas' {GC7120SU1},
  GC7120T11 in 'src\GC7120T11.pas' {GC7120S11},
  GC7120TM in 'src\GC7120TM.pas' {GC7120SM},
  GC7120TR in 'src\GC7120TR.pas' {GC7120SR},
  GC7120TU in 'src\GC7120TU.pas' {GC7120SU},
  GC7120TO in 'src\GC7120TO.pas' {GC7120SO},
  GC7121TR in 'src\GC7121TR.pas' {GC7121SR},
  GC7150T in 'src\GC7150T.pas' {GC7150S},
  GC7150T1 in 'src\GC7150T1.pas' {GC7150S1},
  GC7160T in 'src\GC7160T.pas' {GC7160S},
  GC7161T in 'src\GC7161T.pas' {GC7161S},
  GC7161T1 in 'src\GC7161T1.pas' {GC7161S1},
  GC7170T in 'src\GC7170T.pas' {GC7170S},
  GC7200T in 'src\GC7200T.pas' {GC7200S},
  GC7201T in 'src\GC7201T.pas' {GC7201S},
  GC7210T1 in 'src\GC7210T1.pas' {GC7210S1},
  GC7210T3 in 'src\GC7210T3.pas' {GC7210S3},
  GC7210T22 in 'src\GC7210T22.pas' {GC7210S22},
  GC7220T in 'src\GC7220T.pas' {GC7220S},
  GC7230T in 'src\GC7230T.pas' {GC7230S},
  GC7300T in 'src\GC7300T.pas' {GC7300S},
  GC7301T in 'src\GC7301T.pas' {GC7301S},
  GC7301T1 in 'src\GC7301T1.pas' {GC7301S1},
  GC7302T in 'src\GC7302T.pas' {GC7302S},
  GC7302T1 in 'src\GC7302T1.pas' {GC7302S1},
  GC7303T in 'src\GC7303T.pas' {GC7303S},
  GC7303T1 in 'src\GC7303T1.pas' {GC7303S1},
  GC7304T in 'src\GC7304T.pas' {GC7304S},
  GC7304T1 in 'src\GC7304T1.pas' {GC7304S1},
  GC7309T in 'src\GC7309T.pas' {GC7309S},
  GC7310T in 'src\GC7310T.pas' {GC7310S},
  GC7311T in 'src\GC7311T.pas' {GC7311S},
  GC7320T in 'src\GC7320T.pas' {GC7320S},
  GC7321T in 'src\GC7321T.pas' {GC7321S},
  GC7321T1 in 'src\GC7321T1.pas' {GC7321S1},
  GC7330T in 'src\GC7330T.pas' {GC7330S},
  GC7330T1 in 'src\GC7330T1.pas' {GC7330S1},
  GC7340T in 'src\GC7340T.pas' {GC7340S},
  GC7340T1 in 'src\GC7340T1.pas' {GC7340S1},
  GC7341T in 'src\GC7341T.pas' {GC7341S},
  GC7341T1 in 'src\GC7341T1.pas' {GC7341S1},
  GC7360T in 'src\GC7360T.pas' {GC7360S},
  GC7360T2 in 'src\GC7360T2.pas' {GC7360S2},
  GC7380T in 'src\GC7380T.pas' {GC7380S},
  GC7380T1 in 'src\GC7380T1.pas' {GC7380S1},
  GC7380T12 in 'src\GC7380T12.pas' {GC7380S12},
  GC7380T11 in 'src\GC7380T11.pas' {GC7380S11},
  GC7390T in 'src\GC7390T.pas' {GC7390S},
  GC7400T in 'src\GC7400T.pas' {GC7400S},
  GC7400T1 in 'src\GC7400T1.pas' {GC7400S1},
  GC7400T2 in 'src\GC7400T2.pas' {GC7400S2},
  GC7410T in 'src\GC7410T.pas' {GC7410S},
  GC7410T4_2 in 'src\GC7410T4_2.pas' {GC7410S4_2},
  GC7420T in 'src\GC7420T.pas' {GC7420S},
  GC7420T1 in 'src\GC7420T1.pas' {GC7420S1},
  GC7430T in 'src\GC7430T.pas' {GC7430S},
  GC7430T1 in 'src\GC7430T1.pas' {GC7430S1},
  GC7440T in 'src\GC7440T.pas' {GC7440S},
  GC7440T1 in 'src\GC7440T1.pas' {GC7440S1},
  GC7450T in 'src\GC7450T.pas' {GC7450S},
  GC7450T1 in 'src\GC7450T1.pas' {GC7450S1},
  GC7460T in 'src\GC7460T.pas' {GC7460S},
  GC7460T1 in 'src\GC7460T1.pas' {GC7460S1},
  GC7470T in 'src\GC7470T.pas' {GC7470S},
  GC7470T1 in 'src\GC7470T1.pas' {GC7470S1},
  GC7480T in 'src\GC7480T.pas' {GC7480S},
  GC7480T1 in 'src\GC7480T1.pas' {GC7480S1},
  GC7490T in 'src\GC7490T.pas' {GC7490S},
  GC7490T1 in 'src\GC7490T1.pas' {GC7490S1},
  GC9010T in 'src\GC9010T.pas' {GC9010S},
  GC9010T1 in 'src\GC9010T1.pas' {GC9010S1},
  GC9011T1 in 'src\GC9011T1.pas' {GC9011S1},
  GC9020T in 'src\GC9020T.pas' {GC9020S},
  GC9020T1 in 'src\GC9020T1.pas' {GC9020S1},
  GDA019T in 'src\GDA019T.pas' {GDA019S},
  GC7360T1 in 'src\GC7360T1.pas' {GC7360S1},
  GC7510T in 'src\GC7510T.pas' {GC7510S},
  GC7520T in 'src\GC7520T.pas' {GC7520S},
  GC7510T2 in 'src\GC7510T2.pas' {GC7510S2},
  GC7520T2 in 'src\GC7520T2.pas' {GC7520S2},
  GC9005T1 in 'src\GC9005T1.pas' {GC9005S1},
  GC9004T1 in 'src\GC9004T1.pas' {GC9004S1},
  GCCMNDMT in '..\comm\src\GCCMNDMT.pas' {GCCmnDMS: TDataModule},
  GC8099T in 'src\GC8099T.pas' {GC8099S},
  GC7120T2 in 'src\GC7120T2.pas' {GC7120S2},
  myQRPrev in '..\comm\src\myQRPrev.pas' {myQRPreview},
  uBoard in '..\comm\src\uBoard.pas' {frmBoard},
  uError in '..\comm\src\uError.pas' {frmError},
  GC7410T4 in 'src\GC7410T4.pas' {GC7410S4},
  GCCMUT01 in '..\comm\src\GCCMUT01.pas' {GCCMFT01},
  GC7510T1 in 'src\GC7510T1.pas' {GC7510S1},
  GWFuncs in '..\comm\pas\GWFuncs.pas',
  uAppEvents in '..\comm\pas\uAppEvents.pas',
  GC7520T1 in 'src\GC7520T1.pas' {GC7520S1},
  myDialogs in '..\comm\pas\myDialogs.pas',
  GCCommon in '..\comm\pas\GCCommon.pas',
  GEWait in '..\comm\src\GEWait.pas' {GEWaitFrm},
  mUtils in '..\comm\pas\mUtils.pas',
  GeFunc in '..\comm\pas\GeFunc.pas',
  DBT0 in '..\comm\src\DBT0.pas' {DM0: TDataModule},
  GC7DMT in '..\comm\src\GC7DMT.pas' {GC7DMS: TDataModule},
  DBT3 in '..\comm\src\DBT3.pas' {DM3: TDataModule},
  GeCommon in '..\comm\pas\GeCommon.pas',
  DBT1 in '..\comm\src\DBT1.pas' {DM1: TDataModule},
  GEPassword in '..\comm\src\GEPassword.pas' {frmPassword},
  GEPassword1 in '..\comm\src\GEPassword1.pas' {frmPassword1},
  GC7103T2 in 'src\GC7103T2.pas' {GC7103S2},
  GC7110T1 in 'src\GC7110T1.pas' {GC7110S1},
  GC7160T1 in 'src\GC7160T1.pas' {GC7160S1},
  GC7210T2 in 'src\GC7210T2.pas' {GC7210S2},
  GC7uMngReport in 'src\GC7uMngReport.pas' {MngReportF},
  GC7MngPrintReport in 'src\GC7MngPrintReport.pas' {MngPrint};

{$R *.RES}

procedure EnvironmentChecking;
begin
  gbDebug := UserIPExistsINDevIP(GetUserIP, DEVELOPER_IP);

  if ParamCount >= 2 then begin
      s_UserID    := ParamStr(1);                    // 로그인id
      s_PassWord  := ParamStr(2);                  // 로그인암호
      s_DEPT_CD   := ParamStr(3);                   // 로그인부서
      s_Dept_Nm   := ParamStr(4);                   // 로그인부서명
      s_UserNM    := ParamStr(5);                    // 로그인명
      s_UserGn    := ParamStr(6);                    // 부서행정업무구분
  end else begin
    MessageDlg('로그인 화면을 통해서 사용하십시요.', MTWARNING, [mbOK], 0);
    Application.Terminate;
    Exit;
  end;
  {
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
  }
end;

begin
  if not DupRunChk('TGC7000S') then exit;

  EnvironmentChecking;

  Application.Initialize;
  LoggerInitialize(LOGGERDLL);
  if (Logger = Nil) then begin
    ShowMessage('Logger 정보를 초기화 하지 못하였습니다.');
    Application.Terminate;
    Exit;
  end;

   //'02260 08820 22BB 원무과 윤원팔';
   // 40327 12345
   // 02260 2 22BB 원무과 윤원팔
   // P0043 2 22CB 의료정보팀 김준열
  Application.CreateForm(TDM, DM);
  if (DM.Connect()){ and (OraDM.Connect())} then begin
    Application.CreateForm(TGCCmnDMS, GCCmnDMS);
    Application.CreateForm(TDM0, DM0);
    Application.CreateForm(TGC7DMS, GC7DMS);
    Application.CreateForm(TGC7000S, GC7000S);
    Application.Title := '고정자산시스템';
    Application.Run;
  end;

end.

