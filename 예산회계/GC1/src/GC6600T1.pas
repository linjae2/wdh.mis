unit GC6600T1;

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
   TGC6600S1 = class(TForm)
      QuickRep1: TQuickRep;
      QRBand1: TQRBand;
      QRShape1: TQRShape;
      QRShape2: TQRShape;
      QRShape3: TQRShape;
      QRShape4: TQRShape;
      QRShape5: TQRShape;
      QRShape6: TQRShape;
      QRShape7: TQRShape;
      QRShape8: TQRShape;
      QRLabel2: TQRLabel;
      QRLabel3: TQRLabel;
      QRLabel4: TQRLabel;
      QRLabel5: TQRLabel;
      QRLabel6: TQRLabel;
      Qrl_BizNO: TQRLabel;
      Qrl_Name: TQRLabel;
      Qrl_Phone: TQRLabel;
      QRLabel11: TQRLabel;
      QRLabel12: TQRLabel;
      QRLabel14: TQRLabel;
      QRLabel15: TQRLabel;
      QRLabel16: TQRLabel;
      QRLabel17: TQRLabel;
      QRShape133: TQRShape;
      QRLabel136: TQRLabel;
      QRLabel1: TQRLabel;
      QRShape132: TQRShape;
      QRLabel135: TQRLabel;
      QRShape131: TQRShape;
      QRLabel134: TQRLabel;
      QRShape130: TQRShape;
      QRLabel133: TQRLabel;
      QRShape9: TQRShape;
      QRLabel7: TQRLabel;
      Qrl_Year: TQRLabel;
      QRLabel13: TQRLabel;
      QRShape10: TQRShape;
      Qrl_OutVendorCnt: TQRLabel;
      Qrl_InVendorCnt: TQRLabel;
      QRLabel8: TQRLabel;
      QRLabel9: TQRLabel;
      Qrl_OutMony: TQRLabel;
      Qrl_InMony: TQRLabel;
      QRShape129: TQRShape;
      QRLabel132: TQRLabel;
      QRShape128: TQRShape;
      QRLabel131: TQRLabel;
      QRShape127: TQRShape;
      QRLabel130: TQRLabel;
      QRShape126: TQRShape;
      QRLabel129: TQRLabel;
      QRShape123: TQRShape;
      QRLabel124: TQRLabel;
      QRShape122: TQRShape;
      QRLabel123: TQRLabel;
      QRShape120: TQRShape;
      QRLabel121: TQRLabel;
      procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
         var PrintReport: Boolean);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC6600S1: TGC6600S1;

implementation

uses GCCommon;

{$R *.dfm}

procedure TGC6600S1.QuickRep1BeforePrint(Sender: TCustomQuickRep;
   var PrintReport: Boolean);
begin
   Hidewait;
end;

end.
