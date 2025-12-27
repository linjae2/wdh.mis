unit GA4270B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBClient, Qrctrls, QuickRpt, ExtCtrls, Provider, EntProv;


type
  TGA4270R = class(TForm)
    QuickRep1: TQuickRep;
    ColumnHeaderBand1: TQRBand;
    QRLabel10: TQRLabel;
    QRShape3: TQRShape;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRShape7: TQRShape;
    QRLabel24: TQRLabel;
    QRShape8: TQRShape;
    QRShape13: TQRShape;
    QRLabel30: TQRLabel;
    DetailBand1: TQRBand;
    QRShape1: TQRShape;
    QRShape9: TQRShape;
    QRShape14: TQRShape;
    QRShape15: TQRShape;
    QRShape18: TQRShape;
    QRShape20: TQRShape;
    QRShape23: TQRShape;
    QRDBText2: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    PageHeaderBand1: TQRBand;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel: TQRLabel;
    QRlbl_dept: TQRLabel;
    QRlbl_dept2: TQRLabel;
    QRLabel35: TQRLabel;
    QRSysData1: TQRSysData;
    QRShape24: TQRShape;
    QRShape25: TQRShape;
    QRShape26: TQRShape;
    QRShape27: TQRShape;
    QRLabel36: TQRLabel;
    QRBand1: TQRBand;
    QRShape12: TQRShape;
    QRLabel8: TQRLabel;
    QRLabel1: TQRLabel;
    QRSysData2: TQRSysData;
    QRDBText1: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText7: TQRDBText;
    QRLabel3: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabelNM: TQRLabel;
    QRLabel17: TQRLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA4270R: TGA4270R;

implementation

uses GA4270T;

{$R *.DFM}

procedure TGA4270R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GA4270R := nil;
  Action := caFree;
end;

end.
