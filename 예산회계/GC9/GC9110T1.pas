//==============================================================================
// 시스템  명 : 일반관리-원가관리 (GC9110S1- 월별 고정자산 감가상각액)
// 작  성  일 : 2006.02.07
// 작  성  자 : 김준열
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC9110T1;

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
   TGC9110S1 = class(TForm)
      QuickRep1: TQuickRep;
      QRBand1: TQRBand;
      QRLabel1: TQRLabel;
      QRSysData1: TQRSysData;
      QRSysData2: TQRSysData;
      QRBand2: TQRBand;
      QRLabel4: TQRLabel;
      QRLabel5: TQRLabel;
      QRBand3: TQRBand;
      QRBand4: TQRBand;
      QRBand5: TQRBand;
      QRLabel21: TQRLabel;
      QRLabel23: TQRLabel;
      QRExpr2: TQRExpr;
      QRBand6: TQRBand;
      QRLabel22: TQRLabel;
      QRExpr1: TQRExpr;
      QRGroup1: TQRGroup;
      QRGroup2: TQRGroup;
      QRLabel17: TQRLabel;
      QRDBText2: TQRDBText;
      QRDBText3: TQRDBText;
      QRDBText5: TQRDBText;
      QRShape2: TQRShape;
      QRLabel14: TQRLabel;
      QRLabel15: TQRLabel;
      QRLabel16: TQRLabel;
      QRLabel11: TQRLabel;
      QRDBText1: TQRDBText;
      CDSET2: TADOQuery;
      CDSET2DEPT_NM: TStringField;
      CDSET2ACCT_CD: TStringField;
      CDSET2USER_DEPT_NM: TStringField;
      CDSET2DPRC: TFloatField;
    QRDBText6: TQRDBText;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure QRGroup1AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure QRGroup2AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC9110S1: TGC9110S1;

implementation
uses GC7DMT;
{$R *.DFM}

procedure TGC9110S1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := CaFree
end;

procedure TGC9110S1.QRGroup1AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   QRGroup1.ForceNewPage := False;
end;

procedure TGC9110S1.QRGroup2AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   QRGroup1.ForceNewPage := True;
end;

end.
