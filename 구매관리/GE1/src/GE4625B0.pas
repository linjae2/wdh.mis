unit GE4625B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Qrctrls,
  quickrpt, ExtCtrls, Db,     ADODB ;

type
  TGE4625R0 = class(TForm)
    DataSource1: TDataSource;
    CDSet1: TADOQuery;
    CDSet1ASSET_CLS: TStringField;
    CDSet1MTR_CD: TStringField;
    CDSet1MTR_SUBCD: TStringField;
    CDSet1TOUTQTY: TFloatField;
    CDSet1TOTMONY: TFloatField;
    CDSet1MTR_NM_KOR: TStringField;
    CDSet1SZ: TStringField;
    CDSet1UNT: TStringField;
    CDSet1ACCT_CD: TStringField;
    CDSet1MAKER_CD: TStringField;
    CDSet1VENDOR_CD: TStringField;
    CDSet1ACCT_NM: TStringField;
    CDSet1MAKER_NM: TStringField;
    CDSet1VENDOR_NM: TStringField;
    CDSet1MTR_NM_ENG2: TStringField;
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    QRLabel13: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel18: TQRLabel;
    DetailBand1: TQRBand;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    SummaryBand1: TQRBand;
    QRLabel20: TQRLabel;
    SummaryBand2: TQRBand;
    QRLabel21: TQRLabel;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRGroup1: TQRGroup;
    QRDBText1: TQRDBText;
    QRDBText11: TQRDBText;
    QRLabel14: TQRLabel;
    QRBand1: TQRBand;
    QRLabel17: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    procedure QRDBText3Print(sender: TObject; var Value: String);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4625R0: TGE4625R0;

implementation

uses
   DBT3, DBT9, DBT0;

{$R *.DFM}



procedure TGE4625R0.QRDBText3Print(sender: TObject; var Value: String);
begin
  if value = '01' then
     value := '';
end;

end.
