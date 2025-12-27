unit GE5507B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Qrctrls,
  quickrpt, ExtCtrls, Db,      
    ADODB;

type
  TGE5507R0 = class(TForm)
    CDSet1: TADOQuery;
    CDSet1A_MTR_CD: TStringField;
    CDSet1A_CURR_STCK_QTY: TBCDField;
    CDSet1A_FST_TOUT_DTE: TStringField;
    CDSet1LAST_PUTIN_DTE: TStringField;
    CDSet1A_DMD_1: TBCDField;
    CDSet1B_MTR_NM_KOR: TStringField;
    CDSet1B_SZ: TStringField;
    CDSet1B_UNT: TStringField;
    CDSet1B_REQ_PERS_NO: TStringField;
    CDSet1C_PRC: TBCDField;
    CDSet1CURR_MONY: TFloatField;
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    QRLabel17: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel18: TQRLabel;
    DetailBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText13: TQRDBText;
    QRLabel10: TQRLabel;
    QRDBText10: TQRDBText;
    SummaryBand1: TQRBand;
    QRLabel20: TQRLabel;
    procedure QRLabel10Print(sender: TObject; var Value: String);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ADOQuery1CalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE5507R0: TGE5507R0;

implementation

uses
   DBT0;

{$R *.DFM}

procedure TGE5507R0.QRLabel10Print(sender: TObject; var Value: String);
begin
//   Value := IntToStr(Trunc(Date - StrToDate(CDSet1.FieldByName('A_FST_TOUT_DTE').Value)));
end;

procedure TGE5507R0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TGE5507R0.ADOQuery1CalcFields(DataSet: TDataSet);
begin
   CDSet1.FieldByName('CURR_MONY').AsFloat
      := CDSet1.FieldByName('C_PRC').AsFloat * CDSet1.FieldByName('A_CURR_STCK_QTY').AsFloat;
end;

end.
