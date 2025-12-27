unit GB6011B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, QuickRpt, Qrctrls, Db, DBClient, ADODB;

type
  TGB6011R = class(TForm)
    QuickRep1: TQuickRep;
    DetailBand1: TQRBand;
    PageHeaderBand1: TQRBand;
    QRDBText5: TQRDBText;
    QRExpr3: TQRExpr;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRDBText15: TQRDBText;
    QRDBText16: TQRDBText;
    QRDBText17: TQRDBText;
    QRDBText18: TQRDBText;
    QRDBText20: TQRDBText;
    QRDBText22: TQRDBText;
    QRDBText23: TQRDBText;
    QRDBText24: TQRDBText;
    QRDBText25: TQRDBText;
    QRDBText26: TQRDBText;
    QRDBText27: TQRDBText;
    QRDBText28: TQRDBText;
    QRDBText29: TQRDBText;
    QRDBText30: TQRDBText;
    QRDBText31: TQRDBText;
    QRDBText32: TQRDBText;
    QRDBText33: TQRDBText;
    QRDBText34: TQRDBText;
    QRShape9: TQRShape;
    QRLabel50: TQRLabel;
    QRLabel51: TQRLabel;
    CDSet1: TADOQuery;
    QRDBText35: TQRDBText;
    QRGroup1: TQRGroup;
    QRBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRBand2: TQRBand;
    QRExpr1: TQRExpr;
    QRLabel57: TQRLabel;
    QRExpr43: TQRExpr;
    QRExpr2: TQRExpr;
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
    QRExpr26: TQRExpr;
    QRExpr27: TQRExpr;
    QRExpr28: TQRExpr;
    QRExpr29: TQRExpr;
    QRExpr31: TQRExpr;
    QRExpr32: TQRExpr;
    QRExpr33: TQRExpr;
    QRExpr34: TQRExpr;
    QRExpr35: TQRExpr;
    QRExpr36: TQRExpr;
    QRExpr38: TQRExpr;
    QRExpr39: TQRExpr;
    QRExpr40: TQRExpr;
    QRExpr41: TQRExpr;
    QRExpr42: TQRExpr;
    QRDBText11: TQRDBText;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel13: TQRLabel;
    ChildBand2: TQRChildBand;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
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
    QRLabel36: TQRLabel;
    QRLabel37: TQRLabel;
    QRLabel38: TQRLabel;
    QRLabel39: TQRLabel;
    QRLabel40: TQRLabel;
    QRLabel41: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel76: TQRLabel;
    QRLabel77: TQRLabel;
    QRLabel86: TQRLabel;
    QRLabel35: TQRLabel;
    QRLabel99: TQRLabel;
    QRLabel101: TQRLabel;
    QRLabel102: TQRLabel;
    QRDBText37: TQRDBText;
    QRDBText38: TQRDBText;
    QRDBText39: TQRDBText;
    QRDBText40: TQRDBText;
    CDSet1ID: TStringField;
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
    CDSet1RSRCH_ALW: TBCDField;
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
    CDSet1NT_TEACH_S: TBCDField;
    CDSet1LDR_ALW: TBCDField;
    CDSet1EDIT_DT: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet1COST_UNT_NAME: TStringField;
    CDSet1JOBTYPE_NAME: TStringField;
    CDSet1POSRK_NAME: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1PYSTEP: TStringField;
    QRExpr46: TQRExpr;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRShape1: TQRShape;
    QRBand3: TQRBand;
    QRLabel61: TQRLabel;
    QRShape2: TQRShape;
    QRLabel8: TQRLabel;
    QRExpr47: TQRExpr;
    QRExpr48: TQRExpr;
    QRShape3: TQRShape;
    QRGroup2: TQRGroup;
    QRShape4: TQRShape;
    QRExpr44: TQRExpr;
    QRExpr45: TQRExpr;
    QRExpr49: TQRExpr;
    CDSet1SP_P_ALW: TBCDField;
    CDSet1SP_C_ALW: TBCDField;
    QRLabel9: TQRLabel;
    QRLabel11: TQRLabel;
    QRDBText19: TQRDBText;
    QRDBText21: TQRDBText;
    QRExpr30: TQRExpr;
    QRExpr37: TQRExpr;
    procedure QRGroup1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB6011R: TGB6011R;

implementation

{$R *.DFM}

uses GBDMT,mutils;

procedure TGB6011R.QRGroup1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if Not self.QuickRep1.DataSet.Bof then
    Self.QuickRep1.NewPage;
end;

end.
