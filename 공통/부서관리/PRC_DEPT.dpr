program PRC_DEPT;

uses
  Forms,
  TDEPTMAIN in 'TDEPTMAIN.pas' {TMAINS},
  TDEPT1100P in 'TDEPT1100P.pas' {TDEPT1100S},
  mUtils in '..\..\인사급여\CLASS\mUtils.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TTMAINS, TMAINS);
  Application.CreateForm(TTDEPT1100S, TDEPT1100S);
  Application.Run;
end.
