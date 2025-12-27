program GA2;

uses
  Forms,
  Windows,
  Dialogs,
  GA0000T in 'src\GA0000T.pas' {GA0000S},
  GA7100T in 'src\GA7100T.pas' {GA7100S},
  GA7150T in 'src\GA7150T.pas' {GA7150S},
  GA7200T in 'src\GA7200T.pas' {GA7200S},
  GA7300T in 'src\GA7300T.pas' {GA7300S},
  GA7410T in 'src\GA7410T.pas' {GA7410S},
  GA7500T in 'src\GA7500T.pas' {GA7500S},
  GA7600T in 'src\GA7600T.pas' {GA7600S},
  GA7700T in 'src\GA7700T.pas' {GA7700S},
  GA7800T in 'src\GA7800T.pas' {GA7800S},
  GA7500B in 'src\GA7500B.pas' {GA7500R},
  GA7490B in 'src\GA7490B.pas' {GA7490R},
  GA8481B in 'src\GA8481B.pas' {GA8481R},
  GA1901T in 'src\GA1901T.pas' {GA1901S},
  GA7130B in 'src\GA7130B.pas' {GA7130R},
  GA7160B in 'src\GA7160B.pas' {GA7160R},
  GA7330B in 'src\GA7330B.pas' {GA7330R},
  GA7401T in 'src\GA7401T.pas' {GA7401S},
  GA7620B in 'src\GA7620B.pas' {GA7620R},
  GA3045T in 'src\GA3045T.pas' {GA3045S},
  GA7140B in 'src\GA7140B.pas' {GA7140R},
  GA7150B in 'src\GA7150B.pas' {GA7150R},
  GA7180T in 'src\GA7180T.pas' {GA7180S},
  GA7110T in 'src\GA7110T.pas' {GA7110S},
  GA7155T in 'src\GA7155T.pas' {GA7155S},
  GA7180B in 'src\GA7180B.pas' {GA7180R},
  GA7190T in 'src\GA7190T.pas' {GA7190S},
  GA7190B in 'src\GA7190B.pas' {GA7190R},
  GA7157T in 'src\GA7157T.pas' {GA7157S},
  GA7010T in 'src\GA7010T.pas' {GA7010S},
  GA7530B in 'src\GA7530B.pas' {GA7530R},
  GA0700T in 'src\GA0700T.pas' {GA0700S},
  GA7520B in 'src\GA7520B.pas' {GA7520R},
  GA7570B in 'src\GA7570B.pas' {GA7570R},
  GA7540B in 'src\GA7540B.pas' {GA7540R},
  GA7550B in 'src\GA7550B.pas' {GA7550R},
  GA7156T in 'src\GA7156T.pas' {GA7156S},
  GA3040T in 'src\GA3040T.pas' {GA3040S},
  GA7200B in 'src\GA7200B.pas' {GA7200R},
  GA7120B in 'src\GA7120B.pas' {GA7120R},
  GA7301T in 'src\GA7301T.pas' {GA7301S},
  GA7340B in 'src\GA7340B.pas' {GA7340R},
  GA7350B in 'src\GA7350B.pas' {GA7350R},
  GA7360B in 'src\GA7360B.pas' {GA7360R},
  GA7400B in 'src\GA7400B.pas' {GA7400R},
  GA7410B in 'src\GA7410B.pas' {GA7410R},
  GA7420B in 'src\GA7420B.pas' {GA7420R},
  GA7510B in 'src\GA7510B.pas' {GA7510R},
  GA7560B in 'src\GA7560B.pas' {GA7560R},
  GA8100B in 'src\GA8100B.pas' {GA8100R},
  GA8490B in 'src\GA8490B.pas' {GA8490R},
  GA8491B in 'src\GA8491B.pas' {GA8491R},
  GA5102T in 'src\GA5102T.pas' {GA5102S},
  GA9000T in '..\GA1\src\GA9000T.pas' {GA9000S},
  GA1300T in '..\GA1\src\GA1300T.pas' {GA1300S},
  GA9010T in '..\GA1\src\GA9010T.pas' {GA9010S},
  GA9810T in '..\GA1\src\GA9810T.pas' {GA9810S},
  GA1000T in '..\GA1\src\GA1000T.pas' {GA1000S},
  GA1001T in '..\GA1\src\GA1001T.pas' {GA1001S},
  GA2200T in '..\GA0\src\GA2200T.pas' {GA2200S},
  GA8602B in '..\GA0\src\GA8602B.pas' {GA8602R},
  GA2210T in '..\GA0\src\GA2210T.pas' {GA2210S},
  GA5201T in '..\GA1\src\GA5201T.pas' {GA5201S},
  GA5200T in '..\GA1\src\GA5200T.pas' {GA5200S},
  GA0900T in '..\GA1\src\GA0900T.pas' {GA0900S},
  GA0900B in '..\GA1\src\GA0900B.pas' {GA0900R},
  GA0201T in '..\GA1\src\GA0201T.pas' {GA0201S},
  GA9731T in 'src\GA9731T.pas' {GA9731S},
  GA9730T in 'src\GA9730T.pas' {GA9730S},
  GA1200T in '..\GA1\src\GA1200T.pas' {GA1200S},
  GA7501T in 'src\GA7501T.pas' {GA7501S},
  GA7420T in 'src\GA7420T.pas' {GA7420S},
  GA7400_1T in 'src\GA7400_1T.pas' {GA7400_1S},
  PCLASS2 in '..\common\pas\PCLASS2.pas',
  SERPCOMM in '..\common\pas\SERPCOMM.pas',
  GADMCOT in '..\common\src\GADMCOT.pas' {GADMCOS: TDataModule},
  GALOGNT in '..\common\src\GALOGNT.pas' {GALOGNS},
  GASPLHT in '..\common\src\GASPLHT.pas' {GASPLHS},
  mUtils in '..\common\pas\mUtils.pas',
  GA7430T in 'src\GA7430T.pas' {GA7430S},
  GA3010T in '..\GA1\src\GA3010T.pas' {GA3010S},
  GA3050T in 'src\GA3050T.pas' {GA3050S},
  GA3070T in 'src\GA3070T.pas' {GA3070S},
  GA7400T in 'src\GA7400T.pas' {GA7400S},
  GA8690B in '..\GA0\src\GA8690B.pas' {GA8690R},
  GA3060T in 'src\GA3060T.pas' {GA3060S},
  GA8500B in 'src\GA8500B.pas' {GA8500R};

{$R *.RES}
const UniqueAppStr : PChar = 'GA2';
var MutHandle: THandle = 0;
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
//     s_UserId := '50538';
      s_UserId := '02109';
/////////////////////////////////////////////////////////////////////////////
  end;
  GASPLHS := TGASPLHS.create(Application);
  GASPLHS.Show;
  GASPLHS.Refresh;

  Application.Initialize;

  //동일 Application 실행방지용으로 추가
  MutHandle := OpenMuTex(MUTEX_ALL_ACCESS,False,UniqueAppStr);
  if MutHandle = 0 then CreateMuTex(Nil,False,UniqueAppStr);
  if MutHandle <> 0 then
  begin
     ShowMessage('이미 실행 중입니다');
     exit;
  end;

  Application.Title := '교육연구실';
  Application.CreateForm(TGADMCOS, GADMCOS);
  Application.CreateForm(TGA0000S, GA0000S);
  Application.CreateForm(TGA8500R, GA8500R);
  GADMCOS.Tag := 1;
  GASPLHS.Hide;
  GASPLHS.Free;

  Application.Run;
  Application.Terminate;

end.
