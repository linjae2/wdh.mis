
unit GC1230T1;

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
   Db,
   DBClient,
   ExtCtrls,
   QuickRpt,
   Qrctrls,
   ADODB;

type
   TGC1230S1 = class(TForm)
      QuickRep1: TQuickRep;
      PageFooterBand1: TQRBand;
      PAGE: TQRLabel;
      QRL_PayMony: TQRExpr;
      QRL_Mony: TQRExpr;
      QRL_DelayMony: TQRExpr;
      qrl_PageTot: TQRLabel;
      qrExp3: TQRExpr;
      qrExp1: TQRExpr;
      qrExp2: TQRExpr;
      QRLabel17: TQRLabel;
      PageHeaderBand1: TQRBand;
      QRLabel6: TQRLabel;
      qrl_OgDte: TQRLabel;
      SummaryBand1: TQRBand;
      QRExpr1: TQRExpr;
      QRLabel11: TQRLabel;
      QRExpr2: TQRExpr;
      QRExpr3: TQRExpr;
      DetailBand1: TQRBand;
      QRDBText1: TQRDBText;
      QRDBText3: TQRDBText;
      QRDBText4: TQRDBText;
      QRDBText5: TQRDBText;
      QRDBText7: TQRDBText;
      QRDBText8: TQRDBText;
      QRDBText6: TQRDBText;
      QRDBText9: TQRDBText;
      QRDBText10: TQRDBText;
      QRDBVendor: TQRDBText;
      QRGroup2: TQRGroup;
      SummaryBand2: TQRBand;
      qrl_Total: TQRLabel;
      QRExpr5: TQRExpr;
      QRExpr6: TQRExpr;
      QRExpr7: TQRExpr;
      SummaryBand: TQRBand;
      QRExpr8: TQRExpr;
      QRText: TQRLabel;
      QRExpr9: TQRExpr;
      QRExpr10: TQRExpr;
      QRGroup3: TQRGroup;
      ChildBand1: TQRChildBand;
      QRLabel1: TQRLabel;
      QRLabel2: TQRLabel;
      QRLabel3: TQRLabel;
      QRLabel4: TQRLabel;
      QRLabel12: TQRLabel;
      QRLabel14: TQRLabel;
      QRLabel13: TQRLabel;
      QRLabel16: TQRLabel;
      QRLabel5: TQRLabel;
      QRLabel8: TQRLabel;
      QRExpr4: TQRExpr;
      QRExpr11: TQRExpr;
      QRExpr12: TQRExpr;
      QRLabel7: TQRLabel;
      QRLabel9: TQRLabel;
      QRLabel15: TQRLabel;
      CDSet1: TADOQuery;
      CDSet1SHEET_NO: TStringField;
      CDSet1CHECK_NO: TStringField;
      CDSet1OG_DTE: TStringField;
      CDSet1OG_SCHDTE: TStringField;
      CDSet1VENDOR: TStringField;
      CDSet1VENDOR_NM: TStringField;
      CDSet1PRESI: TStringField;
      CDSet1ACCNO: TStringField;
      CDSet1ORDER_DTE: TStringField;
      CDSet1FIS_DTE: TStringField;
      CDSet1D_MONY: TBCDField;
      CDSet1DELAY_MONY: TBCDField;
      CDSet1MONY: TBCDField;
      CDSet1TITLE: TStringField;
      CDSet1ACCT_CD: TStringField;
      CDSet1ACCT_NM: TStringField;
      CDSet1DET_REQ_NO: TStringField;
      CDSet1DELAY_DAYS: TIntegerField;
      CDSet1ACCNO_YN: TStringField;
      QRLabel45: TQRLabel;
      QRLabel10: TQRLabel;
      QRSysData1: TQRSysData;
      QRDBText2: TQRDBText;
      CDSet1COMMISSION: TBCDField;
      CDSet1SLP_CD: TStringField;
      QRLabel18: TQRLabel;
      QRExpr13: TQRExpr;
      QRExpr14: TQRExpr;
      QRExpr15: TQRExpr;
      QRExpr16: TQRExpr;
      QRExpr17: TQRExpr;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure PageFooterBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure PageFooterBand1AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure SummaryBand2BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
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
   GC1230S1: TGC1230S1;

implementation

uses GC1230T,
   GCCMNDMT,
   GCCommon;

{$R *.DFM}

procedure TGC1230S1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TGC1230S1.PageFooterBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   PAGE.Caption := '- ' + IntToStr(QuickRep1.PageNumber) + ' -';
end;

procedure TGC1230S1.PageFooterBand1AfterPrint(Sender: TQRCustomBand;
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

procedure TGC1230S1.SummaryBand2BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   if CDSet1.FieldByName('ACCNO_YN').Value = '1' then
      qrl_Total.Caption := '°è ÁÂ ÇÕ °è'
   else
      qrl_Total.Caption := '¹«°èÁÂ ÇÕ°è';
   qrl_PageTot.Enabled := True;
   qrExp1.Enabled := True;
end;

procedure TGC1230S1.QuickRep1BeforePrint(Sender: TCustomQuickRep;
   var PrintReport: Boolean);
begin
   QRGroup2.Height := 0;
end;

procedure TGC1230S1.SummaryBandAfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   HideWait;
end;

end.
