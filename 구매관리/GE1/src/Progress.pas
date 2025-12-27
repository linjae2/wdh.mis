unit Progress;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, StdCtrls, ExtCtrls;

type
  TfrmProgress = class(TForm)
    ProgressBar1: TProgressBar;
    Label2: TLabel;
    Label3: TLabel;
    Label1: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

  procedure ShowProgress(acct, cnt :String);  

var
  frmProgress: TfrmProgress;

implementation

{$R *.dfm}

procedure ShowProgress(acct, cnt :String);
begin
   Screen.Cursor := crHourGlass;
   frmProgress := TfrmProgress.Create(Application);
   frmProgress.Label3.Caption := acct;
	 frmProgress.Label4.Caption := cnt;
   frmProgress.Show;	
end;

end.
