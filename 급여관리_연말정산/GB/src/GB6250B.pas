unit GB6250B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db, ADODB;

type
  TGB6250R = class(TForm)
    QuickRep1: TQuickRep;
    QRBand3: TQRBand;
    PageHeaderBand1: TQRBand;
    QRLabel4: TQRLabel;
    qrlb_Date: TQRLabel;
    qrlb_Page: TQRLabel;
    QRSysData_Page: TQRSysData;
    qrlb_Sysdate: TQRLabel;
    QRShape9: TQRShape;
    QRLabel51: TQRLabel;
    qrlbTitle: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel12: TQRLabel;
    QRShape3: TQRShape;
    QRShape1: TQRShape;
    PageFooterBand1: TQRBand;
    QRLabel18: TQRLabel;
    QRShape5: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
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
    QRShape2: TQRShape;
    QRDBText25: TQRDBText;
    ChildBand1: TQRChildBand;
    QRDBText26: TQRDBText;
    QRLabel17: TQRLabel;
    QRExpr1: TQRExpr;
    QRLabel19: TQRLabel;
    CDSet1: TADOQuery;
    CDSet1ADJMT_DT: TStringField;
    CDSet1RET_MONY: TFloatField;
    CDSet1RET_MONY_CNT: TIntegerField;
    CDSet1RET_ALW: TFloatField;
    CDSet1RET_ALW_CNT: TIntegerField;
    CDSet1HRET_ALW: TFloatField;
    CDSet1HRET_ALW_CNT: TIntegerField;
    CDSet1RET_TOT: TFloatField;
    CDSet1RET_TOT_CNT: TIntegerField;
    CDSet1RET_INCM_D: TFloatField;
    CDSet1RET_INCM_D_CNT: TIntegerField;
    CDSet1RET_INCM_T: TFloatField;
    CDSet1RET_INCM_T_CNT: TIntegerField;
    CDSet1AVR_TAXST: TFloatField;
    CDSet1AVR_TAXST_CNT: TIntegerField;
    CDSet1EXP_WORKAT: TFloatField;
    CDSet1EXP_WORKAT_CNT: TIntegerField;
    CDSet1COMPUT_TAX: TFloatField;
    CDSet1COMPUT_TAX_CNT: TIntegerField;
    CDSet1TAXD: TFloatField;
    CDSet1TAXD_CNT: TIntegerField;
    CDSet1GATAX: TFloatField;
    CDSet1GATAX_CNT: TIntegerField;
    CDSet1RES_TAX: TFloatField;
    CDSet1RES_TAX_CNT: TIntegerField;
    CDSet1NM: TStringField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB6250R: TGB6250R;

implementation

uses GBDMT;

{$R *.DFM}

procedure TGB6250R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

end.
