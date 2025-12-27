unit uMessage;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, mlinepanel, Shader, StdCtrls, RzPanel;

type
  TfMessage = class(TForm)
    PanelMain: TRzPanel;
    Label1: TLabel;
    ImageClose: TImage;
    Shader1: TShader;
    MultiLinePanelMSG: TMultiLinePanel;
    Timer1: TTimer;
    ImageWarning: TImage;
    ImageError: TImage;
    ImageInformation: TImage;
    procedure Timer1Timer(Sender: TObject);
    procedure ImageCloseClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fMessage: TfMessage;

implementation

{$R *.dfm}

procedure TfMessage.Timer1Timer(Sender: TObject);
begin
     Timer1.Enabled := False;
     Close;
end;

procedure TfMessage.ImageCloseClick(Sender: TObject);
begin
     Close;
end;

end.
