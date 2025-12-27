unit GC3210B;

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
   DBClient,
   Qrctrls,
   quickrpt,
   StdCtrls,
   ExtCtrls,
   ADODB;

type
   TGC3210R = class(TForm)
      QuickRep1: TQuickRep;
      PageHeaderBand1: TQRBand;
      qrlbl_title: TQRLabel;
      QRShape1: TQRShape;
      QRLabel6: TQRLabel;
      qrlbl_curr: TQRLabel;
      qrme_term: TQRMemo;
      QRSysData1: TQRSysData;
      QRSysData2: TQRSysData;
      QRLabel5: TQRLabel;
      DetailBand1: TQRBand;
      qrlbl_pre: TQRLabel;
      PageFooterBand1: TQRBand;
      QRBand2: TQRBand;
      QRLabel1: TQRLabel;
      QRLabel2: TQRLabel;
      QRLabel3: TQRLabel;
      QRLabel7: TQRLabel;
      QRExpr1: TQRExpr;
      QRExpr2: TQRExpr;
      QRExpr3: TQRExpr;
      QRExpr4: TQRExpr;
      QRExpr5: TQRExpr;
      QRDBText1: TQRDBText;
      QRDBText2: TQRDBText;
      QRDBText3: TQRDBText;
      QRDBText4: TQRDBText;
      QRDBText5: TQRDBText;
      QRDBText6: TQRDBText;
      QRDBText7: TQRDBText;
      QRLabel8: TQRLabel;
      CDSet1: TADOQuery;
      CDSet1SVG_NM: TStringField;
      CDSet1BNK_NM: TStringField;
      CDSet1FUND1: TBCDField;
      CDSet1FUND2: TBCDField;
      CDSet1FUND3: TBCDField;
      CDSet1FUND4: TBCDField;
      CDSet1FUND_TOT: TBCDField;
      qrlbl_hospi: TQRLabel;
      CDSet1FUND6: TBCDField;
      QRDBText8: TQRDBText;
      QRExpr6: TQRExpr;
      QRLabel4: TQRLabel;
      procedure FormCreate(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC3210R: TGC3210R;

implementation

uses mUtils;

{$R *.DFM}

procedure TGC3210R.FormCreate(Sender: TObject);
begin
   PageFooterBand1.Height := 1;
end;

end.
