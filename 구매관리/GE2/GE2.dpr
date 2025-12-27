program GE2;

{%File 'getUSE_MTR_INFO'}
{%File 'ComboItems.Add'}

uses
  Forms,
  SysUtils,
  Dialogs,
  Main in 'src\Main.pas' {GMAIN},
  GEPassword1 in '..\common\src\GEPassword1.pas' {frmPassword1},
  GEPassword in '..\common\src\GEPassword.pas' {frmPassword},
  VerCheckTimer in '..\common\pas\VerCheckTimer.pas',
  DBT0 in '..\common\src\DBT0.pas' {DM0: TDataModule},
  DBT1 in '..\common\src\DBT1.pas' {DM1: TDataModule},
  DBT2 in '..\common\src\DBT2.pas' {DM2: TDataModule},
  DBT3 in '..\common\src\DBT3.pas' {DM3: TDataModule},
  DBT4 in '..\common\src\DBT4.pas' {DM4: TDataModule},
  DBT7 in '..\common\src\DBT7.pas' {DM7: TDataModule},
  DBT9 in '..\common\src\DBT9.pas' {DM9: TDataModule},
  GeCommon in '..\common\pas\GeCommon.pas',
  GeFunc in '..\common\pas\GeFunc.pas',
  GEgValue in '..\common\pas\GEgValue.pas',
  GE1101T0 in '..\GE5\src\GE1101T0.pas' {GE1101S0},
  GE1105T0 in '..\GE5\src\GE1105T0.pas' {GE1105S0},
  GE1105B0 in '..\GE5\src\GE1105B0.pas' {GE1105R0},
  GE1103B0 in '..\GE5\src\GE1103B0.pas' {GE1103R0},
  GE1103T0 in '..\GE5\src\GE1103T0.pas' {GE1103S0},
  GE5205B0 in '..\GE5\src\GE5205B0.pas' {GE5205R0},
  GE5205T0 in '..\GE5\src\GE5205T0.pas' {GE5205S0},
  GE5702T0 in '..\GE5\src\GE5702T0.pas' {GE5702S0},
  GE5102T0 in '..\GE5\src\GE5102T0.pas' {GE5102S0},
  GE5104B0 in '..\GE5\src\GE5104B0.pas' {GE5104R0},
  GE5104T0 in '..\GE5\src\GE5104T0.pas' {GE5104S0},
  GE5202B0 in '..\GE5\src\ge5202B0.pas' {GE5202R0},
  GE4415T0 in '..\GE5\src\GE4415t0.pas' {GE4415S0},
  GE5402B0 in '..\GE5\src\GE5402B0.pas' {GE5402R0},
  GE5402B2 in '..\GE5\src\GE5402b2.pas' {GE5402R2},
  GE5402B3 in '..\GE5\src\GE5402b3.pas' {GE5402R3},
  GE5402B4 in '..\GE5\src\GE5402B4.pas' {GE5402R4},
  GE5402T1 in '..\GE5\src\GE5402T1.pas' {GE5402S1},
  GE8104T0 in '..\GE5\src\GE8104T0.pas' {GE8104S0},
  GE8206T0 in '..\GE5\src\GE8206T0.pas' {GE8206S0},
  GE5203T0 in '..\GE5\src\GE5203T0.pas' {GE5203S0},
  GE5301T0 in '..\GE5\src\GE5301T0.pas' {GE5301S0},
  GE5302T0 in '..\GE5\src\GE5302t0.pas' {GE5302S0},
  GERecalc in '..\GE5\src\GERecalc.pas' {frmRecalc},
  GE8204T0 in '..\GE5\src\GE8204T0.pas' {GE8204S0},
  GE8205T0 in 'src\GE8205T0.pas' {GE8205S0},
  GE5501B0 in 'src\GE5501B0.pas' {GE5501R0},
  GE5501T0 in 'src\GE5501T0.pas' {GE5501S0},
  GE5502B0 in 'src\GE5502B0.pas' {GE5502R0},
  GE5502T0 in 'src\GE5502T0.pas' {GE5502S0},
  GE5504B0 in 'src\GE5504B0.pas' {GE5504R0},
  GE5504T0 in 'src\GE5504T0.pas' {GE5504S0},
  GE5204T0 in 'src\GE5204T0.pas' {GE5204S0},
  ge2_t_06_c in '..\common\pas\ge2_t_06_c.pas',
  ge2_t_12_c in '..\common\pas\ge2_t_12_c.pas',
  ge1_t_01_c in '..\common\pas\ge1_t_01_c.pas',
  ge1_t_02_c in '..\common\pas\ge1_t_02_c.pas',
  ge1_t_03_c in '..\common\pas\ge1_t_03_c.pas',
  ge1_t_04_c in '..\common\pas\ge1_t_04_c.pas',
  ge1_t_05_c in '..\common\pas\ge1_t_05_c.pas',
  ge1_t_06_c in '..\common\pas\ge1_t_06_c.pas',
  ge1_t_09_c in '..\common\pas\ge1_t_09_c.pas',
  ge2_t_02_c in '..\common\pas\ge2_t_02_c.pas',
  ge2_t_03_c in '..\common\pas\ge2_t_03_c.pas',
  ge2_t_04_c in '..\common\pas\ge2_t_04_c.pas',
  ge2_t_07_c in '..\common\pas\ge2_t_07_c.pas',
  ge2_t_08_c in '..\common\pas\ge2_t_08_c.pas',
  ge2_t_09_c in '..\common\pas\ge2_t_09_c.pas',
  ge2_t_11_c in '..\common\pas\ge2_t_11_c.pas',
  GE5403T0 in '..\GE5\src\GE5403T0.pas' {GE5403S0},
  ge5403B0 in '..\GE5\src\ge5403B0.pas' {GE5403R0},
  GE5105T0 in 'src\GE5105T0.pas' {GE5105S0},
  GE5207T0 in 'src\GE5207T0.pas' {GE5207S0},
  GE5503T0 in 'src\GE5503T0.pas' {GE5503S0},
  GE5508T0 in 'src\GE5508T0.pas' {GE5508S0},
  GE5507T0 in 'src\GE5507T0.pas' {GE5507S0},
  GE5505T0 in 'src\GE5505T0.pas' {GE5505S0},
  GE6102T0 in 'src\GE6102T0.pas' {GE6102S0},
  GE6101T0 in 'src\GE6101T0.pas' {GE6101S0},
  ge2_t_13_c in '..\common\pas\ge2_t_13_c.pas',
  GE6103T0 in 'src\GE6103T0.pas' {GE6103S0},
  GE6307T0 in 'src\GE6307T0.pas' {GE6307S0},
  GE6316T0 in 'src\GE6316T0.pas' {GE6316S0},
  GE6301T0 in 'src\ge6301T0.pas' {GE6301S0},
  GE4417T0 in 'src\GE4417T0.pas' {GE4417S0},
  GE6106T0 in 'src\GE6106T0.pas' {GE6106S0},
  GE6309T0 in 'src\GE6309T0.pas' {GE6309S0},
  GE6311T0 in 'src\GE6311T0.pas' {GE6311S0},
  GE6314T0 in 'src\GE6314T0.pas' {GE6314S0},
  GE6313T0 in 'src\GE6313T0.pas' {GE6313S0},
  GE5202T0 in 'src\GE5202T0.pas' {GE5202S0},
  GE5201T0 in 'src\GE5201T0.pas' {GE5201S0},
  GE6303T0 in 'src\GE6303T0.pas' {GE6303S0},
  GE4407T1 in '..\GE1\src\GE4407T1.pas' {GE4407S1},
  GE4405T1 in '..\GE1\src\GE4405T1.pas' {GE4405S1},
  GE5602B0 in 'src\GE5602B0.pas' {GE5602R0},
  GE5602T0 in 'src\GE5602T0.pas' {GE5602S0},
  GE5603B0 in 'src\GE5603B0.pas' {GE5603R0},
  GE5604T0 in 'src\GE5604T0.pas' {GE5604S0},
  GE5603T0 in 'src\GE5603T0.pas' {GE5603S0},
  GE5606B0 in 'src\GE5606B0.pas' {GE5606R0},
  GE5606T0 in 'src\GE5606T0.pas' {GE5606S0},
  GE5605B0 in 'src\GE5605B0.pas' {GE5605R0},
  GE5605T0 in 'src\GE5605T0.pas' {GE5605S0},
  GE5404T0 in 'src\GE5404T0.pas' {GE5404S0},
  GE5404B0 in '..\GE1\src\GE5404B0.pas' {GE5404R0},
  GE6101T1 in 'src\GE6101T1.pas' {GE6101S1},
  GE5201T1 in '..\GE5\src\GE5201T1.pas' {GE5201S1},
  GE5105T1 in '..\GE5\src\GE5105T1.pas' {GE5105S1},
  GE5102T1 in '..\GE5\src\ge5102t1.pas' {GE5102S1},
  GE1101T1 in '..\GE5\src\ge1101t1.pas' {GE1101S1},
  GE8302T0 in '..\GE1\src\ge8302t0.pas' {GE8302S0},
  GE8302B0 in '..\GE1\src\ge8302B0.pas' {GE8302R0},
  uBoard in '..\common\pas\uBoard.pas' {frmBoard},
  GC8000T in '..\GE1\src\GC8000T.pas' {GC8000S},
  GE4105T1 in '..\GE1\src\GE4105T1.pas' {GE4105S1},
  GE5207B2 in 'src\GE5207B2.pas' {GE5207R2},
  GE5604B0 in 'src\GE5604B0.pas' {GE5604R0},
  myQRPrev in '..\common\src\myQRPrev.pas' {myQRPreview},
  myDialogs in '..\common\pas\myDialogs.pas',
  uAppEvents in '..\common\pas\uAppEvents.pas',
  uError in '..\common\src\uError.pas' {frmError},
  GEUTIL01 in '..\common\src\GEUTIL01.pas' {GEUTIL01F},
  GEWait in '..\common\src\GEWait.pas' {GEWaitFrm},
  GE1107T0 in '..\GE5\src\GE1107T0.pas' {GE1107S0},
  GE1107B0 in '..\GE5\src\GE1107B0.pas' {GE1107R0},
  GE1107B1 in '..\GE5\src\GE1107B1.pas' {GE1107R1},
  GE1107B2 in '..\GE5\src\GE1107B2.pas' {GE1107R2},
  GWFuncs in '..\common\pas\GWFuncs.pas',
  GE4408T0 in 'src\GE4408T0.pas' {GE4408S0},
  GE5207B1 in 'src\GE5207B1.pas' {GE5207R1},
  GE5503B0 in 'src\GE5503B0.pas' {GE5503R0},
  GE5508B0 in 'src\GE5508B0.pas' {GE5508R0},
  GE5505B0 in 'src\GE5505B0.pas' {GE5505R0},
  GE9990T0 in 'src\GE9990T0.pas' {GE9990S0};

{$R *.res}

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

   //if not gbDebug and                             // 개발실 ip주소이고..
   //(s_UserID <> gsAdmin) and                      // 사용자 아이디가 us001이 아니고..
   //(uppercase(DataBaseString_Returnn_Value) <> 'MIS') then // 데이터베이스가 정규가 아니면..
   //begin
   //   showmessage('Server환경이 개발환경입니다.' + #13#10 + '개발실 문의 바랍니다. (내선번호 : 3360, 0935) ');
   //   Application.Terminate;
   //   Exit;
   //end;

end;

begin
   // 실행시 넘어오는 인수점검및 개발실 아이피점검..
   // 디버깅모드 실행환경등을 설정및 점검한다.
   EnvironmentChecking;

   Application.Initialize;
   Application.Title := '사용부서 재고관리(약제부)';
   Application.CreateForm(TDM0, DM0);
  Application.CreateForm(TDM1, DM1);
  Application.CreateForm(TDM2, DM2);
  Application.CreateForm(TDM3, DM3);
  Application.CreateForm(TDM4, DM4);
  Application.CreateForm(TDM7, DM7);
  Application.CreateForm(TDM9, DM9);
  Application.CreateForm(TGMAIN, GMAIN);
  Application.Name := 'GE2';
   s_DeptCd := GetDept(s_UserId);
   Application.Run;
   Application.Terminate;
end.

