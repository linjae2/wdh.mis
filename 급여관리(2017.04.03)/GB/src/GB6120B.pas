unit GB6120B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, QuickRpt, Qrctrls, Db, ADODB;

type
  TGB6120R = class(TForm)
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
    QRLabel13: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    qrlb_Sequence: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel12: TQRLabel;
    qrdbtx_Id: TQRDBText;
    qrdbtx_Nm: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText7: TQRDBText;
    QRExpr15: TQRExpr;
    QRDBText1: TQRDBText;
    QRExpr2: TQRExpr;
    PageFooterBand1: TQRBand;
    QRLabel18: TQRLabel;
    QRShape4: TQRShape;
    QRGroup1: TQRGroup;
    QRBand1: TQRBand;
    QRLabel22: TQRLabel;
    QRExpr9: TQRExpr;
    QRExpr11: TQRExpr;
    QRExpr12: TQRExpr;
    QRExpr16: TQRExpr;
    QRShape9: TQRShape;
    QRShape5: TQRShape;
    QRLabel14: TQRLabel;
    QRExpr7: TQRExpr;
    QRShape6: TQRShape;
    QRShape7: TQRShape;
    QRLabel9: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel23: TQRLabel;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    qrlb_Year: TQRLabel;
    CDSet1: TADOQuery;
    CDSet1Lu_JobNm: TStringField;
    CDSet1ID: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1NM: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1NEW_PYSTEP: TStringField;
    CDSet1SSN: TStringField;
    CDSet1NORMAL_SAL: TFloatField;
    CDSet1NOREST_ALW: TFloatField;
    CDSet1YMVAC_OCCR: TIntegerField;
    CDSet1YRVAC_OCCR: TIntegerField;
    CDSet1A_YRV_OCCR: TIntegerField;
    CDSet1YR_TOT: TIntegerField;
    CDSet1BEGIN_DT: TStringField;
    CDSet1END_DT: TStringField;
    CDSet1PA_AMT: TFloatField;
    CDSet1BON_AMT: TFloatField;
    CDSet1CREATE_M: TBCDField;
    CDSet1CREATE_Y: TBCDField;
    CDSet1CREATE_N: TBCDField;
    CDSet1CREATE_TOT: TBCDField;
    procedure QRBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB6120R: TGB6120R;

implementation

uses GB6100T, GBDMT;

{$R *.DFM}

procedure TGB6120R.QuickRep1BeforePrint(Sender: TCustomQuickRep;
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

procedure TGB6120R.QRBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  QRExpr15.Reset;
end;

procedure TGB6120R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

end.
