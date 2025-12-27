unit GE5604B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Db,
      QuickRpt, Qrctrls, ExtCtrls, ADODB;

type
  TGE5604R0 = class(TForm)
    CDSet1: TADOQuery;
    CDSet2: TADOQuery;
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel17: TQRLabel;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText1: TQRDBText;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRLabel21: TQRLabel;
    QRLabel28: TQRLabel;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    DetailBand1: TQRBand;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText3: TQRDBText;
    SummaryBand1: TQRBand;
    QRLabel20: TQRLabel;
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    QRLabel27: TQRLabel;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    QRExpr11: TQRExpr;
    QRExpr12: TQRExpr;
    QRBand3: TQRBand;
    QRLabel26: TQRLabel;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRLabel29: TQRLabel;
    QRGroup1: TQRGroup;
    QRLabel10: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRDBText14: TQRDBText;
    QRGroup2: TQRGroup;
    QRLabel30: TQRLabel;
    QRExpr13: TQRExpr;
    QRExpr14: TQRExpr;
    QRExpr15: TQRExpr;
    QRExpr16: TQRExpr;
    QRLabel31: TQRLabel;
    QRLabel12: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    procedure QRBand3BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRLabel28Print(sender: TObject; var Value: String);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
    nDate : TDate;
    Lqty ,tLqty, ttLqty : Double;
  end;

var
  GE5604R0: TGE5604R0;

implementation

uses
   DBT0, GEFunc, GE5604T0;

{$R *.DFM}

procedure TGE5604R0.FormCreate(Sender: TObject);
begin
   Lqty   := 0;
   tLqty  := 0;
   ttLqty := 0;
end;

procedure TGE5604R0.QRBand3BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
   QRLabel29.Caption := Copy(CDSet1.FieldByName('PUTIN_DTE').AsString,1,7);

   tLqty := tLqty + Lqty;
   Lqty := 0;
end;

procedure TGE5604R0.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin

   ttLqty := ttLqty + tLqty;
   tLqty := 0;
end;

procedure TGE5604R0.QRLabel28Print(sender: TObject; var Value: String);
begin
   Value := FloatToStr(ttLqty);
end;

procedure TGE5604R0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := Cafree;
   GE5604R0 := nil;
end;

end.
