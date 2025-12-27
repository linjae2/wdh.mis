unit GB6221B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBClient, Qrctrls, QuickRpt, ExtCtrls, ADODB ;

type
  TGB6221R = class(TForm)
    QuickRep1: TQuickRep;
    DetailBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRDBText3: TQRDBText;
    QRLabel4: TQRLabel;
    QRShape4: TQRShape;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRShape1: TQRShape;
    QRShape5: TQRShape;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRShape6: TQRShape;
    QRShape7: TQRShape;
    QRShape8: TQRShape;
    QRShape9: TQRShape;
    QRShape10: TQRShape;
    QRShape11: TQRShape;
    QRShape12: TQRShape;
    QRShape13: TQRShape;
    QRShape14: TQRShape;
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
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRExpr1: TQRExpr;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRExpr2: TQRExpr;
    QRDBText12: TQRDBText;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRLabel21: TQRLabel;
    QRShape25: TQRShape;
    QRShape26: TQRShape;
    QRDBText11: TQRDBText;
    CDSet1: TADOQuery;
    CDSet1ID: TStringField;
    CDSet1RET_DT: TStringField;
    CDSet1ADJMT_DT: TStringField;
    CDSet1MID_RET_DT: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1JOBTYPE1_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1CU_DUTY_CD: TStringField;
    CDSet1PYSTEP: TStringField;
    CDSet1IN_HOSPI_DT: TStringField;
    CDSet1TELEPHONE: TStringField;
    CDSet1ADDR: TStringField;
    CDSet1RET_RSN: TStringField;
    CDSet1RINSU_NO: TStringField;
    CDSet1RET_PNO: TStringField;
    CDSet1PY_BOOK_1: TStringField;
    CDSet1T_WK_DAYS: TIntegerField;
    CDSet1RET_ALW: TBCDField;
    CDSet1RET_INCM_D: TBCDField;
    CDSet1RET_INCM_T: TBCDField;
    CDSet1AVR_TAXST: TBCDField;
    CDSet1EXP_WORKAT: TBCDField;
    CDSet1COMPUT_TAX: TBCDField;
    CDSet1TAXD: TBCDField;
    CDSet1GATAX: TBCDField;
    CDSet1RES_TAX: TBCDField;
    CDSet1DB_MON_CNT: TBCDField;
    CDSet1PA_MON_CNT: TIntegerField;
    CDSet1ACCU_MON: TIntegerField;
    CDSet1ACCU_YR: TIntegerField;
    CDSet1RETMN_APP: TBCDField;
    CDSet1YEAR_YN: TStringField;
    CDSet1HRET_YN: TStringField;
    CDSet1HRET_ALW: TBCDField;
    CDSet1RINSU_MONY: TBCDField;
    CDSet1YMVAC: TBCDField;
    CDSet1AVR_SALARY: TBCDField;
    CDSet1RET_MONY: TBCDField;
    CDSet1B_OTH_PY: TBCDField;
    CDSet1HOLI_PY: TBCDField;
    CDSet1OT_PY: TBCDField;
    CDSet1NGT_PY: TBCDField;
    CDSet1NPEN_BON: TBCDField;
    CDSet1NPEN_PA: TBCDField;
    CDSet1MEAL_SPRT_RET: TBCDField;
    CDSet1TRAF_SPRT_RET: TBCDField;
    CDSet1NOREST_RET: TBCDField;
    CDSet1CAREINS_MN: TBCDField;
    CDSet1PY_RET: TBCDField;
    CDSet1TAX_RET: TBCDField;
    CDSet1CREDIT_ATTMONY: TBCDField;
    CDSet1EMP_INS: TBCDField;
    CDSet1NORMAL_SAL: TBCDField;
    CDSet1REAL_RET_MN: TBCDField;
    CDSet1RPT_MINUS_MONY: TBCDField;
    CDSet1RPT_BORA_RET_MONY: TBCDField;
    CDSet1RPT_BORA_HRET_ALW: TBCDField;
    CDSet1RPT_BORA_RET_ALW: TBCDField;
    CDSet1RET_MN_DEV: TBCDField;
    CDSet1BORA_RET_MN: TBCDField;
    CDSet1RET_MN_TOT: TBCDField;
    CDSet1RET_MN_TOT2: TBCDField;
    CDSet1MINUS_MN_TOT: TBCDField;
    CDSet1EDIT_DT: TStringField;
    CDSet1EDIT_ID: TStringField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB6221R: TGB6221R;

implementation

uses GBDMT;

{$R *.DFM}

procedure TGB6221R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

end.
