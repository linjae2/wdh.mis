unit GA8601B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBClient, quickrpt, Qrctrls, ExtCtrls, ADODB;

type
  TGA8601R = class(TForm)
    QuickRep1: TQuickRep;
    TitleBand1: TQRBand;
    QRLabel2: TQRLabel;
    ColumnHeaderBand1: TQRBand;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRShape10: TQRShape;
    SummaryBand1: TQRBand;
    QRExpr4: TQRExpr;
    QRShape22: TQRShape;
    QRShape26: TQRShape;
    QRExpr3: TQRExpr;
    QRShape1: TQRShape;
    QRShape3: TQRShape;
    QRShape4: TQRShape;
    QRShape5: TQRShape;
    QRBandUpJob: TQRBand;
    QRBandUpField: TQRBand;
    QRGroupUpJob: TQRGroup;
    QRGroupUpField: TQRGroup;
    QRLabel1: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabelYr: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabelWorkAt: TQRLabel;
    QRLabel13: TQRLabel;
    DetailBand1: TQRBand;
    QRDBTextUpJob: TQRDBText;
    QRDBTextUpField: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRExpr1: TQRExpr;
    QRShape12: TQRShape;
    QRShape14: TQRShape;
    QRShape16: TQRShape;
    QRShape18: TQRShape;
    QRShapeUpJob: TQRShape;
    QRShapeUpField: TQRShape;
    QRShape29: TQRShape;
    QRLabel11: TQRLabel;
    CDSet1: TADOQuery;
    CDSet1LuJOBTYPE: TStringField;
    CDSet1LuFIELD: TStringField;
    CDSet1LuPOSRK: TStringField;
    CDSet1CalPASSCOUNT: TIntegerField;
    CDSet1YR: TStringField;
    CDSet1EXP_WORKAT: TBCDField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1FIELD_CD: TStringField;
    CDSet1RECTNO: TBCDField;
    CDSet1EXM_PASSNO: TBCDField;
    CDSet1EDIT_ID: TStringField;
    CDSet1EDIT_DTE: TStringField;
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
  GA8601R: TGA8601R;

implementation

uses GADMCOT;

{$R *.DFM}

procedure TGA8601R.FormCreate(Sender: TObject);
begin
  QRGroupUpJob.Height   := 0;
  QRGroupUpField.Height := 0;
  QRBandUpField.Height  := 0;
  QRBandUpJob.Height    := 0;
end;

procedure TGA8601R.DetailBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
   QRDBTextUpJob.Enabled    := False;
   QRDBTextUpField.Enabled  := False;
   QRShapeUpJob.Pen.Color   := clWhite;
   QRShapeUpField.Pen.Color := clWhite;
end;

procedure TGA8601R.QRBandUpFieldAfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  QRDBTextUpField.Enabled    := True;
  QRShapeUpField.Pen.Color := clBlack;
end;

procedure TGA8601R.QRBandUpJobAfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  QRDBTextUpJob.Enabled    := True;
  QRShapeUpJob.Pen.Color := clBlack;
end;

end.
