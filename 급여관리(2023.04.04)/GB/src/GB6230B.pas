unit GB6230B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBClient, QuickRpt, Qrctrls, ExtCtrls,  ADODB;

type
  TGB6230R = class(TForm)
    QuickRep1: TQuickRep;
    DetailBand1: TQRBand;
    QRLabel6: TQRLabel;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRExpr10: TQRExpr;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRExpr11: TQRExpr;
    QRExpr12: TQRExpr;
    QRDBText8: TQRDBText;
    QRDBText15: TQRDBText;
    QRExpr15: TQRExpr;
    QRExpr16: TQRExpr;
    QRExpr17: TQRExpr;
    QRExpr9: TQRExpr;
    QRDBText16: TQRDBText;
    QRDBText17: TQRDBText;
    qrlb_Y: TQRLabel;
    qrlb_M: TQRLabel;
    qrlb_D: TQRLabel;
    QRLabel1: TQRLabel;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    CDSet1: TADOQuery;
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB6230R: TGB6230R;

implementation

uses GBDMT, GB6220T, mUtils;

{$R *.DFM}

procedure TGB6230R.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  with GB6220S do
  begin
    qrlb_Y.Caption := Copy(DateToStr2(dtp_ReceiptDT.DateTime),1,4);
    qrlb_M.Caption := Copy(DateToStr2(dtp_ReceiptDT.DateTime),5,2);
    qrlb_D.Caption := Copy(DateToStr2(dtp_ReceiptDT.DateTime),7,2);
  end;
end;

procedure TGB6230R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

end.
