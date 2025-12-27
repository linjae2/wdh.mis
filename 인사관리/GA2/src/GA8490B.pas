unit GA8490B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, quickrpt, ExtCtrls;

type
  TGA8490R = class(TForm)
    QuickRep1: TQuickRep;
    Band1: TQRBand;
    QRLabel7: TQRLabel;
    Subject: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRShape1: TQRShape;
    QRLabelNM: TQRLabel;
    QRLabelBirth: TQRLabel;
    QRLabelDate: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabelEJoptype: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabelIndate: TQRLabel;
    QRImage1: TQRImage;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA8490R: TGA8490R;

implementation

uses GA1901T, mUtils;

{$R *.DFM}

end.
