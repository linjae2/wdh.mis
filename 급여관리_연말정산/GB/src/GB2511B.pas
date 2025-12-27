unit GB2511B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db, ADODB;

type
  TGB2511R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRShape2: TQRShape;
    QRLabel14: TQRLabel;
    qrlb_Date: TQRLabel;
    qrlb_Page: TQRLabel;
    QRLabel1: TQRLabel;
    qrlb_YM: TQRLabel;
    QRLabel64: TQRLabel;
    qrlb_Sequence: TQRLabel;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    qrband_summary: TQRBand;
    QRExpr11: TQRExpr;
    QRExpr12: TQRExpr;
    QRExpr13: TQRExpr;
    QRExpr14: TQRExpr;
    QRLabel67: TQRLabel;
    QRExpr16: TQRExpr;
    QRExpr17: TQRExpr;
    QRExpr20: TQRExpr;
    QRExpr21: TQRExpr;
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
    QRExpr37: TQRExpr;
    QRExpr39: TQRExpr;
    QRExpr40: TQRExpr;
    QRExpr41: TQRExpr;
    QRExpr44: TQRExpr;
    QRExpr45: TQRExpr;
    qrlb_Sysdate: TQRLabel;
    QRSysData1: TQRSysData;
    QRExpr56: TQRExpr;
    QRShape43: TQRShape;
    QRShape50: TQRShape;
    QRGroup1: TQRGroup;
    QRBand1: TQRBand;
    DetailBand1: TQRBand;
    qrdbtx_Id: TQRDBText;
    qrdbtx_Nm: TQRDBText;
    qrdbtx_New_Pystep: TQRDBText;
    qrdbtx_Posrk_Cd: TQRDBText;
    qrdbtx_Spse: TQRDBText;
    qrdbtx_Sprt: TQRDBText;
    qrdbtx_Dtax_Sprt: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText52: TQRDBText;
    QRDBText54: TQRDBText;
    QRDBText55: TQRDBText;
    QRDBText56: TQRDBText;
    QRDBText58: TQRDBText;
    QRDBText59: TQRDBText;
    QRDBText61: TQRDBText;
    QRDBText62: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText17: TQRDBText;
    QRDBText19: TQRDBText;
    QRDBText22: TQRDBText;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRDBText20: TQRDBText;
    QRDBText21: TQRDBText;
    QRShape31: TQRShape;
    QRShape1: TQRShape;
    QRDBText24: TQRDBText;
    QRDBText25: TQRDBText;
    QRDBText27: TQRDBText;
    QRDBText23: TQRDBText;
    QRDBText28: TQRDBText;
    QRDBText29: TQRDBText;
    QRDBText30: TQRDBText;
    QRDBText39: TQRDBText;
    QRDBText40: TQRDBText;
    QRDBText42: TQRDBText;
    QRShape17: TQRShape;
    QRShape24: TQRShape;
    QRShape3: TQRShape;
    QRLabel68: TQRLabel;
    QRShape14: TQRShape;
    QRDBText4: TQRDBText;
    QRExpr22: TQRExpr;
    QRExpr38: TQRExpr;
    QRExpr42: TQRExpr;
    QRExpr43: TQRExpr;
    QRShape19: TQRShape;
    QRShape20: TQRShape;
    QRShape23: TQRShape;
    QRShape25: TQRShape;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel31: TQRLabel;
    QRLabel32: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabel35: TQRLabel;
    QRLabel36: TQRLabel;
    QRLabel37: TQRLabel;
    QRLabel38: TQRLabel;
    QRLabel39: TQRLabel;
    QRLabel40: TQRLabel;
    QRLabel41: TQRLabel;
    QRLabel43: TQRLabel;
    QRLabel45: TQRLabel;
    QRLabel46: TQRLabel;
    QRLabel48: TQRLabel;
    QRLabel50: TQRLabel;
    QRLabel51: TQRLabel;
    QRLabel53: TQRLabel;
    QRLabel55: TQRLabel;
    QRLabel56: TQRLabel;
    QRLabel57: TQRLabel;
    QRLabel58: TQRLabel;
    QRLabel65: TQRLabel;
    QRLabel66: TQRLabel;
    QRShape8: TQRShape;
    QRShape9: TQRShape;
    QRLabel52: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel54: TQRLabel;
    QRLabel61: TQRLabel;
    QRShape10: TQRShape;
    QRLabel62: TQRLabel;
    QRLabel63: TQRLabel;
    QRShape15: TQRShape;
    QRShape11: TQRShape;
    QRShape12: TQRShape;
    QRShape13: TQRShape;
    QRShape26: TQRShape;
    QRShape27: TQRShape;
    QRShape28: TQRShape;
    QRShape30: TQRShape;
    QRShape33: TQRShape;
    QRLabel33: TQRLabel;
    QRLabel69: TQRLabel;
    QRExpr86: TQRExpr;
    QRExpr102: TQRExpr;
    QRDBText37: TQRDBText;
    QRExpr104: TQRExpr;
    PageFooterBand1: TQRBand;
    QRLabel18: TQRLabel;
    QRShape34: TQRShape;
    QRDBText35: TQRDBText;
    QRDBText38: TQRDBText;
    QRExpr108: TQRExpr;
    QRExpr109: TQRExpr;
    QRExpr110: TQRExpr;
    QRExpr52: TQRExpr;
    QRExpr111: TQRExpr;
    QRExpr15: TQRExpr;
    QRExpr112: TQRExpr;
    QRExpr113: TQRExpr;
    QRExpr114: TQRExpr;
    QRExpr115: TQRExpr;
    QRExpr116: TQRExpr;
    qrlbTitle: TQRLabel;
    lblTitle: TQRLabel;
    QRShape36: TQRShape;
    QRShape37: TQRShape;
    QRShape38: TQRShape;
    QRShape39: TQRShape;
    QRShape40: TQRShape;
    QRShape41: TQRShape;
    QRShape42: TQRShape;
    QRShape44: TQRShape;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRExpr18: TQRExpr;
    QRExpr19: TQRExpr;
    QRExpr34: TQRExpr;
    QRExpr35: TQRExpr;
    QRExpr36: TQRExpr;
    QRExpr50: TQRExpr;
    QRExpr51: TQRExpr;
    QRExpr53: TQRExpr;
    QRExpr54: TQRExpr;
    QRExpr55: TQRExpr;
    QRExpr57: TQRExpr;
    QRExpr58: TQRExpr;
    QRExpr59: TQRExpr;
    QRExpr60: TQRExpr;
    QRExpr61: TQRExpr;
    QRExpr62: TQRExpr;
    QRExpr63: TQRExpr;
    QRExpr64: TQRExpr;
    QRExpr65: TQRExpr;
    QRExpr66: TQRExpr;
    QRExpr67: TQRExpr;
    QRExpr68: TQRExpr;
    QRExpr69: TQRExpr;
    QRExpr70: TQRExpr;
    QRExpr71: TQRExpr;
    QRExpr72: TQRExpr;
    QRExpr73: TQRExpr;
    QRExpr74: TQRExpr;
    QRExpr75: TQRExpr;
    QRExpr76: TQRExpr;
    QRExpr77: TQRExpr;
    QRExpr82: TQRExpr;
    QRExpr83: TQRExpr;
    QRExpr84: TQRExpr;
    QRExpr85: TQRExpr;
    QRExpr87: TQRExpr;
    QRShape4: TQRShape;
    QRShape6: TQRShape;
    QRShape7: TQRShape;
    QRShape16: TQRShape;
    QRExpr88: TQRExpr;
    QRExpr91: TQRExpr;
    QRExpr92: TQRExpr;
    QRExpr93: TQRExpr;
    QRExpr94: TQRExpr;
    QRShape21: TQRShape;
    QRShape22: TQRShape;
    QRShape29: TQRShape;
    QRShape45: TQRShape;
    QRShape46: TQRShape;
    QRShape47: TQRShape;
    QRShape48: TQRShape;
    QRShape49: TQRShape;
    QRShape51: TQRShape;
    QRShape52: TQRShape;
    QRShape5: TQRShape;
    CDSet1: TADOQuery;
    CDSet1Lu_CostUntNm: TStringField;
    CDSet1Lu_JobNm: TStringField;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1JOBTYPE1_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1NEW_PYSTEP: TStringField;
    CDSet1OLD_PYSTEP: TStringField;
    CDSet1CU_DUTY_CD: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1IN_HOSPI_DT: TStringField;
    CDSet1PYBON_CLS: TStringField;
    CDSet1OTH_CLS: TStringField;
    CDSet1SPSE: TStringField;
    CDSet1DTAX_SPRT: TIntegerField;
    CDSet1SPRT: TIntegerField;
    CDSet1RET_DT: TStringField;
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
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText13: TQRDBText;
    QRExpr95: TQRExpr;
    QRExpr96: TQRExpr;
    QRExpr97: TQRExpr;
    QRExpr98: TQRExpr;
    QRExpr101: TQRExpr;
    QRExpr103: TQRExpr;
    QRExpr106: TQRExpr;
    QRExpr107: TQRExpr;
    QRDBText3: TQRDBText;
    QRDBText14: TQRDBText;
    QRDBText15: TQRDBText;
    QRExpr105: TQRExpr;
    QRExpr46: TQRExpr;
    QRExpr47: TQRExpr;
    QRExpr48: TQRExpr;
    QRExpr49: TQRExpr;
    QRExpr78: TQRExpr;
    QRExpr79: TQRExpr;
    QRExpr80: TQRExpr;
    QRExpr81: TQRExpr;
    QRExpr89: TQRExpr;
    QRExpr90: TQRExpr;
    CDSet1SERIALNO: TBCDField;
    CDSet1COO_TRT_ALW: TBCDField;
    QRLabel44: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel42: TQRLabel;
    QRLabel49: TQRLabel;
    QRLabel25: TQRLabel;
    procedure FormCreate(Sender: TObject);
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QRGroup1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB2511R: TGB2511R;

implementation

uses GBDMT, GB2510T;

{$R *.DFM}

procedure TGB2511R.FormCreate(Sender: TObject);
begin
   QRGroup1.Height := 0; {디자인시 보이던 것을 실행시는 안 보이게}
end;

procedure TGB2511R.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  QRGroup1.Height := 0;

  if Not ((GB2510S.pn_Seq1.Caption = GB2510S.cbx_Jobtype_Cd.Caption) or
         (GB2510S.pn_Seq1.Caption = GB2510S.cbx_Cost_Unt_Cd.Caption)) Then
  begin
    {Panel처음이 직종이나 회계가 아니면 Group사용 안함}
    QRBand1.Enabled := False;
    QRGroup1.Enabled := False;
    qrlbTitle.Enabled := False;
    lblTitle.Enabled := False;
  end
  else
  begin
    QRBand1.Enabled := True;
    QRGroup1.Enabled := True;
    qrlbTitle.Enabled := True;
    lblTitle.Enabled := True;

    if GB2510S.pn_Seq1.Caption = GB2510S.cbx_Jobtype_Cd.Caption Then
    begin
      QRGroup1.Expression := 'JOBTYPE_CD'; {직종}
      qrlbTitle.Caption := '직    종 :';
    end
    else if GB2510S.pn_Seq1.Caption = GB2510S.cbx_Cost_Unt_Cd.Caption Then
    begin
      QRGroup1.Expression := 'COST_UNT_CD'; {부서}
      qrlbTitle.Caption := '회계단위 :';
    end;
  end;
end;

procedure TGB2511R.QRGroup1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if GB2510S.pn_Seq1.Caption = GB2510S.cbx_Jobtype_Cd.Caption Then
    lblTitle.Caption := CDSet1Lu_JobNm.Value
  else if GB2510S.pn_Seq1.Caption = GB2510S.cbx_Cost_Unt_Cd.Caption Then
    lblTitle.Caption := CDSet1Lu_CostUntNm.Value;
end;

procedure TGB2511R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

end.
