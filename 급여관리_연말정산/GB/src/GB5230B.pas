unit GB5230B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, DB, ADODB;

type
  TGB5230R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    ColumnHeaderBand1: TQRBand;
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
    QRLabel15: TQRLabel;
    DetailBand1: TQRBand;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    qrlb_Sequence: TQRLabel;
    QRLabel64: TQRLabel;
    QRLabel25: TQRLabel;
    qrlb_Sysdate: TQRLabel;
    QRSysData1: TQRSysData;
    qrlb_Date: TQRLabel;
    qrlb_Page: TQRLabel;
    QRShape2: TQRShape;
    QRLabel2: TQRLabel;
    qrlb_YYYY: TQRLabel;
    DS1: TDataSource;
    qrdbtx_Nm: TQRDBText;
    qrdbtx_Ssn: TQRDBText;
    qrdbtx_Id: TQRDBText;
    qrdbtx_Jobtype_Cd: TQRDBText;
    qrdbtx_Prwrk_Seq: TQRDBText;
    qrdbtx_Buisno: TQRDBText;
    qrdbtx_Co_Nm: TQRDBText;
    qrdbtx_Py_Sum: TQRDBText;
    qrdbtx_Bns_Sum: TQRDBText;
    qrdbtx_Needmny1: TQRDBText;
    qrdbtx_Insmony: TQRDBText;
    qrdbtx_Fnd_Outgo: TQRDBText;
    qrdbtx_Incom_Tax: TQRDBText;
    qrdbtx_Resid_Tax: TQRDBText;
    qrdbtx_Needmny2: TQRDBText;
    qrdbtx_Ca_Serial: TQRDBText;
    QRLabel1: TQRLabel;
    qrdbtx_LuPosrkNm: TQRDBText;
    qrdbtx_New_Pystep: TQRDBText;
    qrdbtx_LuJobNm: TQRDBText;
    QRLabel14: TQRLabel;
    PageFooterBand1: TQRBand;
    QRLabel18: TQRLabel;
    QRShape5: TQRShape;
    QRLabel21: TQRLabel;
    CDset1: TADOQuery;
    CDSet1Lu_JikJong: TStringField;
    CDSet1Lu_JikGub: TStringField;
    CDset1Ca_Serial: TIntegerField;
    CDset1ID: TStringField;
    CDset1ADJMT_DT: TStringField;
    CDset1PRWRK_SEQ: TIntegerField;
    CDset1PRWRK_CD: TStringField;
    CDset1BUISNO: TStringField;
    CDset1CO_NM: TStringField;
    CDset1JOBTYPE_CD: TStringField;
    CDset1NM: TStringField;
    CDset1SSN: TStringField;
    CDset1JOBTYPE1_CD: TStringField;
    CDset1POSRK_CD: TStringField;
    CDset1NEW_PYSTEP: TStringField;
    CDset1OLD_PYSTEP: TStringField;
    CDset1CU_DUTY_CD: TStringField;
    CDset1COST_UNT_CD: TStringField;
    CDset1IN_HOSPI_DT: TStringField;
    CDset1PY_SUM: TBCDField;
    CDset1BNS_SUM: TBCDField;
    CDset1INSMONY: TBCDField;
    CDset1CARE_MONY: TBCDField;
    CDset1EDU_MONY: TBCDField;
    CDset1NEEDMNY1: TBCDField;
    CDset1NEEDMNY2: TBCDField;
    CDset1WKINCM: TBCDField;
    CDset1FND_OUTGO: TBCDField;
    CDset1HOUSE_FND: TBCDField;
    CDset1SSVING: TBCDField;
    CDset1PENS_SVG: TBCDField;
    CDset1TAX_D_1: TBCDField;
    CDset1TAX_D_2: TBCDField;
    CDset1INCOM_TAX: TBCDField;
    CDset1RESID_TAX: TBCDField;
    CDset1SPARE_1: TBCDField;
    CDset1SPARE_2: TBCDField;
    CDset1SPARE_3: TBCDField;
    CDset1SPARE_4: TBCDField;
    CDset1EDIT_DT: TStringField;
    CDset1EDIT_ID: TStringField;
    QRShape1: TQRShape;
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB5230R: TGB5230R;

implementation

uses GBDMT;

{$R *.DFM}

procedure TGB5230R.CDSet1CalcFields(DataSet: TDataSet);
begin
  with DataSet do
  begin
  if RecNo > 0 then
    FieldByName('Ca_Serial').Value := RecNo
  else
    FieldByName('Ca_Serial').Value := RecordCount + 1;
  end;
end;

procedure TGB5230R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

end.
