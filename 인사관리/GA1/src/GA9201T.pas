unit GA9201T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, CheckLst;

type
  TGA9201S = class(TForm)
    CheckListBox1: TCheckListBox;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Label1: TLabel;
    bbt_delete: TBitBtn;
    Label2: TLabel;
    CheckListBox2: TCheckListBox;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA9201S: TGA9201S;

implementation

{$R *.DFM}

end.
