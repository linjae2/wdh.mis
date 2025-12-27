unit GB6100B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db, ADODB;

type
  TGB6100R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel3: TQRLabel;
    DetailBand1: TQRBand;
    QRShape2: TQRShape;
    QRLabel1: TQRLabel;
    qrlb_Date: TQRLabel;
    qrlb_Page: TQRLabel;
    QRSysData_Page: TQRSysData;
    qrlb_Sysdate: TQRLabel;
    QRShape1: TQRShape;
    QRShape3: TQRShape;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel11: TQRLabel;
    SummaryBand1: TQRBand;
    QRLabel12: TQRLabel;
    QRExpr5: TQRExpr;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    PageFooterBand1: TQRBand;
    QRLabel18: TQRLabel;
    QRShape4: TQRShape;
    QRLabel14: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel19: TQRLabel;
    qrdbtx_Id: TQRDBText;
    qrdbtx_Nm: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText1: TQRDBText;
    qrdbtx_New_Pystep: TQRDBText;
    qrdbtx_Posrk_Cd: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRLabel20: TQRLabel;
    qrlb_Sequence: TQRLabel;
    QRDBText10: TQRDBText;
    QRLabel21: TQRLabel;
    QRExpr1: TQRExpr;
    QRGroup1: TQRGroup;
    QRBand1: TQRBand;
    QRLabel22: TQRLabel;
    QRExpr9: TQRExpr;
    QRShape8: TQRShape;
    QRExpr10: TQRExpr;
    QRExpr11: TQRExpr;
    QRExpr12: TQRExpr;
    QRExpr13: TQRExpr;
    QRExpr14: TQRExpr;
    QRShape9: TQRShape;
    QRExpr15: TQRExpr;
    QRExpr16: TQRExpr;
    QRExpr17: TQRExpr;
    CDSet1: TADOQuery;
    CDSet1Lu_JobNm: TStringField;
    CDSet1PSE_RET_DT: TStringField;
    CDSet1ID: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1JOBTYPE1_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1NEW_PYSTEP: TStringField;
    CDSet1IN_HOSPI_DT: TStringField;
    CDSet1PA_CLS: TStringField;
    CDSet1PA_DT: TStringField;
    CDSet1T_SALARY: TFloatField;
    CDSet1T_PY_MON: TIntegerField;
    CDSet1T_B: TFloatField;
    CDSet1T_B_MON: TIntegerField;
    CDSet1AVR_SALARY: TFloatField;
    CDSet1HRET_ALW: TFloatField;
    CDSet1RET_ALW: TFloatField;
    CDSet1RET_PY: TFloatField;
    CDSet1RETMN_APP: TFloatField;
    CDSet1RET_ALW_APP: TIntegerField;
    CDSet1EDIT_DT: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet1RG_YEAR: TIntegerField;
    CDSet1RG_MON: TIntegerField;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QRBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB6100R: TGB6100R;

implementation

uses GB6100T, GBDMT;

{$R *.DFM}

procedure TGB6100R.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  QRGroup1.Height := 0;

  if GB6100S.pn_Seq1.Caption <> GB6100S.cbx_Jobtype_Cd.Caption Then
  begin
    {Panel처음이 직종이 아니면 Group사용 안함}
    QRGroup1.Enabled := False;
    QRBand1.Enabled := False;
  end
  else
  begin
    QRGroup1.Enabled := True;
    QRBand1.Enabled := True;
  end;
end;

procedure TGB6100R.QRBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  QRExpr15.Reset;
end;

procedure TGB6100R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

end.
