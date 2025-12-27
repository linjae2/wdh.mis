unit GA8840_2B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls;

type
  TGA8840_2R = class(TForm)
    QuickRep1: TQuickRep;
    DetailBand1: TQRBand;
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
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRShape22: TQRShape;
    QRDBText15: TQRDBText;
    QRDBText16: TQRDBText;
    QRShape23: TQRShape;
    QRShape24: TQRShape;
    QRShape25: TQRShape;
    QRShape26: TQRShape;
    QRShape27: TQRShape;
    QRShape28: TQRShape;
    QRShape29: TQRShape;
    QRShape30: TQRShape;
    QRShape31: TQRShape;
    QRShape32: TQRShape;
    QRShape33: TQRShape;
    QRShape34: TQRShape;
    QRShape35: TQRShape;
    QRShape19: TQRShape;
    PageFooterBand1: TQRBand;
    QRLabel8: TQRLabel;
    QRShape4: TQRShape;
    QRShape3: TQRShape;
    QRShape36: TQRShape;
    QRDBText17: TQRDBText;
    QRDBText18: TQRDBText;
    QRDBText19: TQRDBText;
    QRDBText20: TQRDBText;
    QRShape48: TQRShape;
    QRShape49: TQRShape;
    QRShape50: TQRShape;
    QRShape51: TQRShape;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabelDept: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel7: TQRLabel;
    QRShape1: TQRShape;
    QRLabel10: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabelYYMM: TQRLabel;
    QRLabelYYMMs: TQRLabel;
    QRLabel12: TQRLabel;
    QRSysData3: TQRSysData;
    QRLabel13: TQRLabel;
    QRShape7: TQRShape;
    QRShape20: TQRShape;
    QRShape2: TQRShape;
    QRLabelDate: TQRLabel;
    QRLabel6: TQRLabel;
    QRShape21: TQRShape;
    QRShape37: TQRShape;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    QRLabel14: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRShape18: TQRShape;
    QRShape17: TQRShape;
    QRShape16: TQRShape;
    QRShape15: TQRShape;
    QRShape14: TQRShape;
    QRShape13: TQRShape;
    QRShape12: TQRShape;
    QRShape11: TQRShape;
    QRShape10: TQRShape;
    QRShape9: TQRShape;
    QRShape8: TQRShape;
    QRLabel4: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    QRShape38: TQRShape;
    QRShape39: TQRShape;
    QRShape40: TQRShape;
    QRShape41: TQRShape;
    QRShape42: TQRShape;
    QRShape43: TQRShape;
    QRShape44: TQRShape;
    QRLabel30: TQRLabel;
    QRDBText21: TQRDBText;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure PageHeaderBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA8840_2R: TGA8840_2R;

implementation


{$R *.DFM}

procedure TGA8840_2R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA8840_2R := nil;
   Action := caFree;
end;

procedure TGA8840_2R.PageHeaderBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
(*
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
*)  
end;

end.
