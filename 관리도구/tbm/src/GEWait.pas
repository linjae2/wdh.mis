unit GEWait;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  ComCtrls, StdCtrls, ExtCtrls;

type
  TGEWaitFrm = class(TForm)
    Panel1: TPanel;
    lbl_Wait: TLabel;
    Bevel1: TBevel;
    lbl_Message: TLabel;
    Animate1: TAnimate;
    Img_Wait: TImage;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GEWaitFrm: TGEWaitFrm;

implementation

{$R *.DFM}

procedure TGEWaitFrm.FormCreate(Sender: TObject);
begin
   Animate1.Play(1, 8, 8);
   Application.ProcessMessages;
end;

procedure TGEWaitFrm.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Animate1.Stop;
end;

end.


