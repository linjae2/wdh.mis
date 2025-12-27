unit GC4600T1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, myDialogs,
  QuickRpt, Qrctrls, ExtCtrls, Db, DBClient, ADODB;

type
  TGC4600S1 = class(TForm)
    QuickRep1: TQuickRep;
    QRGroup1: TQRGroup;
    QRBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel15: TQRLabel;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRShape4: TQRShape;
    QRShape5: TQRShape;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    qrl_Hospi: TQRLabel;
    Qrl_Date: TQRLabel;
    QRLabel16: TQRLabel;
    Qrl_Year: TQRLabel;
    Qrl_Vendor: TQRLabel;
    QRBand5: TQRBand;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRBand4: TQRBand;
    QRDBText2: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText9: TQRDBText;
    QRBand2: TQRBand;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    qrl_Gubun: TQRLabel;
    QRBand3: TQRBand;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRLabel2: TQRLabel;
    CDSet1: TADOQuery;
    CDSet1HOSPI: TStringField;
    CDSet1FIS_YR: TStringField;
    CDSet1QUARTER: TStringField;
    CDSet1BUY_YN: TStringField;
    CDSet1MTR_CLS_CD: TStringField;
    CDSet1CNT: TIntegerField;
    CDSet1MONY: TBCDField;
    CDSet1TAX: TBCDField;
    procedure QRBand2BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRDBText2Print(sender: TObject; var Value: String);
    procedure QRBand3AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GC4600S1: TGC4600S1;

implementation

uses GCCmnDMT, GC4600T, GCCommon;

{$R *.DFM}

procedure TGC4600S1.QRBand2BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if CDSet1.FieldByName('BUY_YN').AsString = '1' then
    Qrl_Gubun.Caption := '매 출 계 :'
  else if CDSet1.FieldByName('BUY_YN').AsString = '2' then
    Qrl_Gubun.Caption := '매 입 계 :';
end;

procedure TGC4600S1.QRDBText2Print(Sender: TObject; var Value: String);
begin
  if Value = '3' then Value := '3(+)'
  else if Value = '4' then Value := '4(+)';
end;

procedure TGC4600S1.QRBand3AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  HideWait;
end;

end.
