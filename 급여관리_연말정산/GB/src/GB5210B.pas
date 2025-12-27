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
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText15: TQRDBText;
    QRDBText17: TQRDBText;
    QRDBText18: TQRDBText;
    QRDBText19: TQRDBText;
    qrlb_Sysdate: TQRLabel;
    DS1: TDataSource;
    QRLabel4: TQRLabel;
    QRShape4: TQRShape;
    QRShape1: TQRShape;
    QRLabel2: TQRLabel;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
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
    QRDBText23: TQRDBText;
    QRDBText24: TQRDBText;
    QRDBText25: TQRDBText;
    QRDBText26: TQRDBText;
    QRDBText27: TQRDBText;
    QRDBText28: TQRDBText;
    QRDBText29: TQRDBText;
    QRDBText30: TQRDBText;
    QRDBText31: TQRDBText;
    QRDBText32: TQRDBText;
    QRDBText33: TQRDBText;
    QRDBText34: TQRDBText;
    QRDBText35: TQRDBText;
    QRDBText36: TQRDBText;
    QRDBText37: TQRDBText;
    QRDBText38: TQRDBText;
    QRDBText39: TQRDBText;
    QRDBText40: TQRDBText;
    QRShape3: TQRShape;
    QRLabel47: TQRLabel;
    QRLabel48: TQRLabel;
    QRLabel49: TQRLabel;
    QRLabel50: TQRLabel;
    QRLabel51: TQRLabel;
    QRLabel52: TQRLabel;
    QRLabel53: TQRLabel;
    QRLabel57: TQRLabel;
    QRLabel58: TQRLabel;
    QRLabel59: TQRLabel;
    QRLabel60: TQRLabel;
    QRLabel63: TQRLabel;
    QRLabel64: TQRLabel;
    QRLabel65: TQRLabel;
    QRLabel66: TQRLabel;
    QRLabel67: TQRLabel;
    QRLabel68: TQRLabel;
    QRLabel69: TQRLabel;
    QRLabel70: TQRLabel;
    QRLabel71: TQRLabel;
    QRLabel72: TQRLabel;
    QRLabel73: TQRLabel;
    QRLabel74: TQRLabel;
    QRLabel75: TQRLabel;
    QRLabel76: TQRLabel;
    QRLabel77: TQRLabel;
    QRLabel78: TQRLabel;
    QRLabel79: TQRLabel;
    QRLabel80: TQRLabel;
    QRLabel81: TQRLabel;
    QRLabel82: TQRLabel;
    QRLabel83: TQRLabel;
    QRLabel84: TQRLabel;
    QRLabel85: TQRLabel;
    QRLabel86: TQRLabel;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    CDSET1ADJMT_YR: TStringField;
    CDSET1JOBTYPE1_CD: TStringField;
    CDSET1POSRK_CD: TStringField;
    CDSET1OLD_PYSTEP: TStringField;
    CDSET1CU_DUTY_CD: TStringField;
    CDSET1COST_UNT_CD: TStringField;
    CDSET1CREDITCARD: TBCDField;
    CDSET1HOUSE_FUND2: TBCDField;
    CDSET1VENTURE_FUND: TBCDField;
    CDSET1INS_MONY2: TBCDField;
    CDSET1INS_MONY3: TBCDField;
    CDSET1INS_MONY4: TBCDField;
    CDSET1INS_MONY5: TBCDField;
    CDSET1CARE_COST2: TBCDField;
    CDSET1CARE_COST3: TBCDField;
    CDSET1EDU_COST2: TBCDField;
    CDSET1EDU_COST3: TBCDField;
    CDSET1EDU_COST4: TBCDField;
    CDSET1EDU_COST5: TBCDField;
    CDSET1HOUSE_FUND3: TBCDField;
    CDSET1HOUSE_FUND4: TBCDField;
    CDSET1HOUSE_FUND5: TBCDField;
    CDSET1NPEN_INS: TBCDField;
    CDSET1PEN_SAVE: TBCDField;
    CDSET1VENTURE_FUND2: TBCDField;
    CDSET1FR_WK_D: TBCDField;
    CDSET1FR_PY_TAX: TBCDField;
    CDSET1LONG_SAVE: TBCDField;
    CDSET1INCM_LAW: TBCDField;
    CDSET1SPC_LIMIT: TBCDField;
    CDSET1HOUSE_FUND6: TBCDField;
    CDSET1HOUSE_FUND7: TBCDField;
    CDSET1LONG_SAVE2: TBCDField;
    CDSET1UNFEE_DED: TBCDField;
    CDSET1NPEN_INS2: TBCDField;
    CDSET1EDU_COST6: TBCDField;
    CDSET1SPC_DONA: TBCDField;
    CDSET1CARD_ALL: TBCDField;
    CDSET1DEBITCARD: TBCDField;
    CDSET1HOUSE_FUND8: TBCDField;
    CDSET1HOUSE_FUND9: TBCDField;
    CDSET1CARE_INS2: TBCDField;
    CDSET1CREDITCARD4: TBCDField;
    CDSET1CREDITCARD3: TBCDField;
    CDSET1CREDITCARD2: TBCDField;
    CDSET1CARE_COST4: TBCDField;
    CDSET1PSN_PEN2: TBCDField;
    CDSET1MOVE_PSN: TBCDField;
    CDSET1UNI_CNT: TIntegerField;
    CDSET1MIDDLE_CNT: TIntegerField;
    CDSET1SMALL_CNT: TIntegerField;
    CDSET1GOVE_DONA: TBCDField;
    CDSET1DEAD_CLS: TIntegerField;
    CDSET1HMMV_CLS: TIntegerField;
    CDSET1MARRY_CLS: TIntegerField;
    QRExpr14: TQRExpr;
    QRExpr16: TQRExpr;
    QRExpr17: TQRExpr;
    QRExpr18: TQRExpr;
    QRExpr19: TQRExpr;
    QRExpr20: TQRExpr;
    QRExpr21: TQRExpr;
    QRExpr22: TQRExpr;
    QRExpr23: TQRExpr;
    QRExpr24: TQRExpr;
    QRExpr25: TQRExpr;
    QRExpr26: TQRExpr;
    QRExpr27: TQRExpr;
    QRExpr28: TQRExpr;
    QRExpr29: TQRExpr;
    QRExpr30: TQRExpr;
    QRExpr31: TQRExpr;
    QRExpr32: TQRExpr;
    QRExpr33: TQRExpr;
    CDSET1ROLD_SPRT2: TIntegerField;
    CDSET1BRNGUP: TStringField;
    QRExpr1: TQRExpr;
    CDSET1ID_1: TStringField;
    CDSET1JOBTYPE_CD_1: TStringField;
    CDSET1NM_1: TStringField;
    CDSET1SSN_1: TStringField;
    CDSET1NEW_PYSTEP_1: TStringField;
    CDSET1IN_HOSPI_DT_1: TStringField;
    CDSET1EDIT_DT: TStringField;
    CDSET1EDIT_ID: TStringField;
    CDSET1ONR_SUM: TBCDField;
    CDSET1OTHER_SUM: TBCDField;
    QRDBText8: TQRDBText;
    QRLabel5: TQRLabel;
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

uses GBDMT, mutils;

{$R *.DFM}

procedure TGB5210R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TGB5210R.CDSET1CalcFields(DataSet: TDataSet);
begin
   with DataSet do
  begin
    FieldByName('CAL').value := f_SpaceFillString3(1, FieldByName('SPSE').AsString)
                              + f_SpaceFillString3(1, FieldByName('DTAX_SPRT').AsString)
                              + f_SpaceFillString3(1, FieldByName('CRIPPLE').AsString)
                              + f_SpaceFillString3(1, FieldByName('ROLD_SPRT').AsString)
                              + f_SpaceFillString3(1, FieldByName('ROLD_SPRT2').AsString)
                              + f_SpaceFillString3(1, FieldByName('F_HUSEH').AsString)
                              + f_SpaceFillString3(1, FieldByName('BRNGUP').AsString);
    if RecNo > 0 then
      FieldByName('Ca_Serial').Value := RecNo
    else
      FieldByName('Ca_Serial').Value := RecordCount + 1;
  end;
end;

end.
