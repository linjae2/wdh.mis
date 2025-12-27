unit GB1320B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, ADODB, DB;

type
  TGB1320R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    DetailBand1: TQRBand;
    qrdbtx_Id: TQRDBText;
    qrdbtx_Nm: TQRDBText;
    qrdbtx_Jobtype_Cd: TQRDBText;
    QRDBText3: TQRDBText;
    qrdbtx_Cost_Unt_Nm: TQRDBText;
    QRDBText45: TQRDBText;
    QRDBText48: TQRDBText;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRDBText15: TQRDBText;
    QRDBText5: TQRDBText;
    QRShape2: TQRShape;
    QRLabel14: TQRLabel;
    QRLabel1: TQRLabel;
    qrlb_Y_M: TQRLabel;
    QRLabel26: TQRLabel;
    qrlb_Date: TQRLabel;
    qrlb_Page: TQRLabel;
    QRShape1: TQRShape;
    QRSysData_Page: TQRSysData;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel57: TQRLabel;
    QRLabel62: TQRLabel;
    QRLabel63: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRShape3: TQRShape;
    PageFooterBand1: TQRBand;
    QRLabel18: TQRLabel;
    QRShape5: TQRShape;
    QRShape7: TQRShape;
    qrlb_Sysdate: TQRLabel;
    QRExpr4: TQRExpr;
    DS2: TDataSource;
    QRExpr5: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr1: TQRExpr;
    QRExpr3: TQRExpr;
    QRLabel27: TQRLabel;
    CDSet2: TADOQuery;
    CDSet2Lu_Lg_Jobtype: TStringField;
    CDSet2Lu_JikJong: TStringField;
    CDSet2Lu_JikGub: TStringField;
    CDSet2Lu_CostUntCd: TStringField;
    CDSet2Lu_PyBnkNm: TStringField;
    CDSet2Lu_SvgBnkNm: TStringField;
    CDSet2Lu_SvgNm: TStringField;
    CDSet2JOBTYPE1_CD: TStringField;
    CDSet2POSRK_CD: TStringField;
    CDSet2ID: TStringField;
    CDSet2JOBTYPE_CD: TStringField;
    CDSet2NM: TStringField;
    CDSet2COST_UNT_CD: TStringField;
    CDSet2NEW_PYSTEP: TStringField;
    CDSet2SSN: TStringField;
    CDSet2IN_HOSPI_DT: TStringField;
    CDSet2PY_BNK_CD1: TStringField;
    CDSet2PY_BOOK_1: TStringField;
    CDSet2MIDDLE_MN: TFloatField;
    CDSet2HIGH_MN: TFloatField;
    CDSet2LFUND_DEDCD: TStringField;
    CDSet2BNKLN_DEDCD: TStringField;
    CDSet2DON_MN: TFloatField;
    CDSet2TEACH_NUM600: TFloatField;
    CDSet2SVG_CLS: TStringField;
    CDSet2BNK_CD: TStringField;
    CDSet2ACCNO: TStringField;
    CDSet2PY_SDT: TStringField;
    CDSet2EDT: TStringField;
    CDSet2YR_PY_MONY: TFloatField;
    CDSet2MN_PY_MONY: TFloatField;
    CDSet2UNFEE_DEDCD: TStringField;
    CDSet2SPSE: TStringField;
    CDSet2PY_YR: TBCDField;
    CDSet2DTAX_SP: TIntegerField;
    CDSet2SPRT: TIntegerField;
    ChildBand1: TQRChildBand;
    ADOQuery1: TADOQuery;
    QRDBText11: TQRDBText;
    CDSet2CAL_STRING: TStringField;
    CDSet2ROLD_SPRT: TIntegerField;
    CDSet2CRIPPLE: TIntegerField;
    CDSet2F_HUSEH: TStringField;
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure qrdbtx_Py_SdtPrint(sender: TObject; var Value: String);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure CDSet2CalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB1320R: TGB1320R;

implementation

uses GBDMT, mutils;

{$R *.DFM}

procedure TGB1320R.CDSet1CalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('serial').Value := DataSet.RecNo;
end;

procedure TGB1320R.qrdbtx_Py_SdtPrint(sender: TObject; var Value: String);
begin
   if (Value = '    -  -  ') then Value := '';
end;

procedure TGB1320R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TGB1320R.CDSet2CalcFields(DataSet: TDataSet);
begin
    DataSet.FieldByName('CAL_STRING').value := f_SpaceFillString3(1,IntToStr(StrToIntDef(DataSet.FieldByName('SPSE').AsString,0)))
                                             + f_SpaceFillString3(1,IntToStr(StrToIntDef(DataSet.FieldByName('DTAX_SP').AsString,0)))
                                             + f_SpaceFillString3(1,IntToStr(StrToIntDef(DataSet.FieldByName('SPRT').AsString,0)))
                                             + f_SpaceFillString3(1,IntToStr(StrToIntDef(DataSet.FieldByName('ROLD_SPRT').AsString,0)))
                                             + f_SpaceFillString3(1,IntToStr(StrToIntDef(DataSet.FieldByName('CRIPPLE').AsString,0)))
                                             + f_SpaceFillString3(1,IntToStr(StrToIntDef(DataSet.FieldByName('F_HUSEH').AsString,0)));
end;

end.
