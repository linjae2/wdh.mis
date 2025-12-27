unit GB6110B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db, ADODB ;

type
  TGB6110R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    DetailBand1: TQRBand;
    SummaryBand1: TQRBand;
    QRLabel3: TQRLabel;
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
    QRLabel15: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    qrlb_Sequence: TQRLabel;
    QRLabel21: TQRLabel;
    QRExpr1: TQRExpr;
    PageFooterBand1: TQRBand;
    QRLabel18: TQRLabel;
    QRShape4: TQRShape;
    qrdbtx_Id: TQRDBText;
    qrdbtx_Nm: TQRDBText;
    QRDBText2: TQRDBText;
    qrdbtx_New_Pystep: TQRDBText;
    qrdbtx_Posrk_Cd: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRExpr15: TQRExpr;
    QRGroup1: TQRGroup;
    QRBand1: TQRBand;
    QRLabel7: TQRLabel;
    QRLabel12: TQRLabel;
    QRDBText1: TQRDBText;
    QRDBText4: TQRDBText;
    QRExpr2: TQRExpr;
    QRLabel22: TQRLabel;
    QRExpr9: TQRExpr;
    QRExpr11: TQRExpr;
    QRExpr12: TQRExpr;
    QRExpr14: TQRExpr;
    QRExpr16: TQRExpr;
    QRShape9: TQRShape;
    QRShape5: TQRShape;
    QRLabel14: TQRLabel;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    QRShape6: TQRShape;
    QRShape7: TQRShape;
    CDSet1: TADOQuery;
    CDSet1Lu_JobNm: TStringField;
    CDSet1PSE_RET_DT: TStringField;
    CDSet1ID: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1NEW_PYSTEP: TStringField;
    CDSet1IN_HOSPI_DT: TStringField;
    CDSet1A_YR: TIntegerField;
    CDSet1A_MON: TIntegerField;
    CDSet1BEGIN_DT: TStringField;
    CDSet1END_DT: TStringField;
    CDSet1AVR_SALARY: TFloatField;
    CDSet1RET_TOT: TFloatField;
    CDSet1RET_BON: TFloatField;
    CDSet1RET_PA: TFloatField;
    CDSet1PA_MON: TBCDField;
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
  GB6110R: TGB6110R;

implementation

uses GBDMT, GB6100T;

{$R *.DFM}

procedure TGB6110R.QuickRep1BeforePrint(Sender: TCustomQuickRep;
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

procedure TGB6110R.QRBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  QRExpr15.Reset;
end;

procedure TGB6110R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

end.
