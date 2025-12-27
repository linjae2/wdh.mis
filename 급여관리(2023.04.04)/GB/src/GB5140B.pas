unit GB5140B;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, QRCtrls, QuickRpt, ExtCtrls;

type
  TGB5140R = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRShape2: TQRShape;
    QRLabel1: TQRLabel;
    QRShape3: TQRShape;
    QRShape4: TQRShape;
    QRShape6: TQRShape;
    QRShape7: TQRShape;
    QRShape5: TQRShape;
    QRShape8: TQRShape;
    QRShape9: TQRShape;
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
    QRShape20: TQRShape;
    QRShape21: TQRShape;
    QRShape22: TQRShape;
    QRShape23: TQRShape;
    QRShape24: TQRShape;
    QRShape25: TQRShape;
    QRShape26: TQRShape;
    QRShape27: TQRShape;
    QRShape28: TQRShape;
    QRShape29: TQRShape;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    qrlblYM1: TQRLabel;
    QRLabel13: TQRLabel;
    qrType1: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    lblBizNM1: TQRLabel;
    qrlblAddr1: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    qrlblBizNo1: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    qrlblYear1: TQRLabel;
    QRLabel31: TQRLabel;
    qrlblREVERYM1: TQRLabel;
    QRLabel33: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabel35: TQRLabel;
    qrlblFTAX1: TQRLabel;
    QRLabel37: TQRLabel;
    qrlbTTAX1: TQRLabel;
    QRLabel39: TQRLabel;
    QRLabel40: TQRLabel;
    QRLabel41: TQRLabel;
    qrlblDate1: TQRLabel;
    qrlblTAXTitle1: TQRLabel;
    qrlblGTAX1: TQRLabel;
    QRLabel45: TQRLabel;
    QRLabel46: TQRLabel;
    QRLabel47: TQRLabel;
    QRShape1: TQRShape;
    QRLabel48: TQRLabel;
    QRLabel49: TQRLabel;
    QRLabel50: TQRLabel;
    QRShape31: TQRShape;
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
    QRShape42: TQRShape;
    QRShape43: TQRShape;
    QRShape44: TQRShape;
    QRShape45: TQRShape;
    QRShape46: TQRShape;
    QRShape47: TQRShape;
    QRShape48: TQRShape;
    QRShape49: TQRShape;
    QRShape50: TQRShape;
    QRShape51: TQRShape;
    QRShape52: TQRShape;
    QRShape53: TQRShape;
    QRShape54: TQRShape;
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
    qrlblYM2: TQRLabel;
    QRLabel62: TQRLabel;
    qrType2: TQRLabel;
    QRLabel64: TQRLabel;
    QRLabel65: TQRLabel;
    QRLabel66: TQRLabel;
    lblBizNM2: TQRLabel;
    qrlblAddr2: TQRLabel;
    QRLabel69: TQRLabel;
    QRLabel70: TQRLabel;
    QRLabel71: TQRLabel;
    QRLabel72: TQRLabel;
    QRLabel73: TQRLabel;
    qrlblBizNo2: TQRLabel;
    QRLabel75: TQRLabel;
    QRLabel76: TQRLabel;
    QRLabel77: TQRLabel;
    QRLabel78: TQRLabel;
    qrlblYear2: TQRLabel;
    QRLabel80: TQRLabel;
    qrlblREVERYM2: TQRLabel;
    QRLabel82: TQRLabel;
    QRLabel83: TQRLabel;
    QRLabel84: TQRLabel;
    qrlblFTAX2: TQRLabel;
    QRLabel86: TQRLabel;
    qrlbTTAX2: TQRLabel;
    QRLabel88: TQRLabel;
    QRLabel89: TQRLabel;
    QRLabel90: TQRLabel;
    qrlblDate2: TQRLabel;
    qrlblTAXTitle2: TQRLabel;
    qrlblGTAX2: TQRLabel;
    QRLabel94: TQRLabel;
    QRLabel95: TQRLabel;
    QRLabel96: TQRLabel;
    QRShape55: TQRShape;
    QRLabel97: TQRLabel;
    QRLabel98: TQRLabel;
    QRLabel99: TQRLabel;
    QRShape56: TQRShape;
    QRShape57: TQRShape;
    QRShape58: TQRShape;
    QRShape59: TQRShape;
    QRShape60: TQRShape;
    QRShape61: TQRShape;
    QRShape62: TQRShape;
    QRShape63: TQRShape;
    QRShape64: TQRShape;
    QRShape65: TQRShape;
    QRShape66: TQRShape;
    QRShape67: TQRShape;
    QRShape68: TQRShape;
    QRShape69: TQRShape;
    QRShape70: TQRShape;
    QRShape71: TQRShape;
    QRShape72: TQRShape;
    QRShape73: TQRShape;
    QRShape74: TQRShape;
    QRShape75: TQRShape;
    QRShape76: TQRShape;
    QRShape77: TQRShape;
    QRShape78: TQRShape;
    QRShape79: TQRShape;
    QRShape80: TQRShape;
    QRLabel100: TQRLabel;
    QRLabel101: TQRLabel;
    QRLabel102: TQRLabel;
    QRLabel103: TQRLabel;
    QRLabel104: TQRLabel;
    QRLabel105: TQRLabel;
    QRLabel106: TQRLabel;
    QRLabel107: TQRLabel;
    QRLabel108: TQRLabel;
    QRLabel109: TQRLabel;
    qrlblYM3: TQRLabel;
    QRLabel111: TQRLabel;
    qrType3: TQRLabel;
    QRLabel113: TQRLabel;
    QRLabel114: TQRLabel;
    QRLabel115: TQRLabel;
    lblBizNM3: TQRLabel;
    qrlblAddr3: TQRLabel;
    QRLabel118: TQRLabel;
    QRLabel119: TQRLabel;
    QRLabel120: TQRLabel;
    QRLabel121: TQRLabel;
    QRLabel122: TQRLabel;
    qrlblBizNo3: TQRLabel;
    QRLabel124: TQRLabel;
    QRLabel125: TQRLabel;
    QRLabel126: TQRLabel;
    QRLabel127: TQRLabel;
    qrlblYear3: TQRLabel;
    QRLabel129: TQRLabel;
    qrlblREVERYM3: TQRLabel;
    QRLabel131: TQRLabel;
    QRLabel132: TQRLabel;
    QRLabel133: TQRLabel;
    qrlblFTAX3: TQRLabel;
    QRLabel135: TQRLabel;
    qrlbTTAX3: TQRLabel;
    QRLabel137: TQRLabel;
    QRLabel138: TQRLabel;
    QRLabel139: TQRLabel;
    qrlblDate3: TQRLabel;
    qrlblTAXTitle3: TQRLabel;
    qrlblGTAX3: TQRLabel;
    QRLabel143: TQRLabel;
    QRLabel144: TQRLabel;
    QRLabel145: TQRLabel;
    QRShape81: TQRShape;
    QRLabel146: TQRLabel;
    QRLabel147: TQRLabel;
    QRLabel148: TQRLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    procedure SetDate(aDte:    String);
    procedure SetTType(sCode, sTitle:  String);
    procedure SetBizNM(aBizNM: String);
    procedure SetBizNO(aBizNo: String);
    procedure SetBizAddr(aBizAddr: String);
    procedure SetGTAX(aGTAX: String);
    procedure SetFTAX(aFTAX: String);
    procedure SetTTAX(aTTAX: String);
    procedure SetYear(aYear: String);
    procedure SetRevertYM(aDate: String);
  public
    { Public declarations }
    procedure Disp_ReceptInfo(SUBMIT_DT,REVERT_DT,TTLE,CODE,BIZNM,BIZNO,BIZAddr,AYEAR: String);
    procedure Disp_AMT(PY_INCM_TAX, PY_SFM_TAX, PY_T_TAX: String);
  end;

var
  GB5140R: TGB5140R;

implementation

{$R *.dfm}

procedure TGB5140R.SetDate(aDte: String);
var
  tmpDate: String;
begin
   tmpDate := Copy(aDte,3,4);
   qrlblYM1.Caption   := tmpDate;
   qrlblYM2.Caption   := tmpDate;
   qrlblYM3.Caption   := tmpDate;

   tmpDate := Copy(aDte,1,4) + '  년    ' + Copy(aDte,5,2) + ' 월    10  일';
   qrlblDate1.Caption := tmpDate;
   qrlblDate2.Caption := tmpDate;
   qrlblDate3.Caption := tmpDate;
end;

procedure TGB5140R.SetTType(sCode, sTitle:  String);
begin
   qrType1.Caption := sCode;
   qrType2.Caption := sCode;
   qrType3.Caption := sCode;

   qrlblTAXTitle1.Caption := sTitle;
   qrlblTAXTitle2.Caption := sTitle;
   qrlblTAXTitle3.Caption := sTitle;

end;

procedure TGB5140R.SetBizNM(aBizNM: String);
begin
   lblBizNM1.Caption := aBizNM;
   lblBizNM2.Caption := aBizNM;
   lblBizNM3.Caption := aBizNM;
end;

procedure TGB5140R.SetBizNO(aBizNo: String);
begin
   qrlblBizNo1.Caption := aBizNo;
   qrlblBizNo2.Caption := aBizNo;
   qrlblBizNo3.Caption := aBizNo;

end;

procedure TGB5140R.SetBizAddr(aBizAddr: String);
begin
   qrlblAddr1.Caption := aBizAddr;
   qrlblAddr2.Caption := aBizAddr;
   qrlblAddr3.Caption := aBizAddr;
end;

procedure TGB5140R.SetGTAX(aGTAX: String);
begin
   qrlblGTAX1.Caption := aGTAX;
   qrlblGTAX2.Caption := aGTAX;
   qrlblGTAX3.Caption := aGTAX;

end;

procedure TGB5140R.SetFTAX(aFTAX: String);
begin
   qrlblFTAX1.Caption := aFTAX;
   qrlblFTAX2.Caption := aFTAX;
   qrlblFTAX3.Caption := aFTAX;
end;

procedure TGB5140R.SetTTAX(aTTAX: String);
begin
   qrlbTTAX1.Caption := aTTAX;
   qrlbTTAX2.Caption := aTTAX; 
   qrlbTTAX3.Caption := aTTAX; 
end;

procedure TGB5140R.SetYear(aYear: String);
begin
   qrlblYear1.Caption := aYear;
   qrlblYear2.Caption := aYear;
   qrlblYear3.Caption := aYear;
end;

procedure TGB5140R.SetRevertYM(aDate: String);
var
  tmpDate: String;
begin
   tmpDate := Copy(aDate,1,4) + '년 귀속                ' + Copy(aDate,5,2) + '월';

   qrlblREVERYM1.Caption := tmpDate;
   qrlblREVERYM2.Caption := tmpDate;
   qrlblREVERYM3.Caption := tmpDate;
end;

procedure TGB5140R.Disp_ReceptInfo(SUBMIT_DT,REVERT_DT,TTLE,CODE,BIZNM,BIZNO,BIZAddr,AYEAR: String);
begin
   SetDate(SUBMIT_DT);
   SetTType(CODE, TTLE);
   SetBizNM(BIZNM);
   SetBizAddr(BIZAddr);
   SetBizNO(BIZNO);
   SetYear(AYEAR);
   SetRevertYM(REVERT_DT);
end;

procedure TGB5140R.Disp_AMT(PY_INCM_TAX, PY_SFM_TAX, PY_T_TAX: String);
begin
   SetGTAX(PY_INCM_TAX);
   SetFTAX(PY_SFM_TAX);
   SetTTAX(PY_T_TAX);
end;

procedure TGB5140R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

end.
