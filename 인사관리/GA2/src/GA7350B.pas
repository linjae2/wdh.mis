unit GA7350B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  QuickRpt, Qrctrls, ExtCtrls, Db, DBClient;

type
  TGA7350R = class(TForm)
    QuickRep1: TQuickRep;
    DetailBand1: TQRBand;
    QRLabel4: TQRLabel;
    QRLabelCERTI_NO: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabelNM: TQRLabel;
    QRLabelSSN: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabelFROM: TQRLabel;
    QRLabelTO: TQRLabel;
    QRLabelSBJT: TQRLabel;
    QRLabelJOB_TYPE: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabelYYYY: TQRLabel;
    QRLabelMM: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabelDD: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRShape1: TQRShape;
    QRLabel8: TQRLabel;
    QRShape2: TQRShape;
    QRLabelBIGO: TQRLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA7350R: TGA7350R;

implementation

uses GADMCOT;

{$R *.DFM}

end.

