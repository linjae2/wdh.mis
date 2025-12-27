//------------------------------------------------------------------------------
// 프로그램명 : 동료,상사평가자 선정(GA6001S)
// 서버명     :
// 개발일자   : 2004.04.
// 개발자     : 박정구
//------------------------------------------------------------------------------
unit GA6001T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGridEH, StdCtrls, Buttons, ExtCtrls, Mask;

type
  TGA6001S = class(TForm)
    Panel2: TPanel;
    bbt_close: TBitBtn;
    BitBtn1: TBitBtn;
    bbt_save: TBitBtn;
    GroupBox2: TGroupBox;
    Label3: TLabel;
    ComboBox15: TComboBox;
    DBGridEH1: TDBGridEH;
    DBGridEH2: TDBGridEH;
    Label1: TLabel;
    Edit1: TEdit;
    RadioGroup1: TRadioGroup;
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
  GA6001S: TGA6001S;

implementation

{$R *.DFM}

procedure TGA6001S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA6001S := nil;
   Action := caFree;
end;

procedure TGA6001S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

end.
