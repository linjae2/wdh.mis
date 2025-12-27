unit GE9104B2;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Qrctrls,
  QuickRpt, ExtCtrls, StdCtrls;

type
  TGE9104R2 = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRSysData1: TQRSysData;
    QRSysData2: TQRSysData;
    QRBand2: TQRBand;
    QRBand3: TQRBand;
    QRLabel14: TQRLabel;
    QRSubDetail1: TQRSubDetail;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRLabel19: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel8: TQRLabel;
    QRShape2: TQRShape;
    GroupFooterBand1: TQRBand;
    QRDBText11: TQRDBText;
    QRLabel15: TQRLabel;
    QRDBText4: TQRDBText;
    QRLabel7: TQRLabel;
    Label1: TLabel;
    Label2: TLabel;
    date1: TLabel;
    date2: TLabel;
    QRDBText1: TQRDBText;
    procedure GroupFooterBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE9104R2: TGE9104R2;

implementation

uses
   GE9104T1, DBT3;

{$R *.DFM}

procedure TGE9104R2.GroupFooterBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
//   if Boolean(GE1103S0.RGp_as.ItemIndex) and
//      (QuickRep1.RecordCount <> QuickRep1.RecordNumber) then QuickRep1.NewPage;
end;

end.


