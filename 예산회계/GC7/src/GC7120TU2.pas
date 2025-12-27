unit GC7120TU2;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, myDialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db ;

type
  TGC7120SU2 = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRShape1: TQRShape;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRSysData1: TQRSysData;
    QRLabel4: TQRLabel;
    QRSysData2: TQRSysData;
    QRBand2: TQRBand;
    QRShape2: TQRShape;
    QRLabel5: TQRLabel;
    QRLabel10: TQRLabel;
    QRShape7: TQRShape;
    QRShape3: TQRShape;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRShape4: TQRShape;
    QRShape5: TQRShape;
    QRLabel8: TQRLabel;
    QRShape6: TQRShape;
    QRLabel9: TQRLabel;
    QRShape8: TQRShape;
    QRShape12: TQRShape;
    QRLabel11: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRGroup1: TQRGroup;
    CDS: TClientDataSet;
    CDSMGTNO: TStringField;
    CDSMODEL_NM: TStringField;
    CDSSZ: TStringField;
    CDSACQ_DTE: TStringField;
    CDSACQ_PRC: TFloatField;
    CDSACCT_CD: TStringField;
    CDSENDUYR: TIntegerField;
    QRBand3: TQRBand;
    QRBand4: TQRBand;
    QRShape14: TQRShape;
    QRShape15: TQRShape;
    QRShape16: TQRShape;
    QRShape17: TQRShape;
    QRShape18: TQRShape;
    QRShape19: TQRShape;
    QRShape20: TQRShape;
    QRShape24: TQRShape;
    QRShape25: TQRShape;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRLabel21: TQRLabel;
    QRExpr2: TQRExpr;
    QRLabel23: TQRLabel;
    QRExpr4: TQRExpr;
    QRLabel20: TQRLabel;
    QRDBText13: TQRDBText;
    QRBand5: TQRBand;
    QRLabel18: TQRLabel;
    QRExpr1: TQRExpr;
    QRLabel19: TQRLabel;
    QRExpr3: TQRExpr;
    QRLabel22: TQRLabel;
    QRShape9: TQRShape;
    QRShape10: TQRShape;
    QRLabel12: TQRLabel;
    CDSDEPT_CD: TStringField;
    CDSDEPT_NM: TStringField;
    EP: TEnteraProvider;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GC7120SU2: TGC7120SU2;

implementation

{$R *.DFM}

end.
