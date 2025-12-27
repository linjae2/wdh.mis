unit GC5120T1;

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
   DB,
   ADODB;

type
   TGC5120S1 = class(TForm)
      QuickRep1: TQuickRep;
      PageFooterBand1: TQRBand;
      DetailBand1: TQRBand;
      PageHeaderBand1: TQRBand;
      QRLabel1: TQRLabel;
      QRShape1: TQRShape;
      QRLabel3: TQRLabel;
      QRLabel4: TQRLabel;
      QRLabel5: TQRLabel;
      QRLabel6: TQRLabel;
      QRLabel7: TQRLabel;
      QRLabel8: TQRLabel;
      QRLabel9: TQRLabel;
      QRLabel10: TQRLabel;
      QRGroup1: TQRGroup;
      QRDBText1: TQRDBText;
      QRDBText2: TQRDBText;
      QRDBText3: TQRDBText;
      QRDBText4: TQRDBText;
      QRDBText5: TQRDBText;
      QRDBText6: TQRDBText;
      QRDBText7: TQRDBText;
      QRDBText8: TQRDBText;
      QRDBText9: TQRDBText;
      QRDBText10: TQRDBText;
      SummaryBand1: TQRBand;
      QRExpr7: TQRExpr;
      QRExpr8: TQRExpr;
      QRExpr9: TQRExpr;
      QRExpr10: TQRExpr;
      QRExpr11: TQRExpr;
      QRExpr12: TQRExpr;
      QRLabel11: TQRLabel;
      QRSysData1: TQRSysData;
      QRSysData2: TQRSysData;
      QRLabel13: TQRLabel;
      qrlbl_Term: TQRLabel;
      CDSet1: TADOQuery;
      QRDBText13: TQRDBText;
      QRLabel15: TQRLabel;
      QRLabel32: TQRLabel;
      QRBand1: TQRBand;
      QRExpr1: TQRExpr;
      QRExpr2: TQRExpr;
      QRExpr3: TQRExpr;
      QRExpr4: TQRExpr;
      QRExpr5: TQRExpr;
      QRExpr6: TQRExpr;
      QRLabel12: TQRLabel;
      QRDBText11: TQRDBText;
      CDSet1FIS_YR: TStringField;
      CDSet1COST_UNT: TStringField;
      CDSet1LuCOST_UNT: TStringField;
      CDSet1ACCT_NM: TStringField;
      CDSet1BUD_CD: TStringField;
      CDSet1LuBUD_CD: TStringField;
      CDSet1ACCT_CD: TStringField;
      CDSet1LuACCT_CD: TStringField;
      CDSet1BASE_BUD: TFloatField;
      CDSet1ADD_MONY: TFloatField;
      CDSet1TRANS_MONY: TFloatField;
      CDSet1TOT_BUD: TFloatField;
      CDSet1ESTI_MONY: TFloatField;
      CDSet1LEVL: TIntegerField;
      CDSet1RSLT_MONY: TBCDField;
      QRSysData3: TQRSysData;
      procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
         var PrintReport: Boolean);
      procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRExpr1Print(sender: TObject; var Value: string);
      procedure QRExpr2Print(sender: TObject; var Value: string);
      procedure QRExpr4Print(sender: TObject; var Value: string);
      procedure QRExpr3Print(sender: TObject; var Value: string);
      procedure QRExpr6Print(sender: TObject; var Value: string);
      procedure QRExpr5Print(sender: TObject; var Value: string);
      procedure QRBand1AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure QRExpr7Print(sender: TObject; var Value: string);
      procedure QRExpr8Print(sender: TObject; var Value: string);
      procedure QRExpr9Print(sender: TObject; var Value: string);
      procedure QRExpr10Print(sender: TObject; var Value: string);
      procedure QRExpr11Print(sender: TObject; var Value: string);
      procedure QRExpr12Print(sender: TObject; var Value: string);
   private
      fSUM1, fSUM2, fSUM3, fSUM4, fSUM5, fSUM6: Double;
      fTOT1, fTOT2, fTOT3, fTOT4, fTOT5, fTOT6: Double;
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC5120S1: TGC5120S1;

implementation

uses GCCommon,
   GC5120T;

{$R *.DFM}

procedure TGC5120S1.QuickRep1BeforePrint(Sender: TCustomQuickRep;
   var PrintReport: Boolean);
begin
   QRGroup1.Height := 0;
   fSUM1 := 0;
   fSUM2 := 0;
   fSUM3 := 0;
   fSUM4 := 0;
   fSUM5 := 0;
   fSUM6 := 0;
   fTOT1 := 0;
   fTOT2 := 0;
   fTOT3 := 0;
   fTOT4 := 0;
   fTOT5 := 0;
   fTOT6 := 0;
end;

procedure TGC5120S1.DetailBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   if CDSet1.FieldByName('LEVL').AsInteger = START_LEVEL then
   begin
      fSUM1 := fSUM1 + CDSet1.FieldByName('BASE_BUD').AsFloat;
      fSUM2 := fSUM2 + CDSet1.FieldByName('ADD_MONY').AsFloat;
      fSUM3 := fSUM3 + CDSet1.FieldByName('TRANS_MONY').AsFloat;
      fSUM4 := fSUM4 + CDSet1.FieldByName('TOT_BUD').AsFloat;
      fSUM5 := fSUM5 + CDSet1.FieldByName('ESTI_MONY').AsFloat;
      fSUM6 := fSUM6 + CDSet1.FieldByName('RSLT_MONY').AsFloat;
   end;
end;

procedure TGC5120S1.QRExpr1Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fSUM1);
end;

procedure TGC5120S1.QRExpr2Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fSUM2);
end;

procedure TGC5120S1.QRExpr4Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fSUM3);
end;

procedure TGC5120S1.QRExpr3Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fSUM4);
end;

procedure TGC5120S1.QRExpr6Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fSUM5);
end;

procedure TGC5120S1.QRExpr5Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fSUM6);
end;

procedure TGC5120S1.QRBand1AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   fTOT1 := fTOT1 + fSUM1;
   fTOT2 := fTOT2 + fSUM2;
   fTOT3 := fTOT3 + fSUM3;
   fTOT4 := fTOT4 + fSUM4;
   fTOT5 := fTOT5 + fSUM5;
   fTOT6 := fTOT6 + fSUM6;

   fSUM1 := 0;
   fSUM2 := 0;
   fSUM3 := 0;
   fSUM4 := 0;
   fSUM5 := 0;
   fSUM6 := 0;
end;

procedure TGC5120S1.QRExpr7Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fTOT1);
end;

procedure TGC5120S1.QRExpr8Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fTOT2);
end;

procedure TGC5120S1.QRExpr9Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fTOT3);
end;

procedure TGC5120S1.QRExpr10Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fTOT4);
end;

procedure TGC5120S1.QRExpr11Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fTOT5);
end;

procedure TGC5120S1.QRExpr12Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fTOT6);
end;

end.
