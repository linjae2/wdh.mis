//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7120S1- 이동보고서출력(관리부서용))
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC7120T1;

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
   ExtCtrls,
   QuickRpt,
   Qrctrls,
   Db,
   ADODB;

type
   TGC7120S1 = class(TForm)
      QuickRep1 : TQuickRep;
      QRBand1 : TQRBand;
      QRLabel2 : TQRLabel;
      QRLabel12 : TQRLabel;
      QRLabel13 : TQRLabel;
      QRLabel14 : TQRLabel;
      QRLabel17 : TQRLabel;
      QRLabel16 : TQRLabel;
      QRLabel15 : TQRLabel;
      QRBand2 : TQRBand;
      QRDBText1 : TQRDBText;
      QRDBText2 : TQRDBText;
      QRDBText3 : TQRDBText;
      QRGroup1 : TQRGroup;
      QRBand3 : TQRBand;
      PG2_F : TQRBand;
      QRShape2 : TQRShape;
      QRLabel1 : TQRLabel;
      PG2 : TQRBand;
      QRShape13 : TQRShape;
      QRShape14 : TQRShape;
      QRShape15 : TQRShape;
      QRShape16 : TQRShape;
      QRShape17 : TQRShape;
      QRShape18 : TQRShape;
      QRLabel19 : TQRLabel;
      QRShape19 : TQRShape;
      QRShape20 : TQRShape;
      QRShape21 : TQRShape;
      QRShape22 : TQRShape;
      QRShape23 : TQRShape;
      QRLabel24 : TQRLabel;
      QRLabel25 : TQRLabel;
      QRLabel26 : TQRLabel;
      QRLabel27 : TQRLabel;
      QRLabel28 : TQRLabel;
      QRLabel29 : TQRLabel;
      QRLabel32 : TQRLabel;
      QRLabel33 : TQRLabel;
      QRLabel34 : TQRLabel;
      QRLabel35 : TQRLabel;
      QRLabel36 : TQRLabel;
      QRLabel37 : TQRLabel;
      QRLabel38 : TQRLabel;
      QRLabel39 : TQRLabel;
      QRShape24 : TQRShape;
      QRLabel40 : TQRLabel;
      QRDBText7 : TQRDBText;
      QRLabel41 : TQRLabel;
      QRLabel42 : TQRLabel;
      QRLabel43 : TQRLabel;
      QRDBText8 : TQRDBText;
      QRDBText4 : TQRDBText;
      QRLabel3 : TQRLabel;
      CDSET1 : TADOQuery;
      CDSET1MGTNO : TStringField;
      CDSET1SEQNO : TIntegerField;
      CDSET1MODEL_NM : TStringField;
      CDSET1SZ : TStringField;
      CDSET1OLD_COST_UNT : TStringField;
      CDSET1NEW_COST_UNT : TStringField;
      CDSET1DEPT_NM : TStringField;
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure PG2AfterPrint(Sender : TQRCustomBand; BandPrinted : Boolean);
      procedure QRGroup1AfterPrint(Sender : TQRCustomBand;
         BandPrinted : Boolean);
      procedure QRGroup1BeforePrint(Sender : TQRCustomBand;
         var PrintBand : Boolean);
      procedure PG2_FAfterPrint(Sender : TQRCustomBand; BandPrinted : Boolean);
      procedure QRLabel3Print(sender : TObject; var Value : string);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7120S1 : TGC7120S1;

implementation

uses GC7120TR,
   GC7DMT;

{$R *.DFM}

procedure TGC7120S1.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
   GC7120S1 := nil;
end;

procedure TGC7120S1.PG2AfterPrint(Sender : TQRCustomBand;
   BandPrinted : Boolean);
begin
   PG2.Enabled := False;
end;

procedure TGC7120S1.QRGroup1AfterPrint(Sender : TQRCustomBand;
   BandPrinted : Boolean);
begin
   pg2_f.Enabled := True;
end;

procedure TGC7120S1.QRGroup1BeforePrint(Sender : TQRCustomBand;
   var PrintBand : Boolean);
begin
   PG2.Enabled := True;
end;

procedure TGC7120S1.PG2_FAfterPrint(Sender : TQRCustomBand;
   BandPrinted : Boolean);
begin
   pg2_f.Enabled := False;
end;

procedure TGC7120S1.QRLabel3Print(sender : TObject; var Value : string);
begin
   if GC7120SR.rg1.Itemindex = 0 then
      Value := datetostr(GC7120SR.dtp1.Date)
   else
      Value := datetostr(GC7120SR.dtp2.Date);
end;

end.
