unit GE3517B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  QuickRpt, Qrctrls, ExtCtrls, Db,  Provider ;

type
  TGE3517R0 = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    TitleBand1: TQRBand;
    QRShape1: TQRShape;
    QRLabel9: TQRLabel;
    QRShape2: TQRShape;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    QRLabel10: TQRLabel;
    QRShape9: TQRShape;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRShape3: TQRShape;
    QRShape7: TQRShape;
    QRShape10: TQRShape;
    QRShape11: TQRShape;
    QRShape4: TQRShape;
    QRLabel3: TQRLabel;
    QRShape17: TQRShape;
    QRLabel24: TQRLabel;
    QRShape19: TQRShape;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel15: TQRLabel;
    QRShape12: TQRShape;
    QRLabel16: TQRLabel;
    EP2: TEnteraProvider;
    CDSet2: TClientDataSet;
    CDSet2lupAcct: TStringField;
    CDSet2lupMaker1: TStringField;
    CDSet2lupMaker2: TStringField;
    CDSet2lupMaker3: TStringField;
    CDSet2lupMaker4: TStringField;
    CDSet2lupMaker5: TStringField;
    CDSet2A_BID_CLS: TStringField;
    CDSet2A_DEPT_CD: TStringField;
    CDSet2A_YR: TStringField;
    CDSet2A_SEQ: TStringField;
    CDSet2A_WRK_DTE: TStringField;
    CDSet2A_TOT_MONY: TFloatField;
    CDSet2B_SEQ_NO: TStringField;
    CDSet2B_ACCT_CD: TStringField;
    CDSet2B_BID_CLS_CD: TStringField;
    CDSet2B_BID_GRP_CD: TStringField;
    CDSet2B_ASSET_CLS: TStringField;
    CDSet2B_MTR_CD: TStringField;
    CDSet2B_MTR_SUBCD: TStringField;
    CDSet2B_MAKER_CD_1: TStringField;
    CDSet2B_INS_M1: TFloatField;
    CDSet2B_MAKER_CD_2: TStringField;
    CDSet2B_INS_M2: TFloatField;
    CDSet2B_MAKER_CD_3: TStringField;
    CDSet2B_INS_M3: TFloatField;
    CDSet2B_MAKER_CD_4: TStringField;
    CDSet2B_INS_M4: TFloatField;
    CDSet2B_MAKER_CD_5: TStringField;
    CDSet2B_INS_M5: TFloatField;
    CDSet2B_INS_MONY: TFloatField;
    CDSet2B_INS_PER: TFloatField;
    CDSet2B_BEF_PRC: TFloatField;
    CDSet2B_SER_PRC: TFloatField;
    CDSet2B_SER_RAT: TFloatField;
    CDSet2B_QTY: TFloatField;
    CDSet2C_MTR_NM_KOR: TStringField;
    CDSet2C_SZ: TStringField;
    CDSet2C_UNT: TStringField;
    CDSet2B_INS_BO: TFloatField;
    CDSet2B_END_YN: TStringField;
    CDSet2BID_NO: TStringField;
    CDSet2MTR_NO: TStringField;
    CDSet2W_BID_CLS_NM: TStringField;
    CDSet2B_MONY: TFloatField;
    QRDBText8: TQRDBText;
    QRBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText14: TQRDBText;
    QRDBText15: TQRDBText;
    QRDBText16: TQRDBText;
    QRDBText17: TQRDBText;
    QRDBText19: TQRDBText;
    QRDBText20: TQRDBText;
    QRGroup1: TQRGroup;
    QRLabel18: TQRLabel;
    QRDBText21: TQRDBText;
    QRBand2: TQRBand;
    QRLabel20: TQRLabel;
    QRExpr1: TQRExpr;
    QRLabel27: TQRLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE3517R0: TGE3517R0;

implementation

uses GE2202T0, GE3411T0;

{$R *.DFM}

procedure TGE3517R0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   CDSet2.Active := False;
end;

end.
