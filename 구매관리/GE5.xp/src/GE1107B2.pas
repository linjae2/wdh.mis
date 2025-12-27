unit GE1107B2;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Qrctrls,
  QuickRpt, ExtCtrls;

type
  TGE1107R2 = class(TForm)
    QuickRep1: TQuickRep;
    DetailBand1: TQRBand;
    QRDBT1: TQRDBText;
    QRDBT2: TQRDBText;
    QRDBT3: TQRDBText;
    QRDBT4: TQRDBText;
    QRDBT5: TQRDBText;
    QRDBT6: TQRDBText;
    QRDBT7: TQRDBText;
    PageHeaderBand1: TQRBand;
    qrlblTITLE: TQRLabel;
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
    QRDBText5: TQRDBText;
    QRExpr1: TQRExpr;
    QRShape3: TQRShape;
    QRShape12: TQRShape;
    QRLabel7: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRDBText3: TQRDBText;
    QRShape16: TQRShape;
    QRShape17: TQRShape;
    QRShape18: TQRShape;
    ColumnHeaderBand1: TQRBand;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel2: TQRLabel;
    QRDBText2: TQRDBText;
    QRLabel1: TQRLabel;
    QRLabel18: TQRLabel;
    QRShape1: TQRShape;
    procedure PageHeaderBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure QRBand2AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure QRSysData7Print(sender: TObject; var Value: String);
    procedure DetailBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure QRBand2BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRDBT2Print(sender: TObject; var Value: String);
  private
    { Private declarations }
    nLineCnt : Integer;
    sTotPage : String;
    procedure EnableQuick(bTF : Boolean);
  public
    { Public declarations }
  end;

var
  GE1107R2: TGE1107R2;

implementation

uses
   DBT3;

{$R *.DFM}

procedure TGE1107R2.FormCreate(Sender: TObject);
begin
  QuickRep1.Prepare;
  sTotPage := IntToStr(QuickRep1.Printer.PageCount);
end;

procedure TGE1107R2.EnableQuick(bTF : Boolean);
var
   i : Integer;
begin
   for i := 0 to (ComponentCount - 1) do begin
     if (Components[i] is TQRLabel) then begin
         if (TQRLabel(Components[i]).Tag = 1) then TQRLabel(Components[i]).Enabled := bTF;
         if (TQRLabel(Components[i]).Tag = 2) then TQRLabel(Components[i]).Enabled := not(bTF);
     end
     else
     if (Components[i] is TQRDBText) then begin
         if (TQRDBText(Components[i]).Tag = 1) then TQRDBText(Components[i]).Enabled := bTF;
         if (TQRDBText(Components[i]).Tag = 2) then TQRDBText(Components[i]).Enabled := not(bTF);
     end
     else
     if (Components[i] is TQRShape) and (TQRShape(Components[i]).Tag = 1) then
         TQRShape(Components[i]).Enabled := bTF;
   end;
end;

procedure TGE1107R2.PageHeaderBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
   nLineCnt := 0;
   PageHeaderBand1.Height := 70;
   EnableQuick(False);
end;

procedure TGE1107R2.QRBand2AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
   PageHeaderBand1.Height := 150;
   EnableQuick(True);
   QRExpr1.Reset;
end;

procedure TGE1107R2.QRSysData7Print(sender: TObject; var Value: String);
begin
   Value := Value + '/' + sTotPage;
end;

procedure TGE1107R2.DetailBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
   Inc(nLineCnt);
end;

procedure TGE1107R2.QRBand2BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
   nHeight, i : Integer;
begin
   nHeight := 810 - (nLineCnt * DetailBand1.Height);   
   QRBand2.Height := nHeight;
   nHeight := nHeight - 100;
   if (nHeight < 0) then begin
      QRBand2.Height := 100;
      Exit;
   end;

   for i := 0 to (ComponentCount - 1) do
      if (Components[i] is TQRLabel) and (TQRLabel(Components[i]).Tag >= 4) then
         TQRLabel(Components[i]).Top := TQRLabel(Components[i]).Tag + nHeight
      else if (Components[i] is TQRShape) and (TQRShape(Components[i]).Tag >= 4) then
         TQRShape(Components[i]).Top := TQRShape(Components[i]).Tag + nHeight
      else if (Components[i] is TQRDBText) and (TQRDBText(Components[i]).Tag >= 4) then
         TQRDBText(Components[i]).Top := TQRDBText(Components[i]).Tag + nHeight;
end;

procedure TGE1107R2.QRDBT2Print(sender: TObject; var Value: String);
begin
   if Value = 'ZZZZZ' then Value := '';
end;

end.
