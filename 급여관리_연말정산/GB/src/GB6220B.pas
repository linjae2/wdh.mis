unit GB6220B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, QuickRpt, Qrctrls, Db, DBClient, ADODB;

type
  TGB6220R = class(TForm)
    QuickRep1: TQuickRep;
    DetailBand1: TQRBand;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel13: TQRLabel;
    QRShape4: TQRShape;
    QRShape5: TQRShape;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRDBText5: TQRDBText;
    QRExpr3: TQRExpr;
    QRDBText16: TQRDBText;
    QRDBText20: TQRDBText;
    QRDBText27: TQRDBText;
    QRShape9: TQRShape;
    QRLabel50: TQRLabel;
    QRLabel51: TQRLabel;
    CDSet1: TADOQuery;
    CDSet1Lu_JikJong: TStringField;
    CDSet1Lu_JikGub: TStringField;
    CDSet1Lu_CostUntNm: TStringField;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel35: TQRLabel;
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
    QRGroup1: TQRGroup;
    QRBand1: TQRBand;
    QRLabel42: TQRLabel;
    QRLabel43: TQRLabel;
    QRLabel44: TQRLabel;
    QRLabel45: TQRLabel;
    QRLabel46: TQRLabel;
    QRLabel47: TQRLabel;
    QRLabel48: TQRLabel;
    QRLabel49: TQRLabel;
    QRLabel52: TQRLabel;
    QRLabel53: TQRLabel;
    QRExpr1: TQRExpr;
    QRShape1: TQRShape;
    QRLabel57: TQRLabel;
    SummaryBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRExpr2: TQRExpr;
    QRExpr8: TQRExpr;
    QRExpr18: TQRExpr;
    QRExpr26: TQRExpr;
    QRExpr31: TQRExpr;
    QRExpr38: TQRExpr;
    QRExpr39: TQRExpr;
    QRExpr43: TQRExpr;
    QRChildBand1: TQRChildBand;
    QRShape2: TQRShape;
    QRLabel58: TQRLabel;
    QRLabel59: TQRLabel;
    QRLabel60: TQRLabel;
    QRChildBand2: TQRChildBand;
    QRChildBand3: TQRChildBand;
    QRChildBand4: TQRChildBand;
    QRChildBand5: TQRChildBand;
    QRLabel61: TQRLabel;
    QRLabel62: TQRLabel;
    QRLabel63: TQRLabel;
    QRChildBand6: TQRChildBand;
    QRLabel64: TQRLabel;
    QRChildBand7: TQRChildBand;
    QRLabel65: TQRLabel;
    QRChildBand8: TQRChildBand;
    QRLabel66: TQRLabel;
    QRLabel67: TQRLabel;
    QRLabel68: TQRLabel;
    QRLabel69: TQRLabel;
    QRLabel70: TQRLabel;
    QRLabel71: TQRLabel;
    QRLabel72: TQRLabel;
    QRChildBand9: TQRChildBand;
    QRLabel75: TQRLabel;
    QRLabel74: TQRLabel;
    QRLabel78: TQRLabel;
    QRShape3: TQRShape;
    QRShape6: TQRShape;
    CDSet1RSRCH_ALW: TBCDField;
    CDSet1NT_TEACH_S: TBCDField;
    CDSet1LDR_ALW: TBCDField;
    CDSet1SP_C_ALW: TBCDField;
    CDSet1SP_P_ALW: TBCDField;
    QRLabel73: TQRLabel;
    QRLabel79: TQRLabel;
    QRLabel54: TQRLabel;
    CDSet1UNFEE_MN: TBCDField;
    QRShape7: TQRShape;
    QRLabel81: TQRLabel;
    QRLabel82: TQRLabel;
    QRLabel76: TQRLabel;
    CDSet1OTH5_ALW: TBCDField;
    CDSet1FAMLY_ALW: TBCDField;
    QRExpr44: TQRExpr;
    QRDBText2: TQRDBText;
    QRExpr4: TQRExpr;
    QRLabel15: TQRLabel;
    QRExpr5: TQRExpr;
    procedure PageHeaderBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB6220R: TGB6220R;

implementation

{$R *.DFM}

uses GBDMT,mutils;

procedure TGB6220R.PageHeaderBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  nHeight : Byte;
begin

end;

end.
