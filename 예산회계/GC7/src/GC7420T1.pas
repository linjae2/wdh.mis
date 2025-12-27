//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7420S1- 부서별고정자산명세출력)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC7420T1;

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
   TGC7420S1 = class(TForm)
      QuickRep1 : TQuickRep;
      QRBand1 : TQRBand;
      QRLabel1 : TQRLabel;
      QRSysData1 : TQRSysData;
      QRSysData2 : TQRSysData;
      QRBand2 : TQRBand;
      QRLabel4 : TQRLabel;
      QRLabel5 : TQRLabel;
      QRLabel6 : TQRLabel;
      QRLabel7 : TQRLabel;
      QRLabel8 : TQRLabel;
      QRLabel9 : TQRLabel;
      QRLabel12 : TQRLabel;
      QRBand3 : TQRBand;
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
      QRLabel13 : TQRLabel;
      QRDBText3 : TQRDBText;
      QRDBText4 : TQRDBText;
      QRDBText5 : TQRDBText;
      QRDBText6 : TQRDBText;
      QRDBText7 : TQRDBText;
      QRDBText8 : TQRDBText;
      QRDBText9 : TQRDBText;
      QRDBText10 : TQRDBText;
      QRDBText11 : TQRDBText;
      QRShape2 : TQRShape;
      QRLabel14 : TQRLabel;
      QRLabel15 : TQRLabel;
      QRLabel16 : TQRLabel;
      QRLabel11 : TQRLabel;
      QRDBText1 : TQRDBText;
      QRDBText12 : TQRDBText;
      CDSET1 : TADOQuery;
      CDSET1MGTNO : TStringField;
      CDSET1SEQNO : TIntegerField;
      CDSET1ASSET_FRCT_CD : TStringField;
      CDSET1ASSET_OPER_DEPT : TStringField;
      CDSET1ASSET_USE_DEPT : TStringField;
      CDSET1ENDUYR : TIntegerField;
      CDSET1ACCT_CD : TStringField;
      CDSET1MODEL_NM : TStringField;
      CDSET1SZ : TStringField;
      CDSET1UNT : TStringField;
      CDSET1ACQ_DTE : TStringField;
      CDSET1ACQ_PRC : TFloatField;
      CDSET1POS : TStringField;
      CDSET1ASSET_ACQ_CD : TStringField;
      CDSET1OPER_DEPT_NM : TStringField;
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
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
   GC7420S1 : TGC7420S1;

implementation
uses GC7DMT;
{$R *.DFM}

procedure TGC7420S1.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree
end;

procedure TGC7420S1.QRGroup1AfterPrint(Sender : TQRCustomBand;
   BandPrinted : Boolean);
begin
   QRGroup1.ForceNewPage := False;
end;

procedure TGC7420S1.QRGroup2AfterPrint(Sender : TQRCustomBand;
   BandPrinted : Boolean);
begin
   QRGroup1.ForceNewPage := True;
end;

end.
