unit GA8740B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  QuickRpt, Qrctrls, ExtCtrls;

type
  TGA8740R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel15: TQRLabel;
    DetailBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRSysData3: TQRSysData;
    qrl_Condition: TQRLabel;
    qrl_Condition2: TQRLabel;
    ColumnHeaderBand1: TQRBand;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRDBText9: TQRDBText;
    QRLabel2: TQRLabel;
    QRLabelDate: TQRLabel;
    QRLabel3: TQRLabel;
    QRSysData4: TQRSysData;
    QRLabel4: TQRLabel;
    qrlb_Sequence: TQRLabel;
    PageFooterBand1: TQRBand;
    QRLabel23: TQRLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA8740R: TGA8740R;

implementation

uses GADMCOT, GA3100T;

{$R *.DFM}

procedure TGA8740R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA8740R := nil;
   Action := caFree;
end;

end.
