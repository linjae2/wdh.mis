program GA8;

uses
  Forms,
  Dialogs,
  GA0000T in 'GA0000T.pas' {GA0000S},
  GA0300T in '..\GA1\GA0300T.pas' {GA0300S},
  GA1300T in '..\GA1\GA1300T.pas' {GA1300S},
  GA0950T in '..\GA1\GA0950T.pas' {GA0950S},
  GA9550T in 'GA9550T.pas' {GA9550S},
  GA9560T in 'GA9560T.pas' {GA9560S},
  GA0950B in '..\GA1\GA0950B.pas' {GA0950R},
  GA1001T in '..\GA1\GA1001T.pas' {GA1001S},
  GA9810T in '..\GA1\GA9810T.pas' {GA9810S},
  GA9800T in '..\GA1\GA9800T.pas' {GA9800S},
  GA1000T in '..\GA1\GA1000T.pas' {GA1000S},
  GA9000T in '..\GA1\GA9000T.pas' {GA9000S},
  GA3010T in '..\GA1\GA3010T.pas' {GA3010S},
  GALOGNT in '..\GA1\GALOGNT.pas' {GALOGNS},
  GA0201T in '..\GA1\GA0201T.pas' {GA0201S},
  GA9500T in '..\GA7\GA9500T.pas' {GA9500S},
  SERPCOMM in '..\CLASS\SERPCOMM.pas',
  PCLASS2 in '..\CLASS\PCLASS2.pas',
  mUtils in '..\CLASS\mUtils.pas',
  GASPLHT in '..\CLASS\GASPLHT.pas' {GASPLHS},
  GADMCOT in '..\CLASS\GADMCOT.pas' {GADMCOS: TDataModule},
  GA1200T in '..\GA1\GA1200T.pas' {GA1200S};

{$R *.RES}

begin
  if ParamCount >= 2 then
  begin
    s_UserId := ParamStr(1);
    s_PassWord := ParamStr(2);
  end
  else
  begin
     MessageDlg( '로그인 화면을 통해서 사용하십시요', mtWarning,[mbOK],0 );
     //Application.Terminate;
     //Exit;
     //s_UserID := '36033';
  end;
  GASPLHS := TGASPLHS.create(Application);
  GASPLHS.Show;
  GASPLHS.Refresh;

  Application.Initialize;
  Application.Title := '예비군관리';
  Application.CreateForm(TGADMCOS, GADMCOS);
  Application.CreateForm(TGA0000S, GA0000S);
  GADMCOS.Tag := 0;

  GASPLHS.Hide;
  GASPLHS.Free;

  Application.Run;

end.
