unit GB1100B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Grids, DBGrids, Db, DBTables;

type
  TGB1100R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel4: TQRLabel;
    QRLabel11: TQRLabel;
    QRBand2: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    qrlb_CodeNm: TQRLabel;
    QRDBText4: TQRDBText;
    QRShape2: TQRShape;
    qrlb_Date: TQRLabel;
    QRLabel1: TQRLabel;
    qrlb_Sysdate: TQRLabel;
    QRShape3: TQRShape;
    QRShape1: TQRShape;
    PageFooterBand1: TQRBand;
    QRLabel18: TQRLabel;
    QRShape5: TQRShape;
    QRLabel3: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB1100R: TGB1100R;

implementation

uses GBDMT;

{$R *.DFM}

procedure TGB1100R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

end.

