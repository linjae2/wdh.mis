program GA9;

uses
  Forms,
  Dialogs,
  GA0000T in 'GA0000T.pas' {GA0000S},
  GA0300T in '..\GA1\GA0300T.pas' {GA0300S},
  GA9430T in 'GA9430T.pas' {GA9430S},
  GA9400T in 'GA9400T.pas' {GA9400S},
  GA0201T in '..\GA1\GA0201T.pas' {GA0201S},
  GA9420T in 'GA9420T.pas' {GA9420S},
  GA9410B in 'GA9410B.pas' {GA9410R},
  GA9430B in 'GA9430B.pas' {GA9430R},
  GA9410T in 'GA9410T.pas' {GA9410S},
  GA9401T in 'GA9401T.pas' {GA9401S},
  GA9420B in 'GA9420B.pas' {GA9420R},
  GA1300T in '..\GA1\GA1300T.pas' {GA1300S},
  GA1001T in '..\GA1\GA1001T.pas' {GA1001S},
  SERPCOMM in '..\CLASS\SERPCOMM.pas',
  PCLASS2 in '..\CLASS\PCLASS2.pas',
  mUtils in '..\CLASS\mUtils.pas',
  GASPLHT in '..\CLASS\GASPLHT.pas' {GASPLHS},
  GALOGNT in '..\CLASS\GALOGNT.pas' {GALOGNS},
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
     //Application.Terminate;
     //Exit;
  end;
  GASPLHS := TGASPLHS.create(Application);
  GASPLHS.Show;
  GASPLHS.Refresh;

  Application.Initialize;
  Application.Title := '차량관리';
  Application.CreateForm(TGADMCOS, GADMCOS);
  Application.CreateForm(TGA0000S, GA0000S);
  GADMCOS.Tag := 0;
  GASPLHS.Hide;
  GASPLHS.Free;

  Application.Run;
end.
