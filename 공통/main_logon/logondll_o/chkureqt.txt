unit chkureqt;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, UltraGrid, StdCtrls, Buttons, ExtCtrls;

type
  TCHKFREQT = class(TForm)
    UltraGridREQT: TUltraGrid;
    Timer1: TTimer;
    BitBtnEXIT: TBitBtn;
    Timer2: TTimer;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Image1: TImage;
    procedure BitBtnEXITClick(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure Timer2Timer(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  CHKFREQT: TCHKFREQT;
  ImageCounter: integer;

implementation

{$R *.DFM}

procedure TCHKFREQT.BitBtnEXITClick(Sender: TObject);
begin
   Close;
end;

procedure TCHKFREQT.Timer1Timer(Sender: TObject);
begin
   BitBtnEXIT.Visible := True;
end;

procedure TCHKFREQT.Timer2Timer(Sender: TObject);
var ImageName: string;
begin
   try
   inc(ImageCounter);
   ImageName := '..\media\image' + inttostr(ImageCounter mod 9) + '.bmp';
   Image1.Picture.LoadFromFile(ImageName);
   except
     close;
   end;
end;

end.
