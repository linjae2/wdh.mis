//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7430S1- 자산분류별 고정자산명세출력)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC7430T1;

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
   TGC7430S1 = class(TForm)
      QuickRep1 : TQuickRep;
      QRBand3 : TQRBand;
      QRDBText3 : TQRDBText;
      QRDBText4 : TQRDBText;
      QRDBText5 : TQRDBText;
      QRDBText6 : TQRDBText;
      QRDBText7 : TQRDBText;
      QRDBText8 : TQRDBText;
      QRDBText9 : TQRDBText;
      QRDBText10 : TQRDBText;
      QRDBText11 : TQRDBText;
      QRBand4 : TQRBand;
      QRLabel12 : TQRLabel;
      QRGroupFooter1 : TQRBand;
      QRLabel20 : TQRLabel;
      QRLabel21 : TQRLabel;
      QRLabel23 : TQRLabel;
      QRExpr2 : TQRExpr;
      QRExpr4 : TQRExpr;
      QRGroupFooter2 : TQRBand;
      qrlblQroupF : TQRLabel;
      QRLabel19 : TQRLabel;
      QRLabel22 : TQRLabel;
      QRExpr1 : TQRExpr;
      QRExpr3 : TQRExpr;
      QRGroup1 : TQRGroup;
      QRGroup2 : TQRGroup;
      qrlblQueryH : TQRLabel;
      qrdbQroup2 : TQRDBText;
      CDSET1 : TADOQuery;
      CDSET1MGTNO : TStringField;
      CDSET1SEQNO : TIntegerField;
      CDSET1ASSET_FRCT_CD : TStringField;
      CDSET1ASSET_FRCT_NM : TStringField;
      CDSET1ASSET_OPER_DEPT : TStringField;
      CDSET1ASSET_USE_DEPT : TStringField;
      CDSET1ENDUYR : TIntegerField;
      CDSET1ACCT_CD : TStringField;
      CDSET1MODEL_NM : TStringField;
      CDSET1SZ : TStringField;
      CDSET1ACQ_DTE : TStringField;
      CDSET1ACQ_PRC : TBCDField;
      CDSET1VENDOR_CD : TStringField;
      CDSET1ASSET_ACQ_CD : TStringField;
      QRGroup1_child : TQRChildBand;
      QRSysData1 : TQRSysData;
      QRSysData2 : TQRSysData;
      QRLabel13 : TQRLabel;
      QRLabel14 : TQRLabel;
      QRLabel11 : TQRLabel;
      QRDBText1 : TQRDBText;
      QRLabel1 : TQRLabel;
      QRLabel4 : TQRLabel;
      QRLabel5 : TQRLabel;
      QRLabel6 : TQRLabel;
      QRLabel7 : TQRLabel;
      QRLabel8 : TQRLabel;
      QRLabel9 : TQRLabel;
      QRLabel10 : TQRLabel;
      QRLabel2 : TQRLabel;
      QRLabel3 : TQRLabel;
      qrlblOperDept : TQRLabel;
      qrdbOperDept : TQRDBText;
      CDSET1ACQ_YR : TStringField;
      QRDBText2 : TQRDBText;
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure QRGroup1AfterPrint(Sender : TQRCustomBand;
         BandPrinted : Boolean);
      procedure qrlblQroupFPrint(sender : TObject; var Value : string);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7430S1 : TGC7430S1;

implementation
uses GC7DMT;
{$R *.DFM}

procedure TGC7430S1.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree
end;

procedure TGC7430S1.QRGroup1AfterPrint(Sender : TQRCustomBand;
   BandPrinted : Boolean);
begin
   QRGroupFooter1.ForceNewPage := (CDSet1.RecordCount <> QuickRep1.RecordCount);
end;

procedure TGC7430S1.qrlblQroupFPrint(sender : TObject; var Value : string);
begin
   Value := qrdbQroup2.DataSet.fieldByName(qrdbQroup2.DataField).AsString + ' ' + qrlblQueryH.Caption; //부서인지 년도인지
end;

end.
