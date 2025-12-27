unit GE2405B0;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Variants,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   QRCtrls,
   QuickRpt,
   ExtCtrls;

type
   TGE2405R0 = class(TForm)
      QuickRep1: TQuickRep;
      PageHeaderBand1: TQRBand;
      QRShape1: TQRShape;
      QRLabel1: TQRLabel;
      QRLabel3: TQRLabel;
      QRLabel4: TQRLabel;
      QRLabel2: TQRLabel;
      QRLabel7: TQRLabel;
      QRLabel8: TQRLabel;
      QRSysData2: TQRSysData;
      QRSysData3: TQRSysData;
      QRLabel12: TQRLabel;
      QRLabel14: TQRLabel;
      QRLabel15: TQRLabel;
      QRLabel5: TQRLabel;
      QRLabel11: TQRLabel;
      QRLabel16: TQRLabel;
      QRLabel9: TQRLabel;
      QRLabel6: TQRLabel;
      QRLabel13: TQRLabel;
      DetailBand1: TQRBand;
      QRDBText1: TQRDBText;
      QRDBText2: TQRDBText;
      QRDBText3: TQRDBText;
      QRDBText4: TQRDBText;
      QRDBText5: TQRDBText;
      QRDBText7: TQRDBText;
      GE2405R0: TQRDBText;
      SummaryBand1: TQRBand;
      QRLabel20: TQRLabel;
      PageFooterBand1: TQRBand;
      QRLabel10: TQRLabel;
      QRDBText9: TQRDBText;
      procedure QRLabel6Print(sender: TObject; var Value: string);
      procedure QRLabel13Print(sender: TObject; var Value: string);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GE2405R0: TGE2405R0;

implementation

uses GE2405T0;

{$R *.dfm}

procedure TGE2405R0.QRLabel6Print(sender: TObject; var Value: string);
begin
   Value := GE2405S0.Combx_MgtDept.Text;
end;

procedure TGE2405R0.QRLabel13Print(sender: TObject; var Value: string);
begin
   Value := DateToStr(GE2405S0.DTP.Date);
end;

end.

