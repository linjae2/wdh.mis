unit GE2403B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, StdCtrls, DBCtrls;

type
  TGE2403R0 = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    DetailBand1: TQRBand;
    QRSysData1: TQRSysData;
    QRSysData2: TQRSysData;
    QRLabel19: TQRLabel;
    QRSysData3: TQRSysData;
    QRSysData4: TQRSysData;
    QRDBT1: TQRDBText;
    QRDBT4: TQRDBText;
    QRDBT5: TQRDBText;
    QRDBT6: TQRDBText;
    QRDBT7: TQRDBText;
    QRDBT8: TQRDBText;
    QRDBT9: TQRDBText;
    QRDBT10: TQRDBText;
    QRBand1: TQRBand;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRSysData5: TQRSysData;
    QRLabel23: TQRLabel;
    PageFooterBand1: TQRBand;
    QRLabel24: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel17: TQRLabel;
    QRDBText2: TQRDBText;
    lblMTR_CD: TQRLabel;
    QRDBText1: TQRDBText;
    ChildBand1: TQRChildBand;
    QRLabel11: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel8: TQRLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure PageFooterBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure PageFooterBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure DetailBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
    bView : Boolean;   //   PageFooter 의 소계 찍을까???
    nNumber : Integer; //   장당 들어가는 자료수

  public
    { Public declarations }
  end;

var
  GE2403R0: TGE2403R0;

implementation

uses  GE2403T0;

{$R *.DFM}

procedure TGE2403R0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
  GE2403R0 := nil;
end;

procedure TGE2403R0.PageFooterBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
   nNumber := 0;
end;

procedure TGE2403R0.PageFooterBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
   QRLabel15.Enabled := bView;
   QRLabel17.Enabled := bView;
   QRLabel17.Caption := IntToStr(nNumber);

end;

procedure TGE2403R0.DetailBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
   Inc(nNumber);

end;

procedure TGE2403R0.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
   bView := (QuickRep1.RecordNumber <> QuickRep1.RecordCount);
   lblMTR_CD.Caption := GE2403S0.CDSet_ConXpire.FieldByName('B_ASSET_CLS').AsString + '-'
                      + GE2403S0.CDSet_ConXpire.FieldByName('B_MTR_CD').AsString + '-'
                      + GE2403S0.CDSet_ConXpire.FieldByName('B_MTR_SUBCD').AsString     ;

end;

procedure TGE2403R0.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
QRLabel23.Caption   := IntToStr(nNumber);
end;

end.
