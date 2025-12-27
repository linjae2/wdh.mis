unit GE4606B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db,      
    ADODB;

type
  TGE4606R0 = class(TForm)
    CDSet_DailyOut: TADOQuery;
    CDSet_DailyOutDEPT_CD: TStringField;
    CDSet_DailyOutSEQ: TStringField;
    CDSet_DailyOutRECE_DEPT_CD: TStringField;
    CDSet_DailyOutQTY: TFloatField;
    CDSet_DailyOutASSET_CLS: TStringField;
    CDSet_DailyOutMTR_CD: TStringField;
    CDSet_DailyOutMTR_SUBCD: TStringField;
    CDSet_DailyOutMTR_NM_KOR: TStringField;
    CDSet_DailyOutMTR_NM_ENG2: TStringField;
    CDSet_DailyOutSZ: TStringField;
    CDSet_DailyOutUNT: TStringField;
    CDSet_DailyOutTOUT_DTE: TStringField;
    CDSet_DailyOutLuReceNm: TStringField;
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    QRLabel17: TQRLabel;
    QRShape6: TQRShape;
    QRShape4: TQRShape;
    QRLabel9: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel6: TQRLabel;
    QRShape1: TQRShape;
    QRLabel5: TQRLabel;
    QRLabel11: TQRLabel;
    QRShape3: TQRShape;
    QRBand1: TQRBand;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRGroup1: TQRGroup;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText3: TQRDBText;
    QRBand2: TQRBand;
    QRLabel14: TQRLabel;
    QRExpr1: TQRExpr;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4606R0: TGE4606R0;

implementation

uses GE4606T0, DBT1, DBT0;

{$R *.DFM}
end.
