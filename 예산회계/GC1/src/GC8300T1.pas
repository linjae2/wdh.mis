unit GC8300T1;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Variants,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   myDialogs,
   DB,
   ADODB,
   QRCtrls,
   QuickRpt,
   ExtCtrls;

type
   TGC8300S1 = class(TForm)
      QuickRep1: TQuickRep;
      ColumnHeaderBand1: TQRBand;
      QRLabel1: TQRLabel;
      QRLabel2: TQRLabel;
      QRLabel3: TQRLabel;
      QRLabel4: TQRLabel;
      QRLabel5: TQRLabel;
      QRLabel6: TQRLabel;
      QRLabel7: TQRLabel;
      DetailBand1: TQRBand;
      QRDBText1: TQRDBText;
      QRDBText2: TQRDBText;
      QRDBText3: TQRDBText;
      QRDBText4: TQRDBText;
      QRDBText5: TQRDBText;
      QRDBText6: TQRDBText;
      QRDBText7: TQRDBText;
      PageFooterBand1: TQRBand;
      QRSysData3: TQRSysData;
      QRSysData4: TQRSysData;
      PageHeaderBand1: TQRBand;
      SummaryBand1: TQRBand;
      QRSysData2: TQRSysData;
      QRExpr1: TQRExpr;
      TitleBand1: TQRBand;
      QRSysData1: TQRSysData;
      qry_CreditCard: TADOQuery;
      StringField13: TStringField;
      StringField14: TStringField;
      IntegerField2: TIntegerField;
      StringField15: TStringField;
      StringField16: TStringField;
      StringField17: TStringField;
      StringField18: TStringField;
      StringField19: TStringField;
      BCDField4: TBCDField;
      StringField24: TStringField;
      qry_CreditCardREMARK: TStringField;
      qry_CreditCardTAX: TBCDField;
      qry_CreditCardSUMMONEY: TBCDField;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure FormDestroy(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC8300S1: TGC8300S1;

implementation
uses
   GCCMNDMT,
   mUtils,
   GCCommon;

{$R *.dfm}

procedure TGC8300S1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TGC8300S1.FormDestroy(Sender: TObject);
begin
   GC8300S1 := nil;
end;

end.
