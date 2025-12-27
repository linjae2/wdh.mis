program GAZ;

uses
  Forms,
  Dialogs,
  GA0000T in 'GA0000T.pas' {GA0000S},
  GA0201T in '..\GA1\GA0201T.pas' {GA0201S},
  GA9460T in 'GA9460T.pas' {GA9460S},
  GA9451B in 'GA9451B.pas' {GA9451R},
  GA9452B in 'GA9452B.pas' {GA9452R},
  GA9470T in 'GA9470T.pas' {GA9470S},
  GA9470B in 'GA9470B.pas' {GA9470R},
  GA9452T in 'GA9452T.pas' {GA9452S},
  GA9450T in 'GA9450T.pas' {GA9450S},
  GA9450B in 'GA9450B.pas' {GA9450R},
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
////////////////////////////////////////////////////////////////////////////
     MessageDlg( '로그인 화면을 통해서 사용하십시요', mtWarning,[mbOK],0 );
     Application.Terminate;
     Exit;
//     s_UserId := '50768'; //김용호
/////////////////////////////////////////////////////////////////////////////
  end;
  GASPLHS := TGASPLHS.create(Application);
  GASPLHS.Show;
  GASPLHS.Refresh;

  Application.Initialize;
  Application.Title := '주차요금관리';
  Application.CreateForm(TGADMCOS, GADMCOS);
  Application.CreateForm(TGA0000S, GA0000S);
  GADMCOS.Tag := 0;
  GASPLHS.Hide;
  GASPLHS.Free;

  Application.Run;
end.
