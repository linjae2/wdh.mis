unit GB3201B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db, ADODB;

type
  TGB3201R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRShape2: TQRShape;
    QRLabel14: TQRLabel;
    qrlb_Date: TQRLabel;
    qrlb_Page: TQRLabel;
    QRSysData_Page: TQRSysData;
    QRLabel1: TQRLabel;
    qrlb_Y_M_F: TQRLabel;
    qrlb_Sysdate: TQRLabel;
    DetailBand1: TQRBand;
    PageFooterBand1: TQRBand;
    QRLabel18: TQRLabel;
    QRBand2: TQRBand;
    QRLabel10: TQRLabel;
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
    QRDBText16: TQRDBText;
    QRDBText17: TQRDBText;
    QRDBText18: TQRDBText;
    QRDBText19: TQRDBText;
    QRDBText20: TQRDBText;
    QRDBText21: TQRDBText;
    QRDBText22: TQRDBText;
    QRDBText23: TQRDBText;
    QRDBText24: TQRDBText;
    QRDBText25: TQRDBText;
    QRDBText26: TQRDBText;
    QRDBText27: TQRDBText;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    QRExpr11: TQRExpr;
    QRExpr12: TQRExpr;
    QRExpr13: TQRExpr;
    QRExpr14: TQRExpr;
    QRExpr15: TQRExpr;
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
    qrlb_Y_M_T: TQRLabel;
    QRDBText28: TQRDBText;
    QRExpr28: TQRExpr;
    QRLabel41: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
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
    QRLabel37: TQRLabel;
    QRLabel38: TQRLabel;
    QRLabel39: TQRLabel;
    QRLabel40: TQRLabel;
    QRShape1: TQRShape;
    QRShape3: TQRShape;
    QRLabel4: TQRLabel;
    QRDBText29: TQRDBText;
    QRShape4: TQRShape;
    QRShape5: TQRShape;
    QRExpr29: TQRExpr;
    QRShape6: TQRShape;
    QRShape7: TQRShape;
    QRGroup1: TQRGroup;
    GroupFooter: TQRBand;
    QRLabel42: TQRLabel;
    QRExpr30: TQRExpr;
    QRExpr31: TQRExpr;
    QRExpr32: TQRExpr;
    QRExpr33: TQRExpr;
    QRExpr34: TQRExpr;
    QRExpr35: TQRExpr;
    QRExpr36: TQRExpr;
    QRExpr37: TQRExpr;
    QRExpr38: TQRExpr;
    QRExpr39: TQRExpr;
    QRExpr40: TQRExpr;
    QRExpr41: TQRExpr;
    QRExpr42: TQRExpr;
    QRExpr43: TQRExpr;
    QRExpr44: TQRExpr;
    QRExpr45: TQRExpr;
    QRExpr46: TQRExpr;
    QRExpr47: TQRExpr;
    QRExpr48: TQRExpr;
    QRExpr49: TQRExpr;
    QRExpr50: TQRExpr;
    QRExpr51: TQRExpr;
    QRExpr52: TQRExpr;
    QRExpr53: TQRExpr;
    QRExpr54: TQRExpr;
    QRShape8: TQRShape;
    QRShape9: TQRShape;
    QRExpr56: TQRExpr;
    QRLabel43: TQRLabel;
    qrlb_Cost: TQRLabel;
    QRExpr26: TQRExpr;
    QRExpr27: TQRExpr;
    QRDBText30: TQRDBText;
    QRDBText31: TQRDBText;
    QRDBText32: TQRDBText;
    QRDBText33: TQRDBText;
    QRExpr55: TQRExpr;
    QRExpr57: TQRExpr;
    QRExpr58: TQRExpr;
    QRExpr59: TQRExpr;
    QRExpr60: TQRExpr;
    QRExpr61: TQRExpr;
    QRExpr62: TQRExpr;
    QRExpr63: TQRExpr;
    QRLabel44: TQRLabel;
    SD1: TDataSource;
    CDSet1: TADOQuery;
    StringField1: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1JOBNAME: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1PYMT_HUND: TBCDField;
    CDSet1PYMT_BON: TBCDField;
    CDSet1DUTY_ALW: TBCDField;
    CDSet1JOB_ALW: TBCDField;
    CDSet1TRT_ALW: TBCDField;
    CDSet1PRTRT_ALW: TBCDField;
    CDSet1ONWTCH_MN: TBCDField;
    CDSet1BNS_TOT: TBCDField;
    CDSet1TECH_MNTR_TOT: TBCDField;
    CDSet1STAR_TOT: TBCDField;
    CDSet1LVSPRT_ALW: TBCDField;
    CDSet1LTERM_ALW: TBCDField;
    CDSet1MNTR_ALW: TBCDField;
    CDSet1JESU_TOT: TBCDField;
    CDSet1FAMLY_ALW: TBCDField;
    CDSet1DNGR_ALW: TBCDField;
    CDSet1HOLI_ALW: TBCDField;
    CDSet1OT_FXMN_TOT: TBCDField;
    CDSet1NGT_TOT: TBCDField;
    CDSet1PY_PEOPLE: TBCDField;
    CDSet1MEAL_SPRT_M: TBCDField;
    CDSet1TRAF_SPRT_M: TBCDField;
    CDSet1TEEN_UNIV_TOT: TBCDField;
    CDSet1PTRAIN_MN: TBCDField;
    CDSet1INCNTIV: TBCDField;
    CDSet1BOKRI_TOT: TBCDField;
    CDSet1TVAC_BON: TBCDField;
    CDSet1RSRCH_ALW: TBCDField;
    CDSet1NT_TEACH_S: TBCDField;
    CDSet1FX_EDU_S: TBCDField;
    CDSet1TEXT_RSRCH: TBCDField;
    CDSet1IMSANG_TOT: TBCDField;
    procedure QRGroup1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB3201R: TGB3201R;

implementation

uses GBDMT, GB3200T;

{$R *.DFM}

procedure TGB3201R.QRGroup1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
//  if Length(GB3200S.dblcbx_CostNm.Text) > 0 then {입력부서에 값이 있으면}
  if Length(GB3200S.cbx_CostNm.Text) > 0 then {입력부서에 값이 있으면}
  begin
    QRGroup1.ForceNewColumn := False;
    QRGroup1.ReprintOnNewPage := False;
    GroupFooter.Height := 0;
  end;

  qrlb_Cost.Caption := CDset1.Fields.Fields[0].AsString
end;

procedure TGB3201R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

end.
