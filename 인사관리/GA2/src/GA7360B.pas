unit GA7360B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  QuickRpt, Qrctrls, ExtCtrls, Db, DBClient;

type
  TGA7360R = class(TForm)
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
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA7360R: TGA7360R;

implementation

uses GADMCOT ;

{$R *.DFM}

procedure TGA7360R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GA7360R := nil;
  Action := CaFree;
end;

end.

