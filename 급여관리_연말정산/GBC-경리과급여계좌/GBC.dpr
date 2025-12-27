program GBC;

uses
  sharemem,
  Dialogs,
  Forms,
  GB1180T in 'src\GB1180T.pas' {GB1180S},
  GBCLOGNT in 'src\GBCLOGNT.pas' {GBCLOGNS},
  GBC0201T in 'src\GBC0201T.pas' {GBC0201S},
  GB1113T in 'src\GB1113T.pas' {GB1113S},
  GBDMT in '..\common\src\GBDMT.pas' {GBDMS: TDataModule},
  GASPLHT in '..\common\src\GASPLHT.pas' {GASPLHS},
  PCLASS2 in '..\common\pas\PCLASS2.pas',
  SERPCOMM in '..\common\pas\SERPCOMM.pas',
  mUtils in '..\common\pas\mUtils.pas';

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
    s_PassWord := '524';
}
  Application.Initialize;
  Application.CreateForm(TGB1180S, GB1180S);
  Application.CreateForm(TGBDMS, GBDMS);
  Application.CreateForm(TGASPLHS, GASPLHS);
  Application.Run;
end.
