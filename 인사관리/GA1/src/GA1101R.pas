unit GA1101R;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, QuickRpt, QRCtrls, DB, ADODB;

type
  TGA1101B = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
    QRBand2: TQRBand;
    QRShape3: TQRShape;
    QRShape4: TQRShape;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    QRShape7: TQRShape;
    QRShape9: TQRShape;
    QRShape10: TQRShape;
    QRShape11: TQRShape;
    QRShape12: TQRShape;
    QRShape13: TQRShape;
    QRShape15: TQRShape;
    QRShape14: TQRShape;
    QRShape16: TQRShape;
    QRShape17: TQRShape;
    QRShape18: TQRShape;
    QRShape19: TQRShape;
    QRShape20: TQRShape;
    QRShape21: TQRShape;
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
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    GA1101B_CDSet1: TADOQuery;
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
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRDBText15: TQRDBText;
    QRDBText16: TQRDBText;
    QRShape8: TQRShape;
    QRShape22: TQRShape;
    QRShape23: TQRShape;
    QRDBImage1: TQRDBImage;
    QRShape24: TQRShape;
    GA1101B_CDSet2: TADOQuery;
    GA1101B_CDSet1ID: TStringField;
    GA1101B_CDSet1NM: TStringField;
    GA1101B_CDSet1ENG_NM: TStringField;
    GA1101B_CDSet1HANMUN_NM: TStringField;
    GA1101B_CDSet1SSN: TStringField;
    GA1101B_CDSet1BRTH: TStringField;
    GA1101B_CDSet1BRTH_CLS: TStringField;
    GA1101B_CDSet1SEX_CLS: TStringField;
    GA1101B_CDSet1JOBTYPE_CD: TStringField;
    GA1101B_CDSet1POSRK_CD: TStringField;
    GA1101B_CDSet1PYSTEP: TStringField;
    GA1101B_CDSet1DUTY_CD1: TStringField;
    GA1101B_CDSet1POS_DTE1: TStringField;
    GA1101B_CDSet1POS_EDTE1: TStringField;
    GA1101B_CDSet1DUTY_CD2: TStringField;
    GA1101B_CDSet1POS_DTE2: TStringField;
    GA1101B_CDSet1POS_EDTE2: TStringField;
    GA1101B_CDSet1DUTY_CD3: TStringField;
    GA1101B_CDSet1POS_DTE3: TStringField;
    GA1101B_CDSet1POS_EDTE3: TStringField;
    GA1101B_CDSet1DUTY_CD4: TStringField;
    GA1101B_CDSet1POS_DTE4: TStringField;
    GA1101B_CDSet1POS_EDTE4: TStringField;
    GA1101B_CDSet1DUTY_CD5: TStringField;
    GA1101B_CDSet1POS_DTE5: TStringField;
    GA1101B_CDSet1POS_EDTE5: TStringField;
    GA1101B_CDSet1JOB_CD: TStringField;
    GA1101B_CDSet1JIK_CD: TStringField;
    GA1101B_CDSet1BRANCH_CD: TStringField;
    GA1101B_CDSet1COST_UNT_CD: TStringField;
    GA1101B_CDSet1ENTR_CLS_CD: TStringField;
    GA1101B_CDSet1PYSTEP_DTE: TStringField;
    GA1101B_CDSet1IN_DTE: TStringField;
    GA1101B_CDSet1BLN_DTE: TStringField;
    GA1101B_CDSet1POSRK_DTE: TStringField;
    GA1101B_CDSet1BOHUN_CD: TStringField;
    GA1101B_CDSet1BOHUN_NO: TStringField;
    GA1101B_CDSet1BOHUN_ORG: TStringField;
    GA1101B_CDSet1HDC_CD: TStringField;
    GA1101B_CDSet1HDC_TYPE: TStringField;
    GA1101B_CDSet1RET_DTE: TStringField;
    GA1101B_CDSet1ADDR1_CD: TStringField;
    GA1101B_CDSet1HOUSE_HNM: TStringField;
    GA1101B_CDSet1RELA_HCD: TStringField;
    GA1101B_CDSet1HOUSEH_NAM: TStringField;
    GA1101B_CDSet1BONKWAN: TStringField;
    GA1101B_CDSet1RLIGN_NM: TStringField;
    GA1101B_CDSet1HOBBY_CD: TStringField;
    GA1101B_CDSet1HOUSING_YN: TStringField;
    GA1101B_CDSet1MRY: TStringField;
    GA1101B_CDSet1HGHT: TBCDField;
    GA1101B_CDSet1BWT: TBCDField;
    GA1101B_CDSet1ABO: TStringField;
    GA1101B_CDSet1ADDR: TStringField;
    GA1101B_CDSet1ADDR_ZIP: TStringField;
    GA1101B_CDSet1HOUSE_TEL: TStringField;
    GA1101B_CDSet1DEPT_CD: TStringField;
    GA1101B_CDSet1PA_DUTY_YN: TStringField;
    GA1101B_CDSet1PA_PLACE_CD: TStringField;
    GA1101B_CDSet1PA_FROM: TStringField;
    GA1101B_CDSet1PA_TO: TStringField;
    GA1101B_CDSet1SUSPN_YN: TStringField;
    GA1101B_CDSet1SUSPN_FROM: TStringField;
    GA1101B_CDSet1SUSPN_TO: TStringField;
    GA1101B_CDSet1PPTIME_FROM: TStringField;
    GA1101B_CDSet1PPTIME_TO: TStringField;
    GA1101B_CDSet1INTEL: TStringField;
    GA1101B_CDSet1PAGER_NO: TStringField;
    GA1101B_CDSet1HPHONE_NO: TStringField;
    GA1101B_CDSet1ADDR2: TStringField;
    GA1101B_CDSet1PREV_ID: TStringField;
    GA1101B_CDSet1UNION_YN: TStringField;
    GA1101B_CDSet1PTM_WKTM: TBCDField;
    GA1101B_CDSet1LICNO: TStringField;
    GA1101B_CDSet1REGIT_NO: TStringField;
    GA1101B_CDSet1EMAIL_ADDR: TStringField;
    GA1101B_CDSet1BLN_DP: TStringField;
    GA1101B_CDSet1BLN_DP1: TStringField;
    GA1101B_CDSet1BLN_DP2: TStringField;
    GA1101B_CDSet1BLN_DP3: TStringField;
    GA1101B_CDSet1PTR_ACT_YN: TStringField;
    GA1101B_CDSet1CLNC_ACT_YN: TStringField;
    GA1101B_CDSet1EDIT_DTE: TStringField;
    GA1101B_CDSet1EDIT_ID: TStringField;
    GA1101B_CDSet1PWD: TStringField;
    GA1101B_CDSet1INSA_CLS: TStringField;
    GA1101B_CDSet1POS_SDTE1: TStringField;
    GA1101B_CDSet1POS_SDTE2: TStringField;
    GA1101B_CDSet1POS_SDTE3: TStringField;
    GA1101B_CDSet1POS_SDTE4: TStringField;
    GA1101B_CDSet1POS_SDTE5: TStringField;
    GA1101B_CDSet1GUN_BO: TStringField;
    GA1101B_CDSet1JOBTYPE_ENM: TStringField;
    GA1101B_CDSet1DUTY_OLDCD1: TStringField;
    GA1101B_CDSet1HOBBY: TStringField;
    GA1101B_CDSet1GAUN: TStringField;
    GA1101B_CDSet1GIJANG: TStringField;
    GA1101B_CDSet1SOMEA: TStringField;
    GA1101B_CDSet1DEPT_NAME: TStringField;
    GA1101B_CDSet1JOBTYPE_NAME: TStringField;
    GA1101B_CDSet1POSRK_NAME: TStringField;
    GA1101B_CDSet1ZIPNAME: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA1101B: TGA1101B;

implementation

{$R *.dfm}

uses GA1100T, GADMCOT;

end.
