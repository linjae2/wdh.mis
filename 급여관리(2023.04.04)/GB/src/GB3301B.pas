unit GB3301B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db, ADODB;

type
  TGB3301R = class(TForm)
    PageHeaderBand1: TQRBand;
    QRShape2: TQRShape;
    QRLabel14: TQRLabel;
    qrlb_Date: TQRLabel;
    qrlb_Page: TQRLabel;
    QRSysData_Page: TQRSysData;
    QRLabel1: TQRLabel;
    qrlb_Y_M: TQRLabel;
    qrlb_Sysdate: TQRLabel;
    DetailBand1: TQRBand;
    qrdbtx_Bo_4: TQRDBText;
    qrdbtx_Bo_5: TQRDBText;
    qrdbtx_Bo_6: TQRDBText;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRDBText1: TQRDBText;
    SummaryBand1: TQRBand;
    QRLabel10: TQRLabel;
    QRExpr2: TQRExpr;
    QuickRep1: TQuickRep;
    QRExpr_Count: TQRExpr;
    QRDBText5: TQRDBText;
    QRLabel19: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel13: TQRLabel;
    qrlb_Sequence: TQRLabel;
    PageFooterBand1: TQRBand;
    QRLabel18: TQRLabel;
    QRShape5: TQRShape;
    QRShape1: TQRShape;
    QRShape6: TQRShape;
    QRShape4: TQRShape;
    QRShape3: TQRShape;
    QRGroup1: TQRGroup;
    QRBand1: TQRBand;
    QRLabel4: TQRLabel;
    QRExpr1: TQRExpr;
    QRShape7: TQRShape;
    QRShape8: TQRShape;
    CDSet1: TADOQuery;
    CDSet1Lu_JobNm: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1ID: TStringField;
    CDSet1SSN: TStringField;
    CDSet1NM: TStringField;
    CDSet1CAREINS_NO: TStringField;
    CDSet1NPEN_GRCD: TStringField;
    CDSet1NPEN_MONY: TFloatField;
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB3301R: TGB3301R;

implementation

uses GBDMT, GB3300T;

{$R *.DFM}

procedure TGB3301R.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  QRGroup1.Height := 0;

  if GB3300S.pn_Seq1.Caption <> GB3300S.cbx_Jobtype_Cd.Caption Then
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

procedure TGB3301R.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  {직종이 한가지인 경우는 SUB-TOTAL을 출력하지 않음}
  if (QRBand1.Tag = 0) and (CDSet1.Eof = True) Then
    QRBand1.Enabled := False;
  QRBand1.Tag := 1;
end;

procedure TGB3301R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

end.
