unit GC7210T2;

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
   Db;

type
   TGC7210S2 = class(TForm)
      QuickRep1 : TQuickRep;
      TitleBand1 : TQRBand;
      QRLabel1 : TQRLabel;
      DetailBand1 : TQRBand;
      ColumnHeaderBand1 : TQRBand;
      QRLabel4 : TQRLabel;
      QRLabel6 : TQRLabel;
      QRLabel7 : TQRLabel;
      QRLabel8 : TQRLabel;
      QRLabel9 : TQRLabel;
      QRLabel10 : TQRLabel;
      QRLabel11 : TQRLabel;
      QRLabel12 : TQRLabel;
      QRDBText1 : TQRDBText;
      QRDBText4 : TQRDBText;
      QRDBText5 : TQRDBText;
      QRDBText6 : TQRDBText;
      QRDBText8 : TQRDBText;
      QRDBText9 : TQRDBText;
      QRDBText10 : TQRDBText;
      QRDBText11 : TQRDBText;
      QRLabel13 : TQRLabel;
      QRLabel3 : TQRLabel;
      QRDBText2 : TQRDBText;
      QRGroup1 : TQRGroup;
      QRGroup2 : TQRGroup;
      QRBand1 : TQRBand;
      QRBand2 : TQRBand;
      QRLabel15 : TQRLabel;
      QRLabel16 : TQRLabel;
      QRExpr1 : TQRExpr;
      QRExpr2 : TQRExpr;
      QRBand3 : TQRBand;
      QRDBText13 : TQRDBText;
      QRDBText14 : TQRDBText;
      QRShape2 : TQRShape;
      QRLabel17 : TQRLabel;
      QRLabel18 : TQRLabel;
      QRLabel19 : TQRLabel;
      QRSysData1 : TQRSysData;
      QRSysData2 : TQRSysData;
      QRExpr3 : TQRExpr;
      QRExpr4 : TQRExpr;
      QRExpr5 : TQRExpr;
      QRLabel20 : TQRLabel;
      QRExpr6 : TQRExpr;
      QRExpr7 : TQRExpr;
      QRExpr8 : TQRExpr;
      QRLabel5 : TQRLabel;
      QRLabel2 : TQRLabel;
      QRDBText12 : TQRDBText;
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure CDSET1CalcFields(DataSet : TDataSet);
      procedure QRGroup2AfterPrint(Sender : TQRCustomBand;
         BandPrinted : Boolean);
      procedure QRGroup2BeforePrint(Sender : TQRCustomBand;
         var PrintBand : Boolean);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7210S2 : TGC7210S2;
   s_gdte : string;
implementation

uses GC7220T,
   GC7230T;

{$R *.DFM}

procedure TGC7210S2.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
   GC7210S2 := nil;
end;

procedure TGC7210S2.CDSET1CalcFields(DataSet : TDataSet);
var
   i, a : integer;
   acqprc, bsum : double;
   arrValue : array[1..12] of Double;
   sPeriod : string;
begin
   with DataSet do
   begin
      a := StrToInt(GC7230S.ed_mon.Text);
      acqprc := FieldByName('ACQ_PRC').AsFloat;
      bsum := FieldByName('PRE_DPRC_SUM').AsFloat;

      //월별 값 할당
      for i := 1 to 12 do
      begin
         sPeriod := 'DPRC' + FormatFloat('00', i);
         arrValue[i] := FieldByName(sPeriod).AsFloat;
      end;

      //현재 월까지 값 누적
      for i := 1 to a do
      begin
         bsum := bsum + arrValue[i];
      end;
      FieldByName('ca_sum').Value := bsum;
      FieldByName('ca_remain').Value := acqprc - bsum;
   end;
end;

procedure TGC7210S2.QRGroup2AfterPrint(Sender : TQRCustomBand;
   BandPrinted : Boolean);
begin
   QRGroup2.ForceNewPage := True;
end;

procedure TGC7210S2.QRGroup2BeforePrint(Sender : TQRCustomBand;
   var PrintBand : Boolean);
begin
   //  if CDSET1.FieldByName('gdte').AsString <> s_gdte then
   //    QRGroup2.ForceNewPage := False;

   //  s_gdte := CDSET1.FieldByName('gdte').AsString;
end;

end.
