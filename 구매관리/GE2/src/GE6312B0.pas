unit GE6312B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Db,
      quickrpt, Qrctrls, ExtCtrls, Dialogs;

type
  TGE6312R0 = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    QRSubDetail1: TQRSubDetail;
    PageFooterBand1: TQRBand;
    QRLabel20: TQRLabel;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText12: TQRDBText;
    DetailBand1: TQRBand;
    QRShape1: TQRShape;
    QRLabel14: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel9: TQRLabel;
    GroupFooterBand1: TQRBand;
    QRLabel13: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel15: TQRLabel;
    QRDBText10: TQRDBText;
    QRShape2: TQRShape;
    QRLabel3: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText13: TQRDBText;
    QRBand1: TQRBand;
    QRLabel6: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    procedure FormCreate(Sender: TObject);
    procedure QRSubDetail1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRLabel12Print(sender: TObject; var Value: String);
    procedure GroupFooterBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure QRLabel16Print(sender: TObject; var Value: String);
  private
    { Private declarations }
    cTot : array[0..3] of Currency;
    cMon : array[0..3] of Currency;
  public
    { Public declarations }
  end;

var
  GE6312R0: TGE6312R0;

implementation

uses
   GE6311T0;

{$R *.DFM}

procedure TGE6312R0.FormCreate(Sender: TObject);
var
   i : Integer;
begin
   for i := 0 to 3 do cTot[i] := 0;
   for i := 0 to 3 do cMon[i] := 0;
//   showmessage(GE6311S0.CDSet3.FieldByName('NowDte').AsString);
end;

procedure TGE6312R0.QRSubDetail1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
   with GE6311S0.CDSet3 do begin
      cTot[0] := cTot[0] + FieldByName('ProdSum').AsCurrency;
      cTot[1] := cTot[1] + FieldByName('RealSum').AsCurrency;
      cTot[2] := cTot[2] + FieldByName('BackSum').AsCurrency;
      cTot[3] := cTot[3] + FieldByName('OutQty').AsCurrency;

      cMon[0] := cMon[0] + FieldByName('ProdSum').AsCurrency;
      cMon[1] := cMon[1] + FieldByName('RealSum').AsCurrency;
      cMon[2] := cMon[2] + FieldByName('BackSum').AsCurrency;
      cMon[3] := cMon[3] + FieldByName('OutQty').AsCurrency;
   end;
end;

procedure TGE6312R0.QRLabel12Print(sender: TObject; var Value: String);
var
   i : Integer;
begin
   i := TQRLabel(Sender).Tag;
   Value   := CurrToStr(cTot[i]);
   cTot[i] := 0;
end;

procedure TGE6312R0.QRLabel16Print(sender: TObject; var Value: String);
var
   i : Integer;
begin
   i := TQRLabel(Sender).Tag;
   Value   := FormatCurr('###.##',cMon[i]);
   cMon[i] := 0;
end;

procedure TGE6312R0.GroupFooterBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
   with QuickRep1 do
      if (RecordCount <> RecordNumber) then NewPage;
end;


end.
