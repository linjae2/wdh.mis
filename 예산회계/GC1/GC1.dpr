program GC1;



uses
  Forms,
  Messages,
  SysUtils,
  Dialogs,
  uLogger in '..\..\..\pkg\snudh\uLogger.pas',
  DebugPrint in '..\..\common.Lib\logger\DebugPrint.pas',
  uLoggerConst in '..\..\common.Lib\logger\uLoggerConst.pas',
  uLoggerEx in '..\..\common.Lib\logger\uLoggerEx.pas',
  uExWatcher in '..\..\..\pkg\snudh\uExWatcher.pas',
  GECommon in '..\comm\pas\GECommon.pas',
  uDM in '..\comm\src\uDM.pas' {DM: TDataModule},
  VerCheckTimer in '..\comm\pas\VerCheckTimer.pas',
  GC1000T in 'src\GC1000T.pas' {GC1000S},
  GC1220T6 in 'src\GC1220T6.pas',
  GC1100T1 in 'src\GC1100T1.pas' {GC1100S1},
  GC1100T2 in 'src\GC1100T2.pas' {GC1100S2},
  GC1100T in 'src\GC1100T.pas' {GC1100S},
  GC1101T4 in 'src\GC1101T4.pas' {GC1101S4},
  GC1101T3 in 'src\GC1101T3.pas' {GC1101S3},
  GC1102T in 'src\GC1102T.pas' {GC1102S},
  GC1111T in 'src\GC1111T.pas' {GC1111S},
  GC1210T1 in 'src\GC1210T1.pas' {GC1210S1},
  GC1210T in 'src\GC1210T.pas' {GC1210S},
  GC1220T1 in 'src\GC1220T1.pas' {GC1220S1},
  GC1220T2 in 'src\GC1220T2.pas' {GC1220S2},
  GC1220T3 in 'src\GC1220T3.pas' {GC1220S3},
  GC1220T5 in 'src\GC1220T5.pas' {GC1220S5},
  GC1270T in 'src\GC1270T.pas' {GC1270S},
  GC1220T7 in 'src\GC1220T7.pas' {GC1220S7},
  GC1220T in 'src\GC1220T.pas' {GC1220S},
  GC1221T1 in 'src\GC1221T1.pas' {GC1221S1},
  GC1221T in 'src\GC1221T.pas' {GC1221S},
  GC1231T1 in 'src\GC1231T1.pas' {GC1231S1},
  GC1230T2 in 'src\GC1230T2.pas' {GC1230S2},
  GC1231T in 'src\GC1231T.pas' {GC1231S},
  GC1250T in 'src\GC1250T.pas' {GC1250S},
  GC1270T1 in 'src\GC1270T1.pas' {GC1270S1},
  GC1270T2 in 'src\GC1270T2.pas' {GC1270S2},
  GC1270T3 in 'src\GC1270T3.pas' {GC1270S3},
  GC1280T in 'src\GC1280T.pas' {GC1280S},
  GC3410T in 'src\GC3410T.pas' {GC3410S},
  GC3420T1 in 'src\GC3420T1.pas' {GC3420S1},
  GC3420T in 'src\GC3420T.pas' {GC3420S},
  GC3430T in 'src\GC3430T.pas' {GC3430S},
  GC3510T in 'src\GC3510T.pas' {GC3510S},
  GC3520T1 in 'src\GC3520T1.pas' {GC3520S1},
  GC3520T in 'src\GC3520T.pas' {GC3520S},
  GC3530T in 'src\GC3530T.pas' {GC3530S},
  GC4100T in 'src\GC4100T.pas' {GC4100S},
  GC4300T1 in 'src\GC4300T1.pas' {GC4300S1},
  GC4300T in 'src\GC4300T.pas' {GC4300S},
  GC9020T1 in 'src\GC9020T1.pas' {GC9020S1},
  GC4500T1 in 'src\GC4500T1.pas' {GC4500S1},
  GC4500T in 'src\GC4500T.pas' {GC4500S},
  GC4510T in 'src\GC4510T.pas' {GC4510S},
  GC4600T in 'src\GC4600T.pas' {GC4600S},
  //GC8000T in 'src\GC8000T.pas' {GC8000S}, //2024.04.25
  GC9000T1 in 'src\GC9000T1.pas' {GC9000S1},
  GC9000T in 'src\GC9000T.pas' {GC9000S},
  GC9003T in 'src\GC9003T.pas' {GC9003S},
  GC9010T1 in 'src\GC9010T1.pas' {GC9010S1},
  GC9010T in 'src\GC9010T.pas' {GC9010S},
  GC9020T in 'src\GC9020T.pas' {GC9020S},
  GCCMNDMT in '..\comm\src\GCCMNDMT.pas' {GCCmnDMS: TDataModule},
  mUtils in '..\comm\pas\mUtils.pas',
  GCCommon in '..\comm\pas\GCCommon.pas',
  GC4600T4 in 'src\GC4600T4.pas' {GC4600S4},
  GC4700T in 'src\GC4700T.pas' {GC4700S},
  GC4700T1 in 'src\GC4700T1.pas' {GC4700S1},
  GC4700T2 in 'src\GC4700T2.pas' {GC4700S2},
  GC6100T in 'src\GC6100T.pas' {GC6100S},
  GC6300T in 'src\GC6300T.pas' {GC6300S},
  GC6500T in 'src\GC6500T.pas' {GC6500S},
  GC6600T in 'src\GC6600T.pas' {GC6600S},
  GC6300T1 in 'src\GC6300T1.pas' {GC6300S1},
  GC6500T1 in 'src\GC6500T1.pas' {GC6500S1},
  GC6600T1 in 'src\GC6600T1.pas' {GC6600S1},
  GC6600T2 in 'src\GC6600T2.pas' {GC6600S2},
  GC1290T in '..\GC3\src\GC1290T.pas' {GC1290S},
  GC1141T in '..\GC3\src\GC1141T.pas' {GC1141S},
  GC1141B in '..\GC3\src\GC1141B.pas' {GC1141R},
  GC1142B in '..\GC3\src\GC1142B.pas' {GC1142R},
  GC1142T in '..\GC3\src\GC1142T.pas' {GC1142S},
  GC3200T2 in '..\GC3\src\GC3200T2.pas' {GC3200S2},
  GC1530T in '..\GC3\src\GC1530T.pas' {GC1530S},
  GC1291T in 'src\GC1291T.pas' {GC1291S},
  GC1900T1 in '..\GC3\src\GC1900T1.pas' {GC1900S1},
  GC1900T4 in '..\GC3\src\GC1900T4.pas' {GC1900S4},
  GC8107T in '..\GC3\src\GC8107T.pas' {GC8107S},
  GC1230T in 'src\GC1230T.pas' {GC1230S},
  GC1230T4 in 'src\GC1230T4.pas' {GC1230S4},
  GC3200T in '..\GC3\src\GC3200T.pas' {GC3200S},
  myQRPrev in '..\comm\src\myQRPrev.pas' {myQRPreview},
  GC1520T in '..\GC3\src\GC1520T.pas' {GC1520S},
  GC8000T in '..\GC3\src\GC8000T.pas' {GC8000S}, //2024.04.25
  GC1260T in '..\GC3\src\GC1260T.pas' {GC1260S},
  GC7DMT in '..\comm\src\GC7DMT.pas' {GC7DMS: TDataModule},
  uBoard in '..\comm\src\uBoard.pas' {frmBoard},
  GCCMUT01 in '..\comm\src\GCCMUT01.pas' {GCCMFT01},
  GC1230T1 in 'src\GC1230T1.pas' {GC1230S1},
  gca_p_30 in '..\comm\pas\gca_p_30.pas',
  gca_p_80 in '..\comm\pas\gca_p_80.pas',
  gca_p_10 in '..\comm\pas\gca_p_10.pas',
  gca_p_21 in '..\comm\pas\gca_p_21.pas',
  gca_p_40 in '..\comm\pas\gca_p_40.pas',
  gca_p_50 in '..\comm\pas\gca_p_50.pas',
  GC1240T in '..\GC3\src\GC1240T.pas' {GC1240S},
  GC2301B in '..\GC3\src\GC2301B.pas' {GC2301R},
  GC2101T in '..\GC3\src\GC2101T.pas' {GC2101S},
  GC2201T in '..\GC3\src\GC2201T.pas' {GC2201S},
  GC2224B in '..\GC3\src\GC2224B.pas' {GC2224R},
  GC9004T in 'src\GC9004T.pas' {GC9004S},
  GC1560T in '..\GC3\src\GC1560T.pas' {GC1560S},
  GC8301T in 'src\GC8301T.pas' {GC8301S},
  GC8100T2 in '..\GC2\src\GC8100T2.pas' {GC8100S2},
  GC8399T in 'src\GC8399T.pas' {GC8399S},
  GC8300T1 in 'src\GC8300T1.pas' {GC8300S1},
  GC8600T in '..\GC2\src\GC8600T.pas' {GC8600S},
  uAppEvents in '..\comm\pas\uAppEvents.pas',
  uError in '..\comm\src\uError.pas' {frmError},
  GC3170T in '..\GC3\src\GC3170T.pas' {GC3170S},
  uLocks in '..\comm\src\uLocks.pas' {frmLock},
  myDialogs in '..\comm\pas\myDialogs.pas',
  GC3132T in '..\GC3\src\GC3132T.pas' {GC3132S},
  GC3130T in '..\GC3\src\GC3130T.pas' {GC3130S},
  GC3120T in '..\GC3\src\GC3120T.pas' {GC3120S},
  GC3100T in '..\GC3\src\GC3100T.pas' {GC3100S},
  GC3140T in '..\GC3\src\GC3140T.pas' {GC3140S},
  GC3110T in '..\GC3\src\GC3110T.pas' {GC3110S},
  GC3150T in '..\GC3\src\GC3150T.pas' {GC3150S},
  GC3190T in '..\GC3\src\GC3190T.pas' {GC3190S},
  GC3160T in '..\GC3\src\GC3160T.pas' {GC3160S},
  GC3220T in '..\GC3\src\GC3220T.pas' {GC3220S},
  GC3210T in '..\GC3\src\GC3210T.pas' {GC3210S},
  GEWait in '..\comm\src\GEWait.pas' {GEWaitFrm},
  GC2203B in '..\GC3\src\GC2203B.pas' {GC2203R},
  GC2204B in '..\GC3\src\GC2204B.pas' {GC2204R},
  GC2205B in '..\GC3\src\GC2205B.pas' {GC2205R},
  GC2209B in '..\GC3\src\GC2209B.pas' {GC2209R},
  GC2225B in '..\GC3\src\GC2225B.pas' {GC2225R},
  GC2226B in '..\GC3\src\GC2226B.pas' {GC2226R},
  GC2202B in '..\GC3\src\GC2202B.pas' {GC2202R},
  GC2221B in '..\GC3\src\GC2221B.pas' {GC2221R},
  GC2210B in '..\GC3\src\GC2210B.pas' {GC2210R},
  GC2211B in '..\GC3\src\GC2211B.pas' {GC2211R},
  GC2412B in '..\GC3\src\GC2412B.pas' {GC2412R},
  GC2413B in '..\GC3\src\GC2413B.pas' {GC2413R},
  GC2415B in '..\GC3\src\GC2415B.pas' {GC2415R},
  GC2416B in '..\GC3\src\GC2416B.pas' {GC2416R},
  GC2417B in '..\GC3\src\GC2417B.pas' {GC2417R},
  GC3131B in '..\GC3\src\GC3131B.pas' {GC3131R},
  GC3132B in '..\GC3\src\GC3132B.pas' {GC3132R},
  GC3132B2 in '..\GC3\src\GC3132B2.pas' {GC3132R2},
  GC3710B in '..\GC3\src\GC3710B.pas' {GC3710R},
  GC3720B in '..\GC3\src\GC3720B.pas' {GC3720R},
  GC3170B in '..\GC3\src\GC3170B.pas' {GC3170R},
  GC3170B2 in '..\GC3\src\GC3170B2.pas' {GC3170R2},
  GC3170B3 in '..\GC3\src\GC3170B3.pas' {GC3170R3},
  GC3730B in '..\GC3\src\GC3730B.pas' {GC3730R},
  GC3780B in '..\GC3\src\GC3780B.pas' {GC3780R},
  GC3750B in '..\GC3\src\GC3750B.pas' {GC3750R},
  GC3760B in '..\GC3\src\GC3760B.pas' {GC3760R},
  GC3740B in '..\GC3\src\GC3740B.pas' {GC3740R},
  GC3200B1 in '..\GC3\src\GC3200B1.pas' {GC3200R1},
  GC3200B4 in '..\GC3\src\GC3200B4.pas' {GC3200R4},
  GC3200B2 in '..\GC3\src\GC3200B2.pas' {GC3200R2},
  GC3200B3 in '..\GC3\src\GC3200B3.pas' {GC3200R3},
  GC3210B in '..\GC3\src\GC3210B.pas' {GC3210R},
  GC3220B in '..\GC3\src\GC3220B.pas' {GC3220R},
  GC3230T in '..\GC3\src\GC3230T.pas' {GC3230S},
  GC3250T in '..\GC3\src\GC3250T.pas' {GC3250S},
  GC8108T in '..\GC3\src\GC8108T.pas' {GC8108S},
  GC1140T in '..\GC3\src\GC1140T.pas' {GC1140S},
  GC1520T1 in '..\GC3\src\GC1520T1.pas' {GC1520S1},
  GC8100T1 in '..\GC2\src\GC8100T1.pas' {GC8100S1},
  GC8100T in '..\GC2\src\GC8100T.pas' {GC8100S},
  GC9001T in '..\GC2\src\GC9001T.pas' {GC9001S},
  GC8200T in '..\GC2\src\GC8200T.pas' {GC8200S},
  GC2000T in '..\GC2\src\GC2000T.pas' {GC2000S},
  GC8200T1 in '..\GC2\src\GC8200T1.pas' {GC8200S1},
  GC8700T1 in '..\GC2\src\GC8700T1.pas' {GC8700S1},
  GC8700T in '..\GC2\src\GC8700T.pas' {GC8700S},
  GC8300T in '..\GC2\src\GC8300T.pas' {GC8300S},
  GC8400T1 in '..\GC2\src\GC8400T1.pas' {GC8400S1},
  GC8400T in '..\GC2\src\GC8400T.pas' {GC8400S},
  GC8500T in '..\GC2\src\GC8500T.pas' {GC8500S},
  GC8800T in '..\GC2\src\GC8800T.pas' {GC8800S},
  GC9100T1 in '..\GC2\src\GC9100T1.pas' {GC9100S1},
  GC9100T in '..\GC2\src\GC9100T.pas' {GC9100S},
  GC9200T in '..\GC2\src\GC9200T.pas' {GC9200S},
  GC8900T1 in '..\GC2\src\GC8900T1.pas' {GC8900S1},
  GC8900T in '..\GC2\src\GC8900T.pas' {GC8900S},
  GC1560B1 in '..\GC3\src\GC1560B1.pas' {GC1560R1},
  GC1900T5 in '..\GC3\src\GC1900T5.pas' {GC1900S5},
  GC1900B1 in '..\GC3\src\GC1900B1.pas' {GC1900R1},
  GC1900B3 in '..\GC3\src\GC1900B3.pas' {GC1900R3},
  GC1900B4 in '..\GC3\src\GC1900B4.pas' {GC1900R4},
  GC1900B5 in '..\GC3\src\GC1900B5.pas' {GC1900R5},
  GC1900B6 in '..\GC3\src\GC1900B6.pas' {GC1900R6},
  GC1900B7 in '..\GC3\src\GC1900B7.pas' {GC1900R7},
  GC1900T3 in '..\GC3\src\GC1900T3.pas' {GC1900S3},
  GC1101T in 'src\GC1101T.pas' {GC1101S},
  GC1101T2 in 'src\GC1101T2.pas' {GC1101S2},
  GC1101T1 in 'src\GC1101T1.pas' {GC1101S1},
  GC2200T in '..\GC3\src\GC2200T.pas' {GC2200S},
  GC2100T in '..\GC3\src\GC2100T.pas' {GC2100S},
  gca_p_20 in '..\comm\pas\gca_p_20.pas',
  GC2201B in '..\GC3\src\GC2201B.pas' {GC2201R},
  GC2302B in '..\GC3\src\GC2302B.pas' {GC2302R},
  GC1255T in 'src\GC1255T.pas' {GC1255S},
  GC9025T in 'src\GC9025T.pas' {GC9025S},
  GC9025T1 in 'src\GC9025T1.pas' {GC9025S1},
  GC1101T21 in 'src\GC1101T21.pas' {GC1101S21},
  GC1900T7 in '..\GC3\src\GC1900T7.pas' {GC1900S7},
  GC1900B8 in '..\GC3\src\GC1900B8.pas' {GC1900R8},
  GC9030T in 'src\GC9030T.pas' {GC9030S},
  gca_p_90 in '..\comm\pas\gca_p_90.pas',
  GC1900T8 in 'src\GC1900T8.pas' {GC1900S8},
  GCUAUTOOCS in '..\GC7\src\GCUAUTOOCS.pas' {GCFAUTOOCS},
  GC1101T22 in 'src\GC1101T22.pas' {Form4},
  GC1281T in 'src\GC1281T.pas' {GC1281S},
  GC8100T2N in '..\GC2\src\GC8100T2N.pas' {GC8100S2N},
  GC8300T2N in '..\GC2\src\GC8300T2N.pas' {GC8300S2N},
  GC8300T2M in '..\GC2\src\GC8300T2M.pas' {GC8300S2M},
  GC8300CT in 'src\GC8300CT.pas' {GC8300S1C};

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


   {2008-08-25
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
  if not DupRunChk('TGC1000S') then exit;

  EnvironmentChecking;

  Application.Initialize;
  LoggerInitialize(LOGGERDLL);
  SetPropertyConfigure(pChar(ExtractFilePath(Application.ExeName)+'..\cfg\GC1.property'));

          DateSeparator := '-';
          ShortDateFormat := 'yyyy-MM-dd';
          LongDateFormat  := 'yyyy-MM-dd tt';
          ShortTimeFormat := 'HH:nn:ss';
          LongTimeFormat  := 'HH:nn:ss';

          Application.UpdateFormatSettings := False;



  if (Logger = Nil) then begin
    ShowMessage('Logger 정보를 초기화 하지 못하였습니다.');
    Application.Terminate;
    Exit;
  end;

  Application.CreateForm(TDM, DM);
  if (DM.Connect()){ and (OraDM.Connect())} then begin
    Application.CreateForm(TGCCmnDMS, GCCmnDMS);
    Application.CreateForm(TGC7DMS, GC7DMS);
    Application.CreateForm(TGC1000S, GC1000S);
    Application.Run;
  end;
end.

