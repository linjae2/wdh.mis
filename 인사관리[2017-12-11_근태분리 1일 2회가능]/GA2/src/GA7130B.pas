unit GA7130B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, DB, ADODB;

type
  TGA7130R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel9: TQRLabel;
    QRShape1: TQRShape;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    QRShape13: TQRShape;
    QRShape4: TQRShape;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRSysData3: TQRSysData;
    DetailBand1: TQRBand;
    QRShape15: TQRShape;
    QRShape26: TQRShape;
    PageFooterBand1: TQRBand;
    QRLabel8: TQRLabel;
    QRLabel4: TQRLabel;
    QRShape7: TQRShape;
    QRLabel5: TQRLabel;
    QRShape8: TQRShape;
    QRLabel10: TQRLabel;
    QRShape9: TQRShape;
    QRLabel11: TQRLabel;
    QRShape10: TQRShape;
    QRLabel12: TQRLabel;
    QRShape11: TQRShape;
    QRLabel13: TQRLabel;
    QRShape12: TQRShape;
    QRLabel14: TQRLabel;
    QRShape14: TQRShape;
    QRLabel15: TQRLabel;
    QRShape16: TQRShape;
    QRLabel16: TQRLabel;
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
    QRShape28: TQRShape;
    QRShape29: TQRShape;
    QRShape30: TQRShape;
    QRShape31: TQRShape;
    QRShape32: TQRShape;
    QRShape33: TQRShape;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRSysData1: TQRSysData;
    Qlbl_1: TQRLabel;
    Qlbl_2: TQRLabel;
    QRExpr1: TQRExpr;
    ADOQuery1: TADOQuery;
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
    QRLabel19: TQRLabel;
    ADOQuery1ID: TStringField;
    ADOQuery1DEPT01: TIntegerField;
    ADOQuery1DEPT02: TIntegerField;
    ADOQuery1DEPT03: TIntegerField;
    ADOQuery1DEPT04: TIntegerField;
    ADOQuery1DEPT05: TIntegerField;
    ADOQuery1DEPT06: TIntegerField;
    ADOQuery1DEPT07: TIntegerField;
    ADOQuery1DEPT08: TIntegerField;
    ADOQuery1DEPT09: TIntegerField;
    ADOQuery1DEPT10: TIntegerField;
    ADOQuery1DEPT11: TIntegerField;
    ADOQuery1DEPT12: TIntegerField;
    ADOQuery1NM: TStringField;
    ADOQuery1SSN: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA7130R: TGA7130R;

implementation

uses GA7400_1T, GADMCOT;

{$R *.DFM}

end.
