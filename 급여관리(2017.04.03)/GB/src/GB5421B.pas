unit GB5421B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db, DBClient, ADODB;

type
  TGB5421R = class(TForm)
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
    QRShape2: TQRShape;
    QRLabel35: TQRLabel;
    QRLabel36: TQRLabel;
    QRLabel37: TQRLabel;
    QRLabel42: TQRLabel;
    QRLabel43: TQRLabel;
    QRLabel44: TQRLabel;
    QRLabel45: TQRLabel;
    QRLabel46: TQRLabel;
    QRLabel47: TQRLabel;
    QRLabel48: TQRLabel;
    QRLabel49: TQRLabel;
    QRLabel50: TQRLabel;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText50: TQRDBText;
    QRDBText51: TQRDBText;
    QRDBText52: TQRDBText;
    QRDBText53: TQRDBText;
    QRDBText62: TQRDBText;
    QRDBText63: TQRDBText;
    QRDBText64: TQRDBText;
    QRDBText65: TQRDBText;
    QRDBText66: TQRDBText;
    QRDBText67: TQRDBText;
    QRDBText68: TQRDBText;
    QRDBText69: TQRDBText;
    QRDBText70: TQRDBText;
    QRDBText71: TQRDBText;
    QRDBText72: TQRDBText;
    QRDBText73: TQRDBText;
    QRDBText74: TQRDBText;
    QRDBText75: TQRDBText;
    QRDBText76: TQRDBText;
    QRDBText77: TQRDBText;
    QRDBText78: TQRDBText;
    QRDBText79: TQRDBText;
    qrlb_Adjmt_Dt: TQRLabel;
    qrlb_YYYY: TQRLabel;
    DS1: TDataSource;
    QRLabel52: TQRLabel;
    QRLabel53: TQRLabel;
    QRDBText1: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText25: TQRDBText;
    QRDBText80: TQRDBText;
    QRDBText81: TQRDBText;
    QRDBText82: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    ChildBand1: TQRChildBand;
    QRDBText26: TQRDBText;
    QRLabel17: TQRLabel;
    QRExpr1: TQRExpr;
    QRLabel19: TQRLabel;
    CDSet1: TADOQuery;
    CDSet1ADJMT_DT_input: TStringField;
    CDSet1CHONG_PY: TFloatField;
    CDSet1CHONG_PY_CNT: TIntegerField;
    CDSet1OTH_NTAX: TFloatField;
    CDSet1OTH_NTAX_CNT: TIntegerField;
    CDSet1JIGUB_PY: TFloatField;
    CDSet1JIGUB_PY_CNT: TIntegerField;
    CDSet1WONCHUN_MN: TFloatField;
    CDSet1WONCHUN_MN_CNT: TIntegerField;
    CDSet1TAXST_MN: TFloatField;
    CDSet1TAXST_MN_CNT: TIntegerField;
    CDSet1COMPUT_TAX: TFloatField;
    CDSet1COMPUT_TAX_CNT: TIntegerField;
    CDSet1TAX_D_SUM: TFloatField;
    CDSet1TAX_D_SUM_CNT: TIntegerField;
    CDSet1INCM_DCSN: TFloatField;
    CDSet1INCM_DCSN_CNT: TIntegerField;
    CDSet1DC_R_TAX: TFloatField;
    CDSet1DC_R_TAX_CNT: TIntegerField;
    CDSet1GINAPBU_SO: TFloatField;
    CDSet1GINAPBU_SO_CNT: TIntegerField;
    CDSet1GINAPBU_JU: TFloatField;
    CDSet1GINAPBU_JU_CNT: TIntegerField;
    CDSet1JING_JITAX: TFloatField;
    CDSet1JING_JITAX_CNT: TIntegerField;
    CDSet1JING_JRTAX: TFloatField;
    CDSet1JING_JRTAX_CNT: TIntegerField;
    CDSet1WHAN_JITAX: TFloatField;
    CDSet1WHAN_JITAX_CNT: TIntegerField;
    CDSet1WHAN_JRTAX: TFloatField;
    CDSet1WHAN_JRTAX_CNT: TIntegerField;
    CDSet1GAP_JITAX: TFloatField;
    CDSet1GAP_JITAX_CNT: TIntegerField;
    CDSet1GAP_JRTAX: TFloatField;
    CDSet1GAP_JRTAX_CNT: TIntegerField;
    CDSet1NM: TStringField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB5421R: TGB5421R;

implementation

uses GBDMT;

{$R *.DFM}

procedure TGB5421R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

end.
