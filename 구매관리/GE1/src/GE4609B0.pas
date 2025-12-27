//-----------------------------------------------------------------------//
//  Form Id     : GE4609B0
//  Description : 계정별 불출 부서 현황
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 2, 26
//  AUTHOR      : 강 윤 덕
//  수정이력    : 수정일자 : 1999, 7, 20
//                수 정 자 : 박 선 미
//                수정내역 :
//--------------------------------------------------------------------------------//
unit GE4609B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db, DBTables,ADODB;

type
  TGE4609R0 = class(TForm)
    CDSet_OutDept: TADOQuery;
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel21: TQRLabel;
    DetailBand1: TQRBand;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRSysData1: TQRSysData;
    QRDBText2: TQRDBText;
    SummaryBand1: TQRBand;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRExpr3: TQRExpr;
    PageFooterBand1: TQRBand;
    QRLabel20: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel18: TQRLabel;
    QRGroup1: TQRGroup;
    QRBand1: TQRBand;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    CDSet_OutDeptACCT_CD: TStringField;
    CDSet_OutDeptACCT_NM: TStringField;
    CDSet_OutDeptRECE_DEPT_CD: TStringField;
    CDSet_OutDeptDEPT_NM: TStringField;
    CDSet_OutDeptOUT_QTY: TBCDField;
    CDSet_OutDeptOUTSUM_MONY: TBCDField;
    CDSet_OutDeptBACK_QTY: TBCDField;
    CDSet_OutDeptBACK_MONY: TBCDField;
    QRDBText1: TQRDBText;
    QRDBText8: TQRDBText;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    procedure CDSet_OutDept_backupCalcFields(DataSet: TDataSet);
    procedure FormCreate(Sender: TObject);
    procedure DetailBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure QRLabel16Print(sender: TObject; var Value: String);
    procedure PageFooterBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure PageFooterBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRLabel17Print(sender: TObject; var Value: String);
    procedure QRLabel22Print(sender: TObject; var Value: String);
    procedure QRLabel24Print(sender: TObject; var Value: String);
    procedure QRLabel6Print(sender: TObject; var Value: String);
    procedure QRLabel21Print(sender: TObject; var Value: String);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4609R0: TGE4609R0;

implementation

uses DBT1, GE4609T0, DBT9, DBT0;

{$R *.DFM}

procedure TGE4609R0.CDSet_OutDept_backupCalcFields(DataSet: TDataSet);
begin
  With DataSet do
  begin
    //대표값
    if (RecNo = 1) or (sAcct_cd <> FieldByName('ACCT_CD').Value) then
    begin
       sAcct_cd := FieldByName('Acct_Cd').AsString;
       FieldByName('CaAcct_Cd').Value := FieldByName('ACCT_CD').Value;
       FieldByName('CaAcct_Nm').Value := FieldByName('ACCT_NM').Value;
    end;
  end;
end;

procedure TGE4609R0.FormCreate(Sender: TObject);
begin
  nRecNum := 0;
end;


procedure TGE4609R0.DetailBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  inc(nRecNum);
end;

procedure TGE4609R0.QRLabel16Print(sender: TObject; var Value: String);
begin
  if QRSysData1.Caption <> '0' then
    Value := IntToStr(nRecNum)
  else Value := IntToStr(0);
end;


procedure TGE4609R0.PageFooterBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  nRecNum := 0;
end;


procedure TGE4609R0.PageFooterBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  QRLabel11.Enabled := not(bView);
  QRLabel18.Enabled := not(bView);
  QRLabel20.Enabled := not(bView);
end;

procedure TGE4609R0.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  bView := (QuickRep1.RecordNumber = QuickRep1.RecordCount);

end;


procedure TGE4609R0.QRLabel17Print(sender: TObject; var Value: String);
begin
  Value := IntToStr(QuickRep1.RecordCount);
end;


procedure TGE4609R0.QRLabel22Print(sender: TObject; var Value: String);
begin
  Value := Copy(DateToStr(GE4609S0.DTP_F.Date),1,7);
end;


procedure TGE4609R0.QRLabel24Print(sender: TObject; var Value: String);
begin
  Value := Copy(DateToStr(GE4609S0.DTP_T.Date),1,7);
end;


procedure TGE4609R0.QRLabel6Print(sender: TObject; var Value: String);
begin
  VALUE := GE4609S0.stx_MgtDeptNm.Caption;
end;

procedure TGE4609R0.QRLabel21Print(sender: TObject; var Value: String);
begin
  VALUE := GE4609S0.combx_MgtDept.text;
end;

end.
