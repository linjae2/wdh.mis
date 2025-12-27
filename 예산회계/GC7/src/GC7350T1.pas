unit GC7350T1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, myDialogs,
  StdCtrls, Qrctrls, QuickRpt, ExtCtrls;

type
  TGC7350S1 = class(TForm)
    QuickRep1: TQuickRep;
    CHBand1: TQRBand;
    DBand1: TQRBand;
    TBand1: TQRBand;
    SBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRGH1: TQRGroup;
    QRLabel11: TQRLabel;
    QRDBText9: TQRDBText;
    QRLabel10: TQRLabel;
    QRGF1: TQRBand;
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRExpr9: TQRExpr;
    QRLabel12: TQRLabel;
    QRSysData1: TQRSysData;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLYR: TQRLabel;
    QRLDEPT: TQRLabel;
    QRLabel17: TQRLabel;
    procedure QRGF1AfterPrint(Sender: TQRCustomBand; BandPrinted: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GC7350S1: TGC7350S1;
  

implementation

uses GC7350T;

{$R *.DFM}

procedure TGC7350S1.QRGF1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  QRExpr6.Reset;
  QRExpr7.Reset;
  QRExpr8.Reset;
  QRExpr9.Reset;
end;

end.
