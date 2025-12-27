unit GB2523B;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   Qrctrls, quickrpt, ExtCtrls, Db, ADODB, jpeg;

type
   TGB2523R = class(TForm)
      QuickRep1: TQuickRep;
      DetailBand1: TQRBand;
      ChildBand1: TQRChildBand;
      CDSet1: TADOQuery;
      CDSet1Lu_CostUntNm: TStringField;
      CDSet1Lu_JobNm: TStringField;
      CDSet1Lu_Jikchaek: TStringField;
      CDSet1Lu_JikGub: TStringField;
      CDSet1PY_DT: TStringField;
      CDSet1ID: TStringField;
      CDSet1JOBTYPE_CD: TStringField;
      CDSet1NM: TStringField;
      CDSet1SSN: TStringField;
      CDSet1JOBTYPE1_CD: TStringField;
      CDSet1POSRK_CD: TStringField;
      CDSet1NEW_PYSTEP: TStringField;
      CDSet1OLD_PYSTEP: TStringField;
      CDSet1COST_UNT_CD: TStringField;
      CDSet1PY_BNK_CD1: TStringField;
      CDSet1PY_BOOK_1: TStringField;
      CDSet1PY_BNK_CD2: TStringField;
      CDSet1PY_BOOK_2: TStringField;
      CDSet1PYMT_BON: TBCDField;
      CDSet1DUTY_ALW: TBCDField;
      CDSet1JOB_ALW: TBCDField;
      CDSet1TRT_ALW: TBCDField;
      CDSet1PRTRT_ALW: TBCDField;
      CDSet1TECH_ALW: TBCDField;
      CDSet1MNTR_ALW: TBCDField;
      CDSet1SPEC_ALW: TBCDField;
      CDSet1AUDT_ALW: TBCDField;
      CDSet1SEC_ALW: TBCDField;
      CDSet1LDR_ALW: TBCDField;
      CDSet1FXMN_ALW: TBCDField;
      CDSet1LTERM_ALW: TBCDField;
      CDSet1LVSPRT_ALW: TBCDField;
      CDSet1MEAL_SPRT_M: TBCDField;
      CDSet1TRAF_SPRT_M: TBCDField;
      CDSet1FAMLY_ALW: TBCDField;
      CDSet1DNGR_ALW: TBCDField;
      CDSet1DWOO_ALW: TBCDField;
      CDSet1OTH1_ALW: TBCDField;
      CDSet1OTH2_ALW: TBCDField;
      CDSet1OTH3_ALW: TBCDField;
      CDSet1OTHER_PY1: TBCDField;
      CDSet1OTHER_PY2: TBCDField;
      CDSet1TEEN_FEE: TBCDField;
      CDSet1UNIV_SPRT: TBCDField;
      CDSet1PRMT_ALW: TBCDField;
      CDSet1HOLI_ALW: TBCDField;
      CDSet1OT_ALW: TBCDField;
      CDSet1NGT_ALW: TBCDField;
      CDSet1NNGT_ALW: TBCDField;
      CDSet1PTM_PTMPY: TBCDField;
      CDSet1PTM_OTPY: TBCDField;
      CDSet1BNS: TBCDField;
      CDSet1SPC_BNS: TBCDField;
      CDSet1PTRAIN_MN: TBCDField;
      CDSet1ATT_ALW: TBCDField;
      CDSet1INCNTIV: TBCDField;
      CDSet1NOREST_ALW: TBCDField;
      CDSet1PY_GATAX: TBCDField;
      CDSet1PY_TAX_D: TBCDField;
      CDSet1PY_FUND_MN: TBCDField;
      CDSet1PY_GATAX_C: TBCDField;
      CDSet1PY_RES_TAX: TBCDField;
      CDSet1BNS_GATAX: TBCDField;
      CDSet1BNS_TAX_D: TBCDField;
      CDSet1BNS_FUND_MN: TBCDField;
      CDSet1BNS_GATAX_C: TBCDField;
      CDSet1BNS_RES_TAX: TBCDField;
      CDSet1JAEH_SVG: TBCDField;
      CDSet1WKER_SVG: TBCDField;
      CDSet1RURAL_TAX: TBCDField;
      CDSet1EXEMPT: TBCDField;
      CDSet1TEACH_MN: TBCDField;
      CDSet1TEACH_LND: TBCDField;
      CDSet1NPEN_MONY: TBCDField;
      CDSet1CAREINS_MN: TBCDField;
      CDSet1VILBNK_RPY: TBCDField;
      CDSet1UNFEE_DED: TBCDField;
      CDSet1DON_DED: TBCDField;
      CDSet1LFUND_DED: TBCDField;
      CDSet1ASCN_DED: TBCDField;
      CDSet1HAMSU_DED: TBCDField;
      CDSet1PARKI_DED: TBCDField;
      CDSet1BNKLN_DED: TBCDField;
      CDSet1DONAT_MONY: TBCDField;
      CDSet1OTH_TENNIS: TBCDField;
      CDSet1OTH_DR: TBCDField;
      CDSet1OTH_INLAB: TBCDField;
      CDSet1OTH_INLAB1: TIntegerField;
      CDSet1OTH_INLAB2: TIntegerField;
      CDSet1OTH_INLAB3: TIntegerField;
      CDSet1OTH_D_MN1: TBCDField;
      CDSet1OTH_D_MN2: TBCDField;
      CDSet1DEPOSIT: TBCDField;
      CDSet1BOOK_MAGA: TBCDField;
      CDSet1EMP_INS: TBCDField;
      CDSet1INDI_INS: TBCDField;
      CDSet1D_MONY_SUM: TBCDField;
      CDSet1PY_T_SUM: TBCDField;
      CDSet1NETINCOM: TBCDField;
      CDSet1CREDIT_FS: TBCDField;
      CDSet1ONWTCH_MN: TBCDField;
      CDSet1TVAC_BON: TBCDField;
      CDSet1RSRCH_ALW: TBCDField;
      CDSet1NT_TEACH_S: TBCDField;
      CDSet1FX_EDU_S: TBCDField;
      CDSet1TEXT_RSRCH: TBCDField;
      CDSet1PROF_RSRCH: TBCDField;
      CDSet1PROF_DENBN: TBCDField;
      CDSet1TVAC_WKALW: TBCDField;
      CDSet1SP_C_ALW: TBCDField;
      CDSet1SP_P_ALW: TBCDField;
      CDSet1SP_E_ALW: TBCDField;
      CDSet1NORMAL_SAL: TBCDField;
      CDSet1OT_HOL_WK: TIntegerField;
      CDSet1OT_OVR_TM: TIntegerField;
      CDSet1OT_NGT_TM: TIntegerField;
      CDSet1OT_NORMAL: TIntegerField;
      CDSet1OT_TM1: TIntegerField;
      CDSet1OT_TM2: TIntegerField;
      CDSet1SERIALNO: TBCDField;
      CDSet1Calc_GATAX: TFloatField;
      CDSet1Calc_RES_TAX: TFloatField;
      CDSet1DEPT_CD: TStringField;
      CDSet1OT_TM3: TIntegerField;
      CDSet1TRA_SPRT_ALW: TBCDField;
      CDSet1COO_TRT_ALW: TBCDField;
      CDSet1RETCOM_D_MN: TBCDField;
      CDSet1RETCOM_ALW: TBCDField;
      CDSet1EM_DANG_ALW: TBCDField;
      CDSet1IM_DANG_ALW: TBCDField;
      QRShape13: TQRShape;
      QRLabel55: TQRLabel;
      qrdb_Normal_Sal: TQRDBText;
      QRLabel63: TQRLabel;
      QRLabel59: TQRLabel;
      QRLabel39: TQRLabel;
      QRLabel38: TQRLabel;
      QRLabel37: TQRLabel;
      QRLabel62: TQRLabel;
      QRLabel36: TQRLabel;
      QRLabel65: TQRLabel;
      QRLabel64: TQRLabel;
      QRLabel54: TQRLabel;
      QRLabel50: TQRLabel;
      QRLabel46: TQRLabel;
      QRLabel42: TQRLabel;
      QRLabel53: TQRLabel;
      QRLabel49: TQRLabel;
      QRLabel45: TQRLabel;
      QRLabel41: TQRLabel;
      lbl_G2: TQRLabel;
      QRLabel52: TQRLabel;
      QRLabel48: TQRLabel;
      QRLabel44: TQRLabel;
      QRLabel40: TQRLabel;
      lbl_G1: TQRLabel;
      QRLabel51: TQRLabel;
      QRLabel47: TQRLabel;
      QRLabel43: TQRLabel;
      QRLabel35: TQRLabel;
      lbl_T2: TQRLabel;
      QRLabel33: TQRLabel;
      QRLabel32: TQRLabel;
      QRLabel30: TQRLabel;
      QRLabel23: TQRLabel;
      QRLabel22: TQRLabel;
      QRLabel28: TQRLabel;
      lbl_T1: TQRLabel;
      QRLabel21: TQRLabel;
      QRLabel20: TQRLabel;
      QRLabel19: TQRLabel;
      QRLabel18: TQRLabel;
      QRLabel17: TQRLabel;
      QRLabel16: TQRLabel;
      QRLabel29: TQRLabel;
      QRLabel15: TQRLabel;
      QRLabel14: TQRLabel;
      QRLabel12: TQRLabel;
      QRLabel11: TQRLabel;
      QRLabel10: TQRLabel;
      QRLabel8: TQRLabel;
      QRLabel27: TQRLabel;
      QRLabel26: TQRLabel;
      QRLabel24: TQRLabel;
      QRLabel34: TQRLabel;
      QRLabel7: TQRLabel;
      QRLabel1: TQRLabel;
      QRShape28: TQRShape;
      QRShape27: TQRShape;
      QRShape26: TQRShape;
      QRShape2: TQRShape;
      QRShape7: TQRShape;
      QRLabel2: TQRLabel;
      QRLabel3: TQRLabel;
      QRLabel4: TQRLabel;
      QRLabel5: TQRLabel;
      QRLabel6: TQRLabel;
      QRShape5: TQRShape;
      QRShape6: TQRShape;
      QRShape10: TQRShape;
      QRShape11: TQRShape;
      QRLabel60: TQRLabel;
      G_1_1: TQRDBText;
      G_7_1: TQRDBText;
      G_5_1: TQRDBText;
      G_6_1: TQRDBText;
      G_5_2: TQRDBText;
      G_1_3: TQRDBText;
      G_2_3: TQRDBText;
      G_3_3: TQRDBText;
      G_4_3: TQRDBText;
      G_5_3: TQRDBText;
      G_1_4: TQRDBText;
      G_2_4: TQRDBText;
      G_5_4: TQRDBText;
      G_6_4: TQRDBText;
      QRDBText32: TQRDBText;
      QRDBText37: TQRDBText;
      G_3_4: TQRDBText;
      T_1_4: TQRDBText;
      T_2_1: TQRDBText;
      T_2_2: TQRDBText;
      T_2_3: TQRDBText;
      T_2_4: TQRDBText;
      T_3_1: TQRDBText;
      T_3_2: TQRDBText;
      T_3_3: TQRDBText;
      T_3_4: TQRDBText;
      T_4_1: TQRDBText;
      T_4_3: TQRDBText;
      T_4_4: TQRDBText;
      T_1_1: TQRExpr;
      T_1_2: TQRExpr;
      T_1_3: TQRExpr;
      QRShape14: TQRShape;
      QRShape15: TQRShape;
      QRShape9: TQRShape;
      QRExpr4: TQRExpr;
      QRExpr5: TQRExpr;
      qrlb_Comment: TQRLabel;
      QRShape8: TQRShape;
      QRShape12: TQRShape;
      QRShape16: TQRShape;
      QRShape23: TQRShape;
      QRImage1: TQRImage;
      G_7_2: TQRDBText;
      QRShape22: TQRShape;
      QRShape4: TQRShape;
      QRShape3: TQRShape;
      QRShape17: TQRShape;
      QRShape18: TQRShape;
      QRShape19: TQRShape;
      QRShape20: TQRShape;
      QRShape21: TQRShape;
      QRShape24: TQRShape;
      QRShape25: TQRShape;
      QRShape29: TQRShape;
      QRShape31: TQRShape;
      QRShape32: TQRShape;
      QRShape33: TQRShape;
      QRShape34: TQRShape;
      QRShape35: TQRShape;
      QRShape36: TQRShape;
      QRShape37: TQRShape;
      QRShape30: TQRShape;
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
      O_1: TQRDBText;
      O_3: TQRDBText;
      O_4: TQRDBText;
      G_1_2: TQRExpr;
      G_2_2: TQRExpr;
      G_3_1: TQRExpr;
      G_3_2: TQRExpr;
      G_2_1: TQRExpr;
      T_4_2: TQRDBText;
      T_5_2: TQRDBText;
      T_5_1: TQRDBText;
      QRLabel56: TQRLabel;
      QRLabel57: TQRLabel;
      lblThanks: TQRLabel;
      qrlb_Y: TQRLabel;
      QRLabel61: TQRLabel;
      qrlb_M: TQRLabel;
      dbtxt_ID: TQRDBText;
      dbtxt_Nm: TQRDBText;
      dbtxt_Cost: TQRDBText;
      dbtxt_JobNm: TQRDBText;
      exp_PosrkStep: TQRExpr;
      O_2: TQRExpr;
      QRLabel9: TQRLabel;
      QRLabel66: TQRLabel;
      QRLabel67: TQRLabel;
      QRLabel58: TQRLabel;
      QRLabel68: TQRLabel;
      QRLabel69: TQRLabel;
      QRLabel70: TQRLabel;
      QRDBText1: TQRDBText;
      QRLabel71: TQRLabel;
      QRDBText3: TQRDBText;
      QRLabel72: TQRLabel;
      QRDBText4: TQRDBText;
      QRExpr1: TQRExpr;
      QRShape1: TQRShape;
      QRLabel77: TQRLabel;
      QRLabel79: TQRLabel;
      QRLabel81: TQRLabel;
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
      QRDBText2: TQRDBText;
      QRShape58: TQRShape;
      QRLabel73: TQRLabel;
      QRDBText7: TQRDBText;
      QRLabel74: TQRLabel;
      QRDBText8: TQRDBText;
      QRDBText5: TQRDBText;
      QRDBText6: TQRDBText;
      QRDBText9: TQRDBText;
      QRLabel75: TQRLabel;
      QRDBText10: TQRDBText;
      QRLabel13: TQRLabel;
      QRLabel25: TQRLabel;
      QRLabel31: TQRLabel;
      QRDBText12: TQRDBText;
      QRDBText13: TQRDBText;
      QRDBText14: TQRDBText;
      QRDBText11: TQRDBText;
      QRLabel76: TQRLabel;
      QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    CDSet1UNFEE_MN: TBCDField;
      procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure DetailBand1AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure CDSet1CalcFields(DataSet: TDataSet);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GB2523R: TGB2523R;

implementation

uses GBDMT, GB2520T;

{$R *.DFM}

procedure TGB2523R.DetailBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   {메세지 출력 여부}
   if GB2520S.sField <> '' then
   begin
      if CDSet1.FieldByName(GB2520S.sField).Value > 0 then
         qrlb_Comment.Enabled := True
      else
         qrlb_Comment.Enabled := False;
   end;

   {지급 예비1 출력 여부}
   //if CDSet1OTHER_PY2.Value > 0 Then
   //  lbl_T1.Enabled := True
   //else
   //  lbl_T1.Enabled := False;

   {지급 예비2 출력 여부}
   //if CDSet1PROF_DENBN.Value > 0 Then
   //  lbl_T2.Enabled := True
   //else
   //  lbl_T2.Enabled := False;

   {공제 예비1 출력 여부}
 //  if CDSet1OTH_D_MN1.Value + CDSet1OTH_D_MN2.Value > 0 Then
 //    lbl_G1.Enabled := True
 //  else
 //    lbl_G1.Enabled := False;
end;

procedure TGB2523R.DetailBand1AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   if (QuickRep1.RecordNumber mod 2) = 0 then
      ChildBand1.Enabled := False
   else
      ChildBand1.Enabled := True;
end;

procedure TGB2523R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TGB2523R.CDSet1CalcFields(DataSet: TDataSet);
var
   nTemp: Double;
begin

      DataSet.FieldByName('Calc_GATAX').AsFloat := DataSet.FieldByName('PY_GATAX_C').AsFloat +
         DataSet.FieldByName('BNS_GATAX_C').AsFloat + DataSet.FieldByName('RETCOM_ALW').AsFloat;

      DataSet.FieldByName('Calc_RES_TAX').AsFloat := DataSet.FieldByName('PY_RES_TAX').AsFloat +
         DataSet.FieldByName('BNS_RES_TAX').AsFloat + DataSet.FieldByName('RETCOM_D_MN').AsFloat;

{
   if (DataSet.FieldByName('PY_GATAX_C').AsFloat + DataSet.FieldByName('BNS_GATAX_C').AsFloat) > 0 then
   begin
      DataSet.FieldByName('Calc_GATAX').AsFloat := DataSet.FieldByName('PY_GATAX_C').AsFloat +
         DataSet.FieldByName('BNS_GATAX_C').AsFloat + DataSet.FieldByName('RETCOM_ALW').AsFloat;
   end
   else
      DataSet.FieldByName('Calc_GATAX').AsFloat := DataSet.FieldByName('RETCOM_ALW').AsFloat;

   if (DataSet.FieldByName('PY_RES_TAX').AsFloat + DataSet.FieldByName('BNS_RES_TAX').AsFloat) > 0 then
      DataSet.FieldByName('Calc_RES_TAX').AsFloat := DataSet.FieldByName('PY_RES_TAX').AsFloat +
         DataSet.FieldByName('BNS_RES_TAX').AsFloat + DataSet.FieldByName('RETCOM_D_MN').AsFloat
   else
      DataSet.FieldByName('Calc_RES_TAX').AsFloat := DataSet.FieldByName('RETCOM_D_MN').AsFloat;
}
end;

end.

