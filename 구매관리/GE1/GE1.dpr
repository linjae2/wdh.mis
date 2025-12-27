program GE1;

uses
  Forms,
  Windows,
  Dialogs,
  SysUtils,
  VerCheckTimer in '..\..\예산회계\comm\pas\VerCheckTimer.pas',
  DebugPrint in '..\..\..\pkg\DebugPrint.pas',
  uLogger in '..\..\..\pkg\snudh\uLogger.pas',
  uExWatcher in '..\..\..\pkg\snudh\uExWatcher.pas',
  uDM in '..\common\src\uDM.pas' {DM: TDataModule},
  uMtrType in '..\common\pas\uMtrType.pas',
  uMtrSql in '..\common\pas\uMtrSql.pas',
  Main in 'src\Main.pas' {GMAIN},
  myDialogs in '..\common\pas\myDialogs.pas',
  GeFunc in '..\common\pas\GeFunc.pas',
  GEWait in '..\common\src\GEWait.pas',
  GECommon in '..\common\pas\GECommon.pas',
  GePassword in '..\common\src\GePassword.pas' {frmPassword},
  GEPassword1 in '..\common\src\GEPassword1.pas' {frmPassword1},
  GEgValue in '..\common\pas\GEgValue.pas',
  DBT0 in '..\common\src\DBT0.pas' {DM0: TDataModule},
  DBT1 in '..\common\src\DBT1.pas' {DM1: TDataModule},
  DBT2 in '..\common\src\DBT2.pas' {DM2: TDataModule},
  DBT3 in '..\common\src\DBT3.pas' {DM3: TDataModule},
  DBT4 in '..\common\src\DBT4.pas' {DM4: TDataModule},
  DBT7 in '..\common\src\DBT7.pas' {DM7: TDataModule},
  DBT9 in '..\common\src\DBT9.pas' {DM9: TDataModule},
  ge1_t_01_c in '..\common\pas\ge1_t_01_c.pas',
  ge1_t_02_c in '..\common\pas\ge1_t_02_c.pas',
  ge1_t_03_c in '..\common\pas\ge1_t_03_c.pas',
  ge1_t_04_c in '..\common\pas\ge1_t_04_c.pas',
  ge1_t_05_c in '..\common\pas\ge1_t_05_c.pas',
  ge1_t_06_c in '..\common\pas\ge1_t_06_c.pas',
  ge1_t_09_c in '..\common\pas\ge1_t_09_c.pas',
  GE1107B0 in 'src\GE1107B0.pas' {GE1107R0},
  GE1107B1 in 'src\GE1107B1.pas' {GE1107R1},
  GE2201T0 in 'src\GE2201T0.pas' {GE2201S0},
  uGE2201S1 in 'src\uGE2201S1.pas' {GE2201S1},
  GE2202B0 in 'src\GE2202B0.pas' {GE2202R0},
  GE2202T0 in 'src\GE2202T0.pas' {GE2202S0},
  GE2203T0 in 'src\GE2203T0.pas' {GE2203S0},
  GE2203B0 in 'src\GE2203B0.pas' {GE2203R0},
  GE4101T0 in 'src\GE4101T0.pas' {GE4101S0},
  GE4101B0 in 'src\GE4101B0.pas' {GE4101R0},
  GE4102T0 in 'src\GE4102T0.pas' {GE4102S0},
  GE4106T0 in 'src\GE4106T0.pas' {GE4106S0},
  GE4107T0 in 'src\GE4107T0.pas' {GE4107S0},
  GE8101T0 in 'src\GE8101T0.pas' {GE8101S0},
  GE8102T0 in 'src\GE8102T0.pas' {GE8102S0},
  GE8103T0 in 'src\GE8103T0.pas' {GE8103S0},
  GE8105T0 in 'src\GE8105T0.pas' {GE8105S0},
  GE8106T0 in 'src\GE8106T0.pas' {GE8106S0},
  GE8108T0 in 'src\GE8108T0.pas' {GE8108S0},
  GE8109T0 in 'src\GE8109T0.pas' {GE8109S0},
  GE8111T0 in 'src\GE8111T0.pas' {GE8111S0},
  GE8112T0 in 'src\GE8112T0.pas' {GE8112S0},
  GE8115T0 in 'src\GE8115T0.pas' {GE8115S0},
  GE8202T0 in 'src\GE8202T0.pas' {GE8202S0},
  GE8203T0 in 'src\GE8203T0.pas' {GE8203S0},
  GE8206T0 in 'src\GE8206T0.pas' {GE8206S0},
  GE8220T0 in 'src\GE8220T0.pas' {GE8220S0},
  GE8301T0 in 'src\GE8301T0.pas' {GE8301S0},
  GE8301B0 in 'src\GE8301B0.pas' {GE8301R0},
  GE8303T0 in 'src\GE8303T0.pas' {GE8303S0},
  GE8303B0 in 'src\GE8303B0.pas' {GE8303R0},
  GE8304T0 in 'src\GE8304T0.pas' {GE8304S0},
  GE8304B0 in 'src\ge8304b0.pas' {GE8304R0},
  GE4104T0 in 'src\GE4104T0.pas' {GE4104S0},
  GE4202T0 in 'src\GE4202T0.pas' {GE4202S0},
  GE4405T1 in 'src\GE4405T1.pas' {GE4405S1},
  GE4407T1 in 'src\GE4407T1.pas' {GE4407S1},
  GE4406T1 in 'src\GE4406T1.pas' {GE4406S1},
  GE4416T0 in 'src\GE4416T0.pas' {GE4416S0},
  GE4409T1 in 'src\GE4409T1.pas' {GE4409S1},
  GE4408T1 in 'src\GE4408T1.pas' {GE4408S1},
  GE4414T1 in 'src\GE4414T1.pas' {GE4414S1},
  GE4403T0 in 'src\GE4403T0.pas' {GE4403S0},
  GE4401T0 in 'src\GE4401T0.pas' {GE4401S0},
  GE4503T0 in 'src\GE4503T0.pas' {GE4503S0},
  GE4506T0 in 'src\GE4506T0.pas' {GE4506S0},
  GE5605T0 in 'src\GE5605T0.pas' {GE5605S0},
  GE4502T0 in 'src\ge4502t0.pas' {GE4502S0},
  GE4609T0 in 'src\GE4609T0.pas' {GE4609S0},
  GE4601T0 in 'src\GE4601T0.pas' {GE4601S0},
  GE4602T0 in 'src\GE4602T0.pas' {GE4602S0},
  GE4605T0 in 'src\GE4605T0.pas' {GE4605S0},
  GE4607T0 in 'src\GE4607T0.pas' {GE4607S0},
  GE4629T0 in 'src\GE4629T0.pas' {GE4629S0},
  GE4627T0 in 'src\GE4627T0.pas' {GE4627S0},
  GE9999T0 in 'src\GE9999T0.pas' {GE9999S0},
  MonAveUseT0 in 'src\MonAveUseT0.pas' {MonAveUseS0},
  GE8302T0 in 'src\GE8302T0.pas' {GE8302S0},
  GE8302B0 in 'src\GE8302B0.pas' {GE8302R0},
  GE2101T0 in 'src\GE2101T0.pas' {GE2101S0},
  GE2102T0 in 'src\GE2102T0.pas' {GE2102S0},
  GE2302T0 in 'src\GE2302T0.pas' {GE2302S0},
  GE2403B0 in 'src\GE2403B0.pas' {GE2403R0},
  GE2403T0 in 'src\GE2403T0.pas' {GE2403S0},
  GE2107T0 in 'src\GE2107T0.pas' {GE2107S0},
  GE2105T1 in 'src\GE2105T1.pas' {GE2105S1},
  GE2104T0 in 'src\GE2104T0.pas' {GE2104S0},
  GE2103T0 in 'src\GE2103T0.pas' {GE2103S0},
  GE3306T0 in 'src\GE3306T0.pas' {GE3306S0},
  GE8207T0 in '..\GE0\src\GE8207T0.pas' {GE8207S0},
  GE4615T0 in 'src\GE4615T0.pas' {GE4615S0},
  GE2404T0 in 'src\GE2404T0.pas' {GE2404S0},
  GE4410T1 in 'src\GE4410T1.pas' {GE4410S1},
  GE4413T1 in 'src\GE4413T1.pas' {GE4413S1},
  GE4630T0 in 'src\GE4630T0.pas' {GE4630S0},
  GE4606T1 in 'src\GE4606T1.pas' {GE4606S1},
  GE4614T0 in 'src\GE4614T0.pas' {GE4614S0},
  GE4620T0 in 'src\GE4620T0.pas' {GE4620S0},
  GE4603T0 in 'src\GE4603T0.pas' {GE4603S0},
  GE4611T0 in 'src\GE4611T0.pas' {GE4611S0},
  GE4604T0 in 'src\GE4604T0.pas' {GE4604S0},
  GE4631T0 in 'src\GE4631T0.pas' {GE4631S0},
  GE4610T0 in 'src\GE4610T0.pas' {GE4610S0},
  GE4617T0 in 'src\GE4617T0.pas' {GE4617S0},
  GE4618T0 in 'src\GE4618T0.pas' {GE4618S0},
  GE4619T0 in 'src\GE4619T0.pas' {GE4619S0},
  GE4623T0 in 'src\GE4623T0.pas' {GE4623S0},
  GE4624T0 in 'src\GE4624T0.pas' {GE4624S0},
  GE4625T0 in 'src\GE4625T0.pas' {GE4625S0},
  GE4635T0 in 'src\GE4635T0.pas' {GE4635S0},
  GE4505T1 in 'src\GE4505T1.pas' {GE4505S1},
  GE4104T1 in 'src\GE4104t1.pas' {GE4104S1},
  GE3513T0 in 'src\GE3513T0.pas' {GE3513S0},
  ge1_ez_module in '..\common\pas\ge1_ez_module.pas',
  GE2303T0 in 'src\GE2303T0.pas' {GE2303S0},
  GE4411T1 in 'src\GE4411T1.pas' {GE4411S1},
  GE4502T1 in 'src\GE4502T1.pas' {GE4502S1},
  GE2108T0 in 'src\GE2108T0.pas' {GE2108S0},
  ge0_t_01_c in '..\common\pas\ge0_t_01_c.pas',
  GE9101T0 in 'src\GE9101T0.pas' {GE9101S0},
  GE9104T1 in 'src\GE9104T1.pas' {GE9104S1},
  GE9104B2 in 'src\GE9104B2.pas' {GE9104R2},
  GE9106T0 in 'src\GE9106T0.pas' {GE9106S0},
  ge2_t_07_c in '..\common\pas\ge2_t_07_c.pas',
  ge1_t_07_c in '..\common\pas\ge1_t_07_c.pas',
  GE9103T0 in 'src\GE9103T0.pas' {GE9103S0},
  GE9104T0 in 'src\GE9104T0.pas' {GE9104S0},
  GE9110T0 in 'src\GE9110T0.pas' {GE9110S0},
  GE9501T0 in 'src\GE9501T0.pas' {GE9501S0},
  Progress in 'src\Progress.pas' {frmProgress},
  GE4504T0 in 'src\GE4504T0.pas' {GE4504S0},
  GC8000T in 'src\GC8000T.pas' {GC8000S},
  GE8204T0 in '..\GE5\src\GE8204T0.pas' {GE8204S0},
  GE4507T0 in 'src\GE4507T0.pas' {GE4507S0},
  GE4507B0 in 'src\GE4507B0.pas' {GE4507R0},
  GE4105T1 in 'src\GE4105T1.pas' {GE4105S1},
  GE4105T0 in 'src\GE4105T0.pas' {GE4105S0},
  GE2105T0 in 'src\GE2105T0.pas' {GE2105S0},
  GE2303T2 in 'src\GE2303T2.pas' {GE2303S2},
  GE5220T0 in 'src\GE5220T0.pas' {GE5220S0},
  GE5220B0 in 'src\GE5220B0.pas' {GE5220R0},
  GE4102T3 in 'src\GE4102T3.pas' {GE4102S3},
  GE4102B3 in 'src\GE4102B3.pas' {GE4102R3},
  GE4502B0 in 'src\ge4502b0.pas' {GE4502R0},
  GE5601B1 in 'src\GE5601B1.pas' {GE5601R1},
  GE4609T1 in 'src\GE4609T1.pas' {GE4609S1},
  GE4609B1 in 'src\GE4609B1.pas' {GE4609R1},
  GE2402B1 in 'src\GE2402B1.pas' {GE2402R1},
  GE4506B0 in 'src\GE4506B0.pas' {GE4506R0},
  GE2401B0 in 'src\GE2401B0.pas' {GE2401R0},
  uBoard in '..\common\src\uBoard.pas' {frmBoard},
  GEUTIL01 in '..\common\src\GEUTIL01.pas' {GEUTIL01F},
  GE2105T0_D in '..\GE3\src\GE2105T0_D.pas' {GE2105S0_D},
  GWFuncs in '..\common\pas\GWFuncs.pas',
  myQRPrev in '..\common\src\myQRPrev.pas' {myQRPreview},
  GE4503B0 in 'src\GE4503B0.pas' {GE4503R0},
  GE4504B0 in 'src\GE4504B0.pas' {GE4504R0},
  uAppEvents in '..\common\pas\uAppEvents.pas',
  uError in '..\common\src\uError.pas' {frmError},
  frmMainT2_2 in 'src\frmMainT2_2.pas' {frmMain2_2},
  frmMainT1 in 'src\frmMainT1.pas' {frmMain2},
  GE5604T0 in 'src\GE5604T0.pas' {GE5604S0},
  GE5508T0 in 'src\GE5508T0.pas' {GE5508S0},
  GE5508B0 in 'src\GE5508B0.pas' {GE5508R0},
  GE5604B0 in 'src\GE5604B0.pas' {GE5604R0},
  GE4505B0 in 'src\GE4505B0.pas' {GE4505R0},
  GE4505B1 in 'src\GE4505B1.pas' {GE4505R1},
  GE8201T0 in 'src\GE8201T0.pas' {GE8201S0},
  GE4102B0 in 'src\GE4102B0.pas' {GE4102R0},
  GE4103T0 in 'src\GE4103T0.pas' {GE4103S0},
  GE4103T1 in 'src\GE4103T1.pas' {GE4103S1},
  GE4103B0 in 'src\GE4103B0.pas' {GE4103R0},
  GE4103B1 in 'src\GE4103B1.pas' {GE4103R1},
  GE4103B2 in 'src\GE4103B2.pas' {GE4103R2},
  GE4103B3 in 'src\GE4103B3.pas' {GE4103R3},
  GE4403B0 in 'src\GE4403B0.pas' {GE4403R0},
  GE4501B0 in 'src\GE4501B0.pas' {GE4501R0},
  GE4601B0 in 'src\GE4601B0.pas' {GE4601R0},
  GE4605B0 in 'src\GE4605B0.pas' {GE4605R0},
  GE4627B0 in 'src\GE4627B0.pas' {GE4627R0},
  GE4602B0 in 'src\GE4602B0.pas' {GE4602R0},
  GE4609B0 in 'src\GE4609B0.pas' {GE4609R0},
  GE4629B0 in 'src\GE4629B0.pas' {GE4629R0},
  GE4607B0 in 'src\GE4607B0.pas' {GE4607R0},
  GE4508T0 in 'src\GE4508T0.pas' {GE4508S0},
  GE4508B0 in 'src\GE4508B0.pas' {GE4508R0},
  GE4508B1 in 'src\GE4508b1.pas' {GE4508R1},
  GE4509T in 'src\GE4509T.pas' {GE4509S},
  GE4509B0 in 'src\GE4509B0.pas' {GE4509R0},
  ge4502b1 in 'src\ge4502b1.pas' {GE4502R1},
  ge4502b2 in 'src\ge4502b2.pas' {GE4502R2},
  frmMainT0 in 'src\frmMainT0.pas' {frmMain},
  GE8116T0 in 'src\GE8116T0.pas' {GE8116S0},
  GE2108B0 in 'src\GE2108B0.pas' {GE2108R0},
  GE4615B0 in 'src\GE4615B0.pas' {GE4615R0},
  GE2404B0 in 'src\GE2404B0.pas' {GE2404R0},
  GE4630B0 in 'src\GE4630B0.pas' {GE4630R0},
  GE4614B0 in 'src\GE4614B0.pas' {GE4614R0},
  GE4620B0 in 'src\GE4620B0.pas' {GE4620R0},
  GE4603B0 in 'src\GE4603B0.pas' {GE4603R0},
  GE4603B2 in 'src\GE4603B2.pas' {GE4603R2},
  GE4604B0 in 'src\GE4604B0.pas' {GE4604R0},
  GE4631B0 in 'src\GE4631B0.pas' {GE4631R0},
  GE4610B0 in 'src\GE4610B0.pas' {GE4610R0},
  GE4638T0 in 'src\GE4638T0.pas' {GE4638S0},
  GE4638B0 in 'src\GE4638B0.pas' {GE4638R0},
  GE4637T0 in 'src\GE4637T0.pas' {GE4637S0},
  GE4637B0 in 'src\GE4637B0.pas' {GE4637R0},
  GE4639T0 in 'src\GE4639T0.pas' {GE4639S0},
  GE4639B0 in 'src\GE4639B0.pas' {GE4639R0},
  GE4640T0 in 'src\GE4640T0.pas' {GE4640S0},
  GE4640B0 in 'src\GE4640B0.pas' {GE4640R0},
  GE4642T0 in 'src\GE4642T0.pas' {GE4642S0},
  GE4642B0 in 'src\GE4642B0.pas' {GE4642R0},
  GE4617B0 in 'src\GE4617B0.pas' {GE4617R0},
  GE4618B0 in 'src\GE4618B0.pas' {GE4618R0},
  GE4619B0 in 'src\GE4619B0.pas' {GE4619R0},
  GE4623B0 in 'src\GE4623B0.pas' {GE4623R0},
  GE4624B0 in 'src\GE4624B0.pas' {GE4624R0},
  GE4625B0 in 'src\GE4625B0.pas' {GE4625R0},
  GE4635B0 in 'src\GE4635B0.pas' {GE4635R0},
  GE3513B0 in 'src\GE3513B0.pas' {GE3513R0},
  GE9103B0 in 'src\GE9103B0.pas' {GE9103R0},
  GE9104B0 in 'src\GE9104B0.pas' {GE9104R0},
  GE9104B1 in 'src\GE9104B1.pas' {GE9104R1},
  GE9501B0 in 'src\GE9501B0.pas' {GE9501R0},
  GE4615B1 in 'src\GE4615B1.pas' {GE4615R1},
  GE2405T0 in 'src\GE2405T0.pas' {GE2405S0},
  GE2405B0 in 'src\GE2405B0.pas' {GE2405R0},
  GE4501T0 in 'src\GE4501T0.pas' {GE4501S0},
  GE5404B0 in 'src\GE5404B0.pas' {GE5404R0},
  GE4501B1 in 'src\GE4501B1.pas' {GE4501R1},
  GE4501B2 in 'src\GE4501B2.pas' {GE4501R2},
  GE4503B1 in 'src\GE4503B1.pas' {GE4503R1},
  GE4510T0 in 'src\GE4510T0.pas' {GE4510S0},
  GE4510B0 in 'src\GE4510B0.pas' {GE4510R0},
  GE3303T0 in 'src\GE3303T0.pas' {GE3303S0},
  uGE2201S1_01 in 'src\uGE2201S1_01.pas' {GE2201S1_01},
  uExcelGEBRDEST in 'src\uExcelGEBRDEST.pas' {ExcelGEBRDEST},
  GE9600T0 in 'src\GE9600T0.pas' {GE9600S},
  GE8206T1 in 'src\GE8206T1.pas' {GE8206S1},
  GE9601T0 in 'src\GE9601T0.pas' {GE9601S},
  GE8102TN in 'src\GE8102TN.pas' {GE8102SN},
  OutMonyYearSum in 'src\OutMonyYearSum.pas' {OutMonyYearForm},
  OutMonyYearPrt in 'src\OutMonyYearPrt.pas' {OutMonyYearPrtForm};

{$R *.RES}

var
   MutHandle: THandle = 0;

   //var rv : Integer;
   //var msg : array[0..100] of char;

procedure EnvironmentChecking;
begin
   gbDebug := UserIPExistsINDevIP(GetUserIP);

   if ParamCount >= 2 then
   begin
      s_UserId := ParamStr(1);
      s_PassWord := ParamStr(2);
      s_DeptCD := ParamStr(3);
   end
   else
   begin
      MessageDlg('로그인 화면을 통해서 사용하십시요.', MTWARNING, [mbOK], 0);
      Application.Terminate;
      Exit;
   end;

   if not gbDebug and // 개발실 ip주소이고..
   (s_UserID <> gsAdmin) and // 사용자 아이디가 us001이 아니고..
   (uppercase(DataBaseString_Returnn_Value) <> 'MIS') then // 데이터베이스가 정규가 아니면..
   begin
      showmessage('Server환경이 개발환경입니다.' + #13#10 + '개발실 문의 바랍니다. (내선번호 : 3360, 0935) ');
      Application.Terminate;
      Exit;
   end;

end;

begin
  // 실행시 넘어오는 인수점검및 개발실 아이피점검..
  // 디버깅모드 실행환경등을 설정및 점검한다.
  EnvironmentChecking;

  ShowWait(4);
  Application.ProcessMessages;
  Application.Initialize;
  LoggerInitialize(LOGGERDLL);
  if (Logger = Nil) then begin
    ShowMessage('Logger 정보를 초기화 하지 못하였습니다.');
    Application.Terminate;
    Exit;
  end;

  Application.Title := '재고자산 관리';
  Application.CreateForm(TDM, DM);
  //Application.CreateForm(TExcelGEBRDEST, ExcelGEBRDEST);
  //Application.CreateForm(TOraDM, OraDM);
  if (DM.Connect()){ and (OraDM.Connect())} then begin
    Application.CreateForm(TDM0, DM0);
    Application.CreateForm(TDM1, DM1);
    Application.CreateForm(TDM2, DM2);
    Application.CreateForm(TDM3, DM3);
    Application.CreateForm(TDM4, DM4);
    Application.CreateForm(TDM7, DM7);
    Application.CreateForm(TDM9, DM9);
    Application.CreateForm(TGMAIN, GMAIN);
    //s_DeptCd := GetDept(s_UserId);
    HideWait;
    Application.Run;
  end;
  Application.Terminate;
end.

