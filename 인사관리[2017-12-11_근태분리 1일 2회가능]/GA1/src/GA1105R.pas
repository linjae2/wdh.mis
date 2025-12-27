unit GA1105R;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, QuickRpt, QRCtrls, Grids, DB, ADODB;

type
  TGA1105B = class(TForm)
    QuickRep1: TQuickRep;
    DetailBand1: TQRBand;
    QRDBText1: TQRDBText;
    GA1105B_CDSet1: TADOQuery;
    QRDBText2: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText8: TQRDBText;
    QRShape7: TQRShape;
    QRBand1: TQRBand;
    QRShape2: TQRShape;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    QRShape3: TQRShape;
    QRShape4: TQRShape;
    QRLabel2: TQRLabel;
    QRShape5: TQRShape;
    QRLabel3: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel10: TQRLabel;
    QRShape6: TQRShape;
    QRShape12: TQRShape;
    QRDBText10: TQRDBText;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRShape8: TQRShape;
    QRShape9: TQRShape;
    GA1105B_CDSet1ID: TStringField;
    GA1105B_CDSet1LIC_CD: TStringField;
    GA1105B_CDSet1LIC_ACQ_DTE: TStringField;
    GA1105B_CDSet1LIC_NO: TStringField;
    GA1105B_CDSet1ORGN_CD: TStringField;
    GA1105B_CDSet1EDIT_DTE: TStringField;
    GA1105B_CDSet1EDIT_ID: TStringField;
    GA1105B_CDSet1Lu_ORGN_CD: TStringField;
    GA1105B_CDSet1LIC_NM: TStringField;
    QRShape10: TQRShape;
    QRShape11: TQRShape;
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA1105B: TGA1105B;

implementation

{$R *.dfm}

uses GA1100T, GADMCOT;

procedure TGA1105B.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if Self.QuickRep1.DataSet.Bof then Self.QuickRep1.NewPage;
end;

end.
