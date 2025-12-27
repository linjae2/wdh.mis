unit GA8760B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  QuickRpt, Qrctrls, ExtCtrls, Db;

type
  TGA8760R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRSysData1: TQRSysData;
    QRSysData2: TQRSysData;
    DetailBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRLabel6: TQRLabel;
    QRShape10: TQRShape;
    QRShape11: TQRShape;
    QRShape12: TQRShape;
    QRShape13: TQRShape;
    QRShape14: TQRShape;
    QRGroup1: TQRGroup;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRShape15: TQRShape;
    QRShape16: TQRShape;
    QRShape17: TQRShape;
    QRShape18: TQRShape;
    QRShape19: TQRShape;
    QRShape20: TQRShape;
    QRShape21: TQRShape;
    QRShape23: TQRShape;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRShape4: TQRShape;
    QRShape5: TQRShape;
    PageFooterBand1: TQRBand;
    QRShape6: TQRShape;
    QRLabel4: TQRLabel;
    QRMemo1: TQRMemo;
    QRLabel5: TQRLabel;
    QRLabel7: TQRLabel;
    QRShape7: TQRShape;
    QRShape8: TQRShape;
    QRDBText3: TQRDBText;
    QRDBText7: TQRDBText;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA8760R: TGA8760R;

implementation

uses GADMCOT, GA1701T;

{$R *.DFM}

procedure TGA8760R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA8760R := nil;
   Action := caFree;
end;

procedure TGA8760R.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
   if GA1701S.CDSet8760R.FieldByName('COMM_G1').AsString = '1' then
    QRLabel5.Caption := '당연직'
   else if GA1701S.CDSet8760R.FieldByName('COMM_G1').AsString = '2' then
    QRLabel5.Caption := '임명직';

  if GA1701S.CDSet8760R.FieldByName('COMM_G2').AsString = '1' then
    QRLabel7.Caption :=  '위원장'
  else if GA1701S.CDSet8760R.FieldByName('COMM_G2').AsString = '2' then
    QRLabel7.Caption :=  '위  원'
  else if GA1701S.CDSet8760R.FieldByName('COMM_G2').AsString = '3' then
    QRLabel7.Caption :=  '간  사'
  else if GA1701S.CDSet8760R.FieldByName('COMM_G2').AsString = '4' then
    QRLabel7.Caption :=  '행정간사'
  else if GA1701S.CDSet8760R.FieldByName('COMM_G2').AsString = '5' then
    QRLabel7.Caption :=  '전문간사'
  else if GA1701S.CDSet8760R.FieldByName('COMM_G2').AsString = '6' then
    QRLabel7.Caption :=  '서  기';
end;

end.
