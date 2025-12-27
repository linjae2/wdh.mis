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
    QRLabel12: TQRLabel;
    QRLabel31: TQRLabel;
    QRLabel32: TQRLabel;
    QRLabel33: TQRLabel;
    QRLabel34: TQRLabel;
    procedure QRBand3BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
    nDate : TDate;
    Lqty ,tLqty, ttLqty,A1,A2,A3,A4 : Double;
  end;

var
  GE5604R0: TGE5604R0;

implementation

uses
   DBT0, GEFunc, GE5604T0;

{$R *.DFM}

procedure TGE5604R0.FormCreate(Sender: TObject);
begin
//   QRExpr13.Reset;
//   QRExpr14.Reset;
//   QRExpr15.Reset;
//   QRExpr16.Reset;
   A1 := 0;
   A2 := 0;
   A3 := 0;
   A4 := 0;
end;

procedure TGE5604R0.QRBand3BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
   QRLabel29.Caption := Copy(CDSet1.FieldByName('PUTIN_DTE').AsString,1,7);
   QRLabel31.Caption := FormatFloat('##,##0.##',A1);
   QRLabel32.Caption := FormatFloat('##,##0.##',A2);
   QRLabel33.Caption := FormatFloat('##,##0.##',A3);
   QRLabel34.Caption := FormatFloat('##,##0.##',A4);
end;

procedure TGE5604R0.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
   A1 := 0;
   A2 := 0;
   A3 := 0;
   A4 := 0;
end;

procedure TGE5604R0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := Cafree;
   GE5604R0 := nil;
end;

procedure TGE5604R0.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
     A1 := A1 + CDSet1.FieldByName('QTY').AsFloat;
     A2 := A2 + CDSet1.FieldByName('BACKQTY').AsFloat;
     A3 := A3 + CDSet1.FieldByName('UseQty').AsFloat;
     A4 := A4 + CDSet1.FieldByName('CLSQTY').AsFloat;
end;

end.
