unit GC1221T1;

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
   Qrctrls,
   Db,
   DBClient,
   ADODB;

type
   TGC1221S1 = class(TForm)
      QuickRep1: TQuickRep;
      QRBand4: TQRBand;
      QRGroup1: TQRGroup;
      ColumnHeaderBand1: TQRBand;
      QRBand1: TQRBand;
      QRLabel6: TQRLabel;
      QrDte: TQRDBText;
      QRBand2: TQRBand;
      QRDBText3: TQRDBText;
      QRDBText4: TQRDBText;
      QRDBText5: TQRDBText;
      QRShape6: TQRShape;
      QRShape7: TQRShape;
      QRShape8: TQRShape;
      QRShape5: TQRShape;
      QRDBText6: TQRDBText;
      QRDBText7: TQRDBText;
      ChildBand1: TQRChildBand;
      QRLabel11: TQRLabel;
      QRLabel12: TQRLabel;
      QRLabel13: TQRLabel;
      QRShape1: TQRShape;
      QRShape2: TQRShape;
      QRShape3: TQRShape;
      QRShape4: TQRShape;
      QRLabel4: TQRLabel;
      QRLabel3: TQRLabel;
      qrl_OgDte: TQRLabel;
      QRBand5: TQRBand;
      CDSet1: TADOQuery;
      CDSet1CHECK_NO: TStringField;
      CDSet1EXCG_DTE: TStringField;
      CDSet1COMP_YN: TStringField;
      CDSet1OG_DTE: TStringField;
      CDSet1VENDOR_NM: TStringField;
      CDSet1MONY: TBCDField;
      CDSet1TEXT: TStringField;
      CDSet1CNT: TIntegerField;
      CDSet2: TADOQuery;
      CDSet2MONY: TBCDField;
      CDSet2CNT: TIntegerField;
      QRGroup3: TQRGroup;
      QRGroup2: TQRGroup;
      QRBand7: TQRBand;
      QRBand6: TQRBand;
      QRExpr2: TQRExpr;
      QRExpr3: TQRExpr;
      QRLabel5: TQRLabel;
      QRLabel2: TQRLabel;
      QRExpr1: TQRExpr;
      QRExpr4: TQRExpr;
      QRBand8: TQRBand;
      QRLabel7: TQRLabel;
      QRExpr5: TQRExpr;
      QRExpr6: TQRExpr;
      QRLabel45: TQRLabel;
      QRSysData1: TQRSysData;
      QRSysData2: TQRSysData;
      procedure QRBand4BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRBand5AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure QrDtePrint(sender: TObject; var Value: string);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC1221S1: TGC1221S1;

implementation

uses GC1221T,
   mUtils,
   GCCommon,
   GCCmnDMT;

{$R *.DFM}

// Page Print

procedure TGC1221S1.QRBand4BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
end;

// Message Box Hide

procedure TGC1221S1.QRBand5AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   HideWait;
end;

// 지출일자세팅.

procedure TGC1221S1.QrDtePrint(sender: TObject; var Value: string);
begin
   Qrl_OgDte.Caption := Copy(Value, 1, 4) + Copy(Value, 6, 2) + Copy(Value, 9, 2);
end;

end.
