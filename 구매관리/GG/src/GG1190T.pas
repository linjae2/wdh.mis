unit GG1190T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls;

type
  TGG1190S0 = class(TForm)
    Panel2: TPanel;
    bbt_Exit: TBitBtn;
    bbt_Save: TBitBtn;
    Label1: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Edit1: TEdit;
    Edit2: TEdit;
    Edit4: TEdit;
    Edit5: TEdit;
    StaticText2: TStaticText;
    Label7: TLabel;
    Label8: TLabel;
    procedure bbt_ExitClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GG1190S0: TGG1190S0;

implementation

{$R *.DFM}

procedure TGG1190S0.bbt_ExitClick(Sender: TObject);
begin
  GG1190S0.Close;
end;

procedure TGG1190S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GG1190S0 := nil;
  Action := caFree;
end;

end.
