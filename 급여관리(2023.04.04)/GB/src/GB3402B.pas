unit GB3402B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db, DBClient, ADODB;

type
  TGB3402R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRShape2: TQRShape;
    QRLabel14: TQRLabel;
    QRLabel1: TQRLabel;
    qrlb_Y_M: TQRLabel;
    DS1: TDataSource;
    DetailBand1: TQRBand;
    qrdbtx_Care_Grcd: TQRDBText;
    qrdbtx_Man_Cnt: TQRDBText;
    qrdbtx_T_Careins_Mn: TQRDBText;
    qrdbtx_Care_Mony: TQRDBText;
    qrdbtx_Woman_Cnt: TQRDBText;
    qrdbtx_Total_Cnt: TQRDBText;
    SummaryBand1: TQRBand;
    QRLabel10: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRShape4: TQRShape;
    QRLabel4: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel5: TQRLabel;
    QRShape3: TQRShape;
    QRShape1: TQRShape;
    PageFooterBand1: TQRBand;
    QRLabel18: TQRLabel;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    qrlb_Date: TQRLabel;
    qrlb_Page: TQRLabel;
    QRSysData_Page: TQRSysData;
    qrlb_Sysdate: TQRLabel;
    CDSet1: TADOQuery;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB3402R: TGB3402R;

implementation

uses GBDMT, mUtils;

{$R *.DFM}

procedure TGB3402R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

end.
