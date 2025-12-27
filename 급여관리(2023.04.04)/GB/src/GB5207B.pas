unit GB5207B;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, QRCtrls, QuickRpt, ExtCtrls, DB, ADODB;

type
  TGB5207R = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRShape4: TQRShape;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    QRShape7: TQRShape;
    QRShape8: TQRShape;
    QRShape9: TQRShape;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRShape10: TQRShape;
    QRShape11: TQRShape;
    QRShape12: TQRShape;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRShape13: TQRShape;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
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
    CDSet1: TADOQuery;
    QRBand2: TQRBand;
    QRShape14: TQRShape;
    QRShape15: TQRShape;
    QRShape16: TQRShape;
    QRShape19: TQRShape;
    QRShape20: TQRShape;
    QRShape21: TQRShape;
    QRShape17: TQRShape;
    QRShape18: TQRShape;
    QRShape22: TQRShape;
    QRLabel31: TQRLabel;
    QRLabel32: TQRLabel;
    QRLabel33: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabel35: TQRLabel;
    QRLabel36: TQRLabel;
    QRLabel37: TQRLabel;
    QRLabel38: TQRLabel;
    QRShape23: TQRShape;
    QRLabel39: TQRLabel;
    QRLabel40: TQRLabel;
    QRLabel41: TQRLabel;
    QRLabel42: TQRLabel;
    QRShape24: TQRShape;
    QRLabel43: TQRLabel;
    QRShape25: TQRShape;
    QRShape26: TQRShape;
    QRShape27: TQRShape;
    QRShape28: TQRShape;
    QRShape29: TQRShape;
    QRLabel44: TQRLabel;
    QRLabel45: TQRLabel;
    QRLabel46: TQRLabel;
    QRLabel47: TQRLabel;
    QRLabel48: TQRLabel;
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
    rpt_NM: TQRLabel;
    rpt_SSN: TQRLabel;
    rpt_ADDR: TQRLabel;
    RPT_CARD_S_T: TQRDBText;
    RPT_JIRO_S_T: TQRDBText;
    RPT_CARD_S_1: TQRDBText;
    RPT_CARD_S_2: TQRDBText;
    RPT_CARD_S_3: TQRDBText;
    RPT_CARD_S_4: TQRDBText;
    RPT_JIRO_S_1: TQRDBText;
    RPT_JIRO_S_2: TQRDBText;
    RPT_JIRO_S_3: TQRDBText;
    RPT_JIRO_S_4: TQRDBText;
    RPT_CARD_J_T: TQRDBText;
    RPT_CARD_J_1: TQRDBText;
    RPT_CARD_J_2: TQRDBText;
    RPT_CARD_J_3: TQRDBText;
    RPT_CARD_J_4: TQRDBText;
    RPT_CARD_G_1: TQRDBText;
    RPT_CARD_G_2: TQRDBText;
    RPT_CARD_G_3: TQRDBText;
    RPT_CARD_G_4: TQRDBText;
    RPT_JIRO_G_1: TQRDBText;
    RPT_JIRO_G_2: TQRDBText;
    RPT_JIRO_G_3: TQRDBText;
    RPT_JIRO_G_4: TQRDBText;
    RPT_SUMTOT: TQRDBText;
    RPT_TOT1: TQRDBText;
    RPT_TOT2: TQRDBText;
    RPT_TOT3: TQRDBText;
    RPT_TOT4: TQRDBText;
    RPT_CARD_G_T: TQRDBText;
    RPT_JIRO_G_T: TQRDBText;
    RPT_PAY_TOT: TQRDBText;
    RPT_PAY_10: TQRDBText;
    RPT_CARD_10: TQRDBText;
    RPT_G_CARD: TQRDBText;
    RPT_G_CARDG: TQRDBText;
    RPT_CARD_SIGN: TQRDBText;
    QRSysData1: TQRSysData;
    rpt_NM3: TQRLabel;
    CDSet2: TADOQuery;
    CDSet3: TADOQuery;
    CDSet4: TADOQuery;
    CDSet5: TADOQuery;
    QRLabel66: TQRLabel;
    QRLabel67: TQRLabel;
    QRShape30: TQRShape;
    rpt_NM2: TQRLabel;
    rpt_BNM: TQRLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB5207R: TGB5207R;

implementation

{$R *.dfm}

end.
