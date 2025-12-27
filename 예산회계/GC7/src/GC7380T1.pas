//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7380S1 - 책임회계단위별 감가상각명세)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC7380T1;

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
   QuickRpt,
   ExtCtrls,
   Db,
   ADODB;

type
   TGC7380S1 = class(TForm)
      QuickRep1 : TQuickRep;
      ColumnHeaderBand1 : TQRBand;
      DetailBand1 : TQRBand;
      TitleBand1 : TQRBand;
      QRLabel2 : TQRLabel;
      QRDBText2 : TQRDBText;
      QRDBText3 : TQRDBText;
      QRDBText4 : TQRDBText;
      QRDBText5 : TQRDBText;
      QRDBText6 : TQRDBText;
      QRDBText7 : TQRDBText;
      QRDBText8 : TQRDBText;
      QRDBText9 : TQRDBText;
      QRLabel3 : TQRLabel;
      QRLabel4 : TQRLabel;
      QRLabel5 : TQRLabel;
      QRLabel6 : TQRLabel;
      QRLabel7 : TQRLabel;
      QRLabel8 : TQRLabel;
      QRLabel9 : TQRLabel;
      QRLabel10 : TQRLabel;
      QRLabel11 : TQRLabel;
      QRGroup1 : TQRGroup;
      QRGroup2 : TQRGroup;
      QRBand1 : TQRBand;
      QRBand2 : TQRBand;
      QRLabel13 : TQRLabel;
      QRLabel14 : TQRLabel;
      QRLabel15 : TQRLabel;
      QRBand3 : TQRBand;
      QRLabel16 : TQRLabel;
      QRDBText1 : TQRDBText;
      QRExpr1 : TQRExpr;
      QRExpr2 : TQRExpr;
      QRExpr3 : TQRExpr;
      QRExpr4 : TQRExpr;
      QRExpr5 : TQRExpr;
      QRExpr6 : TQRExpr;
      QRExpr7 : TQRExpr;
      QRExpr8 : TQRExpr;
      QRExpr9 : TQRExpr;
      QRBand4 : TQRBand;
      QRExpr10 : TQRExpr;
      QRExpr11 : TQRExpr;
      QRExpr12 : TQRExpr;
      QRExpr13 : TQRExpr;
      QRExpr14 : TQRExpr;
      QRExpr15 : TQRExpr;
      QRShape2 : TQRShape;
      QRLabel17 : TQRLabel;
      QRLabel18 : TQRLabel;
      QRSysData1 : TQRSysData;
      QRLabel19 : TQRLabel;
      QRSysData2 : TQRSysData;
      QRLabel12 : TQRLabel;
      QRDBText10 : TQRDBText;
      QRLabel20 : TQRLabel;
      QRLabel21 : TQRLabel;
      QRExpr16 : TQRExpr;
      QRExpr17 : TQRExpr;
      QRExpr18 : TQRExpr;
      CDSet1 : TADOQuery;
      CDSet1ASSET_USE_DEPT : TStringField;
      CDSet1ACQ_PRC : TFloatField;
      CDSet1ACCT_CD : TStringField;
      CDSet1PRE_DPRC_SUM : TFloatField;
      CDSet1DPRC01 : TFloatField;
      CDSet1DPRC02 : TFloatField;
      CDSet1DPRC03 : TFloatField;
      CDSet1DPRC04 : TFloatField;
      CDSet1DPRC05 : TFloatField;
      CDSet1DPRC06 : TFloatField;
      CDSet1DPRC07 : TFloatField;
      CDSet1DPRC08 : TFloatField;
      CDSet1DPRC09 : TFloatField;
      CDSet1DPRC10 : TFloatField;
      CDSet1DPRC11 : TFloatField;
      CDSet1DPRC12 : TFloatField;
      CDSet1ca_gichodprc : TFloatField;
      CDSet1ca_currdprc : TFloatField;
      CDSet1ca_sum : TFloatField;
      CDSet1ca_remain : TFloatField;
      CDSet1DEPT_NM : TStringField;
      CDSet1HOSPI : TStringField;
      CDSet1MGTNO : TIntegerField;
      QRDBText11 : TQRDBText;
      QRDBText12 : TQRDBText;
      QRLabel1 : TQRLabel;
      procedure QRLabel11Print(sender : TObject; var Value : string);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure CDSet1CalcFields(DataSet : TDataSet);
      procedure QRGroup1AfterPrint(Sender : TQRCustomBand;
         BandPrinted : Boolean);
      procedure QRGroup2AfterPrint(Sender : TQRCustomBand;
         BandPrinted : Boolean);
      procedure QRLabel20Print(sender : TObject; var Value : string);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7380S1 : TGC7380S1;

implementation

uses GC7380T,
   GC7DMT;

{$R *.DFM}

procedure TGC7380S1.QRLabel11Print(sender : TObject; var Value : string);
begin
   Value := copy(datetostr(GC7380S.dtp_f.Date), 1, 7) + ' 에서 ' + copy(datetostr(GC7380S.dtp_t.Date), 1, 7) + '까지';
end;

procedure TGC7380S1.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
   GC7380S1 := nil;
end;

procedure TGC7380S1.CDSet1CalcFields(DataSet : TDataSet);
var
   i : integer;
   acqprc, asum, bsum : double;
   arrValue : array[1..12] of Double;
   sPeriod : string;
   mon_f, mon_t : integer;
begin
   with DataSet do
   begin
      acqprc := FieldByName('ACQ_PRC').AsFloat;
      asum := 0;
      bsum := 0;

      //월별 값 할당
      for i := 1 to 12 do
      begin
         sPeriod := 'DPRC' + FormatFloat('00', i);
         arrValue[i] := FieldByName(sPeriod).AsFloat;
      end;

      //처리기간
      mon_f := StrToInt(Copy(FormatDateTime('YYYYMMDD', GC7380S.dtp_f.Date), 5, 2));
      mon_t := StrToInt(Copy(FormatDateTime('YYYYMMDD', GC7380S.dtp_t.Date), 5, 2));

      //기초상각비
      //현재 월까지 값 누적
      for i := 1 to mon_f - 1 do
      begin
         asum := asum + arrValue[i];
      end;

      // 처리기간월 값 누적
      for i := mon_f to mon_t do
      begin
         bsum := bsum + arrValue[i];
      end;

      FieldByName('ca_gichodprc').Value := asum + FieldByName('PRE_DPRC_SUM').Value;
      FieldByName('ca_currdprc').Value := bsum;

      FieldByName('ca_sum').Value := FieldByName('ca_gichodprc').Value + FieldByName('ca_currdprc').Value;
      FieldByName('ca_remain').Value := FieldByName('ACQ_PRC').Value - FieldByName('ca_sum').Value;
   end;
end;

procedure TGC7380S1.QRGroup1AfterPrint(Sender : TQRCustomBand;
   BandPrinted : Boolean);
begin
   QRGroup1.ForceNewPage := False;
end;

procedure TGC7380S1.QRGroup2AfterPrint(Sender : TQRCustomBand;
   BandPrinted : Boolean);
begin
   QRGroup1.ForceNewPage := True;
end;

procedure TGC7380S1.QRLabel20Print(sender : TObject; var Value : string);
begin
   Value := GC7380S.DBLCBox101.Text;
end;

end.
