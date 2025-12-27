unit GB2521T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, Buttons;

type
  TGB2521S = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    ed_B_T1: TEdit;
    ed_C_T1: TEdit;
    ed_C_T2: TEdit;
    ed_D_T1: TEdit;
    ed_D_T2: TEdit;
    ed_A_T1: TEdit;
    ed_A_T2: TEdit;
    Panel4: TPanel;
    ed_C_G1: TEdit;
    ed_D_G1: TEdit;
    ed_D_G2: TEdit;
    ed_A_G1: TEdit;
    ed_A_G2: TEdit;
    Panel5: TPanel;
    Panel6: TPanel;
    Panel7: TPanel;
    Panel8: TPanel;
    Panel9: TPanel;
    bbt_OK: TBitBtn;
    procedure bbt_OKClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB2521S: TGB2521S;

implementation

uses GB2520T;

{$R *.DFM}

procedure TGB2521S.bbt_OKClick(Sender: TObject);
begin
  Close;
end;

end.
