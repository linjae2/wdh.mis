unit GE3110B1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls;

type
  TGE3110R1 = class(TForm)
    QuickRep1: TQuickRep;
    DetailBand1: TQRBand;
    QRShape16: TQRShape;
    QRShape14: TQRShape;
    QRShape13: TQRShape;
    QRShape7: TQRShape;
    QRShape6: TQRShape;
    QRShape4: TQRShape;
    QRShape3: TQRShape;
    QRDBT7: TQRDBText;
    QRDBT6: TQRDBText;
    QRDBT8: TQRDBText;
    QRDBT9: TQRDBText;
    QRDBT10: TQRDBText;
    QRDBT11: TQRDBText;
    QRShape17: TQRShape;
    summeryBand: TQRBand;
    QRLabel17: TQRLabel;
    QRSysData5: TQRSysData;
    QRShape18: TQRShape;
    QRLabel31: TQRLabel;
    QRLabel32: TQRLabel;
    QRLabel33: TQRLabel;
    QRLabel34: TQRLabel;
    QRDBText5: TQRDBText;
    QRBand1: TQRBand;
    QRShape8: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRShape82: TQRShape;
    QRLabel30: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRDBT0: TQRDBText;
    QRDBT1: TQRDBText;
    QRDBT2: TQRDBText;
    QRDBT3: TQRDBText;
    QRSysData4: TQRSysData;
    QRLabel36: TQRLabel;
    QRBand3: TQRBand;
    QRLabel10: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRSysData3: TQRSysData;
    QRLabel18: TQRLabel;
    QRBand4: TQRBand;
    QRShape15: TQRShape;
    QRShape25: TQRShape;
    QRShape1: TQRShape;
    QRShape5: TQRShape;
    QRShape12: TQRShape;
    QRShape9: TQRShape;
    QRShape10: TQRShape;
    QRShape11: TQRShape;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel14: TQRLabel;
    QRShape2: TQRShape;
    QRLabel3: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel16: TQRLabel;
    QRSysData1: TQRSysData;
    PageFooterBand1: TQRBand;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel20: TQRLabel;
    QRSysData2: TQRSysData;
    procedure PageFooterBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure QRBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE3110R1: TGE3110R1;

implementation

uses GE3110T0;

{$R *.DFM}

procedure TGE3110R1.PageFooterBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  PageFooterBand1.Height := 0;
end;

procedure TGE3110R1.QRBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  if GE3110S0.CDSet1.RecordCount > 17 then
    QRBand3.Enabled := True;
end;

end.
