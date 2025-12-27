unit GE4619B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Qrctrls,
  quickrpt, ExtCtrls;

type
  TGE4619R0 = class(TForm)
    qrPrint: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    DetailBand1: TQRBand;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel17: TQRLabel;
    QRShape1: TQRShape;
    QRDBText1: TQRDBText;
    QRDBText11: TQRDBText;
    QRBand2: TQRBand;
    QRLabel19: TQRLabel;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRGroup1: TQRGroup;
    QRBand1: TQRBand;
    QRLabel5: TQRLabel;
    QRExpr8: TQRExpr;
    QRExpr9: TQRExpr;
    procedure DetailBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure PageFooterBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
    bView : Boolean;
  public
    { Public declarations }
  end;

var
  GE4619R0: TGE4619R0;

implementation

uses
   DBT3, DBT1;

{$R *.DFM}

procedure TGE4619R0.DetailBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
   bView := (qrPrint.RecordNumber <> qrPrint.RecordCount);
end;

procedure TGE4619R0.PageFooterBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
//   qrSubSum.Enabled := bView;
//   qrPrc.Enabled    := bView;
//   qrQty.Enabled    := bView;
//   qrMony.Enabled   := bView;
end;

end.

