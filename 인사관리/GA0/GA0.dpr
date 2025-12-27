program GA0;

uses
  Forms,
  Dialogs,
  Windows,
  GA0000T in 'GA0000T.pas' {GA0000S},
  GA2000T in 'GA2000T.pas' {GA2000S},
  GA2100T in 'GA2100T.pas' {GA2100S},
  GA2200T in 'GA2200T.pas' {GA2200S},
  GA2300T in 'GA2300T.pas' {GA2300S},
  GA2400T in 'GA2400T.pas' {GA2400S},
  GA2500T in 'GA2500T.pas' {GA2500S},
  GA2600T in 'GA2600T.pas' {GA2600S},
  GA2700T in 'GA2700T.pas' {GA2700S},
  GA2710T in 'GA2710T.pas' {GA2710S},
  GA3060T in 'GA3060T.pas' {GA3060S},
  GA8600B in 'GA8600B.pas' {GA8600R},
  GA8601B in 'GA8601B.pas' {GA8601R},
  GA8602B in 'GA8602B.pas' {GA8602R},
  GA8610B in 'GA8610B.pas' {GA8610R},
  GA8620B in 'GA8620B.pas' {GA8620R},
  GA8630B in 'GA8630B.pas' {GA8630R},
  GA8640B in 'GA8640B.pas' {GA8640R},
  GA8650B in 'GA8650B.pas' {GA8650R},
  GA8665B in 'GA8665B.pas' {GA8665R},
  GA8661B in 'GA8661B.pas' {GA8661R},
  GA8670B in 'GA8670B.pas' {GA8670R},
  GA8680B in 'GA8680B.pas' {GA8680R},
  GA2210T in 'GA2210T.pas' {GA2210S},
  GALOGNT in '..\GA1\GALOGNT.pas' {GALOGNS},
  GA0201T in '..\GA1\GA0201T.pas' {GA0201S},
  GA8690B in 'GA8690B.pas' {GA8690R},
  GA0900T in '..\GA1\GA0900T.pas' {GA0900S},
  GA0900B in '..\GA1\GA0900B.pas' {GA0900R},
  GA0160T in '..\GA1\GA0160T.pas' {GA0160S},
  GA8660B in 'GA8660B.pas' {GA8660R},
  GASPLHT in '..\CLASS\GASPLHT.pas' {GASPLHS},
  mUtils in '..\CLASS\mUtils.pas',
  SERPCOMM in '..\CLASS\SERPCOMM.pas',
  GADMCOT in '..\CLASS\GADMCOT.pas' {GADMCOS: TDataModule},
  PCLASS2 in '..\CLASS\PCLASS2.pas',
  GA1001T in 'GA1001T.pas' {GA1001S};

{$R *.RES}
const UniqueAppStr : PChar = 'GA0';
var MutHandle: THandle = 0;

begin
   if ParamCount >= 2 then
   begin
      s_UserId := ParamStr(1);
      s_PassWord := ParamStr(2);
   end
   else
   begin
///////////////////////////////////////////////////////////////
      MessageDlg( '로그인 화면을 통해서 사용하십시요', mtWarning,[mbOK],0 );
      Application.Terminate;
      Exit;
      s_UserId := '36033';
///////////////////////////////////////////////////////////////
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

   Application.Title := '채용관리';
   Application.CreateForm(TGA0000S, GA0000S);
  Application.CreateForm(TGADMCOS, GADMCOS);
  GASPLHS.Hide;
   GASPLHS.Free;

   Application.Run;
end.
