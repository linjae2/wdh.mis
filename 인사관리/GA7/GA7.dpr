program GA7;

uses
  Forms,
  Dialogs,
  GA0000T in 'GA0000T.pas' {GA0000S},
  GALOGNT in '..\GA1\GALOGNT.pas' {GALOGNS},
  GA9500T in 'GA9500T.pas' {GA9500S},
  GA1001T in '..\GA1\GA1001T.pas' {GA1001S},
  GA1300T in '..\GA1\GA1300T.pas' {GA1300S},
  GA0201T in 'GA0201T.pas' {GA0201S},
  GA8964B in 'GA8964B.pas' {GA8964R},
  GA8965B in 'GA8965B.pas' {GA8965R},
  GA8966B in 'GA8966B.pas' {GA8966R},
  GA9510T in 'GA9510T.pas' {GA9510S},
  GA9520T in 'GA9520T.pas' {GA9520S},
  GA9600T in 'GA9600T.pas' {GA9600S},
  GA9610T in 'GA9610T.pas' {GA9610S},
  GA9620T in 'GA9620T.pas' {GA9620S},
  GA9810T in '..\GA1\GA9810T.pas' {GA9810S},
  GA0950T in '..\GA1\GA0950T.pas' {GA0950S},
  GA0950B in '..\GA1\GA0950B.pas' {GA0950R},
  GA9550T in '..\GA8\GA9550T.pas' {GA9550S},
  GA9560T in '..\GA8\GA9560T.pas' {GA9560S},
  GA9400T in '..\GA9\GA9400T.pas' {GA9400S},
  GA9401T in '..\GA9\GA9401T.pas' {GA9401S},
  GA9410B in '..\GA9\GA9410B.pas' {GA9410R},
  GA9410T in '..\GA9\GA9410T.pas' {GA9410S},
  GA9420B in '..\GA9\GA9420B.pas' {GA9420R},
  GA9420T in '..\GA9\GA9420T.pas' {GA9420S},
  GA9430B in '..\GA9\GA9430B.pas' {GA9430R},
  GA9430T in '..\GA9\GA9430T.pas' {GA9430S},
  GA9450B in '..\GAZ\GA9450B.pas' {GA9450R},
  GA9450T in '..\GAZ\GA9450T.pas' {GA9450S},
  GA9451B in '..\GAZ\GA9451B.pas' {GA9451R},
  GA9452B in '..\GAZ\GA9452B.pas' {GA9452R},
  GA9452T in '..\GAZ\GA9452T.pas' {GA9452S},
  GA9460T in '..\GAZ\GA9460T.pas' {GA9460S},
  GA9470B in '..\GAZ\GA9470B.pas' {GA9470R},
  GA9470T in '..\GAZ\GA9470T.pas' {GA9470S},
  GA0900B in '..\GA1\GA0900B.pas' {GA0900R},
  GA0900T in '..\GA1\GA0900T.pas' {GA0900S},
  GA8956B in 'GA8956B.pas' {GA8956R},
  mUtils in '..\CLASS\mUtils.pas',
  GASPLHT in '..\CLASS\GASPLHT.pas' {GASPLHS},
  GADMCOT in '..\CLASS\GADMCOT.pas' {GADMCOS: TDataModule},
  SERPCOMM in '..\CLASS\SERPCOMM.pas',
  PCLASS2 in '..\CLASS\PCLASS2.pas';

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
//  s_UserId := '36033';
  GASPLHS := TGASPLHS.create(Application);
  GASPLHS.Show;
  GASPLHS.Refresh;

  Application.Initialize;
  Application.Title := '민방위관리';
  Application.CreateForm(TGADMCOS, GADMCOS);
  Application.CreateForm(TGA0000S, GA0000S);
  //  GADMCOS.Tag := 0;
  GASPLHS.Hide;
  GASPLHS.Free;

  Application.Run;
end.
