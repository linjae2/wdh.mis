//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7480S1- 고정자산집계출력(A4))
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC7480T1;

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
   TGC7480S1 = class(TForm)
      CDSet1 : TADOQuery;
      CDSet1ACCT_CD : TStringField;
      CDSet1ACQ_DTE : TStringField;
      CDSet1MODEL_NM : TStringField;
      CDSet1SZ : TStringField;
      CDSet1UNT : TStringField;
      CDSet1CNT : TIntegerField;
      CDSet1ACQ_PRC : TFloatField;
      QuickRep1 : TQuickRep;
      ColumnHeaderBand1 : TQRBand;
      QRLabel6 : TQRLabel;
      QRLabel8 : TQRLabel;
      QRLabel10 : TQRLabel;
      QRLabel11 : TQRLabel;
      QRLabel7 : TQRLabel;
      QRLabel2 : TQRLabel;
      DetailBand1 : TQRBand;
      QRDBText1 : TQRDBText;
      QRDBText2 : TQRDBText;
      QRDBText4 : TQRDBText;
      QRDBText5 : TQRDBText;
      QRDBText6 : TQRDBText;
      QRDBText7 : TQRDBText;
      TBand1 : TQRBand;
      QRShape2 : TQRShape;
      QRLabel1 : TQRLabel;
      QRSysData1 : TQRSysData;
      QRLabel34 : TQRLabel;
      QRLabel35 : TQRLabel;
      QRSysData2 : TQRSysData;
      QRDBText3 : TQRDBText;
      QRLabel4 : TQRLabel;
      QRGroup1 : TQRGroup;
      QRGroup2 : TQRGroup;
      QRBand1 : TQRBand;
      QRLabel27 : TQRLabel;
      QRExpr2 : TQRExpr;
      QRLabel32 : TQRLabel;
      QRExpr5 : TQRExpr;
      QRLabel3 : TQRLabel;
      QRBand3 : TQRBand;
      QRLabel30 : TQRLabel;
      QRExpr3 : TQRExpr;
      QRExpr6 : TQRExpr;
      QRLabel29 : TQRLabel;
      QRLabel33 : TQRLabel;
      QRBand4 : TQRBand;
      CDSet1lu_acct_nm : TStringField;
      QRDBText9 : TQRDBText;
      QRDBText8 : TQRDBText;
      QRDBText10 : TQRDBText;
      procedure QRBand1AfterPrint(Sender : TQRCustomBand;
         BandPrinted : Boolean);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure QuickRep1BeforePrint(Sender : TCustomQuickRep;
         var PrintReport : Boolean);
      procedure QRGroup2AfterPrint(Sender : TQRCustomBand;
         BandPrinted : Boolean);
      procedure QRGroup2BeforePrint(Sender : TQRCustomBand;
         var PrintBand : Boolean);
      procedure DetailBand1BeforePrint(Sender : TQRCustomBand;
         var PrintBand : Boolean);
   private
      sMgtno : string;
      s_acct_cd : string;
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7480S1 : TGC7480S1;

implementation

uses GC7480T,
   GCCMNDMT;

{$R *.DFM}

procedure TGC7480S1.QRBand1AfterPrint(Sender : TQRCustomBand;
   BandPrinted : Boolean);
begin
   QRExpr2.Reset;
end;

procedure TGC7480S1.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := caFree;
end;

procedure TGC7480S1.QuickRep1BeforePrint(Sender : TCustomQuickRep;
   var PrintReport : Boolean);
begin
   QRGroup2.ForceNewPage := False;
end;

procedure TGC7480S1.QRGroup2AfterPrint(Sender : TQRCustomBand;
   BandPrinted : Boolean);
begin
   QRGroup2.ForceNewPage := True;
end;

procedure TGC7480S1.QRGroup2BeforePrint(Sender : TQRCustomBand;
   var PrintBand : Boolean);
begin
   if CDSet1.FieldByName('acct_cd').AsString <> s_acct_cd then
      QRGroup2.ForceNewPage := False;

   s_acct_cd := CDSet1.FieldByName('acct_cd').AsString;
end;

procedure TGC7480S1.DetailBand1BeforePrint(Sender : TQRCustomBand;
   var PrintBand : Boolean);
begin
   if CDSet1.FieldByName('ACQ_DTE').AsString = '' then
      CDSet1.FieldByName('ACQ_DTE').EditMask := ''
   else
      CDSet1.FieldByName('ACQ_DTE').EditMask := '9999-99-99;0;_';

end;

end.
