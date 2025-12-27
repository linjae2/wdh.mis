//--------------------------------------------------------------------------------//
//  Form Id     : GE6311R0
//  Description : 제제 출력관리 년 원료약품 내역서 출력
//  Remark      : 특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 2000, 1, 4
//  AUTHOR      : 김태훈
//--------------------------------------------------------------------------------//
unit GE6311B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Qrctrls,
  QuickRpt, ExtCtrls, Db,      
    ADODB;

type
  TGE6311R0 = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    QRLabel3: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    QRDBText1: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    PageFooterBand1: TQRBand;
    DetailBand1: TQRBand;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRBand1: TQRBand;
    QRLabel14: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel10: TQRLabel;
    QRGroup1: TQRGroup;
    QRBand2: TQRBand;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    QRLabel6: TQRLabel;
    QRGroup2: TQRGroup;
    QRBand3: TQRBand;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRLabel5: TQRLabel;
//    procedure QRSubDetail1BeforePrint(Sender: TQRCustomBand;
//      var PrintBand: Boolean);
//    procedure FormCreate(Sender: TObject);
//    procedure QRLabel6Print(sender: TObject; var Value: String);
//    procedure GroupFooterBand1AfterPrint(Sender: TQRCustomBand;
//      BandPrinted: Boolean);
  private
    { Private declarations }
    cTot : array[0..2] of Currency;
  public
    { Public declarations }                       
  end;

var
  GE6311R0: TGE6311R0;

implementation

uses
   GE6311T0, DBT0;

{$R *.DFM}
{
procedure TGE6311R0.FormCreate(Sender: TObject);
var
   i : Integer;
begin
   for i := 0 to 2 do cTot[i] := 0;
end;

procedure TGE6311R0.QRSubDetail1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
   with GE6311S0.CDSet2 do begin
      cTot[0] := cTot[0] + FieldByName('InQty').AsCurrency;
      cTot[1] := cTot[1] + FieldByName('Quan').AsCurrency;
      cTot[2] := cTot[2] + FieldByName('OutQty').AsCurrency;
//      cTot[3] := cTot[3] + FieldByName('InQty').AsCurrency;
//      cTot[4] := cTot[4] + FieldByName('Quan').AsCurrency;
//      cTot[5] := cTot[5] + FieldByName('OutQty').AsCurrency;
   end;
end;

procedure TGE6311R0.QRLabel6Print(sender: TObject; var Value: String);
var
   i : Integer;
begin
   i := TQRLabel(Sender).Tag;
   Value   := CurrToStr(cTot[i]);
   cTot[i] := 0;
end;

procedure TGE6311R0.GroupFooterBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
   with QuickRep1 do
      if (RecordCount <> RecordNumber) then NewPage;
end;
 }
end.
