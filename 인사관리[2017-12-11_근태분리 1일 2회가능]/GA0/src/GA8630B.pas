unit GA8630B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  QuickRpt, Qrctrls, ExtCtrls, Db, DBClient, ADODB;

type
  TGA8630R = class(TForm)
    QuickRep1: TQuickRep;
    TitleBand1: TQRBand;
    QRLabelYR: TQRLabel;
    QRLabel2: TQRLabel;
    ColumnHeaderBand1: TQRBand;
    QRLabel3: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRShape10: TQRShape;
    DetailBand1: TQRBand;
    QRDBTextUpJob: TQRDBText;
    QRDBTextUpField: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRExpr1: TQRExpr;
    QRDBText6: TQRDBText;
    QRExpr2: TQRExpr;
    QRShape9: TQRShape;
    QRShape11: TQRShape;
    QRShape12: TQRShape;
    QRShape13: TQRShape;
    QRShape14: TQRShape;
    QRShape15: TQRShape;
    QRShape16: TQRShape;
    QRShape17: TQRShape;
    QRShape18: TQRShape;
    QRShapeUpJob: TQRShape;
    QRShapeUpField: TQRShape;
    QRShape29: TQRShape;
    SummaryBand1: TQRBand;
    QRLabel11: TQRLabel;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRShape19: TQRShape;
    QRShape20: TQRShape;
    QRShape21: TQRShape;
    QRShape22: TQRShape;
    QRShape23: TQRShape;
    QRShape24: TQRShape;
    QRShape25: TQRShape;
    QRShape26: TQRShape;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRShape4: TQRShape;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    QRShape7: TQRShape;
    QRShape8: TQRShape;
    QRGroupUpJob: TQRGroup;
    QRBandUpJob: TQRBand;
    QRGroupUpField: TQRGroup;
    QRBandUpField: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRShape27: TQRShape;
    PageFooterBand1: TQRBand;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRShape28: TQRShape;
    QRShape30: TQRShape;
    CDSet2: TADOQuery;
    CDSet2lupJob: TStringField;
    CDSet2lupPosr: TStringField;
    CDSet2lupField: TStringField;
    CDSet2AJOB: TStringField;
    CDSet2AFIELD: TStringField;
    CDSet2APOS: TStringField;
    CDSet2AREC: TFloatField;
    CDSet2CNTEXM: TIntegerField;
    CDSet2SUMYES: TIntegerField;
    procedure FormCreate(Sender: TObject);
    procedure DetailBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure QRBandUpFieldAfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure QRBandUpJobAfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA8630R: TGA8630R;

implementation

uses GADMCOT, GA2710T;

{$R *.DFM}

procedure TGA8630R.FormCreate(Sender: TObject);
begin
  QRGroupUpJob.Height   := 0;
  QRGroupUpField.Height := 0;
  QRBandUpField.Height  := 0;
  QRBandUpJob.Height    := 0;
end;

procedure TGA8630R.DetailBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
   QRDBTextUpJob.Enabled    := False;
   QRDBTextUpField.Enabled  := False;
   QRShapeUpJob.Pen.Color   := clWhite;
   QRShapeUpField.Pen.Color := clWhite;
end;

procedure TGA8630R.QRBandUpFieldAfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
   QRDBTextUpField.Enabled  := True;
   QRShapeUpField.Pen.Color := clBlack;
end;

procedure TGA8630R.QRBandUpJobAfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
   QRDBTextUpJob.Enabled    := True;
   QRShapeUpJob.Pen.Color   := clBlack;
end;

end.
