unit GC1220T7;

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
   TGC1220S7 = class(TForm)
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
      QRLabel7: TQRLabel;
      QRLabel9: TQRLabel;
      QRExpr11: TQRExpr;
      QRExpr4: TQRExpr;
      QRLabel15: TQRLabel;
      QRExpr12: TQRExpr;
      CDSet10: TADOQuery;
      CDSet10PUTIN_NO: TStringField;
      CDSet10SHEET_NO: TStringField;
      CDSet10VENDOR_CD: TStringField;
      CDSet10VENDOR_NM: TStringField;
      CDSet10PRESI: TStringField;
      CDSet10ACCNO: TStringField;
      CDSet10FIS_DTE: TStringField;
      CDSet10ORDER_DTE: TStringField;
      CDSet10MONY: TBCDField;
      CDSet10DELAY_MONY: TBCDField;
      CDSet10C_MONY: TBCDField;
      CDSet10TEXT: TStringField;
      CDSet10PHONE1: TStringField;
      CDSet10CHECK_NO: TStringField;
      CDSet10ACCNO_YN: TStringField;
      CDSet10MBRYN: TStringField;
      QRScom_3: TQRShape;
      QRLcom_2: TQRLabel;
      QRLcom_4: TQRLabel;
      QRLcom_5: TQRLabel;
      QRLabel19: TQRLabel;
      QRLabel20: TQRLabel;
      QRSysData2: TQRSysData;
      QRLabel6: TQRLabel;
      QRShape5: TQRShape;
      QRShape3: TQRShape;
      QRShape4: TQRShape;
      QRShape6: TQRShape;
      QRShape7: TQRShape;
      QRShape8: TQRShape;
      QRShape9: TQRShape;
      qrl_TranDte: TQRLabel;
      QRDBText2: TQRDBText;
      CDSet10SV_DTE: TStringField;
      CDSet10SMALLYN: TStringField;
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
   GC1220S7: TGC1220S7;

implementation

uses mUtils,
   GCCmnDMT,
   GCCommon,
   GC1220T;

{$R *.DFM}

procedure TGC1220S7.PageFooterBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   PAGE.Caption := '- ' + IntToStr(QuickRep1.PageNumber) + ' -';
end;

procedure TGC1220S7.SummaryBand2BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin

   qrl_Total.Caption := '구매카드 합계';

   qrl_PageTot.Enabled := True;
   qrExp1.Enabled := True;
   qrExp2.Enabled := True;
   qrExp3.Enabled := True
end;

procedure TGC1220S7.PageFooterBand1AfterPrint(Sender: TQRCustomBand;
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

procedure TGC1220S7.FormCreate(Sender: TObject);
begin
   QRGroup2.Height := 0;
end;

procedure TGC1220S7.PageHeaderBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   //  QRLabel18.Caption := '[구매카드]';

   if QuickRep1.PageNumber = 1 then
      PageHeaderBand1.Height := 126
   else
      PageHeaderBand1.Height := 0;
end;

procedure TGC1220S7.SummaryBand2AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   //  HideWait;
end;

end.
