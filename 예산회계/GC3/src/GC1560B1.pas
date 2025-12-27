unit GC1560B1;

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
   QuickRpt,
   ExtCtrls,
   ADODB;

type
   TGC1560R1 = class(TForm)
      QuickRep1: TQuickRep;
      PageHeaderBand1: TQRBand;
      SummaryBand1: TQRBand;
      DetailBand1: TQRBand;
      QRLabel1: TQRLabel;
      QRShape1: TQRShape;
      QRLabel2: TQRLabel;
      QRLabel3: TQRLabel;
      QRLabel4: TQRLabel;
      QRLabel5: TQRLabel;
      QRLabel6: TQRLabel;
      QRLabel7: TQRLabel;
      QRLabel8: TQRLabel;
      QRLabel9: TQRLabel;
      QRLabel10: TQRLabel;
      QRLabel11: TQRLabel;
      QRLabel12: TQRLabel;
      QRLabel13: TQRLabel;
      QRDBText2: TQRDBText;
      QRDBText3: TQRDBText;
      QRDBText4: TQRDBText;
      QRDBText5: TQRDBText;
      QRDBText6: TQRDBText;
      QRDBText7: TQRDBText;
      QRDBText8: TQRDBText;
      QRDBText10: TQRDBText;
      QRDBText11: TQRDBText;
      QRDBText12: TQRDBText;
      QRShape2: TQRShape;
      QRExpr1: TQRExpr;
      QRExpr2: TQRExpr;
      QRExpr3: TQRExpr;
      QRExpr4: TQRExpr;
      QRExpr5: TQRExpr;
      QRExpr6: TQRExpr;
      QRExpr7: TQRExpr;
      QRExpr8: TQRExpr;
      QRExpr9: TQRExpr;
      QRLabel14: TQRLabel;
      QRSysData2: TQRSysData;
      QRSysData1: TQRSysData;
      QRLabel15: TQRLabel;
      qrlbl_Hospi: TQRLabel;
      qrlbl_Term: TQRLabel;
      QRLabel17: TQRLabel;
      CDSetMonth: TADOQuery;
      CDSetMonthPRE_TOT: TBCDField;
      CDSetMonthCURR_ADD: TBCDField;
      CDSetMonthCURR_DIS: TBCDField;
      CDSetMonthCURR_TOT: TBCDField;
      CDSetMonthCACCT_CD: TStringField;
      CDSetMonthDRPC_PRE: TBCDField;
      CDSetMonthDRPC_ADD: TBCDField;
      CDSetMonthDRPC_DIS: TBCDField;
      CDSetMonthDRPC_CURR: TBCDField;
      CDSetMonthCURR_RSLT: TBCDField;
      CDSetMonthLEVL: TIntegerField;
      CDSetMonthACCT_NM: TStringField;
      procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
         var PrintReport: Boolean);
      procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRExpr1Print(sender: TObject; var Value: string);
      procedure QRExpr2Print(sender: TObject; var Value: string);
      procedure QRExpr3Print(sender: TObject; var Value: string);
      procedure QRExpr4Print(sender: TObject; var Value: string);
      procedure QRExpr8Print(sender: TObject; var Value: string);
      procedure QRExpr7Print(sender: TObject; var Value: string);
      procedure QRExpr6Print(sender: TObject; var Value: string);
      procedure QRExpr5Print(sender: TObject; var Value: string);
      procedure QRExpr9Print(sender: TObject; var Value: string);
   private
      fSUM1, fSUM2, fSUM3, fSUM4, fSUM5, fSUM6, fSUM7, fSUM8, fSUM9: Double;
   public
      { Public declarations }
   end;

var
   GC1560R1: TGC1560R1;

implementation

uses GCCmnDMT;

{$R *.DFM}

procedure TGC1560R1.QuickRep1BeforePrint(Sender: TCustomQuickRep;
   var PrintReport: Boolean);
begin
   fSUM1 := 0;
   fSUM2 := 0;
   fSUM3 := 0;
   fSUM4 := 0;
   fSUM5 := 0;
   fSUM6 := 0;
   fSUM7 := 0;
   fSUM8 := 0;
   fSUM9 := 0;
end;

procedure TGC1560R1.DetailBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   // 합계는 목계정의 합계만 구한다. (04-11-26)
   if CDSetMonth.FieldByName('LEVL').AsInteger = 3 then
   begin
      fSUM1 := fSUM1 + CDSetMonth.FieldByName('PRE_TOT').AsFloat;
      fSUM2 := fSUM2 + CDSetMonth.FieldByName('CURR_ADD').AsFloat;
      fSUM3 := fSUM3 + CDSetMonth.FieldByName('CURR_DIS').AsFloat;
      fSUM4 := fSUM4 + CDSetMonth.FieldByName('CURR_TOT').AsFloat;
      fSUM5 := fSUM5 + CDSetMonth.FieldByName('DRPC_PRE').AsFloat;
      fSUM6 := fSUM6 + CDSetMonth.FieldByName('DRPC_ADD').AsFloat;
      fSUM7 := fSUM7 + CDSetMonth.FieldByName('DRPC_DIS').AsFloat;
      fSUM8 := fSUM8 + CDSetMonth.FieldByName('DRPC_CURR').AsFloat;
      fSUM9 := fSUM9 + CDSetMonth.FieldByName('CURR_RSLT').AsFloat;
   end;
end;

procedure TGC1560R1.QRExpr1Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fSUM1);
end;

procedure TGC1560R1.QRExpr2Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fSUM2);
end;

procedure TGC1560R1.QRExpr3Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fSUM3);
end;

procedure TGC1560R1.QRExpr4Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fSUM4);
end;

procedure TGC1560R1.QRExpr8Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fSUM5);
end;

procedure TGC1560R1.QRExpr7Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fSUM6);
end;

procedure TGC1560R1.QRExpr6Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fSUM7);
end;

procedure TGC1560R1.QRExpr5Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fSUM8);
end;

procedure TGC1560R1.QRExpr9Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fSUM9);
end;

end.

