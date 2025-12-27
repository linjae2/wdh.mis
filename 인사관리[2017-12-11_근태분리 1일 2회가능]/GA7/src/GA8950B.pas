unit GA8950B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls;

type
  TGA8950R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel3: TQRLabel;
    ColumnHeaderBand1: TQRBand;
    QRLabel27: TQRLabel;
    DetailBand1: TQRBand;
    QRLabel12: TQRLabel;
    QRShape6: TQRShape;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRShape3: TQRShape;
    QRShape4: TQRShape;
    QRShape5: TQRShape;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRShape7: TQRShape;
    QRShape8: TQRShape;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRShape9: TQRShape;
    QRShape10: TQRShape;
    QRLabel10: TQRLabel;
    QRShape13: TQRShape;
    QRShape14: TQRShape;
    QRShape15: TQRShape;
    QRShape16: TQRShape;
    QRShape17: TQRShape;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel_DTE06: TQRLabel;
    QRLabel_DTE03: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel_DTE04: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel_DTE02: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel_DTE01: TQRLabel;
    QRShape18: TQRShape;
    QRShape19: TQRShape;
    QRLabel23: TQRLabel;
    QRLabel_DTE05: TQRLabel;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA8950R: TGA8950R;

implementation

{$R *.DFM}

procedure TGA8950R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA8950R := nil;
   Action := caFree;
end;

end.
