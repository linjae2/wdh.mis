unit GA7620B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, DB, ADODB;

type
  TGA7620R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel9: TQRLabel;
    QRShape1: TQRShape;
    QRLabel6: TQRLabel;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRShape5: TQRShape;
    QRShape13: TQRShape;
    QRShape4: TQRShape;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRSysData3: TQRSysData;
    QRLabel11: TQRLabel;
    QRSysData1: TQRSysData;
    QRShape9: TQRShape;
    DetailBand1: TQRBand;
    QRShape15: TQRShape;
    QRShape26: TQRShape;
    QRShape19: TQRShape;
    QRShape22: TQRShape;
    QRShape27: TQRShape;
    QRShape14: TQRShape;
    QRDBTextDEPT: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRLabelMM: TQRLabel;
    QRShape6: TQRShape;
    QRShape7: TQRShape;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRDBText1: TQRDBText;
    QRGroup1: TQRGroup;
    QRLabelNO: TQRLabel;
    ADOQuery1: TADOQuery;
    procedure DetailBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure QuickRep1EndPage(Sender: TCustomQuickRep);
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
  private
   sChk, sChk2 : String ;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA7620R: TGA7620R;

implementation

uses GA7401T, GADMCOT;

{$R *.DFM}

procedure TGA7620R.DetailBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
   QRLabelNO.Caption :=  IntToStr(StrToInt(QRLabelNO.Caption)+1)
end;

procedure TGA7620R.QuickRep1EndPage(Sender: TCustomQuickRep);
begin
   if (GA7401S.sFlag = '°úº°ÀÎ¼â') then
      QRLabelNO.Caption :=  '1';
end;

procedure TGA7620R.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
      QRLabelNO.Caption :=  '1';
end;

end.
