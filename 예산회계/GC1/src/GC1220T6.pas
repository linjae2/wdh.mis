unit GC1220T6;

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
   ExtCtrls,
   QuickRpt,
   Db,
   Qrctrls,
   ADODB;

type
   TGC1220S6 = class(TForm)
      QuickRep1: TQuickRep;
      PageFooterBand1: TQRBand;
      PageHeaderBand1: TQRBand;
      SummaryBand1: TQRBand;
      DetailBand1: TQRBand;
      QRDBText1: TQRDBText;
      QRDBText3: TQRDBText;
      QRDBText4: TQRDBText;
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
      QRLabel10: TQRLabel;
      QRSysData1: TQRSysData;
      qrl_PageTot: TQRLabel;
      qrExp3: TQRExpr;
      qrExp1: TQRExpr;
      qrExp2: TQRExpr;
      QRLabel17: TQRLabel;
      qrl_OgDte: TQRLabel;
      qrl_CheckNo: TQRLabel;
      QRLabel18: TQRLabel;
      QRScom_4: TQRShape;
      QRScom_3: TQRShape;
      QRLcom_2: TQRLabel;
      QRScom_8: TQRShape;
      QRLcom_4: TQRLabel;
      QRScom_7: TQRShape;
      QRShape29: TQRShape;
      QRShape23: TQRShape;
      QRLcom_5: TQRLabel;
      QRLabel7: TQRLabel;
      QRLabel9: TQRLabel;
      QRExpr11: TQRExpr;
      QRExpr4: TQRExpr;
      QRLabel15: TQRLabel;
      QRExpr12: TQRExpr;
      CDSet2: TADOQuery;
      CDSet2PUTIN_NO: TStringField;
      CDSet2SHEET_NO: TStringField;
      CDSet2VENDOR_CD: TStringField;
      CDSet2VENDOR_NM: TStringField;
      CDSet2PRESI: TStringField;
      CDSet2ACCNO: TStringField;
      CDSet2FIS_DTE: TStringField;
      CDSet2ORDER_DTE: TStringField;
      CDSet2MONY: TBCDField;
      CDSet2DELAY_MONY: TBCDField;
      CDSet2C_MONY: TBCDField;
      CDSet2TEXT: TStringField;
      CDSet2PHONE1: TStringField;
      CDSet2CHECK_NO: TStringField;
      CDSet2ACCNO_YN: TStringField;
      CDSet2MBRYN: TStringField;
      QRShape1: TQRShape;
      QRShape2: TQRShape;
      QRShape3: TQRShape;
      QRShape4: TQRShape;
      QRLabel19: TQRLabel;
      QRLabel20: TQRLabel;
      procedure PageFooterBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure SummaryBand2BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure PageFooterBand1AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure FormCreate(Sender: TObject);
      procedure PageHeaderBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure SummaryBand2AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC1220S6: TGC1220S6;

implementation

uses mUtils,
   GCCmnDMT,
   GCCommon,
   GC1220T;

{$R *.DFM}

procedure TGC1220S6.PageFooterBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   PAGE.Caption := '- ' + IntToStr(QuickRep1.PageNumber) + ' -';
end;

procedure TGC1220S6.SummaryBand2BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin

   qrl_Total.Caption := '구매카드 합계';

   qrl_PageTot.Enabled := True;
   qrExp1.Enabled := True;
   qrExp2.Enabled := True;
   qrExp3.Enabled := True
end;

procedure TGC1220S6.PageFooterBand1AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   if qrl_PageTot.Enabled then
   begin
      qrExp1.ResetAfterPrint := True;
      qrExp2.ResetAfterPrint := True;
      qrExp3.ResetAfterPrint := True;
      qrl_PageTot.Enabled := False;
      qrExp1.Enabled := False;
      qrExp2.Enabled := False;
      qrExp3.Enabled := False;
   end;
   HideWait;
end;

procedure TGC1220S6.FormCreate(Sender: TObject);
begin
   QRGroup2.Height := 0;
end;

procedure TGC1220S6.PageHeaderBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   QRLabel18.Caption := '[구매카드]';

   if QuickRep1.PageNumber = 1 then
      PageHeaderBand1.Height := 126
   else
      PageHeaderBand1.Height := 0;
end;

procedure TGC1220S6.SummaryBand2AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   //  HideWait;
end;

end.
