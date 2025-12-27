unit GA8202B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls;

type
  TGA8202R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel2: TQRLabel;
    DetailBand1: TQRBand;
    QRLabel7: TQRLabel;
    QRLabel10: TQRLabel;
    QRShape1: TQRShape;
    QRLabelDate: TQRLabel;
    QRLabelTerm: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel11: TQRLabel;
    QRSysData1: TQRSysData;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRBand2: TQRBand;
    QRLabel12: TQRLabel;
    QRSysData4: TQRSysData;
    QRLabel13: TQRLabel;
    QRLabel5: TQRLabel;
    QRLblSosok: TQRLabel;
    QRLabel14: TQRLabel;
    QRLblJikjong: TQRLabel;
    QRLabel15: TQRLabel;
    QRLblJikgub: TQRLabel;
    QRLabel16: TQRLabel;
    QRLblJikmoo: TQRLabel;
    QRLabel17: TQRLabel;
    QRLblDate: TQRLabel;
    QRLabel18: TQRLabel;
    QRSysData2: TQRSysData;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel31: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel32: TQRLabel;
    PageFooterBand1: TQRBand;
    QRLabel8: TQRLabel;
    QRShape2: TQRShape;
    QRLabel9: TQRLabel;
    qrlb_Sequence: TQRLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA8202R: TGA8202R;

implementation

uses GA1800T;

{$R *.DFM}

procedure TGA8202R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA8202R := nil;
   Action := caFree;
end;

end.
