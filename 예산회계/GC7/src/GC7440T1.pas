//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7440S1 - 월말 감가상각비 계정별 합계출력)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC7440T1;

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
   TGC7440S1 = class(TForm)
      QuickRep1 : TQuickRep;
      QRBand2 : TQRBand;
      QRLabel4 : TQRLabel;
      QRLabel5 : TQRLabel;
      QRLabel6 : TQRLabel;
      QRLabel7 : TQRLabel;
      QRLabel8 : TQRLabel;
      QRLabel9 : TQRLabel;
      QRLabel3 : TQRLabel;
      QRBand3 : TQRBand;
      QRDBText3 : TQRDBText;
      QRDBText4 : TQRDBText;
      QRDBText5 : TQRDBText;
      QRDBText6 : TQRDBText;
      QRDBText7 : TQRDBText;
      QRDBText1 : TQRDBText;
      QRDBText2 : TQRDBText;
      QRBand4 : TQRBand;
      QRBand1 : TQRBand;
      QRLabel1 : TQRLabel;
      QRSysData1 : TQRSysData;
      QRSysData2 : TQRSysData;
      QRLabel2 : TQRLabel;
      QRLabel11 : TQRLabel;
      QRLabel12 : TQRLabel;
      QRLabel13 : TQRLabel;
      QRShape2 : TQRShape;
      QRLabel14 : TQRLabel;
      QRLabel15 : TQRLabel;
      QRBand5 : TQRBand;
      QRLabel16 : TQRLabel;
      QRExpr1 : TQRExpr;
      QRDBText8 : TQRDBText;
      QRExpr2 : TQRExpr;
      QRExpr3 : TQRExpr;
      QRExpr4 : TQRExpr;
      QRExpr5 : TQRExpr;
      QRExpr6 : TQRExpr;
      QRLabel17 : TQRLabel;
      QRLabel18 : TQRLabel;
      QRLabel10 : TQRLabel;
      CDset1 : TADOQuery;
      CDset1ca_currdprc : TFloatField;
      CDset1ca_sum : TFloatField;
      CDset1ca_remain : TFloatField;
      CDset1MGTNO : TIntegerField;
      CDset1ACQ_PRC : TFloatField;
      CDset1ACCT_CD : TStringField;
      CDset1ACCT_NM : TStringField;
      CDset1PRE_DPRC_SUM : TFloatField;
      CDset1DPRC01 : TFloatField;
      CDset1DPRC02 : TFloatField;
      CDset1DPRC03 : TFloatField;
      CDset1DPRC04 : TFloatField;
      CDset1DPRC05 : TFloatField;
      CDset1DPRC06 : TFloatField;
      CDset1DPRC07 : TFloatField;
      CDset1DPRC08 : TFloatField;
      CDset1DPRC09 : TFloatField;
      CDset1DPRC10 : TFloatField;
      CDset1DPRC11 : TFloatField;
      CDset1DPRC12 : TFloatField;
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure CDSET1CalcFields(DataSet : TDataSet);
      procedure QRLabel13Print(sender : TObject; var Value : string);
      procedure QRLabel11Print(sender : TObject; var Value : string);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7440S1 : TGC7440S1;

implementation

uses GC7440T,
   GC7DMT;

{$R *.DFM}

procedure TGC7440S1.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
end;

procedure TGC7440S1.CDSET1CalcFields(DataSet : TDataSet);
var
   i, a : integer;
   acqprc, bsum : double;
   arrValue : array[1..12] of Double;
   sPeriod : string;
begin
   with DataSet do
   begin
      a := StrToInt(GC7440S.ed_mon.Text);
      acqprc := FieldByName('ACQ_PRC').AsFloat;
      bsum := FieldByName('PRE_DPRC_SUM').AsFloat;

      //월별 값 할당
      for i := 1 to 12 do
      begin
         sPeriod := 'DPRC' + FormatFloat('00', i);
         arrValue[i] := FieldByName(sPeriod).AsFloat;
      end;

      //현재 월까지 값 누적
      for i := 1 to a - 1 do
      begin
         bsum := bsum + arrValue[i];
      end;

      case a of
         1 : QRDBText7.DataField := 'DPRC01';
         2 : QRDBText7.DataField := 'DPRC02';
         3 : QRDBText7.DataField := 'DPRC03';
         4 : QRDBText7.DataField := 'DPRC04';
         5 : QRDBText7.DataField := 'DPRC05';
         6 : QRDBText7.DataField := 'DPRC06';
         7 : QRDBText7.DataField := 'DPRC07';
         8 : QRDBText7.DataField := 'DPRC08';
         9 : QRDBText7.DataField := 'DPRC09';
         10 : QRDBText7.DataField := 'DPRC10';
         11 : QRDBText7.DataField := 'DPRC11';
         12 : QRDBText7.DataField := 'DPRC12';
      end;

      FieldByName('ca_currdprc').Value := bsum;
      FieldByName('ca_sum').Value := bsum + FieldByName('DPRC' + FormatFloat('00', a)).AsFloat;

      FieldByName('ca_remain').Value := FieldByName('ACQ_PRC').Value - FieldByName('ca_sum').value;
   end;
end;

procedure TGC7440S1.QRLabel13Print(sender : TObject; var Value : string);
begin
   if GC7440S.DBLCBoxCUFA.Text = '' then
      Value := '전  체'
   else
      Value := GC7440S.DBLCBoxCUFA.Text;
end;

procedure TGC7440S1.QRLabel11Print(sender : TObject; var Value : string);
begin
   Value := GC7440S.ed_year.Text + '년 ' + GC7440S.ed_mon.Text + '월';
end;

end.
