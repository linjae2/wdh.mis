program GAA;

uses
  Forms,
  Dialogs,
  GA0000T in 'GA0000T.pas' {GA0000S},
  GA8040T in '..\GA1\GA8040T.pas' {GA8040S},
  SERPCOMM in '..\CLASS\SERPCOMM.pas',
  mUtils in '..\CLASS\mUtils.pas',
  GASPLHT in '..\CLASS\GASPLHT.pas' {GASPLHS},
  GADMCOT in '..\CLASS\GADMCOT.pas' {GADMCOS: TDataModule};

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
     Application.Terminate;
     Exit;
  end;
//  s_userid := '36033';
  GASPLHS := TGASPLHS.create(Application);
  GASPLHS.Show;
  GASPLHS.Refresh;

  Application.Initialize;
  Application.Title := '정원관리';
  Application.CreateForm(TGADMCOS, GADMCOS);
  Application.CreateForm(TGA0000S, GA0000S);
  GADMCOS.Tag := 0;
  GASPLHS.Hide;
  GASPLHS.Free;

  Application.Run;
end.
