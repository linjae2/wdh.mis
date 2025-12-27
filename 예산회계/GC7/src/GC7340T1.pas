//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7340S1 - 고정자산관리월보출력)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================
unit GC7340T1;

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
   TGC7340S1 = class(TForm)
      QuickRep1 : TQuickRep;
      ColumnHeaderBand1 : TQRBand;
      TitleBand1 : TQRBand;
      DetailBand1 : TQRBand;
      QRLabel1 : TQRLabel;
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
      SummaryBand1 : TQRBand;
      QRShape3 : TQRShape;
      QRLabel2 : TQRLabel;
      QRLabel3 : TQRLabel;
      QRLabel4 : TQRLabel;
      QRLabel5 : TQRLabel;
      QRLabel6 : TQRLabel;
      QRLabel7 : TQRLabel;
      QRLabel8 : TQRLabel;
      QRLabel9 : TQRLabel;
      QRLabel10 : TQRLabel;
      QRLabel11 : TQRLabel;
      QRLabel12 : TQRLabel;
      QRLabel13 : TQRLabel;
      QRShape5 : TQRShape;
      QRLabel14 : TQRLabel;
      QRLabel15 : TQRLabel;
      QRLabel16 : TQRLabel;
      QRLabel17 : TQRLabel;
      QRLabel18 : TQRLabel;
      QRLabel19 : TQRLabel;
      QRSysData1 : TQRSysData;
      QRSysData2 : TQRSysData;
      QRLabel20 : TQRLabel;
      QRExpr1 : TQRExpr;
      QRExpr2 : TQRExpr;
      QRExpr3 : TQRExpr;
      QRExpr4 : TQRExpr;
      QRExpr5 : TQRExpr;
      QRExpr6 : TQRExpr;
      QRExpr7 : TQRExpr;
      QRExpr8 : TQRExpr;
      QRExpr9 : TQRExpr;
      QRBand1 : TQRBand;
      QRLabel21 : TQRLabel;
      QRLabel22 : TQRLabel;
      QRLabel23 : TQRLabel;
      QRDBText11 : TQRDBText;
      CDSet1 : TADOQuery;
      CDSet1ACCT_CD : TStringField;
      CDSet1HOSPI : TStringField;
      CDSet1HOSPI_NM : TStringField;
      CDSet1PRE_CNT : TIntegerField;
      CDSet1PRE_MONY : TBCDField;
      CDSet1ACQ_CNT : TIntegerField;
      CDSet1ACQ_MONY : TBCDField;
      CDSet1DEAL_CNT : TIntegerField;
      CDSet1DEAL_MONY : TBCDField;
      CDSet1MONY : TBCDField;
      CDSet1PRE_DPRC : TBCDField;
      CDSet1M_DPRC : TBCDField;
      CDSet1RED_DPRC : TBCDField;
      CDSet1DPRC : TBCDField;
      CDSet1CAREMAINDER : TBCDField;
      QRShape1 : TQRShape;
      QRShape2 : TQRShape;
      QRShape4 : TQRShape;
      procedure QRLabel15Print(sender : TObject; var Value : string);
      procedure QRLabel17Print(sender : TObject; var Value : string);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7340S1 : TGC7340S1;

implementation

uses GC7340T;

{$R *.DFM}

procedure TGC7340S1.QRLabel15Print(sender : TObject; var Value : string);
var
  liMon: Integer;
begin
  liMon := StrToInt(GC7340S.ed_mon.Text);
  if (liMon in [1..12]) then
    Value := GC7340S.ed_year.Text + '년 ' + GC7340S.ed_mon.Text + '월' else
    Value := GC7340S.ed_year.Text + '년 ';
end;

procedure TGC7340S1.QRLabel17Print(sender : TObject; var Value : string);
begin
   if GC7340S.DBLCBoxCUFA.Text = '' then
      Value := '전  체'
   else
      Value := GC7340S.DBLCBoxCUFA.Text;
end;

end.
