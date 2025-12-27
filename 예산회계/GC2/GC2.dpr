program GC2;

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
  VerCheckTimer in '..\comm\pas\VerCheckTimer.pas',
  GC8900T in 'src\GC8900T.pas' {GC8900S},
  GC8100T1 in 'src\GC8100T1.pas' {GC8100S1},
  GC8300T in 'src\GC8300T.pas' {GC8300S},
  GC2000T in 'src\GC2000T.pas' {GC2000S},
  GCCMNDMT in '..\comm\src\GCCMNDMT.pas' {GCCmnDMS: TDataModule},
  GC8700T in 'src\GC8700T.pas' {GC8700S},
  GC8700T1 in 'src\GC8700T1.pas' {GC8700S1},
  GC8900T1 in 'src\GC8900T1.pas' {GC8900S1},
  GC8200T1 in 'src\GC8200T1.pas' {GC8200S1},
  GC8200T in 'src\GC8200T.pas' {GC8200S},
  GC9000T in '..\GC1\src\GC9000T.pas' {GC9000S},
  GC9000T1 in '..\GC1\src\GC9000T1.pas' {GC9000S1},
  GC8100T in 'src\GC8100T.pas' {GC8100S},
  GC9003T in '..\GC1\src\GC9003T.pas' {GC9003S},
  GC9001T in 'src\GC9001T.pas' {GC9001S},
  mUtils in '..\comm\pas\mUtils.pas',
  GCCommon in '..\comm\pas\GCCommon.pas',
  GC8400T1 in 'src\GC8400T1.pas' {GC8400S1},
  GC8400T in 'src\GC8400T.pas' {GC8400S},
  GC8500T in 'src\GC8500T.pas' {GC8500S},
  GC8600T in 'src\GC8600T.pas' {GC8600S},
  GC9200T in 'src\GC9200T.pas' {GC9200S},
  GC9100T in 'src\GC9100T.pas' {GC9100S},
  GC9100T1 in 'src\GC9100T1.pas' {GC9100S1},
  GC1520T in '..\GC3\src\GC1520T.pas' {GC1520S},
  GC1520T1 in '..\gc3\src\GC1520T1.pas' {GC1520S1},
  myQRPrev in '..\comm\src\myQRPrev.pas' {myQRPreview},
  uBoard in '..\comm\src\uBoard.pas' {frmBoard},
  GC8100T2 in 'src\GC8100T2.pas' {GC8100S2},
  uAppEvents in '..\comm\pas\uAppEvents.pas',
  uError in '..\comm\src\uError.pas' {frmError},
  myDialogs in '..\comm\pas\myDialogs.pas',
  gca_p_21 in '..\comm\pas\gca_p_21.pas',
  GC7DMT in '..\comm\src\GC7DMT.pas' {GC7DMS: TDataModule},
  GEWait in '..\comm\src\GEWait.pas' {GEWaitFrm},
  GCCMUT01 in '..\comm\src\GCCMUT01.pas' {GCCMFT01},
  GC8000T in '..\GC3\src\GC8000T.pas' {GC8000S},
  gca_p_80 in '..\comm\pas\gca_p_80.pas',
  gca_p_50 in '..\comm\pas\gca_p_50.pas',
  GC8800T in 'src\GC8800T.pas' {GC8800S},
  gca_p_20 in '..\comm\pas\gca_p_20.pas',
  GC8100T2N in 'src\GC8100T2N.pas' {GC8100S2N},
  GC8300T2N in 'src\GC8300T2N.pas' {GC8300S2N};

{$R *.res}

procedure EnvironmentChecking;
begin
   gbDebug := UserIPExistsINDevIP(GetUserIP, DEVELOPER_IP);

   if ParamCount >= 2 then
   begin
      s_UserID := ParamStr(1);
      s_PassWord := ParamStr(2);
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
   if not DupRunChk('TGC2000S') then
      exit;
   EnvironmentChecking;

  Application.Initialize;
  Application.Initialize;
  DateSeparator := '-';
  ShortDateFormat := 'yyyy-MM-dd';
  LongDateFormat  := 'yyyy-MM-dd tt';
  ShortTimeFormat := 'HH:nn:ss';
  LongTimeFormat  := 'HH:nn:ss';

  Application.UpdateFormatSettings := False;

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
    Application.CreateForm(TGC2000S, GC2000S);
    Application.Run;
  end; 
end.

