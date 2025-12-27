unit GB6260B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db, ADODB;

type
  TGB6260R = class(TForm)
    QuickRep1: TQuickRep;
    DetailBand1: TQRBand;
    PageHeaderBand1: TQRBand;
    PageFooterBand1: TQRBand;
    QRLabel39: TQRLabel;
    QRShape4: TQRShape;
    QRLabel36: TQRLabel;
    QRShape2: TQRShape;
    QRLabel37: TQRLabel;
    qrlb_Date: TQRLabel;
    qrlb_Page: TQRLabel;
    QRSysData_Page: TQRSysData;
    qrlb_Sysdate: TQRLabel;
    QRShape1: TQRShape;
    QRLabel4: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel43: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel16: TQRLabel;
    SummaryBand1: TQRBand;
    QRShape3: TQRShape;
    QRLabel17: TQRLabel;
    QRDBText2: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText14: TQRDBText;
    QRDBText20: TQRDBText;
    QRDBText23: TQRDBText;
    QRDBText26: TQRDBText;
    QRDBText29: TQRDBText;
    QRDBText37: TQRDBText;
    QRDBText1: TQRDBText;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRExpr8: TQRExpr;
    QRExpr11: TQRExpr;
    QRExpr16: TQRExpr;
    QRExpr18: TQRExpr;
    QRExpr23: TQRExpr;
    QRLabel40: TQRLabel;
    QRShape6: TQRShape;
    QRShape5: TQRShape;
    QRShape7: TQRShape;
    QRShape8: TQRShape;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRExpr15: TQRExpr;
    QRLabel38: TQRLabel;
    QRDBText38: TQRDBText;
    qrlb_Rate: TQRLabel;
    CDSet1: TADOQuery;
    CDSet1Lu_BnkNm: TStringField;
    CDSet1ADJMT_DT: TStringField;
    CDSet1RET_PNO: TStringField;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1RET_DT: TStringField;
    CDSet1RET_TOT: TFloatField;
    CDSet1GATAX: TFloatField;
    CDSet1C_MONY: TFloatField;
    CDSet1NPEN: TFloatField;
    CDSet1RET_PMONY: TFloatField;
    CDSet1PY_BNK_CD1: TStringField;
    CDSet1PY_BOOK_1: TStringField;
    CDSet1ADDR: TStringField;
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB6260R: TGB6260R;

implementation

uses GBDMT, GB6220T;

{$R *.DFM}

procedure TGB6260R.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  qrlb_Rate.Caption := GB6220S.ed_Rate.Text + 'ге';
end;

procedure TGB6260R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

end.
