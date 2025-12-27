unit ccchelpp;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, Db, DBClient;

type
  TCCHELPQP = class(TQuickRep)
    PageHeaderBand1: TQRBand;
    PageFooterBand1: TQRBand;
    QRShape4: TQRShape;
    QRBand1: TQRBand;
    Qrimg_1: TQRImage;
    DetailBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRLabel1: TQRLabel;
    qrlb_form: TQRLabel;
    QRShape1: TQRShape;
    SummaryBand1: TQRBand;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRShape5: TQRShape;
    CDS_Help: TClientDataSet;
    StringField1: TStringField;
  private

  public

  end;

var
  CCHELPQP: TCCHELPQP;

implementation

{$R *.DFM}

end.


