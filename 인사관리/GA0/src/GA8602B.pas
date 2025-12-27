unit GA8602B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, quickrpt, Qrctrls, Db, DBClient, ADODB;

type
  TGA8602R = class(TForm)
    QuickRep1: TQuickRep;
    TitleBand1: TQRBand;
    ColumnHeaderBand1: TQRBand;
    DetailBand1: TQRBand;
    SummaryBand1: TQRBand;
    PageFooterBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel6: TQRLabel;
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
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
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
    QRSysData2: TQRSysData;
    QRLabel7: TQRLabel;
    QRLabel23: TQRLabel;
    QRSysData3: TQRSysData;
    QRLabel21: TQRLabel;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabelYr: TQRLabel;
    QRLabelWorkAt: TQRLabel;
    QRSysData1: TQRSysData;
    QRLabel5: TQRLabel;
    QRShape3: TQRShape;
    QRShape4: TQRShape;
    CDSet1: TADOQuery;
    CDSet1LuENG: TStringField;
    CDSet1LuSELECT: TStringField;
    CDSet1LuNEC: TStringField;
    CDSet1LuSUBJECT: TStringField;
    CDSet1LuSCHOOL: TStringField;
    CDSet1LuJOBTYPE: TStringField;
    CDSet1LuFIELD: TStringField;
    CDSet1LuPOSRK: TStringField;
    CDSet1Ca_NO: TIntegerField;
    CDSet1YR: TStringField;
    CDSet1EXP_WORKAT: TBCDField;
    CDSet1EXMNO: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1FIELD_CD: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN_BIRTH: TStringField;
    CDSet1LST_SCHOOL_NM: TStringField;
    CDSet1SUBJECT_CD: TStringField;
    CDSet1BOHUN_YN: TStringField;
    CDSet1ADDPTS: TBCDField;
    CDSet1NEC_SBJT_CD: TStringField;
    CDSet1ENG_SBJT_CD: TStringField;
    CDSet1SELECT_SBJT_CD: TStringField;
    CDSet1EXM_RSLT_NEC: TBCDField;
    CDSet1EXM_RSLT_ENG: TBCDField;
    CDSet1EXM_RSLT_SELECT: TBCDField;
    CDSet1EXM_TOTAL: TBCDField;
    CDSet1EXM_AVR: TBCDField;
    CDSet1EXM_RKNG: TBCDField;
    CDSet1EXM_PASS: TStringField;
    CDSet1FACE_TEST_T: TBCDField;
    CDSet1PRAC_TEST_T: TBCDField;
    CDSet1INTV_TEST_T: TBCDField;
    CDSet1INTV_TEST_AVR: TBCDField;
    CDSet1INTV_TEST_RKNG: TBCDField;
    CDSet1INTV_TEST_PASS: TStringField;
    CDSet1PTEST_PASSYN: TStringField;
    CDSet1EDIT_DTE: TStringField;
    CDSet1EDIT_ID: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA8602R: TGA8602R;

implementation

uses GADMCOT;

{$R *.DFM}

end.
