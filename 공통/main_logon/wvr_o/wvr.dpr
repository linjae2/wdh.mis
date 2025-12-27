program wvr;

{$R 'Update.res' 'Update.rc'}

uses
  ShareMEM,
  Forms,
  Windows,
  Dialogs,
  SysUtils,
  ComFunc in 'comfunc.pas',
  MainUnit in 'MainUnit.pas' {OCSMainForm},
  DMUnit in 'DMUnit.pas' {DM: TDataModule},
  uModalessMsg in 'uModalessMsg.pas' {fModalessMsg},
  NetworkComfunc in 'NetworkComfunc.pas',
  wvr_dta_i01_c in 'wvr_dta_i01_c.pas',
  MessageUnit in 'MessageUnit.pas' {MsgForm},
  wvrum1002 in 'wvrum1002.pas' {WVRFM1002};

{$R *.res}

var
  LoginResult: Boolean;
begin
  if NotInitialized then Exit;
  
  Application.Initialize;
  
  TempDirectory := GetTempDir();
  if TempDirectory = '' then Exit;

  IsUpdatable := True;   // 업데이트 가능하다.

  //Application.Title := APP_TITLE;
  Application.Title := '서울대학교 치과병원 종합의료정보 시스템';
  
  Application.CreateForm(TOCSMainForm, OCSMainForm);
  Application.CreateForm(TfModalessMsg, fModalessMsg);
  fModalessmsg.MultiLinePanelMSG.Caption := '서버에 연결중입니다. 잠시만 기다려 주십시오...';
  fModalessmsg.SpeedButtonOK.Visible := False;
  fModalessmsg.Show();
  fModalessmsg.Update();

  Application.CreateForm(TDM, DM);

  if ParamCount = 2 then begin
    LoginResult := LoginedFromId(Application.Handle, ParamStr(1), ParamStr(2));
    if FileExists(TempDirectory + '$$ocs.bat') then
      DeleteFile(TempDirectory + '$$ocs.bat');
    IsUpdatable := False;  // 업데이트 이후 재 시작 한 경우에는 업데이트 할 필요없다.
  end
  else begin
    fModalessmsg.Close();
    LoginResult := Logined(Application.Handle);
  end;
  
  fModalessmsg.Close();

  if LoginResult then
    Application.Run;
end.

