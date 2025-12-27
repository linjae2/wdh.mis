program Upr;

uses
  Forms,
  uUploadMain in 'src\uUploadMain.pas' {fUploadMain},
  myDialogs in 'pas\myDialogs.pas';

{$R *.res}

begin
   Application.Initialize;

   Application.CreateForm(TfUploadMain, fUploadMain);
  Application.Run;
end.

