unit GC7210T22;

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
   Qrctrls,
   QuickRpt,
   ExtCtrls,
   ADODB;

type
   TGC7210S22 = class(TForm)
      QuickRep1 : TQuickRep;
      TitleBand1 : TQRBand;
      QRShape2 : TQRShape;
      QRLabel1 : TQRLabel;
      QRLabel3 : TQRLabel;
      QRDBText13 : TQRDBText;
      QRDBText14 : TQRDBText;
      QRLabel18 : TQRLabel;
      QRLabel19 : TQRLabel;
      QRSysData1 : TQRSysData;
      QRSysData2 : TQRSysData;
      QRLabel20 : TQRLabel;
      QRLabel5 : TQRLabel;
      QRLabel2 : TQRLabel;
      QRDBText12 : TQRDBText;
      DetailBand1 : TQRBand;
      QRDBText1 : TQRDBText;
      QRDBText4 : TQRDBText;
      QRDBText5 : TQRDBText;
      QRDBText6 : TQRDBText;
      QRDBText8 : TQRDBText;
      QRDBText9 : TQRDBText;
      QRDBText10 : TQRDBText;
      QRDBText11 : TQRDBText;
      QRDBText2 : TQRDBText;
      ColumnHeaderBand1 : TQRBand;
      QRLabel4 : TQRLabel;
      QRLabel6 : TQRLabel;
      QRLabel7 : TQRLabel;
      QRLabel8 : TQRLabel;
      QRLabel9 : TQRLabel;
      QRLabel10 : TQRLabel;
      QRLabel11 : TQRLabel;
      QRLabel12 : TQRLabel;
      QRLabel13 : TQRLabel;
      QRGroup1 : TQRGroup;
      QRGroup2 : TQRGroup;
      QRBand1 : TQRBand;
      QRLabel16 : TQRLabel;
      QRExpr2 : TQRExpr;
      QRExpr6 : TQRExpr;
      QRExpr7 : TQRExpr;
      QRExpr8 : TQRExpr;
      QRBand2 : TQRBand;
      QRLabel15 : TQRLabel;
      QRExpr1 : TQRExpr;
      QRExpr3 : TQRExpr;
      QRExpr4 : TQRExpr;
      QRExpr5 : TQRExpr;
      QRBand3 : TQRBand;
      QRLabel17 : TQRLabel;
      QRBand4 : TQRBand;
      QRLabel14 : TQRLabel;
      QRExpr9 : TQRExpr;
      QRExpr10 : TQRExpr;
      QRExpr11 : TQRExpr;
      QRExpr12 : TQRExpr;
      QRLabel21 : TQRLabel;
      QRLabel22 : TQRLabel;
      QRDBText3 : TQRDBText;
      CDSET1 : TADOQuery;
      CDSET1MGTNO : TStringField;
      CDSET1SEQNO : TIntegerField;
      CDSET1ACCT_CD : TStringField;
      CDSET1MODEL_NM : TStringField;
      CDSET1SZ : TStringField;
      CDSET1UNT : TStringField;
      CDSET1ACQ_DTE : TStringField;
      CDSET1INS_MGTNO : TStringField;
      CDSET1ASSET_OPER_DEPT : TStringField;
      CDSET1ACQ_PRC : TFloatField;
      CDSET1DEAL_MONY : TFloatField;
      CDSET1PRE_DPRC_SUM : TFloatField;
      CDSET1DPRC01 : TFloatField;
      CDSET1DPRC02 : TFloatField;
      CDSET1DPRC03 : TFloatField;
      CDSET1DPRC04 : TFloatField;
      CDSET1DPRC05 : TFloatField;
      CDSET1DPRC06 : TFloatField;
      CDSET1DPRC07 : TFloatField;
      CDSET1DPRC08 : TFloatField;
      CDSET1DPRC09 : TFloatField;
      CDSET1DPRC10 : TFloatField;
      CDSET1DPRC11 : TFloatField;
      CDSET1DPRC12 : TFloatField;
      CDSET1A1 : TFloatField;
      CDSET1A2 : TFloatField;
      CDSET1A3 : TFloatField;
      CDSET1A4 : TFloatField;
      CDSET1A5 : TFloatField;
      CDSET1A6 : TFloatField;
      CDSET1A7 : TFloatField;
      CDSET1A8 : TFloatField;
      CDSET1A9 : TFloatField;
      CDSET1A10 : TFloatField;
      CDSET1A11 : TFloatField;
      CDSET1A12 : TFloatField;
      CDSET1ca_sum : TFloatField;
      CDSET1INS_FROM : TStringField;
      CDSET1INS_TO : TStringField;
      CDSET1ca_remain : TFloatField;
      CDSET1GDTE : TStringField;
      CDSET1CODNAME : TStringField;
      CDSET1lu_ins_mgtno : TStringField;
      procedure QRGroup2AfterPrint(Sender : TQRCustomBand;
         BandPrinted : Boolean);
      procedure QRGroup2BeforePrint(Sender : TQRCustomBand;
         var PrintBand : Boolean);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure CDSET1CalcFields(DataSet : TDataSet);
      procedure QRLabel22Print(sender : TObject; var Value : string);
      procedure QuickRep1BeforePrint(Sender : TCustomQuickRep;
         var PrintReport : Boolean);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7210S22 : TGC7210S22;
   s_gdte : string;
implementation

uses GC7230T,
   GC7DMT;

{$R *.DFM}

procedure TGC7210S22.QuickRep1BeforePrint(Sender : TCustomQuickRep;
   var PrintReport : Boolean);
begin
   QRGroup2.ForceNewPage := False;
end;

procedure TGC7210S22.QRGroup2AfterPrint(Sender : TQRCustomBand;
   BandPrinted : Boolean);
begin
   QRGroup2.ForceNewPage := True;
end;

procedure TGC7210S22.QRGroup2BeforePrint(Sender : TQRCustomBand;
   var PrintBand : Boolean);
begin
   if CDSet1.FieldByName('gdte').AsString <> s_gdte then
      QRGroup2.ForceNewPage := False;

   s_gdte := CDSet1.FieldByName('gdte').AsString;
end;

procedure TGC7210S22.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
   GC7210S22 := nil;
end;

procedure TGC7210S22.CDSET1CalcFields(DataSet : TDataSet);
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

procedure TGC7210S22.QRLabel22Print(sender : TObject; var Value : string);
begin
   Value := GC7230S.ed_year.Text + '년 ' + GC7230S.ed_mon.Text + '월';
end;

end.
