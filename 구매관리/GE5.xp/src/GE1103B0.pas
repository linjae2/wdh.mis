unit GE1103B0;

interface

uses
     Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Qrctrls,
     QuickRpt, ExtCtrls;

type
     TGE1103R0 = class (TForm)
          QuickRep1: TQuickRep;
          PageHeaderBand1: TQRBand;
          qrlblTITLE: TQRLabel;
          QRLabel2: TQRLabel;
          QRLabel3: TQRLabel;
          QRLabel4: TQRLabel;
          QRSysData1: TQRSysData;
          QRSysData2: TQRSysData;
          QRBand2: TQRBand;
          QRBand3: TQRBand;
          QRLabel14: TQRLabel;
          QRSubDetail1: TQRSubDetail;
          QRDBText3: TQRDBText;
          QRDBText4: TQRDBText;
          QRDBText5: TQRDBText;
          QRDBText6: TQRDBText;
          QRDBText7: TQRDBText;
          QRDBText8: TQRDBText;
          QRLabel19: TQRLabel;
          QRLabel6: TQRLabel;
          QRLabel5: TQRLabel;
          QRLabel10: TQRLabel;
          QRLabel11: TQRLabel;
          QRLabel12: TQRLabel;
          QRLabel9: TQRLabel;
          QRLabel8: TQRLabel;
          QRShape2: TQRShape;
          QRDBText10: TQRDBText;
          QRDBText2: TQRDBText;
          QRLabel7: TQRLabel;
          GroupFooterBand1: TQRBand;
          QRLabel13: TQRLabel;
          QRDBText1: TQRDBText;
          QRDBText9: TQRDBText;
          QRDBText11: TQRDBText;
          qrlblOUT_TITLE: TQRLabel;
          procedure GroupFooterBand1AfterPrint (Sender: TQRCustomBand;
               BandPrinted: Boolean);
     private
          { Private declarations }
     public
          { Public declarations }
     end;

var
     GE1103R0: TGE1103R0;

implementation

uses
     GE1103T0, DBT3;

{$R *.DFM}

procedure TGE1103R0.GroupFooterBand1AfterPrint (Sender: TQRCustomBand;
     BandPrinted: Boolean);
begin
     if Boolean (GE1103S0.RGp_as.ItemIndex) and
          (QuickRep1.RecordCount <> QuickRep1.RecordNumber) then
          QuickRep1.NewPage;
end;

end.
