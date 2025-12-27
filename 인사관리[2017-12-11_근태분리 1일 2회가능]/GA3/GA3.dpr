program GA3;

uses
  Forms,
  Dialogs,
  Windows,
  GA0000T in 'src\GA0000T.pas' {GA0000S},
  GA0400T in 'src\GA0400T.pas' {GA0400S},
  GA4200T in 'src\GA4200T.pas' {GA4200S},
  GA4250T in 'src\GA4250T.pas' {GA4250S},
  GA4260T in 'src\GA4260T.pas' {GA4260S},
  GA4270T in 'src\GA4270T.pas' {GA4270S},
  GA4300T in 'src\GA4300T.pas' {GA4300S},
  GA4350T in 'src\GA4350T.pas' {GA4350S},
  GA4400T in 'src\GA4400T.pas' {GA4400S},
  GA4460T in 'src\GA4460T.pas' {GA4460S},
  GA4450T in 'src\GA4450T.pas' {GA4450S},
  GA4500T in 'src\GA4500T.pas' {GA4500S},
  GA4600T in 'src\GA4600T.pas' {GA4600S},
  GA4650T in 'src\GA4650T.pas' {GA4650S},
  GA4700T in 'src\GA4700T.pas' {GA4700S},
  GA4800T in 'src\GA4800T.pas' {GA4800S},
  GA4100T in 'src\GA4100T.pas' {GA4100S},
  GA1001T in '..\GA1\src\GA1001T.pas' {GA1001S},
  GASPLHT in '..\common\src\GASPLHT.pas' {GASPLHS},
  GADMCOT in '..\common\src\GADMCOT.pas' {GADMCOS: TDataModule},
  GA4270B in 'src\GA4270B.pas' {GA4270R},
  mUtils in '..\common\pas\mUtils.pas',
  PCLASS2 in '..\common\pas\PCLASS2.pas',
  SERPCOMM in '..\common\pas\SERPCOMM.pas',
  GA0400B in 'src\GA0400B.pas' {GA0400R};

{$R *.RES}
const UniqueAppStr : PChar = 'GA3';
var MutHandle: THandle = 0;

begin
   if ParamCount >= 2 then
   begin
      s_UserId := ParamStr(1);
      s_PassWord := ParamStr(2);
   end
   else
   begin
///////////////////////////////////////////////////////////////////////
      MessageDlg( '로그인 화면을 통해서 사용하십시요', mtWarning,[mbOK],0 );
      Application.Terminate;
      Exit;
//      s_UserId :=  '36033';
///////////////////////////////////////////////////////////////////////////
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

  Application.Title := '교육관리';
  Application.CreateForm(TGA0000S, GA0000S);
  Application.CreateForm(TGASPLHS, GASPLHS);
  Application.CreateForm(TGADMCOS, GADMCOS);
  Application.CreateForm(TGA0400R, GA0400R);
  Application.Run;


  GASPLHS.Hide;
  GASPLHS.Free;
end.
