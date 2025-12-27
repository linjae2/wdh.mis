program PRC_DEPT;

uses
  Forms,
  TDEPTMAIN in 'src\TDEPTMAIN.pas' {TMAINS},
  TDEPT1100P in 'src\TDEPT1100P.pas' {TDEPT1100S},
  SERPCOMM in '..\..\鞭咯包府\common\pas\SERPCOMM.pas',
  mUtils in '..\..\鞭咯包府\common\pas\mUtils.pas',
  GBDMT in '..\..\鞭咯包府\common\src\GBDMT.pas' {GBDMS: TDataModule};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TTMAINS, TMAINS);
  Application.CreateForm(TTDEPT1100S, TDEPT1100S);
  Application.CreateForm(TGBDMS, GBDMS);
  Application.Run;
end.
