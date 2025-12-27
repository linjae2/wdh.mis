program GAE;

uses
  Forms,
  Dialogs,
  Windows,
  GA0000T in 'GA0000T.pas' {GA0000S},
  GA4250T in '..\GA3\GA4250T.pas' {GA4250S},
  GA4270T in '..\GA3\GA4270T.pas' {GA4270S},
  GA4260T in '..\GA3\GA4260T.pas' {GA4260S},
  GA4400T in '..\GA3\GA4400T.pas' {GA4400S},
  GADMCOT in '..\CLASS\GADMCOT.pas' {GADMCOS: TDataModule},
  SERPCOMM in '..\CLASS\SERPCOMM.pas',
  PCLASS2 in '..\CLASS\PCLASS2.pas',
  mUtils in '..\CLASS\mUtils.pas',
  GASPLHT in '..\CLASS\GASPLHT.pas' {GASPLHS},
  GA1001T in '..\GA1\GA1001T.pas' {GA1001S},
  GA4270B in '..\GA3\GA4270B.pas' {GA4270R};

{$R *.RES}
const UniqueAppStr : PChar = 'GAE';
var MutHandle: THandle = 0;

begin
   if ParamCount >= 2 then
   begin
      s_UserId := ParamStr(1);
      s_PassWord := ParamStr(2);
   end
   else
   begin
/////////////////////////////////////////////////////////////////////////////
      MessageDlg( '로그인 화면을 통해서 사용하십시요', mtWarning,[mbOK],0 );
      Application.Terminate;
      Exit;
//      s_UserId :=  '36033';
//////////////////////////////////////////////////////////////////////////////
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
  Application.CreateForm(TGADMCOS, GADMCOS);
  Application.CreateForm(TGA0000S, GA0000S);
  GASPLHS.Hide;
  GASPLHS.Free;

  Application.Run;
  Application.Terminate;
end.
