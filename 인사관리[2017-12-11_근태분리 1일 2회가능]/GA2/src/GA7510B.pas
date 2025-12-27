unit GA7510B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  QuickRpt, Qrctrls, ExtCtrls;

type
  TGA7510R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRSysData1: TQRSysData;
    QRSysData2: TQRSysData;
    QRLabel_DTE: TQRLabel;
    QRLabel6: TQRLabel;
    QRBand1: TQRBand;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel7: TQRLabel;
    QRShape4: TQRShape;
    QRShape5: TQRShape;
    QRBand2: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRShape6: TQRShape;
    QRShape8: TQRShape;
    QRGroup1: TQRGroup;
    QRBand3: TQRBand;
    QRLabel8: TQRLabel;
    QRLabel10: TQRLabel;
    QRShape12: TQRShape;
    QRShape11: TQRShape;
    QRLabel12: TQRLabel;
    QRLabel14: TQRLabel;
    QRShape14: TQRShape;
    QRLabel15: TQRLabel;
    QRShape19: TQRShape;
    QRShape20: TQRShape;
    QRShape24: TQRShape;
    QRShape26: TQRShape;
    QRDBText6: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText12: TQRDBText;
    QRShape1: TQRShape;
    QRShape9: TQRShape;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA7510R: TGA7510R;

implementation

{$R *.DFM}

procedure TGA7510R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA7510R := nil;
   Action := caFree;
end;

end.
