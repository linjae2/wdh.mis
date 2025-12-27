unit GE6313B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Qrctrls,
  QuickRpt, ExtCtrls, Db,      
    ADODB;

type
  TGE6313R0 = class(TForm)
    CDSet1: TADOQuery;
    CDSet1TOUT_NO: TStringField;
    CDSet1RECE_DEPT_CD: TStringField;
    CDSet1SUB_DOC_NO: TStringField;
    CDSet1TOUT_DTE: TStringField;
    CDSet1TOUT_CLS_CD: TStringField;
    CDSet1ASSET_CLS: TStringField;
    CDSet1MTR_CD: TStringField;
    CDSet1MTR_SUBCD: TStringField;
    CDSet1QTY: TFloatField;
    CDSet1MTR_NM_KOR: TStringField;
    CDSet1MTR_NM_ENG2: TStringField;
    CDSet1SZ: TStringField;
    CDSet1UNT: TStringField;
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    QRLabel15: TQRLabel;
    DetailBand1: TQRBand;
    QRDBText16: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    SummaryBand1: TQRBand;
    QRLabel20: TQRLabel;
    GroupFooterBand1: TQRBand;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRLabel3: TQRLabel;
    QRBand1: TQRBand;
    QRLabel18: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel30: TQRLabel;
    QRGroup1: TQRGroup;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRShape1: TQRShape;
  private
    { Private declarations }
    fQty : Real;
  public
    { Public declarations }
  end;

var
  GE6313R0: TGE6313R0;

implementation

uses GE6313T0, DBT0;

{$R *.DFM}

end.
