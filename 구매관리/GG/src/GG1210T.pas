unit GG1210T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, Buttons, ComCtrls;

type
  TGG1210S0 = class(TForm)
    bbt_Print: TBitBtn;
    bbt_Exit: TBitBtn;
    Label1: TLabel;
    Panel1: TPanel;
    RadioGroup1: TRadioGroup;
    bbt_Preview: TBitBtn;
    procedure bbt_ExitClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_PreviewClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GG1210S0: TGG1210S0;

implementation

uses GG1210B;

{$R *.DFM}

procedure TGG1210S0.bbt_ExitClick(Sender: TObject);
begin
  GG1210S0.Close;
end;

procedure TGG1210S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GG1210S0 := nil;
  Action := caFree;
end;

procedure TGG1210S0.bbt_PreviewClick(Sender: TObject);
begin
   GG1210R0 := TGG1210R0.Create(Application);
   GG1210R0.QuickRep1.Preview;
   GG1210R0.Close;
end;

end.
