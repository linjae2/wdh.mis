unit GC7120TU1;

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
   TGC7120SU1 = class(TForm)
      QuickRep1 : TQuickRep;
      QRBand1 : TQRBand;
      QRLabel1 : TQRLabel;
      QRShape1 : TQRShape;
      QRBand2 : TQRBand;
      QRShape2 : TQRShape;
      QRLabel5 : TQRLabel;
      QRLabel10 : TQRLabel;
      QRShape7 : TQRShape;
      QRShape3 : TQRShape;
      QRLabel6 : TQRLabel;
      QRLabel7 : TQRLabel;
      QRShape4 : TQRShape;
      QRShape5 : TQRShape;
      QRLabel8 : TQRLabel;
      QRShape6 : TQRShape;
      QRLabel9 : TQRLabel;
      QRShape8 : TQRShape;
      QRShape9 : TQRShape;
      QRShape10 : TQRShape;
      QRShape11 : TQRShape;
      QRShape12 : TQRShape;
      QRShape13 : TQRShape;
      QRLabel11 : TQRLabel;
      QRLabel12 : TQRLabel;
      QRLabel13 : TQRLabel;
      QRLabel14 : TQRLabel;
      QRLabel15 : TQRLabel;
      QRLabel16 : TQRLabel;
      QRLabel17 : TQRLabel;
      QRGroup1 : TQRGroup;
      QRBand3 : TQRBand;
      QRBand4 : TQRBand;
      QRShape14 : TQRShape;
      QRShape15 : TQRShape;
      QRShape16 : TQRShape;
      QRShape17 : TQRShape;
      QRShape18 : TQRShape;
      QRShape19 : TQRShape;
      QRShape20 : TQRShape;
      QRShape21 : TQRShape;
      QRShape22 : TQRShape;
      QRShape23 : TQRShape;
      QRShape24 : TQRShape;
      QRShape25 : TQRShape;
      QRDBText1 : TQRDBText;
      QRDBText2 : TQRDBText;
      QRDBText3 : TQRDBText;
      QRDBText4 : TQRDBText;
      QRDBText5 : TQRDBText;
      QRDBText6 : TQRDBText;
      QRDBText7 : TQRDBText;
      QRDBText8 : TQRDBText;
      QRDBText9 : TQRDBText;
      QRDBText10 : TQRDBText;
      QRDBText11 : TQRDBText;
      QRDBText12 : TQRDBText;
      QRLabel21 : TQRLabel;
      QRExpr2 : TQRExpr;
      QRLabel23 : TQRLabel;
      QRExpr4 : TQRExpr;
      QRLabel20 : TQRLabel;
      QRDBText13 : TQRDBText;
      QRBand5 : TQRBand;
      QRLabel18 : TQRLabel;
      QRExpr1 : TQRExpr;
      QRLabel19 : TQRLabel;
      QRExpr3 : TQRExpr;
      QRLabel22 : TQRLabel;
      QRLabel2 : TQRLabel;
      QRLabel3 : TQRLabel;
      QRSysData1 : TQRSysData;
      QRLabel4 : TQRLabel;
      QRSysData2 : TQRSysData;
      CDS : TADOQuery;
      CDSMGTNO : TStringField;
      CDSMODEL_NM : TStringField;
      CDSSZ : TStringField;
      CDSACQ_DTE : TStringField;
      CDSACQ_PRC : TFloatField;
      CDSACCT_CD : TStringField;
      CDSENDUYR : TIntegerField;
      CDSNEW_DEPT_CD : TStringField;
      CDSlu_newdeptnm : TStringField;
      CDSBLDG : TStringField;
      CDSlu_newbldg : TStringField;
      CDSFLOOR : TStringField;
      CDSPART : TStringField;
      CDSROOM : TStringField;
      CDSPOS : TStringField;
      CDSUPDT_DTE : TStringField;
      CDSUPDTPS : TStringField;
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7120SU1 : TGC7120SU1;

implementation
uses GC7DMT;
{$R *.DFM}

end.
