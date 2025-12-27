unit GA8350B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls;

type
  TGA8350R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRSysData2: TQRSysData;
    QRLabel18: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel27: TQRLabel;
    QRShape1: TQRShape;
    QRLabel7: TQRLabel;
    QRLabelDate: TQRLabel;
    QRLblSosok: TQRLabel;
    QRLabel11: TQRLabel;
    QRLblJikjong: TQRLabel;
    QRLabel12: TQRLabel;
    QRLblJikgub: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel6: TQRLabel;
    qrlb_Sequence: TQRLabel;
    DetailBand1: TQRBand;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel24: TQRLabel;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRLabel2: TQRLabel;
    QRDBText11: TQRDBText;
    QRLabelTotal: TQRLabel;
    QRLabelNO: TQRLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure DetailBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
     sChek: string ;
     iNO : integer ;
     fTotal : Extended ;
     fPoint : Extended ;
  public
    { Public declarations }
  end;

var
  GA8350R: TGA8350R;

implementation

uses GA3100T;

{$R *.DFM}

procedure TGA8350R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA8350R := nil;
   Action := caFree;
end;

procedure TGA8350R.DetailBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
   sChek :=  GA3100S.CDSet8350R.FieldByName('ID').AsString ;
end;

procedure TGA8350R.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
   fPoint := GA3100S.CDSet8350R.FieldByName('Ca_Point').AsFloat ;

   //개인번호가 바뀌는 지를 첵크한다.
   if GA3100S.CDSet8350R.FieldByName('ID').AsString = sChek  then
   begin
      QRLabelNO.Enabled := False ;
      fTotal := fTotal + fPoint ;
      QRLabelTotal.Caption := FloatToStr(fTotal);
      DetailBand1.Frame.DrawTop := False ;
      QRDBText1.Enabled := False ;
      QRDBText2.Enabled := False ;
      QRDBText3.Enabled := False ;
      QRDBText4.Enabled := False ;
      QRDBText5.Enabled := False ;
      QRDBText6.Enabled := False ;
   end
   else
   begin
   	iNO := iNO + 1 ;
      QRLabelNO.Caption := IntToStr(iNO) ;
      QRLabelNO.Enabled := True ;
      fTotal := fPoint ;
      QRLabelTotal.Caption := FloatToStr(fTotal);
      DetailBand1.Frame.DrawTop := True ;
      QRDBText1.Enabled := True ;
      QRDBText2.Enabled := True ;
      QRDBText3.Enabled := True ;
      QRDBText4.Enabled := True ;
      QRDBText5.Enabled := True ;
      QRDBText6.Enabled := True ;
   end;
end;

procedure TGA8350R.FormCreate(Sender: TObject);
begin
   iNO := 0;
end;

end.
