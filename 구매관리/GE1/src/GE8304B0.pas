unit GE8304B0;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   Qrctrls,
   QuickRpt,
   ExtCtrls;

type
   TGE8304R0 = class(TForm)
      QuickRep1: TQuickRep;
      PageHeaderBand1: TQRBand;
      QRLabel1: TQRLabel;
      QRLabel4: TQRLabel;
      QRLabel2: TQRLabel;
      QRLabel7: TQRLabel;
      QRLabel8: TQRLabel;
      QRSysData2: TQRSysData;
      QRSysData3: TQRSysData;
      DetailBand1: TQRBand;
      TitleBand1: TQRBand;
      QRLabel5: TQRLabel;
      QRLabel21: TQRLabel;
      QRLabel3: TQRLabel;
      QRLabel6: TQRLabel;
      QRSysData1: TQRSysData;
      QRDBT1: TQRDBText;
      QRDBT2: TQRDBText;
      QRLabel11: TQRLabel;
      QRLabel12: TQRLabel;
      QRLabel9: TQRLabel;
      QRLabel13: TQRLabel;
      QRDBT3: TQRDBText;
      QRDBT4: TQRDBText;
      QRDBT5: TQRDBText;
      QRDBT6: TQRDBText;
      QRDBT7: TQRDBText;
      PageFooterBand1: TQRBand;
      QRDBT0: TQRDBText;
      QRLabel10: TQRLabel;
      QRLabel15: TQRLabel;
      SummaryBand1: TQRBand;
      QRLabel20: TQRLabel;
      QRLabel14: TQRLabel;
   private
      { Private declarations }
      bView: Boolean;                             //   PageFooter 의 소계 찍을까???
      nNumber: Integer;                           //   장당 들어가는 자료수
   public
      { Public declarations }
   end;

var
   GE8304R0: TGE8304R0;

implementation

uses DBT2,
   GE8304T0;

{$R *.DFM}

end.
