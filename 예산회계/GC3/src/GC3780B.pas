unit GC3780B;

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
   TGC3780R = class(TForm)
      QuickRep1: TQuickRep;
      PageHeaderBand1: TQRBand;
      SummaryBand1: TQRBand;
      QRBand1: TQRBand;
      PageFooterBand1: TQRBand;
      QRGroup1: TQRGroup;
      qrlabel: TQRLabel;
      QRLabel21: TQRLabel;
      QRLabel8: TQRLabel;
      QRSysData2: TQRSysData;
      QRSysData1: TQRSysData;
      QRShape1: TQRShape;
      QRLabel5: TQRLabel;
      QRLabel14: TQRLabel;
      QRLabel2: TQRLabel;
      QRLabel6: TQRLabel;
      QRLabel4: TQRLabel;
      QRDBText2: TQRDBText;
      QRDBText4: TQRDBText;
      QRDBText3: TQRDBText;
      QRDBText5: TQRDBText;
      QRLabel11: TQRLabel;
      QRExpr2: TQRExpr;
      qrme_term: TQRMemo;
      QRDBText1: TQRDBText;
      QRLabel3: TQRLabel;
      QRDBText6: TQRDBText;
      QRExpr1: TQRExpr;
      QRExpr3: TQRExpr;
      QRExpr4: TQRExpr;
      QRExpr5: TQRExpr;
      CDSet1: TADOQuery;
      CDSet1BNK_NM: TStringField;
      CDSet1TOT_IJA: TBCDField;
      CDSet1IJA_AMT: TBCDField;
      CDSet1MISU_IJA: TBCDField;
      CDSet1COTAX: TBCDField;
      CDSet1IJA_LST: TBCDField;
      QRLabel16: TQRLabel;
      procedure FormCreate(Sender: TObject);
      procedure QRGroup1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRBand1AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure QRBand2AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure QRDBText1Print(sender: TObject; var Value: string);
   private
      fi_DataCnt: Integer;
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC3780R: TGC3780R;

implementation

uses GCCMNDMT;

{$R *.DFM}

procedure TGC3780R.FormCreate(Sender: TObject);
begin
   QRGroup1.Height := 0;
   fi_DataCnt := 0;
   PageFooterBand1.Height := 1;
end;

procedure TGC3780R.QRGroup1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   PrintBand := False;
end;

procedure TGC3780R.QRBand1AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   fi_DataCnt := fi_DataCnt + 1;
end;

procedure TGC3780R.QRBand2AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   fi_DataCnt := 0;
end;

procedure TGC3780R.QRDBText1Print(sender: TObject; var Value: string);
begin
   (* 같은 은행일경우는 찍지않음*)
  // if  fi_DataCnt >= 1 then Value := '';
end;

end.
