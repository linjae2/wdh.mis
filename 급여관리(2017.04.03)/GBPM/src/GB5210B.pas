unit GB5210B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, DB, ADODB;

type
  TGB5210R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    qrlb_Sequence1: TQRLabel;
    ColumnHeaderBand1: TQRBand;
    DetailBand1: TQRBand;
    QRLabel17: TQRLabel;
    QRLabel19: TQRLabel;
    QRSysData4: TQRSysData;
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    qrlb_Sequence: TQRLabel;
    QRShape2: TQRShape;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRDBText15: TQRDBText;
    QRDBText16: TQRDBText;
    QRDBText17: TQRDBText;
    QRDBText18: TQRDBText;
    QRDBText19: TQRDBText;
    qrlb_Sysdate: TQRLabel;
    QRDBText20: TQRDBText;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    DS1: TDataSource;
    QRLabel4: TQRLabel;
    QRShape4: TQRShape;
    QRShape1: TQRShape;
    QRLabel2: TQRLabel;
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
    CDSET1: TADOQuery;
    CDSET1CAL: TStringField;
    CDSET1Ca_Serial: TIntegerField;
    CDSET1ID: TStringField;
    CDSET1JOBTYPE_CD: TStringField;
    CDSET1NM: TStringField;
    CDSET1SSN: TStringField;
    CDSET1SPSE: TStringField;
    CDSET1DTAX_SPRT: TIntegerField;
    CDSET1SPRT: TIntegerField;
    CDSET1ROLD_SPRT: TIntegerField;
    CDSET1CRIPPLE: TIntegerField;
    CDSET1F_HUSEH: TStringField;
    CDSET1NEW_PYSTEP: TStringField;
    CDSET1IN_HOSPI_DT: TStringField;
    CDSET1INS_MONY: TBCDField;
    CDSET1CARE_COST: TBCDField;
    CDSET1ROLD_CARE: TBCDField;
    CDSET1EDU_COST: TBCDField;
    CDSET1HOUSE_FUND: TBCDField;
    CDSET1DONAT_MONY: TBCDField;
    CDSET1PRIVT_DONA: TBCDField;
    CDSET1ALL_DONA: TBCDField;
    CDSET1PSN_PEN: TBCDField;
    CDSET1FUND_OUTGO: TBCDField;
    CDSET1STOCK_SVG: TBCDField;
    CDSET1NOTSLD_HSE: TBCDField;
    procedure CDSET1CalcFields(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB5210R: TGB5210R;

implementation

uses GBDMT;

{$R *.DFM}

procedure TGB5210R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TGB5210R.CDSET1CalcFields(DataSet: TDataSet);
begin
   with DataSet do
  begin
    FieldByName('CAL').value := FieldByName('SPSE').AsString
                             + FieldByName('DTAX_SPRT').AsString
                             + FieldByName('SPRT').AsString
                             + FieldByName('ROLD_SPRT').AsString
                             + FieldByName('CRIPPLE').AsString
                             + FieldByName('F_HUSEH').AsString;
    if RecNo > 0 then
      FieldByName('Ca_Serial').Value := RecNo
    else
      FieldByName('Ca_Serial').Value := RecordCount + 1;
  end;
end;

end.
