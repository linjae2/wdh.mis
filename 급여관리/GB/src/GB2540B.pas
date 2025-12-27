unit GB2540B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db, ADODB;
       
type
  TGB2540R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRShape2: TQRShape;
    QRLabel14: TQRLabel;
    QRLabel1: TQRLabel;
    qrlb_Y_M: TQRLabel;
    DetailBand1: TQRBand;
    qrdbtx_Id: TQRDBText;
    qrdbtx_Nm: TQRDBText;
    qrdbtx_Ssn: TQRDBText;
    qrdbtx_Jobtype_Cd: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText45: TQRDBText;
    qrdbtx_New_Pystep: TQRDBText;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRExpr2: TQRExpr;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRExpr8: TQRExpr;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel2: TQRLabel;
    qrlb_Sequence: TQRLabel;
    QRShape1: TQRShape;
    qrlb_Date: TQRLabel;
    qrlb_Page: TQRLabel;
    QRSysData_Page: TQRSysData;
    qrlb_Sysdate: TQRLabel;
    QRShape3: TQRShape;
    PageFooterBand1: TQRBand;
    QRLabel26: TQRLabel;
    QRShape5: TQRShape;
    QRLabel18: TQRLabel;
    QRGroup1: TQRGroup;
    QRBand1: TQRBand;
    QRGroup2: TQRGroup;
    QRBand2: TQRBand;
    QRExpr10: TQRExpr;
    QRExpr11: TQRExpr;
    QRExpr12: TQRExpr;
    QRExpr13: TQRExpr;
    QRLabel11: TQRLabel;
    QRExpr14: TQRExpr;
    QRShape7: TQRShape;
    QRShape8: TQRShape;
    QRLabel22: TQRLabel;
    QRShape4: TQRShape;
    QRShape6: TQRShape;
    lblTitle: TQRLabel;
    qrlbTitle: TQRLabel;
    QRExpr15: TQRExpr;
    QRExpr16: TQRExpr;
    QRExpr17: TQRExpr;
    QRExpr18: TQRExpr;
    QRExpr19: TQRExpr;
    QRExpr20: TQRExpr;
    QRExpr21: TQRExpr;
    QRExpr22: TQRExpr;
    QRExpr23: TQRExpr;
    QRExpr24: TQRExpr;
    QRExpr25: TQRExpr;
    QRExpr26: TQRExpr;
    QRLabel13: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel21: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    CDSet1: TADOQuery;
    CDSet1Lu_CostNm: TStringField;
    CDSet1Lu_JobNm: TStringField;
    CDSet1GB: TStringField;
    CDSet1ID: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1JOBTYPE1_CD: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1NEW_PYSTEP: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1OT_HOL_WK: TBCDField;
    CDSet1OT_OVR_TM: TBCDField;
    CDSet1OT_NGT_TM: TBCDField;
    CDSet1OT_NORMAL: TBCDField;
    CDSet1OT_TM1: TBCDField;
    CDSet1HOLI_ALW: TBCDField;
    CDSet1OT_ALW: TBCDField;
    CDSet1NGT_ALW: TBCDField;
    CDSet1NNGT_ALW: TBCDField;
    CDSet1TVAC_WKALW: TBCDField;
    CDSet1SERIALNO: TBCDField;
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QRGroup2BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure PageHeaderBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRBand2BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB2540R: TGB2540R;

implementation

uses GBDMT, GB2540T;

{$R *.DFM}

procedure TGB2540R.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  QRGroup1.Height := 0;
  QRGroup2.Height := 0;
  QRBand1.Enabled := True;
  QRBand1.Tag := 0;
  QRBand2.Tag := 0;
  qrlbTitle.Enabled := False;
  lblTitle.Enabled := False;

  if Not ((GB2540S.pn_Seq1.Caption = GB2540S.cbx_Jobtype_Cd.Caption) or
         (GB2540S.pn_Seq1.Caption = GB2540S.cbx_Cost_Unt_Cd.Caption)) Then
  begin
    {Panel처음이 직종이나 회계가 아니면 Group사용 안함}
    QRBand2.Enabled := False;
    QRGroup2.Enabled := False;
    QRGroup1.ForceNewPage := True;
  end
  else
  begin
    QRBand2.Enabled := True;
    QRGroup2.Enabled := True;
    QRGroup1.ForceNewPage := False;

    if GB2540S.pn_Seq1.Caption = GB2540S.cbx_Jobtype_Cd.Caption Then
      QRGroup2.Expression := 'JOBTYPE_CD' {직종}
    else if GB2540S.pn_Seq1.Caption = GB2540S.cbx_Cost_Unt_Cd.Caption Then
    begin
      QRGroup2.Expression := 'COST_UNT_CD'; {부서}
      qrlbTitle.Enabled := True;
      lblTitle.Enabled := True;
    end;
  end;
end;

procedure TGB2540R.QRGroup2BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if GB2540S.pn_Seq1.Caption = GB2540S.cbx_Jobtype_Cd.Caption Then
  begin
//    lblTitle.Caption := CDSet1Lu_JobNm.Value;
  end
  else if GB2540S.pn_Seq1.Caption = GB2540S.cbx_Cost_Unt_Cd.Caption Then
  begin
    lblTitle.Caption := CDSet1Lu_CostNm.Value;
  end
end;

procedure TGB2540R.PageHeaderBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if CDSet1GB.Value = 'B' Then
  begin
    {월별급여 Table에 없는 특근내역 출력시에는 Group 해제}
    QRGroup2.Enabled := False;
    QRBand2.Enabled := False;
    QRBand1.Tag := 1;
    qrlbTitle.Enabled := False;
    lblTitle.Enabled := False;
  end;
end;

procedure TGB2540R.QRBand2BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  {직종 및 회계단위가 한가지인 경우는 SUB-TOTAL을 출력하지 않음}
  if (QRBand2.Tag = 0) and ((CDSet1GB.Value = 'B') or (CDSet1.Eof = True)) Then
    QRBand2.Enabled := False;
  QRBand2.Tag := 1;
end;

procedure TGB2540R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

end.
