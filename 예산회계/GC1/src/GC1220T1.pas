unit GC1220T1;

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
   DBClient,
   Qrctrls,
   ADODB;

type
   TGC1220S1 = class(TForm)
      QuickRep1: TQuickRep;
      PageFooterBand1: TQRBand;
      PageHeaderBand1: TQRBand;
      DetailBand1: TQRBand;
      QRDBText1: TQRDBText;
      QRDBText4: TQRDBText;
      QRDBText5: TQRDBText;
      QRLabel6: TQRLabel;
      QRDBText7: TQRDBText;
      QRDBText8: TQRDBText;
      PAGE: TQRLabel;
      QRL_PayMony: TQRExpr;
      QRL_Mony: TQRExpr;
      QRL_DelayMony: TQRExpr;
      SummaryBand: TQRBand;
      QRExpr8: TQRExpr;
      QRText: TQRLabel;
      QRExpr9: TQRExpr;
      QRExpr10: TQRExpr;
      QRDBText9: TQRDBText;
      ChildBand1: TQRChildBand;
      QRLabel1: TQRLabel;
      QRLabel2: TQRLabel;
      QRLabel4: TQRLabel;
      QRLabel12: TQRLabel;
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
      QRLabel7: TQRLabel;
      QRLabel9: TQRLabel;
      QRLabel15: TQRLabel;
      CDSet2: TADOQuery;
      CDSet2PUTIN_NO: TStringField;
      CDSet2SHEET_NO: TStringField;
      CDSet2VENDOR_CD: TStringField;
      CDSet2VENDOR_NM: TStringField;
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
      CDSet2SVG_OWNR: TStringField;
      QRGroup1: TQRGroup;
      QRBand1: TQRBand;
      QRGroup2: TQRGroup;
      QRGroup3: TQRGroup;
      SummaryBand1: TQRBand;
      QRExpr1: TQRExpr;
      QRLabel11: TQRLabel;
      QRExpr2: TQRExpr;
      QRExpr3: TQRExpr;
      SummaryBand2: TQRBand;
      qrl_Total: TQRLabel;
      QRExpr5: TQRExpr;
      QRExpr6: TQRExpr;
      QRExpr7: TQRExpr;
      QRLabel18: TQRLabel;
      QRExpr13: TQRExpr;
      QRExpr14: TQRExpr;
      QRExpr15: TQRExpr;
      QRLabel10: TQRLabel;
      QRSysData1: TQRSysData;
      QRLabel45: TQRLabel;
      QRLabel19: TQRLabel;
      QRDBText2: TQRDBText;
      QRExpr16: TQRExpr;
      QRExpr17: TQRExpr;
      QRExpr18: TQRExpr;
      QRExpr19: TQRExpr;
      QRExpr20: TQRExpr;
      QRExpr21: TQRExpr;
      CDSet2COMMISSION: TBCDField;
    QRLabel3: TQRLabel;
    QRLabel14: TQRLabel;
    QRDBText3: TQRDBText;
    QRDBText6: TQRDBText;
    CDSet2ACCT_CD: TStringField;
    CDSet2ACCT_NM: TStringField;
      procedure PageFooterBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure SummaryBand2BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure PageFooterBand1AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure FormCreate(Sender: TObject);
      procedure SummaryBandAfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRLabel18Print(sender: TObject; var Value: string);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC1220S1: TGC1220S1;

implementation

uses mUtils,
   GCCommon,
   GC1220T,
   GCCmnDMT;

{$R *.DFM}

procedure TGC1220S1.PageFooterBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   PAGE.Caption := '- ' + IntToStr(QuickRep1.PageNumber) + ' -';
end;

procedure TGC1220S1.SummaryBand2BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   if CDSet2.FieldByName('ACCNO_YN').Value = '1' then
      qrl_Total.Caption := '계 좌 합 계'
   else
      qrl_Total.Caption := '무계좌 합계';
   qrl_PageTot.Enabled := True;
   qrExp1.Enabled := True;
   qrExp2.Enabled := True;
   qrExp3.Enabled := True
end;

procedure TGC1220S1.PageFooterBand1AfterPrint(Sender: TQRCustomBand;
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

procedure TGC1220S1.FormCreate(Sender: TObject);
begin
   QRGroup2.Height := 0;
end;

procedure TGC1220S1.SummaryBandAfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   HideWait;
end;

procedure TGC1220S1.DetailBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   if CDSet2.FieldByName('FIS_DTE').AsString = '' then
      QRDBText4.Enabled := False
   else
      QRDBText4.Enabled := True;
end;

procedure TGC1220S1.QRLabel18Print(sender: TObject; var Value: string);
begin
   if Copy(CDSet2.FieldByName('SHEET_NO').AsString, 10, 1) = '2' then
      Value := '일건비 합계'
   else
      Value := '물건비 합계';
end;

end.
