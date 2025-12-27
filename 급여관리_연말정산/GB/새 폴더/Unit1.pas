unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, QuickRpt, QRCtrls, DB, ADODB, ExtCtrls;

type
  TForm1 = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRLabel50: TQRLabel;
    QRLabel51: TQRLabel;
    QRShape9: TQRShape;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRShape4: TQRShape;
    QRShape5: TQRShape;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRShape6: TQRShape;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRShape7: TQRShape;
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
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRShape8: TQRShape;
    QRShape10: TQRShape;
    QRShape11: TQRShape;
    QRShape12: TQRShape;
    QRShape13: TQRShape;
    QRShape14: TQRShape;
    QRShape15: TQRShape;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel31: TQRLabel;
    QRLabel32: TQRLabel;
    QRLabel33: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabel35: TQRLabel;
    QRLabel36: TQRLabel;
    QRShape16: TQRShape;
    QRLabel37: TQRLabel;
    QRLabel38: TQRLabel;
    QRLabel39: TQRLabel;
    QRShape17: TQRShape;
    QRLabel40: TQRLabel;
    QRLabel41: TQRLabel;
    QRLabel76: TQRLabel;
    QRLabel42: TQRLabel;
    QRLabel43: TQRLabel;
    QRLabel44: TQRLabel;
    QRLabel45: TQRLabel;
    QRLabel46: TQRLabel;
    QRLabel47: TQRLabel;
    QRLabel48: TQRLabel;
    CDSet1: TADOQuery;
    CDSet1Lu_JikJong: TStringField;
    CDSet1Lu_JikGub: TStringField;
    CDSet1Lu_CostUntNm: TStringField;
    CDSet1ID: TStringField;
    CDSet1RET_DT: TStringField;
    CDSet1ADJMT_DT: TStringField;
    CDSet1PY_YM: TStringField;
    CDSet1BASIC_PY: TBCDField;
    CDSet1DUTY_ALW: TBCDField;
    CDSet1JOB_ALW: TBCDField;
    CDSet1TECH_ALW: TBCDField;
    CDSet1LTERM_ALW: TBCDField;
    CDSet1MNTR_ALW: TBCDField;
    CDSet1AUDT_ALW: TBCDField;
    CDSet1NNGT_ALW: TBCDField;
    CDSet1COO_TRT_ALW: TBCDField;
    CDSet1OTH2_ALW: TBCDField;
    CDSet1DWOO_ALW: TBCDField;
    CDSet1SPEC_ALW: TBCDField;
    CDSet1DNGR_ALW: TBCDField;
    CDSet1TRAF_SPRT_M: TBCDField;
    CDSet1TRT_ALW: TBCDField;
    CDSet1PRTRT_ALW: TBCDField;
    CDSet1MEAL_SPRT_M: TBCDField;
    CDSet1LVSPRT_ALW: TBCDField;
    CDSet1FXMN_ALW: TBCDField;
    CDSet1HOLI_ALW: TBCDField;
    CDSet1OT_ALW: TBCDField;
    CDSet1NGT_ALW: TBCDField;
    CDSet1OTH_D_MN2: TBCDField;
    CDSet1PROF_RSRCH: TBCDField;
    CDSet1BNS: TBCDField;
    CDSet1NOREST_ALW: TBCDField;
    CDSet1SPC_BNS: TBCDField;
    CDSet1PTRAIN_MN: TBCDField;
    CDSet1ATT_ALW: TBCDField;
    CDSet1TVAC_BON: TBCDField;
    CDSet1FX_EDU_S: TBCDField;
    CDSet1NPEN_DCSN: TBCDField;
    CDSet1OTH1_ALW: TBCDField;
    CDSet1TEXT_RSRCH: TBCDField;
    CDSet1EDIT_DT: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet1RSRCH_ALW: TBCDField;
    CDSet1NT_TEACH_S: TBCDField;
    CDSet1LDR_ALW: TBCDField;
    CDSet1SP_C_ALW: TBCDField;
    CDSet1SP_P_ALW: TBCDField;
    CDSet1UNFEE_MN: TBCDField;
    CDSet1MID_RET_DT2: TStringField;
    CDSet1RET_REL2: TBCDField;
    CDSet1OTH5_ALW: TBCDField;
    CDSet1FAMLY_ALW: TBCDField;
    DetailBand1: TQRBand;
    QRDBText5: TQRDBText;
    QRExpr3: TQRExpr;
    QRDBText16: TQRDBText;
    QRDBText20: TQRDBText;
    QRDBText27: TQRDBText;
    QRDBText30: TQRDBText;
    QRDBText1: TQRDBText;
    QRExpr44: TQRExpr;
    QRGroup1: TQRGroup;
    QRLabel74: TQRLabel;
    QRLabel78: TQRLabel;
    QRBand2: TQRBand;
    QRExpr1: TQRExpr;
    QRShape18: TQRShape;
    QRLabel57: TQRLabel;
    QRExpr43: TQRExpr;
    QRDBText2: TQRDBText;
    QRExpr2: TQRExpr;
    SummaryBand1: TQRBand;
    QRExpr4: TQRExpr;
    QRExpr8: TQRExpr;
    QRExpr18: TQRExpr;
    QRExpr26: TQRExpr;
    QRExpr31: TQRExpr;
    QRExpr38: TQRExpr;
    QRExpr39: TQRExpr;
    QRShape19: TQRShape;
    QRChildBand1: TQRChildBand;
    QRShape20: TQRShape;
    QRLabel58: TQRLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

end.
