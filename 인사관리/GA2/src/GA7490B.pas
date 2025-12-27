unit GA7490B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  QuickRpt, Qrctrls, ExtCtrls, Db, StdCtrls, jpeg;

type
  TGA7490R = class(TForm)
    QuickRep1: TQuickRep;
    DetailBand1: TQRBand;
    QRLabelT: TQRLabel;
    QRLabelCERTI_NO: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabelENGNM: TQRLabel;
    QRLabelSSN: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabelDAY: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabelSEX: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel16: TQRLabel;
    QRImage1: TQRImage;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel01: TQRLabel;
    QRLabel02: TQRLabel;
    QRLabel03: TQRLabel;
    QRLabel04: TQRLabel;
    QRImage2: TQRImage;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA7490R: TGA7490R;

implementation

uses GADMCOT;

{$R *.DFM}

end.

