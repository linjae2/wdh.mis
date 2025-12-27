unit GC2415B;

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
   TGC2415R = class(TForm)
      QuickRep1: TQuickRep;
      PageHeaderBand1: TQRBand;
      Label1: TLabel;
      QRShape1: TQRShape;
      qrlbl_pre: TQRLabel;
      qrlbl_curr: TQRLabel;
      QRLabel1: TQRLabel;
      qrme_term: TQRMemo;
      qrlbl_title: TQRLabel;
      QRLabel4: TQRLabel;
      QRLabel5: TQRLabel;
      QRSysData2: TQRSysData;
      QRSysData1: TQRSysData;
      qrlbl_hospi: TQRLabel;
      QRLabel7: TQRLabel;
      DetailBand1: TQRBand;
      QRDBText1: TQRDBText;
      QRDBText2: TQRDBText;
      QRDBText4: TQRDBText;
      QRDBText6: TQRDBText;
      QRDBText8: TQRDBText;
      PageFooterBand1: TQRBand;
      QRLabel8: TQRLabel;
      QRLabel9: TQRLabel;
      QRLabel10: TQRLabel;
      QRLabel11: TQRLabel;
      QRLabel12: TQRLabel;
      Qrl_Gubun: TQRLabel;
      QRLabel3: TQRLabel;
      QRShape2: TQRShape;
      QRShape3: TQRShape;
      QRShape5: TQRShape;
      QRShape6: TQRShape;
      QRDBText3: TQRDBText;
      QRDBText5: TQRDBText;
      QRDBText7: TQRDBText;
      QRDBText9: TQRDBText;
      QRDBText10: TQRDBText;
      QRLabel6: TQRLabel;
      CDSet1: TADOQuery;
      QRLabel45: TQRLabel;
      QRGroup1: TQRGroup;
      QRBand2: TQRBand;
      CDSet1ACCT_NM: TStringField;
      CDSet1LEVL: TIntegerField;
      CDSet1PRE_AMT1: TBCDField;
      CDSet1MD_SUM1: TBCDField;
      CDSet1MC_SUM1: TBCDField;
      CDSet1CURR_AMT1: TBCDField;
      CDSet1PRE_AMT2: TBCDField;
      CDSet1MD_SUM2: TBCDField;
      CDSet1MC_SUM2: TBCDField;
      CDSet1CURR_AMT2: TBCDField;
      CDSet1RSLT_AMT: TBCDField;
      QRLabel13: TQRLabel;
      QRExpr1: TQRExpr;
      QRExpr4: TQRExpr;
      QRExpr5: TQRExpr;
      QRExpr2: TQRExpr;
      QRExpr7: TQRExpr;
      QRExpr3: TQRExpr;
      QRExpr6: TQRExpr;
      QRExpr8: TQRExpr;
      QRExpr9: TQRExpr;
      QRDBText11: TQRDBText;
      CDSet1GUBN: TStringField;
      procedure QRDBText10Print(sender: TObject; var Value: string);
      procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
         var PrintReport: Boolean);
      procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRExpr1Print(sender: TObject; var Value: string);
      procedure QRExpr4Print(sender: TObject; var Value: string);
      procedure QRExpr2Print(sender: TObject; var Value: string);
      procedure QRExpr5Print(sender: TObject; var Value: string);
      procedure QRExpr3Print(sender: TObject; var Value: string);
      procedure QRExpr7Print(sender: TObject; var Value: string);
      procedure QRExpr6Print(sender: TObject; var Value: string);
      procedure QRExpr8Print(sender: TObject; var Value: string);
      procedure QRExpr9Print(sender: TObject; var Value: string);
      procedure QRGroup1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRBand2AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
   private
      fSUM1, fSUM2, fSUM3, fSUM4, fSUM5, fSUM6, fSUM7, fSUM8, fSUM9: Double;
   public
      { Public declarations}
   end;

var
   GC2415R: TGC2415R;

implementation

uses GCCommon,
   GCCMNDMT,
   GC2200T;

{$R *.DFM}

procedure TGC2415R.QRDBText10Print(sender: TObject; var Value: string);
begin
   Value := Replace(Value, '-', '△');
end;

procedure TGC2415R.QuickRep1BeforePrint(Sender: TCustomQuickRep;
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

procedure TGC2415R.DetailBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
var
   wLevl: Integer;
begin
   if GC2200S.combx_levl.ItemIndex = 0 then
      wLevl := 2
   else
      wLevl := 3;

   // 합계는 목계정의 합계만 구한다. (04-11-26)
   if CDSet1.FieldByName('LEVL').AsInteger = wLevl then
   begin
      fSUM1 := fSUM1 + CDSet1.FieldByName('PRE_AMT1').AsFloat;
      fSUM2 := fSUM2 + CDSet1.FieldByName('PRE_AMT2').AsFloat;
      fSUM3 := fSUM3 + CDSet1.FieldByName('MD_SUM1').AsFloat;
      fSUM4 := fSUM4 + CDSet1.FieldByName('MC_SUM2').AsFloat;
      fSUM5 := fSUM5 + CDSet1.FieldByName('MC_SUM1').AsFloat;
      fSUM6 := fSUM6 + CDSet1.FieldByName('MD_SUM2').AsFloat;
      fSUM7 := fSUM7 + CDSet1.FieldByName('CURR_AMT1').AsFloat;
      fSUM8 := fSUM8 + CDSet1.FieldByName('CURR_AMT2').AsFloat;
      fSUM9 := fSUM9 + CDSet1.FieldByName('RSLT_AMT').AsFloat;
   end;
end;

procedure TGC2415R.QRExpr1Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fSUM1);
end;

procedure TGC2415R.QRExpr4Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fSUM2);
end;

procedure TGC2415R.QRExpr2Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fSUM3);
end;

procedure TGC2415R.QRExpr5Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fSUM4);
end;

procedure TGC2415R.QRExpr3Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fSUM5);
end;

procedure TGC2415R.QRExpr7Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fSUM6);
end;

procedure TGC2415R.QRExpr6Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fSUM7);
end;

procedure TGC2415R.QRExpr8Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fSUM8);
end;

procedure TGC2415R.QRExpr9Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fSUM9);
end;

procedure TGC2415R.QRGroup1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   Qrl_Gubun.Caption := CDSet1.FieldByName('GUBN').AsString + '누계';
end;

procedure TGC2415R.QRBand2AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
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

end.
