unit GC4600T3;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, myDialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db, DBClient, ADODB;

type
  TGC4600S3 = class(TForm)
    QuickRep1: TQuickRep;
    QRGroup1: TQRGroup;
    QRBand1: TQRBand;
    Qrl_Title: TQRLabel;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRShape4: TQRShape;
    QRShape5: TQRShape;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    qrl_Addr: TQRLabel;
    QRLabel16: TQRLabel;
    Qrl_Presi: TQRLabel;
    Qrl_Vendor: TQRLabel;
    QRBand5: TQRBand;
    QRLabel4: TQRLabel;
    QRLabel9: TQRLabel;
    QRBand4: TQRBand;
    QRDBText2: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText9: TQRDBText;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    qrl_BIZSNO: TQRLabel;
    QRLabel8: TQRLabel;
    Qrl_Date: TQRLabel;
    qrl_TEL: TQRLabel;
    Qrl_Quarter: TQRLabel;
    QRLabel11: TQRLabel;
    QRShape1: TQRShape;
    QRShape6: TQRShape;
    QRShape7: TQRShape;
    QRShape8: TQRShape;
    QRShape9: TQRShape;
    QRLabel3: TQRLabel;
    QRLabel10: TQRLabel;
    QRShape10: TQRShape;
    QRShape11: TQRShape;
    QRShape12: TQRShape;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRShape13: TQRShape;
    QRShape14: TQRShape;
    QRShape15: TQRShape;
    QRGroup2: TQRGroup;
    QRDBText3: TQRDBText;
    QRLabel2: TQRLabel;
    QRLabel17: TQRLabel;
    QRDBText4: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText10: TQRDBText;
    QRLabel20: TQRLabel;
    QRShape16: TQRShape;
    QRLabel21: TQRLabel;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText15: TQRDBText;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRDBText16: TQRDBText;
    QRDBText17: TQRDBText;
    QRDBText18: TQRDBText;
    QRDBText20: TQRDBText;
    QRLabel24: TQRLabel;
    QRShape17: TQRShape;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel31: TQRLabel;
    QRLabel32: TQRLabel;
    QRLabel33: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabel35: TQRLabel;
    QRLabel36: TQRLabel;
    QRLabel37: TQRLabel;
    QRLabel38: TQRLabel;
    QRLabel39: TQRLabel;
    QRLabel40: TQRLabel;
    QRBand2: TQRBand;
    CDSet1: TADOQuery;
    CDSet1TITLE: TIntegerField;
    CDSet1OUT_COUNT: TIntegerField;
    CDSet1OUT_VENDOR_CNT: TIntegerField;
    CDSet1OUT_SUP_MONY: TBCDField;
    CDSet1OUT_TAX: TBCDField;
    CDSet1IN_COUNT: TIntegerField;
    CDSet1IN_VENDOR_CNT: TIntegerField;
    CDSet1IN_SUP_MONY: TBCDField;
    CDSet1IN_TAX: TBCDField;
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRBand2AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GC4600S3: TGC4600S3;

implementation

uses GCCommon;

{$R *.DFM}

procedure TGC4600S3.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if QuickRep1.PageNumber = 1 then
    Qrl_Title.Caption := '디 스 켓 제 출     집 계 표 1'
  else
    Qrl_Title.Caption := '디 스 켓 제 출     집 계 표 2';
end;

procedure TGC4600S3.QRBand2AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  HideWait;
end;

end.
