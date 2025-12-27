unit GC7500T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, myDialogs, StdCtrls, Buttons, ExtCtrls, ComCtrls;

type
  TGC7500S = class(TForm)
    Panel3: TPanel;
    BitBtnEnd: TBitBtn;
    Bbt_Preview: TBitBtn;
    Bbt_Print: TBitBtn;
    Panel1: TPanel;
    Label5: TLabel;
    dtp_f: TDateTimePicker;
    Label7: TLabel;
    dtp_t: TDateTimePicker;
    RadioGroup1: TRadioGroup;
    RadioGroup2: TRadioGroup;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GC7500S: TGC7500S;

implementation

{$R *.dfm}

end.
