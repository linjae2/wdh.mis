program tbm;

uses
  Forms,
  uMainForm in 'src\uMainForm.pas' {frmMainForm},
  myQRPrev in 'src\myQRPrev.pas' {myQRPreview},
  GCCommon in 'pas\GCCommon.pas',
  GEWait in 'src\GEWait.pas' {GEWaitFrm},
  uAppEvents in 'pas\uAppEvents.pas',
  uError in 'src\uError.pas' {frmError},
  uMainMDI in 'src\uMainMDI.pas' {frmMainMDI},
  uTableLayout2 in 'src\uTableLayout2.pas' {frmTableLayout2},
  uTableLayout in 'src\uTableLayout.pas' {frmTableLayout},
  GWFuncs in 'pas\GWFuncs.pas',
  uQueryForm in 'src\uQueryForm.pas' {frmQuery},
  uLockInfo in 'src\uLockInfo.pas' {frmLockInfo},
  writexls in 'pas\writexls.pas',
  uConChange in 'src\uConChange.pas' {fConChange},
  uScripter in 'src\uScripter.pas' {frmScripter},
  uDBScrBackup in 'src\uDBScrBackup.pas' {frmdbsrcbackup};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TfrmMainMDI, frmMainMDI);
  Application.CreateForm(TfrmMainForm, frmMainForm);
  Application.Run;
end.
