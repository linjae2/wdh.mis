unit GB2571B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db, DBClient, ADODB;

type
  TGB2571R = class(TForm)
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
    QRLabel9: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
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
    QRExpr5: TQRExpr;
    QRShape4: TQRShape;
    QRShape6: TQRShape;
    QRLabel23: TQRLabel;
    QRExpr10: TQRExpr;
    QRShape7: TQRShape;
    QRShape8: TQRShape;
    DetailBand1: TQRBand;
    QRDBText6: TQRDBText;
    QRDBText3: TQRDBText;
    qrdbtx_Id: TQRDBText;
    qrdbtx_New_Pystep: TQRDBText;
    QRDBText1: TQRDBText;
    qrdbtx_Nm: TQRDBText;
    QRDBText9: TQRDBText;
    CDSet1: TADOQuery;
    CDSet1Lu_JobNm: TStringField;
    CDSet1ID: TStringField;
    CDSet1JOBTYPE1_CD: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1NM: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1NEW_PYSTEP: TStringField;
    CDSet1IN_HOSPI_DT: TStringField;
    CDSet1PARKI_DED: TBCDField;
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
  GB2571R: TGB2571R;

implementation

uses GBDMT, GB2571T;

{$R *.DFM}

procedure TGB2571R.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  if GB2571S.CDSet_List.Active = True Then
  begin
    nYear := StrToInt(Copy(GB2571S.CDSet_List.FieldByName('PY_DT').Value,1,4));
    nMon  := StrToInt(Copy(GB2571S.CDSet_List.FieldByName('PY_DT').Value,5,2));
  end
  else
  begin
    nYear := StrToInt(Copy(GB2571S.mskYM.Text,1,4));
    nMon  := StrToInt(Copy(GB2571S.mskYM.Text,5,2));
  end;

  QRGroup1.Height := 0;

  if GB2571S.pn_Seq1.Caption <> GB2571S.cbx_Jobtype_Cd.Caption Then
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

procedure TGB2571R.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  {직종이 한가지인 경우는 SUB-TOTAL을 출력하지 않음}
  if (QRBand1.Tag = 0) and (CDSet1.Eof = True) Then
    QRBand1.Enabled := False;
  QRBand1.Tag := 1;
end;

procedure TGB2571R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

end.
