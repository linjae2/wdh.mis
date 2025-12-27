unit GA8050T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGridEH, StdCtrls, Spin, Buttons, ExtCtrls;

type
  TGA8050S = class(TForm)
    Panel1: TPanel;
    bbt_close: TBitBtn;
    BitBtn1: TBitBtn;
    Panel2: TPanel;
    Label1: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    ComboBox1: TComboBox;
    ComboBox9: TComboBox;
    ComboBox10: TComboBox;
    DBGridEH1: TDBGridEH;
    BitBtn6: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA8050S: TGA8050S;

implementation

{$R *.DFM}

procedure TGA8050S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA8050S := nil;
   Action := caFree;
end;

procedure TGA8050S.bbt_closeClick(Sender: TObject);
begin
     GA8050S.Close;
     GA8050S.Free;
end;

end.
