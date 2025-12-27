unit GB5510B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db, DBClient, ADODB;

type
  TGB5510R = class(TForm)
    PageHeaderBand1: TQRBand;
    QRShape2: TQRShape;
    QRLabel14: TQRLabel;
    qrlb_Date: TQRLabel;
    qrlb_Page: TQRLabel;
    QRSysData_Page: TQRSysData;
    QRLabel1: TQRLabel;
    qrlb_YYYY1: TQRLabel;
    qrlb_Sysdate1: TQRLabel;
    DetailBand1: TQRBand;
    qrdbtx_Ssn1: TQRDBText;
    qrdbtx_Nm1: TQRDBText;
    QuickRep1: TQuickRep;
    QRLabel19: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    PageFooterBand1: TQRBand;
    QRLabel18: TQRLabel;
    QRShape5: TQRShape;
    QRShape1: TQRShape;
    QRShape6: TQRShape;
    QRLabel2: TQRLabel;
    qrdbtx_Work_Month1: TQRDBText;
    qrdbtx_Bosuamt1: TQRDBText;
    qrdbtx_In_Hospi_Dt1: TQRDBText;
    qrdbtx_Ca_Serial1: TQRDBText;
    qrlb_Sequence1: TQRLabel;
    QRShape3: TQRShape;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    qrlb_YYYY2: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRShape4: TQRShape;
    QRShape7: TQRShape;
    qrlb_Sysdate2: TQRLabel;
    QRLabel15: TQRLabel;
    QRSysData1: TQRSysData;
    QRLabel16: TQRLabel;
    qrlb_Sequence2: TQRLabel;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRShape8: TQRShape;
    QRLabel6: TQRLabel;
    CDSet1: TADOQuery;
    CDSet1Ca_Serial: TStringField;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1WORK_MONTH: TIntegerField;
    CDSet1BOSUAMT: TFloatField;
    CDSet1IN_HOSPI_DT: TStringField;
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB5510R: TGB5510R;

implementation

uses GBDMT;

{$R *.DFM}

procedure TGB5510R.CDSet1CalcFields(DataSet: TDataSet);
begin
  with DataSet do
  begin
  if RecNo > 0 then
    FieldByName('Ca_Serial').Value := RecNo
  else
    FieldByName('Ca_Serial').Value := RecordCount + 1;
  end;
end;

procedure TGB5510R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

end.
