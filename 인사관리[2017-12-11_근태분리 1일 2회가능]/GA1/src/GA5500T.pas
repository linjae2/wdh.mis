unit GA5500T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, DBCtrls, StdCtrls, Mask, Grids, DBGridEH, Buttons, ExtCtrls;

type
  TGA5450S = class(TForm)
    Panel1: TPanel;
    bbt_delete: TBitBtn;
    bbt_close: TBitBtn;
    bbt_save: TBitBtn;
    bbt_print: TBitBtn;
    bbt_input: TBitBtn;
    bbt_find: TBitBtn;
    GroupBox1: TGroupBox;
    Memo1: TMemo;
    DBGridEH1: TDBGridEH;
    GroupBox2: TGroupBox;
    Label85: TLabel;
    Label10: TLabel;
    Label13: TLabel;
    Label2: TLabel;
    MaskEdit10: TMaskEdit;
    Edit1: TEdit;
    DBLCBox099: TDBLookupComboBox;
    DTP1: TDateTimePicker;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA5450S: TGA5450S;

implementation

{$R *.DFM}

end.
