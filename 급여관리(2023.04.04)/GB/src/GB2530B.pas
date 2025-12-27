unit GB2530B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db, DBClient, ADODB;

type
  TGB2530R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRShape2: TQRShape;
    QRLabel14: TQRLabel;
    qrlb_Y_M: TQRLabel;
    DetailBand1: TQRBand;
    qrdbtx_Id: TQRDBText;
    qrdbtx_Nm: TQRDBText;
    qrdbtx_Ssn: TQRDBText;
    qrdbtx_Jobtype_Cd: TQRDBText;
    QRDBText3: TQRDBText;
    qrdbtx_Cost_Unt_Nm: TQRDBText;
    QRDBText52: TQRDBText;
    SummaryBand1: TQRBand;
    QRLabel11: TQRLabel;
    qrexpr_GrandTotal: TQRExpr;
    qrdbtx_LuJobNm: TQRDBText;
    qrexpr_Total: TQRExpr;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel63: TQRLabel;
    QRShape3: TQRShape;
    QRShape1: TQRShape;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    PageFooterBand1: TQRBand;
    QRLabel18: TQRLabel;
    QRShape4: TQRShape;
    qrlb_Date: TQRLabel;
    qrlb_Page: TQRLabel;
    QRSysData_Page: TQRSysData;
    qrlb_Sysdate: TQRLabel;
    QRLabel2: TQRLabel;
    qrlb_Sequence: TQRLabel;
    QRGroup1: TQRGroup;
    QRBand1: TQRBand;
    QRLabel12: TQRLabel;
    QRShape7: TQRShape;
    QRShape8: TQRShape;
    QRExpr2: TQRExpr;
    QRGroup2: TQRGroup;
    QRBand2: TQRBand;
    QRLabel16: TQRLabel;
    QRShape9: TQRShape;
    QRShape10: TQRShape;
    QRExpr3: TQRExpr;
    lblTitle: TQRLabel;
    QRExpr_Cnt2: TQRExpr;
    CDSet1: TADOQuery;
    CDSet1Lu_CostUntNm: TStringField;
    CDSet1Lu_BnkNm: TStringField;
    CDSet1Lu_JobNm: TStringField;
    CDSet1GB: TStringField;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1JOBTYPE1_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1NEW_PYSTEP: TStringField;
    CDSet1OLD_PYSTEP: TStringField;
    CDSet1CU_DUTY_CD: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1IN_HOSPI_DT: TStringField;
    CDSet1PY_BNK_CD1: TStringField;
    CDSet1PY_BOOK_1: TStringField;
    CDSet1PY_T_SUM: TFloatField;
    CDSet1NETINCOM: TFloatField;
    QRExpr_Cnt1: TQRExpr;
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QRBand2BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure PageHeaderBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure SummaryBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRGroup1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB2530R: TGB2530R;

implementation

uses GBDMT, GB2530T;

{$R *.DFM}

procedure TGB2530R.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  QRGroup1.Height := 0;
  QRGroup2.Height := 0;
  QRGroup2.Expression := 'CDSet1.JOBTYPE_CD';
  QRBand1.Tag := 0;
  QRBand2.Tag := 0;

  if GB2530S.pn_Seq1.Caption <> GB2530S.cbx_Jobtype_Cd.Caption Then
  begin
    {Panel처음이 직종이 아니면 Group사용 안함}
    QRGroup2.Enabled := False;
    QRBand2.Enabled := False;
    QRGroup1.ForceNewPage := True;
  end
  else
  begin
    {Panel처음이 직종이면 불입금 자료 부분에서 2번의 page skip을 방지하기
     위해서 False로 설정}
    QRGroup2.Enabled := True;
    QRBand2.Enabled := True;
    QRGroup1.ForceNewPage := False;
    QRExpr_Cnt1.Enabled := True;
  end;
end;

procedure TGB2530R.PageHeaderBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if CDSet1GB.Value = 'A' Then
  begin
    lbltitle.Caption := '은행구좌 입금 명세서';
  end
  else
  begin;
    {불입금 자료가 나오면 타이틀을 바꾸고, 직종별 Group을 해제 시키며
     SUB-TOTAL을 사용 않게함}
    lbltitle.Caption := '은행구좌 불입금 명세서';
    QRGroup2.Enabled := False;
    QRBand2.Enabled := False;
    QRBand1.Tag := 1;
  end;
end;

procedure TGB2530R.QRGroup1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if CDSet1GB.Value = 'B' Then
    QRExpr_Cnt2.Reset;
end;

procedure TGB2530R.QRBand2BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  {직종이 한가지인 경우는 SUB-TOTAL을 출력하지 않음}
  if (QRBand2.Tag = 0) and ((CDSet1GB.Value = 'B') or (CDSet1.Eof = True)) Then
    QRBand2.Enabled := False;
  QRBand2.Tag := 1;

  {직종별 Count 재설정}
  QRExpr_Cnt2.Reset;
end;

procedure TGB2530R.SummaryBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  {불입금이 없는 경우에는 총계를 출력하지 않는다}
  if QRBand1.Tag = 0 Then
     SummaryBand1.Enabled := False;
end;

procedure TGB2530R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TGB2530R.FormShow(Sender: TObject);
begin
     if GBDMS.CDSet098.Active = False then GBDMS.CDSet098.Active := True;
     if GBDMS.CDSet_Bank1.Active = False then GBDMS.CDSet_Bank1.Active := True;
     if GBDMS.CDSet005.Active = False then GBDMS.CDSet005.Active := True;
end;

procedure TGB2530R.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
     if GBDMS.CDSet098.Active = True then GBDMS.CDSet098.Active := False;
     if GBDMS.CDSet_Bank1.Active = True then GBDMS.CDSet_Bank1.Active := False;
     if GBDMS.CDSet005.Active = True then GBDMS.CDSet005.Active := False;
end;

end.
