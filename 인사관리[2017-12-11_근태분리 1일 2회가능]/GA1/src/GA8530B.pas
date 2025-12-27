unit GA8530B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  QuickRpt, Qrctrls, ExtCtrls;

type
  TGA8530R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel_DTE: TQRLabel;
    QRBand1: TQRBand;
    QRLabel5: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel3: TQRLabel;
    QRShape4: TQRShape;
    QRBand2: TQRBand;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRShape8: TQRShape;
    QRShape19: TQRShape;
    QRShape7: TQRShape;
    QRLabel2: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel12: TQRLabel;
    QRShape1: TQRShape;
    QRShape5: TQRShape;
    QRShape10: TQRShape;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRLabel20: TQRLabel;
    QRShape12: TQRShape;
    QRShape13: TQRShape;
    QRDBText9: TQRDBText;
    QRShape14: TQRShape;
    QRShape23: TQRShape;
    QRShape26: TQRShape;
    QRShape6: TQRShape;
    QRDBText7: TQRDBText;
    QRShape9: TQRShape;
    QRShape11: TQRShape;
    QRLabel4: TQRLabel;
    QRGroup2: TQRGroup;
    QRBand4: TQRBand;
    QRLabel6: TQRLabel;
    QRSysData1: TQRSysData;
    QRLabel9: TQRLabel;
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
  GA8530R: TGA8530R;

implementation

uses GA7900T;

{$R *.DFM}

procedure TGA8530R.QRBand2BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if sID <> GA7900S.CDSet1.FieldByName('DEPT_CD').AsString then
  begin
    QRDBText7.Enabled := True;

    sID := GA7900S.CDSet1.FieldByName('DEPT_CD').AsString;
  end
  else
  begin
    QRDBText7.Enabled := False;
  end;
end;

procedure TGA8530R.QuickRep1EndPage(Sender: TCustomQuickRep);
begin
  QRDBText7.Enabled := True;
end;

procedure TGA8530R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA8530R := nil;
   Action := caFree;
end;

end.
