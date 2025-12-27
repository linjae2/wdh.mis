program GBPMS;

uses
  Forms,
  Windows,
  Dialogs,
  GBPMAIN in 'GBPMAIN.pas' {GBPM},
  GB5200T in 'GB5200T.pas' {GB5200S},
  GASPLHT in '..\..\CLASS\GASPLHT.pas' {GASPLHS},
  comfunc in '..\..\CLASS\comfunc.pas',
  GBDMT in '..\..\CLASS\GBDMT.pas' {GBDMS: TDataModule},
  mUtils in '..\..\CLASS\mUtils.pas',
  GB5210T in 'GB5210T.pas' {GB5210S},
  GB5202T in 'GB5202T.pas' {GB5202S},
  GB5210B in 'GB5210B.pas' {GB5210R},
  GB5201T in 'GB5201T.pas' {GB5201S},
  SERPCOMM in '..\..\CLASS\SERPCOMM.pas',
  GB5221T in 'GB5221T.pas' {GB5221S},
  GB1112T in 'GB1112T.pas' {GB1112S},
  gba_p_04 in '..\..\CLASS\gba_p_04.pas',
  gba_p_01 in '..\..\CLASS\gba_p_01.pas',
  GB2100T in 'GB2100T.pas' {GB2100S},
  GB2300T in 'GB2300T.pas' {GB2300S},
  GB2310T in 'GB2310T.pas' {GB2310S},
  gbr_p_03 in '..\..\CLASS\gbr_p_03.pas',
  gb_p_03 in '..\..\CLASS\gb_p_03.pas',
  pay in '..\..\CLASS\h\pay.pas',
  GAAPOINT in '..\..\CLASS\h\GAAPOINT.pas',
  GBBFWKPT in '..\..\CLASS\h\GBBFWKPT.pas',
  GBCARECT in '..\..\CLASS\h\GBCARECT.pas',
  GBDEBPYT in '..\..\CLASS\h\GBDEBPYT.pas',
  GBJAEHYT in '..\..\CLASS\h\GBJAEHYT.pas',
  GBKTEMPT in '..\..\CLASS\h\GBKTEMPT.pas',
  GBMAWULT in '..\..\CLASS\h\GBMAWULT.pas',
  GBMOSALT in '..\..\CLASS\h\GBMOSALT.pas',
  GBNPENCT in '..\..\CLASS\h\GBNPENCT.pas',
  GBPYNMMT in '..\..\CLASS\h\GBPYNMMT.pas',
  GBSALBCT in '..\..\CLASS\h\GBSALBCT.pas',
  GBSASOCT in '..\..\CLASS\h\GBSASOCT.pas',
  GBSPACUT in '..\..\CLASS\h\GBSPACUT.pas',
  GBSPALHT in '..\..\CLASS\h\GBSPALHT.pas',
  GBTAXRAT in '..\..\CLASS\h\GBTAXRAT.pas',
  GBYCREDT in '..\..\CLASS\h\GBYCREDT.pas',
  GBYRADJT in '..\..\CLASS\h\GBYRADJT.pas',
  GBYRGJDT in '..\..\CLASS\h\GBYRGJDT.pas',
  GBYSALTT in '..\..\CLASS\h\GBYSALTT.PAS',
  gba_p_02 in '..\..\CLASS\gba_p_02.pas',
  gbx_p_01 in '..\..\CLASS\gbx_p_01.pas',
  gbe_p_01 in '..\..\CLASS\gbe_p_01.pas',
  gba_p_03 in '..\..\CLASS\gba_p_03.pas',
  gba_p_05 in '..\..\CLASS\gba_p_05.pas',
  gba_p_06 in '..\..\CLASS\gba_p_06.pas',
  PCLASS2 in '..\..\CLASS\PCLASS2.pas',
  GB5205T in 'GB5205T.pas' {GB5205S},
  GB5207T in 'GB5207T.pas' {GB5207S},
  GB5206T in 'GB5206T.pas' {GB5206S},
  GBP000T in 'GBP000T.pas' {GBP000S},
  GB2524B in 'GB2524B.pas' {GB2524R},
  GB2522B in 'GB2522B.pas' {GB2522R},
  GB2523B in 'GB2523B.pas' {GB2523R},
  GB2521B in 'GB2521B.pas' {GB2521R},
  GB5201B in 'GB5201B.pas' {GB5201R},
  GB5220T in 'GB5220T.pas' {GB5220S};

{$R *.res}

const UniqueAppStr : PChar = 'GBPMS';
var MutHandle: THandle = 0;
begin
  if ParamCount > 2 then
  begin
    s_UserId := ParamStr(1);
    s_PassWord := ParamStr(2);
  end
  else
  begin                                                           
////////////////////////////////////////////////////////////////////////////
     MessageDlg( '로그인 화면을 통해서 사용하십시요', mtWarning,[mbOK],0 );
     Application.Terminate;
     Exit;
     s_UserId := '10044';
     s_PassWord := '0044';
     s_UserDept := '22BA';
/////////////////////////////////////////////////////////////////////////////
  end;
(*
  if (DataBaseString_Returnn_Value <> 'mis') then
  begin
    Showmessage('Server 환경이 개발환경입니다.' + #13 + '개발실로 문의바랍니다. (760-3360, 708-0935)');
    Application.Terminate;
    Application.ProcessMessages;
    Exit;
  end;
*)
  GASPLHS := TGASPLHS.create(Application);
  GASPLHS.Show;
  GASPLHS.Refresh;

  Application.Initialize;

{  //동일 Application 실행방지용으로 추가
  MutHandle := OpenMuTex(MUTEX_ALL_ACCESS,False,UniqueAppStr);
  if MutHandle = 0 then CreateMuTex(Nil,False,UniqueAppStr);
  if MutHandle <> 0 then
  begin
     ShowMessage('이미 실행 중입니다');
     exit;
  end;
}

  Application.Title := '부서 급여 시스템';
  Application.CreateForm(TGBPM, GBPM);
  Application.CreateForm(TGBDMS, GBDMS);
  GASPLHS.Hide;
  GASPLHS.Free;
  
  Application.Run;
  Application.Terminate;

end.
