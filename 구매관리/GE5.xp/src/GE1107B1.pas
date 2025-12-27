unit GE1107B1;

interface

uses
     Windows,
     Messages,
     SysUtils,
     Classes,
     Graphics,
     Controls,
     Forms,
     Qrctrls,
     QuickRpt,
     ExtCtrls;

type
     TGE1107R1 = class(TForm)
          QuickRep1: TQuickRep;
          PageHeaderBand1: TQRBand;
          QRLabel1: TQRLabel;
          QRLabel2: TQRLabel;
          DetailBand1: TQRBand;
          PageFooter1: TQRBand;
          QRLabel52: TQRLabel;
          QRLabel4: TQRLabel;
          QRLabel24: TQRLabel;
          QRLabel22: TQRLabel;
          QRSysData2: TQRSysData;
          QRL1: TQRLabel;
          QRL2: TQRLabel;
          QRDBT7: TQRDBText;
          QRDBT6: TQRDBText;
          QRDBT5: TQRDBText;
          QRDBT4: TQRDBText;
          QRDBT3: TQRDBText;
          QRDBT2: TQRDBText;
          QRDBT1: TQRDBText;
          QRGroup1: TQRGroup;
          QRBand1: TQRBand;
          QRExpr1: TQRExpr;
          QRShape3: TQRShape;
          QRShape6: TQRShape;
          QRShape12: TQRShape;
          QRLabel7: TQRLabel;
          QRLabel9: TQRLabel;
          QRShape22: TQRShape;
          QRLabel14: TQRLabel;
          QRLabel16: TQRLabel;
          QRLabel17: TQRLabel;
          QRLabel18: TQRLabel;
          QRDBText3: TQRDBText;
          QRLabel3: TQRLabel;
          QRShape1: TQRShape;
          QRLabel10: TQRLabel;
          QRLabel11: TQRLabel;
          QRLabel12: TQRLabel;
          QRLabel13: TQRLabel;
          QRLabel15: TQRLabel;
          QRLabel25: TQRLabel;
          QRLabel26: TQRLabel;
          QRShape2: TQRShape;
          QRLabel23: TQRLabel;
          QRDBText1: TQRDBText;
          QRLabel5: TQRLabel;
          QRSysData1: TQRSysData;
          QRShape4: TQRShape;
    QRLabel6: TQRLabel;
          procedure FormCreate(Sender: TObject);
          procedure QRBand1AfterPrint(Sender: TQRCustomBand;
               BandPrinted: Boolean);
          procedure QRSysData2Print(sender: TObject; var Value: string);
          procedure PageHeaderBand1AfterPrint(Sender: TQRCustomBand;
               BandPrinted: Boolean);
          procedure DetailBand1AfterPrint(Sender: TQRCustomBand;
               BandPrinted: Boolean);
          procedure QRBand1BeforePrint(Sender: TQRCustomBand;
               var PrintBand: Boolean);
    procedure QRDBT2Print(sender: TObject; var Value: String);
     private
          { Private declarations }
          nLineCnt: Integer;
          sTotPage: string;
     public
          { Public declarations }
     end;

var
     GE1107R1: TGE1107R1;

implementation

uses
     DBT3;

{$R *.DFM}

procedure TGE1107R1.FormCreate(Sender: TObject);
begin
     QuickRep1.Prepare;
     sTotPage := IntToStr(QuickRep1.Printer.PageCount);
end;

procedure TGE1107R1.QRBand1AfterPrint(Sender: TQRCustomBand;
     BandPrinted: Boolean);
begin
     QRExpr1.Reset;
end;

procedure TGE1107R1.QRSysData2Print(sender: TObject; var Value: string);
begin
     Value := Value + '/' + sTotPage;
end;

procedure TGE1107R1.PageHeaderBand1AfterPrint(Sender: TQRCustomBand;
     BandPrinted: Boolean);
begin
     nLineCnt := 0;
end;

procedure TGE1107R1.DetailBand1AfterPrint(Sender: TQRCustomBand;
     BandPrinted: Boolean);
begin
     Inc(nLineCnt);
end;

procedure TGE1107R1.QRBand1BeforePrint(Sender: TQRCustomBand;
     var PrintBand: Boolean);
var
     nHeight, i: Integer;
begin
     nHeight := 840 - (nLineCnt * DetailBand1.Height);
     QRBand1.Height := nHeight;
     nHeight := nHeight - 100;
     if (nHeight < 0) then
     begin
          QRBand1.Height := 100;
          Exit;
     end;

     for i := 0 to (ComponentCount - 1) do
          if (Components[i] is TQRLabel) and (TQRLabel(Components[i]).Tag >= 4) then
               TQRLabel(Components[i]).Top := TQRLabel(Components[i]).Tag + nHeight
          else
               if (Components[i] is TQRShape) and (TQRShape(Components[i]).Tag >= 4) then
               TQRShape(Components[i]).Top := TQRShape(Components[i]).Tag + nHeight
          else
               if (Components[i] is TQRDBText) and (TQRDBText(Components[i]).Tag >= 4) then
               TQRDBText(Components[i]).Top := TQRDBText(Components[i]).Tag + nHeight;
end;

procedure TGE1107R1.QRDBT2Print(sender: TObject; var Value: String);
begin
   if Value = 'ZZZZZ' then Value := '';
end;

end.

