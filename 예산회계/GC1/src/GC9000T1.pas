unit GC9000T1;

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
   myDialogs,
   Qrctrls,
   QuickRpt,
   ExtCtrls;

type
   TGC9000S1 = class(TForm)
      QuickRep1: TQuickRep;
      QRBand1: TQRBand;
      QRLabel1: TQRLabel;
      QRBand2: TQRBand;
      QRLabel2: TQRLabel;
      QRLabel4: TQRLabel;
      QRLabel5: TQRLabel;
      QRLabel6: TQRLabel;
      QRLabel7: TQRLabel;
      QRLabel8: TQRLabel;
      QRLabel9: TQRLabel;
      QRLabel10: TQRLabel;
      QRBand3: TQRBand;
      QRDBText1: TQRDBText;
      QRDBText2: TQRDBText;
      QRDBText4: TQRDBText;
      QRDBText5: TQRDBText;
      QRDBText6: TQRDBText;
      QRDBText7: TQRDBText;
      QRDBText8: TQRDBText;
      QRDBText9: TQRDBText;
      QRBand4: TQRBand;
      QRSysData1: TQRSysData;
      QRBand5: TQRBand;
      QRShape2: TQRShape;
      QRShape3: TQRShape;
      QRShape4: TQRShape;
      QRShape5: TQRShape;
      QRShape6: TQRShape;
      QRShape7: TQRShape;
      QRShape8: TQRShape;
      QRShape9: TQRShape;
      QRShape10: TQRShape;
      QRShape11: TQRShape;
      QRShape12: TQRShape;
      QRShape13: TQRShape;
      QRShape14: TQRShape;
      QRShape15: TQRShape;
      QRLabel3: TQRLabel;
      QRSysData2: TQRSysData;
      procedure QRBand5AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
         var PrintReport: Boolean);
      procedure QRDBText1Print(sender: TObject; var Value: string);
   private
      fGUBUN: string;
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC9000S1: TGC9000S1;

implementation

uses GC9000T,
   GCCommon;

{$R *.DFM}

procedure TGC9000S1.QRBand5AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   HideWait;
end;

procedure TGC9000S1.QuickRep1BeforePrint(Sender: TCustomQuickRep;
   var PrintReport: Boolean);
begin
   fGUBUN := '';
end;

procedure TGC9000S1.QRDBText1Print(sender: TObject; var Value: string);
begin
   if fGUBUN = Value then
      Value := ''
   else
      fGUBUN := Value;
end;

end.
