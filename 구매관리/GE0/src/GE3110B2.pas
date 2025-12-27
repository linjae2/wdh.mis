unit GE3110B2;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db,    ADODB ;

type
  TGE3110R2 = class(TForm)
    CDSet1: TADOQuery;
    CDSet1CNSLT_NO: TStringField;
    CDSet1A_CNSLT_CLS: TStringField;
    CDSet1A_DEPT_CD: TStringField;
    CDSet1A_YR: TStringField;
    CDSet1A_SEQ: TIntegerField;
    CDSet1A_OCC_WRK_DTE: TStringField;
    CDSet1A_EXP_NM: TStringField;
    CDSet1A_PURPOSE: TStringField;
    CDSet1A_REM: TStringField;
    CDSet1A_CONT_WAY_CD: TStringField;
    CDSet1A_NAT_CLS: TStringField;
    CDSet1A_TOT_MONY: TFloatField;
    CDSet1A_MTR_CNT: TIntegerField;
    CDSet1A_CONT_END_CLS: TStringField;
    CDSet1A_CNSLT_REG_CLS: TStringField;
    CDSet1A_CONT_MTR_CNT: TFloatField;
    CDSet1A_BUY_REQ_DEPT: TStringField;
    CDSet1A_BUY_REQ_CLS: TStringField;
    CDSet1A_ID: TStringField;
    CDSet1A_USER_DATE: TStringField;
    CDSet1B_LINE_NO: TIntegerField;
    CDSet1B_CNSLT_CLS_CD: TStringField;
    CDSet1B_CNSLT_GRP: TStringField;
    CDSet1B_ASSET_CLS: TStringField;
    CDSet1B_MTR_CD: TStringField;
    CDSet1B_MTR_SUBCD: TStringField;
    CDSet1B_CASE_UNT: TStringField;
    CDSet1B_CONV_QTY: TFloatField;
    CDSet1B_CONSULT_QTY: TFloatField;
    CDSet1B_CNSLT_PRC: TFloatField;
    CDSet1B_CNSLT_MONY: TFloatField;
    CDSet1B_BUY_REQ_NO: TStringField;
    CDSet1B_CONT_NO: TStringField;
    CDSet1B_ACPTNO: TStringField;
    CDSet1B_BUY_REQ_QTY: TFloatField;
    CDSet1B_BID_NO: TStringField;
    CDSet1B_RE_CNSLT_YN: TStringField;
    CDSet1B_LOW_APP_MONY: TFloatField;
    CDSet1C_MTR_NM_KOR: TStringField;
    CDSet1C_SZ: TStringField;
    CDSet1C_UNT: TStringField;
    CDSet1C_ACCT_CD: TStringField;
    CDSet1D_DEPT_NM: TStringField;
    CDSet1CNSLT_SUM_QTY: TFloatField;
    CDSet1StateFlag: TStringField;
    CDSet1StateFlag1: TStringField;
    CDSet1A_BUD_MONY_CD: TStringField;
    CDSet1LuAcct_nm: TStringField;
    CDSet1MGT_CLS: TStringField;
    QR_1: TQuickRep;
    summeryBand: TQRBand;
    QRLabel17: TQRLabel;
    QRDBText5: TQRDBText;
    QRExpr4: TQRExpr;
    QRGroup1: TQRGroup;
    QRBand2: TQRBand;
    QRExpr1: TQRExpr;
    QRLabel4: TQRLabel;
    QRExpr2: TQRExpr;
    QRLabel5: TQRLabel;
    QRDBText2: TQRDBText;
    QRExpr3: TQRExpr;
    QRBand1: TQRBand;
    QRDBT7: TQRDBText;
    QRDBT6: TQRDBText;
    QRDBT8: TQRDBText;
    QRDBT9: TQRDBText;
    QRDBT10: TQRDBText;
    QRDBT11: TQRDBText;
    QRSysData1: TQRSysData;
    QRDBText1: TQRDBText;
    QRShap_6: TQRShape;
    QRShap_5: TQRShape;
    QRShap_4: TQRShape;
    QRShap_3: TQRShape;
    QRShap_2: TQRShape;
    QRShap_1: TQRShape;
    QRShape8: TQRShape;
    QRBand3: TQRBand;
    QRLabel30: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRDBT0: TQRDBText;
    QRDBT1: TQRDBText;
    QRDBT2: TQRDBText;
    QRDBT3: TQRDBText;
    QRSysData4: TQRSysData;
    QRLabel36: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRBand4: TQRBand;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel13: TQRLabel;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRShape4: TQRShape;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    QRShape7: TQRShape;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE3110R2: TGE3110R2;

implementation

uses GE3110T0, DBT0;

{$R *.DFM}

end.
