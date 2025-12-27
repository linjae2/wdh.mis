unit GA7410B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  QuickRpt, Qrctrls, ExtCtrls, Db, DBClient;

type
  TGA7410R = class(TForm)
    QuickRep1: TQuickRep;
    DetailBand1: TQRBand;
    QRLabel4: TQRLabel;
    QRLabelCERTI_NO: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabelENGNM: TQRLabel;
    QRLabelSSN: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabelFROM: TQRLabel;
    QRLabelTO: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabelDAY: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabelSEX: TQRLabel;
    QRLabel10: TQRLabel;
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
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA7410R: TGA7410R;

implementation

uses GADMCOT;

{$R *.DFM}

end.

