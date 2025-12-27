unit GA0120B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls;

type
  TGA0120R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabelSubject: TQRLabel;
    QRSysData2: TQRSysData;
    QRLabel18: TQRLabel;
    QRSysData3: TQRSysData;
    QRShape1: TQRShape;
    QRLabel5: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel2: TQRLabel;
    QRShape3: TQRShape;
    QRShape4: TQRShape;
    QRShape5: TQRShape;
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
    QRShape16: TQRShape;
    QRShape17: TQRShape;
    QRShape26: TQRShape;
    QRShape28: TQRShape;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA0120R: TGA0120R;

implementation

uses GA0120T;

{$R *.DFM}

procedure TGA0120R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GA0120R := nil;
  Action := CaFree;
end;

end.
