//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7450S1 - 내용년수별 물품명세)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC7450T1;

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
   ExtCtrls,
   QuickRpt,
   Qrctrls,
   Db,
   ADODB;

type
   TGC7450S1 = class(TForm)
      QuickRep1 : TQuickRep;
      QRBand1 : TQRBand;
      QRSysData1 : TQRSysData;
      QRSysData2 : TQRSysData;
      QRShape2 : TQRShape;
      QRBand2 : TQRBand;
      QRLabel4 : TQRLabel;
      QRLabel5 : TQRLabel;
      QRLabel6 : TQRLabel;
      QRLabel7 : TQRLabel;
      QRLabel8 : TQRLabel;
      QRLabel9 : TQRLabel;
      QRBand3 : TQRBand;
      QRDBText3 : TQRDBText;
      QRDBText4 : TQRDBText;
      QRDBText5 : TQRDBText;
      QRDBText6 : TQRDBText;
      QRDBText7 : TQRDBText;
      QRDBText8 : TQRDBText;
      QRBand4 : TQRBand;
      QRBand5 : TQRBand;
      QRLabel20 : TQRLabel;
      QRLabel21 : TQRLabel;
      QRLabel23 : TQRLabel;
      QRExpr2 : TQRExpr;
      QRExpr4 : TQRExpr;
      QRBand6 : TQRBand;
      QRLabel18 : TQRLabel;
      QRLabel19 : TQRLabel;
      QRLabel22 : TQRLabel;
      QRExpr1 : TQRExpr;
      QRExpr3 : TQRExpr;
      QRGroup1 : TQRGroup;
      QRGroup2 : TQRGroup;
      QRLabel17 : TQRLabel;
      QRDBText2 : TQRDBText;
      QRLabel2 : TQRLabel;
      QRLabel3 : TQRLabel;
      QRLabel10 : TQRLabel;
      QRDBText9 : TQRDBText;
      QRDBText10 : TQRDBText;
      QRDBText11 : TQRDBText;
      QRLabel12 : TQRLabel;
      QRDBText12 : TQRDBText;
      QRBand7 : TQRBand;
      QRLabel13 : TQRLabel;
      QRExpr5 : TQRExpr;
      QRLabel11 : TQRLabel;
      QRDBText1 : TQRDBText;
      QRLabel14 : TQRLabel;
      QRLabel15 : TQRLabel;
      QRLabel16 : TQRLabel;
      QRLabel24 : TQRLabel;
      QRExpr6 : TQRExpr;
      CDSET1 : TADOQuery;
      CDSET1ca_sum : TFloatField;
      CDSET1MGTNO : TStringField;
      CDSET1ASSET_FRCT_CD : TStringField;
      CDSET1ACCT_CD : TStringField;
      CDSET1ENDUYR : TIntegerField;
      CDSET1ASSET_OPER_DEPT : TStringField;
      CDSET1ACCT_NM : TStringField;
      CDSET1MODEL_NM : TStringField;
      CDSET1SZ : TStringField;
      CDSET1ASSET_ACQ_CD : TStringField;
      CDSET1ACQ_DTE : TStringField;
      CDSET1ACQ_PRC : TFloatField;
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
      QRLabel1 : TQRLabel;
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure CDSET1CalcFields(DataSet : TDataSet);
      procedure QRGroup1AfterPrint(Sender : TQRCustomBand;
         BandPrinted : Boolean);
      procedure QRGroup2AfterPrint(Sender : TQRCustomBand;
         BandPrinted : Boolean);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7450S1 : TGC7450S1;

implementation

uses GC7450T,
   GC7DMT;

{$R *.DFM}

procedure TGC7450S1.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
end;

procedure TGC7450S1.CDSET1CalcFields(DataSet : TDataSet);
var
   i, a : integer;
   acqprc, bsum : double;
   arrValue : array[1..12] of Double;
   sPeriod : string;
begin
   with DataSet do
   begin
      a := StrToInt(GC7450S.ed_mon.Text);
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

      FieldByName('ca_sum').Value := FieldByName('PRE_DPRC_SUM').Value + bsum;
   end;
end;

procedure TGC7450S1.QRGroup1AfterPrint(Sender : TQRCustomBand;
   BandPrinted : Boolean);
begin
   QRGroup1.ForceNewPage := False;
end;

procedure TGC7450S1.QRGroup2AfterPrint(Sender : TQRCustomBand;
   BandPrinted : Boolean);
begin
   QRGroup1.ForceNewPage := True;
end;

end.
