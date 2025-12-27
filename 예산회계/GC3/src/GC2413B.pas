unit GC2413B;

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
   Qrctrls,
   quickrpt,
   StdCtrls,
   ExtCtrls,
   ADODB;

type
   TGC2413R = class(TForm)
      QuickRep1: TQuickRep;
      PageHeaderBand1: TQRBand;
      DetailBand1: TQRBand;
      QRShape1: TQRShape;
      qrlbl_pre: TQRLabel;
      QRLabel6: TQRLabel;
      qrlbl_curr: TQRLabel;
      QRLabel2: TQRLabel;
      QRLabel8: TQRLabel;
      QRLabel1: TQRLabel;
      qrme_term: TQRMemo;
      qrlbl_title: TQRLabel;
      QRLabel5: TQRLabel;
      QRSysData2: TQRSysData;
      QRSysData1: TQRSysData;
      qrlbl_hospi: TQRLabel;
      QRLabel3: TQRLabel;
      QRLabel7: TQRLabel;
      QRExpr1: TQRExpr;
      QRDBText6: TQRDBText;
      QRDBText8: TQRDBText;
      QRDBText4: TQRDBText;
      QRDBText3: TQRDBText;
      QRDBText2: TQRDBText;
      QRDBText1: TQRDBText;
      QRBand1: TQRBand;
      QRExpr2: TQRExpr;
      QRExpr3: TQRExpr;
      QRExpr4: TQRExpr;
      QRExpr5: TQRExpr;
      QRExpr6: TQRExpr;
      PageFooterBand1: TQRBand;
      QRExpr7: TQRExpr;
      CDSet1: TADOQuery;
      QRExpr8: TQRExpr;
      Label1: TLabel;
      QRLabel4: TQRLabel;
      CDSet1ACCT_CDNM: TStringField;
      CDSet1PRE_AMT: TBCDField;
      CDSet1MD_SUM: TBCDField;
      CDSet1MC_SUM: TBCDField;
      CDSet1DIS_AMT: TBCDField;
      CDSet1CURR_AMT: TBCDField;
      QRLabel45: TQRLabel;
      CDSet1LEVL: TIntegerField;
      procedure QRDBText2Print(sender: TObject; var Value: string);
      procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
         var PrintReport: Boolean);
      procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRExpr2Print(sender: TObject; var Value: string);
      procedure QRExpr3Print(sender: TObject; var Value: string);
      procedure QRExpr8Print(sender: TObject; var Value: string);
      procedure QRExpr6Print(sender: TObject; var Value: string);
      procedure QRExpr5Print(sender: TObject; var Value: string);
      procedure QRExpr7Print(sender: TObject; var Value: string);
   private
      fSUM1, fSUM2, fSUM3, fSUM4, fSUM5, fSUM6: Double;
   public
      { Public declarations }
   end;

var
   GC2413R: TGC2413R;

implementation

uses GCCommon,
   GCCMNDMT;

{$R *.DFM}

procedure TGC2413R.QRDBText2Print(sender: TObject; var Value: string);
begin
   Value := Replace(Value, '-', '△');
end;

procedure TGC2413R.QuickRep1BeforePrint(Sender: TCustomQuickRep;
   var PrintReport: Boolean);
begin
   fSUM1 := 0;
   fSUM2 := 0;
   fSUM3 := 0;
   fSUM4 := 0;
   fSUM5 := 0;
   fSUM6 := 0;
end;

procedure TGC2413R.DetailBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   if CDSet1.FieldByName('LEVL').AsInteger = 3 then
   begin
      fSUM1 := fSUM1 + CDSet1.FieldByName('PRE_AMT').AsFloat;
      fSUM2 := fSUM2 + CDSet1.FieldByName('MD_SUM').AsFloat;
      fSUM3 := fSUM3 + CDSet1.FieldByName('MC_SUM').AsFloat;
      fSUM4 := fSUM4 + CDSet1.FieldByName('CURR_AMT').AsFloat;
      fSUM5 := fSUM5 + CDSet1.FieldByName('DIS_AMT').AsFloat;
      fSUM6 := fSUM6 + (CDSet1.FieldByName('CURR_AMT').AsFloat - CDSet1.FieldByName('DIS_AMT').AsFloat);
   end;
end;

// 합계는 목계정의 합계만 구한다. (04-11-26)

procedure TGC2413R.QRExpr2Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fSUM1);
end;

procedure TGC2413R.QRExpr3Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fSUM2);
end;

procedure TGC2413R.QRExpr8Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fSUM3);
end;

procedure TGC2413R.QRExpr6Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fSUM4);
end;

procedure TGC2413R.QRExpr5Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fSUM5);
end;

procedure TGC2413R.QRExpr7Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fSUM6);
end;

end.
