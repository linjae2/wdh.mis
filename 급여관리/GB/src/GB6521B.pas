unit GB6521B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db, DBClient, ADODB;

type
  TGB6521R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRShape2: TQRShape;
    QRShape1: TQRShape;
    QRLabel14: TQRLabel;
    qrlb_Date: TQRLabel;
    qrlb_Page: TQRLabel;
    QRSysData_Page: TQRSysData;
    QRLabel1: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel15: TQRLabel;
    qrdbtx_Svg_Nm: TQRDBText;
    DetailBand1: TQRBand;
    qrdbtx_Id: TQRDBText;
    qrdbtx_Nm: TQRDBText;
    qrdbtx_Ssn: TQRDBText;
    qrdbtx_Py_Sdt: TQRDBText;
    qrdbtx_Py_Yr: TQRDBText;
    qrdbtx_Mn_Py_Mony: TQRDBText;
    qrdbtx_Edt: TQRDBText;
    qrdbtx_Jobtype_Cd: TQRDBText;
    qrdbtx_New_Pystep: TQRDBText;
    PageFooterBand1: TQRBand;
    QRLabel18: TQRLabel;
    qrlb_Sysdate: TQRLabel;
    DS1: TDataSource;
    QRLabel9: TQRLabel;
    qrdbtx_Bnk_Nm: TQRDBText;
    QRLabel17: TQRLabel;
    QRDBText3: TQRDBText;
    qrdbtx_Cost_Unt_Nm: TQRDBText;
    QRDBText1: TQRDBText;
    QRLabel19: TQRLabel;
    QRSysData1: TQRSysData;
    qrlb_Sequence: TQRLabel;
    CDSet1: TADOQuery;
    CDSet1ID: TStringField;
    CDSet1SVG_CLS: TStringField;
    CDSet1BNK_CD: TStringField;
    CDSet1ACCNO: TStringField;
    CDSet1PY_SDT: TStringField;
    CDSet1EDT: TStringField;
    CDSet1CANCEL_DT: TStringField;
    CDSet1YR_PY_MONY: TFloatField;
    CDSet1MN_PY_MONY: TFloatField;
    CDSet1BOS_SUPP: TFloatField;
    CDSet1END_CLS: TStringField;
    CDSet1EDIT_DT: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1NEW_PYSTEP: TStringField;
    CDSet1IN_HOSPI_DT: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1Lu_BnkNm: TStringField;
    CDSet1Lu_CostUntNm: TStringField;
    CDSet1PY_YR: TStringField;
    procedure qrdbtx_Svg_NmPrint(sender: TObject; var Value: String);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB6521R: TGB6521R;

implementation

uses GBDMT, GB1120T;

{$R *.DFM}

procedure TGB6521R.qrdbtx_Svg_NmPrint(sender: TObject; var Value: String);
begin
  with GBDMS.CDSet_Svg_Cls do begin
    Filter := 'LARGRP_CD = ''D'' AND SMAGRP_CD = ''' +
              CDSet1.FieldByName('SVG_CLS').Value + '''';
    Value := FieldByName('KOR_NM').Value;
  end;
end;

procedure TGB6521R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action:=caFree;
end;

procedure TGB6521R.FormCreate(Sender: TObject);
begin
     if GBDMS.CDSet_Bank1.Active = False then GBDMS.CDSet_Bank1.Active := True;
     if GBDMS.CDSet098.Active = False then GBDMS.CDSet098.Active := True;
end;

end.
