unit GB9040B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db, DBClient, Grids, DBGrids, ADODB;

type
  TGB9040R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRShape2: TQRShape;
    QRLabel14: TQRLabel;
    QRLabel1: TQRLabel;
    qrlb_YY: TQRLabel;
    QRLabel64: TQRLabel;
    qrlb_Sequence: TQRLabel;
    QRExpr3: TQRExpr;
    qrband_summary: TQRBand;
    QRLabel67: TQRLabel;
    QRExpr27: TQRExpr;
    QRGroup1: TQRGroup;
    QRBand1: TQRBand;
    DetailBand1: TQRBand;
    qrdbtx_Id: TQRDBText;
    qrdbtx_Nm: TQRDBText;
    QRDBText56: TQRDBText;
    QRDBText58: TQRDBText;
    QRLabel68: TQRLabel;
    QRExpr68: TQRExpr;
    QRExpr83: TQRExpr;
    QRLabel4: TQRLabel;
    QRLabel6: TQRLabel;
    qrlbTitle: TQRLabel;
    lblTitle: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRDBText1: TQRDBText;
    QRLabel7: TQRLabel;
    QRDBText2: TQRDBText;
    QRLabel8: TQRLabel;
    QRDBText3: TQRDBText;
    QRLabel9: TQRLabel;
    QRDBText4: TQRDBText;
    QRLabel10: TQRLabel;
    QRDBText5: TQRDBText;
    QRLabel11: TQRLabel;
    QRShape3: TQRShape;
    QRShape1: TQRShape;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    PageFooterBand1: TQRBand;
    QRLabel18: TQRLabel;
    QRShape4: TQRShape;
    QRShape7: TQRShape;
    QRShape8: TQRShape;
    QRSysData1: TQRSysData;
    QRLabel5: TQRLabel;
    qrlb_Date: TQRLabel;
    qrlb_Page: TQRLabel;
    QRSysData_Page: TQRSysData;
    qrlb_Sysdate: TQRLabel;
    CDSet1: TADOQuery;
    CDSet1Lu_CostUntNm: TStringField;
    CDSet1Lu_JobNm: TStringField;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1JOBTYPE_NM: TStringField;
    CDSet1JOBTYPE1_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1NEW_PYSTEP: TStringField;
    CDSet1OLD_PYSTEP: TStringField;
    CDSet1CU_DUTY_CD: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1IN_HOSPI_DT: TStringField;
    CDSet1RET_DT: TStringField;
    CDSet1SERIALNO: TBCDField;
    CDSet1DEPT_NM: TStringField;
    CDSet1PY_YM: TStringField;
    CDSet1PYMT_HUND: TBCDField;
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
    procedure FormCreate(Sender: TObject);
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QRGroup1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB9040R: TGB9040R;

implementation

uses GBDMT, GB9040T ;

{$R *.DFM}

procedure TGB9040R.FormCreate(Sender: TObject);
begin
     QRGroup1.Height := 0; {디자인시 보이던 것을 실행시는 안 보이게}
     if GBDMS.CDSet005.Active = False then GBDMS.CDSet005.Active := True;
     if GBDMS.CDSet098.Active = False then GBDMS.CDSet098.Active := True;
end;

procedure TGB9040R.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  QRGroup1.Height := 0;

  if Not ((GB9040S.pn_Seq1.Caption = GB9040S.cbx_Jobtype_Cd.Caption) or
          (GB9040S.pn_Seq1.Caption = GB9040S.cbx_Cost_Unt_Cd.Caption)) Then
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

    if GB9040S.pn_Seq1.Caption = GB9040S.cbx_Jobtype_Cd.Caption Then
    begin
      QRGroup1.Expression := 'JOBTYPE_CD'; {직종}
      qrlbTitle.Caption := '직    종 :';
    end
    else if GB9040S.pn_Seq1.Caption = GB9040S.cbx_Cost_Unt_Cd.Caption Then
    begin
      QRGroup1.Expression := 'COST_UNT_CD'; {부서}
      qrlbTitle.Caption := '회계단위 :';
    end;
    qrlbTitle.Repaint;
  end;
end;

procedure TGB9040R.QRGroup1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if GB9040S.pn_Seq1.Caption = GB9040S.cbx_Jobtype_Cd.Caption Then
    lblTitle.Caption := CDSet1Lu_JobNm.Value
  else if GB9040S.pn_Seq1.Caption = GB9040S.cbx_Cost_Unt_Cd.Caption Then
    lblTitle.Caption := CDSet1Lu_CostUntNm.Value;
    lblTitle.Refresh;
end;

procedure TGB9040R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action:=caFree;
end;

procedure TGB9040R.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
     if GBDMS.CDSet005.Active = True then GBDMS.CDSet005.Active := False;
     if GBDMS.CDSet098.Active = True then GBDMS.CDSet098.Active := False;
end;

end.
