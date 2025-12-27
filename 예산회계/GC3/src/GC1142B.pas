unit GC1142B;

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
   Db,
   DBClient,
   Provider,
   QuickRpt,
   ExtCtrls;

type
   TGC1142R = class(TForm)
      QuickRep1: TQuickRep;
      PageHeaderBand1: TQRBand;
      DetailBand1: TQRBand;
      SummaryBand1: TQRBand;
      QRLabel1: TQRLabel;
      QRLabel17: TQRLabel;
      qrlbl_Hospi: TQRLabel;
      QRLabel25: TQRLabel;
      qrlbl_FisMonth: TQRLabel;
      QRLabel2: TQRLabel;
      QRShape1: TQRShape;
      QRLabel3: TQRLabel;
      QRLabel4: TQRLabel;
      QRShape2: TQRShape;
      QRShape3: TQRShape;
      QRShape4: TQRShape;
      QRShape5: TQRShape;
      QRShape6: TQRShape;
      QRShape7: TQRShape;
      QRLabel5: TQRLabel;
      QRLabel6: TQRLabel;
      QRLabel7: TQRLabel;
      QRShape8: TQRShape;
      QRShape9: TQRShape;
      QRShape10: TQRShape;
      QRShape11: TQRShape;
      QRLabel8: TQRLabel;
      QRShape12: TQRShape;
      QRLabel9: TQRLabel;
      QRLabel10: TQRLabel;
      QRLabel11: TQRLabel;
      QRLabel12: TQRLabel;
      QRLabel13: TQRLabel;
      QRLabel14: TQRLabel;
      QRLabel15: TQRLabel;
      QRShape13: TQRShape;
      QRShape14: TQRShape;
      QRLabel16: TQRLabel;
      QRShape15: TQRShape;
      QRShape16: TQRShape;
      QRShape17: TQRShape;
      QRShape18: TQRShape;
      QRShape19: TQRShape;
      QRShape20: TQRShape;
      QRShape21: TQRShape;
      QRShape22: TQRShape;
      QRShape23: TQRShape;
      QRShape24: TQRShape;
      QRShape25: TQRShape;
      QRShape26: TQRShape;
      QRShape27: TQRShape;
      QRShape29: TQRShape;
      QRShape30: TQRShape;
      QRShape31: TQRShape;
      QRShape32: TQRShape;
      QRShape33: TQRShape;
      QRShape34: TQRShape;
      QRShape35: TQRShape;
      QRShape36: TQRShape;
      QRShape37: TQRShape;
      QRShape38: TQRShape;
      QRShape39: TQRShape;
      QRShape40: TQRShape;
      CDSetList: TClientDataSet;
      QRDBText1: TQRDBText;
      QRDBText2: TQRDBText;
      QRDBText3: TQRDBText;
      QRDBText4: TQRDBText;
      QRDBText5: TQRDBText;
      QRDBText6: TQRDBText;
      QRDBText8: TQRDBText;
      QRDBText9: TQRDBText;
      QRDBText10: TQRDBText;
      QRDBText11: TQRDBText;
      QRDBText12: TQRDBText;
      QRDBText13: TQRDBText;
      QRDBText14: TQRDBText;
      QRLabel18: TQRLabel;
      QRExpr1: TQRExpr;
      QRExpr2: TQRExpr;
      QRExpr3: TQRExpr;
      QRExpr4: TQRExpr;
      QRExpr5: TQRExpr;
      QRExpr6: TQRExpr;
      QRExpr7: TQRExpr;
      QRExpr8: TQRExpr;
      QRExpr9: TQRExpr;
      QRExpr10: TQRExpr;
      QRExpr11: TQRExpr;
      CDSetListaccutype: TStringField;
      CDSetListslpno: TStringField;
      CDSetListacct_cd: TStringField;
      CDSetListaccutype_nm: TStringField;
      CDSetListamount01: TFloatField;
      CDSetListitemtype90: TStringField;
      CDSetListamount90: TFloatField;
      CDSetListrowno90: TStringField;
      CDSetListitemtype02: TStringField;
      CDSetListamount02: TFloatField;
      CDSetListrowno02: TStringField;
      CDSetListdisamt: TFloatField;
      CDSetListslp_amount: TFloatField;
      CDSetListitemtype10: TStringField;
      CDSetListamount10: TFloatField;
      CDSetListrowno10: TStringField;
      CDSetListitemtype11: TStringField;
      CDSetListamount11: TFloatField;
      CDSetListrowno11: TStringField;
      CDSetListitemtype12: TStringField;
      CDSetListamount12: TFloatField;
      CDSetListrowno12: TStringField;
      CDSetListitemtype13: TStringField;
      CDSetListamount13: TFloatField;
      CDSetListrowno13: TStringField;
      CDSetListitemtype14: TStringField;
      CDSetListamount14: TFloatField;
      CDSetListrowno14: TStringField;
      CDSetListitemtype15: TStringField;
      CDSetListamount15: TFloatField;
      CDSetListrowno15: TStringField;
      CDSetListitemtype16: TStringField;
      CDSetListamount16: TFloatField;
      CDSetListrowno16: TStringField;
      CDSetListitemtype20: TStringField;
      CDSetListamount20: TFloatField;
      CDSetListrowno20: TStringField;
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC1142R: TGC1142R;

implementation

{$R *.DFM}

end.
