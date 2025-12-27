unit GC6600T2;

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
   TGC6600S2 = class(TForm)
      QuickRep1: TQuickRep;
      QRBand1: TQRBand;
      QRLabel1: TQRLabel;
      QRBand2: TQRBand;
      QRShape1: TQRShape;
      QRLabel2: TQRLabel;
      QRLabel3: TQRLabel;
      Qrl_Name: TQRLabel;
      QRLabel4: TQRLabel;
      Qrl_Presi: TQRLabel;
      QRLabel6: TQRLabel;
      Qrl_BizNo: TQRLabel;
      QRLabel8: TQRLabel;
      Qrl_Phone: TQRLabel;
      QRLabel10: TQRLabel;
      Qrl_Addr: TQRLabel;
      QRLabel12: TQRLabel;
      QRShape2: TQRShape;
      QRLabel5: TQRLabel;
      QRLabel7: TQRLabel;
      Qrl_Name1: TQRLabel;
      QRLabel11: TQRLabel;
      Qrl_Presi1: TQRLabel;
      QRLabel14: TQRLabel;
      Qrl_BizNo1: TQRLabel;
      QRLabel16: TQRLabel;
      Qrl_Phone1: TQRLabel;
      QRLabel18: TQRLabel;
      Qrl_Addr1: TQRLabel;
      QRShape3: TQRShape;
      QRShape4: TQRShape;
      QRShape5: TQRShape;
      QRShape6: TQRShape;
      QRShape7: TQRShape;
      QRShape8: TQRShape;
      QRShape9: TQRShape;
      QRShape10: TQRShape;
      QRShape11: TQRShape;
      QRLabel15: TQRLabel;
      QRLabel17: TQRLabel;
      QRLabel20: TQRLabel;
      QRLabel21: TQRLabel;
      QRShape12: TQRShape;
      QRLabel22: TQRLabel;
      QRLabel23: TQRLabel;
      QRLabel24: TQRLabel;
      QRLabel25: TQRLabel;
      QRLabel26: TQRLabel;
      QRLabel27: TQRLabel;
      Qrl_OutVendorCnt: TQRLabel;
    Qrl_OutVendorCnt_P: TQRLabel;
    Qrl_OutCnt_P: TQRLabel;
    Qrl_OutMony_P: TQRLabel;
      Qrl_OutCnt: TQRLabel;
      Qrl_OutMony: TQRLabel;
      Qrl_OutVendorCnt1: TQRLabel;
      Qrl_OutCnt1: TQRLabel;
      Qrl_OutMony1: TQRLabel;
      Qrl_InVendorCnt: TQRLabel;
      Qrl_InCnt: TQRLabel;
      Qrl_InMony: TQRLabel;
      Qrl_TotVendorCnt: TQRLabel;
      Qrl_TotCnt: TQRLabel;
      Qrl_TotMony: TQRLabel;
      procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
         var PrintReport: Boolean);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC6600S2: TGC6600S2;

implementation

uses GCCommon;

{$R *.dfm}

procedure TGC6600S2.QuickRep1BeforePrint(Sender: TCustomQuickRep;
   var PrintReport: Boolean);
begin
   HideWait;
end;

end.
