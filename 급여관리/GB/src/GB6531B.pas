unit GB6531B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db, DBClient, Grids,DBGrids, ADODB;

type
  TGB6531R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel14: TQRLabel;
    qrlb_Date: TQRLabel;
    qrlb_Page: TQRLabel;
    QRSysData_Page: TQRSysData;
    QRLabel1: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel2: TQRLabel;
    QRdbtx_Bnk_Nm: TQRDBText;
    DetailBand1: TQRBand;
    qrdbtx_Id: TQRDBText;
    qrdbtx_Nm: TQRDBText;
    qrdbtx_Ssn: TQRDBText;
    qrdbtx_Py_Sdt: TQRDBText;
    qrdbtx_Py_Yr: TQRDBText;
    qrdbtx_Mn_Py_Mony: TQRDBText;
    qrdbtx_Edt: TQRDBText;
    qrdbtx_In_Hospi_Dt: TQRDBText;
    qrdbtx_Jobtype_Cd: TQRDBText;
    qrdbtx_New_Pystep: TQRDBText;
    PageFooterBand1: TQRBand;
    QRLabel18: TQRLabel;
    qrlb_Sysdate: TQRLabel;
    DS1: TDataSource;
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
    qrdbtx_Svg_Nm: TQRDBText;
    QRShape2: TQRShape;
    QRShape1: TQRShape;
    qrlb_Sequence: TQRLabel;
    QRSysData1: TQRSysData;
    QRLabel17: TQRLabel;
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
    CDSet1JOBTYPE1_CD: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1NEW_PYSTEP: TStringField;
    CDSet1IN_HOSPI_DT: TStringField;
    CDSet1PY_YR: TStringField;
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure qrdbtx_SerialPrint(sender: TObject; var Value: String);
    procedure QRdbtx_Bnk_NmPrint(sender: TObject; var Value: String);
    procedure qrdbtx_Svg_NmPrint(sender: TObject; var Value: String);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    sOldBank : String ;
    nNum : Integer ;
  public
    { Public declarations }
  end;

var
  GB6531R: TGB6531R;

implementation

uses GBDMT, GB1120T;

{$R *.DFM}

procedure TGB6531R.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if (sOldBank <> CDSet1.FieldByName('BNK_CD').Value) then
  begin
    if (sOldBank <> '') then begin
      nNum := 0;
      QuickRep1.NewPage;
    end;
    sOldBank := CDSet1.FieldByName('BNK_CD').Value;
//    Inc(nNum);
  end;
  Inc(nNum);
end;

procedure TGB6531R.FormCreate(Sender: TObject);
begin
  sOldBank := '';
  nNum := 0;
  if GBDMS.CDSet_Svg_Cls.Active = False then GBDMS.CDSet_Svg_Cls.Active := True;
  if GBDMS.CDSet_Bank1.Active = False then GBDMS.CDSet_Bank1.Active := True;
end;

procedure TGB6531R.qrdbtx_SerialPrint(sender: TObject; var Value: String);
begin
  Value := IntToStr(nNum);
end;

procedure TGB6531R.QRdbtx_Bnk_NmPrint(sender: TObject; var Value: String);
begin
  with GBDMS.CDSet_Bank1 do begin
    Filter := 'LARGRP_CD = ''C'' AND SMAGRP_CD = ''' +
              CDSet1.FieldByName('BNK_CD').Value + '''';
    Value := FieldByName('KOR_NM').Value;
  end;
end;

procedure TGB6531R.qrdbtx_Svg_NmPrint(sender: TObject; var Value: String);
begin
  with GBDMS.CDSet_Svg_Cls do begin
    Filter := 'LARGRP_CD = ''D'' AND SMAGRP_CD = ''' +
              CDSet1.FieldByName('SVG_CLS').Value + '''';
    Value := FieldByName('KOR_NM').Value;
  end;
end;

procedure TGB6531R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action:=caFree;
end;

end.
