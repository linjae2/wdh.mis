unit GC2416B;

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
   TGC2416R = class(TForm)
      QuickRep1: TQuickRep;
      DetailBand1: TQRBand;
      QRBand1: TQRBand;
      QRExpr2: TQRExpr;
      QRExpr3: TQRExpr;
      QRExpr5: TQRExpr;
      QRExpr6: TQRExpr;
      PageFooterBand1: TQRBand;
      PageHeaderBand1: TQRBand;
      QRShape1: TQRShape;
      qrlbl_pre: TQRLabel;
      QRLabel6: TQRLabel;
      qrlbl_curr: TQRLabel;
      QRLabel8: TQRLabel;
      QRLabel1: TQRLabel;
      qrme_term: TQRMemo;
      qrlbl_title: TQRLabel;
      QRLabel5: TQRLabel;
      QRSysData2: TQRSysData;
      QRSysData1: TQRSysData;
      qrlbl_hospi: TQRLabel;
      QRLabel3: TQRLabel;
      QRLabel2: TQRLabel;
      QRLabel7: TQRLabel;
      QRShape2: TQRShape;
      QRDBText1: TQRDBText;
      QRDBText2: TQRDBText;
      QRDBText8: TQRDBText;
      QRDBText4: TQRDBText;
      QRDBText3: TQRDBText;
      CDSet1: TADOQuery;
      Label1: TLabel;
      QRLabel4: TQRLabel;
      QRLabel9: TQRLabel;
      CDSet1ACCT_NM: TStringField;
      CDSet1PRE_AMT: TBCDField;
      CDSet1MD_SUM: TBCDField;
      CDSet1MC_SUM: TBCDField;
      CDSet1CURR_AMT: TBCDField;
      CDSet1LEVL: TIntegerField;
      procedure QRDBText3Print(sender: TObject; var Value: string);
      procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
         var PrintReport: Boolean);
      procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRExpr2Print(sender: TObject; var Value: string);
      procedure QRExpr3Print(sender: TObject; var Value: string);
      procedure QRExpr5Print(sender: TObject; var Value: string);
      procedure QRExpr6Print(sender: TObject; var Value: string);
   private
      fSUM1, fSUM2, fSUM3, fSUM4: Double;
   public
      { Public declarations }
   end;

var
   GC2416R: TGC2416R;

implementation

uses GCCommon,
   GCCMNDMT;

{$R *.DFM}

procedure TGC2416R.QRDBText3Print(sender: TObject; var Value: string);
begin
   Value := Replace(Value, '-', '△');
end;

procedure TGC2416R.QuickRep1BeforePrint(Sender: TCustomQuickRep;
   var PrintReport: Boolean);
begin
   fSUM1 := 0;
   fSUM2 := 0;
   fSUM3 := 0;
   fSUM4 := 0;
end;

procedure TGC2416R.DetailBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   // 합계는 목계정의 합계만 구한다. (04-11-26)
   if CDSet1.FieldByName('LEVL').AsInteger = 3 then
   begin
      fSUM1 := fSUM1 + CDSet1.FieldByName('PRE_AMT').AsFloat;
      fSUM2 := fSUM2 + CDSet1.FieldByName('MD_SUM').AsFloat;
      fSUM3 := fSUM3 + CDSet1.FieldByName('MC_SUM').AsFloat;
      fSUM4 := fSUM4 + CDSet1.FieldByName('CURR_AMT').AsFloat;
   end;
end;

procedure TGC2416R.QRExpr2Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fSUM1);
end;

procedure TGC2416R.QRExpr3Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fSUM2);
end;

procedure TGC2416R.QRExpr5Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fSUM3);
end;

procedure TGC2416R.QRExpr6Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fSUM4);
end;

end.
