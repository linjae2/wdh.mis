//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7380S12 - 책임회계단위별 감가상각명세)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC7380T12;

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
   TGC7380S12 = class(TForm)
      QuickRep1 : TQuickRep;
      ColumnHeaderBand1 : TQRBand;
      QRLabel5 : TQRLabel;
      QRLabel6 : TQRLabel;
      QRLabel7 : TQRLabel;
      QRLabel8 : TQRLabel;
      QRLabel9 : TQRLabel;
      QRLabel10 : TQRLabel;
      QRLabel21 : TQRLabel;
      DetailBand1 : TQRBand;
      QRDBText2 : TQRDBText;
      QRDBText3 : TQRDBText;
      QRDBText4 : TQRDBText;
      QRDBText5 : TQRDBText;
      QRDBText6 : TQRDBText;
      QRDBText7 : TQRDBText;
      QRDBText8 : TQRDBText;
      QRDBText9 : TQRDBText;
      QRDBText11 : TQRDBText;
      TitleBand1 : TQRBand;
      QRShape2 : TQRShape;
      QRLabel1 : TQRLabel;
      QRLabel2 : TQRLabel;
      QRLabel11 : TQRLabel;
      QRLabel17 : TQRLabel;
      QRLabel18 : TQRLabel;
      QRSysData1 : TQRSysData;
      QRLabel19 : TQRLabel;
      QRSysData2 : TQRSysData;
      QRLabel12 : TQRLabel;
      QRDBText12 : TQRDBText;
      QRLabel20 : TQRLabel;
      QRLabel23 : TQRLabel;
      QRGroup1 : TQRGroup;
      QRBand1 : TQRBand;
      QRLabel15 : TQRLabel;
      QRExpr2 : TQRExpr;
      QRExpr5 : TQRExpr;
      QRExpr8 : TQRExpr;
      QRExpr11 : TQRExpr;
      QRExpr14 : TQRExpr;
      QRExpr17 : TQRExpr;
      QRBand3 : TQRBand;
      QRLabel16 : TQRLabel;
      QRExpr3 : TQRExpr;
      QRExpr6 : TQRExpr;
      QRExpr9 : TQRExpr;
      QRExpr12 : TQRExpr;
      QRExpr15 : TQRExpr;
      QRExpr18 : TQRExpr;
      QRBand4 : TQRBand;
      QRLabel22 : TQRLabel;
      QRLabel3 : TQRLabel;
      QRLabel14 : TQRLabel;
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
      CDSet1CODANME : TStringField;
      CDSet1ACCT_NM : TStringField;
      procedure QRLabel23Print(sender : TObject; var Value : string);
      procedure QRLabel11Print(sender : TObject; var Value : string);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure CDSet1CalcFields(DataSet : TDataSet);
      procedure QRLabel14Print(sender : TObject; var Value : string);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7380S12 : TGC7380S12;

implementation

uses GC7380T,
   GC7DMT;

{$R *.DFM}

procedure TGC7380S12.QRLabel23Print(sender : TObject; var Value : string);
begin
   if GC7380S.DBLCBoxCUFA.Text = '' then
      Value := '전체'
   else
      Value := GC7380S.DBLCBoxCUFA.Text;
end;

procedure TGC7380S12.QRLabel11Print(sender : TObject; var Value : string);
begin
   Value := Copy(DateToStr(GC7380S.dtp_f.Date), 1, 7) + ' ~ ' + Copy(DateToStr(GC7380S.dtp_t.Date), 1, 7);
end;

procedure TGC7380S12.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
   GC7380S12 := nil;
end;

procedure TGC7380S12.CDSet1CalcFields(DataSet : TDataSet);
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
      bsum := 0;                                  //FieldByName('PRE_DPRC_SUM').AsFloat;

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

procedure TGC7380S12.QRLabel14Print(sender : TObject; var Value : string);
begin
   if GC7380S.ed_acq_yr.Text = '' then
      Value := ''
   else
      Value := '취득년도 : ' + GC7380S.ed_acq_yr.Text;
end;

end.
