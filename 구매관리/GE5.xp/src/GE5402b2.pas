unit GE5402B2;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Qrctrls,
   QuickRpt,
   ExtCtrls,
   Db,
   Grids,
   DBGrids,
   ADODB;

type
   TGE5402R2 = class(TForm)
      CDS_QR: TADOQuery;
      QuickRep1: TQuickRep;
      PageHeaderBand1: TQRBand;
      QRLabel1: TQRLabel;
      QRLabel4: TQRLabel;
      QRLabel24: TQRLabel;
      QRSysData1: TQRSysData;
      QRLabel22: TQRLabel;
      QRSysData2: TQRSysData;
      QRLabel23: TQRLabel;
      QRLabel2: TQRLabel;
      DetailBand: TQRBand;
      QRDBText1: TQRDBText;
      QRDBText3: TQRDBText;
      QRDBText4: TQRDBText;
      QRDBText6: TQRDBText;
      QRDBText5: TQRDBText;
      QRDBText10: TQRDBText;
      PageFooterBand1: TQRBand;
      QRLabel20: TQRLabel;
      QRBand1: TQRBand;
      QRShape1: TQRShape;
      QRLabel14: TQRLabel;
      QRExpr1: TQRExpr;
      QRExpr2: TQRExpr;
      QRDBText13: TQRDBText;
      QRGroup1: TQRGroup;
      QRLabel7: TQRLabel;
      QRDBText2: TQRDBText;
      QRDBText11: TQRDBText;
      QRGroup2: TQRGroup;
      QRDBText18: TQRDBText;
      QRDBText17: TQRDBText;
      QRLabel19: TQRLabel;
      QRLabel18: TQRLabel;
      QRDBText14: TQRDBText;
      QRDBText15: TQRDBText;
      QRDBText9: TQRDBText;
      QRLabel9: TQRLabel;
      QRShape2: TQRShape;
      QRLabel11: TQRLabel;
      QRLabel10: TQRLabel;
      QRDBText12: TQRDBText;
      QRLabel15: TQRLabel;
      QRDBText7: TQRDBText;
      QRLabel16: TQRLabel;
      QRDBText8: TQRDBText;
      QRLabel8: TQRLabel;
      QRLabel26: TQRLabel;
      QRLabel13: TQRLabel;
      QRLabel12: TQRLabel;
      QRLabel3: TQRLabel;
      QRLabel5: TQRLabel;
      QRLabel6: TQRLabel;
      QRLabel17: TQRLabel;
      QRDBText16: TQRDBText;
      QRBand2: TQRBand;
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GE5402R2: TGE5402R2;

implementation

{$R *.DFM}

end.
