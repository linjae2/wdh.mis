unit GC1143B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, myDialogs,
  Qrctrls, Db, DBClient, Provider, QuickRpt, ExtCtrls

type
  TGC1143R = class(TForm)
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
    QRShape27: TQRShape;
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
    CDSetListaccutype: TStringField;
    CDSetListslpno: TStringField;
    CDSetListacct_cd: TStringField;
    CDSetListaccutype_nm: TStringField;
    CDSetListpre_amount: TFloatField;
    CDSetListamount02: TFloatField;
    CDSetListslp_amount: TFloatField;
    CDSetListitemtype04: TStringField;
    CDSetListamount04: TFloatField;
    CDSetListrowno04: TStringField;
    CDSetListitemtype05: TStringField;
    CDSetListamount05: TFloatField;
    CDSetListrowno05: TStringField;
    CDSetListitemtype06: TStringField;
    CDSetListamount06: TFloatField;
    CDSetListrowno06: TStringField;
    CDSetListitemtype12: TStringField;
    CDSetListamount12: TFloatField;
    CDSetListrowno12: TStringField;
    CDSetListitemtype17: TStringField;
    CDSetListamount17: TFloatField;
    CDSetListrowno17: TStringField;
    CDSetListitemtype90: TStringField;
    CDSetListamount90: TFloatField;
    CDSetListrowno90: TStringField;
    CDSetListcurr_amt: TFloatField;
    CDSetListdisamt: TFloatField;
    CDSetListamount10: TFloatField;
    CDSetListamount11: TFloatField;
    CDSetListamount13: TFloatField;
    CDSetListamount14: TFloatField;
    CDSetListamount15: TFloatField;
    CDSetListamount16: TFloatField;
    QRShape28: TQRShape;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel23: TQRLabel;
    QRDBText7: TQRDBText;
    QRDBText15: TQRDBText;
    QRDBText16: TQRDBText;
    QRDBText17: TQRDBText;
    QRShape26: TQRShape;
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
    QRExpr12: TQRExpr;
    QRExpr13: TQRExpr;
    QRExpr14: TQRExpr;
    QRExpr15: TQRExpr;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GC1143R: TGC1143R;

implementation

{$R *.DFM}

end.
