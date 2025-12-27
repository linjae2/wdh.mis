unit GG1270B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db, DBClient, Provider, EntProv;

type
  TGG1270R0 = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRSysData1: TQRSysData;
    QRLabel12: TQRLabel;
    QRShape1: TQRShape;
    QRLabel6: TQRLabel;
    QRShape3: TQRShape;
    QRLabel7: TQRLabel;
    QRShape5: TQRShape;
    QRLabel8: TQRLabel;
    QRShape7: TQRShape;
    QRShape8: TQRShape;
    QRShape6: TQRShape;
    QRShape4: TQRShape;
    QRShape2: TQRShape;
    QRLabel4: TQRLabel;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRLabel5: TQRLabel;
    QRLabel35: TQRLabel;
    QRLabel13: TQRLabel;
    QRShape12: TQRShape;
    QRShape16: TQRShape;
    QRDBText3: TQRDBText;
    QRShape15: TQRShape;
    QRLabel36: TQRLabel;
    QRLabel11: TQRLabel;
    QRShape11: TQRShape;
    QRLabel10: TQRLabel;
    QRShape10: TQRShape;
    QRDBText2: TQRDBText;
    QRShape14: TQRShape;
    QRShape13: TQRShape;
    QRDBText1: TQRDBText;
    QRShape9: TQRShape;
    QRLabel9: TQRLabel;
    QRLabel15: TQRLabel;
    DetailBand1: TQRBand;
    QRDBText4: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText5: TQRDBText;
    SummaryBand1: TQRBand;
    QRBand1: TQRBand;
    QRLabel16: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel14: TQRLabel;
    QRShape23: TQRShape;
    QRShape24: TQRShape;
    QRShape25: TQRShape;
    QRShape26: TQRShape;
    QRShape27: TQRShape;
    QRShape28: TQRShape;
    QRShape29: TQRShape;
    QRShape30: TQRShape;
    EP1: TEnteraProvider;
    CDSET1: TClientDataSet;
    CDSET1PARTS_NM: TStringField;
    CDSET1USE_QTY: TIntegerField;
    CDSET1UNT: TStringField;
    CDSET1PRC: TFloatField;
    QRSysData3: TQRSysData;
    QRLabel37: TQRLabel;
    QRLabel38: TQRLabel;
    QRLabel39: TQRLabel;
    QRLabel40: TQRLabel;
    QRLabel41: TQRLabel;
    QRLabel42: TQRLabel;
    QRLabel43: TQRLabel;
    QRLabel44: TQRLabel;
    QRLabel45: TQRLabel;
    QRLabel46: TQRLabel;
    QRShape32: TQRShape;
    QRShape17: TQRShape;
    QRShape18: TQRShape;
    QRShape19: TQRShape;
    QRShape20: TQRShape;
    QRShape21: TQRShape;
    QRShape22: TQRShape;
    QRShape31: TQRShape;
    QRLabel24: TQRLabel;
    CDSET1lineno: TStringField;
    QRDBText10: TQRDBText;
    QRDBText9: TQRDBText;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure QRLabel24Print(sender: TObject; var Value: String);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GG1270R0: TGG1270R0;

implementation
uses GGDMT, GG1040T;
{$R *.DFM}

procedure TGG1270R0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GG1270R0 := nil;
  Action := caFree;
end;

procedure TGG1270R0.QRLabel24Print(sender: TObject; var Value: String);
var
edate : string;
begin
  edate := GG1040S0.CDSET_REP1.FieldByName('REP_END_DTE').asstring;
  QRLabel24.Caption := copy(edate, 1,4) + '³â ' + copy(edate, 5,2) + '¿ù ' + copy(edate, 7,2) + 'ÀÏ';
end;

end.
