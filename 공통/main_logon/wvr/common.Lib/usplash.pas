unit usplash;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, jpeg, ExtCtrls;

type
  TFSPLASH = class(TForm)
    Shape1: TShape;
    Image1: TImage;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FSPLASH: TFSPLASH;

implementation

{$R *.dfm}

procedure TFSPLASH.FormClose(Sender: TObject; var Action: TCloseAction);
begin
     FSPLASH := nil;
end;

end.
