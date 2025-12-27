unit GE8303B0;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Db,
   Qrctrls,
   quickrpt,
   ExtCtrls,
   ADODB;

type
   TGE8303R0 = class(TForm)
      qrPrint: TQuickRep;
      PageHeaderBand1: TQRBand;
      DetailBand1: TQRBand;
      PageFooterBand1: TQRBand;
      QRLabel1: TQRLabel;
      QRLabel2: TQRLabel;
      QRLabel4: TQRLabel;
      QRLabel5: TQRLabel;
      QRSysData1: TQRSysData;
      QRSysData2: TQRSysData;
      QRShape1: TQRShape;
      QRLabel6: TQRLabel;
      QRLabel7: TQRLabel;
      QRLabel8: TQRLabel;
      QRLabel9: TQRLabel;
      QRLabel10: TQRLabel;
      QRLabel11: TQRLabel;
      QRLabel12: TQRLabel;
      QRLabel13: TQRLabel;
      QRLabel14: TQRLabel;
      QRLabel20: TQRLabel;
      QRLabel15: TQRLabel;
      QRDBText1: TQRDBText;
      QRDBText2: TQRDBText;
      QRDBText3: TQRDBText;
      QRDBText4: TQRDBText;
      QRDBText6: TQRDBText;
      QRDBText7: TQRDBText;
      QRDBText8: TQRDBText;
      QRDBText9: TQRDBText;
      QRSysData3: TQRSysData;
      QRDBText10: TQRDBText;
      QRShape2: TQRShape;
      CDSet1: TADOQuery;
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GE8303R0: TGE8303R0;

implementation

uses
   DBT0;

{$R *.DFM}

end.
