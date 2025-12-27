unit GA8100B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db, DBClient,  ADODB;

type
  TGA8100R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    DetailBand1: TQRBand;
    QRLabel2: TQRLabel;
    QRLabel9: TQRLabel;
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
    QRShape1: TQRShape;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRShape37: TQRShape;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    QRShape7: TQRShape;
    QRShape8: TQRShape;
    QRShape9: TQRShape;
    QRShape10: TQRShape;
    QRShape11: TQRShape;
    QRShape12: TQRShape;
    QRShape13: TQRShape;
    QRLabel5: TQRLabel;
    QRShape4: TQRShape;
    QRShape14: TQRShape;
    QRShape15: TQRShape;
    QRShape16: TQRShape;
    QRShape18: TQRShape;
    QRShape19: TQRShape;
    QRShape20: TQRShape;
    QRShape17: TQRShape;
    QRShape21: TQRShape;
    QRShape22: TQRShape;
    QRShape23: TQRShape;
    QRShape24: TQRShape;
    QRShape25: TQRShape;
    QRShape26: TQRShape;
    PageFooterBand1: TQRBand;
    QRLabel8: TQRLabel;
    QRSysData1: TQRSysData;
    QRLabel17: TQRLabel;
    QRLabelDate: TQRLabel;
    QRLabel18: TQRLabel;
    QRSysData3: TQRSysData;
    CDSet1: TADOQuery;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1ENG_NM: TStringField;
    CDSet1HANMUN_NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1BRTH: TStringField;
    CDSet1BRTH_CLS: TStringField;
    CDSet1Lu_JOBTYPE_CD: TStringField;
    CDSet1Lu_POSRK_CD: TStringField;
    CDSet1PYSTEP: TStringField;
    CDSet1Lu_DUTY_CD1: TStringField;
    CDSet1POS_DTE1: TStringField;
    CDSet1POS_EDTE1: TStringField;
    CDSet1Lu_DUTY_CD2: TStringField;
    CDSet1POS_DTE2: TStringField;
    CDSet1POS_EDTE2: TStringField;
    CDSet1Lu_DUTY_CD3: TStringField;
    CDSet1POS_DTE3: TStringField;
    CDSet1POS_EDTE3: TStringField;
    CDSet1Lu_DUTY_CD4: TStringField;
    CDSet1POS_DTE4: TStringField;
    CDSet1POS_EDTE4: TStringField;
    CDSet1Lu_DUTY_CD5: TStringField;
    CDSet1POS_DTE5: TStringField;
    CDSet1POS_EDTE5: TStringField;
    CDSet1Lu_JOB_CD: TStringField;
    CDSet1Lu_BRANCH_CD: TStringField;
    CDSet1Lu_COST_UNT_CD: TStringField;
    CDSet1Lu_ENTR_CLS_CD: TStringField;
    CDSet1PYSTEP_DTE: TStringField;
    CDSet1IN_DTE: TStringField;
    CDSet1BLN_DTE: TStringField;
    CDSet1POSRK_DTE: TStringField;
    CDSet1Lu_BOHUN_CD: TStringField;
    CDSet1BOHUN_NO: TStringField;
    CDSet1BOHUN_ORG: TStringField;
    CDSet1Lu_HDC_CD: TStringField;
    CDSet1Lu_HDC_TYPE: TStringField;
    CDSet1RET_DTE: TStringField;
    CDSet1Lu_ADDR1_CD: TStringField;
    CDSet1HOUSE_HNM: TStringField;
    CDSet1Lu_RELA_HCD: TStringField;
    CDSet1HOUSEH_NAM: TStringField;
    CDSet1BONKWAN: TStringField;
    CDSet1Lu_RLIGN_NM: TStringField;
    CDSet1Lu_HOBBY_CD: TStringField;
    CDSet1HOUSING_YN: TStringField;
    CDSet1MRY: TStringField;
    CDSet1ABO: TStringField;
    CDSet1ADDR: TStringField;
    CDSet1Lu_ADDR_ZIP: TStringField;
    CDSet1HOUSE_TEL: TStringField;
    CDSet1Lu_DEPT_CD: TStringField;
    CDSet1PA_DUTY_YN: TStringField;
    CDSet1Lu_PA_PLACE_CD: TStringField;
    CDSet1PA_FROM: TStringField;
    CDSet1PA_TO: TStringField;
    CDSet1SUSPN_YN: TStringField;
    CDSet1SUSPN_FROM: TStringField;
    CDSet1SUSPN_TO: TStringField;
    CDSet1PPTIME_FROM: TStringField;
    CDSet1PPTIME_TO: TStringField;
    CDSet1INTEL: TStringField;
    CDSet1PAGER_NO: TStringField;
    CDSet1HPHONE_NO: TStringField;
    CDSet1ADDR2: TStringField;
    CDSet1PREV_ID: TStringField;
    CDSet1UNION_YN: TStringField;
    CDSet1LICNO: TStringField;
    CDSet1REGIT_NO: TStringField;
    CDSet1EMAIL_ADDR: TStringField;
    CDSet1JOB_CD: TStringField;
    CDSet1BRANCH_CD: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1ENTR_CLS_CD: TStringField;
    CDSet1BOHUN_CD: TStringField;
    CDSet1HDC_CD: TStringField;
    CDSet1HDC_TYPE: TStringField;
    CDSet1ADDR1_CD: TStringField;
    CDSet1RELA_HCD: TStringField;
    CDSet1RLIGN_NM: TStringField;
    CDSet1HOBBY_CD: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1JIK_CD: TStringField;
    CDSet1ADDR_ZIP: TStringField;
    CDSet1Ca_NO: TIntegerField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1PA_PLACE_CD: TStringField;
    CDSet1DUTY_CD2: TStringField;
    CDSet1DUTY_CD3: TStringField;
    CDSet1DUTY_CD4: TStringField;
    CDSet1DUTY_CD5: TStringField;
    CDSet1DUTY_CD1: TStringField;
    CDSet1Ca_DUTY: TStringField;
    CDSet1SEX_CLS: TStringField;
    CDSet1HGHT: TBCDField;
    CDSet1BWT: TBCDField;
    CDSet1PTM_WKTM: TBCDField;
    CDSet1BLN_DP: TStringField;
    CDSet1BLN_DP1: TStringField;
    CDSet1BLN_DP2: TStringField;
    CDSet1BLN_DP3: TStringField;
    CDSet1PTR_ACT_YN: TStringField;
    CDSet1CLNC_ACT_YN: TStringField;
    CDSet1EDIT_DTE: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet1PWD: TStringField;
    CDSet1INSA_CLS: TStringField;
    CDSet1POS_SDTE1: TStringField;
    CDSet1POS_SDTE2: TStringField;
    CDSet1POS_SDTE3: TStringField;
    CDSet1POS_SDTE4: TStringField;
    CDSet1POS_SDTE5: TStringField;
    CDSet1GUN_BO: TStringField;
    CDSet1JOBTYPE_ENM: TStringField;
    CDSet1DUTY_OLDCD1: TStringField;
    CDSet1HOBBY: TStringField;
    CDSet1GAUN: TStringField;
    CDSet1GIJANG: TStringField;
    CDSet1SOMEA: TStringField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure CDSet1CalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA8100R: TGA8100R;

implementation

uses
    GADMCOT
    ;

{$R *.DFM}

procedure TGA8100R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA8100R := nil;
   Action := caFree;
end;

procedure TGA8100R.CDSet1CalcFields(DataSet: TDataSet);
begin
   if Length(DataSet.FieldByName('JOB_CD').AsString) > 0 then
     DataSet.FieldByName('Ca_Duty').AsString := DataSet.FieldByName('Lu_JOB_CD').AsString
   else
     DataSet.FieldByName('Ca_Duty').AsString := DataSet.FieldByName('Lu_DUTY_CD1').AsString;  
end;

end.
