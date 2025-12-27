unit GE4103B3;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Qrctrls,
  QuickRpt, ExtCtrls,  Db, Provider ;

type
  TGE4103R3 = class(TForm)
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
    QRLabel6: TQRLabel;
    QRDBT1: TQRDBText;
    QRDBT2: TQRDBText;
    QRDBT3: TQRDBText;
    QRDBT4: TQRDBText;
    QRDBT5: TQRDBText;
    QRDBT7: TQRDBText;
    QRDBT8: TQRDBText;
    PageHeaderBand1: TQRBand;
    QRShape1: TQRShape;
    QRLabel32: TQRLabel;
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
    QRSysData7: TQRSysData;
    QRDBText1: TQRDBText;
    QRGroup1: TQRGroup;
    QRBand2: TQRBand;
    QRExpr1: TQRExpr;
    QRShape4: TQRShape;
    QRShape16: TQRShape;
    QRShape8: TQRShape;
    QRShape17: TQRShape;
    QRShape18: TQRShape;
    QRShape19: TQRShape;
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
    QRDBText2: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText8: TQRDBText;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRDBText7: TQRDBText;
    QRShape20: TQRShape;
    procedure FormCreate(Sender: TObject);
    procedure QRBand2AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure QRSysData7Print(sender: TObject; var Value: String);
    procedure QRDBT2Print(sender: TObject; var Value: String);
    procedure SummaryBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QRLabel2Print(sender: TObject; var Value: String);
  private
    { Private declarations }
    sTotPage : String;
    procedure EnableQuick(bTF : Boolean);
  public
    { Public declarations }
  end;

var
  GE4103R3: TGE4103R3;

implementation

uses      GeFunc,   DBT1,   GE4103T1;
//   Dmodule3, GE4102T0,  GE4107T0, GE4104T0, GE4103T0,

{$R *.DFM}

procedure TGE4103R3.FormCreate(Sender: TObject);
begin
   QRGroup1.Height := 0;
   QRBand2.Height := 0;
   QuickRep1.Prepare;
   sTotPage := IntToStr(QuickRep1.Printer.PageCount);
end;

procedure TGE4103R3.EnableQuick(bTF : Boolean);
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

procedure TGE4103R3.QRBand2AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
   PageHeaderBand1.Height := 150;
   EnableQuick(True);
   QRExpr1.Reset;
end;

procedure TGE4103R3.QRSysData7Print(sender: TObject; var Value: String);
begin
//   Value := sTotPage + '/' + Value;
end;

procedure TGE4103R3.QRDBT2Print(sender: TObject; var Value: String);
begin
  if Value = '01' then
     Value := '';
end;

procedure TGE4103R3.SummaryBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  SummaryBand1.Enabled := False;
end;

procedure TGE4103R3.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  SummaryBand1.Enabled := True;
end;

procedure TGE4103R3.QRLabel2Print(sender: TObject; var Value: String);
begin
   case GE4103S1.rg_BackCls.ItemIndex of
     0 : Value := '¢∏ π›≥≥¿‘∞Ì(¿◊ø©) ¢∫';
     1 : Value := '¢∏ π›≥≥µøΩ√∫“√‚(¿◊ø©) ¢∫';
     2 : Value := '¢∏ π›≥≥∫“√‚(∞≈∑°√≥) ¢∫';
   end;
end;

end.
