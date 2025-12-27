unit GC1141B;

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
   QuickRpt,
   ExtCtrls,
   ADODB;

type
   TGC1141R = class(TForm)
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
      CDSetList: TADOQuery;
      CDSetListCadate: TStringField;
      CDSetListcahospi: TStringField;
      CDSetListACCUTYPE: TStringField;
      CDSetListACCT_CD: TStringField;
      CDSetListACCUTYPE_NM: TStringField;
      CDSetListAMOUNT01: TBCDField;
      CDSetListITEMTYPE02: TStringField;
      CDSetListAMOUNT02: TBCDField;
      CDSetListROWNO02: TBCDField;
      CDSetListITEMTYPE03: TStringField;
      CDSetListAMOUNT03: TBCDField;
      CDSetListROWNO03: TBCDField;
      CDSetListDISAMT: TBCDField;
      CDSetListITEMTYPE10: TStringField;
      CDSetListAMOUNT10: TBCDField;
      CDSetListROWNO10: TBCDField;
      CDSetListITEMTYPE11: TStringField;
      CDSetListAMOUNT11: TBCDField;
      CDSetListROWNO11: TBCDField;
      CDSetListITEMTYPE12: TStringField;
      CDSetListAMOUNT12: TBCDField;
      CDSetListROWNO12: TBCDField;
      CDSetListITEMTYPE13: TStringField;
      CDSetListAMOUNT13: TBCDField;
      CDSetListROWNO13: TBCDField;
      CDSetListITEMTYPE14: TStringField;
      CDSetListAMOUNT14: TBCDField;
      CDSetListROWNO14: TBCDField;
      CDSetListITEMTYPE15: TStringField;
      CDSetListAMOUNT15: TBCDField;
      CDSetListROWNO15: TBCDField;
      CDSetListITEMTYPE16: TStringField;
      CDSetListAMOUNT16: TBCDField;
      CDSetListROWNO16: TBCDField;
      CDSetListITEMTYPE20: TStringField;
      CDSetListAMOUNT20: TBCDField;
      CDSetListROWNO20: TBCDField;
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC1141R: TGC1141R;

implementation

{$R *.DFM}

end.
