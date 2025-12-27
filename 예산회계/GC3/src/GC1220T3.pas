unit GC1220T3;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, myDialogs,
  ExtCtrls, QuickRpt, Db, DBClient, Qrctrls, StdCtrls,
  Grids, DBGrids, ADODB;

type
  TGC1220S3 = class(TForm)
    QuickRep1: TQuickRep;
    PageFooterBand1: TQRBand;
    PageHeaderBand1: TQRBand;
    SummaryBand1: TQRBand;
    DetailBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText5: TQRDBText;
    QRGroup2: TQRGroup;
    QRExpr1: TQRExpr;
    QRLabel6: TQRLabel;
    QRLabel11: TQRLabel;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    PAGE: TQRLabel;
    QRL_PayMony: TQRExpr;
    QRL_Mony: TQRExpr;
    QRL_DelayMony: TQRExpr;
    SummaryBand2: TQRBand;
    qrl_Total: TQRLabel;
    SummaryBand: TQRBand;
    QRExpr8: TQRExpr;
    QRText: TQRLabel;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    QRGroup3: TQRGroup;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    QRDBText6: TQRDBText;
    QRDBText9: TQRDBText;
    ChildBand1: TQRChildBand;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel16: TQRLabel;
    QRDBText10: TQRDBText;
    QRDBVendor: TQRDBText;
    QRLabel5: TQRLabel;
    QRLabel8: TQRLabel;
    qrl_PageTot: TQRLabel;
    qrExp3: TQRExpr;
    qrExp1: TQRExpr;
    qrExp2: TQRExpr;
    QRLabel17: TQRLabel;
    qrl_OgDte: TQRLabel;
    QRExpr4: TQRExpr;
    QRExpr11: TQRExpr;
    QRExpr12: TQRExpr;
    QRLabel9: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel18: TQRLabel;
    QRDBText4: TQRDBText;
    CDSet2: TADOQuery;
    CDSet2SHEET_NO: TStringField;
    CDSet2CHECK_NO: TStringField;
    CDSet2OG_DTE: TStringField;
    CDSet2OG_SCHDTE: TStringField;
    CDSet2VENDOR: TStringField;
    CDSet2VENDOR_NM: TStringField;
    CDSet2ACCNO: TStringField;
    CDSet2ORDER_DTE: TStringField;
    CDSet2FIS_DTE: TStringField;
    CDSet2D_MONY: TBCDField;
    CDSet2DELAY_MONY: TBCDField;
    CDSet2MONY: TBCDField;
    CDSet2TITLE: TStringField;
    CDSet2ACCT_CD: TStringField;
    CDSet2ACCT_NM: TStringField;
    CDSet2DET_REQ_NO: TStringField;
    CDSet2DELAY_DAYS: TIntegerField;
    CDSet2ACCNO_YN: TStringField;
    CDSet2SVG_OWNR: TStringField;
    ADOQuery1: TADOQuery;
    StringField1: TStringField;
    StringField2: TStringField;
    StringField3: TStringField;
    StringField4: TStringField;
    StringField5: TStringField;
    StringField6: TStringField;
    StringField7: TStringField;
    StringField8: TStringField;
    StringField9: TStringField;
    BCDField1: TBCDField;
    BCDField2: TBCDField;
    BCDField3: TBCDField;
    StringField10: TStringField;
    StringField11: TStringField;
    StringField12: TStringField;
    StringField13: TStringField;
    IntegerField1: TIntegerField;
    StringField14: TStringField;
    StringField15: TStringField;
    QRLabel10: TQRLabel;
    QRSysData1: TQRSysData;
    QRLabel45: TQRLabel;
    procedure PageFooterBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure SummaryBand2BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure PageFooterBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure SummaryBandAfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GC1220S3: TGC1220S3;

implementation

uses mUtils, GC1220T, GCCommon, GCCmnDMT;

{$R *.DFM}

procedure TGC1220S3.PageFooterBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  PAGE.Caption := '- ' + IntToStr(QuickRep1.PageNumber) + ' -';
end;

procedure TGC1220S3.SummaryBand2BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if CDSet2.FieldByName('ACCNO_YN').Value = '1' then
    qrl_Total.Caption := '°è ÁÂ ÇÕ °è'
  else
    qrl_Total.Caption := '¹«°èÁÂ ÇÕ°è';
  qrl_PageTot.Enabled := True;
  qrExp1.Enabled := True;
  qrExp2.Enabled := True;
  qrExp3.Enabled := True
end;

procedure TGC1220S3.PageFooterBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
{
  if qrl_PageTot.Enabled then begin
    qrExp1.ResetAfterPrint := True;
    qrExp2.ResetAfterPrint := True;
    qrExp3.ResetAfterPrint := True;
    qrl_PageTot.Enabled    := False;
    qrExp1.Enabled         := False;
    qrExp2.Enabled         := False;
    qrExp3.Enabled         := False;
  end;
}
end;

procedure TGC1220S3.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  QRGroup2.Height := 0;
end;

procedure TGC1220S3.SummaryBandAfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  HideWait;
end;

end.
