//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7410S4 - 고정자산재물조사명세)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC7410T4;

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
   ADODB,
   StdCtrls,
   GIFImage, jpeg;

type
   TGC7410S4 = class(TForm)
      QuickRep1 : TQuickRep;
      QRBand1 : TQRBand;
      QRLabel2 : TQRLabel;
      QRSysData1 : TQRSysData;
      QRSysData2 : TQRSysData;
      QRLabel1 : TQRLabel;
      QRLabel24 : TQRLabel;
      QRLabel25 : TQRLabel;
      QRLabel26 : TQRLabel;
      QRLabel29 : TQRLabel;
      QRDBText2 : TQRDBText;
      QRDBText12 : TQRDBText;
      QRBand2 : TQRBand;
      QRLabel4 : TQRLabel;
      QRLabel5 : TQRLabel;
      QRLabel6 : TQRLabel;
      QRLabel7 : TQRLabel;
      QRLabel8 : TQRLabel;
      QRLabel12 : TQRLabel;
      QRLabel13 : TQRLabel;
      QRLabel14 : TQRLabel;
      QRBand3 : TQRBand;
      QRDBText3 : TQRDBText;
      QRDBText4 : TQRDBText;
      QRDBText5 : TQRDBText;
      QRDBText6 : TQRDBText;
      QRDBText7 : TQRDBText;
      QRDBText10 : TQRDBText;
      QRDBText11 : TQRDBText;
      QRBand6 : TQRBand;
      QRLabel18 : TQRLabel;
      QRLabel19 : TQRLabel;
      QRLabel22 : TQRLabel;
      QRExpr1 : TQRExpr;
      QRExpr3 : TQRExpr;
      QRBand5 : TQRBand;
      QRLabel20 : TQRLabel;
      QRLabel21 : TQRLabel;
      QRLabel23 : TQRLabel;
      QRExpr2 : TQRExpr;
      QRExpr4 : TQRExpr;
      QRBand7 : TQRBand;
      QRLabel59 : TQRLabel;
      QRLabel64 : TQRLabel;
      QRExpr5 : TQRExpr;
      QRLabel65 : TQRLabel;
      QRExpr6 : TQRExpr;
      QRBand4 : TQRBand;
      QRLabel3 : TQRLabel;
      QRLabel60 : TQRLabel;
      QRDBText15 : TQRDBText;
      QRLabel9 : TQRLabel;
      QRLabel10 : TQRLabel;
      QRLabel27 : TQRLabel;
      QRLabel28 : TQRLabel;
      QRLabel63 : TQRLabel;
      QRShape3 : TQRShape;
      QRShape4 : TQRShape;
      QRShape6 : TQRShape;
      QRShape7 : TQRShape;
      QRShape8 : TQRShape;
      QRShape20 : TQRShape;
      QRShape21 : TQRShape;
      QRShape22 : TQRShape;
      QRShape23 : TQRShape;
      QRShape24 : TQRShape;
      QRShape25 : TQRShape;
      QRShape26 : TQRShape;
      QRShape27 : TQRShape;
      QRShape28 : TQRShape;
      QRLabel15 : TQRLabel;
      QRLabel16 : TQRLabel;
      QRLabel17 : TQRLabel;
      QRLabel30 : TQRLabel;
      QRLabel31 : TQRLabel;
      QRLabel32 : TQRLabel;
      QRLabel33 : TQRLabel;
      QRLabel34 : TQRLabel;
      QRLabel35 : TQRLabel;
      QRLabel36 : TQRLabel;
      QRDBText8 : TQRDBText;
      QRDBText9 : TQRDBText;
      QRGroup3 : TQRGroup;
      QRBand8 : TQRBand;
      QRLabel37 : TQRLabel;
      QRLabel38 : TQRLabel;
      QRLabel39 : TQRLabel;
      QRExpr7 : TQRExpr;
      QRExpr8 : TQRExpr;
      QRDBText13 : TQRDBText;
      QRDBText16 : TQRDBText;
      QRLabel40 : TQRLabel;
      CDSet1 : TADOQuery;
      CDSet1MGTNO : TStringField;
      CDSet1ACCT_CD : TStringField;
      CDSet1ACCT_NM : TStringField;
      CDSet1ASSET_SENTA_DEPT : TStringField;
      CDSet1ASSET_OPER_DEPT : TStringField;
      CDSet1ASSET_USE_DEPT : TStringField;
      CDSet1SERIALNO : TStringField;
      CDSet1POS_CD : TStringField;
      CDSet1MODEL_NM : TStringField;
      CDSet1SZ : TStringField;
      CDSet1ACQ_DTE : TStringField;
      CDSet1ACQ_PRC : TFloatField;
      CDSet1lu_senta : TStringField;
      CDSet1lu_dept_cd : TStringField;
      CDSet1lu_use_dept : TStringField;
      QRShape1 : TQRShape;
      QRShape2 : TQRShape;
      QRShape5 : TQRShape;
      QRShape9 : TQRShape;
      QRShape10 : TQRShape;
      QRShape11 : TQRShape;
      QRShape12 : TQRShape;
      QRShape13 : TQRShape;
      QRShape14 : TQRShape;
      QRShape15 : TQRShape;
      QRShape16 : TQRShape;
      QRShape17 : TQRShape;
      QRShape18 : TQRShape;
      QRShape19 : TQRShape;
      Label1 : TLabel;
      Label2 : TLabel;
    CDSet1POS: TStringField;
    QRDBText17: TQRDBText;
    QRImage1: TQRImage;
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7410S4 : TGC7410S4;

implementation
uses GC7DMT;

{$R *.DFM}

procedure TGC7410S4.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
   GC7410S4 := nil;
end;

end.
