program GA4;

uses
  Forms,
  Dialogs,
  Windows,
  GA0000T in 'src\GA0000T.pas' {GA0000S},
  GA9200T in 'src\GA9200T.pas' {GA9200S},
  GA9100T in 'src\GA9100T.pas' {GA9100S},
  GA9200B in 'src\GA9200B.pas' {GA9200R},
  GA9100B in 'src\GA9100B.pas' {GA9100R},
  GA5830T in '..\GA1\src\GA5830T.pas' {GA5830S},
  GA5110T in 'src\GA5110T.pas' {GA5110S},
  GA8840_2B in '..\GA1\src\GA8840_2B.pas' {GA8840_2R},
  GA8880_2B in '..\GA1\src\GA8880_2B.pas' {GA8880_2R},
  GA8890_1B in '..\GA1\src\GA8890_1B.pas' {GA8890_1R},
  GA8893B in 'src\GA8893B.pas' {GA8893R},
  GA8871B in 'src\GA8871B.pas' {GA8871R},
  GA0300T in 'src\GA0300T.pas' {GA0300S},
  GA5102T in 'src\GA5102T.pas' {GA5102S},
  GA5810T in 'src\GA5810T.pas' {GA5810S},
  GA8430B in 'src\GA8430B.pas' {GA8430R},
  GA8850B in 'src\GA8850B.pas' {GA8850R},
  GA8860B in 'src\GA8860B.pas' {GA8860R},
  GA8892B in 'src\GA8892B.pas' {GA8892R},
  GA8910B in 'src\GA8910B.pas' {GA8910R},
  GA0800T in 'src\GA0800T.pas' {GA0800S},
  GA1001T in '..\GA1\src\GA1001T.pas' {GA1001S},
  GA1000T in '..\GA1\src\GA1000T.pas' {GA1000S},
  GA1200T in '..\GA1\src\GA1200T.pas' {GA1200S},
  GA3010T in '..\GA1\src\GA3010T.pas' {GA3010S},
  GA9810T in '..\GA1\src\GA9810T.pas' {GA9810S},
  GA0201T in '..\GA1\src\GA0201T.pas' {GA0201S},
  GA5401T in 'src\GA5401T.pas' {GA5401S},
  GA5700T in 'src\GA5700T.pas' {GA5700S},
  GA8891B in 'src\GA8891B.pas' {GA8891R},
  GA5600T in 'src\GA5600T.pas' {GA5600S},
  GA9710T in 'src\GA9710T.pas' {GA9710S},
  GA7700T in '..\GA2\src\GA7700T.pas' {GA7700S},
  GA7150B in '..\GA2\src\GA7150B.pas' {GA7150R},
  GB8030T in 'src\GB8030T.pas' {GB8030S},
  GB8030B in 'src\GB8030B.pas' {GB8030R},
  GA5101T in 'src\GA5101T.pas' {GA5101S},
  GA8890B in 'src\GA8890B.pas' {GA8890R},
  GA0600T in '..\GA1\src\GA0600T.pas' {GA0600S},
  GA5400T in '..\GA1\src\GA5400T.pas' {GA5400S},
  GA9202T in '..\GA1\src\GA9202T.pas' {GA9202S},
  GA8840B in '..\GA1\src\GA8840B.pas' {GA8840R},
  GEWait in '..\common\src\GEWait.pas' {GEWaitFrm},
  mUtils in '..\common\pas\mUtils.pas',
  SERPCOMM in '..\common\pas\SERPCOMM.pas',
  GADMCOT in '..\common\src\GADMCOT.pas' {GADMCOS: TDataModule},
  GALOGNT in '..\common\src\GALOGNT.pas' {GALOGNS},
  GASPLHT in '..\common\src\GASPLHT.pas' {GASPLHS},
  PCLASS2 in '..\common\pas\PCLASS2.pas',
  GWFuncs in '..\common\pas\GWFuncs.pas',
  PCLASS1 in '..\common\pas\PCLASS1.pas',
  GA9700T in 'src\GA9700T.pas' {GA9700S},
  GA8870_1B in '..\GA1\src\GA8870_1B.pas' {GA8870_1R},
  GA8420B in 'src\ga8420b.pas' {GA8420R},
  GA9700B in 'src\GA9700B.pas' {GA9700R},
  GA8870B in 'src\GA8870B.pas' {GA8870R},
  GA8880B in 'src\GA8880B.pas' {GA8880R},
  GA8840_1B in '..\GA1\src\GA8840_1B.pas' {GA8840_1R},
  GA8880_1B in '..\GA1\src\GA8880_1B.pas' {GA8880_1R},
  GA9202_1B in 'src\GA9202_1B.pas' {GA9202_1R},
  GA5250T in '..\GA1\src\GA5250T.pas' {GA5250S},
  GA5672T in '..\GA1\src\GA5672T.pas' {GA5672S},
  GA5100T in '..\GA1\src\GA5100T.pas' {GA5100S},
  uDM in '..\common\src\uDM.pas' {DM: TDataModule},
  GAENTERADM in '..\GA1\src\GAENTERADM.pas' {GAENTERADMT},
  Road in '..\common\pas\Road.pas' {RoadU},
  GA9991T in '..\GA1\src\GA9991T.pas' {GA9991S},
  CheckDBGrid in '..\common\src\checkdbgrid.pas',
  GA9992B in 'src\GA9992B.pas' {GA9992R},
  base64 in '..\common\pas\base64.pas';

{$R *.RES}
const UniqueAppStr : PChar = 'GA4';
var MutHandle: THandle = 0;

begin


  if ParamCount >= 2 then
  begin
    s_UserId    := ParamStr(1);
    s_PassWord  := ParamStr(2);
    s_UserDept  := ParamStr(3);
  end
  else
  begin
    MessageDlg( '로그인 화면을 통해서 사용하십시요', mtWarning,[mbOK],0 );
    Application.Terminate;
    Exit;
    s_Userid := '02374';
    s_UserDept := '11AO';
  end;

  Application.Initialize;

  GASPLHS := TGASPLHS.create(Application);
  GASPLHS.Show;
  GASPLHS.Refresh;

  Application.Title   := '인사관리(부서용)';
  Application.CreateForm(TDM, DM);
  if (DM.Connect()) then
   begin
   Application.CreateForm(TGADMCOS, GADMCOS);
   Application.CreateForm(TGA0000S, GA0000S);
   GASPLHS.Hide;
   GASPLHS.Free;
  end;
  Application.Run;
  Application.Terminate;
end.
