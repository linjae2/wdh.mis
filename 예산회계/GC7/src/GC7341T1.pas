//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7340S1 - 고정자산관리월보출력)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================
unit GC7341T1;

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
   TGC7341S1 = class(TForm)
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
      QRGroup1 : TQRGroup;
      QRBand2 : TQRBand;
      QRLabel24 : TQRLabel;
      QRExpr10 : TQRExpr;
      QRExpr11 : TQRExpr;
      QRExpr12 : TQRExpr;
      QRExpr13 : TQRExpr;
      QRExpr14 : TQRExpr;
      QRExpr15 : TQRExpr;
      QRExpr16 : TQRExpr;
      QRExpr17 : TQRExpr;
      QRExpr18 : TQRExpr;
      QRDBText12 : TQRDBText;
      CDSet1 : TADOQuery;
      CDSet1ACCT_CD : TStringField;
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
      CDSet1HOSPI : TStringField;
      procedure QRLabel15Print(sender : TObject; var Value : string);
      procedure QRLabel17Print(sender : TObject; var Value : string);
      procedure QuickRep1BeforePrint(Sender : TCustomQuickRep;
         var PrintReport : Boolean);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7341S1 : TGC7341S1;

implementation

uses GC7341T;

{$R *.DFM}

procedure TGC7341S1.QRLabel15Print(sender : TObject; var Value : string);
begin
   Value := GC7341S.ed_year.Text + '년도 '
end;

procedure TGC7341S1.QRLabel17Print(sender : TObject; var Value : string);
begin
   if GC7341S.DBLCBoxCUFA.Text = '' then
      Value := '전  체'
   else
      Value := GC7341S.DBLCBoxCUFA.Text;
end;

procedure TGC7341S1.QuickRep1BeforePrint(Sender : TCustomQuickRep;
   var PrintReport : Boolean);
begin
   QRGroup1.Height := 0;
end;

end.
