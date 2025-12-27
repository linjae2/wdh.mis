unit GA0900B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls;

type
  TGA0900R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabelSubject: TQRLabel;
    QRSysData2: TQRSysData;
    QRLabel18: TQRLabel;
    QRSysData3: TQRSysData;
    QRShape1: TQRShape;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel15: TQRLabel;
    QRShape3: TQRShape;
    QRShape4: TQRShape;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    QRShape7: TQRShape;
    QRShape8: TQRShape;
    QRShape15: TQRShape;
    QRShape2: TQRShape;
    QRLabel17: TQRLabel;
    QRLabelDate: TQRLabel;
    QRLabel4: TQRLabel;
    QRSysData4: TQRSysData;
    DetailBand1: TQRBand;
    QRSysData1: TQRSysData;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText11: TQRDBText;
    QRShape16: TQRShape;
    QRShape17: TQRShape;
    QRShape18: TQRShape;
    QRShape19: TQRShape;
    QRShape20: TQRShape;
    QRShape26: TQRShape;
    QRShape28: TQRShape;
    QRLabel1: TQRLabel;
    QRDBText5: TQRDBText;
    QRShape11: TQRShape;
    QRShape9: TQRShape;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA0900R: TGA0900R;

implementation

{$R *.DFM}

procedure TGA0900R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GA0900R := nil;
  Action := CaFree;
end;

end.
