unit GB4000B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, ADODB, DB;

type
  TGB4000R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    DetailBand1: TQRBand;
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    QRShape2: TQRShape;
    QRSysData5: TQRSysData;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    qrlb_Sysdate: TQRLabel;
    qrlb_sequence: TQRLabel;
    QRLabel14: TQRLabel;
    qrlb_YYYY: TQRLabel;
    QRShape1: TQRShape;
    QRLabel6: TQRLabel;
    QRShape4: TQRShape;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel31: TQRLabel;
    QRLabel32: TQRLabel;
    QRLabel33: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabel35: TQRLabel;
    QRLabel36: TQRLabel;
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
    QRLabel47: TQRLabel;
    QRLabel48: TQRLabel;
    QRLabel49: TQRLabel;
    QRLabel50: TQRLabel;
    QRLabel51: TQRLabel;
    QRLabel52: TQRLabel;
    QRLabel53: TQRLabel;
    QRShape3: TQRShape;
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
    QRDBText17: TQRDBText;
    QRDBText18: TQRDBText;
    QRDBText19: TQRDBText;
    QRDBText20: TQRDBText;
    QRDBText21: TQRDBText;
    QRDBText22: TQRDBText;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRDBText25: TQRDBText;
    QRDBText26: TQRDBText;
    QRDBText27: TQRDBText;
    QRDBText28: TQRDBText;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRDBText16: TQRDBText;
    QRDBText23: TQRDBText;
    QRDBText24: TQRDBText;
    QRDBText30: TQRDBText;
    QRDBText31: TQRDBText;
    QRDBText32: TQRDBText;
    QRDBText33: TQRDBText;
    QRDBText34: TQRDBText;
    QRDBText29: TQRDBText;
    QRDBText35: TQRDBText;
    CDSet1: TADOQuery;
    CDSet1PY_YR: TStringField;
    CDSet1ID: TStringField;
    CDSet1JOBTYPE1_CD: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1NEW_PYSTEP: TStringField;
    CDSet1CU_DUTY_CD: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1IN_HOSPI_DT: TStringField;
    CDSet1PYMT_HUND: TFloatField;
    CDSet1PYMT_BON: TFloatField;
    CDSet1DUTY_ALW: TFloatField;
    CDSet1JOB_ALW: TFloatField;
    CDSet1TRT_ALW: TFloatField;
    CDSet1PRTRT_ALW: TFloatField;
    CDSet1TECH_ALW: TFloatField;
    CDSet1MNTR_ALW: TFloatField;
    CDSet1SPEC_ALW: TFloatField;
    CDSet1AUDT_ALW: TFloatField;
    CDSet1SEC_ALW: TFloatField;
    CDSet1LDR_ALW: TFloatField;
    CDSet1FXMN_ALW: TFloatField;
    CDSet1LTERM_ALW: TFloatField;
    CDSet1LVSPRT_ALW: TFloatField;
    CDSet1MEAL_SPRT_M: TFloatField;
    CDSet1TRAF_SPRT_M: TFloatField;
    CDSet1FAMLY_ALW: TFloatField;
    CDSet1DNGR_ALW: TFloatField;
    CDSet1DWOO_ALW: TFloatField;
    CDSet1OTH1_ALW: TFloatField;
    CDSet1OTH2_ALW: TFloatField;
    CDSet1OTH3_ALW: TFloatField;
    CDSet1OTHER_PY1: TFloatField;
    CDSet1OTHER_PY2: TFloatField;
    CDSet1TEEN_FEE: TFloatField;
    CDSet1UNIV_SPRT: TFloatField;
    CDSet1PRMT_ALW: TFloatField;
    CDSet1HOLI_ALW: TFloatField;
    CDSet1OT_ALW: TFloatField;
    CDSet1NGT_ALW: TFloatField;
    CDSet1NNGT_ALW: TFloatField;
    CDSet1PTM_PTMPY: TFloatField;
    CDSet1PTM_OTPY: TFloatField;
    CDSet1BNS: TFloatField;
    CDSet1SPC_BNS: TFloatField;
    CDSet1PTRAIN_MN: TFloatField;
    CDSet1ATT_ALW: TFloatField;
    CDSet1INCNTIV: TFloatField;
    CDSet1NOREST_ALW: TFloatField;
    CDSet1PY_GATAX: TFloatField;
    CDSet1PY_TAX_D: TFloatField;
    CDSet1PY_FUND_MN: TFloatField;
    CDSet1PY_GATAX_C: TFloatField;
    CDSet1PY_RES_TAX: TFloatField;
    CDSet1BNS_GATAX: TFloatField;
    CDSet1BNS_TAX_D: TFloatField;
    CDSet1BNS_FUND_MN: TFloatField;
    CDSet1BNS_GATAX_C: TFloatField;
    CDSet1BNS_RES_TAX: TFloatField;
    CDSet1JAEH_SVG: TFloatField;
    CDSet1WKER_SVG: TFloatField;
    CDSet1RURAL_TAX: TFloatField;
    CDSet1EXEMPT: TFloatField;
    CDSet1TEACH_MN: TFloatField;
    CDSet1TEACH_LND: TFloatField;
    CDSet1NPEN_MONY: TFloatField;
    CDSet1CAREINS_MN: TFloatField;
    CDSet1VILBNK_RPY: TFloatField;
    CDSet1UNFEE_DED: TFloatField;
    CDSet1DON_DED: TFloatField;
    CDSet1LFUND_DED: TFloatField;
    CDSet1ASCN_DED: TFloatField;
    CDSet1HAMSU_DED: TFloatField;
    CDSet1PARKI_DED: TFloatField;
    CDSet1BNKLN_DED: TFloatField;
    CDSet1DONAT_MONY: TFloatField;
    CDSet1OTH_TENNIS: TFloatField;
    CDSet1OTH_DR: TFloatField;
    CDSet1OTH_INLAB: TFloatField;
    CDSet1OTH_D_MN1: TFloatField;
    CDSet1OTH_D_MN2: TFloatField;
    CDSet1DEPOSIT: TFloatField;
    CDSet1BOOK_MAGA: TFloatField;
    CDSet1EMP_INS: TFloatField;
    CDSet1INDI_INS: TFloatField;
    CDSet1D_MONY_SUM: TFloatField;
    CDSet1PY_T_SUM: TFloatField;
    CDSet1NETINCOM: TFloatField;
    CDSet1CREDIT_FS: TFloatField;
    CDSet1ONWTCH_MN: TFloatField;
    CDSet1TVAC_BON: TFloatField;
    CDSet1RSRCH_ALW: TFloatField;
    CDSet1NT_TEACH_S: TFloatField;
    CDSet1FX_EDU_S: TFloatField;
    CDSet1TEXT_RSRCH: TFloatField;
    CDSet1PROF_RSRCH: TFloatField;
    CDSet1PROF_DENBN: TFloatField;
    CDSet1TVAC_WKALW: TFloatField;
    CDSet1SP_C_ALW: TFloatField;
    CDSet1SP_P_ALW: TFloatField;
    CDSet1SP_E_ALW: TFloatField;
    CDSet1NORMAL_SAL: TFloatField;
    CDSet1Ca_Serial: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB4000R: TGB4000R;

implementation

uses GBDMT;

{$R *.DFM}

procedure TGB4000R.CDSet1CalcFields(DataSet: TDataSet);
begin
  with DataSet do
  begin
    if RecNo > 0 then
      FieldByName('Ca_Serial').Value := RecNo
    else
      FieldByName('Ca_Serial').Value := RecordCount + 1;
  end;
end;

procedure TGB4000R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

end.
