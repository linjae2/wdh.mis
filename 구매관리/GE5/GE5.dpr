program GE5;

uses
  Windows,
  SysUtils,
  Messages,
  Forms,
  Dialogs,
  DebugPrint in '..\..\..\pkg\DebugPrint.pas',
  uLogger in '..\..\..\pkg\snudh\uLogger.pas',
  uExWatcher in '..\..\..\pkg\snudh\uExWatcher.pas',
  uDM in '..\common\src\uDM.pas' {DM: TDataModule},
  VerCheckTimer in '..\..\예산회계\comm\pas\VerCheckTimer.pas',
  uMtrType in '..\common\pas\uMtrType.pas',
  uMtrSql in '..\common\pas\uMtrSql.pas',
  Main5 in 'src\Main5.pas' {GMAIN5},
  GE1105T0 in 'src\GE1105T0.pas' {GE1105S0},
  GE8206T1 in 'src\GE8206T1.pas' {GE8206S1},
  GE8206T0 in 'src\GE8206T0.pas' {GE8206S0},
  GE8204T0 in 'src\GE8204T0.pas' {GE8204S0},
  GE8204T1 in 'src\GE8204T1.pas' {GE8204S1},
  GE1101T1 in 'src\GE1101T1.pas' {GE1101S1},
  GE1103T0 in 'src\GE1103T0.pas' {GE1103S0},
  GE8104T0 in 'src\GE8104T0.pas' {GE8104S0},
  GE1105B0 in 'src\GE1105B0.pas' {GE1105R0},
  GE5402T1 in 'src\GE5402T1.pas' {GE5402S1},
  GE5402B0 in 'src\GE5402B0.pas' {GE5402R0},
  GE5402B4 in 'src\GE5402B4.pas' {GE5402R4},
  GE5402B3 in 'src\GE5402b3.pas' {GE5402R3},
  GE5402B2 in 'src\GE5402b2.pas' {GE5402R2},
  GE4415T0 in 'src\GE4415t0.pas' {GE4415S0},
  GE5403T0 in 'src\GE5403T0.pas' {GE5403S0},
  ge5403B0 in 'src\ge5403B0.pas' {GE5403R0},
  GE5201T1 in 'src\GE5201T1.pas' {GE5201S1},
  GeFunc in '..\common\pas\GeFunc.pas',
  DBT9 in '..\common\src\DBT9.pas' {DM9: TDataModule},
  DBT0 in '..\common\src\DBT0.pas' {DM0: TDataModule},
  DBT1 in '..\common\src\DBT1.pas' {DM1: TDataModule},
  DBT2 in '..\common\src\DBT2.pas' {DM2: TDataModule},
  DBT3 in '..\common\src\DBT3.pas' {DM3: TDataModule},
  DBT4 in '..\common\src\DBT4.pas' {DM4: TDataModule},
  DBT7 in '..\common\src\DBT7.pas' {DM7: TDataModule},
  GEPassword in '..\common\src\GEPassword.pas' {frmPassword},
  GeCommon in '..\common\pas\GeCommon.pas',
  GEgValue in '..\common\pas\GEgValue.pas',
  GEPassword1 in '..\common\src\GEPassword1.pas' {frmPassword1},
  ge2_t_02_c in '..\common\pas\ge2_t_02_c.pas',
  ge2_t_03_c in '..\common\pas\ge2_t_03_c.pas',
  ge2_t_04_c in '..\common\pas\ge2_t_04_c.pas',
  GE5205T0 in 'src\GE5205T0.pas' {GE5205S0},
  ge2_t_11_c in '..\common\pas\ge2_t_11_c.pas',
  GE5104T1 in 'src\GE5104T1.pas' {GE5104S1},
  ge2_t_07_c in '..\common\pas\ge2_t_07_c.pas',
  ge2_t_08_c in '..\common\pas\ge2_t_08_c.pas',
  GE5203T0 in 'src\GE5203T0.pas' {GE5203S0},
  ge2_t_06_c in '..\common\pas\ge2_t_06_c.pas',
  GE5301T0 in 'src\GE5301T0.pas' {GE5301S0},
  GE5702T0 in 'src\GE5702T0.pas' {GE5702S0},
  GE4407T1 in '..\GE1\src\GE4407T1.pas' {GE4407S1},
  GE4405T1 in '..\GE1\src\GE4405T1.pas' {GE4405S1},
  GEWait in '..\common\src\GEWait.pas' {GEWaitFrm},
  GE5104T0 in 'src\GE5104T0.pas' {GE5104S0},
  GE5105T1 in 'src\GE5105T1.pas' {GE5105S1},
  GE4408T0 in '..\GE2\src\GE4408T0.pas' {GE4408S0},
  GE1101T0 in 'src\GE1101T0.pas' {GE1101S0},
  GE5102T0 in 'src\GE5102T0.pas' {GE5102S0},
  GE1107B1 in 'src\GE1107B1.pas' {GE1107R1},
  GE1107B0 in 'src\GE1107B0.pas' {GE1107R0},
  GE8301T0 in '..\GE1\src\GE8301T0.pas' {GE8301S0},
  GE8301B0 in '..\GE1\src\GE8301B0.pas' {GE8301R0},
  uBoard in '..\common\src\uBoard.pas' {frmBoard},
  GE1107T0 in 'src\GE1107T0.pas' {GE1107S0},
  GC8000T in '..\GE1\src\GC8000T.pas' {GC8000S},
  GWFuncs in '..\common\pas\GWFuncs.pas',
  myQRPrev in '..\common\src\myQRPrev.pas' {myQRPreview},
  myDialogs in '..\common\pas\myDialogs.pas',
  uAppEvents in '..\common\pas\uAppEvents.pas',
  uError in '..\common\src\uError.pas' {frmError},
  GEUTIL01 in '..\common\src\GEUTIL01.pas' {GEUTIL01F},
  GE1107B2 in 'src\GE1107B2.pas' {GE1107R2},
  GE1103B0 in 'src\GE1103B0.pas' {GE1103R0},
  GE5205B0 in 'src\GE5205B0.pas' {GE5205R0},
  GE5104B0 in 'src\GE5104B0.pas' {GE5104R0},
  GE5302T0 in 'src\GE5302t0.pas' {GE5302S0},
  GE5502B0 in 'src\GE5502B0.pas' {GE5502R0},
  GE5102T1 in 'src\GE5102T1.pas' {GE5102S1},
  GE1105T1 in 'src\GE1105T1.pas' {GE1105S1},
  CheckDBGrid in '..\common\src\CheckDBGrid.pas',
  GE8204TN in 'src\GE8204TN.pas' {GE8204SN};

{$R *.RES}
var
   hWnd: THandle;
   rv: Integer;
   msg: array[0..100] of char;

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

   if not gbDebug and                             // 개발실 ip주소이고..
   (s_UserID <> gsAdmin) and                      // 사용자 아이디가 us001이 아니고..
   (uppercase(DataBaseString_Returnn_Value) <> 'JMIS') then // 데이터베이스가 정규가 아니면..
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
  LoggerInitialize(LOGGERDLL);
  if (Logger = Nil) then begin
    ShowMessage('Logger 정보를 초기화 하지 못하였습니다.');
    Application.Terminate;
    Exit;
  end;


  Application.HintPause := 1;
  Application.Title := '사용부서 물품관리';
  Application.CreateForm(TDM, DM);
  if (DM.Connect()) then begin
    Application.CreateForm(TDM0, DM0);
    Application.CreateForm(TDM1, DM1);
    Application.CreateForm(TDM2, DM2);
    Application.CreateForm(TDM3, DM3);
    Application.CreateForm(TDM4, DM4);
    Application.CreateForm(TDM7, DM7);
    Application.CreateForm(TDM9, DM9);
    Application.CreateForm(TGMAIN5, GMAIN5);
    s_WDeptCD := GetWorkDept(s_UserId, s_DeptCd);
    //s_DeptCd := GetDept(s_UserId);

    Application.Run;
  end;
  Application.Terminate;
end.

