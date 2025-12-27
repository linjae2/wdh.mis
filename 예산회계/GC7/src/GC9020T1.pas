//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC9020S1 공통코드내역)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC9020T1;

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
   TGC9020S1 = class(TForm)
      QuickRep1 : TQuickRep;
      QRBand1 : TQRBand;
      QRLabelSubject : TQRLabel;
      QRLabel17 : TQRLabel;
      QRSysData5 : TQRSysData;
      PageHeaderBand1 : TQRBand;
      QRSysData2 : TQRSysData;
      QRLabel18 : TQRLabel;
      QRSysData3 : TQRSysData;
      QRShape15 : TQRShape;
      QRLabel2 : TQRLabel;
      QRLabel5 : TQRLabel;
      QRLabel6 : TQRLabel;
      QRLabel7 : TQRLabel;
      QRLabel8 : TQRLabel;
      QRLabel15 : TQRLabel;
      QRShape1 : TQRShape;
      QRShape2 : TQRShape;
      QRShape3 : TQRShape;
      QRShape4 : TQRShape;
      QRShape5 : TQRShape;
      DetailBand1 : TQRBand;
      QRSysData1 : TQRSysData;
      QRDBText1 : TQRDBText;
      QRDBText2 : TQRDBText;
      QRDBText3 : TQRDBText;
      QRDBText4 : TQRDBText;
      QRDBText11 : TQRDBText;
      QRShape16 : TQRShape;
      QRShape17 : TQRShape;
      QRShape18 : TQRShape;
      QRShape19 : TQRShape;
      QRShape20 : TQRShape;
      QRBand2 : TQRBand;
      PAGE : TQRLabel;
      QRBand3 : TQRBand;
      procedure QRBand2BeforePrint(Sender : TQRCustomBand;
         var PrintBand : Boolean);
      procedure QRBand3AfterPrint(Sender : TQRCustomBand;
         BandPrinted : Boolean);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC9020S1 : TGC9020S1;

implementation

uses GC9020T,
   GC7DMT,
   GCCommon;

{$R *.DFM}

procedure TGC9020S1.QRBand2BeforePrint(Sender : TQRCustomBand;
   var PrintBand : Boolean);
begin
   PAGE.Caption := '- ' + IntToStr(QuickRep1.PageNumber) + ' -';
end;

procedure TGC9020S1.QRBand3AfterPrint(Sender : TQRCustomBand;
   BandPrinted : Boolean);
begin
   HideWait;
end;

end.
