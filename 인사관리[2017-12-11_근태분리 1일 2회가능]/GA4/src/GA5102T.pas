unit GA5102T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Grids, DBGrids;

type
  TGA5102S = class(TForm)
    Panel1: TPanel;
    bbt_close: TBitBtn;
    DBGrid1: TDBGrid;
    Label1: TLabel;
    Label2: TLabel;
    procedure bbt_closeClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA5102S: TGA5102S;

implementation

{$R *.DFM}

procedure TGA5102S.bbt_closeClick(Sender: TObject);
begin
  Close;
end;

procedure TGA5102S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := CaFree;
end;

end.
