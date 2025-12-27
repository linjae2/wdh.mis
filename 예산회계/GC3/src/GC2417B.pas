unit GC2417B;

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
   TGC2417R = class(TForm)
      QuickRep1: TQuickRep;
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
      DetailBand1: TQRBand;
      QRDBText8: TQRDBText;
      QRDBText4: TQRDBText;
      QRDBText3: TQRDBText;
      QRDBText2: TQRDBText;
      QRDBText1: TQRDBText;
      QRBand1: TQRBand;
      QRExpr2: TQRExpr;
      QRExpr3: TQRExpr;
      QRExpr4: TQRExpr;
      QRExpr6: TQRExpr;
      PageFooterBand1: TQRBand;
      CDSet1: TADOQuery;
      Label1: TLabel;
      QRLabel3: TQRLabel;
      QRLabel9: TQRLabel;
      CDSet1PRE_AMT: TBCDField;
      CDSet1MD_SUM: TBCDField;
      CDSet1MC_SUM: TBCDField;
      CDSet1CURR_AMT: TBCDField;
      CDSet1LEVL: TIntegerField;
      CDSet1ACCT_NM: TStringField;
      procedure QRDBText8Print(sender: TObject; var Value: string);
      procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
         var PrintReport: Boolean);
      procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRExpr2Print(sender: TObject; var Value: string);
      procedure QRExpr3Print(sender: TObject; var Value: string);
      procedure QRExpr4Print(sender: TObject; var Value: string);
      procedure QRExpr6Print(sender: TObject; var Value: string);
   private
      fSUM1, fSUM2, fSUM3, fSUM4: Double;
   public
      { Public declarations }
   end;

var
   GC2417R: TGC2417R;

implementation

uses GCCommon,
   GCCmnDMT;

{$R *.DFM}

procedure TGC2417R.QRDBText8Print(sender: TObject; var Value: string);
begin
   Value := Replace(Value, '-', '△');
end;

procedure TGC2417R.QuickRep1BeforePrint(Sender: TCustomQuickRep;
   var PrintReport: Boolean);
begin
   fSUM1 := 0;
   fSUM2 := 0;
   fSUM3 := 0;
   fSUM4 := 0;
end;

procedure TGC2417R.DetailBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   // 합계는 목계정의 합계만 구한다. (04-11-26)
   if CDSet1.FieldByName('LEVL').AsInteger = 3 then
   begin
      fSUM1 := fSUM1 + CDSet1.FieldByName('PRE_AMT').AsFloat;
      fSUM2 := fSUM2 + CDSet1.FieldByName('MC_SUM').AsFloat;
      fSUM3 := fSUM3 + CDSet1.FieldByName('MD_SUM').AsFloat;
      fSUM4 := fSUM4 + CDSet1.FieldByName('CURR_AMT').AsFloat;
   end;
end;

procedure TGC2417R.QRExpr2Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fSUM1);
   Value := Replace(Value, '-', '△');
end;

procedure TGC2417R.QRExpr3Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fSUM2);
   Value := Replace(Value, '-', '△');
end;

procedure TGC2417R.QRExpr4Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fSUM3);
   Value := Replace(Value, '-', '△');
end;

procedure TGC2417R.QRExpr6Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fSUM4);
   Value := Replace(Value, '-', '△');
end;

end.
