unit GC4600T4;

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
   QuickRpt,
   ExtCtrls,
   QRCtrls,
   DB,
   ADODB;

type
   TGC4600S4 = class(TForm)
      QuickRep1: TQuickRep;
      QRGroup1: TQRGroup;
      QRBand1: TQRBand;
      QRShape1: TQRShape;
      QRShape2: TQRShape;
      QRShape3: TQRShape;
      QRShape4: TQRShape;
      QRShape5: TQRShape;
      QRShape6: TQRShape;
      QRShape7: TQRShape;
      QRShape8: TQRShape;
      QRShape9: TQRShape;
      QRLabel1: TQRLabel;
      QRLabel2: TQRLabel;
      QRLabel3: TQRLabel;
      QRLabel4: TQRLabel;
      QRLabel5: TQRLabel;
      QRLabel6: TQRLabel;
      Qrl_Date: TQRLabel;
    qrlbl_BizNM: TQRLabel;
    qrlbl_TelNo: TQRLabel;
      QRLabel10: TQRLabel;
      QRShape10: TQRShape;
      QRLabel7: TQRLabel;
      QRLabel11: TQRLabel;
      QRLabel12: TQRLabel;
      QRLabel13: TQRLabel;
    qrlbl_BizNo: TQRLabel;
      QRLabel15: TQRLabel;
      QRLabel16: TQRLabel;
      QRLabel17: TQRLabel;
      QRLabel18: TQRLabel;
      Qrl_OMony: TQRLabel;
      Qrl_OTax: TQRLabel;
      Qrl_OCnt: TQRLabel;
      Qrl_ICnt: TQRLabel;
      Qrl_IMony: TQRLabel;
      Qrl_ITax: TQRLabel;
      CDSet1: TADOQuery;
      QRBand2: TQRBand;
      QRLabel19: TQRLabel;
      procedure QRBand1AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC4600S4: TGC4600S4;

implementation

uses GCCmnDMT,
   GCCommon;

{$R *.dfm}

procedure TGC4600S4.QRBand1AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   HideWait;
end;

end.
