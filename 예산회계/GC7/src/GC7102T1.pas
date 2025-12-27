//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7102S1 - 취득구분코드출력)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC7102T1;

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
   Db,
   QuickRpt,
   ExtCtrls;

type
   TGC7102S1 = class(TForm)
      QuickRep1 : TQuickRep;
      QRBand1 : TQRBand;
      QRBand2 : TQRBand;
      QRBand3 : TQRBand;
      QRBand4 : TQRBand;
      QRLabel1 : TQRLabel;
      QRLabel2 : TQRLabel;
      QRLabel3 : TQRLabel;
      QRLabel4 : TQRLabel;
      QRDBText1 : TQRDBText;
      QRDBText2 : TQRDBText;
      QRLabel5 : TQRLabel;
      QRLabel6 : TQRLabel;
      QRSysData1 : TQRSysData;
      QRSysData2 : TQRSysData;
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7102S1 : TGC7102S1;

implementation
uses GCCommon,
   GC7102T,
   mUtils,
   GC7DMT;

{$R *.DFM}

procedure TGC7102S1.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
   GC7102S1 := nil;
end;

end.
