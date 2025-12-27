unit GB3401B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db, DBClient,  ADODB;

type
  TGB3401R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRShape2: TQRShape;
    QRLabel14: TQRLabel;
    QRLabel1: TQRLabel;
    qrlb_Y_M: TQRLabel;
    QRLabel13: TQRLabel;
    DetailBand1: TQRBand;
    qrdbtx_Bo_4: TQRDBText;
    qrdbtx_Bo_5: TQRDBText;
    qrdbtx_Bo_6: TQRDBText;
    QRDBText3: TQRDBText;
    PageFooterBand1: TQRBand;
    QRLabel18: TQRLabel;
    SummaryBand1: TQRBand;
    QRLabel10: TQRLabel;
    QRDBText2: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRExpr1: TQRExpr;
    qrlb_Sequence: TQRLabel;
    qrlb_Date: TQRLabel;
    qrlb_Page: TQRLabel;
    QRSysData_Page: TQRSysData;
    qrlb_Sysdate: TQRLabel;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRShape5: TQRShape;
    QRLabel26: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel19: TQRLabel;
    QRShape1: TQRShape;
    QRShape3: TQRShape;
    DS1: TDataSource;
    QRShape4: TQRShape;
    QRShape6: TQRShape;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    CDSet1: TADOQuery;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1NEW_PYSTEP: TStringField;
    CDSet1CAREINS_NO: TStringField;
    CDSet1JUK_MONY: TFloatField;
    CDSet1CUR_STD_MONY: TFloatField;
    CDSet1CUR_CARE_GRCD: TStringField;
    CDSet1CUR_CARE_MN: TFloatField;
    CDSet1BEF_CARE_GRCD: TStringField;
    CDSet1BEF_CARE_MN: TFloatField;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRDBText1: TQRDBText;
    QRLabel6: TQRLabel;
    QRSysData1: TQRSysData;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB3401R: TGB3401R;

implementation

uses GBDMT;

{$R *.DFM}

procedure TGB3401R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

end.
