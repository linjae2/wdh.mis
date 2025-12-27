unit GA8610B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  QuickRpt, Qrctrls, ExtCtrls, Db, DBClient, ADODB;

type
  TGA8610R = class(TForm)
    QuickRep1: TQuickRep;
    TitleBand1: TQRBand;
    ColumnHeaderBand1: TQRBand;
    DetailBand1: TQRBand;
    SummaryBand1: TQRBand;
    QRLabelYR: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRDBTextUpJob: TQRDBText;
    QRDBTextUpField: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRExpr1: TQRExpr;
    QRDBText6: TQRDBText;
    QRLabel11: TQRLabel;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRExpr2: TQRExpr;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRShape4: TQRShape;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    QRShape7: TQRShape;
    QRShape8: TQRShape;
    QRShape9: TQRShape;
    QRShape10: TQRShape;
    QRShape11: TQRShape;
    QRShape12: TQRShape;
    QRShape13: TQRShape;
    QRShape14: TQRShape;
    QRShape15: TQRShape;
    QRShape16: TQRShape;
    QRShape17: TQRShape;
    QRShape18: TQRShape;
    QRShape19: TQRShape;
    QRShape20: TQRShape;
    QRShape21: TQRShape;
    QRShape22: TQRShape;
    QRShape23: TQRShape;
    QRShape24: TQRShape;
    QRShape25: TQRShape;
    QRShape26: TQRShape;
    QRShapeUpJob: TQRShape;
    QRShapeUpField: TQRShape;
    QRShape29: TQRShape;
    QRGroupUpJob: TQRGroup;
    QRBandUpJob: TQRBand;
    QRGroupUpField: TQRGroup;
    QRBandUpField: TQRBand;
    QRDBText1: TQRDBText;
    QRExpr3: TQRExpr;
    QRLabel1: TQRLabel;
    CDSet1: TADOQuery;
    CDSet1lupJob: TStringField;
    CDSet1lupPosr: TStringField;
    CDSet1lupField: TStringField;
    CDSet1NoRatio: TFloatField;
    CDSet1AJOB: TStringField;
    CDSet1AFIELD: TStringField;
    CDSet1APOS: TStringField;
    CDSet1AREC: TFloatField;
    CDSet1CNTEXM: TIntegerField;
    CDSet1SUMNO: TIntegerField;
    procedure FormCreate(Sender: TObject);
    procedure DetailBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure QRBandUpFieldAfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure QRBandUpJobAfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure CDSet1CalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA8610R: TGA8610R;

implementation

uses GA2710T, GADMCOT;

{$R *.DFM}

procedure TGA8610R.FormCreate(Sender: TObject);
begin
  QRGroupUpJob.Height   := 0;
  QRGroupUpField.Height := 0;
  QRBandUpField.Height  := 0;
  QRBandUpJob.Height    := 0;
end;

procedure TGA8610R.DetailBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
   QRDBTextUpJob.Enabled    := False;
   QRDBTextUpField.Enabled  := False;
   QRShapeUpJob.Pen.Color   := clWhite;
   QRShapeUpField.Pen.Color := clWhite;
end;

procedure TGA8610R.QRBandUpFieldAfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  QRDBTextUpField.Enabled    := True;
  QRShapeUpField.Pen.Color := clBlack;
end;

procedure TGA8610R.QRBandUpJobAfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  QRDBTextUpJob.Enabled    := True;
  QRShapeUpJob.Pen.Color := clBlack;
end;

procedure TGA8610R.CDSet1CalcFields(DataSet: TDataSet);
begin
  CDSet1.FieldByName('NoRatio').Value :=
    CDSet1.FieldByName('SUMNO').AsFloat / CDSet1.FieldByName('CNTEXM').Value * 100;
end;

end.

