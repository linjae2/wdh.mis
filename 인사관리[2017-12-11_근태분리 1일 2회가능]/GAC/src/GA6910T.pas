unit GA6910T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGridEH, ComCtrls, StdCtrls, Mask, Buttons, ExtCtrls, Spin,
  DBCtrls, DBGrids;

type
  TGA6910S = class(TForm)
    Panel2: TPanel;
    bbt_delete: TBitBtn;
    bbt_close: TBitBtn;
    bbt_search: TBitBtn;
    bbt_save: TBitBtn;
    DBGrid1: TDBGrid;
    GroupBox2: TGroupBox;
    DBMemo1: TDBMemo;
    Label10: TLabel;
    ComboBox9: TComboBox;
    Label1: TLabel;
    BitBtn5: TBitBtn;
    BitBtn3: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA6910S: TGA6910S;

implementation

uses GA6000T;

{$R *.DFM}

procedure TGA6910S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA6910S := nil;
   Action := caFree;
end;

procedure TGA6910S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

end.
