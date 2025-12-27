unit GB5431B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db,  ADODB;

type
  TGB5431R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel3: TQRLabel;
    DetailBand1: TQRBand;
    QRShape2: TQRShape;
    QRLabel1: TQRLabel;
    qrlb_YYYY: TQRLabel;
    QRLabel13: TQRLabel;
    qrlb_Sequence: TQRLabel;
    qrlb_Date: TQRLabel;
    qrlb_Page: TQRLabel;
    QRSysData_Page: TQRSysData;
    qrlb_Sysdate: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel19: TQRLabel;
    QRShape1: TQRShape;
    QRLabel10: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRShape3: TQRShape;
    PageFooterBand1: TQRBand;
    SummaryBand1: TQRBand;
    QRShape5: TQRShape;
    QRLabel18: TQRLabel;
    QRShape6: TQRShape;
    DS1: TDataSource;
    qrlb_Adjmt_Dt: TQRLabel;
    qrdbtx_JobtypeCd: TQRDBText;
    qrdbtx_Id: TQRDBText;
    qrdbtx_Nm: TQRDBText;
    qrdbtx_Ssn: TQRDBText;
    qrdbtx_Seq: TQRDBText;
    qrdbtx_Book1: TQRDBText;
    qrdbtx_Wkincm_Mn: TQRDBText;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    qrdbtx_Gap_Jitax: TQRDBText;
    qrdbtx_Gap_Jrtax: TQRDBText;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    QRLabel4: TQRLabel;
    QRShape4: TQRShape;
    QRExpr8: TQRExpr;
    QRExpr9: TQRExpr;
    CDSet1: TADOQuery;
    CDSet1Ca_Serial: TStringField;
    CDSet1ID: TStringField;
    CDSet1ADJMT_DT: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1JOBTYPE1_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1NEW_PYSTEP: TStringField;
    CDSet1OLD_PYSTEP: TStringField;
    CDSet1CU_DUTY_CD: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1ADDR_ZIP: TStringField;
    CDSet1ADDR2: TStringField;
    CDSet1ADDR: TStringField;
    CDSet1IN_HOSPI_DT: TStringField;
    CDSet1SPSE: TStringField;
    CDSet1DTAX_SPRT: TIntegerField;
    CDSet1SPRT: TIntegerField;
    CDSet1ROLD_SPRT: TIntegerField;
    CDSet1CRIPPLE: TIntegerField;
    CDSet1F_HUSEH: TStringField;
    CDSet1BRNGUP: TStringField;
    CDSet1WOMAN_D_CLS: TStringField;
    CDSet1SPARE_1: TFloatField;
    CDSet1SPARE_2: TFloatField;
    CDSet1NOW_PY_SUM: TFloatField;
    CDSet1NOW_B_SUM: TFloatField;
    CDSet1PRE_PY_SUM: TFloatField;
    CDSet1PRE_B_SUM: TFloatField;
    CDSet1PRE_PY_SUM1: TFloatField;
    CDSet1PRE_B_SUM2: TFloatField;
    CDSet1YMVAC_ALW: TFloatField;
    CDSet1ATT_ALW: TFloatField;
    CDSet1OTH_NTAX: TFloatField;
    CDSet1WKINCM: TFloatField;
    CDSet1INSMONY_D: TFloatField;
    CDSet1MEDMONY_D: TFloatField;
    CDSet1EDUMONY_D: TFloatField;
    CDSet1HOUSE_FUND: TFloatField;
    CDSet1WKINCM_D: TFloatField;
    CDSet1OUTGO_D: TFloatField;
    CDSet1SPARE2_D: TFloatField;
    CDSet1WKINCM_MN: TFloatField;
    CDSet1SUM_ST_D: TFloatField;
    CDSet1SPACE: TFloatField;
    CDSet1BASE_D: TFloatField;
    CDSet1SPSE_D: TFloatField;
    CDSet1FAMILY_D: TFloatField;
    CDSet1HDC_D: TFloatField;
    CDSet1SPACE2: TFloatField;
    CDSet1SPACE3: TFloatField;
    CDSet1ROLD_D: TFloatField;
    CDSet1WOMAN_D: TFloatField;
    CDSet1BRNGUP_D: TFloatField;
    CDSet1RARE_D: TFloatField;
    CDSet1PEN_SVG_D: TFloatField;
    CDSet1GAP_IC_MN: TFloatField;
    CDSet1TAXST_MN: TFloatField;
    CDSet1COMPUT_TAX: TFloatField;
    CDSet1FR_PY_TAX: TFloatField;
    CDSet1WK_TAX_D: TFloatField;
    CDSet1SVG_TAX_DM: TFloatField;
    CDSet1HOUSE_LOAN: TFloatField;
    CDSet1FR_WK_D: TFloatField;
    CDSet1STOSVG_D: TFloatField;
    CDSet1TAX_DCNT: TFloatField;
    CDSet1TAX_S1: TFloatField;
    CDSet1TAX_S2: TFloatField;
    CDSet1OTH_TAX_D: TFloatField;
    CDSet1TAX_D_SUM: TFloatField;
    CDSet1INCM_DCSN: TFloatField;
    CDSet1DC_SPC_TAX: TFloatField;
    CDSet1DC_R_TAX: TFloatField;
    CDSet1NOW_JITAX: TFloatField;
    CDSet1NOW_JSTAX: TFloatField;
    CDSet1NOW_JRTAX: TFloatField;
    CDSet1PRE_JITAX: TFloatField;
    CDSet1PRE_JSTAX: TFloatField;
    CDSet1PRE_JRTAX: TFloatField;
    CDSet1GAP_JITAX: TFloatField;
    CDSet1GAP_JSTAX: TFloatField;
    CDSet1GAP_JRTAX: TFloatField;
    CDSet1LST_SAL: TFloatField;
    CDSet1SPARE1: TFloatField;
    CDSet1SPARE2: TFloatField;
    CDSet1EDIT_DT: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet1PY_BOOK_1: TStringField;
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB5431R: TGB5431R;

implementation

uses GBDMT;

{$R *.DFM}

procedure TGB5431R.CDSet1CalcFields(DataSet: TDataSet);
begin
  with DataSet do
  begin
  if RecNo > 0 then
    FieldByName('Ca_Serial').Value := RecNo
  else
    FieldByName('Ca_Serial').Value := RecordCount + 1;
  end;
end;

procedure TGB5431R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

end.
