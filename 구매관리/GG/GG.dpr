program GG;

uses
  Forms,
  Dialogs,
  GG0000T in 'GG0000T.pas' {GG0000S},
  GG1020T in 'GG1020T.pas' {GG1020S0},
  GG1030T in 'GG1030T.pas' {GG1030S0},
  GG1040T in 'GG1040T.pas' {GG1040S0},
  GG1080T in 'GG1080T.pas' {GG1080S0},
  GG1090T in 'GG1090T.pas' {GG1090S0},
  GG1100T in 'GG1100T.pas' {GG1100S0},
  GG1110T in 'GG1110T.pas' {GG1110S0},
  GG1130T in 'GG1130T.pas' {GG1130S0},
  GG1140T in 'GG1140T.pas' {GG1140S0},
  GG1150T in 'GG1150T.pas' {GG1150S0},
  GG1160T in 'GG1160T.pas' {GG1160S0},
  GG1200T in 'GG1200T.pas' {GG1200S0},
  GG1200B in 'GG1200B.pas' {GG1200R0},
  GG1220T in 'GG1220T.pas' {GG1220S0},
  GG1220B in 'GG1220B.pas' {GG1220R0},
  GG1230T in 'GG1230T.pas' {GG1230S0},
  GG1240T in 'GG1240T.pas' {GG1240S0},
  GG1250T in 'GG1250T.pas' {GG1250S0},
  GG1260T in 'GG1260T.pas' {GG1260S0},
  GG1270B in 'GG1270B.pas' {GG1270R0},
  GG1050T in 'GG1050T.pas' {GG1050S0},
  GEWait in '..\MODULE\GEWait.pas',
  GECommon in '..\MODULE\GECommon.pas',
  GGDMT in '..\MODULE\GGDMT.pas' {GGDMS: TDataModule},
  GGFunc in 'GGFunc.pas',
  gga_t_01_c in '..\Module\gga_t_01_c.pas',
  DBT0 in '..\Module\DBT0.pas' {DM0: TDataModule},
  GG1060T in 'GG1060T.pas' {GG1060S0};

//  GG1100B0 in 'GG1100B0.pas' {GG1100R0},
//  sld000_c in 'sld000_c.pas';


{$R *.RES}

begin
if ParamCount <> 2 then
  begin
  // MessageDlg('로그인 화면을 통해서 사용하십시요', mtWarning, [mbOK],0);
//    Application.Terminate;
//    Exit;
  end;

  //ShowWait(1);
  //Application.ProcessMessages;

  Application.Initialize;
  Application.CreateForm(TGGDMS, GGDMS);
  Application.CreateForm(TGG0000S, GG0000S);
  Application.CreateForm(TDM0, DM0);
  s_UserId   := ParamStr(1);   // DM1에 선언됨
  s_PassWord := ParamStr(2); // DM1에 선언됨
  //showmessage(s_UserId);
  {with GGDMS do
  begin
    CDSET_USER.Active := False;
    EP_USER.SelectRPC.Params.ParamByName('I_ID').value := s_UserId;
    CDSET_USER.Active := True;
    s_UserId := CDSET_USER.FieldByName('ID').AsString;      //'38032'; //
    s_DeptCd := CDSET_USER.FieldByName('DEPT_CD').AsString; //'BE'; //
    //SHOWMESSAGE(S_userid);
  end;}

  with GGDMS.CDSET1 do
  begin
    Active := False;
    Parameters.ParamByName('I_WKPERS').value := s_UserId;
    Active := True;
    s_UserId := FieldByName('WKPERS').AsString;
//    s_DeptCd := FieldByName('TRT_DEPT').AsString;
//    s_DeptCd := 'CRE';
  end;
  Application.Run;

end.
