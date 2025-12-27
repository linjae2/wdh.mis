unit GB3504B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db, ADODB;

type
  TGB3504R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel14: TQRLabel;
    qrlb_Date: TQRLabel;
    qrlb_Sysdate: TQRLabel;
    QRShape2: TQRShape;
    QRLabel1: TQRLabel;
    qrlb_Y_M: TQRLabel;
    QRShape1: TQRShape;
    QRShape3: TQRShape;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel19: TQRLabel;
    DS1: TDataSource;
    DetailBand1: TQRBand;
    PageFooterBand1: TQRBand;
    QRLabel18: TQRLabel;
    CDSet1: TADOQuery;
    CDSet1PAY_GBN: TStringField;
    CDSet1PAY_SUM61: TBCDField;
    CDSet1C_CNT_SUM61: TIntegerField;
    CDSet1PAY_SUM62: TBCDField;
    CDSet1C_CNT_SUM62: TIntegerField;
    CDSet1PAY_SUM63: TBCDField;
    CDSet1C_CNT_SUM63: TIntegerField;
    CDSet1PAY_SUM64: TBCDField;
    CDSet1C_CNT_SUM64: TIntegerField;
    CDSet1PAY_SUM71: TBCDField;
    CDSet1C_CNT_SUM71: TIntegerField;
    CDSet1PAY_SUM72: TBCDField;
    CDSet1C_CNT_SUM72: TIntegerField;
    CDSet1PAY_SUM73: TBCDField;
    CDSet1C_CNT_SUM73: TIntegerField;
    CDSet1PAY_SUM74: TBCDField;
    CDSet1C_CNT_SUM74: TIntegerField;
    CDSet1PAY_SUM81: TBCDField;
    CDSet1C_CNT_SUM81: TIntegerField;
    CDSet1PAY_SUM82: TBCDField;
    CDSet1C_CNT_SUM82: TIntegerField;
    CDSet1PAY_SUM83: TBCDField;
    CDSet1C_CNT_SUM83: TIntegerField;
    CDSet1PAY_SUM84: TBCDField;
    CDSet1C_CNT_SUM84: TIntegerField;
    QRBand1: TQRBand;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRShape5: TQRShape;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText1: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRDBText15: TQRDBText;
    QRDBText16: TQRDBText;
    QRDBText17: TQRDBText;
    QRDBText18: TQRDBText;
    QRDBText19: TQRDBText;
    QRDBText20: TQRDBText;
    QRDBText21: TQRDBText;
    QRDBText22: TQRDBText;
    QRDBText23: TQRDBText;
    QRDBText24: TQRDBText;
    QRDBText25: TQRDBText;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB3504R: TGB3504R;

implementation

uses GBDMT;

{$R *.DFM}
procedure TGB3504R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

end.
