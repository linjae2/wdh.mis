program adv_demo;

uses
  Forms,
  main in 'main.pas' {MainForm},
  env_opt in 'env_opt.pas' {frmEnvOpts},
  find in 'find.pas' {frmFind};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TMainForm, MainForm);
  Application.CreateForm(TfrmEnvOpts, frmEnvOpts);
  Application.CreateForm(TfrmFind, frmFind);
  Application.Run;
end.
