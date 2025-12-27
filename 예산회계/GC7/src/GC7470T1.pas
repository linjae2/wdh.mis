//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7470S1 사업장별 월별 감가상각 합계출력)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC7470T1;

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
   ExtCtrls,
   QuickRpt,
   Qrctrls,
   ADODB;

type
   TGC7470S1 = class(TForm)
      QuickRep1 : TQuickRep;
      QRBand1 : TQRBand;
      QRBand2 : TQRBand;
      QRBand3 : TQRBand;
      QRBand4 : TQRBand;
      QRLabel1 : TQRLabel;
      QRShape2 : TQRShape;
      QRSysData1 : TQRSysData;
      QRSysData2 : TQRSysData;
      QRLabel14 : TQRLabel;
      QRLabel15 : TQRLabel;
      QRLabel2 : TQRLabel;
      QRLabel11 : TQRLabel;
      QRLabel12 : TQRLabel;
      QRLabel13 : TQRLabel;
      QRLabel3 : TQRLabel;
      QRLabel4 : TQRLabel;
      QRLabel5 : TQRLabel;
      QRLabel6 : TQRLabel;
      QRLabel7 : TQRLabel;
      QRLabel8 : TQRLabel;
      QRLabel9 : TQRLabel;
      QRLabel10 : TQRLabel;
      QRLabel16 : TQRLabel;
      QRLabel17 : TQRLabel;
      QRLabel18 : TQRLabel;
      QRLabel19 : TQRLabel;
      QRLabel20 : TQRLabel;
      QRLabel21 : TQRLabel;
      QRDBText1 : TQRDBText;
      QRDBText2 : TQRDBText;
      QRDBText3 : TQRDBText;
      QRDBText4 : TQRDBText;
      QRDBText5 : TQRDBText;
      QRDBText6 : TQRDBText;
      QRDBText7 : TQRDBText;
      QRDBText8 : TQRDBText;
      QRDBText9 : TQRDBText;
      QRDBText10 : TQRDBText;
      QRDBText11 : TQRDBText;
      QRDBText12 : TQRDBText;
      QRDBText13 : TQRDBText;
      QRDBText14 : TQRDBText;
      QRLabel22 : TQRLabel;
      QRLabel23 : TQRLabel;
      QRGroup1 : TQRGroup;
      QRBand5 : TQRBand;
      QRExpr1 : TQRExpr;
      QRExpr2 : TQRExpr;
      QRExpr3 : TQRExpr;
      QRExpr4 : TQRExpr;
      QRExpr5 : TQRExpr;
      QRExpr6 : TQRExpr;
      QRExpr7 : TQRExpr;
      QRExpr8 : TQRExpr;
      QRExpr9 : TQRExpr;
      QRExpr10 : TQRExpr;
      QRExpr11 : TQRExpr;
      QRExpr12 : TQRExpr;
      QRLabel24 : TQRLabel;
      QRBand6 : TQRBand;
      QRExpr13 : TQRExpr;
      QRExpr14 : TQRExpr;
      QRExpr15 : TQRExpr;
      QRExpr16 : TQRExpr;
      QRExpr17 : TQRExpr;
      QRExpr18 : TQRExpr;
      QRExpr19 : TQRExpr;
      QRExpr20 : TQRExpr;
      QRExpr21 : TQRExpr;
      QRExpr22 : TQRExpr;
      QRExpr23 : TQRExpr;
      QRExpr24 : TQRExpr;
      QRLabel25 : TQRLabel;
      QRDBText15 : TQRDBText;
      QRDBText16 : TQRDBText;
      QRLabel26 : TQRLabel;
      QRLabel27 : TQRLabel;
      QRLabel28 : TQRLabel;
      CDSET1 : TADOQuery;
      CDSET1ACCT_CD : TStringField;
      CDSET1ACCT_NM : TStringField;
      CDSET1HOSPI : TStringField;
      CDSET1CODANME : TStringField;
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
      CDSET1ca_acct : TStringField;
      CDSET1ca_sum : TFloatField;
      CDSET1ca_acct_cd : TStringField;
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure QRLabel11Print(sender : TObject; var Value : string);
      procedure QRLabel13Print(sender : TObject; var Value : string);
      procedure QRBand3BeforePrint(Sender : TQRCustomBand;
         var PrintBand : Boolean);
      procedure QRBand5AfterPrint(Sender : TQRCustomBand;
         BandPrinted : Boolean);
      procedure QuickRep1BeforePrint(Sender : TCustomQuickRep;
         var PrintReport : Boolean);
      procedure QRBand5BeforePrint(Sender : TQRCustomBand;
         var PrintBand : Boolean);
      procedure QRBand6BeforePrint(Sender : TQRCustomBand;
         var PrintBand : Boolean);
      procedure CDSET1CalcFields(DataSet : TDataSet);
   private
      sAcct_cd : string;
      Ssum, Lsum : Double;
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7470S1 : TGC7470S1;

implementation

uses GC7470T;

{$R *.DFM}

procedure TGC7470S1.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
   GC7470S1 := nil;
end;

procedure TGC7470S1.QRLabel11Print(sender : TObject; var Value : string);
begin
   Value := GC7470S.ed_year.Text + '년';
end;

procedure TGC7470S1.QRLabel13Print(sender : TObject; var Value : string);
begin
   Value := GC7470S.DBLCBoxCUFA.Text;
end;

procedure TGC7470S1.QRBand3BeforePrint(Sender : TQRCustomBand;
   var PrintBand : Boolean);
begin
   Ssum := Ssum + CDSet1.FieldByName('Ca_sum').Value;
   Lsum := Lsum + CDSet1.FieldByName('Ca_sum').Value;
end;

procedure TGC7470S1.QRBand5AfterPrint(Sender : TQRCustomBand;
   BandPrinted : Boolean);
begin
   Ssum := 0;
end;

procedure TGC7470S1.QuickRep1BeforePrint(Sender : TCustomQuickRep;
   var PrintReport : Boolean);
begin
   Ssum := 0;
   Lsum := 0;
end;

procedure TGC7470S1.QRBand5BeforePrint(Sender : TQRCustomBand;
   var PrintBand : Boolean);
begin
   QRLabel27.Caption := FormatFloat('#,##0', Ssum);
end;

procedure TGC7470S1.QRBand6BeforePrint(Sender : TQRCustomBand;
   var PrintBand : Boolean);
begin
   QRLabel28.Caption := FormatFloat('#,##0', Lsum);
end;

procedure TGC7470S1.CDSET1CalcFields(DataSet : TDataSet);
begin
   with DataSet do
   begin
      FieldByName('Ca_sum').Value := FieldByName('DPRC01').Value
         + FieldByName('DPRC02').Value
         + FieldByName('DPRC03').Value
         + FieldByName('DPRC04').Value
         + FieldByName('DPRC05').Value
         + FieldByName('DPRC06').Value
         + FieldByName('DPRC07').Value
         + FieldByName('DPRC08').Value
         + FieldByName('DPRC09').Value
         + FieldByName('DPRC10').Value
         + FieldByName('DPRC11').Value
         + FieldByName('DPRC12').Value;

      //    if (sAcct_cd <> FieldByName('ACCT_CD').Value) then begin

      //    if (RecNo = 1) or (sAcct_cd <> FieldByName('ACCT_CD').Value) then begin
      sAcct_cd := FieldByName('acct_cd').AsString;
      FieldByName('Ca_acct').Value := FieldByName('ACCT_NM').Value;
      FieldByName('Ca_acct_cd').Value := FieldByName('ACCT_CD').Value;
      //    end;
   end;

end;

end.
