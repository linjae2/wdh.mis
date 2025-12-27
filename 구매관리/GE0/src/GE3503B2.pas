unit GE3503B2;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db,     ADODB ;

type
  TGE3503R2 = class(TForm)
    DS_T: TDataSource;
    CDS_T: TADOQuery;
    CDS_TA_APP_VEN_NO: TStringField;
    CDS_TA_BID_NO: TStringField;
    CDS_TA_BID_CLS: TStringField;
    CDS_TA_DEPT_CD: TStringField;
    CDS_TA_YR: TStringField;
    CDS_TA_SEQ: TIntegerField;
    CDS_TA_BID_SEQ: TIntegerField;
    CDS_TA_BID_CLS_CD: TStringField;
    CDS_TA_BID_GRP_CD: TStringField;
    CDS_TA_APP_MONY: TFloatField;
    CDS_TA_APP_RAT: TFloatField;
    CDS_TA_WIN_MIN_MONY: TFloatField;
    CDS_TA_WIN_MONY: TFloatField;
    CDS_TA_WIN_CLS_CD: TStringField;
    CDS_TA_MAKER_CD: TStringField;
    CDS_TA_INS_MONY: TFloatField;
    CDS_TA_REM: TStringField;
    CDS_TW_MAKER_NM: TStringField;
    CDS_TW_VENDOR_NM: TStringField;
    CDS_TW_SEQ_NO: TIntegerField;
    CDS_TW_QTY: TFloatField;
    CDS_TW_MTR_NO: TStringField;
    CDS_TW_ASSET_CLS: TStringField;
    CDS_TW_MTR_CD: TStringField;
    CDS_TW_MTR_SUBCD: TStringField;
    CDS_TW_MTR_NM_KOR: TStringField;
    CDS_TW_SZ: TStringField;
    CDS_TW_UNT: TStringField;
    CDS_TStateFlag: TStringField;
    CDS_TEXP_NM: TStringField;
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel5: TQRLabel;
    QRSysData1: TQRSysData;
    QRDBText1: TQRDBText;
    DetailBand1: TQRBand;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText10: TQRDBText;
    QRShape1: TQRShape;
    TitleBand1: TQRBand;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel6: TQRLabel;
    QRGroup1: TQRGroup;
    QRLabel15: TQRLabel;
    QRDBText2: TQRDBText;
    QRBand1: TQRBand;
    QRLabel4: TQRLabel;
    QRExpr1: TQRExpr;
    QRLabel11: TQRLabel;
    QRGroup2: TQRGroup;
    QRLabel17: TQRLabel;
    QRDBText12: TQRDBText;
    QRLabel18: TQRLabel;
    QRDBText13: TQRDBText;
    QRLabel14: TQRLabel;
    QRDBText8: TQRDBText;
    QRLabel16: TQRLabel;
    QRLabel12: TQRLabel;
    QRDBText11: TQRDBText;
    QRDBText9: TQRDBText;
    QRBand2: TQRBand;
    QRLabel19: TQRLabel;
    QRExpr2: TQRExpr;
    QRLabel20: TQRLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE3503R2: TGE3503R2;

implementation

uses GE3503T0, DBT0;

{$R *.DFM}

procedure TGE3503R2.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  CDS_T.Active    := False;

  Action   := caFree;
  GE3503R2 := nil;
end;

end.
