unit GA8510B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  QuickRpt, Qrctrls, ExtCtrls;

type
  TGA8510R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel_DTE: TQRLabel;
    QRLabel6: TQRLabel;
    QRBand1: TQRBand;
    QRLabel5: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel3: TQRLabel;
    QRShape4: TQRShape;
    QRBand2: TQRBand;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRShape8: TQRShape;
    QRGroup1: TQRGroup;
    QRShape19: TQRShape;
    QRShape21: TQRShape;
    QRShape7: TQRShape;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel15: TQRLabel;
    QRShape1: TQRShape;
    QRShape5: TQRShape;
    QRShape10: TQRShape;
    QRShape11: TQRShape;
    QRLabel9: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRLabel20: TQRLabel;
    QRShape12: TQRShape;
    QRShape13: TQRShape;
    QRDBText9: TQRDBText;
    QRShape14: TQRShape;
    QRLabel21: TQRLabel;
    QRDBText10: TQRDBText;
    QRShape23: TQRShape;
    QRShape26: TQRShape;
    QRShape6: TQRShape;
    QRLabel8: TQRLabel;
    QRShape9: TQRShape;
    QRShape15: TQRShape;
    QRShape16: TQRShape;
    QRShape17: TQRShape;
    procedure QRBand2BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QuickRep1EndPage(Sender: TCustomQuickRep);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    sID : String;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA8510R: TGA8510R;

implementation

uses GA3100T;

{$R *.DFM}

procedure TGA8510R.QRBand2BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
(*
  if sID <> GA3100S.CDSet8510R.FieldByName('ID').AsString then
  begin
    QRDBText1.Enabled := True;
    QRDBText2.Enabled := True;
    QRDBText3.Enabled := True;
    QRDBText4.Enabled := True;
    QRDBText5.Enabled := True;
    QRDBText7.Enabled := True;
    QRDBText8.Enabled := True;
    QRDBText9.Enabled := True;
    QRDBText10.Enabled := True;

    //QRShape9.Enabled := True;
    //QRShape14.Enabled := True;

    sID := GA3100S.CDSet8510R.FieldByName('ID').AsString;
  end
  else
  begin
    QRDBText1.Enabled := False;
    QRDBText2.Enabled := False;
    QRDBText3.Enabled := False;
    QRDBText4.Enabled := False;
    QRDBText5.Enabled := False;
    QRDBText7.Enabled := False;
    QRDBText8.Enabled := False;
    QRDBText9.Enabled := False;
    QRDBText10.Enabled := False;

    //QRShape9.Enabled := False;
    //QRShape14.Enabled := False;
  end;
*)  
end;

procedure TGA8510R.QuickRep1EndPage(Sender: TCustomQuickRep);
begin
  //QRShape14.Enabled := True;
end;

procedure TGA8510R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA8510R := nil;
   Action := caFree;
end;

end.
