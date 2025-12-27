unit GA7420B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  QuickRpt, Qrctrls, ExtCtrls, Db, DBClient;

type
  TGA7420R = class(TForm)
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
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabelSBJT: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel6: TQRLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA7420R: TGA7420R;

implementation

uses GADMCOT;

{$R *.DFM}

end.

