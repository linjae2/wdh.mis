unit GB8230B;

interface

uses
    Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
    Qrctrls, QuickRpt, ExtCtrls, Db, ADODB;

type
    TGB8230R = class(TForm)
        QuickRep1: TQuickRep;
        PageHeaderBand1: TQRBand;
        QRLabel6: TQRLabel;
        QRLabel4: TQRLabel;
        QRLabel5: TQRLabel;
        QRLabel9: TQRLabel;
        QRLabel7: TQRLabel;
        QRLabel8: TQRLabel;
        QRLabel10: TQRLabel;
        QRLabel11: TQRLabel;
        QRLabel61: TQRLabel;
        QRLabel60: TQRLabel;
        QRLabel59: TQRLabel;
        QRLabel58: TQRLabel;
        QRLabel56: TQRLabel;
        QRLabel55: TQRLabel;
        QRLabel54: TQRLabel;
        QRLabel16: TQRLabel;
        QRShape2: TQRShape;
        QRShape1: TQRShape;
        QRShape4: TQRShape;
        QRLabel18: TQRLabel;
        qrlb_Sysdate: TQRLabel;
        QRLabel27: TQRLabel;
        QRShape3: TQRShape;
        QRLabel1: TQRLabel;
        QRLabel12: TQRLabel;
        qrlb_Y: TQRLabel;
        QRBand4: TQRBand;
        QRDBText37: TQRDBText;
        PageFooterBand1: TQRBand;
        QRLabel51: TQRLabel;
        QRShape9: TQRShape;
        SummaryBand1: TQRBand;
        QRLabel2: TQRLabel;
        QRShape5: TQRShape;
        DS2: TDataSource;
        CDSet2: TADOQuery;
        CDSet2PY_DT: TStringField;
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
        CDSet2COO_TRT_ALW: TBCDField;
        CDSet2BNS: TBCDField;
        CDSet2SPC_BNS: TBCDField;
        CDSet2PTRAIN_MN: TBCDField;
        CDSet2ATT_ALW: TBCDField;
        CDSet2INCNTIV: TBCDField;
        CDSet2NOREST_ALW: TBCDField;
        CDSet2PAY_GATAX: TBCDField;
        CDSet2PAY_RES_TAX: TBCDField;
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
        CDSet2OTH_INLAB: TBCDField;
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
        CDSet2SP_C_ALW: TBCDField;
        CDSet2SP_P_ALW: TBCDField;
        CDSet2SP_E_ALW: TBCDField;
        CDSet2NORMAL_SAL: TBCDField;
        CDSet2OTH_D_MN2: TBCDField;
        CDSet2OTH_D_MN1: TBCDField;
        CDSet2DEPOSIT: TBCDField;
        CDSet2OTH_DR: TBCDField;
        CDSet2NPEN_DCSN: TBCDField;
        CDSet2RETCOM_ALW: TBCDField;
        CDSet2RETCOM_D_MN: TBCDField;
        CDSet2EM_DANG_ALW: TBCDField;
        CDSet2IM_DANG_ALW: TBCDField;
        CDSet2Calc_GATAX: TFloatField;
        CDSet2Calc_RES_TAX: TFloatField;
        CDSet2CON_TRT_ALW: TBCDField;
        QRLabel25: TQRLabel;
        QRLabel13: TQRLabel;
        QRLabel38: TQRLabel;
        QRLabel39: TQRLabel;
        QRLabel30: TQRLabel;
        QRLabel46: TQRLabel;
        QRLabel24: TQRLabel;
        QRLabel28: TQRLabel;
        QRLabel17: TQRLabel;
        QRLabel31: TQRLabel;
        QRLabel44: TQRLabel;
        QRLabel62: TQRLabel;
        QRLabel66: TQRLabel;
        QRLabel68: TQRLabel;
        QRLabel69: TQRLabel;
        QRLabel3: TQRLabel;
        QRLabel37: TQRLabel;
        QRLabel52: TQRLabel;
        QRLabel74: TQRLabel;
        QRLabel75: TQRLabel;
        QRLabel77: TQRLabel;
        QRLabel80: TQRLabel;
        QRLabel84: TQRLabel;
        QRLabel85: TQRLabel;
        QRLabel86: TQRLabel;
        QRLabel88: TQRLabel;
        QRLabel89: TQRLabel;
        QRLabel90: TQRLabel;
        QRLabel95: TQRLabel;
        QRLabel96: TQRLabel;
        QRShape8: TQRShape;
        QRShape10: TQRShape;
        QRShape11: TQRShape;
        QRDBText3: TQRDBText;
        QRDBText5: TQRDBText;
        QRDBText7: TQRDBText;
        QRDBText14: TQRDBText;
        QRDBText15: TQRDBText;
        QRDBText22: TQRDBText;
        QRDBText28: TQRDBText;
        QRDBText34: TQRDBText;
        QRDBText38: TQRDBText;
        QRDBText40: TQRDBText;
        QRDBText42: TQRDBText;
        QRDBText1: TQRDBText;
        QRDBText11: TQRDBText;
        QRDBText35: TQRDBText;
        QRDBText44: TQRDBText;
        QRDBText46: TQRDBText;
        QRDBText47: TQRDBText;
        QRDBText48: TQRDBText;
        QRDBText49: TQRDBText;
        QRDBText51: TQRDBText;
        QRDBText52: TQRDBText;
        QRDBText54: TQRDBText;
        QRDBText57: TQRDBText;
        QRDBText59: TQRDBText;
        QRDBText65: TQRDBText;
        QRDBText67: TQRDBText;
        QRDBText68: TQRDBText;
        QRDBText21: TQRDBText;
        QRShape7: TQRShape;
        QRShape15: TQRShape;
        QRShape16: TQRShape;
        QRExpr1: TQRExpr;
        QRExpr2: TQRExpr;
        QRExpr3: TQRExpr;
        QRExpr5: TQRExpr;
        QRExpr6: TQRExpr;
        QRExpr7: TQRExpr;
        QRExpr10: TQRExpr;
        QRExpr11: TQRExpr;
        QRExpr12: TQRExpr;
        QRExpr15: TQRExpr;
        QRExpr16: TQRExpr;
        QRExpr25: TQRExpr;
        QRExpr26: TQRExpr;
        QRExpr32: TQRExpr;
        QRExpr36: TQRExpr;
        QRExpr37: TQRExpr;
        QRExpr41: TQRExpr;
        QRExpr42: TQRExpr;
        QRExpr46: TQRExpr;
        QRExpr57: TQRExpr;
        QRExpr58: TQRExpr;
        QRExpr60: TQRExpr;
        QRExpr62: TQRExpr;
        QRExpr63: TQRExpr;
        QRExpr64: TQRExpr;
        QRExpr65: TQRExpr;
        QRExpr67: TQRExpr;
        QRExpr68: TQRExpr;
        QRExpr70: TQRExpr;
        QRShape20: TQRShape;
        QRShape21: TQRShape;
        QRShape22: TQRShape;
        CDSet2UNFEE_MN: TBCDField;
        QRLabel97: TQRLabel;
        QRDBText27: TQRDBText;
        QRExpr75: TQRExpr;
        QRLabel98: TQRLabel;
        QRDBText36: TQRDBText;
        QRExpr76: TQRExpr;
        QRLabel99: TQRLabel;
        QRDBText72: TQRDBText;
    QRExpr78: TQRExpr;
    QRLabel101: TQRLabel;
    QRDBText74: TQRDBText;
    QRExpr79: TQRExpr;
    CDSet2JD_ALW: TBCDField;
    QRDBText62: TQRDBText;
    QRExpr81: TQRExpr;
    CDSet2HEALTH_ALW: TBCDField;
    CDSet2OTH5_ALW: TBCDField;
    CDSet2SDAY_ALW: TBCDField;
    CDSet2SPARE_1: TBCDField;
    CDSet2SPARE_2: TBCDField;
    CDSet2STVAC_BON: TBCDField;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel19: TQRLabel;
    QRDBText4: TQRDBText;
    QRDBText6: TQRDBText;
    QRExpr4: TQRExpr;
    QRExpr8: TQRExpr;
    QRExpr9: TQRExpr;
    CDSet2WFARE_ALW: TBCDField;
    QRDBText2: TQRDBText;
    QRLabel20: TQRLabel;
    QRDBText8: TQRDBText;
    QRExpr13: TQRExpr;
    QRExpr14: TQRExpr;
    QRDBText9: TQRDBText;
    QRLabel21: TQRLabel;
    QRDBText10: TQRDBText;
    QRExpr17: TQRExpr;
    QRLabel22: TQRLabel;
    QRDBText12: TQRDBText;
    QRExpr18: TQRExpr;
    QRLabel23: TQRLabel;
    QRDBText13: TQRDBText;
    QRExpr19: TQRExpr;
    QRLabel26: TQRLabel;
    QRExpr20: TQRExpr;
    QRDBText16: TQRDBText;
    QRLabel29: TQRLabel;
    QRDBText17: TQRDBText;
    QRExpr21: TQRExpr;
    QRExpr22: TQRExpr;
    CDSet2INCENTIVE: TBCDField;
    CDSet2SELF_DEVELOP: TBCDField;
    CDSet2BNS_ALW: TBCDField;
        procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
            var PrintReport: Boolean);
        procedure FormClose(Sender: TObject; var Action: TCloseAction);
        procedure CDSet2CalcFields(DataSet: TDataSet);
    private
    { Private declarations }
    public
    { Public declarations }
    end;

var
    GB8230R: TGB8230R;

implementation

uses GB8230T, GBDMT;


{$R *.DFM}

procedure TGB8230R.QuickRep1BeforePrint(Sender: TCustomQuickRep;
    var PrintReport: Boolean);
begin
    QRLabel16.Caption := GB8230S.stgd_List.Cells[5, GB8230S.m_RowIndex];
    QRLabel54.Caption := GB8230S.stgd_List.Cells[1, GB8230S.m_RowIndex];
    QRLabel55.Caption := GB8230S.stgd_List.Cells[2, GB8230S.m_RowIndex];
    QRLabel56.Caption := GB8230S.stgd_List.Cells[4, GB8230S.m_RowIndex];
    QRLabel58.Caption := GB8230S.stgd_List.Cells[3, GB8230S.m_RowIndex];
{
    QRLabel59.Caption := GB8230S.stgd_List.Cells[9, GB8230S.m_RowIndex];
    QRLabel60.Caption := GB8230S.stgd_List.Cells[10, GB8230S.m_RowIndex];
    QRLabel61.Caption := GB8230S.stgd_List.Cells[8, GB8230S.m_RowIndex];
}
//  2021.05.07 은행구좌, 배부장 , 부서 제대로 표기되도록 자체 발견 후 수정
    QRLabel59.Caption := GB8230S.stgd_List.Cells[8, GB8230S.m_RowIndex];  //
    QRLabel60.Caption := GB8230S.stgd_List.Cells[9, GB8230S.m_RowIndex];
    QRLabel61.Caption := GB8230S.stgd_List.Cells[7, GB8230S.m_RowIndex];
end;

procedure TGB8230R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
    Action := caFree;
end;

procedure TGB8230R.CDSet2CalcFields(DataSet: TDataSet);
begin

    if (DataSet.FieldByName('PAY_GATAX').AsFloat) <> 0 then
        DataSet.FieldByName('Calc_GATAX').AsFloat := DataSet.FieldByName('PAY_GATAX').AsFloat
    else
    begin
        DataSet.FieldByName('Calc_GATAX').AsFloat := 0;
    end;

    if (DataSet.FieldByName('PAY_RES_TAX').AsFloat) <> 0 then
        DataSet.FieldByName('Calc_RES_TAX').AsFloat := DataSet.FieldByName('PAY_RES_TAX').AsFloat
    else
        DataSet.FieldByName('Calc_RES_TAX').AsFloat := 0;
end;


end.

