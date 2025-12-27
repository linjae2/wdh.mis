unit UMESSAGE;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, RzButton;

type
  TFMESSAGE = class(TForm)
    Shape1: TShape;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    RzBitBtn1: TRzBitBtn;
    procedure RzBitBtn1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FMESSAGE: TFMESSAGE;

implementation

{$R *.dfm}

procedure TFMESSAGE.RzBitBtn1Click(Sender: TObject);
begin
     Close;
end;

end.
