unit GA8491B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, quickrpt, ExtCtrls;

type
  TGA8491R = class(TForm)
    QuickRep1: TQuickRep;
    Band1: TQRBand;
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
    QRLabel1: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabelDate: TQRLabel;
    QRLabelNM: TQRLabel;
    QRLabelBirth: TQRLabel;
    QRLabelEJoptype: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabelTerm: TQRLabel;
    QRImage1: TQRImage;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA8491R: TGA8491R;

implementation

uses GA1901T, mUtils;

{$R *.DFM}

end.
