program find_err;

uses
  Forms,
  ufind_err in 'ufind_err.pas' {Form1};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
