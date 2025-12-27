program GBD;

uses
  sharemem,
  Dialogs,
  Forms,
  GALOGNT in 'GALOGNT.pas' {GALOGNS},
  GBD000T in 'GBD000T.pas' {GBD000S},
  GB5201T in 'GB5201T.pas' {GB5201S},
  GB1112T in 'GB1112T.pas' {GB1112S},
  GB1340B in 'GB1340B.pas' {GB1340R},
  GB1340T in 'GB1340T.pas' {GB1340S},
  GA0201T in 'GA0201T.pas' {GA0201S},
  GASPLHT in '..\..\CLASS\GASPLHT.pas' {GASPLHS},
  GBDMT in '..\..\CLASS\GBDMT.pas' {GBDMS: TDataModule},
  mUtils in '..\..\CLASS\mUtils.pas',
  PCLASS2 in '..\..\CLASS\PCLASS2.pas',
  SERPCOMM in '..\..\CLASS\SERPCOMM.pas',
  PCLASS1 in '..\..\CLASS\PCLASS1.pas';

{$R *.RES}
begin

  if ParamCount > 2 then
  begin
    s_UserId := ParamStr(1);
    s_PassWord := ParamStr(2);
  end
  else
  begin
    MessageDlg( '로그인 화면을 통해서 사용하십시요', mtWarning,[mbOK],0 );
    Application.Terminate;
    Exit;
  end;
{
    s_UserId := '36033';
    s_PassWord := '2594';
}

  Application.Initialize;
  Application.CreateForm(TGBD000S, GBD000S);
  Application.CreateForm(TGASPLHS, GASPLHS);
  Application.CreateForm(TGBDMS, GBDMS);
  Application.Run;
  Application.Terminate;
end.
