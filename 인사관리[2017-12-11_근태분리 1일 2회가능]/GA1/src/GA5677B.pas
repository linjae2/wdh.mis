unit GA5677B;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, QRCtrls, QuickRpt, ExtCtrls, DB, ADODB;

type
  TGA5677R = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    qrlblTitle: TQRLabel;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRGroup1: TQRGroup;
    QRBand2: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    AdoQry: TADOQuery;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRDBText12: TQRDBText;
    qrlblInYN: TQRLabel;
    QRBand3: TQRBand;
    QRLabel22: TQRLabel;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    QRExpr11: TQRExpr;
    QRExpr12: TQRExpr;
    QRBand4: TQRBand;
    ChildBand1: TQRChildBand;
    qrMsg1: TQRLabel;
    qrMsg2: TQRLabel;
    qrMsg3: TQRLabel;
    QRShape3: TQRShape;
    QRShape4: TQRShape;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    QRShape7: TQRShape;
    QRShape8: TQRShape;
    QRShape9: TQRShape;
    QRShape10: TQRShape;
    QRShape11: TQRShape;
    QRShape12: TQRShape;
    QRShape13: TQRShape;
    QRShape14: TQRShape;
    QRShape15: TQRShape;
    QRShape16: TQRShape;
    QRShape17: TQRShape;
    QRShape18: TQRShape;
    QRShape19: TQRShape;
    QRShape20: TQRShape;
    QRShape21: TQRShape;
    QRShape22: TQRShape;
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
    QRShape36: TQRShape;
    QRShape37: TQRShape;
    QRShape38: TQRShape;
    QRShape39: TQRShape;
    QRShape40: TQRShape;
    QRShape41: TQRShape;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure QRBand2BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure QRGroup1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure QRBand2AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
    bDeptNM: Boolean;
  public
    { Public declarations }
    procedure AddMsg(aStr: String);
  end;

var
  GA5677R: TGA5677R;

implementation

uses GADMCOT, mUtils, DateUtils;

{$R *.dfm}

procedure TGA5677R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GA5677R := nil;
  Action := CaFree;
end;

procedure TGA5677R.QRBand2BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
   if (Trim(AdoQry.FieldByName('IN_DTE').AsString) <> '') then
      qrlblInYN.Caption := Trim(AdoQry.FieldByName('IN_DTE').AsString)    // Á÷¿ø ÀÔÅð»ç
   else if (Trim(AdoQry.FieldByName('RET_DTE').AsString) <> '') then
      qrlblInYN.Caption := Trim(AdoQry.FieldByName('RET_DTE').AsString)
   else
      qrlblInYN.Caption := '';
end;

procedure TGA5677R.QRBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
   QRDBText1.Enabled := True;
end;

procedure TGA5677R.QRGroup1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
   QRDBText1.Enabled := True;
   QRBand2.Frame.DrawTop := True;
end;

procedure TGA5677R.QRBand2AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
   QRDBText1.Enabled := False;
   if QRBand2.Frame.DrawTop then
      QRBand2.Frame.DrawTop := False;

{
   if QRBand2.Color = clWhite then
      QRBand2.Color := $00D7D7D7
   else
      QRBand2.Color := clWhite;
}
end;

procedure TGA5677R.AddMsg(aStr: String);
begin
   if Trim(qrMsg1.Caption) = '' then
      qrMsg1.Caption := aStr
   else  if Trim(qrMsg2.Caption) = '' then
      qrMsg2.Caption := aStr
   else
      qrMsg3.Caption := aStr;
end;

procedure TGA5677R.FormCreate(Sender: TObject);
begin
   qrMsg1.Caption := '';
   qrMsg2.Caption := '';
   qrMsg3.Caption := '';
end;

end.
