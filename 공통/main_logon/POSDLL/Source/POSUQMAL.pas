unit POSUQMAL;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, quickrpt, ExtCtrls, StdCtrls;

type
  TPOSFQMAL = class(TForm)
    QuickRep1: TQuickRep;
    QRLabel1: TQRLabel;
    QRShape3: TQRShape;
    QRLabel7: TQRLabel;
    QRShape18: TQRShape;
    QRLabel4: TQRLabel;
    QRShape10: TQRShape;
    QRShape21: TQRShape;
    QRShape22: TQRShape;
    QRLabel39: TQRLabel;
    QRLabel42: TQRLabel;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRShape14: TQRShape;
    QRShape7: TQRShape;
    QRShape8: TQRShape;
    QRLabel6: TQRLabel;
    QRShape9: TQRShape;
    QRRichText1: TQRRichText;
    QRImage1: TQRImage;
    QRShape4: TQRShape;
    QRLabel5: TQRLabel;
    QRLabel8: TQRLabel;
    QRBand1: TQRBand;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  POSFQMAL: TPOSFQMAL;

implementation

uses POSUPANS;


{$R *.DFM}


procedure TPOSFQMAL.FormCreate(Sender: TObject);
begin
    POSFPANS.BitBtn4Click(Sender);//조회먼저
    //화면에 보낸다.
    QRLabel39.Caption := POSFPANS.StringGrid2.Cells[0,POSFPANS.StringGrid2.Row];
    QRLabel42.Caption := POSFPANS.StringGrid2.Cells[2,POSFPANS.StringGrid2.Row]
               + ' / ' + POSFPANS.StringGrid2.Cells[3,POSFPANS.StringGrid2.Row];
    QRLabel2.Caption  := POSFPANS.StringGrid2.Cells[1,POSFPANS.StringGrid2.Row];
    if POSFPANS.StringGrid2.Cells[6,POSFPANS.StringGrid2.Row] <> '' then
          QRLabel8.Caption := POSFPANS.LabelFILENAME.Caption
    else  QRLabel8.Caption := '';
    QRRichText1.Lines.Clear;
    QRRichText1.Lines.Add(POSFPANS.Memo2.Text);
end;


end.
