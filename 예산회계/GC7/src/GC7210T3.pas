unit GC7210T3;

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
   TGC7210S3 = class(TForm)
      QuickRep1 : TQuickRep;
      TitleBand1 : TQRBand;
      QRLabel1 : TQRLabel;
      QRLabel2 : TQRLabel;
      QRLabel3 : TQRLabel;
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
      QRBand2 : TQRBand;
      QRLabel15 : TQRLabel;
      QRExpr1 : TQRExpr;
      QRBand3 : TQRBand;
      QRDBText12 : TQRDBText;
      QRDBText13 : TQRDBText;
      QRDBText14 : TQRDBText;
      QRShape2 : TQRShape;
      QRLabel17 : TQRLabel;
      QRSysData1 : TQRSysData;
      QRLabel18 : TQRLabel;
      QRSysData2 : TQRSysData;
      QRLabel20 : TQRLabel;
      QRExpr3 : TQRExpr;
      QRExpr4 : TQRExpr;
      QRExpr5 : TQRExpr;
      QRExpr6 : TQRExpr;
      QRExpr7 : TQRExpr;
      QRExpr8 : TQRExpr;
      QRLabel5 : TQRLabel;
      QRDBText3 : TQRDBText;
      QRBand4 : TQRBand;
      QRLabel14 : TQRLabel;
      QRExpr9 : TQRExpr;
      QRExpr10 : TQRExpr;
      QRExpr11 : TQRExpr;
      QRExpr12 : TQRExpr;
      CDSET2 : TADOQuery;
      CDSET2MGTNO : TStringField;
      CDSET2SEQNO : TIntegerField;
      CDSET2ACCT_CD : TStringField;
      CDSET2INS_MGTNO : TStringField;
      CDSET2ASSET_OPER_DEPT : TStringField;
      CDSET2MODEL_NM : TStringField;
      CDSET2SZ : TStringField;
      CDSET2UNT : TStringField;
      CDSET2ACQ_DTE : TStringField;
      CDSET2ACQ_PRC : TFloatField;
      CDSET2DEAL_MONY : TFloatField;
      CDSET2PRE_DPRC_SUM : TFloatField;
      CDSET2DPRC01 : TFloatField;
      CDSET2DPRC02 : TFloatField;
      CDSET2DPRC03 : TFloatField;
      CDSET2DPRC04 : TFloatField;
      CDSET2DPRC05 : TFloatField;
      CDSET2DPRC06 : TFloatField;
      CDSET2DPRC07 : TFloatField;
      CDSET2DPRC08 : TFloatField;
      CDSET2DPRC09 : TFloatField;
      CDSET2DPRC10 : TFloatField;
      CDSET2DPRC11 : TFloatField;
      CDSET2DPRC12 : TFloatField;
      CDSET2ca_remain : TFloatField;
      CDSET2INS_FROM : TStringField;
      CDSET2INS_TO : TStringField;
      CDSET2ca_sum : TFloatField;
      CDSET2GDTE : TStringField;
      CDSET2lu_ins_mgtno : TStringField;
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure CDSET2CalcFields(DataSet : TDataSet);
      procedure QRGroup2BeforePrint(Sender : TQRCustomBand;
         var PrintBand : Boolean);
      procedure QRGroup2AfterPrint(Sender : TQRCustomBand;
         BandPrinted : Boolean);
      procedure QuickRep1BeforePrint(Sender : TCustomQuickRep;
         var PrintReport : Boolean);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7210S3 : TGC7210S3;
   s_gdte : string;
implementation

uses GC7230T,
   GC7DMT;

{$R *.DFM}

procedure TGC7210S3.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
   GC7210S3 := nil;
end;

procedure TGC7210S3.CDSET2CalcFields(DataSet : TDataSet);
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

procedure TGC7210S3.QRGroup2BeforePrint(Sender : TQRCustomBand;
   var PrintBand : Boolean);
begin
   if CDSet2.FieldByName('gdte').AsString <> s_gdte then
      QRGroup2.ForceNewPage := False;

   s_gdte := CDSet2.FieldByName('gdte').AsString;
end;

procedure TGC7210S3.QRGroup2AfterPrint(Sender : TQRCustomBand;
   BandPrinted : Boolean);
begin
   QRGroup2.ForceNewPage := True;
end;

procedure TGC7210S3.QuickRep1BeforePrint(Sender : TCustomQuickRep;
   var PrintReport : Boolean);
begin
   QRGroup2.ForceNewPage := False;
end;

end.
