program GBP;

uses
  Forms,
  Windows,
  Dialogs,
  GBP000T in '..\GBPM\GBP000T.pas' {GBP000S},
  GBDMT in '..\..\CLASS\GBDMT.pas' {GBDMS: TDataModule},
  mUtils in '..\..\CLASS\mUtils.pas',
  SERPCOMM in '..\..\CLASS\SERPCOMM.pas',
  GASPLHT in '..\..\CLASS\GASPLHT.pas' {GASPLHS},
  GB2521B in 'GB2521B.pas' {GB2521R},
  GB2522B in 'GB2522B.pas' {GB2522R},
  GB2523B in 'GB2523B.pas' {GB2523R},
  GB2524B in 'GB2524B.pas' {GB2524R};

{$R *.res}
const UniqueAppStr : PChar = 'GBP';
var MutHandle: THandle = 0;
begin
  if ParamCount > 2 then
  begin
    s_UserId := ParamStr(1);
    s_PassWord := ParamStr(2);
    S_Dept_cd := ParamStr(3);
    S_Dept_Nm := ParamStr(4);
  end
  else
  begin
////////////////////////////////////////////////////////////////////////////
     MessageDlg( '로그인 화면을 통해서 사용하십시요', mtWarning,[mbOK],0 );
     Application.Terminate;
     Exit;
     s_UserId := '51145';
     s_PassWord := '0044';
/////////////////////////////////////////////////////////////////////////////
  end;
  Application.Initialize;

  Application.Title := '개인급여조회';
  Application.CreateForm(TGBP000S, GBP000S);
  Application.CreateForm(TGBDMS, GBDMS);
  Application.Run;
  Application.Terminate;
end.
