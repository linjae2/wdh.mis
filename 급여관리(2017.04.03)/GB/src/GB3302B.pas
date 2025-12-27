unit GB3302B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db,  ADODB    ;

type
  TGB3302R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRShape2: TQRShape;
    QRLabel14: TQRLabel;
    QRLabel1: TQRLabel;
    qrlb_Y_M: TQRLabel;
    SummaryBand1: TQRBand;
    QRLabel10: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRLabel4: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel11: TQRLabel;
    DetailBand1: TQRBand;
    qrdbtx_Mony: TQRDBText;
    qrdbtx_Cnt: TQRDBText;
    qrdbtx_Bonin: TQRDBText;
    qrdbtx_Mony2: TQRDBText;
    qrdbtx_Grcd: TQRDBText;
    QRShape3: TQRShape;
    QRShape1: TQRShape;
    PageFooterBand1: TQRBand;
    QRLabel18: TQRLabel;
    QRShape5: TQRShape;
    QRShape4: TQRShape;
    QRShape6: TQRShape;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel20: TQRLabel;
    qrlb_Date: TQRLabel;
    qrlb_Sysdate: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel12: TQRLabel;
    qrlb_Page: TQRLabel;
    QRSysData_Page: TQRSysData;
    CDSet1: TADOQuery;
    CDSet1NPEN_GRCD: TStringField;
    CDSet1NPEN_MONY: TFloatField;
    CDSet1CNT: TIntegerField;
    CDSet1BONIN_MONY: TFloatField;
    QRLabel21: TQRLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB3302R: TGB3302R;

implementation

uses GBDMT, mUtils;

{$R *.DFM}

procedure TGB3302R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

end.
