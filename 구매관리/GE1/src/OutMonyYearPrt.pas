unit OutMonyYearPrt;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, QuickRpt, QRCtrls, ExtCtrls, DB, ADODB;

type
  TOutMonyYearPrtForm = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel8: TQRLabel;
    QRSysData3: TQRSysData;
    QRLabel6: TQRLabel;
    QRLabel21: TQRLabel;
    DetailBand1: TQRBand;
    QRDBText4: TQRDBText;
    QRDBText6: TQRDBText;
    PageFooterBand1: TQRBand;
    OUTSUM_MONY1: TQRDBText;
    OUTSUM_MONY2: TQRDBText;
    OUTSUM_MONY3: TQRDBText;
    OUTSUM_MONY4: TQRDBText;
    OUTSUM_MONY5: TQRDBText;
    OUTSUM_MONY6: TQRDBText;
    OUTSUM_MONY7: TQRDBText;
    OUTSUM_MONY8: TQRDBText;
    OUTSUM_MONY9: TQRDBText;
    OUTSUM_MONY10: TQRDBText;
    OUTSUM_MONY11: TQRDBText;
    OUTSUM_MONY12: TQRDBText;
    adoquery: TADOQuery;
    QRDBText1: TQRDBText;
    QRBand1: TQRBand;
    adoqueryACCT_CD: TStringField;
    adoqueryACCT_NM: TStringField;
    adoqueryDEPT_NM: TStringField;
    adoqueryetc: TStringField;
    adoqueryDSUM: TBCDField;
    adoqueryDSDesigner202205: TBCDField;
    adoqueryDSDesigner202206: TBCDField;
    adoqueryDSDesigner202207: TBCDField;
    adoqueryDSDesigner202208: TBCDField;
    adoqueryDSDesigner202209: TBCDField;
    adoqueryDSDesigner202210: TBCDField;
    adoqueryDSDesigner202211: TBCDField;
    adoqueryDSDesigner202212: TBCDField;
    adoqueryDSDesigner202301: TBCDField;
    adoqueryDSDesigner202302: TBCDField;
    adoqueryDSDesigner202303: TBCDField;
    adoqueryDSDesigner202304: TBCDField;
    QRGroup1: TQRGroup;
    QRShape2: TQRShape;
    QRBand2: TQRBand;
    QRLabel13: TQRLabel;
    SQLDT12: TQRLabel;
    SQLDT11: TQRLabel;
    SQLDT10: TQRLabel;
    SQLDT9: TQRLabel;
    SQLDT8: TQRLabel;
    SQLDT7: TQRLabel;
    SQLDT6: TQRLabel;
    SQLDT5: TQRLabel;
    SQLDT4: TQRLabel;
    SQLDT3: TQRLabel;
    SQLDT2: TQRLabel;
    SQLDT1: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel9: TQRLabel;
    QRShape1: TQRShape;
    QRShape3: TQRShape;
    QRShape4: TQRShape;
    procedure FormCreate(Sender: TObject);
    procedure DetailBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure PageFooterBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure QRLabel21Print(sender: TObject; var Value: String);
    procedure QRLabel6Print(sender: TObject; var Value: String);
    procedure QRGroup1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  OutMonyYearPrtForm: TOutMonyYearPrtForm;

implementation

uses DBT1, OutMonyYearSum, DBT9, DBT0;

{$R *.dfm}

procedure TOutMonyYearPrtForm.FormCreate(Sender: TObject);
begin
  nRecNum := 0;
end;

procedure TOutMonyYearPrtForm.DetailBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  inc(nRecNum);
end;

procedure TOutMonyYearPrtForm.PageFooterBand1AfterPrint(
  Sender: TQRCustomBand; BandPrinted: Boolean);
begin
  nRecNum := 0;
end;

procedure TOutMonyYearPrtForm.QRLabel21Print(sender: TObject;
  var Value: String);
begin
  VALUE := OutMonyYearForm.stx_MgtDeptNm.Caption;
end;

procedure TOutMonyYearPrtForm.QRLabel6Print(sender: TObject;
  var Value: String);
begin
  VALUE := OutMonyYearForm.combx_MgtDept.text;
end;

procedure TOutMonyYearPrtForm.QRGroup1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
//
end;

procedure TOutMonyYearPrtForm.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  SQLDT1.Caption := Copy(DateToStr(IncMonth(OutMonyYearSum.OutMonyYearForm.DTP_F.DateTime, 0)),1,7);
  OUTSUM_MONY1.DataSet := adoquery;
  OUTSUM_MONY1.DataField := FormatDateTime('yyyy-MM', IncMonth(OutMonyYearSum.OutMonyYearForm.DTP_F.DateTime, 0));

  SQLDT2.Caption := Copy(DateToStr(IncMonth(OutMonyYearSum.OutMonyYearForm.DTP_F.DateTime, 1)),1,7);
  OUTSUM_MONY2.DataSet := adoquery;
  OUTSUM_MONY2.DataField := FormatDateTime('yyyy-MM', IncMonth(OutMonyYearSum.OutMonyYearForm.DTP_F.DateTime, 1));

  SQLDT3.Caption := Copy(DateToStr(IncMonth(OutMonyYearSum.OutMonyYearForm.DTP_F.DateTime, 2)),1,7);
  OUTSUM_MONY3.DataSet := adoquery;
  OUTSUM_MONY3.DataField := FormatDateTime('yyyy-MM', IncMonth(OutMonyYearSum.OutMonyYearForm.DTP_F.DateTime, 2));

  SQLDT4.Caption := Copy(DateToStr(IncMonth(OutMonyYearSum.OutMonyYearForm.DTP_F.DateTime, 3)),1,7);
  OUTSUM_MONY4.DataSet := adoquery;
  OUTSUM_MONY4.DataField := FormatDateTime('yyyy-MM', IncMonth(OutMonyYearSum.OutMonyYearForm.DTP_F.DateTime, 3));

  SQLDT5.Caption := Copy(DateToStr(IncMonth(OutMonyYearSum.OutMonyYearForm.DTP_F.DateTime, 4)),1,7);
  OUTSUM_MONY5.DataSet := adoquery;
  OUTSUM_MONY5.DataField := FormatDateTime('yyyy-MM', IncMonth(OutMonyYearSum.OutMonyYearForm.DTP_F.DateTime, 4));

  SQLDT6.Caption := Copy(DateToStr(IncMonth(OutMonyYearSum.OutMonyYearForm.DTP_F.DateTime, 5)),1,7);
  OUTSUM_MONY6.DataSet := adoquery;
  OUTSUM_MONY6.DataField := FormatDateTime('yyyy-MM', IncMonth(OutMonyYearSum.OutMonyYearForm.DTP_F.DateTime, 5));

  SQLDT7.Caption := Copy(DateToStr(IncMonth(OutMonyYearSum.OutMonyYearForm.DTP_F.DateTime, 6)),1,7);
  OUTSUM_MONY7.DataSet := adoquery;
  OUTSUM_MONY7.DataField := FormatDateTime('yyyy-MM', IncMonth(OutMonyYearSum.OutMonyYearForm.DTP_F.DateTime, 6));

  SQLDT8.Caption := Copy(DateToStr(IncMonth(OutMonyYearSum.OutMonyYearForm.DTP_F.DateTime, 7)),1,7);
  OUTSUM_MONY8.DataSet := adoquery;
  OUTSUM_MONY8.DataField := FormatDateTime('yyyy-MM', IncMonth(OutMonyYearSum.OutMonyYearForm.DTP_F.DateTime, 7));

  SQLDT9.Caption := Copy(DateToStr(IncMonth(OutMonyYearSum.OutMonyYearForm.DTP_F.DateTime, 8)),1,7);
  OUTSUM_MONY9.DataSet := adoquery;
  OUTSUM_MONY9.DataField := FormatDateTime('yyyy-MM', IncMonth(OutMonyYearSum.OutMonyYearForm.DTP_F.DateTime, 8));

  SQLDT10.Caption := Copy(DateToStr(IncMonth(OutMonyYearSum.OutMonyYearForm.DTP_F.DateTime, 9)),1,7);
  OUTSUM_MONY10.DataSet := adoquery;
  OUTSUM_MONY10.DataField := FormatDateTime('yyyy-MM', IncMonth(OutMonyYearSum.OutMonyYearForm.DTP_F.DateTime, 9));

  SQLDT11.Caption := Copy(DateToStr(IncMonth(OutMonyYearSum.OutMonyYearForm.DTP_F.DateTime, 10)),1,7);
  OUTSUM_MONY11.DataSet := adoquery;
  OUTSUM_MONY11.DataField := FormatDateTime('yyyy-MM', IncMonth(OutMonyYearSum.OutMonyYearForm.DTP_F.DateTime, 10));

  SQLDT12.Caption := Copy(DateToStr(IncMonth(OutMonyYearSum.OutMonyYearForm.DTP_F.DateTime, 11)),1,7);
  OUTSUM_MONY12.DataSet := adoquery;
  OUTSUM_MONY12.DataField := FormatDateTime('yyyy-MM', IncMonth(OutMonyYearSum.OutMonyYearForm.DTP_F.DateTime, 11));

  {QRExpr1.expression := 'adoquery.' + FormatDateTime('yyyy_MM', IncMonth(OutMonyYearSum.OutMonyYearForm.DTP_F.DateTime, 0))
              + ' + ' + 'adoquery.' + FormatDateTime('yyyy_MM', IncMonth(OutMonyYearSum.OutMonyYearForm.DTP_F.DateTime, 1))
              + ' + ' + 'adoquery.' + FormatDateTime('yyyy_MM', IncMonth(OutMonyYearSum.OutMonyYearForm.DTP_F.DateTime, 2))
              + ' + ' + 'adoquery.' + FormatDateTime('yyyy_MM', IncMonth(OutMonyYearSum.OutMonyYearForm.DTP_F.DateTime, 3))
              + ' + ' + 'adoquery.' + FormatDateTime('yyyy_MM', IncMonth(OutMonyYearSum.OutMonyYearForm.DTP_F.DateTime, 4))
              + ' + ' + 'adoquery.' + FormatDateTime('yyyy_MM', IncMonth(OutMonyYearSum.OutMonyYearForm.DTP_F.DateTime, 5))
              + ' + ' + 'adoquery.' + FormatDateTime('yyyy_MM', IncMonth(OutMonyYearSum.OutMonyYearForm.DTP_F.DateTime, 6))
              + ' + ' + 'adoquery.' + FormatDateTime('yyyy_MM', IncMonth(OutMonyYearSum.OutMonyYearForm.DTP_F.DateTime, 7))
              + ' + ' + 'adoquery.' + FormatDateTime('yyyy_MM', IncMonth(OutMonyYearSum.OutMonyYearForm.DTP_F.DateTime, 8))
              + ' + ' + 'adoquery.' + FormatDateTime('yyyy_MM', IncMonth(OutMonyYearSum.OutMonyYearForm.DTP_F.DateTime, 9))
              + ' + ' + 'adoquery.' + FormatDateTime('yyyy_MM', IncMonth(OutMonyYearSum.OutMonyYearForm.DTP_F.DateTime, 10))
              + ' + ' + 'adoquery.' + FormatDateTime('yyyy_MM', IncMonth(OutMonyYearSum.OutMonyYearForm.DTP_F.DateTime, 11));
   }

  //QRSubSum1.Expression := 'SUM(adoquery.' + FormatDateTime('yyyy_MM', IncMonth(OutMonyYearSum.OutMonyYearForm.DTP_F.DateTime, 0)) + ')';
  //for문을 활용한 다른 방법 --> SysData 타입을 다른 데이터가 쓰면 안됨.
  {for idx := 0 to Sender.ControlCount - 1 do
  begin

    if Sender.Controls[idx] is TQRSysData then
    begin
      if Copy(Sender.Controls[idx].Name, 1, 9) = 'QRSysData' then
      begin
        TQRSysData(Sender.Controls[idx]).text := Copy(DateToStr(IncMonth(OutMonyYearSum.OutMonyYearForm.DTP_F.DateTime, Strtoint(copy(Sender.Controls[idx].Name, 9, 2)) - 1)),1,7);

      end;
    end
  end;}


end;

procedure TOutMonyYearPrtForm.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  //QRLabel3.Caption := adoquery.FieldByName('2023_01').Value
  //                  + adoquery.FieldByName('2023_02').Value;;
end;

end.
