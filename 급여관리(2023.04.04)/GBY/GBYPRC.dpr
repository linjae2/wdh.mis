program GBYPRC;

uses
  Forms,
  Windows,
  Dialogs,
  sysutils,
  gbymain in 'src\gbymain.pas' {gbmain},
  GB0300T in 'src\GB0300T.pas' {GB0300S},
  GA9810T in 'src\GA9810T.pas' {GA9810S},
  GB5205B in 'src\GB5205B.pas' {GB5205R},
  GB5450T in 'src\GB5450T.pas' {GB5450S},
  GBPYWELM in '..\common\pas\h\GBPYWELM.pas',
  gbyradjt_cls in '..\common\pas\gbyradjt_cls.pas',
  mUtils in '..\common\pas\mUtils.pas',
  myQRPrev in '..\common\src\myQRPrev.pas' {myQRPreview},
  dateUtil in '..\common\pas\dateutil.pas',
  SERPMSGU in 'src\SERPMSGU.pas' {SERPMSGF},
  GBYRADJT in '..\common\pas\h\GBYRADJT.pas',
  GASPLHT in '..\common\src\GASPLHT.pas' {GASPLHS},
  GBDMT in '..\common\src\GBDMT.pas' {GBDMS: TDataModule},
  SERPCOMM in '..\common\pas\SERPCOMM.pas',
  GBYRADJMT in '..\common\pas\h\GBYRADJMT.pas',
  GB5206B in 'src\GB5206B.pas' {GB5206R},
  GB5207B in 'src\GB5207B.pas' {GB5207R},
  GB5201B in 'src\GB5201B.pas' {GB5201R},
  GB54401T in 'src\GB54401T.pas' {GB54401S},
  comfunc in '..\common\pas\comfunc.pas',
  GBRETNPT in '..\common\pas\h\GBRETNPT.pas',
  GBSALBCT in '..\common\pas\h\GBSALBCT.pas',
  GBSASOCT in '..\common\pas\h\GBSASOCT.pas',
  GBTAXRAT in '..\common\pas\h\GBTAXRAT.pas',
  GBYCREDT in '..\common\pas\h\GBYCREDT.pas',
  pay in '..\common\pas\h\pay.pas',
  GAAPOINT in '..\common\pas\h\GAAPOINT.pas',
  GBBFWKPT in '..\common\pas\h\GBBFWKPT.pas',
  GBCARECT in '..\common\pas\h\GBCARECT.pas',
  GBDEBPYT in '..\common\pas\h\GBDEBPYT.pas',
  GBJAEHYT in '..\common\pas\h\GBJAEHYT.pas',
  GBKTEMPT in '..\common\pas\h\GBKTEMPT.pas',
  GBMAWULT in '..\common\pas\h\GBMAWULT.pas',
  GBMOSALT in '..\common\pas\h\GBMOSALT.pas',
  GBNPENCT in '..\common\pas\h\GBNPENCT.pas',
  GBPYNMMT in '..\common\pas\h\GBPYNMMT.pas',
  GBREMNCT in '..\common\pas\h\GBREMNCT.pas',
  GBRETIRT in '..\common\pas\h\GBRETIRT.pas',
  GBSPALHT in '..\common\pas\h\GBSPALHT.pas',
  GB5240T in 'src\GB5240T.pas' {GB5240S},
  GB5241T in 'src\GB5241T.pas' {GB5241S},
  PCLASS2 in '..\common\pas\PCLASS2.pas',
  GB5410T in 'src\GB5410T.pas' {GB5410S},
  GB5600T in 'src\GB5600T.pas' {GB5600S},
  GB5420B in 'src\GB5420B.pas' {GB5420R},
  GB5420T in 'src\GB5420T.pas' {GB5420S},
  GB5421B in 'src\GB5421B.pas' {GB5421R},
  GB5430T in 'src\GB5430T.pas' {GB5430S},
  GB5431B in 'src\GB5431B.pas' {GB5431R},
  GB5432B in 'src\GB5432B.pas' {GB5432R},
  GB5433B in 'src\GB5433B.pas' {GB5433R},
  GB5500T in 'src\GB5500T.pas' {GB5500S},
  GB5510B in 'src\GB5510B.pas' {GB5510R},
  GB5510T in 'src\GB5510T.pas' {GB5510S},
  gby_p_05 in '..\common\pas\gby_p_05.pas',
  gby_p_03_1 in '..\common\pas\gby_p_03_1.pas',
  gby_p_03 in '..\common\pas\gby_p_03.pas',
  GBYRMEDI in '..\common\pas\h\GBYRMEDI.pas',
  gby_p_04 in '..\common\pas\gby_p_04.pas',
  GB0200T in 'src\GB0200T.pas' {GB0200S},
  GB5410_2005B in 'src\GB5410_2005B.pas' {GB5410_2005R},
  GB5460T in 'src\GB5460T.pas' {GB5460S},
  GB5210T in 'src\GB5210T.pas' {GB5210S},
  GB5200B in 'src\GB5200B.pas' {GB5200R},
  GB5210B in 'src\GB5210B.pas' {GB5210R},
  gby_p_03_2 in '..\common\pas\gby_p_03_2.pas',
  GB1112T in '..\GB\src\GB1112T.pas' {GB1112S},
  gbx_p_01 in '..\common\pas\gbx_p_01.pas',
  gby_px_01 in '..\common\pas\gby_px_01.pas',
  gbyradjt_p_01_2005 in '..\common\pas\gbyradjt_p_01_2005.pas',
  GB5202B in 'src\GB5202B.pas' {GB5202R},
  GB5301B in 'src\GB5301B.pas' {GB5301R},
  GB54501T in 'src\GB54501T.pas' {GB54501S},
  GB54501B in 'src\GB54501B.pas' {GB54501R},
  GB5410_2007B in 'src\GB5410_2007B.pas' {GB5410_2007R},
  gbyradjt_p_01_2008 in '..\common\pas\gbyradjt_p_01_2008.pas',
  GB5302B in 'src\GB5302B.pas' {GB5302R},
  GB5307B in 'src\GB5307B.pas' {GB5307R},
  GB5205_2009B in 'src\GB5205_2009B.pas' {GB5205_2009R},
  GB5206_2009B in 'src\GB5206_2009B.pas' {GB5206_2009R},
  GB5211_2009B in 'src\GB5211_2009B.pas' {GB5211_2009R},
  GB5307_2009B in 'src\GB5307_2009B.pas' {GB5307_2009R},
  GB5302_2009B in 'src\GB5302_2009B.pas' {GB5302_2009R},
  GB5410_2009B in 'src\GB5410_2009B.pas' {GB5410_2009R},
  GB5205_2010B in 'src\GB5205_2010B.pas' {GB5205_2010R},
  GB5307_2010B in 'src\GB5307_2010B.pas' {GB5307_2010R},
  GB5302_2010B in 'src\GB5302_2010B.pas' {GB5302_2010R},
  GB5206_2010B in 'src\GB5206_2010B.pas' {GB5206_2010R},
  GB5410_2010B in 'src\GB5410_2010B.pas' {GB5410_2010R},
  GBYPROT in 'src\GBYPROT.pas' {GBYPROU},
  gbyradjt_p_01_gbypr in 'src\gbyradjt_p_01_gbypr.pas',
  gby_px_01_pro in 'src\gby_px_01_pro.pas',
  GB5205_2011B in 'src\GB5205_2011B.pas' {GB5205_2011R},
  GB5206_2011B in 'src\GB5206_2011B.pas' {GB5206_2011R},
  GB5208_2011B in 'src\GB5208_2011B.pas' {GB5208_2011R},
  GB5410_2011B in 'src\GB5410_2011B.pas' {GB5410_2011R},
  GB5302_2011B in 'src\GB5302_2011B.pas' {GB5302_2011R},
  GB5210NB in 'src\GB5210NB.pas' {GB5210RN},
  GB5243T in 'src\GB5243T.pas' {GB5243S},
  GB5307_2012B in 'src\GB5307_2012B.pas' {GB5307_2012R},
  GB5302_2012B in 'src\GB5302_2012B.pas' {GB5302_2012R},
  GB5410_2012B in 'src\GB5410_2012B.pas' {GB5410_2012R},
  uDM in '..\common\src\uDM.pas' {DM: TDataModule};

{$R *.res}
const UniqueAppStr : PChar = 'GBYPRC';
var MutHandle: THandle = 0;
begin
  gbDebug := UserIPExistsINDevIP(GetUserIP, DEVELOPER_IP);

  if ParamCount > 2 then
    begin
      s_UserId := ParamStr(1);
      s_PassWord := ParamStr(2);
      s_UserDept := ParamStr(3);
    end
  else
    begin
  ////////////////////////////////////////////////////////////////////////////
       MessageDlg( '로그인 화면을 통해서 사용하십시요', mtWarning,[mbOK],0 );
       Application.Terminate;
       Exit;
       s_UserId := 'D0002';
       s_PassWord := '0044';
       s_UserDept := '22BA';
  /////////////////////////////////////////////////////////////////////////////
    end;
  Application.Initialize;
  Application.Title := '연말정산관리';
  Application.CreateForm(TGBDMS, GBDMS);
  Application.CreateForm(Tgbmain, gbmain);
  Application.CreateForm(TDM, DM);
  Application.Run;
  Application.Terminate;
end.
