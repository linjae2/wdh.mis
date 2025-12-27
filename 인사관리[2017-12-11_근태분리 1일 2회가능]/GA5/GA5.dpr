program GA5;

uses
  Forms,
  Dialogs,
  GA9720T in 'src\GA9720T.pas' {GA9720S},
  GA0000T in 'src\GA0000T.pas' {GA0000S},
  GA1000T in '..\GA1\src\GA1000T.pas' {GA1000S},
  GA1001T in '..\GA1\src\GA1001T.pas' {GA1001S},
  GA3010T in '..\GA1\src\GA3010T.pas' {GA3010S},
  GA9810T in '..\GA1\src\GA9810T.pas' {GA9810S},
  GA9000T in '..\GA1\src\GA9000T.pas' {GA9000S},
  GA9800T in '..\GA1\src\GA9800T.pas' {GA9800S},
  GA0201T in '..\GA1\src\GA0201T.pas' {GA0201S},
  GA9740T in 'src\GA9740T.pas' {GA9740S},
  GA1300T in '..\GA1\src\GA1300T.pas' {GA1300S},
  mUtils in '..\common\pas\mUtils.pas',
  GASPLHT in '..\common\src\GASPLHT.pas' {GASPLHS},
  GALOGNT in '..\common\src\GALOGNT.pas' {GALOGNS},
  GADMCOT in '..\common\src\GADMCOT.pas' {GADMCOS: TDataModule},
  SERPCOMM in '..\common\pas\SERPCOMM.pas',
  PCLASS2 in '..\common\pas\PCLASS2.pas',
  GA5600T in '..\GA4\src\GA5600T.pas' {GA5600S},
  GA1200T in '..\GA1\src\GA1200T.pas' {GA1200S},
  GA9730T in 'src\GA9730T.pas' {GA9730S},
  GA9731T in 'src\GA9731T.pas' {GA9731S},
  GA8100B in 'src\GA8100B.pas' {GA8100R},
  GA9700T in 'src\GA9700T.pas' {GA9700S},
  GA9700B in 'src\GA9700B.pas' {GA9700R},
  GA8891B in 'src\GA8891B.pas' {GA8891R};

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
   //s_UserId := '36033';
 end;
  GASPLHS := TGASPLHS.create(Application);
  GASPLHS.Show;
  GASPLHS.Refresh;

  Application.Initialize;
  Application.Title := '인사관리';
  Application.CreateForm(TGADMCOS, GADMCOS);
  Application.CreateForm(TGA0000S, GA0000S);
  Application.CreateForm(TGA9730S, GA9730S);
  Application.CreateForm(TGA9731S, GA9731S);
  Application.CreateForm(TGA8100R, GA8100R);
  Application.CreateForm(TGA9700S, GA9700S);
  Application.CreateForm(TGA9700R, GA9700R);
  Application.CreateForm(TGA8891R, GA8891R);
  Application.Run;

//  GADMCOS.Tag := 2;
  GASPLHS.Hide;
  GASPLHS.Free;

end.
