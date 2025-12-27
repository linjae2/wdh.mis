unit GC5220T8;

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
   myDialogs,
   ExtCtrls,
   QuickRpt,
   QRCtrls;

type
   TGC5220S8 = class(TForm)
      QuickRep1: TQuickRep;
      QRBand1: TQRBand;
      QRBand2: TQRBand;
      QRBand3: TQRBand;
      QRBand4: TQRBand;
      QRLabel2: TQRLabel;
      QRSysData2: TQRSysData;
      QRLabel32: TQRLabel;
      QRSysData1: TQRSysData;
      QRShape2: TQRShape;
      QRShape3: TQRShape;
      QRShape4: TQRShape;
      QRShape5: TQRShape;
      QRShape6: TQRShape;
      QRShape7: TQRShape;
      QRLabel3: TQRLabel;
      QRShape8: TQRShape;
      QRLabel4: TQRLabel;
      QRLabel5: TQRLabel;
      QRLabel6: TQRLabel;
      QRLabel7: TQRLabel;
      QRLabel8: TQRLabel;
      QRShape9: TQRShape;
      QRLabel9: TQRLabel;
      QRLabel10: TQRLabel;
      QRLabel11: TQRLabel;
      QRLabel12: TQRLabel;
      QRShape10: TQRShape;
      QRLabel13: TQRLabel;
      QRLabel14: TQRLabel;
      QRShape11: TQRShape;
      QRShape12: TQRShape;
      QRLabel15: TQRLabel;
      QRLabel16: TQRLabel;
      QRShape13: TQRShape;
      QRLabel17: TQRLabel;
      QRShape14: TQRShape;
      QRShape15: TQRShape;
      QRShape16: TQRShape;
      QRShape17: TQRShape;
      QRShape18: TQRShape;
      QRShape19: TQRShape;
      QRShape20: TQRShape;
      QRShape21: TQRShape;
      QRShape22: TQRShape;
      QRShape23: TQRShape;
      QRShape24: TQRShape;
      QRDBText1: TQRDBText;
      QRDBText2: TQRDBText;
      QRDBText3: TQRDBText;
      QRDBText4: TQRDBText;
      QRDBText5: TQRDBText;
      QRDBText6: TQRDBText;
      QRDBText7: TQRDBText;
      QRDBText8: TQRDBText;
      QRDBText9: TQRDBText;
      QRDBText10: TQRDBText;
      QRDBText11: TQRDBText;
      ChildBand1: TQRChildBand;
      Qrl_date: TQRLabel;
      QRDBText12: TQRDBText;
      QRShape1: TQRShape;
      QRShape25: TQRShape;
      QRDBText13: TQRDBText;
      QRLabel18: TQRLabel;
      QRShape26: TQRShape;
      QRSysData3: TQRSysData;
      procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
         var PrintReport: Boolean);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC5220S8: TGC5220S8;

implementation

uses GC5220T5,
   GCCommon;

{$R *.dfm}

procedure TGC5220S8.QuickRep1BeforePrint(Sender: TCustomQuickRep;
   var PrintReport: Boolean);
begin
   HideWait;
end;

end.
