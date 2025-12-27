unit GB54501B;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, QRCtrls, QuickRpt, ExtCtrls;

type
  TGB54501R = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    qlbl_Title: TQRLabel;
    QRBand2: TQRBand;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
    QRLabel6: TQRLabel;
    QRShape80: TQRShape;
    QRLabel7: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    qlbl_id: TQRLabel;
    qlbl_NM: TQRLabel;
    qlbl_SSN: TQRLabel;
    QRLabel195: TQRLabel;
    qlblNowDate: TQRLabel;
    QRLabel5: TQRLabel;
    QRShape3: TQRShape;
    QRShape4: TQRShape;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    QRShape7: TQRShape;
    QRShape8: TQRShape;
    QRShape10: TQRShape;
    QRShape11: TQRShape;
    QRShape12: TQRShape;
    QRShape13: TQRShape;
    QRShape14: TQRShape;
    QRShape15: TQRShape;
    QRShape16: TQRShape;
    QRShape17: TQRShape;
    QRShape18: TQRShape;
    QRShape19: TQRShape;
    QRShape21: TQRShape;
    QRShape22: TQRShape;
    QRShape23: TQRShape;
    QRShape24: TQRShape;
    QRShape25: TQRShape;
    QRShape26: TQRShape;
    QRShape27: TQRShape;
    QRShape28: TQRShape;
    QRShape29: TQRShape;
    QRShape30: TQRShape;
    QRShape32: TQRShape;
    QRShape33: TQRShape;
    QRShape34: TQRShape;
    QRShape35: TQRShape;
    QRShape36: TQRShape;
    QRShape37: TQRShape;
    QRShape38: TQRShape;
    QRShape39: TQRShape;
    QRShape40: TQRShape;
    QRShape41: TQRShape;
    QRShape44: TQRShape;
    QRShape45: TQRShape;
    QRShape46: TQRShape;
    QRShape47: TQRShape;
    QRShape48: TQRShape;
    QRShape49: TQRShape;
    QRShape50: TQRShape;
    QRShape51: TQRShape;
    QRShape20: TQRShape;
    QRShape31: TQRShape;
    QRShape42: TQRShape;
    QRShape55: TQRShape;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    qlbl_sTotmon: TQRLabel;
    qlbl_sTotBmon: TQRLabel;
    qlbl_sTotbon: TQRLabel;
    qlbl_sTotBbon: TQRLabel;
    qlbl_sAppbon: TQRLabel;
    qLabel33: TQRLabel;
    qlbl_total1: TQRLabel;
    qLabel34: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    qlbl_total2: TQRLabel;
    qlbl_sIncded: TQRLabel;
    qlbl_sRinamt: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel31: TQRLabel;
    QRLabel32: TQRLabel;
    qlbl_bonins: TQRLabel;
    qlbl_sSptype: TQRLabel;
    qlbl_sBasded: TQRLabel;
    qlbl_sSpuamt: TQRLabel;
    qlbl_sByang1: TQRLabel;
    qlbl_sFamded: TQRLabel;
    QRLabel40: TQRLabel;
    QRLabel41: TQRLabel;
    QRLabel42: TQRLabel;
    QRLabel43: TQRLabel;
    qlbl_sOldnum: TQRLabel;
    qlbl_sHndnum: TQRLabel;
    qlbl_sWomtyp: TQRLabel;
    qlbl_sOldded: TQRLabel;
    qlbl_sHndded: TQRLabel;
    qlbl_sWomded: TQRLabel;
    qlbl_sRchild: TQRLabel;
    qlbl_sRchded: TQRLabel;
    QRLabel52: TQRLabel;
    qlbl_sSosded: TQRLabel;
    qlbl_sPerded: TQRLabel;
    QRLabel55: TQRLabel;
    QRLabel56: TQRLabel;
    QRLabel57: TQRLabel;
    QRLabel58: TQRLabel;
    QRLabel59: TQRLabel;
    QRLabel60: TQRLabel;
    QRLabel61: TQRLabel;
    QRLabel62: TQRLabel;
    QRLabel63: TQRLabel;
    qlbl_sInsded: TQRLabel;
    qlbl_sMedded: TQRLabel;
    qlbl_sEduded: TQRLabel;
    qlbl_sHusded: TQRLabel;
    qlbl_sGided1: TQRLabel;
    qLabel72: TQRLabel;
    qlbl_sPyjded: TQRLabel;
    qlbl_total3: TQRLabel;
    QRLabel72: TQRLabel;
    QRLabel73: TQRLabel;
    QRLabel74: TQRLabel;
    QRLabel75: TQRLabel;
    QRLabel76: TQRLabel;
    QRLabel77: TQRLabel;
    QRLabel78: TQRLabel;
    QRLabel79: TQRLabel;
    QRLabel80: TQRLabel;
    qlbl_sJhtaxd: TQRLabel;
    qlbl_sSectax: TQRLabel;
    qlbl_sVenamt: TQRLabel;
    qlbl_sCarded: TQRLabel;
    qlbl_11: TQRLabel;
    qLabel65: TQRLabel;
    qlbl_sStdamt: TQRLabel;
    qlbl_sOuttax: TQRLabel;
    qlbl_sGamtax: TQRLabel;
    QRLabel91: TQRLabel;
    QRLabel92: TQRLabel;
    QRLabel94: TQRLabel;
    QRLabel95: TQRLabel;
    QRLabel96: TQRLabel;
    qlbl_sInctax: TQRLabel;
    qlbl_13: TQRLabel;
    qlbl_14: TQRLabel;
    qlbl_sForded: TQRLabel;
    qLabel9: TQRLabel;
    qlbl_sTded03: TQRLabel;
    QRLabel104: TQRLabel;
    QRShape57: TQRShape;
    QRShape58: TQRShape;
    QRShape59: TQRShape;
    QRLabel105: TQRLabel;
    QRLabel106: TQRLabel;
    QRLabel107: TQRLabel;
    QRLabel108: TQRLabel;
    QRLabel109: TQRLabel;
    QRLabel110: TQRLabel;
    QRLabel111: TQRLabel;
    QRLabel112: TQRLabel;
    qlbl_sRedtax: TQRLabel;
    qlbl_sRestax: TQRLabel;
    qlbl_sNontax: TQRLabel;
    qlbl_total4: TQRLabel;
    qlbl_total7: TQRLabel;
    qlbl_total5: TQRLabel;
    qlbl_sBrntax: TQRLabel;
    qlbl_sTrntax: TQRLabel;
    qlbl_sTrstax: TQRLabel;
    qlbl_sBrstax: TQRLabel;
    qlbl_sBrdtax: TQRLabel;
    qlbl_sTrdtax: TQRLabel;
    QRShape52: TQRShape;
    QRLabel15: TQRLabel;
    qlbl_sRrincs: TQRLabel;
    QRShape43: TQRShape;
    QRShape56: TQRShape;
    QRLabel90: TQRLabel;
    qlbl_sHustax: TQRLabel;
    QRLabel1: TQRLabel;
    QRShape9: TQRShape;
    QRShape54: TQRShape;
    QRShape53: TQRShape;
    QRShape60: TQRShape;
    QRLabel4: TQRLabel;
    QRLabel16: TQRLabel;
    qlbl_sRchildbirth: TQRLabel;
    qlbl_sRchildbired: TQRLabel;
    QRLabel17: TQRLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB54501R: TGB54501R;

implementation

{$R *.dfm}

procedure TGB54501R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

end.
