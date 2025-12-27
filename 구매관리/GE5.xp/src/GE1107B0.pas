unit GE1107B0;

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
   TGE1107R0 = class(TForm)
      QuickRep1: TQuickRep;
      DetailBand1: TQRBand;
      QRDBT1: TQRDBText;
      QRDBT3: TQRDBText;
      QRDBT4: TQRDBText;
      QRDBT5: TQRDBText;
      QRDBT6: TQRDBText;
      QRDBT7: TQRDBText;
      PageHeaderBand1: TQRBand;
      QRLabel32: TQRLabel;
      QRLabel33: TQRLabel;
      QRLabel43: TQRLabel;
      QRLabel44: TQRLabel;
      QRLabel45: TQRLabel;
      QRLabel46: TQRLabel;
      QRSysData6: TQRSysData;
      QRLabel48: TQRLabel;
      QRL2: TQRLabel;
      QRL1: TQRLabel;
      QRSysData7: TQRSysData;
      QRDBText1: TQRDBText;
      QRGroup1: TQRGroup;
      QRBand2: TQRBand;
      QRLabel4: TQRLabel;
      QRDBText5: TQRDBText;
      QRExpr1: TQRExpr;
      QRShape12: TQRShape;
      QRLabel7: TQRLabel;
      QRLabel17: TQRLabel;
      QRDBText3: TQRDBText;
      QRShape18: TQRShape;
      ColumnHeaderBand1: TQRBand;
      QRLabel10: TQRLabel;
      QRLabel11: TQRLabel;
      QRLabel12: TQRLabel;
      QRLabel13: TQRLabel;
      QRLabel15: TQRLabel;
      QRLabel25: TQRLabel;
      QRLabel26: TQRLabel;
      QRLabel2: TQRLabel;
      QRDBText2: TQRDBText;
      QRShape4: TQRShape;
      QRLabel3: TQRLabel;
      QRShape6: TQRShape;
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
      QRLabel49: TQRLabel;
      QRShape1: TQRShape;
    QRLabel9: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel16: TQRLabel;
    QRShape3: TQRShape;
    QRShape8: TQRShape;
    QRShape13: TQRShape;
    QRLabel5: TQRLabel;
    QRDBText4: TQRDBText;
    QRLabel6: TQRLabel;
      procedure PageHeaderBand1AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure FormCreate(Sender: TObject);
      procedure QRBand2AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure QRSysData7Print(sender: TObject; var Value: string);
      procedure DetailBand1AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure QRBand2BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure PageHeaderBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
    procedure QRDBText4Print(sender: TObject; var Value: String);
   private
      { Private declarations }
      nLineCnt: Integer;
      sTotPage: string;
      procedure EnableQuick(bTF: Boolean);
   public
      { Public declarations }
      fUList: TStringList;
   end;

var
   GE1107R0: TGE1107R0;

implementation

uses
   DBT3;

{$R *.DFM}

procedure TGE1107R0.FormCreate(Sender: TObject);
begin
   QuickRep1.Prepare;
   sTotPage := IntToStr(QuickRep1.Printer.PageCount);
end;

procedure TGE1107R0.EnableQuick(bTF: Boolean);
var
   i: Integer;
begin
   for i := 0 to (ComponentCount - 1) do
   begin
      if (Components[i] is TQRLabel) then
      begin
         if (TQRLabel(Components[i]).Tag = 1) then
            TQRLabel(Components[i]).Enabled := bTF;
         if (TQRLabel(Components[i]).Tag = 2) then
            TQRLabel(Components[i]).Enabled := not (bTF);
      end
      else
         if (Components[i] is TQRDBText) then
      begin
         if (TQRDBText(Components[i]).Tag = 1) then
            TQRDBText(Components[i]).Enabled := bTF;
         if (TQRDBText(Components[i]).Tag = 2) then
            TQRDBText(Components[i]).Enabled := not (bTF);
      end
      else
         if (Components[i] is TQRShape) and (TQRShape(Components[i]).Tag = 1) then
         TQRShape(Components[i]).Enabled := bTF;
   end;
end;

procedure TGE1107R0.PageHeaderBand1AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   nLineCnt := 0;
   PageHeaderBand1.Height := 70;
   EnableQuick(False);
end;

procedure TGE1107R0.QRBand2AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   PageHeaderBand1.Height := 150;
   EnableQuick(True);
   QRExpr1.Reset;
end;

procedure TGE1107R0.QRSysData7Print(sender: TObject; var Value: string);
begin
   Value := Value + '/' + sTotPage;
end;

procedure TGE1107R0.DetailBand1AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   Inc(nLineCnt);
end;

procedure TGE1107R0.QRBand2BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
var
   nHeight, i: Integer;
begin
{
   nHeight := 810 - (nLineCnt * DetailBand1.Height);
   QRBand2.Height := nHeight;
   nHeight := nHeight - 100;

   if (nHeight < 0) then
   begin
      QRBand2.Height := 100;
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
}         
end;

procedure TGE1107R0.PageHeaderBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
var
   i, j: Integer;
begin
   {
        J := 0;
        for i := 0 to ComponentCount - 1 do
        begin
             if Components[i].GetParentComponent <> TQRBand(PageHeaderBand1) then Continue;

             // 결재라인
             if (TQRPrintable(Components[i]).Tag < 7) then
             begin
                  if (TQRPrintable(Components[i]).Tag > fUList.Count) then
                       TQRPrintable(Components[i]).Enabled := False
                  else
                  begin
                       TQRPrintable(Components[i]).Enabled := True;
                       if (TQRPrintable(Components[i]).Tag > 0) and
                            (TQRPrintable(Components[i]).Tag < 7) then
                       begin
                            if Components[i].ClassName = 'TQRLabel' then
                            begin
                                 TQRLabel(Components[i]).Caption := fUList.Strings[fUList.Count - (TQRPrintable(Components[i]).Tag - 1) - 1];
                                 TQRLabel(Components[i]).Font.Size := 10;

                                 // 결재라인 위치 중간으로...
                                 if Length(TQRLabel(Components[i]).Caption) > 8 then
                                 begin
                                      if Length(TQRLabel(Components[i]).Caption) > 17 then TQRLabel(Components[i]).Font.Size := 9;
                                      TQRLabel(Components[i]).Top := 84;
                                      TQRLabel(Components[i]).Height := 27;
                                 end
                                 else
                                 begin
                                      TQRLabel(Components[i]).Top := 90;
                                      TQRLabel(Components[i]).Height := 13;
                                 end;
                            end;
                       end;
                  end;
             end;
        end;
       }
end;

procedure TGE1107R0.QRDBText4Print(sender: TObject; var Value: String);
begin
   if Value = 'ZZZZZ' then Value := '';
end;

end.

