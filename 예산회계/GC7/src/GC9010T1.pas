//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC9010S1 거래처코드내역)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC9010T1;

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
   QuickRpt,
   Qrctrls,
   ExtCtrls;

type
   TGC9010S1 = class(TForm)
      QuickRep1 : TQuickRep;
      QRBand1 : TQRBand;
      QRLabel1 : TQRLabel;
      QRBand2 : TQRBand;
      QRLabel2 : TQRLabel;
      QRLabel4 : TQRLabel;
      QRLabel5 : TQRLabel;
      QRLabel6 : TQRLabel;
      QRLabel7 : TQRLabel;
      QRLabel8 : TQRLabel;
      QRLabel9 : TQRLabel;
      QRLabel10 : TQRLabel;
      QRBand3 : TQRBand;
      QRDBText1 : TQRDBText;
      QRDBText2 : TQRDBText;
      QRDBText3 : TQRDBText;
      QRDBText4 : TQRDBText;
      QRDBText5 : TQRDBText;
      QRDBText6 : TQRDBText;
      QRDBText7 : TQRDBText;
      QRDBText8 : TQRDBText;
      QRDBText9 : TQRDBText;
      QRBand4 : TQRBand;
      QRSysData1 : TQRSysData;
      QRBand5 : TQRBand;
      procedure QRBand5AfterPrint(Sender : TQRCustomBand;
         BandPrinted : Boolean);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC9010S1 : TGC9010S1;

implementation

uses GC9010T,
   GCCommon;

{$R *.DFM}

procedure TGC9010S1.QRBand5AfterPrint(Sender : TQRCustomBand;
   BandPrinted : Boolean);
begin
   HideWait;
end;

end.
