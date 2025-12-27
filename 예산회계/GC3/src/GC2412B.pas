unit GC2412B;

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
   TGC2412R = class(TForm)
      QuickRep1: TQuickRep;
      PageHeaderBand1: TQRBand;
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
      qrlb: TQRLabel;
      QRLabel3: TQRLabel;
      QRLabel7: TQRLabel;
      QRDBText7: TQRDBText;
      DetailBand1: TQRBand;
      QRDBText1: TQRDBText;
      QRDBText2: TQRDBText;
      QRDBText4: TQRDBText;
      QRDBText5: TQRDBText;
      QRDBText6: TQRDBText;
      QRDBText8: TQRDBText;
      QRDBText3: TQRDBText;
      QRBand1: TQRBand;
      QRExpr1: TQRExpr;
      QRExpr2: TQRExpr;
      QRExpr3: TQRExpr;
      QRExpr5: TQRExpr;
      QRExpr6: TQRExpr;
      QRExpr4: TQRExpr;
      PageFooterBand1: TQRBand;
      CDSet1: TADOQuery;
      Label1: TLabel;
      qrlbl_hospi: TQRLabel;
      QRLabel45: TQRLabel;
      CDSet1ACCT_CDNM: TStringField;
      CDSet1PRE_AMT: TBCDField;
      CDSet1MD_SUM: TBCDField;
      CDSet1MC_SUM: TBCDField;
      CDSet1DIS_AMT: TBCDField;
      CDSet1CURR_AMT: TBCDField;
      CDSet1LEVL: TIntegerField;
      procedure QRExpr4Print(sender: TObject; var Value: string);
      procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
         var PrintReport: Boolean);
      procedure QRExpr1Print(sender: TObject; var Value: string);
      procedure QRExpr2Print(sender: TObject; var Value: string);
      procedure QRExpr3Print(sender: TObject; var Value: string);
      procedure QRExpr6Print(sender: TObject; var Value: string);
      procedure QRExpr5Print(sender: TObject; var Value: string);
      procedure QRDBText2Print(sender: TObject; var Value: string);
   private
      fSUM1, fSUM2, fSUM3, fSUM4, fSUM5, fSUM6: Double;
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC2412R: TGC2412R;

implementation

uses GCCommon,
   GCCMNDMT;

{$R *.DFM}

procedure TGC2412R.DetailBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   if CDSet1.FieldByName('LEVL').AsInteger = 3 then
   begin
      fSUM1 := fSUM1 + CDSet1.FieldByName('PRE_AMT').AsFloat;
      fSUM2 := fSUM2 + CDSet1.FieldByName('MD_SUM').AsFloat;
      fSUM3 := fSUM3 + CDSet1.FieldByName('MC_SUM').AsFloat;
      fSUM4 := fSUM4 + CDSet1.FieldByName('CURR_AMT').AsFloat;
      fSUM5 := fSUM5 + CDSet1.FieldByName('DIS_AMT').AsFloat;
      fSUM6 := fSUM6 + CDSet1.FieldByName('CURR_AMT').AsFloat;
   end;
end;

procedure TGC2412R.QuickRep1BeforePrint(Sender: TCustomQuickRep;
   var PrintReport: Boolean);
begin
   fSUM1 := 0;
   fSUM2 := 0;
   fSUM3 := 0;
   fSUM4 := 0;
   fSUM5 := 0;
   fSUM6 := 0;
end;

// 합계는 목계정의 합계만 구한다. (04-11-26)

procedure TGC2412R.QRExpr1Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fSUM1);
end;

procedure TGC2412R.QRExpr2Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fSUM2);
end;

procedure TGC2412R.QRExpr3Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fSUM3);
end;

procedure TGC2412R.QRExpr6Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fSUM4);
end;

procedure TGC2412R.QRExpr5Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fSUM5);
end;

procedure TGC2412R.QRExpr4Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fSUM6);
end;

procedure TGC2412R.QRDBText2Print(sender: TObject; var Value: string);
begin
   Value := Replace(Value, '-', '△');
end;

end.
