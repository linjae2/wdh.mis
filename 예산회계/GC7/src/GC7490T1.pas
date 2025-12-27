unit GC7490T1;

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
   ExtCtrls,
   Db,
   DBClient;

type
   TGC7490S1 = class(TForm)
      QuickRep1 : TQuickRep;
      CDSET1 : TClientDataSet;
      CDSET1MGTNO : TStringField;
      CDSET1ASSET_SENTA_DEPT : TStringField;
      CDSET1ASSET_OPER_DEPT : TStringField;
      CDSET1ASSET_USE_DEPT : TStringField;
      CDSET1MODEL_NM : TStringField;
      CDSET1SZ : TStringField;
      CDSET1ACQ_DTE : TStringField;
      CDSET1ACQ_PRC : TFloatField;
      CDSET1lu_senta_nm : TStringField;
      CDSET1lu_oper_nm : TStringField;
      CDSET1lu_use_nm : TStringField;
      DetailBand1 : TQRBand;
      QRShape2 : TQRShape;
      QRShape4 : TQRShape;
      QRShape5 : TQRShape;
      QRShape6 : TQRShape;
      QRShape7 : TQRShape;
      QRShape8 : TQRShape;
      QRShape9 : TQRShape;
      QRShape10 : TQRShape;
      QRShape11 : TQRShape;
      QRLabel1 : TQRLabel;
      QRLabel6 : TQRLabel;
      QRLabel5 : TQRLabel;
      QRShape1 : TQRShape;
      QRLabel4 : TQRLabel;
      QRImage1 : TQRImage;
      QRShape3 : TQRShape;
      QRShape12 : TQRShape;
      QRLabel2 : TQRLabel;
      QRShape13 : TQRShape;
      QRShape14 : TQRShape;
      QRLabel9 : TQRLabel;
      QRLabel7 : TQRLabel;
      QRLabel3 : TQRLabel;
      QRShape15 : TQRShape;
      QRShape16 : TQRShape;
      QRDBText1 : TQRDBText;
      QRDBText2 : TQRDBText;
      QRDBText3 : TQRDBText;
      QRDBText4 : TQRDBText;
      QRDBText5 : TQRDBText;
      QRDBText6 : TQRDBText;
      QRDBText7 : TQRDBText;
      QRDBText8 : TQRDBText;
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7490S1 : TGC7490S1;

implementation

{$R *.DFM}

procedure TGC7490S1.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree
end;

end.
