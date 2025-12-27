unit GC1220T2;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   myDialogs,
   Qrctrls,
   QuickRpt,
   Db,
   DBClient,
   ExtCtrls,
   ADODB;

type
   TGC1220S2 = class(TForm)
      QuickRep1: TQuickRep;
      QRBand1: TQRBand;
      DetailBand: TQRBand;
      QRDBText13: TQRDBText;
      QRDBText14: TQRDBText;
      QRDBVendor: TQRDBText;
      PageFooterBand1: TQRBand;
      QRL_PayMony: TQRExpr;
      PAGE: TQRLabel;
      ChildBand1: TQRChildBand;
      QRLabel4: TQRLabel;
      QRLabel14: TQRLabel;
      QRLabel5: TQRLabel;
      QRLabel8: TQRLabel;
      QRDBText2: TQRDBText;
      QRLabel7: TQRLabel;
      qrl_PageTot: TQRLabel;
      qrexp1: TQRExpr;
      qrl_OgDte: TQRLabel;
      QRLabel9: TQRLabel;
      CDSet1: TADOQuery;
      CDSet1VENDOR_CD: TStringField;
      CDSet1VENDOR_NM: TStringField;
      CDSet1ACCNO: TStringField;
      CDSet1C_MONY: TFloatField;
      CDSet1PHONE1: TStringField;
      CDSet1CHECK_NO: TStringField;
      CDSet1ACCNO_YN: TStringField;
      QRSysData2: TQRSysData;
      CDSet1SVG_OWNR: TStringField;
      Summary_Band: TQRBand;
      QRText: TQRLabel;
      QRExpr8: TQRExpr;
      QRLabel45: TQRLabel;
      QRLabel10: TQRLabel;
      QRSysData1: TQRSysData;
      QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRDBText1: TQRDBText;
    CDSet1BNK_NM: TStringField;
    CDSet1ACCT_CD: TStringField;
    CDSet1ACCT_NM: TStringField;
    QRLabel3: TQRLabel;
    QRDBText16: TQRDBText;
    QRDBText3: TQRDBText;
    QRLabel16: TQRLabel;
    QRLabel6: TQRLabel;
    QRDBText4: TQRDBText;
      procedure PageFooterBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure PageFooterBand1AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure Summary_BandAfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC1220S2: TGC1220S2;

implementation

uses mUtils,
   GCCommon,
   GC1220T,
   GCCmnDMT;

{$R *.DFM}

procedure TGC1220S2.PageFooterBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   PAGE.Caption := '- ' + IntToStr(QuickRep1.PageNumber) + ' -';
end;

procedure TGC1220S2.PageFooterBand1AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   {
     if qrl_PageTot.Enabled then begin
       qrExp1.ResetAfterPrint := True;
       qrl_PageTot.Enabled    := False;
       qrExp1.Enabled         := False;
     end;
   }
end;

procedure TGC1220S2.Summary_BandAfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   HideWait;
end;

end.
