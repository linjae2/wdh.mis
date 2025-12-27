unit GC1230T2;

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
   QuickRpt,
   Qrctrls,
   ExtCtrls,
   Db,
   DBClient,
   ADODB;

type
   TGC1230S2 = class(TForm)
      QuickRep1: TQuickRep;
      PageHeaderBand1: TQRBand;
      QRLabel6: TQRLabel;
      QRLabel2: TQRLabel;
      QRLabel3: TQRLabel;
      QRShape1: TQRShape;
      qrl_Mony: TQRLabel;
      QRBand3: TQRBand;
      QRLabel14: TQRLabel;
      qrs_1: TQRShape;
      qrs_2: TQRShape;
      qrs_3: TQRShape;
      qrs_6: TQRShape;
      qrs_5: TQRShape;
      qrs_4: TQRShape;
      qrl_SubTotal: TQRLabel;
      QRExpr3: TQRExpr;
      QRExpr6: TQRExpr;
      QRExpr9: TQRExpr;
      QRBand1: TQRBand;
      QRLabel7: TQRLabel;
      QRLabel8: TQRLabel;
      QRLabel9: TQRLabel;
      QRLabel10: TQRLabel;
      QRLabel11: TQRLabel;
      QRLabel12: TQRLabel;
      QRShape2: TQRShape;
      QRShape3: TQRShape;
      QRShape4: TQRShape;
      QRShape5: TQRShape;
      QRShape6: TQRShape;
      QRBand5: TQRBand;
      QRDBText2: TQRDBText;
      QRShape7: TQRShape;
      QRDBText3: TQRDBText;
      QRShape8: TQRShape;
      QRDBText6: TQRDBText;
      QRShape11: TQRShape;
      QRDBText1: TQRDBText;
      QRShape9: TQRShape;
      QRDBText4: TQRDBText;
      QRShape10: TQRShape;
      QRDBText5: TQRDBText;
      QRBand4: TQRBand;
      QRShape20: TQRShape;
      QRShape21: TQRShape;
      QRShape22: TQRShape;
      qrl_Total: TQRLabel;
      QRExpr1: TQRExpr;
      QRExpr4: TQRExpr;
      QRExpr7: TQRExpr;
      QRChildBand1: TQRChildBand;
      QRLabel4: TQRLabel;
      QRExpr2: TQRExpr;
      QRShape19: TQRShape;
      QRExpr5: TQRExpr;
      QRShape23: TQRShape;
      QRExpr8: TQRExpr;
      QRShape13: TQRShape;
      qrs_7: TQRShape;
      QRChildBand2: TQRChildBand;
      QRLabel13: TQRLabel;
      qrl_Measure: TQRLabel;
      QRLabel15: TQRLabel;
      qrl_Vendor: TQRLabel;
      qrl_Presi: TQRLabel;
      qrl_Small: TQRLabel;
      QRShape12: TQRShape;
      qrl_Big: TQRLabel;
      QRLabel1: TQRLabel;
      QRShape14: TQRShape;
      QRDBText7: TQRDBText;
      QRShape15: TQRShape;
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
      Qrl_VendorCd: TQRLabel;
      QRLabel5: TQRLabel;
      QRLabel16: TQRLabel;
      Qrl_RegDate: TQRLabel;
      Qrl_Name: TQRLabel;
      procedure QRBand4BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRBand3AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure QRBand4AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC1230S2: TGC1230S2;

implementation

{$R *.DFM}

procedure TGC1230S2.QRBand4BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   if QuickRep1.PageNumber = 1 then
   begin
      QRChildBand1.Enabled := False;
      qrl_Total.Caption := '합                                       계';
   end;
end;

procedure TGC1230S2.QRBand3AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   // 소계 보여줌
   qrs_1.Enabled := True;
   qrs_2.Enabled := True;
   qrs_3.Enabled := True;
   qrs_4.Enabled := True;
   qrs_5.Enabled := True;
   qrs_6.Enabled := True;
   qrs_7.Enabled := True;
   qrl_SubTotal.Enabled := True;
   QRExpr3.Enabled := True;
   QRExpr6.Enabled := True;
   QRExpr9.Enabled := True;
   QRChildBand1.Enabled := True;
end;

procedure TGC1230S2.QRBand4AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   // 소계 안 보여줌
   qrs_1.Enabled := False;
   qrs_2.Enabled := False;
   qrs_3.Enabled := False;
   qrs_4.Enabled := False;
   qrs_5.Enabled := False;
   qrs_6.Enabled := False;
   qrs_7.Enabled := False;
   qrl_SubTotal.Enabled := False;
   QRExpr3.Enabled := False;
   QRExpr6.Enabled := False;
   QRExpr9.Enabled := False;
   QRChildBand1.Enabled := False;
   qrl_Total.Caption := '소                                       계';
end;

end.
