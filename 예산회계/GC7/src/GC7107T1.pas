//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7107S1 - 자산분류코드출력)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC7107T1;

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
   ExtCtrls,
   QuickRpt,
   Qrctrls,
   Db,
   DBClient;

type
   TGC7107S1 = class(TForm)
      QuickRep1 : TQuickRep;
      QRBand1 : TQRBand;
      QRBand2 : TQRBand;
      QRBand3 : TQRBand;
      QRBand4 : TQRBand;
      QRLabel1 : TQRLabel;
      QRLabel2 : TQRLabel;
      QRLabel3 : TQRLabel;
      QRSysData1 : TQRSysData;
      QRSysData2 : TQRSysData;
      QRLabel4 : TQRLabel;
      QRLabel5 : TQRLabel;
      QRLabel6 : TQRLabel;
      QRLabel7 : TQRLabel;
      QRDBText1 : TQRDBText;
      QRDBText2 : TQRDBText;
      QRDBRichText1 : TQRDBRichText;
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7107S1 : TGC7107S1;

implementation
uses GCCommon,
   GC7107T,
   mUtils,
   GC7DMT;

{$R *.DFM}

procedure TGC7107S1.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
   GC7107S1 := nil;
end;

end.
