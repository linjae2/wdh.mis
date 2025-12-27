unit GA8880_1B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, quickrpt, ExtCtrls;

type
  TGA8880_1R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabelDept: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
    QRLabel11: TQRLabel;
    QRLabelYYMM: TQRLabel;
    QRLabelYYMMs: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    DetailBand1: TQRBand;
    QRDBText15: TQRDBText;
    QRDBText16: TQRDBText;
    QRDBText17: TQRDBText;
    QRDBText18: TQRDBText;
    QRDBText20: TQRDBText;
    QRDBText21: TQRDBText;
    QRDBText22: TQRDBText;
    QRDBText23: TQRDBText;
    QRDBText24: TQRDBText;
    QRDBText25: TQRDBText;
    QRDBText27: TQRDBText;
    QRShape22: TQRShape;
    QRDBText28: TQRDBText;
    QRDBText29: TQRDBText;
    QRShape24: TQRShape;
    QRShape25: TQRShape;
    QRShape26: TQRShape;
    QRShape27: TQRShape;
    QRShape28: TQRShape;
    QRShape29: TQRShape;
    QRShape31: TQRShape;
    QRShape32: TQRShape;
    QRShape33: TQRShape;
    QRShape34: TQRShape;
    QRShape35: TQRShape;
    QRShape19: TQRShape;
    QRShape4: TQRShape;
    QRDBText14: TQRDBText;
    QRShape6: TQRShape;
    QRShape3: TQRShape;
    QRShape5: TQRShape;
    QRShape7: TQRShape;
    QRShape8: TQRShape;
    QRShape9: TQRShape;
    QRShape10: TQRShape;
    QRShape11: TQRShape;
    QRShape13: TQRShape;
    QRShape14: TQRShape;
    QRShape15: TQRShape;
    QRShape16: TQRShape;
    QRShape17: TQRShape;
    QRShape20: TQRShape;
    QRShape18: TQRShape;
    QRShape21: TQRShape;
    QRShape36: TQRShape;
    QRLabel6: TQRLabel;
    QRLabelDate: TQRLabel;
    QRLabel13: TQRLabel;
    QRSysData3: TQRSysData;
    QRShape37: TQRShape;
    PageFooterBand1: TQRBand;
    QRLabel27: TQRLabel;
    QRShape30: TQRShape;
    QRShape12: TQRShape;
    QRShape38: TQRShape;
    QRLabel4: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel29: TQRLabel;
    QRShape23: TQRShape;
    QRLabel30: TQRLabel;
    QRDBText13: TQRDBText;
    QRShape39: TQRShape;
    QRDBText2: TQRDBText;
    QRShape40: TQRShape;
    QRLabel10: TQRLabel;
    QRDBText19: TQRDBText;
    procedure PageHeaderBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA8880_1R: TGA8880_1R;

implementation

uses GA5100T, GADMCOT, mUtils;

{$R *.DFM}

procedure TGA8880_1R.PageHeaderBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if QuickRep1.PageNumber = 1 then
  begin
     QRLabelYYMM.Enabled := True;
     QRLabel1.Enabled := True;
     QRLabel2.Enabled := True;
     QRLabelDept.Enabled := True;
     QRLabelYYMMs.Enabled := True;
     QRLabel3.Enabled := True;
  end
  else
  begin
     QRLabelYYMM.Enabled := False;
     QRLabel1.Enabled := False;
     QRLabel2.Enabled := False;
     QRLabelDept.Enabled := False;
     QRLabelYYMMs.Enabled := False;
     QRLabel3.Enabled := False;
  end;
end;

procedure TGA8880_1R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA8880_1R := nil;
   Action := caFree;
end;

end.
