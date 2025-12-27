unit GB3810B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db, ADODB;

type
  TGB3810R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRShape2: TQRShape;
    QRLabel14: TQRLabel;
    QRLabel1: TQRLabel;
    qrlb_Date: TQRLabel;
    qrlb_Page: TQRLabel;
    QRSysData_Page: TQRSysData;
    qrlb_Sysdate: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel19: TQRLabel;
    QRShape1: TQRShape;
    QRShape3: TQRShape;
    QRLabel6: TQRLabel;
    DetailBand1: TQRBand;
    qrdbtx_Bo_6: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRExpr1: TQRExpr;
    PageFooterBand1: TQRBand;
    QRLabel18: TQRLabel;
    QRShape5: TQRShape;
    SummaryBand1: TQRBand;
    QRLabel10: TQRLabel;
    QRShape4: TQRShape;
    QRShape6: TQRShape;
    QRGroup1: TQRGroup;
    QRBand1: TQRBand;
    QRShape7: TQRShape;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel11: TQRLabel;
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
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRShape39: TQRShape;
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
    QRShape57: TQRShape;
    QRShape58: TQRShape;
    QRShape59: TQRShape;
    QRShape60: TQRShape;
    QRShape61: TQRShape;
    QRShape62: TQRShape;
    QRLabel12: TQRLabel;
    QRExpr8: TQRExpr;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    QRExpr11: TQRExpr;
    QRExpr12: TQRExpr;
    QRExpr13: TQRExpr;
    qrs_UnderLine2: TQRShape;
    QRShape55: TQRShape;
    QRShape56: TQRShape;
    QRShape63: TQRShape;
    QRShape64: TQRShape;
    QRShape65: TQRShape;
    QRShape66: TQRShape;
    QRShape67: TQRShape;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRExpr14: TQRExpr;
    QRShape68: TQRShape;
    qrs_VLine1: TQRShape;
    qrs_VLine2: TQRShape;
    qrs_VLine3: TQRShape;
    qrs_VLine4: TQRShape;
    qrdb_ID: TQRDBText;
    qrdb_NM: TQRDBText;
    qrdb_POSRK: TQRDBText;
    qrdb_JOB: TQRDBText;
    qrs_UnderLine1: TQRShape;
    qrlb_Count: TQRLabel;
    CDSet1: TADOQuery;
    CDSet1Ca_GB: TStringField;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1GB: TStringField;
    CDSet1CH_NM: TStringField;
    CDSet1CH_YM: TStringField;
    CDSet1CH_AMT1: TFloatField;
    CDSet1CH_AMT2: TFloatField;
    CDSet1CH_AMT3: TFloatField;
    CDSet1CH_AMT4: TFloatField;
    CDSet1CH_AMT5: TFloatField;
    CDSet1EDIT_DT: TStringField;
    CDSet1EDIT_ID: TStringField;
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure QRGroup1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure DetailBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    sID:String;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB3810R: TGB3810R;

implementation

uses GBDMT;

{$R *.DFM}

procedure TGB3810R.CDSet1CalcFields(DataSet: TDataSet);
begin
  if CDSet1GB.Value = '1' Then
    CDSet1Ca_GB.Value := '중고'
  else
    CDSet1Ca_GB.Value := '대학';
end;

procedure TGB3810R.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  QRGroup1.Height := 0;
  qrlb_Count.Caption := '0';
end;

procedure TGB3810R.QRGroup1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  sID := CDSet1ID.Value;
  qrlb_Count.Caption := IntToStr(StrToInt(qrlb_Count.Caption) + 1);

  qrlb_Count.Enabled := True;
  qrdb_ID.Enabled := True;
  qrdb_NM.Enabled := True;
  qrdb_JOB.Enabled := True;
  qrdb_POSRK.Enabled := True;
  qrs_VLine1.Enabled := True;
  qrs_VLine2.Enabled := True;
  qrs_VLine3.Enabled := True;
  qrs_VLine4.Enabled := True;
  qrs_UnderLine1.Enabled := True;
end;

procedure TGB3810R.DetailBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  qrlb_Count.Enabled := False;
  qrdb_ID.Enabled := False;
  qrdb_NM.Enabled := False;
  qrdb_JOB.Enabled := False;
  qrdb_POSRK.Enabled := False;
  qrs_VLine1.Enabled := False;
  qrs_VLine2.Enabled := False;
  qrs_VLine3.Enabled := False;
  qrs_VLine4.Enabled := False;
  qrs_UnderLine1.Enabled := False;

end;

procedure TGB3810R.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if QuickRep1.DataSet.RecNo = QuickRep1.DataSet.RecordCount Then
  begin
    qrs_UnderLine1.Enabled := True;
    exit;
  end;

  QuickRep1.DataSet.Next;

  if sID <> CDSet1ID.Value Then
    qrs_UnderLine1.Enabled := True;

  QuickRep1.DataSet.Prior;
end;

procedure TGB3810R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

end.
