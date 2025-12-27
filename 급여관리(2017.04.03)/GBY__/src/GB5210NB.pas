unit GB5210NB;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, ADODB, QRCtrls, QuickRpt, ExtCtrls;

type
  TGB5210RN = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRShape2: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    qrlb_Sequence1: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel19: TQRLabel;
    QRSysData4: TQRSysData;
    qrlb_Sequence: TQRLabel;
    qrlb_Sysdate: TQRLabel;
    QRLabel47: TQRLabel;
    QRLabel48: TQRLabel;
    QRLabel49: TQRLabel;
    QRLabel50: TQRLabel;
    QRLabel51: TQRLabel;
    QRLabel52: TQRLabel;
    QRLabel53: TQRLabel;
    QRLabel57: TQRLabel;
    QRLabel58: TQRLabel;
    QRLabel59: TQRLabel;
    QRLabel60: TQRLabel;
    QRLabel63: TQRLabel;
    QRLabel64: TQRLabel;
    QRLabel65: TQRLabel;
    QRLabel66: TQRLabel;
    QRLabel68: TQRLabel;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    DetailBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText15: TQRDBText;
    QRDBText17: TQRDBText;
    QRDBText18: TQRDBText;
    QRDBText23: TQRDBText;
    QRShape3: TQRShape;
    QRDBText14: TQRDBText;
    QRBand1: TQRBand;
    QRLabel4: TQRLabel;
    QRShape4: TQRShape;
    DS1: TDataSource;
    CDSET1: TADOQuery;
    CDSET1CAL: TStringField;
    CDSET1Ca_Serial: TIntegerField;
    CDSET1ID: TStringField;
    CDSET1JOBTYPE_CD: TStringField;
    CDSET1NM: TStringField;
    CDSET1SSN: TStringField;
    CDSET1JOBTYPE1_CD: TStringField;
    CDSET1POSRK_CD: TStringField;
    CDSET1PYSTEP: TStringField;
    CDSET1COST_UNT_CD: TStringField;
    CDSET1IN_HOSPI_DT: TStringField;
    CDSET1WOMAN_CHK: TIntegerField;
    CDSET1SPSE_VAL: TIntegerField;
    CDSET1SPRT_VAL: TIntegerField;
    CDSET1MATE_VAL: TIntegerField;
    CDSET1CHILD_VAL: TIntegerField;
    CDSET1OLD70_VAL: TIntegerField;
    CDSET1INSUR01: TBCDField;
    CDSET1INSUR02: TBCDField;
    CDSET1MEDI01: TBCDField;
    CDSET1MEDI02: TBCDField;
    CDSET1EDUC01: TBCDField;
    CDSET1EDUC02: TBCDField;
    CDSET1EDUC03: TBCDField;
    CDSET1EDUC04: TBCDField;
    CDSET1EDUC05: TBCDField;
    CDSET1HFUND01: TBCDField;
    CDSET1HFUND02: TBCDField;
    CDSET1HFUND03: TBCDField;
    CDSET1HFUND04: TBCDField;
    CDSET1HFUND05: TBCDField;
    CDSET1HFUND06: TBCDField;
    CDSET1HFUND07: TBCDField;
    CDSET1GIFT10: TBCDField;
    CDSET1GIFT20: TBCDField;
    CDSET1GIFT21: TBCDField;
    CDSET1GIFT30: TBCDField;
    CDSET1GIFT40: TBCDField;
    CDSET1GIFT41: TBCDField;
    CDSET1GIFT42: TBCDField;
    CDSET1HMOVE: TIntegerField;
    CDSET1PEMP01: TBCDField;
    CDSET1PEMP02: TBCDField;
    CDSET1PEMP03: TBCDField;
    CDSET1CARD01: TBCDField;
    CDSET1CARD02: TBCDField;
    CDSET1CARD04: TBCDField;
    CDSET1CARD05: TBCDField;
    CDSET1CHILD_VAL_ADD: TIntegerField;
    CDSET1CHILDBIRTH_VAL: TIntegerField;
    CDSET1OLD60_VAL: TIntegerField;
    CDSET1HFUND08: TBCDField;
    CDSET1HFUND09: TBCDField;
    CDSET1HFUND10: TBCDField;
    CDSET1FUND1: TBCDField;
    CDSET1FUND2: TBCDField;
    CDSET1FUND3: TBCDField;
    QRLabel74: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel73: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel76: TQRLabel;
    QRLabel75: TQRLabel;
    QRLabel78: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel81: TQRLabel;
    QRLabel80: TQRLabel;
    QRLabel71: TQRLabel;
    QRLabel70: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel69: TQRLabel;
    QRLabel85: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel84: TQRLabel;
    QRLabel83: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRDBText8: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText16: TQRDBText;
    QRDBText19: TQRDBText;
    QRDBText20: TQRDBText;
    QRDBText21: TQRDBText;
    QRDBText22: TQRDBText;
    QRDBText24: TQRDBText;
    QRDBText25: TQRDBText;
    QRDBText26: TQRDBText;
    QRDBText27: TQRDBText;
    QRDBText28: TQRDBText;
    QRDBText29: TQRDBText;
    QRDBText30: TQRDBText;
    QRDBText31: TQRDBText;
    QRDBText32: TQRDBText;
    QRDBText33: TQRDBText;
    QRDBText34: TQRDBText;
    QRDBText35: TQRDBText;
    QRDBText36: TQRDBText;
    QRDBText37: TQRDBText;
    QRDBText38: TQRDBText;
    QRDBText39: TQRDBText;
    QRLabel13: TQRLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure CDSET1CalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB5210RN: TGB5210RN;

implementation
uses GBDMT, mutils;
{$R *.dfm}

procedure TGB5210RN.FormClose(Sender: TObject; var Action: TCloseAction);
begin
 Action := caFree;
end;

procedure TGB5210RN.CDSET1CalcFields(DataSet: TDataSet);
begin
   with DataSet do
   begin
    FieldByName('CAL').value := f_SpaceFillString3(1, FieldByName('MATE_VAL').AsString)   // 배우자
                              + f_SpaceFillString3(1, FieldByName('SPSE_VAL').AsString)   // 부양가족
                              //2010.02.04 막음
                            //  + f_SpaceFillString3(1, FieldByName('OLD60_VAL').AsString)  // 경로60
                              + f_SpaceFillString3(1, FieldByName('OLD70_VAL').AsString)  // 경로70
                              + f_SpaceFillString3(1, FieldByName('SPRT_VAL').AsString)   // 장애인
                              + f_SpaceFillString3(1, FieldByName('WOMAN_CHK').AsString)  // 부녀자
                              + f_SpaceFillString3(1, FieldByName('CHILD_VAL').AsString)  // 자녀양육
                              + f_SpaceFillString3(1, FieldByName('CHILDBIRTH_VAL').AsString) // 출산, 입양
                              + f_SpaceFillString3(1, FieldByName('CHILD_VAL_ADD').AsString); // 다자녀..


    if RecNo > 0 then
      FieldByName('Ca_Serial').Value := RecNo
    else
      FieldByName('Ca_Serial').Value := RecordCount + 1;
  end;
end;
end.
