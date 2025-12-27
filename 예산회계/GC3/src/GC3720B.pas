unit GC3720B;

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
   Grids,
   DBGrids,
   ComCtrls,
   StdCtrls,
   Buttons,
   ExtCtrls,
   Db,
   ComObj,
   DBClient,
   DBCtrls,
   Mask,
   Clipbrd,
   Qrctrls,
   QuickRpt,
   Variants,
   MaskUtils,
   ADODB;

type
   TGC3720R = class(TForm)
      QuickRep1: TQuickRep;
      DetailBand1: TQRBand;
      QRDBText1: TQRDBText;
      QRDBText2: TQRDBText;
      QRDBText4: TQRDBText;
      QRDBText5: TQRDBText;
      PageHeaderBand1: TQRBand;
      QRShape1: TQRShape;
      QRLabel5: TQRLabel;
      QRLabel21: TQRLabel;
      qrme_term: TQRMemo;
      qrlabel: TQRLabel;
      QRSysData1: TQRSysData;
      QRSysData2: TQRSysData;
      QRLabel1: TQRLabel;
      QRLabel2: TQRLabel;
      QRLabel8: TQRLabel;
      QRLabel7: TQRLabel;
      QRLabel3: TQRLabel;
      SummaryBand1: TQRBand;
      QRLabel4: TQRLabel;
      QRExpr2: TQRExpr;
      CDSet1: TADOQuery;
      CDSet1FUNDS_KND_CD: TStringField;
      CDSet1FUNDS_KND_NM: TStringField;
      CDSet1SVG_CD: TStringField;
      CDSet1SVG_NM: TStringField;
      CDSet1BNK_CD: TStringField;
      CDSet1BNK_NM: TStringField;
      CDSet1CURR_MISU: TBCDField;
      PageFooterBand1: TQRBand;
      QRLabel16: TQRLabel;
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC3720R: TGC3720R;

implementation

uses GCCMNDMT;

{$R *.DFM}

end.
