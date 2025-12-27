library POSDLL;

uses
  ShareMem,
  SysUtils,
  Classes,
  Forms,
  Dialogs,
  BDE,
  Windows,
  FmxUtils in 'Fmxutils.pas',
  POSUMAIN in 'POSUMAIN.pas',
  UNITVDEO in 'UNITVDEO.pas',
  POSUMAIL in 'POSUMAIL.pas' {POSFMAIL},
  POSUPANN in 'POSUPANN.pas' {POSFPANN},
  POSUPANS in 'POSUPANS.pas' {POSFPANS},
  POSUSELU in 'POSUSELU.pas' {POSFSELU},
  POSUSEND in 'POSUSEND.pas' {POSFSEND},
  POSUQPAN in 'POSUQPAN.pas' {POSFQPAN},
  POSUQMAL in 'POSUQMAL.pas' {POSFQMAL},
  POSUPHON in 'POSUPHON.pas' {POSFPHON},
  poswms_c in 'poswms_c.pas',
  POSUDONG in 'POSUDONG.pas' {POSFDONG},
  DataModuleUnit in 'DataModuleUnit.pas' {DM: TDataModule},
  smrposwms_c in 'smrposwms_c.pas',
  ComFunc in 'comfunc.pas',
  ConfirmUnit in 'ConfirmUnit.pas' {ConfirmForm},
  POSUPDS in 'POSUPDS.pas' {POSFPDS},
  DLLUnit in 'DLLUnit.pas',
  NetworkComfunc in 'NetworkComfunc.pas';

procedure ShowPOS( AppHwnd: THandle; DBHandle: hDBIDb; auserid, apasswd: string ); stdcall;
begin
  Application.Handle := AppHwnd;

  Dateseparator := '/';
  ShortDateFormat := 'yyyy/MM/dd';
  ShortTimeFormat := 'HH:mm:ss';
  LongTimeFormat  := 'HH:mm:ss';
  TwoDigitYearCenturyWindow := 1;

  DM := TDM.Create( Application );
  DM.Database1.Handle := DBHandle;
  if not DM.Database1.Connected then Exit;

  g_IpAddr := GetIPAddress();

  if not GetWorkGroupAndComputerName(g_workgroup, g_computername) then
    raise Exception.Create('작업그룹을 가져올 수 없습니다.');

  try
    coen := '';
    POSFPANS := TPOSFPANS.Create(Application);
    try
      g_Userid := auserid;
      g_password := apasswd;
      {
      POSFPANS.USERID :=
      POSFPANS.PASSWD := apasswd;
      }
      POSFPANS.ShowModal;
    finally
      FreeAndNil( POSFPANS );
    end;
  finally
    FreeAndNil( DM );
  end;
end;

procedure ShowPOSF( AppHwnd: THandle; DBHandle: hDBIDb; userid, passwd: string;
  var rtvalue: string ); stdcall;
begin
  Application.Handle := AppHwnd;

  Dateseparator := '/';
  ShortDateFormat := 'yyyy/MM/dd';
  ShortTimeFormat := 'HH:mm:ss';
  LongTimeFormat  := 'HH:mm:ss';
  TwoDigitYearCenturyWindow := 1;
    
  DM := TDM.Create( Application );
  DM.Database1.Handle := DBHandle;
  if not DM.Database1.Connected then Exit;

  g_IpAddr := GetIPAddress();

  if not GetWorkGroupAndComputerName(g_workgroup, g_computername) then
    raise Exception.Create('작업그룹을 가져올 수 없습니다.');

  try
    coen := '';
    with TPOSFPANS.Create( Application ) do
    try
      g_userid := userid;
      g_password := passwd;
      ShowModal;
      rtvalue := coen;
    finally
      Free;
    end;
  finally
    FreeAndNil( DM );
  end;
end;

procedure ShowNewMail(AppHwnd: THandle; OwnerHandle: THandle; DBHandle: hDBIDb;
  userid, passwd: string); stdcall;
begin
  Application.Handle := AppHwnd;

  Dateseparator := '/';
  ShortDateFormat := 'yyyy/MM/dd';
  ShortTimeFormat := 'HH:mm:ss';
  LongTimeFormat  := 'HH:mm:ss';
  TwoDigitYearCenturyWindow := 1;
    
  DM := TDM.Create( nil );
  DM.Database1.Handle := DBHandle;
  if not DM.Database1.Connected then Exit;

  g_IpAddr := GetIPAddress();

  if not GetWorkGroupAndComputerName(g_workgroup, g_computername) then
    raise Exception.Create('작업그룹을 가져올 수 없습니다.');  

  coen := '';
  IsMailMode := True;
  POSFPANS := TPOSFPANS.Create( nil );
  g_Userid := userid;
  g_password := passwd;
  POSFPANS.OwnerHandle := OwnerHandle;
  //POSFPANS.IsMailMode := True;
  POSFPANS.PageControl1.ActivePageIndex := 1;
  POSFPANS.Show();
  SetForegroundWindow(POSFPANS.Handle);
  //Application.BringToFront();
end;

exports
  ShowPOS,
  ShowPOSF,
  ShowNewMail;

{$R *.RES}

begin
end.

