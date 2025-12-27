unit GA7340B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  QuickRpt, Qrctrls, ExtCtrls, Db, DBClient;

type
  TGA7340R = class(TForm)
    QuickRep1: TQuickRep;
    DetailBand1: TQRBand;
    QRLabelCERTI_NO: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabelNM: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabelSSN: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabelDOCT_NO: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabelFIELD: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabelFROM: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabelTO: TQRLabel;
    QRLabelFIELD1: TQRLabel;
    QRLabelSBJT1: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabelYYYY: TQRLabel;
    QRLabelMM: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabelDD: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabelSBJT: TQRLabel;
    QRLabelPRO_NO: TQRLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA7340R: TGA7340R;

implementation

uses GADMCOT ;

{$R *.DFM}

end.

