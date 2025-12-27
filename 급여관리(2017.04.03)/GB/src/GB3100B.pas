unit GB3100B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  QuickRpt, Qrctrls, ExtCtrls, Db, DBClient, ADODB;

type
  TGB3100R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRShape2: TQRShape;
    QRLabel14: TQRLabel;
    qrlb_Date: TQRLabel;
    QRLabel1: TQRLabel;
    qrlb_Y_M: TQRLabel;
    qrlb_Sysdate: TQRLabel;
    DetailBand1: TQRBand;
    qrdbtx_Grade: TQRDBText;
    qrdbtx_Py_Tax_Y_Cnt: TQRDBText;
    qrdbtx_Bo_3: TQRDBText;
    qrdbtx_Bo_4: TQRDBText;
    qrdbtx_Bo_5: TQRDBText;
    qrdbtx_Bo_6: TQRDBText;
    DS1: TDataSource;
    QRSysData1: TQRSysData;
    QRLabel11: TQRLabel;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    qrlb_JobNm: TQRLabel;
    SummaryBand1: TQRBand;
    QRLabel10: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    QRExpr11: TQRExpr;
    QRExpr12: TQRExpr;
    QRExpr13: TQRExpr;
    QRShape4: TQRShape;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel5: TQRLabel;
    QRShape1: TQRShape;
    QRShape3: TQRShape;
    QRShape7: TQRShape;
    PageFooterBand1: TQRBand;
    QRLabel18: TQRLabel;
    QRShape5: TQRShape;
    QRShape8: TQRShape;
    QRDBText8: TQRDBText;
    CDSet1: TADOQuery;
    CDSet1GRADE: TStringField;
    CDSet1PY_TAX_Y_CNT: TIntegerField;
    CDSet1PY_COM_SUM: TBCDField;
    CDSet1PY_GATAX_SUM: TBCDField;
    CDSet1PY_RES_TAX_SUM: TBCDField;
    CDSet1PY_TAX_N_CNT: TIntegerField;
    CDSet1PY_TAX_N_MN: TBCDField;
    CDSet1BNS_TAX_Y_CNT: TIntegerField;
    CDSet1BNS_COM_SUM: TBCDField;
    CDSet1BNS_GATAX_C_SUM: TBCDField;
    CDSet1BNS_RES_TAX_SUM: TBCDField;
    CDSet1BNS_TAX_N_CNT: TIntegerField;
    CDSet1BNS_TAX_N_MN: TBCDField;
    CDSet1OVER_530TH: TIntegerField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB3100R: TGB3100R;

implementation

uses GBDMT;

{$R *.DFM}

procedure TGB3100R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

end.
