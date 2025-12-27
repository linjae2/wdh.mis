unit GE6301B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Db,
      QuickRpt, Qrctrls, ExtCtrls;

type
  TGE6301R0 = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    SummaryBand1: TQRBand;
    QRLabel20: TQRLabel;
    QRSubDetail2: TQRSubDetail;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText15: TQRDBText;
    DetailBand1: TQRBand;
    QRLabel3: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText12: TQRDBText;
    GroupHeaderBand1: TQRBand;
    QRLabel14: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel18: TQRLabel;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText14: TQRDBText;
    GroupFooterBand1: TQRBand;
    QRLabel9: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRShape1: TQRShape;
    procedure GroupFooterBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure QRLabel13Print(sender: TObject; var Value: String);
    procedure QRSubDetail2BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
    fSum : array[0..5] of Real;
  public
    { Public declarations }
  end;

var
  GE6301R0: TGE6301R0;

implementation

uses
   GE6301T0;

{$R *.DFM}

procedure TGE6301R0.FormCreate(Sender: TObject);
var
   i : Integer;
begin
   for i := 0 to 5 do
      fSum[i] := 0;
end;

procedure TGE6301R0.GroupFooterBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
   with QuickRep1 do
      if (RecordCount <> RecordNumber) then NewPage;
end;

procedure TGE6301R0.QRLabel13Print(sender: TObject; var Value: String);
var
   nIndex : Integer;
begin
   nIndex := TQRLabel(Sender).Tag;
   Value  := FloatToStr(fSum[nIndex]);
   fSum[nIndex] := 0;
end;

procedure TGE6301R0.QRSubDetail2BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
   with GE6301S0.CDSet2 do begin
      fSum[0] := fSum[0] + FieldByName('AA_InQty').AsFloat;
      fSum[1] := fSum[1] + FieldByName('OutQty').AsFloat;
      fSum[2] := fSum[2] + FieldByName('AA_Quan').AsFloat;
      fSum[3] := fSum[3] + FieldByName('AA_LossSum').AsFloat;
      fSum[4] := fSum[4] + FieldByName('AA_GarStck').AsFloat;
      fSum[5] := fSum[5] + FieldByName('AA_RealProd').AsFloat;
   end;
end;

end.

