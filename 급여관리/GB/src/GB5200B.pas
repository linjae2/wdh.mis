unit GB5200B;

interface

uses
  Windows, Messages, SysUtils, Qrctrls,Classes, Controls, ExtCtrls, Graphics, Forms, Dialogs,
  QuickRpt, DB, ADODB;

type
  TGB5200R = class(TForm)
    DS_1: TDataSource;
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel19: TQRLabel;
    QRSysData1: TQRSysData;
    QRSysData4: TQRSysData;
    ColumnHeaderBand1: TQRBand;
    QRShape2: TQRShape;
    QRLabel8: TQRLabel;
    QRShape1: TQRShape;
    QRSysData5: TQRSysData;
    qrlb_sequence: TQRLabel;
    DetailBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    QRLabel4: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    qrdbtx_Ca_Serial: TQRDBText;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRDBText9: TQRDBText;
    qrlb_Sysdate: TQRLabel;
    QRLabel11: TQRLabel;
    QRShape3: TQRShape;
    QRShape4: TQRShape;
    CDSET_1: TADOQuery;
    CDSET_1Lu_JikJong: TStringField;
    CDSET_1ID: TStringField;
    CDSET_1JOBTYPE_CD: TStringField;
    CDSET_1NM: TStringField;
    CDSET_1SSN: TStringField;
    CDSET_1ADDR_ZIP: TStringField;
    CDSET_1ADDR2: TStringField;
    CDSET_1ADDR: TStringField;
    CDSET_1SPSE: TStringField;
    CDSET_1DTAX_SPRT: TIntegerField;
    CDSET_1SPRT: TIntegerField;
    CDSET_1ROLD_SPRT: TIntegerField;
    CDSET_1CRIPPLE: TIntegerField;
    CDSET_1F_HUSEH: TStringField;
    CDSET_1CAL: TStringField;
    CDSET_1Ca_Serial: TIntegerField;
    CDSET_1CAL_STRING: TStringField;
    procedure CDSET_1CalcFields(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB5200R: TGB5200R;

implementation

uses GBDMT;

{$R *.DFM}

procedure TGB5200R.CDSET_1CalcFields(DataSet: TDataSet);
begin
  with DataSet do
  begin
    FieldByName('CAL').value := FieldByName('SPSE').AsString
                             + FieldByName('DTAX_SPRT').AsString
                             + FieldByName('SPRT').AsString
                             + FieldByName('ROLD_SPRT').AsString
                             + FieldByName('CRIPPLE').AsString
                             + FieldByName('F_HUSEH').AsString;
    if RecNo > 0 then
      FieldByName('Ca_Serial').Value := RecNo
    else
      FieldByName('Ca_Serial').Value := RecordCount + 1;
  end;
end;

procedure TGB5200R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

end.
