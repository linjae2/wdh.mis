unit GB5206B;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, QRCtrls, DB, ADODB, QuickRpt, ExtCtrls;

type
  TGB5206R = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRShape4: TQRShape;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel37: TQRLabel;
    QRLabel39: TQRLabel;
    QRLabel38: TQRLabel;
    QRLabel40: TQRLabel;
    QRLabel41: TQRLabel;
    QRShape22: TQRShape;
    QRShape23: TQRShape;
    QRLabel42: TQRLabel;
    QRLabel44: TQRLabel;
    QRLabel46: TQRLabel;
    QRLabel47: TQRLabel;
    QRLabel48: TQRLabel;
    QRShape16: TQRShape;
    QRLabel49: TQRLabel;
    QRLabel51: TQRLabel;
    QRShape7: TQRShape;
    QRShape8: TQRShape;
    QRShape9: TQRShape;
    QRShape11: TQRShape;
    QRShape12: TQRShape;
    QRShape13: TQRShape;
    QRShape18: TQRShape;
    QRShape20: TQRShape;
    QRShape25: TQRShape;
    QRShape26: TQRShape;
    QRShape27: TQRShape;
    QRShape28: TQRShape;
    QRShape29: TQRShape;
    QRShape30: TQRShape;
    QRShape31: TQRShape;
    QRShape32: TQRShape;
    QRShape19: TQRShape;
    QRShape21: TQRShape;
    GIFTNAME1: TQRLabel;
    GIFTNAME2: TQRLabel;
    GIFTNAME3: TQRLabel;
    GIFTNAME4: TQRLabel;
    GIFTNAME5: TQRLabel;
    GIFTNAME6: TQRLabel;
    GIFTNAME7: TQRLabel;
    GIFTNAME8: TQRLabel;
    GIFTNAME9: TQRLabel;
    GIFTNAME10: TQRLabel;
    GIFTNAME11: TQRLabel;
    GIFTNAME12: TQRLabel;
    GIFTNAME13: TQRLabel;
    GIFTNAME14: TQRLabel;
    GIFTNAME15: TQRLabel;
    GIFTNAME16: TQRLabel;
    GIFTCD16: TQRLabel;
    GIFTCD15: TQRLabel;
    GIFTCD14: TQRLabel;
    GIFTCD13: TQRLabel;
    GIFTCD12: TQRLabel;
    GIFTCD11: TQRLabel;
    GIFTCD10: TQRLabel;
    GIFTCD9: TQRLabel;
    GIFTCD8: TQRLabel;
    GIFTCD7: TQRLabel;
    GIFTCD6: TQRLabel;
    GIFTCD5: TQRLabel;
    GIFTCD4: TQRLabel;
    GIFTCD3: TQRLabel;
    GIFTCD2: TQRLabel;
    GIFTCD1: TQRLabel;
    GIFTNM1: TQRLabel;
    GIFTNM2: TQRLabel;
    GIFTNM3: TQRLabel;
    GIFTNM4: TQRLabel;
    GIFTNM5: TQRLabel;
    GIFTNM6: TQRLabel;
    GIFTNM7: TQRLabel;
    GIFTNM8: TQRLabel;
    GIFTNM9: TQRLabel;
    GIFTNM10: TQRLabel;
    GIFTNM11: TQRLabel;
    GIFTNM12: TQRLabel;
    GIFTNM13: TQRLabel;
    GIFTNM14: TQRLabel;
    GIFTNM15: TQRLabel;
    GIFTNM16: TQRLabel;
    GIFTID16: TQRLabel;
    GIFTID15: TQRLabel;
    GIFTID14: TQRLabel;
    GIFTID13: TQRLabel;
    GIFTID12: TQRLabel;
    GIFTID11: TQRLabel;
    GIFTID10: TQRLabel;
    GIFTID9: TQRLabel;
    GIFTID8: TQRLabel;
    GIFTID7: TQRLabel;
    GIFTID6: TQRLabel;
    GIFTID5: TQRLabel;
    GIFTID4: TQRLabel;
    GIFTID3: TQRLabel;
    GIFTID2: TQRLabel;
    GIFTID1: TQRLabel;
    AMT1: TQRLabel;
    AMT2: TQRLabel;
    AMT3: TQRLabel;
    AMT4: TQRLabel;
    AMT5: TQRLabel;
    AMT6: TQRLabel;
    AMT7: TQRLabel;
    AMT8: TQRLabel;
    AMT9: TQRLabel;
    AMT10: TQRLabel;
    AMT11: TQRLabel;
    AMT12: TQRLabel;
    AMT13: TQRLabel;
    AMT14: TQRLabel;
    AMT15: TQRLabel;
    AMT16: TQRLabel;
    GQRLabel1: TQRLabel;
    GQRLabel2: TQRLabel;
    GQRLabel3: TQRLabel;
    GQRLabel4: TQRLabel;
    GQRLabel5: TQRLabel;
    GQRLabel6: TQRLabel;
    GQRLabel7: TQRLabel;
    GQRLabel8: TQRLabel;
    GQRLabel9: TQRLabel;
    GQRLabel10: TQRLabel;
    GQRLabel11: TQRLabel;
    GQRLabel12: TQRLabel;
    GQRLabel13: TQRLabel;
    GQRLabel14: TQRLabel;
    GQRLabel15: TQRLabel;
    GQRLabel16: TQRLabel;
    QRLabel23: TQRLabel;
    QRShape10: TQRShape;
    QRShape34: TQRShape;
    QRShape14: TQRShape;
    QRShape15: TQRShape;
    QRShape17: TQRShape;
    QRShape33: TQRShape;
    QRShape35: TQRShape;
    QRShape36: TQRShape;
    QRShape24: TQRShape;
    QRLabel2: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel11: TQRLabel;
    QRShape38: TQRShape;
    QRShape39: TQRShape;
    QRShape40: TQRShape;
    QRShape41: TQRShape;
    QRShape42: TQRShape;
    QRShape43: TQRShape;
    QRShape44: TQRShape;
    QRShape45: TQRShape;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel31: TQRLabel;
    QRLabel33: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabel35: TQRLabel;
    QRLabel36: TQRLabel;
    QRLabel43: TQRLabel;
    QRLabel45: TQRLabel;
    QRLabel50: TQRLabel;
    QRLabel52: TQRLabel;
    QRLabel53: TQRLabel;
    QRLabel54: TQRLabel;
    QRLabel55: TQRLabel;
    QRLabel56: TQRLabel;
    QRLabel57: TQRLabel;
    QRLabel58: TQRLabel;
    QRLabel59: TQRLabel;
    QRLabel60: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel32: TQRLabel;
    QRLabel61: TQRLabel;
    QRLabel62: TQRLabel;

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB5206R: TGB5206R;

implementation

{$R *.dfm}


end.


