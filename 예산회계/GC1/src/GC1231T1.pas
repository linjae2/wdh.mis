unit GC1231T1;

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
   TGC1231S1 = class(TForm)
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
      qrl_OgDte: TQRLabel;
      SummaryBand1: TQRBand;
      QRExpr1: TQRExpr;
      QRLabel11: TQRLabel;
      QRExpr2: TQRExpr;
      QRExpr3: TQRExpr;
      DetailBand1: TQRBand;
      QRDBText1: TQRDBText;
      QRDBText4: TQRDBText;
      QRDBText5: TQRDBText;
      QRDBText7: TQRDBText;
      QRDBText8: TQRDBText;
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
      QRLabel4: TQRLabel;
      QRLabel12: TQRLabel;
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
      QRLabel45: TQRLabel;
      QRSysData1: TQRSysData;
      QRSysData2: TQRSysData;
      CDSet1: TADOQuery;
      CDSet1SV_DTE: TStringField;
      CDSet1SMALLYN: TStringField;
      CDSet10PUTIN_NO: TStringField;
      CDSet10SHEET_NO: TStringField;
      StringField1: TStringField;
      StringField2: TStringField;
      CDSet10PRESI: TStringField;
      CDSet10ACCNO: TStringField;
      StringField3: TStringField;
      CDSet10ORDER_DTE: TStringField;
      CDSet10MONY: TBCDField;
      CDSet10DELAY_MONY: TBCDField;
      BCDField1: TBCDField;
      CDSet10TEXT: TStringField;
      CDSet10PHONE1: TStringField;
      CDSet10CHECK_NO: TStringField;
      CDSet10ACCNO_YN: TStringField;
      CDSet10MBRYN: TStringField;
      CDSet1SV_CK: TStringField;
      CDSet1CaMBRYN: TStringField;
      QRLabel3: TQRLabel;
      QRDBText2: TQRDBText;
      QRLabel6: TQRLabel;
      QRDBText3: TQRDBText;
      CDSet1ACCT_CD: TStringField;
      QRScom_3: TQRShape;
      QRShape1: TQRShape;
      QRShape2: TQRShape;
      QRShape3: TQRShape;
      QRShape4: TQRShape;
      QRShape5: TQRShape;
      QRShape6: TQRShape;
      QRShape7: TQRShape;
      QRShape8: TQRShape;
      QRShape18: TQRShape;
      QRShape20: TQRShape;
      QRShape21: TQRShape;
      QRShape23: TQRShape;
      QRShape25: TQRShape;
      QRShape26: TQRShape;
      QRShape28: TQRShape;
      QRShape30: TQRShape;
      QRShape31: TQRShape;
      QRShape33: TQRShape;
      QRShape35: TQRShape;
      QRShape36: TQRShape;
      QRLabel14: TQRLabel;
      QRShape19: TQRShape;
      QRShape9: TQRShape;
      QRShape10: TQRShape;
      QRShape11: TQRShape;
      QRShape12: TQRShape;
      QRShape13: TQRShape;
      QRShape14: TQRShape;
      QRShape15: TQRShape;
      QRShape16: TQRShape;
      QRShape17: TQRShape;
      QRShape24: TQRShape;
      QRDBText6: TQRDBText;
      CDSet1COMMISSION: TBCDField;
      CDSet1EZTRAN: TStringField;
      QRExpr13: TQRExpr;
      QRExpr14: TQRExpr;
      QRExpr15: TQRExpr;
      QRExpr16: TQRExpr;
      QRExpr17: TQRExpr;
      QRShape29: TQRShape;
      QRShape34: TQRShape;
      QRShape38: TQRShape;
      QRShape39: TQRShape;
      QRShape22: TQRShape;
      QRShape27: TQRShape;
      QRShape32: TQRShape;
      QRShape37: TQRShape;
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
   GC1231S1: TGC1231S1;

implementation

uses GC1231T,
   GCCMNDMT,
   GCCommon;

{$R *.DFM}

procedure TGC1231S1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TGC1231S1.PageFooterBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   PAGE.Caption := '- ' + IntToStr(QuickRep1.PageNumber) + ' -';
end;

procedure TGC1231S1.PageFooterBand1AfterPrint(Sender: TQRCustomBand;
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

procedure TGC1231S1.SummaryBand2BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   if CDSet1.FieldByName('ACCNO_YN').Value = '1' then
      qrl_Total.Caption := '°è ÁÂ ÇÕ °è'
   else
      qrl_Total.Caption := '¹«°èÁÂ ÇÕ°è';
   qrl_PageTot.Enabled := True;
   qrExp1.Enabled := True;
end;

procedure TGC1231S1.QuickRep1BeforePrint(Sender: TCustomQuickRep;
   var PrintReport: Boolean);
begin
   QRGroup2.Height := 0;
end;

procedure TGC1231S1.SummaryBandAfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   HideWait;
end;

end.
