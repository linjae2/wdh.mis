program SMR;

uses
  ShareMem,
  Forms,
  Dialogs,
  Windows,
  SysUtils,
  ComFunc in 'comfunc.pas',
  SMRUMAIN in 'SMRUMAIN.pas' {SMRFMAIN},
  SMRUPASS in 'SMRUPASS.pas' {SMRFPASS},
  SMRUSUGA in 'SMRUSUGA.pas' {SMRFSUGA},
  SMRUUSER in 'SMRUUSER.pas' {SMRFUSER},
  SMRUSLPL in 'SMRUSLPL.pas' {SMRFSLPL},
  SMRUSLPS in 'SMRUSLPS.pas' {SMRFSLPS},
  SMRUSLIP in 'SMRUSLIP.pas' {SMRFSLIP},
  FmxUtils in 'Fmxutils.pas',
  SMRUCOMM in 'SMRUCOMM.pas',
  SMRUPWCK in 'SMRUPWCK.pas' {SMRFPWCK},
  SMRUEXEC in 'SMRUEXEC.pas' {SMRFEXEC},
  SMRUSSSS in 'SMRUSSSS.pas' {SMRFSSSS},
  SMRUPATG in 'SMRUPATG.pas' {SMRFPATG},
  SMRUEXPT in 'SMRUEXPT.pas' {SMRFEXPT},
  smr_dta_server_c in 'smr_dta_server_c.pas',
  poswms_c in 'poswms_c.pas',
  SMRUDMAL in 'SMRUDMAL.pas' {SMRFDMAL},
  DMUnit in 'DMUnit.pas' {DM: TDataModule},
  NetworkComfunc in 'NetworkComfunc.pas',
  smrulog in 'smrulog.pas' {SMRFLOG},
  smruuserlist in 'smruuserlist.pas' {SMRFUSERLIST},
  apoum910 in 'apoum910.pas' {APOFM910},
  smrqlog in 'smrqlog.pas' {SMRQFLOG},
  DLLUnit in 'DLLUnit.pas',
  smrulogdel in 'smrulogdel.pas' {SMRFMLOGDEL};

{$R *.RES}

var
  UserId: string;
  UserName: string;
  PassWord: string;
  Grade: string;
  Hosptype: string;
  Groupw: string;
  Groupb: string;
  Secret: string;
  Pwupdtt: string;
  Workdept: string;
begin
  if NotInitialized then Exit;

  Application.Initialize;

  Application.Title := '전산 코드 관리';
  Application.CreateForm(TSMRFMAIN, SMRFMAIN);
  Application.CreateForm(TDM, DM);
  if ParamCount = 2 then begin
    UserId := ParamStr(1);
    PassWord := ParamStr(2);
    if Check_User_Pass(Application.Handle, DM.Database1.Handle, UserId, UserName, Password,
      Grade,
      Hosptype, Groupw, Groupb, Secret, Pwupdtt, Workdept) then begin
      g_userid := UserId;
      g_password := PassWord;
      g_username := UserName;
      g_hosptype := Hosptype;
      g_Groupw := Groupw;
      g_Groupb := Groupb;
      g_Secret := Secret;
      g_workdept := Workdept;
    end
    else
      Application.Terminate;
  end
  else if Check_User(Application.Handle, DM.Database1.Handle, UserId, UserName, Password, Grade,
    Hosptype, Groupw, Groupb, Secret, Pwupdtt, Workdept) then begin
    g_userid := UserId;
    g_password := PassWord;
    g_username := UserName;
    g_hosptype := Hosptype;
    g_Groupw := Groupw;
    g_Groupb := Groupb;
    g_Secret := Secret;
    g_workdept := Workdept;
  end
  else
    Application.Terminate;

  g_IpAddr := GetIPAddress;

  if not GetWorkGroupAndComputerName(g_WorkGroup, g_ComputerName) then
    ShowMessage('NetWork상의 WorkGroup과 ComputerName 정보를 읽을수 없습니다!');

  Application.CreateForm(TAPOFM910, APOFM910);    

  SMRFMAIN.GetPrevileges();

  if not LogIn(Application.Handle, DM.Database1.Handle, g_userid,
             ExtractFileName(Application.ExeName), g_IpAddr, g_ComputerName,
             g_LoginTime) then
    raise Exception.Create('사용자 접속 로그 기록 실패');

  //Application.CreateForm(TSMRFDMAL, SMRFDMAL);
  Application.Run;
end.
