unit GB2570B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db, DBClient, ADODB;

type
  TGB2570R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRShape2: TQRShape;
    QRLabel14: TQRLabel;
    QRLabel1: TQRLabel;
    qrlb_Y_M: TQRLabel;
    DS1: TDataSource;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel2: TQRLabel;
    qrlb_Sequence: TQRLabel;
    QRLabel21: TQRLabel;
    qrlb_Page: TQRLabel;
    QRSysData_Page: TQRSysData;
    QRShape1: TQRShape;
    QRLabel18: TQRLabel;
    qrlb_Date: TQRLabel;
    qrlb_Sysdate: TQRLabel;
    QRShape3: TQRShape;
    PageFooterBand1: TQRBand;
    QRLabel20: TQRLabel;
    QRShape5: TQRShape;
    QRGroup1: TQRGroup;
    QRBand1: TQRBand;
    SummaryBand1: TQRBand;
    QRLabel22: TQRLabel;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    QRShape4: TQRShape;
    QRShape6: TQRShape;
    QRLabel23: TQRLabel;
    QRExpr8: TQRExpr;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    QRExpr11: TQRExpr;
    QRExpr12: TQRExpr;
    QRShape7: TQRShape;
    QRShape8: TQRShape;
    DetailBand1: TQRBand;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRExpr1: TQRExpr;
    QRDBText8: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText4: TQRDBText;
    qrdbtx_Id: TQRDBText;
    qrdbtx_New_Pystep: TQRDBText;
    QRDBText1: TQRDBText;
    qrdbtx_Jobtype_Cd: TQRDBText;
    qrdbtx_Nm: TQRDBText;
    QRDBText9: TQRDBText;
    CDSet1: TADOQuery;
    CDSet1Ca_Gibul: TFloatField;
    CDSet1Lu_JobNm: TStringField;
    CDSet1ID: TStringField;
    CDSet1LND_DT: TStringField;
    CDSet1JOBTYPE1_CD: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1NM: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1NEW_PYSTEP: TStringField;
    CDSet1IN_HOSPI_DT: TStringField;
    CDSet1PROC_DT: TStringField;
    CDSet1LND_EDT: TStringField;
    CDSet1LND_TERM: TIntegerField;
    CDSet1LND_MONY: TFloatField;
    CDSet1TMON_MONY: TFloatField;
    CDSet1TMON_IJA: TFloatField;
    CDSet1RMAINDR: TFloatField;
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    nYear, nMon : Integer;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB2570R: TGB2570R;

implementation

uses GB2570T, GBDMT;

{$R *.DFM}

procedure TGB2570R.CDSet1CalcFields(DataSet: TDataSet);
var i_mon_count : Integer; {상환개월수}
    i_lnd_year  : Integer; {대출년도}
    i_lnd_mon   : Integer; {대출월}
begin
  i_lnd_year := StrToInt(copy(CDSet1LND_DT.Value,1,4)); {대출년도 setting}
  i_lnd_mon  := StrToInt(copy(CDSet1LND_DT.Value,5,2)); {대출월   setting}

  if CDSet1RMAINDR.Value = 0 then {상환후 잔액이 0 이라면}
  begin
    if nYear > i_lnd_year then
    {입력받은 년도가 대출년도보다 크면}
    begin
      i_mon_count := (nYear - i_lnd_year) * 12;
      i_mon_count := i_mon_count + nMon - i_lnd_mon;
    end
    else
      i_mon_count := nMon - i_lnd_mon ;

    CDSet1Ca_Gibul.Value := i_mon_count * CDSet1TMON_MONY.Value;
    {기상환액은             상환월      * 금월상환액}
  end
  else  {상환후 잔액이 0보다 크다면, 기상환액은 원금-상환후 잔액}
    CDSet1Ca_Gibul.Value := CDSet1LND_MONY.Value - CDSet1RMAINDR.Value;
end;

procedure TGB2570R.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  if GB2570S.CDSet_List.Active = True Then
  begin
    nYear := StrToInt(Copy(GB2570S.CDSet_List.FieldByName('PY_DT').Value,1,4));
    nMon  := StrToInt(Copy(GB2570S.CDSet_List.FieldByName('PY_DT').Value,5,2));
  end
  else
  begin
    nYear := StrToInt(Copy(GB2570S.mskYM.Text,1,4));
    nMon  := StrToInt(Copy(GB2570S.mskYM.Text,5,2));
  end;

  QRGroup1.Height := 0;

  if GB2570S.pn_Seq1.Caption <> GB2570S.cbx_Jobtype_Cd.Caption Then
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

procedure TGB2570R.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  {직종이 한가지인 경우는 SUB-TOTAL을 출력하지 않음}
  if (QRBand1.Tag = 0) and (CDSet1.Eof = True) Then
    QRBand1.Enabled := False;
  QRBand1.Tag := 1;
end;

procedure TGB2570R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

end.
