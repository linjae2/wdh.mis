unit GE9104B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Qrctrls,
  QuickRpt, ExtCtrls, dbclient;

type
  TGE9104R0 = class(TForm)
    QuickRep1: TQuickRep;
    DetailBand1: TQRBand;
    TitleBand1: TQRBand;
    SummaryBand1: TQRBand;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel6: TQRLabel;
    QRDBT1: TQRDBText;
    QRDBT2: TQRDBText;
    QRDBT3: TQRDBText;
    QRDBT4: TQRDBText;
    QRDBT5: TQRDBText;
    QRDBT6: TQRDBText;
    QRDBT7: TQRDBText;
    PageHeaderBand1: TQRBand;
    QRLabel33: TQRLabel;
    QRShape2: TQRShape;
    QRShape5: TQRShape;
    QRShape7: TQRShape;
    QRShape9: TQRShape;
    QRShape10: TQRShape;
    QRShape11: TQRShape;
    QRLabel39: TQRLabel;
    QRLabel40: TQRLabel;
    QRLabel41: TQRLabel;
    QRShape25: TQRShape;
    QRLabel42: TQRLabel;
    QRLabel43: TQRLabel;
    QRLabel44: TQRLabel;
    QRLabel45: TQRLabel;
    QRLabel46: TQRLabel;
    QRSysData6: TQRSysData;
    QRLabel48: TQRLabel;
    QRLabel49: TQRLabel;
    QRL2: TQRLabel;
    QRL1: TQRLabel;
    QRSysData7: TQRSysData;
    QRDBText1: TQRDBText;
    QRGroup1: TQRGroup;
    QRBand2: TQRBand;
    QRLabel4: TQRLabel;
    QRExpr1: TQRExpr;
    QRShape16: TQRShape;
    QRShape8: TQRShape;
    QRShape17: TQRShape;
    QRShape18: TQRShape;
    QRShape19: TQRShape;
    QRShape20: TQRShape;
    QRShape21: TQRShape;
    QRShape3: TQRShape;
    QRShape6: TQRShape;
    QRShape13: TQRShape;
    QRShape14: TQRShape;
    QRShape12: TQRShape;
    QRShape15: TQRShape;
    QRLabel7: TQRLabel;
    QRLabel9: TQRLabel;
    QRShape22: TQRShape;
    QRShape23: TQRShape;
    QRShape24: TQRShape;
    QRLabel14: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRDBText3: TQRDBText;
    SummaryBand2: TQRBand;
    QRLabel1: TQRLabel;
    QRShape1: TQRShape;
    QRLabel32: TQRLabel;
    QRShape4: TQRShape;
    QRDBT8: TQRDBText;
    procedure FormCreate(Sender: TObject);
    procedure QRBand2AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure QRDBT2Print(sender: TObject; var Value: String);
  private
    { Private declarations }
    sTotPage : String;
    procedure EnableQuick(bTF : Boolean);
  public
    { Public declarations }
  end;

var
  GE9104R0: TGE9104R0;

implementation

uses

   DBT3, GeFunc,  DBT1;

{$R *.DFM}

procedure TGE9104R0.FormCreate(Sender: TObject);
begin

   QRGroup1.Height := 0;
   QRBand2.Height := 0;
   QuickRep1.Prepare;
   sTotPage := IntToStr(QuickRep1.Printer.PageCount);

end;

procedure TGE9104R0.EnableQuick(bTF : Boolean);
var
   i : Integer;
begin
   for i := 0 to (ComponentCount - 1) do begin
      if (Components[i] is TQRLabel) then begin
         if (TQRLabel(Components[i]).Tag = 1) then TQRLabel(Components[i]).Enabled := bTF;
         if (TQRLabel(Components[i]).Tag = 2) then TQRLabel(Components[i]).Enabled := not(bTF);
      end else if (Components[i] is TQRDBText) then begin
         if (TQRDBText(Components[i]).Tag = 1) then TQRDBText(Components[i]).Enabled := bTF;
         if (TQRDBText(Components[i]).Tag = 2) then TQRDBText(Components[i]).Enabled := not(bTF);
      end else if (Components[i] is TQRShape) and (TQRShape(Components[i]).Tag = 1) then
         TQRShape(Components[i]).Enabled := bTF;

   end;
end;

procedure TGE9104R0.QRBand2AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
   PageHeaderBand1.Height := 150;
   EnableQuick(True);
   QRExpr1.Reset;
end;

procedure TGE9104R0.QRDBT2Print(sender: TObject; var Value: String);
begin
  if Value = '01' then
     Value := '';

end;

end.
