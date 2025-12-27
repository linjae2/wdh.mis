program wvr;

{$R 'PAS\connect.res' 'PAS\connect.rc'}

uses
  ShareMEM,
  Forms,
  Windows,
  Dialogs,
  SysUtils,
  MainUnit in 'SRC\MainUnit.pas' {OCSMainForm},
  NetworkComfunc in 'PAS\NetworkComfunc.pas',
  wvr_dta_i01_c in 'PAS\wvr_dta_i01_c.pas',
  MessageUnit in 'SRC\MessageUnit.pas' {MsgForm},
  wvrum1002 in 'SRC\wvrum1002.pas' {WVRFM1002},
  uDm in 'common.Lib\uDm.pas' {DM: TDataModule},
  DLLUnit in 'common.Lib\DLLUnit.pas',
  UResources in 'common.Lib\UResources.pas',
  uMessage in 'common.Lib\uMessage.pas' {fMessage},
  wvr_func in 'PAS\wvr_func.pas',                                               
  usplash in 'common.Lib\usplash.pas' {FSPLASH},
  ShadowUnit in 'PAS\ShadowUnit.pas';

{$R *.res}

var
  LoginResult: Boolean;

  UserId,
  UserName,
  Password,
  Grade,
  Hosptype,
  Groupw,
  Groupb,
  Secret,
  Pwupdtt,
  Workdept: string;
  
begin
  Application.Initialize;

  TempDirectory := GetTempDir();
  if TempDirectory = '' then Exit;

  IsUpdatable := True;   // 업데이트 가능하다.

  Application.Title := '서울시장애인치과병원 일반관리';
  FSplash := TFSplash.Create(Application);
  FSplash.Show;
  FSplash.Update;  

  GetWorkGroupAndComputerName(g_workgroup, g_computername);

  g_IpAddr := GetIPAddress; 

  Application.CreateForm(TOCSMainForm, OCSMainForm);
  Application.CreateForm(TDM, DM);
  if ParamCount = 2 then begin
    LoginResult := LoginedFromId(Application.Handle, ParamStr(1), ParamStr(2), ParamStr(3));
    if FileExists(TempDirectory + '$$ocs.bat') then
      DeleteFile(TempDirectory + '$$ocs.bat');
    IsUpdatable := False;  // 업데이트 이후 재 시작 한 경우에는 업데이트 할 필요없다.
  end
  else begin
//    fModalessmsg.Close();
    LoginResult := Logined(Application.Handle);
  end;


{
  Application.CreateForm(TfMessage, fMessage);
  //fModalessmsg.MultiLinePanelMSG.Caption := '서버에 연결중입니다. 잠시만 기다려 주십시오...';
  //fModalessmsg.SpeedButtonOK.Visible := False;
  //fModalessmsg.Show();


  //Application.CreateForm(TDM, DM);

  OCSMainForm.DisplayServerType( isRealServer );


  if FSplash.Visible then
     FSplash.Hide;
  if ParamCount = 2 then begin
     UserId := ParamStr(1);
     PassWord := ParamStr(2);
     if Check_User_Pass(Application.Handle, DM.Database1.Handle,
                        UserId,
                        UserName,
                        Password,
                        Grade,
                        Hosptype,
                        Groupw,
                        Groupb,
                        Secret,
                        Pwupdtt,
                        Workdept) then begin
        g_userid   := UserId;
        g_password := PassWord;
        g_username := UserName;
        g_hosptype := Hosptype;
        g_Groupw   := Groupw;
        g_Groupb   := Groupb;
        g_Secret   := Secret;
        g_workdept := workdept;
     end;
     if FileExists(TempDirectory + '$$ocs.bat') then
        DeleteFile(TempDirectory + '$$ocs.bat');
     IsUpdatable := False;  // 업데이트 이후 재 시작 한 경우에는 업데이트 할 필요없다.
     
     LoginResult := True;

  end

  else begin
       if Check_User(Application.Handle, DM.Database1.Handle,
                     UserId,
                     UserName,
                     Password,
                     Grade,
                     Hosptype,
                     Groupw,
                     Groupb,
                     Secret,
                     Pwupdtt,
                     Workdept) then begin
          g_userid   := UserId;
          g_password := PassWord;
          g_username := UserName;
          g_hosptype := Hosptype;
          g_Groupw   := Groupw;
          g_Groupb   := Groupb;
          g_Secret   := Secret;
          g_workdept := workdept;

          LoginResult := True;
       end

       else begin
            LoginResult := False;       
            Application.Terminate;
       end;
  end;

  //------------------------------------------

  if ParamCount >= 2 then begin
     LoginResult := LoginedFromId(Application.Handle, ParamStr(1), ParamStr(2), ParamStr(3));

  end
  else begin
//       fModalessmsg.Hide;
       LoginResult := Logined(Application.Handle);
  end;
}
  FSplash.Release;


//  DM.Disconnect();

  if LoginResult then
    Application.Run;

end.

