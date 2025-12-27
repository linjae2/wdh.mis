program GAC;

uses
  Forms,
  Dialogs,
  Windows,
  GA0000T in 'GA0000T.pas' {GA0000S},
  GA6920T in 'GA6920T.pas' {GA6920S},
  GA6070T in 'GA6070T.pas' {GA6070S},
  GA6050T in 'GA6050T.pas' {GA6050S},
  GA6060T in 'GA6060T.pas' {GA6060S},
  GA6150T in 'GA6150T.pas' {GA6150S},
  GA6000T in 'GA6000T.pas' {GA6000S},
  GA6010T in 'GA6010T.pas' {GA6010S},
  GA6020T in 'GA6020T.pas' {GA6020S},
  GA6100T in 'GA6100T.pas' {GA6100S},
  GA6110T in 'GA6110T.pas' {GA6110S},
  GA6160T in 'GA6160T.pas' {GA6160S},
  GA0900B in 'GA0900B.pas' {GA0900R},
  GA0900T in 'GA0900T.pas' {GA0900S},
  GA0201T in 'GA0201T.pas' {GA0201S},
  SERPCOMM in '..\CLASS\SERPCOMM.pas',
  PCLASS2 in '..\CLASS\PCLASS2.pas',
  mUtils in '..\CLASS\mUtils.pas',
  GASPLHT in '..\CLASS\GASPLHT.pas' {GASPLHS},
  GALOGNT in '..\CLASS\GALOGNT.pas' {GALOGNS},
  GADMCOT in '..\CLASS\GADMCOT.pas' {GADMCOS: TDataModule};

{$R *.RES}
const UniqueAppStr : PChar = 'GAC';
var MutHandle: THandle = 0;

begin
   if ParamCount >= 2 then
   begin
      s_UserId := ParamStr(1);
      s_PassWord := ParamStr(2);
   end
   else
   begin
///////////////////
     MessageDlg( '로그인 화면을 통해서 사용하십시요', mtWarning,[mbOK],0 );
     Application.Terminate;
     Exit;
     s_UserId := '36033';
/////////////////////////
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

   Application.Title := '인사고과관리';
   Application.CreateForm(TGADMCOS, GADMCOS);
  Application.CreateForm(TGA0000S, GA0000S);
  GASPLHS.Hide;
   GASPLHS.Free;

   Application.Run;
   Application.Terminate;
end.
