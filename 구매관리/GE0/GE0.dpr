program GE0;

{%File 'GE3109s0'}

uses
  Forms,
  Dialogs,
  sysutils,
  VerCheckTimer in '..\..\예산회계\comm\pas\VerCheckTimer.pas',
  DebugPrint in '..\..\..\pkg\DebugPrint.pas',
  uLogger in '..\..\..\pkg\snudh\uLogger.pas',
  uExWatcher in '..\..\..\pkg\snudh\uExWatcher.pas',
  uDM in '..\common\src\uDM.pas' {DM: TDataModule},
  uMtrType in '..\common\pas\uMtrType.pas',
  uMtrSql in '..\common\pas\uMtrSql.pas',
  Main in 'src\Main.pas' {GMAIN},
  myDialogs in '..\common\pas\myDialogs.pas',
  ge2_t_02_c in '..\common\pas\ge2_t_02_c.pas',
  GE8302T0 in '..\GE1\src\GE8302T0.pas' {GE8302S0},
  GE8302B0 in '..\GE1\src\GE8302B0.pas' {GE8302R0},
  GE8112T0 in 'src\GE8112T0.pas' {GE8112S0},
  GE8207T0 in 'src\GE8207T0.pas' {GE8207S0},
  GE8111T0 in 'src\GE8111T0.pas' {GE8111S0},
  GE8203T0 in 'src\GE8203T0.pas' {GE8203S0},
  DBT9 in '..\common\src\DBT9.pas' {DM9: TDataModule},
  DBT0 in '..\common\src\DBT0.pas' {DM0: TDataModule},
  DBT1 in '..\common\src\DBT1.pas' {DM1: TDataModule},
  DBT2 in '..\common\src\DBT2.pas' {DM2: TDataModule},
  DBT3 in '..\common\src\DBT3.pas' {DM3: TDataModule},
  DBT4 in '..\common\src\DBT4.pas' {DM4: TDataModule},
  DBT7 in '..\common\src\DBT7.pas' {DM7: TDataModule},
  GE3406T0 in 'src\GE3406T0.pas' {GE3406S0},
  GE2301T0 in 'src\GE2301T0.pas' {GE2301S0},
  GE8206T0 in '..\GE1\src\GE8206T0.pas' {GE8206S0},
  GE3405T0 in 'src\GE3405T0.pas' {GE3405S0},
  GE3301T0 in 'src\GE3301T0.pas' {GE3301S0},
  GE3308B1 in 'src\GE3308B1.pas' {GE3308R1},
  GE3302T0 in 'src\GE3302T0.pas' {GE3302S0},
  GE3304T0 in 'src\GE3304T0.pas' {GE3304S0},
  GE3305T0 in 'src\GE3305T0.pas' {GE3305S0},
  ge0_t_01_c_1 in '..\common\pas\ge0_t_01_c_1.pas',
  GE3511T0 in 'src\GE3511T0.pas' {GE3511S0},
  GE3307T0 in 'src\GE3307T0.pas' {GE3307S0},
  GE3313T0 in 'src\GE3313T0.pas' {GE3313S0},
  GE3513T0 in 'src\GE3513T0.pas' {GE3513S0},
  GE3110T0 in 'src\GE3110T0.pas' {GE3110S0},
  GE3111T0 in 'src\GE3111T0.pas' {GE3111S0},
  GE8116T0 in 'src\GE8116T0.pas' {GE8116S0},
  GeFunc in '..\common\pas\GeFunc.pas',
  GEPassword in '..\common\src\GEPassword.pas' {frmPassword},
  GEPassword1 in '..\common\src\GEPassword1.pas' {frmPassword1},
  GEWait in '..\common\src\GEWait.pas' {GEWaitFrm},
  GECommon in '..\common\pas\GECommon.pas',
  ge1_t_04_c in '..\common\pas\ge1_t_04_c.pas',
  GE2302T0 in '..\GE1\src\GE2302T0.pas' {GE2302S0},
  GE3101T0 in 'src\GE3101T0.pas' {GE3101S0},
  ge0_t_01_c in '..\common\pas\ge0_t_01_c.pas',
  GEgValue in '..\common\pas\GEgValue.pas',
  GE3103T0 in 'src\GE3103T0.pas' {GE3103S0},
  GE3109T0 in 'src\GE3109T0.pas' {GE3109S0},
  GE3112T0 in 'src\GE3112T0.pas' {GE3112S0},
  GE3113T0 in 'src\GE3113T0.pas' {GE3113S0},
  GE3306T0 in '..\GE1\src\GE3306T0.pas' {GE3306S0},
  GE3507T0 in 'src\GE3507T0.pas' {GE3507S0},
  GE3508T0 in 'src\GE3508T0.pas' {GE3508S0},
  GE3509T0 in 'src\GE3509T0.pas' {GE3509S0},
  GE3510T0 in 'src\GE3510T0.pas' {GE3510S0},
  GE3512T0 in 'src\GE3512T0.pas' {GE3512S0},
  GE3512T1 in 'src\GE3512T1.pas' {GE3512S1},
  GE8202T0 in '..\GE1\src\GE8202T0.pas' {GE8202S0},
  GE4412T0 in 'src\GE4412T0.pas' {GE4412S0},
  GE8108T0 in '..\GE1\src\GE8108T0.pas' {GE8108S0},
  GE3102T0 in 'src\GE3102T0.pas' {GE3102S0},
  GE3104T0 in 'src\GE3104T0.pas' {GE3104S0},
  GE4418T0 in 'src\GE4418T0.pas' {GE4418S0},
  GE3410T0 in 'src\GE3410T0.pas' {GE3410S0},
  GE3105T0 in 'src\GE3105T0.pas' {GE3105S0},
  GE2202T0 in '..\GE1\src\GE2202T0.pas' {GE2202S0},
  GE2202B0 in '..\GE1\src\GE2202B0.pas' {GE2202R0},
  GE2203B0 in '..\GE1\src\ge2203b0.pas' {GE2203R0},
  GE2203T0 in '..\GE1\src\ge2203t0.pas' {GE2203S0},
  MonAveUseT0 in '..\GE1\src\MonAveUseT0.pas' {MonAveUseS0},
  GE3411T0 in 'src\GE3411T0.pas' {GE3411S0},
  GE3106T0 in 'src\GE3106T0.pas' {GE3106S0},
  GE3107T0 in 'src\GE3107T0.pas' {GE3107S0},
  GE3108T0 in 'src\GE3108T0.pas' {GE3108S0},
  GE3401T0 in 'src\GE3401T0.pas' {GE3401S0},
  GE3503T0 in 'src\GE3503T0.pas' {GE3503S0},
  GE3403T0 in 'src\GE3403T0.pas' {GE3403S0},
  GE3501T0 in 'src\GE3501T0.pas' {GE3501S0},
  GE3502T0 in 'src\GE3502T0.pas' {GE3502S0},
  GE3504T0 in 'src\GE3504T0.pas' {GE3504S0},
  GE3505T0 in 'src\GE3505T0.pas' {GE3505S0},
  GE4413T1 in '..\GE1\src\GE4413T1.pas' {GE4413S1},
  GE8105T0 in '..\GE1\src\GE8105T0.pas' {GE8105S0},
  GE8106T0 in '..\GE1\src\GE8106T0.pas' {GE8106S0},
  GE8301T0 in '..\GE1\src\GE8301T0.pas' {GE8301S0},
  GE8301B0 in '..\GE1\src\GE8301B0.pas' {GE8301R0},
  GE8303T0 in '..\GE1\src\GE8303T0.pas' {GE8303S0},
  GE8303B0 in '..\GE1\src\GE8303B0.pas' {GE8303R0},
  GE8304T0 in '..\GE1\src\GE8304T0.pas' {GE8304S0},
  GE8304B0 in '..\GE1\src\GE8304B0.pas' {GE8304R0},
  GE8201T0 in '..\GE1\src\GE8201T0.pas' {GE8201S0},
  uBoard in '..\common\src\uBoard.pas' {frmBoard},
  GEUTIL01 in '..\common\src\GEUTIL01.pas' {GEUTIL01F},
  ge1_t_02_c in '..\common\pas\ge1_t_02_c.pas',
  GWFuncs in '..\common\pas\GWFuncs.pas',
  myQRPrev in '..\common\src\myQRPrev.pas' {myQRPreview},
  GE3113B0 in 'src\GE3113B0.pas' {GE3113R0},
  GE3112B0 in 'src\GE3112B0.pas' {GE3112R0},
  GE3111B0 in 'src\GE3111B0.pas' {GE3111R0},
  uAppEvents in '..\common\pas\uAppEvents.pas',
  uError in '..\common\src\uError.pas',
  GE3512B0 in 'src\GE3512B0.pas' {GE3512R0},
  GE3308B0 in 'src\GE3308B0.pas' {GE3308R0},
  ge0_p_80_c in '..\common\pas\ge0_p_80_c.pas',
  GE3309B0 in 'src\GE3309B0.pas' {GE3309R0},
  GE3309B1 in 'src\GE3309B1.pas' {GE3309R1},
  GE3303T0 in 'src\GE3303T0.pas' {GE3303S0},
  GE3310B0 in 'src\GE3310B0.pas' {GE3310R0},
  GE3310B1 in 'src\GE3310B1.pas' {GE3310R1},
  GE3311B0 in 'src\GE3311B0.pas' {GE3311R0},
  GE3311B1 in 'src\GE3311B1.pas' {GE3311R1},
  GE3312B0 in 'src\GE3312B0.pas' {GE3312R0},
  GE3312B1 in 'src\GE3312B1.pas' {GE3312R1},
  GE3511B0 in 'src\GE3511B0.pas' {GE3511R0},
  GE3513B0 in 'src\GE3513B0.pas' {GE3513R0},
  GE3110B0 in 'src\GE3110B0.pas' {GE3110R0},
  GE3110B1 in 'src\GE3110B1.pas' {GE3110R1},
  GE3110B2 in 'src\GE3110B2.pas' {GE3110R2},
  GE3313B0 in 'src\GE3313B0.pas' {GE3313R0},
  GE3507B0 in 'src\GE3507B0.pas' {GE3507R0},
  GE4411T0 in 'src\GE4411T0.pas' {GE4411S0},
  ge1_ez_module in '..\common\pas\ge1_ez_module.pas',
  GE3503B0 in 'src\GE3503B0.pas' {GE3503R0},
  GE3505B0 in 'src\GE3505B0.pas' {GE3505R0},
  GE3505B1 in 'src\GE3505B1.pas' {GE3505R1},
  GE3503B1 in 'src\GE3503B1.pas' {GE3503R1},
  GE3503B4 in 'src\GE3503B4.pas' {GE3503R4},
  GE3503B2 in 'src\GE3503B2.pas' {GE3503R2},
  GE3503B3 in 'src\GE3503B3.pas' {GE3503R3},
  GE3501B0 in 'src\GE3501B0.pas' {GE3501R0},
  GE3502B0 in 'src\GE3502B0.pas' {GE3502R0},
  GE3514B0 in 'src\GE3514B0.pas' {GE3514R0},
  GE3510B0 in 'src\GE3510B0.pas' {GE3510R0},
  GE3515B0 in 'src\GE3515B0.pas' {GE3515R0},
  GE3508B0 in 'src\GE3508B0.pas' {GE3508R0},
  GE3509B0 in 'src\GE3509B0.pas' {GE3509R0},
  GE3512B1 in 'src\GE3512B1.pas' {GE3512R1},
  GE3504B0 in 'src\GE3504B0.pas' {GE3504R0},
  ge1_t_01_c in '..\common\pas\ge1_t_01_c.pas',
  ge1_t_09_c in '..\common\pas\ge1_t_09_c.pas',
  GE8204T0 in '..\GE5\src\GE8204T0.pas' {GE8204S1},
  GE8204T1 in '..\GE5\src\GE8204T1.pas' {GE8204S1},
  GE1105B0 in '..\GE5\src\GE1105B0.pas' {GE1105R0},
  GE1105T0 in '..\GE5\src\GE1105T0.pas' {GE1105S0},
  GE1107B0 in '..\GE5\src\GE1107B0.pas' {GE1107R0},
  GE1107B2 in '..\GE5\src\GE1107B2.pas' {GE1107R2},
  GE1107B1 in '..\GE5\src\GE1107B1.pas' {GE1107R1},
  GE1101T0 in '..\GE5\src\GE1101T0.pas' {GE1101S0},
  GE1103B0 in '..\GE5\src\GE1103B0.pas' {GE1103R0},
  GE1103T0 in '..\GE5\src\GE1103T0.pas' {GE1103S0},
  GE1107T0 in '..\GE5\src\GE1107T0.pas' {GE1107S0},
  GC8000T in '..\GE1\src\GC8000T.pas' {GC8000S};

{$R *.RES}

procedure EnvironmentChecking;
begin
   gbDebug := UserIPExistsINDevIP(GetUserIP);

   if ParamCount >= 2 then
   begin
      s_UserId := ParamStr(1);
      s_PassWord := ParamStr(2);
   end
   else
   begin
      MessageDlg('로그인 화면을 통해서 사용하십시요.', MTWARNING, [mbOK], 0);
      Application.Terminate;
      Exit;
   end;

   if Not gbDebug and        // 개발실 ip주소이고..
   (s_UserID <> gsAdmin) and                      // 사용자 아이디가 us001이 아니고..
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

   Application.Initialize;
   Application.Title := '구매업무 관리';
  Application.CreateForm(TDM, DM);
  if (DM.Connect()){ and (OraDM.Connect())} then begin
    Application.CreateForm(TDM0, DM0);
    Application.CreateForm(TDM1, DM1);
    Application.CreateForm(TDM2, DM2);
    Application.CreateForm(TDM3, DM3);
    Application.CreateForm(TDM4, DM4);
    Application.CreateForm(TDM7, DM7);
    Application.CreateForm(TDM9, DM9);
    Application.CreateForm(TGMAIN, GMAIN);
    s_DeptCd := GetDept(s_UserId);
    Application.Run;
  end;
   Application.Terminate;
end.

