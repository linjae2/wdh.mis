unit uModalessMsg;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, Buttons, mlinepanel, GradRoundBtn; //, ShadowUnit;

type
  TfModalessMsg = class(TForm)
    MultiLinePanelMSG: TMultiLinePanel;
    Timer: TTimer;
    Panel1: TPanel;
    Timer1: TTimer;
    Image1: TImage;
    SpeedButtonOK: TGradRoundBtn;
    procedure TimerTimer(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure SpeedButtonOKClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
  public
  end;

var
  fModalessMsg: TfModalessMsg;

implementation

{$R *.DFM}


procedure TfModalessMsg.TimerTimer(Sender: TObject);
begin
  Close;
end;

procedure TfModalessMsg.Timer1Timer(Sender: TObject);
begin
  BringToFront();
end;

procedure TfModalessMsg.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  Timer1.Enabled := False;
end;

procedure TfModalessMsg.SpeedButtonOKClick(Sender: TObject);
begin
  Close;
end;

procedure TfModalessMsg.Button1Click(Sender: TObject);
begin
  Close;
end;

end.
