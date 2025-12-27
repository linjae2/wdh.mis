unit GASPLHT;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, ComCtrls;

type
  TGASPLHS = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    Lbl_Message: TLabel;
    Animate1: TAnimate;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GASPLHS: TGASPLHS;

implementation

{$R *.DFM}

procedure TGASPLHS.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := CaFree;
end;

procedure TGASPLHS.FormCreate(Sender: TObject);
begin
   Animate1.Active := True;
end;

end.
