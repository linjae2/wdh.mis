unit GA8182B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls;

type
  TGA8182R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel2: TQRLabel;
    QRShape1: TQRShape;
    QRLabelDate: TQRLabel;
    QRLabelTerm: TQRLabel;
    QRBand1: TQRBand;
    QRSysData1: TQRSysData;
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
    QRBand2: TQRBand;
    QRLabel8: TQRLabel;
    QRSysData4: TQRSysData;
    QRLabel9: TQRLabel;
    QRLabel5: TQRLabel;
    QRLblSosok: TQRLabel;
    QRLabel11: TQRLabel;
    QRLblJikjong: TQRLabel;
    QRLabel12: TQRLabel;
    QRLblJikgub: TQRLabel;
    QRLabel13: TQRLabel;
    QRLblJikmoo: TQRLabel;
    QRLabel10: TQRLabel;
    QRLblDate: TQRLabel;
    QRLabel18: TQRLabel;
    QRSysData2: TQRSysData;
    PageFooterBand1: TQRBand;
    QRLabel23: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel31: TQRLabel;
    QRLabel32: TQRLabel;
    QRShape2: TQRShape;
    QRLabel6: TQRLabel;
    qrlb_Sequence: TQRLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA8182R: TGA8182R;

implementation

uses GA1800T;

{$R *.DFM}

procedure TGA8182R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA8182R := nil;
   Action := caFree;
end;

end.
