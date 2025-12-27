unit GE3508B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Qrctrls,
  quickrpt, ExtCtrls, Db,   ADODB ;

type
  TGE3508R0 = class(TForm)
    CDSet1: TADOQuery;
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    QRLabel14: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel13: TQRLabel;
    DetailBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    SummaryBand1: TQRBand;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRLabel9: TQRLabel;
    QRLabel11: TQRLabel;
    PageFooterBand1: TQRBand;
    QRExpr3: TQRExpr;
    QRLabel12: TQRLabel;
    CDSet1BACC: TStringField;
    CDSet1APRCNUM: TStringField;
    CDSet1AEXPNM: TStringField;
    CDSet1AMTRCNT: TIntegerField;
    CDSet1AWAYCD: TStringField;
    CDSet1ADTE: TStringField;
    CDSet1AEDTE: TStringField;
    CDSet1AMONY: TBCDField;
    CDSet1AVEN: TStringField;
    CDSet1DMONY: TBCDField;
    CDSet1AVENNM: TStringField;
    CDSet1CNSLT_DTE: TStringField;
    CDSet1CNSLT_MONY: TBCDField;
    CDSet1CONT_MONY: TBCDField;
    procedure DetailBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure PageFooterBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure QRDBText5Print(sender: TObject; var Value: String);
    procedure QRDBText4Print(sender: TObject; var Value: String);
    procedure SummaryBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
  private
    { Private declarations }
    bData : Boolean;
  public
    { Public declarations }
  end;

var
  GE3508R0: TGE3508R0;

implementation

uses DBT1, DBT2, DBT0;

{$R *.DFM}

procedure TGE3508R0.DetailBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
   bData := (QuickRep1.RecordCount <> QuickRep1.RecordNumber);
end;

procedure TGE3508R0.PageFooterBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
   QRLabel12.Enabled := bData;
   QRExpr3.Enabled   := bData;
end;

procedure TGE3508R0.FormCreate(Sender: TObject);
begin
   with DM2 do begin
      CDSet01.Open;
      CDS_Vend.Open;
   end;
end;

procedure TGE3508R0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   with DM2 do begin
      CDSet01.Close;
      CDS_Vend.Close;
   end;
end;

procedure TGE3508R0.QRDBText5Print(sender: TObject; var Value: String);
begin
   case StrToInt(Value) of
      1 : Value := 'Ç°¸ñº°´Ü°¡ÀÔÂû';
      2 : Value := '´Ü°¡ÃÑ¾×ÀÔÂû';
      3 : Value := 'ºñÀ²ÀÔÂû';
      4 : Value := 'ÃÑ¾×ÀÔÂû';
      5 : Value := '¼öÀÇ°è¾à';
   end;
end;

procedure TGE3508R0.QRDBText4Print(sender: TObject; var Value: String);
begin
   Value := IntToStr(StrToInt(Value) - 1);
end;

procedure TGE3508R0.SummaryBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
// 2008-11-10 (-)
//    PageFooterBand1.Enabled := False;
end;

end.
