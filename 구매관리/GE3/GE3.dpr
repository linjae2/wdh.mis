program GE3;

uses
  Forms,
  Windows,
  Dialogs,
  SysUtils,
  VerCheckTimer in '..\common\pas\VerCheckTimer.pas',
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
  GE2107T0 in '..\GE1\src\GE2107T0.pas' {GE2107S0},
  GE2105T0 in '..\GE1\src\GE2105T0.pas' {GE2105S0},
  GE2104T0 in '..\GE1\src\GE2104T0.pas' {GE2104S0},
  GE2103T0 in '..\GE1\src\GE2103T0.pas' {GE2103S0},
  GE3306T0 in '..\GE1\src\GE3306T0.pas' {GE3306S0},
  GE8102T0 in '..\GE1\src\GE8102T0.pas' {GE8102S0},
  GE2401B0 in '..\GE3\src\GE2401B0.pas' {GE2401R0},
  GE2101T0 in '..\GE1\src\GE2101T0.pas' {GE2101S0},
  GE8206T0 in '..\GE1\src\GE8206T0.pas' {GE8206S0},
  GE2108T0 in '..\GE1\src\GE2108T0.pas' {GE2108S0},
  GE2102T0 in '..\GE1\src\GE2102T0.pas' {GE2102S0},
  GE2402B1 in '..\GE1\src\GE2402B1.pas' {GE2402R1},
  Progress in '..\GE1\src\Progress.pas' {frmProgress},
  Main in 'src\Main.pas' {GMAIN},
  myDialogs in '..\common\pas\myDialogs.pas',
  uMtrType in '..\common\pas\uMtrType.pas',
  uMtrSql in '..\common\pas\uMtrSql.pas',
  GE8304T0 in '..\GE1\src\GE8304T0.pas' {GE8304S0},
  GE8304B0 in '..\GE1\src\ge8304b0.pas' {GE8304R0},
  GC8000T in '..\GE1\src\GC8000T.pas' {GC8000S},
  GE8201T0 in '..\GE1\src\GE8201T0.pas' {GE8201S0},
  GE4105T1 in '..\GE1\src\GE4105T1.pas' {GE4105S1},
  GWFuncs in '..\common\pas\GWFuncs.pas',
  myQRPrev in '..\common\SRC\myQRPrev.pas' {myQRPreview},
  uAppEvents in '..\common\pas\uAppEvents.pas',
  uError in '..\common\src\uError.pas' {frmError},
  GEUTIL01 in '..\common\src\GEUTIL01.pas' {GEUTIL01F},
  ge1_ez_module in '..\common\pas\ge1_ez_module.pas',
  ge1_t_07_c in '..\common\pas\ge1_t_07_c.pas',
  GE2108B0 in '..\GE1\src\GE2108B0.pas' {GE2108R0},
  GE2105T0_D in 'src\GE2105T0_D.pas' {GE2105S0_D},
  GE8207T0 in '..\GE0\src\GE8207T0.pas' {GE8207S0},
  uDM in '..\common\src\uDM.pas' {DM: TDataModule},
  GE8204T0 in '..\GE5\src\GE8204T0.pas' {GE8204S0},
  GE8102TN in '..\GE1\src\GE8102TN.pas' {GE8102SN};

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
      s_DeptCd := ParamStr(3);
   end
   else
   begin
      MessageDlg('로그인 화면을 통해서 사용하십시요.', MTWARNING, [mbOK], 0);
      Application.Terminate;
      Exit;
   end;

   if not gbDebug and                             // 개발실 ip주소이고..
   (s_UserID <> gsAdmin) and                      // 사용자 아이디가 us001이 아니고..
   (uppercase(DataBaseString_Returnn_Value) <> 'MIS') then // 데이터베이스가 정규가 아니면..
   begin
      showmessage('Server환경이 개발환경입니다.' + #13#10 + '개발실 문의 바랍니다. (내선번호 : 3360, 0935) ');
      Application.Terminate;
      Exit;
   end;

end;

begin
   EnvironmentChecking;

   ShowWait(4);
   Application.ProcessMessages;
   Application.Initialize;
   Application.Title := '사용부서 구매요구관리';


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
    Application.CreateForm(TGEUTIL01F, GEUTIL01F);
    Application.CreateForm(TGE2108R0, GE2108R0);
    Application.CreateForm(TGE2105S0_D, GE2105S0_D);
    s_DeptCd := GetDept(s_UserId);
    HideWait;
    Application.Run;
  end;


end.

