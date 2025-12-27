
unit GB2511_1B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db, ADODB;

type
  TGB2511_1R = class(TForm)
    DS2: TDataSource;
    CDSet2: TADOQuery;
    CDSet2Calc_GATAX: TFloatField;
    CDSet2Calc_RES_TAX: TFloatField;
    CDSet2ID: TStringField;
    CDSet2NM: TStringField;
    CDSet2JOBTYPE_CD: TStringField;
    CDSet2JOBTYPE1_CD: TStringField;
    CDSet2POSRK_CD: TStringField;
    CDSet2NEW_PYSTEP: TStringField;
    CDSet2OLD_PYSTEP: TStringField;
    CDSet2CU_DUTY_CD: TStringField;
    CDSet2COST_UNT_CD: TStringField;
    CDSet2IN_HOSPI_DT: TStringField;
    CDSet2PYBON_CLS: TStringField;
    CDSet2OTH_CLS: TStringField;
    CDSet2SPSE: TStringField;
    CDSet2DTAX_SPRT: TIntegerField;
    CDSet2SPRT: TIntegerField;
    CDSet2PYMT_HUND: TBCDField;
    CDSet2PYMT_BON: TBCDField;
    CDSet2DUTY_ALW: TBCDField;
    CDSet2JOB_ALW: TBCDField;
    CDSet2TRT_ALW: TBCDField;
    CDSet2PRTRT_ALW: TBCDField;
    CDSet2TECH_ALW: TBCDField;
    CDSet2MNTR_ALW: TBCDField;
    CDSet2SPEC_ALW: TBCDField;
    CDSet2AUDT_ALW: TBCDField;
    CDSet2SEC_ALW: TBCDField;
    CDSet2LDR_ALW: TBCDField;
    CDSet2FXMN_ALW: TBCDField;
    CDSet2LTERM_ALW: TBCDField;
    CDSet2LVSPRT_ALW: TBCDField;
    CDSet2MEAL_SPRT_M: TBCDField;
    CDSet2TRAF_SPRT_M: TBCDField;
    CDSet2FAMLY_ALW: TBCDField;
    CDSet2DNGR_ALW: TBCDField;
    CDSet2DWOO_ALW: TBCDField;
    CDSet2OTH1_ALW: TBCDField;
    CDSet2OTH2_ALW: TBCDField;
    CDSet2OTH3_ALW: TBCDField;
    CDSet2OTHER_PY1: TBCDField;
    CDSet2OTHER_PY2: TBCDField;
    CDSet2TEEN_FEE: TBCDField;
    CDSet2UNIV_SPRT: TBCDField;
    CDSet2PRMT_ALW: TBCDField;
    CDSet2HOLI_ALW: TBCDField;
    CDSet2OT_ALW: TBCDField;
    CDSet2NGT_ALW: TBCDField;
    CDSet2NNGT_ALW: TBCDField;
    CDSet2PTM_PTMPY: TBCDField;
    CDSet2PTM_OTPY: TBCDField;
    CDSet2BNS: TBCDField;
    CDSet2SPC_BNS: TBCDField;
    CDSet2PTRAIN_MN: TBCDField;
    CDSet2ATT_ALW: TBCDField;
    CDSet2INCNTIV: TBCDField;
    CDSet2NOREST_ALW: TBCDField;
    CDSet2PY_GATAX: TBCDField;
    CDSet2PY_TAX_D: TBCDField;
    CDSet2PY_FUND_MN: TBCDField;
    CDSet2PY_GATAX_C: TBCDField;
    CDSet2PY_RES_TAX: TBCDField;
    CDSet2BNS_GATAX: TBCDField;
    CDSet2BNS_TAX_D: TBCDField;
    CDSet2BNS_FUND_MN: TBCDField;
    CDSet2BNS_GATAX_C: TBCDField;
    CDSet2BNS_RES_TAX: TBCDField;
    CDSet2JAEH_SVG: TBCDField;
    CDSet2WKER_SVG: TBCDField;
    CDSet2RURAL_TAX: TBCDField;
    CDSet2EXEMPT: TBCDField;
    CDSet2TEACH_MN: TBCDField;
    CDSet2TEACH_LND: TBCDField;
    CDSet2NPEN_MONY: TBCDField;
    CDSet2CAREINS_MN: TBCDField;
    CDSet2VILBNK_RPY: TBCDField;
    CDSet2UNFEE_DED: TBCDField;
    CDSet2DON_DED: TBCDField;
    CDSet2LFUND_DED: TBCDField;
    CDSet2ASCN_DED: TBCDField;
    CDSet2HAMSU_DED: TBCDField;
    CDSet2PARKI_DED: TBCDField;
    CDSet2BNKLN_DED: TBCDField;
    CDSet2DONAT_MONY: TBCDField;
    CDSet2OTH_TENNIS: TBCDField;
    CDSet2OTH_DR: TBCDField;
    CDSet2OTH_INLAB: TBCDField;
    CDSet2OTH_D_MN1: TBCDField;
    CDSet2OTH_D_MN2: TBCDField;
    CDSet2DEPOSIT: TBCDField;
    CDSet2BOOK_MAGA: TBCDField;
    CDSet2EMP_INS: TBCDField;
    CDSet2INDI_INS: TBCDField;
    CDSet2D_MONY_SUM: TBCDField;
    CDSet2PY_T_SUM: TBCDField;
    CDSet2NETINCOM: TBCDField;
    CDSet2CREDIT_FS: TBCDField;
    CDSet2ONWTCH_MN: TBCDField;
    CDSet2TVAC_BON: TBCDField;
    CDSet2RSRCH_ALW: TBCDField;
    CDSet2NT_TEACH_S: TBCDField;
    CDSet2FX_EDU_S: TBCDField;
    CDSet2TEXT_RSRCH: TBCDField;
    CDSet2PROF_RSRCH: TBCDField;
    CDSet2PROF_DENBN: TBCDField;
    CDSet2TVAC_WKALW: TBCDField;
    CDSet2COO_TRT_ALW: TBCDField;
    CDSet2SP_C_ALW: TBCDField;
    CDSet2SP_P_ALW: TBCDField;
    CDSet2SP_E_ALW: TBCDField;
    CDSet2NORMAL_SAL: TBCDField;
    CDSet2SSN: TStringField;
    QuickRep1: TQuickRep;
    QRBand4: TQRBand;
    QRDBText3: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText14: TQRDBText;
    QRDBText15: TQRDBText;
    QRDBText17: TQRDBText;
    QRDBText22: TQRDBText;
    QRDBText25: TQRDBText;
    QRDBText37: TQRDBText;
    QRShape7: TQRShape;
    QRDBText38: TQRDBText;
    QRDBText40: TQRDBText;
    QRDBText1: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText44: TQRDBText;
    QRDBText45: TQRDBText;
    QRDBText47: TQRDBText;
    QRDBText49: TQRDBText;
    QRDBText51: TQRDBText;
    QRDBText52: TQRDBText;
    QRDBText55: TQRDBText;
    QRDBText62: TQRDBText;
    QRDBText63: TQRDBText;
    QRDBText64: TQRDBText;
    NETINCOM: TQRDBText;
    QRDBText69: TQRDBText;
    QRDBText72: TQRDBText;
    QRDBText74: TQRDBText;
    QRDBText76: TQRDBText;
    PageFooterBand1: TQRBand;
    QRBand1: TQRBand;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel38: TQRLabel;
    QRLabel39: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel40: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel33: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel66: TQRLabel;
    QRLabel68: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel37: TQRLabel;
    QRLabel50: TQRLabel;
    QRLabel52: TQRLabel;
    QRLabel73: TQRLabel;
    QRLabel75: TQRLabel;
    QRLabel76: TQRLabel;
    QRLabel81: TQRLabel;
    QRLabel82: TQRLabel;
    QRLabel85: TQRLabel;
    QRLabel87: TQRLabel;
    QRLabel88: TQRLabel;
    QRLabel27: TQRLabel;
    qrlb_YM: TQRLabel;
    SummaryBand1: TQRBand;
    QRLabel2: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr7: TQRExpr;
    QRExpr10: TQRExpr;
    QRExpr12: TQRExpr;
    QRExpr15: TQRExpr;
    QRExpr16: TQRExpr;
    QRExpr21: TQRExpr;
    QRExpr25: TQRExpr;
    QRExpr26: TQRExpr;
    QRExpr29: TQRExpr;
    QRExpr30: TQRExpr;
    QRExpr31: TQRExpr;
    QRExpr32: TQRExpr;
    QRExpr36: TQRExpr;
    QRExpr40: TQRExpr;
    QRExpr44: TQRExpr;
    QRExpr55: TQRExpr;
    QRExpr61: TQRExpr;
    QRExpr62: TQRExpr;
    QRExpr66: TQRExpr;
    QRExpr67: TQRExpr;
    QRExpr69: TQRExpr;
    CDSet2Lu_JobNm: TStringField;
    CDSet2Lu_PosrkNm: TStringField;
    CDSet2Lu_CostUntNm: TStringField;
    CDSet2NPEN_DCSN: TBCDField;
    CDSet2RETCOM_ALW: TBCDField;
    CDSet2RETCOM_D_MN: TBCDField;
    QRDBText21: TQRDBText;
    CDSet2UNFEE_MN: TBCDField;
    QRLabel16: TQRLabel;
    QRDBText79: TQRDBText;
    CDSet2CON_TRT_ALW: TBCDField;
    QRExpr77: TQRExpr;
    QRLabel54: TQRLabel;
    QRDBText81: TQRDBText;
    QRExpr79: TQRExpr;
    CDSet2JD_ALW: TBCDField;
    CDSet2OTH5_ALW: TBCDField;
    CDSet2SDAY_ALW: TBCDField;
    CDSet2SPARE_1: TBCDField;
    CDSet2SPARE_2: TBCDField;
    CDSet2STVAC_BON: TBCDField;
    CDSet2OTHER_PY3: TBCDField;
    CDSet2WFARE_ALW: TBCDField;
    CDSet2OTH_WFARE: TBCDField;
    QRLabel6: TQRLabel;
    CDSet2BNS_ALW: TBCDField;
    QRShape3: TQRShape;
    QRShape11: TQRShape;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRShape12: TQRShape;
    QRShape13: TQRShape;
    QRShape17: TQRShape;
    QRShape18: TQRShape;
    QRShape19: TQRShape;
    QRShape23: TQRShape;
    QRShape24: TQRShape;
    QRShape25: TQRShape;
    QRShape26: TQRShape;
    QRShape27: TQRShape;
    QRShape28: TQRShape;
    QRShape29: TQRShape;
    QRShape30: TQRShape;
    QRShape31: TQRShape;
    QRLabel10: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRShape33: TQRShape;
    QRShape34: TQRShape;
    QRShape35: TQRShape;
    QRShape36: TQRShape;
    QRShape37: TQRShape;
    QRShape38: TQRShape;
    QRShape39: TQRShape;
    QRShape40: TQRShape;
    QRShape41: TQRShape;
    QRShape42: TQRShape;
    QRShape43: TQRShape;
    QRShape44: TQRShape;
    QRShape45: TQRShape;
    QRShape46: TQRShape;
    QRShape47: TQRShape;
    QRShape48: TQRShape;
    QRShape49: TQRShape;
    QRShape50: TQRShape;
    QRShape51: TQRShape;
    QRShape52: TQRShape;
    QRShape53: TQRShape;
    QRShape54: TQRShape;
    QRShape55: TQRShape;
    QRShape56: TQRShape;
    QRShape57: TQRShape;
    QRShape58: TQRShape;
    QRShape2: TQRShape;
    QRShape8: TQRShape;
    QRShape10: TQRShape;
    QRShape59: TQRShape;
    QRDBText4: TQRDBText;
    QRDBText6: TQRDBText;
    QRShape1: TQRShape;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRExpr4: TQRExpr;
    QRExpr6: TQRExpr;
    QRShape4: TQRShape;
    QRShape5: TQRShape;
    QRLabel29: TQRLabel;
    QRLabel31: TQRLabel;
    QRSysData1: TQRSysData;
    QRLabel22: TQRLabel;
    QRExpr8: TQRExpr;
    QRDBText7: TQRDBText;
    QRExpr9: TQRExpr;
    QRLabel18: TQRLabel;
    QRExpr11: TQRExpr;
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure CDSet2CalcFields(DataSet: TDataSet);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB2511_1R: TGB2511_1R;

implementation

uses GBDMT;


{$R *.DFM}

procedure TGB2511_1R.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  //QRLabel16.Caption := GB8230S.stgd_List.Cells[5,GB8230S.m_RowIndex];
  //QRLabel54.Caption := GB8230S.stgd_List.Cells[1,GB8230S.m_RowIndex];
  //QRLabel55.Caption := GB8230S.stgd_List.Cells[2,GB8230S.m_RowIndex];
  //QRLabel56.Caption := GB8230S.stgd_List.Cells[4,GB8230S.m_RowIndex];
  //QRLabel57.Caption := GB8230S.stgd_List.Cells[7,GB8230S.m_RowIndex];
  //QRLabel58.Caption := GB8230S.stgd_List.Cells[3,GB8230S.m_RowIndex];
  //QRLabel59.Caption := GB8230S.stgd_List.Cells[9,GB8230S.m_RowIndex];
  //QRLabel60.Caption := GB8230S.stgd_List.Cells[10,GB8230S.m_RowIndex];
  //QRLabel61.Caption := GB8230S.stgd_List.Cells[8,GB8230S.m_RowIndex];
end;

procedure TGB2511_1R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action:=caFree;
end;

procedure TGB2511_1R.CDSet2CalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('Calc_GATAX').AsFloat   := DataSet.FieldByName('PY_GATAX_C').AsFloat + DataSet.FieldByName('BNS_GATAX_C').AsFloat;
  DataSet.FieldByName('Calc_RES_TAX').AsFloat := DataSet.FieldByName('PY_RES_TAX').AsFloat + DataSet.FieldByName('BNS_RES_TAX').AsFloat;

{
  if (DataSet.FieldByName('PY_GATAX_C').AsFloat + DataSet.FieldByName('BNS_GATAX_C').AsFloat) > 0 then
      DataSet.FieldByName('Calc_GATAX').AsFloat := DataSet.FieldByName('PY_GATAX_C').AsFloat + DataSet.FieldByName('BNS_GATAX_C').AsFloat
  else
  begin
          DataSet.FieldByName('Calc_GATAX').AsFloat := 0;
  end;

  if (DataSet.FieldByName('PY_RES_TAX').AsFloat + DataSet.FieldByName('BNS_RES_TAX').AsFloat) > 0 then
      DataSet.FieldByName('Calc_RES_TAX').AsFloat := DataSet.FieldByName('PY_RES_TAX').AsFloat + DataSet.FieldByName('BNS_RES_TAX').AsFloat
  else
      DataSet.FieldByName('Calc_RES_TAX').AsFloat := 0;
}
end;

procedure TGB2511_1R.FormCreate(Sender: TObject);
begin
    if GBDMS.Lockup_Query.Active = False then GBDMS.Lockup_Query.Active := True;
end;

end.
