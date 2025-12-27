unit GC8700T1;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   myDialogs,
   ExtCtrls,
   quickrpt,
   Qrctrls,
   Db,
   DBClient;

type
   TGC8700S1 = class(TForm)
      QuickRep1: TQuickRep;
      PageHeaderBand1: TQRBand;
      PHeader: TQRLabel;
      QRBand1: TQRBand;
      qrl_total: TQRLabel;
      QRl_DrSum: TQRLabel;
      QRl_CrSum: TQRLabel;
      ChildBand3: TQRChildBand;
      QRShape41: TQRShape;
      QRLabel24: TQRLabel;
      QRShape5: TQRShape;
      QRLgejng: TQRLabel;
      QRShape9: TQRShape;
      QRShape2: TQRShape;
      QRLabel1: TQRLabel;
      QRShape3: TQRShape;
      QRLabel3: TQRLabel;
      QRLabel5: TQRLabel;
      QRLabel7: TQRLabel;
      DBand1: TQRBand;
      QRDBText2: TQRDBText;
      QRDBText1: TQRDBText;
      QRDBText6: TQRDBText;
      QRDBText7: TQRDBText;
      QRDBText8: TQRDBText;
      QRDBText10: TQRDBText;
      QRShape1: TQRShape;
      QRLabel4: TQRLabel;
      QRDBText3: TQRDBText;
      QRShape17: TQRShape;
      QRLabel9: TQRLabel;
      QRDBText4: TQRDBText;
      QRBand2: TQRBand;
      QRl_SheetNo: TQRLabel;
      QRChildBand1: TQRChildBand;
      QRLabel10: TQRLabel;
      PAGE: TQRLabel;
      QRShape4: TQRShape;
      QRShape6: TQRShape;
      QRShape7: TQRShape;
      QRShape8: TQRShape;
      QRShape10: TQRShape;
      QRShape12: TQRShape;
      QRShape13: TQRShape;
      QRShape14: TQRShape;
      QRShape15: TQRShape;
      QRShape16: TQRShape;
    QRDBText5: TQRDBText;
      procedure ChildBand2BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRDBText3Print(sender: TObject; var Value: string);
      procedure QRDBText4Print(sender: TObject; var Value: string);
      procedure QRExpr3Print(sender: TObject; var Value: string);
      procedure QRExpr2Print(sender: TObject; var Value: string);
      procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
         var PrintReport: Boolean);
      procedure QRChildBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRDBText2Print(sender: TObject; var Value: string);
   private
      D_Mony, C_Mony: Currency;
   public
      fLIST, fAList: TStringList;
   end;

var
   GC8700S1: TGC8700S1;

implementation

uses GCCMNDMT,
   GC8700T,
   GCCommon;

{$R *.DFM}

// 소계를 0롤 한다.

procedure TGC8700S1.QuickRep1BeforePrint(Sender: TCustomQuickRep;
   var PrintReport: Boolean);
begin
   //  ChildBand1.Height := 0;
   D_Mony := 0;
   C_Mony := 0;
end;

// 페이지출력

procedure TGC8700S1.ChildBand2BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   //   PAGE.Caption := '- ' + IntToStr(QuickRep1.PageNumber) + ' -';
end;

// 차변금액계산

procedure TGC8700S1.QRDBText3Print(sender: TObject; var Value: string);
begin
   //  D_Mony  := D_Mony  + StrToCurr(GetNumber(Value));
end;

// 대변금액계산

procedure TGC8700S1.QRDBText4Print(sender: TObject; var Value: string);
begin
   //  C_Mony  := C_Mony  + StrToCurr(GetNumber(Value));
end;

// 차변소계금액

procedure TGC8700S1.QRExpr3Print(sender: TObject; var Value: string);
begin
   //  Value   := Format('%m', [D_Mony]);
   //  D_Mony := 0;
end;

// 대변소계금액

procedure TGC8700S1.QRExpr2Print(sender: TObject; var Value: string);
begin
   //  Value   := Format('%m', [C_Mony]);
   //  C_Mony := 0;
end;

procedure TGC8700S1.QRChildBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   PAGE.Caption := '- ' + IntToStr(QuickRep1.PageNumber) + ' -';
end;

procedure TGC8700S1.QRDBText2Print(sender: TObject; var Value: string);
begin
   //   Value := WrapText(Value, #13#10, ['.', ' ', #9, '-'], 8);
   Value := WrapString(Value, 25);
end;

end.

