unit GC3760B;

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
   Db,
   DBClient,
   quickrpt,
   ExtCtrls,
   Mask,
   ADODB;

type
   TGC3760R = class(TForm)
      QuickRep1: TQuickRep;
      QRBand1: TQRBand;
      QRShape20: TQRShape;
      QRShape21: TQRShape;
      QRShape19: TQRShape;
      QRShape16: TQRShape;
      QRShape17: TQRShape;
      QRShape18: TQRShape;
      QRShape38: TQRShape;
      QRShape36: TQRShape;
      QRShape34: TQRShape;
      QRLabel4: TQRLabel;
      QRLabel5: TQRLabel;
      QRLabel19: TQRLabel;
      QRLabel2: TQRLabel;
      QRShape1: TQRShape;
      QRLabel14: TQRLabel;
      QRShape2: TQRShape;
      QRShape3: TQRShape;
      QRShape4: TQRShape;
      QRShape5: TQRShape;
      QRShape6: TQRShape;
      QRShape7: TQRShape;
      QRShape8: TQRShape;
      QRShape9: TQRShape;
      QRShape10: TQRShape;
      QRShape11: TQRShape;
      QRShape12: TQRShape;
      QRShape13: TQRShape;
      QRShape14: TQRShape;
      QRShape15: TQRShape;
      QRLabel15: TQRLabel;
      QRLabel16: TQRLabel;
      QRLabel17: TQRLabel;
      QRLabel18: TQRLabel;
      QRLabel21: TQRLabel;
      QRLabel22: TQRLabel;
      QRLabel23: TQRLabel;
      QRLabel24: TQRLabel;
      QRLabel25: TQRLabel;
      QRLabel26: TQRLabel;
      QRLabel33: TQRLabel;
      QRLabel35: TQRLabel;
      QRLabel34: TQRLabel;
      QRLabel36: TQRLabel;
      QRLabel37: TQRLabel;
      QRLabel38: TQRLabel;
      qrme_term: TQRMemo;
      DetailBand1: TQRBand;
      PageFooterBand1: TQRBand;
      QRLabel20: TQRLabel;
      QRShape40: TQRShape;
      QRLabel7: TQRLabel;
      QRShape35: TQRShape;
      QRLabel9: TQRLabel;
      QRLabel10: TQRLabel;
      QRShape37: TQRShape;
      QRShape22: TQRShape;
      QRShape23: TQRShape;
      QRShape24: TQRShape;
      QRShape25: TQRShape;
      QRShape26: TQRShape;
      QRShape27: TQRShape;
      QRDBText1: TQRDBText;
      QRDBText2: TQRDBText;
      QRDBText3: TQRDBText;
      QRDBText6: TQRDBText;
      QRLabel13: TQRLabel;
      QRDBText4: TQRDBText;
      QRDBText5: TQRDBText;
      QRExpr1: TQRExpr;
      QRExpr4: TQRExpr;
      QRLabel1: TQRLabel;
      QRSysData1: TQRSysData;
      QRBand2: TQRBand;
      QRShape28: TQRShape;
      QRShape29: TQRShape;
      QRShape30: TQRShape;
      QRShape31: TQRShape;
      QRShape32: TQRShape;
      QRShape33: TQRShape;
      QRShape39: TQRShape;
      QRShape41: TQRShape;
      QRShape42: TQRShape;
      QRShape43: TQRShape;
      QRShape44: TQRShape;
      QRShape45: TQRShape;
      QRLabel6: TQRLabel;
      QRLabel8: TQRLabel;
      QRSysData2: TQRSysData;
      QRExpr2: TQRExpr;
      QRExpr3: TQRExpr;
      QRExpr7: TQRExpr;
      QRExpr8: TQRExpr;
      QRShape46: TQRShape;
      QRShape47: TQRShape;
      QRShape48: TQRShape;
      QRShape49: TQRShape;
      QRShape50: TQRShape;
      QRShape51: TQRShape;
      CDSet1: TADOQuery;
      CDSet1HOSPI: TStringField;
      CDSet1FIS_DTE: TStringField;
      CDSet1SVG_NM: TStringField;
      CDSet1BNK_NM: TStringField;
      CDSet1TOT_IJA: TBCDField;
      CDSet1COTAX: TBCDField;
      CDSet1COTAX_RAT: TBCDField;
      procedure QRBand2AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure QRBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure PageFooterBand1AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC3760R: TGC3760R;

implementation

uses mUtils,
   GCCmnDMT;

{$R *.DFM}

procedure TGC3760R.QRBand2AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   PageFooterBand1.Enabled := False;
end;

procedure TGC3760R.QRBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   PageFooterBand1.Enabled := True;
end;

procedure TGC3760R.PageFooterBand1AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   QRExpr2.Reset;
   QRExpr8.Reset;
end;

end.
