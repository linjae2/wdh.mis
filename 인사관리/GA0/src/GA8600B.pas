unit GA8600B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  QuickRpt, Qrctrls, ExtCtrls, Db, DBClient, ADODB;

type
  TGA8600R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRShape4: TQRShape;
    QRShape7: TQRShape;
    QRShape8: TQRShape;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel15: TQRLabel;
    QRSysData1: TQRSysData;
    QRSysData2: TQRSysData;
    ColumnHeaderBand1: TQRBand;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    DetailBand1: TQRBand;
    SummaryBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRExpr1: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRGroup1: TQRGroup;
    QRBand1: TQRBand;
    QRGroup2: TQRGroup;
    QRBand2: TQRBand;
    QRExpr5: TQRExpr;
    QRLabel14: TQRLabel;
    QRShape12: TQRShape;
    QRShape13: TQRShape;
    QRShape14: TQRShape;
    QRShape15: TQRShape;
    QRShape16: TQRShape;
    QRShape17: TQRShape;
    QRShape18: TQRShape;
    QRShape19: TQRShape;
    QRShape22: TQRShape;
    QRLineUpField: TQRShape;
    QRShape26: TQRShape;
    QRLineUpJob: TQRShape;
    QRShape25: TQRShape;
    QRShape27: TQRShape;
    QRShape28: TQRShape;
    QRShape29: TQRShape;
    QRShape20: TQRShape;
    QRShape10: TQRShape;
    QRShape11: TQRShape;
    QRShape21: TQRShape;
    QRShape24: TQRShape;
    QRShape30: TQRShape;
    QRShape31: TQRShape;
    QRShape34: TQRShape;
    QRShape33: TQRShape;
    QRLabelYR: TQRLabel;
    QRLabel1: TQRLabel;
    QRShape32: TQRShape;
    QRLabel12: TQRLabel;
    CDSet0: TADOQuery;
    CDSet0lupJob: TStringField;
    CDSet0lupPosr: TStringField;
    CDSet0lupField: TStringField;
    CDSet0AJOB: TStringField;
    CDSet0APOS: TStringField;
    CDSet0AFIELD: TStringField;
    CDSet0AREC: TBCDField;
    CDSet0CNTEXM: TIntegerField;
    procedure DetailBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure QRBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure QRBand2AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA8600R: TGA8600R;

implementation

uses
   GADMCOT, GA2710T;

{$R *.DFM}

procedure TGA8600R.DetailBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
   QRDBText1.Enabled := False;
   QRDBText2.Enabled := False;
   QRLineUpJob.Pen.Color   := clWhite;
   QRLineUpField.Pen.Color := clWhite;
end;

procedure TGA8600R.QRBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
   QRDBText1.Enabled     := True;
   QRLineUpJob.Pen.Color := clBlack;
end;

procedure TGA8600R.QRBand2AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
   QRDBText2.Enabled       := True;
   QRLineUpField.Pen.Color := clBlack;
end;

procedure TGA8600R.FormCreate(Sender: TObject);
begin
    QRGroup1.Height := 0;
    QRGroup2.Height := 0;
    QRBand2.Height  := 0;
    QRBand1.Height  := 0;
end;

end.
