unit GB1200B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db, DBClient, ADODB;

type
  TGB1200R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    DetailBand1: TQRBand;
    qrdbtx_Id: TQRDBText;
    qrdbtx_Nm: TQRDBText;
    qrdbtx_Jobtype_Cd: TQRDBText;
    qrdbtx_New_Pystep: TQRDBText;
    QRDBText3: TQRDBText;
    qrdbtx_CostNm: TQRDBText;
    qrdbtx_Cu_Duty_Cd: TQRDBText;
    DS1: TDataSource;
    qrdbtx_Posrk_Cd: TQRDBText;
    qrdbtx_Old_Pystep: TQRDBText;
    QRDBText1: TQRDBText;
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
    QRDBText28: TQRDBText;
    QRDBText29: TQRDBText;
    QRDBText30: TQRDBText;
    QRDBText31: TQRDBText;
    QRDBText32: TQRDBText;
    QRDBText33: TQRDBText;
    QRDBText35: TQRDBText;
    QRDBText36: TQRDBText;
    QRDBText37: TQRDBText;
    QRDBText38: TQRDBText;
    QRDBText39: TQRDBText;
    QRDBText40: TQRDBText;
    QRDBText41: TQRDBText;
    QRDBText42: TQRDBText;
    QRDBText43: TQRDBText;
    QRDBText44: TQRDBText;
    QRDBText45: TQRDBText;
    QRDBText46: TQRDBText;
    QRDBText47: TQRDBText;
    QRDBText48: TQRDBText;
    qrdbtx_Bnk_Nm: TQRDBText;
    QRDBText50: TQRDBText;
    QRShape2: TQRShape;
    QRLabel14: TQRLabel;
    QRLabel1: TQRLabel;
    qrlb_Y_M: TQRLabel;
    QRLabel2: TQRLabel;
    qrlb_Sequence: TQRLabel;
    QRLabel67: TQRLabel;
    QRLabel68: TQRLabel;
    qrlb_Date: TQRLabel;
    qrlb_Page: TQRLabel;
    QRSysData_Page: TQRSysData;
    qrlb_Sysdate: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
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
    QRLabel49: TQRLabel;
    QRLabel50: TQRLabel;
    QRLabel51: TQRLabel;
    QRLabel52: TQRLabel;
    QRLabel53: TQRLabel;
    QRLabel54: TQRLabel;
    QRLabel55: TQRLabel;
    QRLabel56: TQRLabel;
    QRLabel57: TQRLabel;
    QRLabel58: TQRLabel;
    QRLabel59: TQRLabel;
    QRLabel60: TQRLabel;
    QRLabel61: TQRLabel;
    QRLabel62: TQRLabel;
    QRLabel63: TQRLabel;
    QRLabel64: TQRLabel;
    QRLabel65: TQRLabel;
    QRShape1: TQRShape;
    QRShape3: TQRShape;
    PageFooterBand1: TQRBand;
    QRLabel18: TQRLabel;
    QRShape5: TQRShape;
    QRShape7: TQRShape;
    QRDBText34: TQRDBText;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    CDSet1: TADOQuery;
    CDSet1Lu_RinsuCp: TStringField;
    CDSet1JOBTYPE1_CD: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1JOBTYPE_NM: TStringField;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1SSN: TStringField;
    CDSet1IN_HOSPI_DT: TStringField;
    CDSet1RET_DT: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1NEW_PYSTEP: TStringField;
    CDSet1OLD_PYSTEP: TStringField;
    CDSet1SPSE: TStringField;
    CDSet1CU_DUTY_CD: TStringField;
    CDSet1TECH_ALWCD: TStringField;
    CDSet1MNTR_ALWCD: TStringField;
    CDSet1SPEC_ALWCD: TStringField;
    CDSet1AUDT_ALWCD: TStringField;
    CDSet1SEC_ALWCD: TStringField;
    CDSet1LDR_ALWCD: TStringField;
    CDSet1FXMN_ALWCD: TStringField;
    CDSet1DNGR_ALWCD: TStringField;
    CDSet1OTH1_ALWCD: TStringField;
    CDSet1OTH2_ALWCD: TStringField;
    CDSet1OTH3_ALWCD: TStringField;
    CDSet1PRMT_ALWCD: TStringField;
    CDSet1UNFEE_DEDCD: TStringField;
    CDSet1DON_DEDCD: TStringField;
    CDSet1LFUND_DEDCD: TStringField;
    CDSet1ASCN_DEDCD: TStringField;
    CDSet1HAMSU_DEDCD: TStringField;
    CDSet1PARKI_DEDCD: TStringField;
    CDSet1BNKLN_DEDCD: TStringField;
    CDSet1OTH1_DEDCD: TStringField;
    CDSet1OTH2_DEDCD: TStringField;
    CDSet1OTH3_DEDCD: TStringField;
    CDSet1WK_CUT_CLS: TStringField;
    CDSet1WK_SIC_CLS: TStringField;
    CDSet1WK_SUS_CLS: TStringField;
    CDSet1WK_ABS_CLS: TStringField;
    CDSet1WK_PA_CLS: TStringField;
    CDSet1WK_SSP_CLS: TStringField;
    CDSet1WK_OTH1: TStringField;
    CDSet1OT_HOL_WK: TIntegerField;
    CDSet1OT_OVR_TM: TIntegerField;
    CDSet1OT_NGT_TM: TIntegerField;
    CDSet1OT_NORMAL: TIntegerField;
    CDSet1OT_PTM_WTM: TIntegerField;
    CDSet1OT_PTM_OTM: TIntegerField;
    CDSet1NPEN_MONY: TFloatField;
    CDSet1TEACH_MN: TFloatField;
    CDSet1OTH_D_MN1: TFloatField;
    CDSet1OTH_D_MN2: TFloatField;
    CDSet1OTH_PY: TFloatField;
    CDSet1TEACH_LND: TFloatField;
    CDSet1TEEN_FEE: TFloatField;
    CDSet1UNIV_FEE: TFloatField;
    CDSet1PY_BOOK_1: TStringField;
    CDSet1RINSU_CP: TStringField;
    CDSet1CAREINS_NO: TStringField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB1200R: TGB1200R;

implementation

uses GBDMT;

{$R *.DFM}

procedure TGB1200R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

end.
