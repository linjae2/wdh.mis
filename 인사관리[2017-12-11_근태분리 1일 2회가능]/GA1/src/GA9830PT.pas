unit GA9830PT;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, QRCtrls, QuickRpt, ExtCtrls;

type
  TGA9830P = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    T_1: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRSysData1: TQRSysData;
    QRShape8: TQRShape;
    QRBand2: TQRBand;
    QR_02: TQRLabel;
    QR_04: TQRLabel;
    QR_05: TQRLabel;
    QR_06: TQRLabel;
    QRLabel2: TQRLabel;
    QR_03: TQRLabel;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRShape4: TQRShape;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    QRShape9: TQRShape;
    QRShape10: TQRShape;
    QRShape11: TQRShape;
    QRShape12: TQRShape;
    QRShape13: TQRShape;
    QRShape14: TQRShape;
    QRShape15: TQRShape;
    QRShape16: TQRShape;
    QRShape7: TQRShape;
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QuickRep1NeedData(Sender: TObject; var MoreData: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA9830P: TGA9830P;
  Rows, i : LongInt;

implementation

uses GA9830T;

{$R *.dfm}

procedure TGA9830P.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
    T_1.Caption := '±â  °£ : ' + FormatDateTime('yyyy/mm/dd', GA9830S.DTP1.Date) +
                  ' ~ '        + FormatDateTime('yyyy/mm/dd', GA9830S.DTP2.Date);
   IF  GA9830S.adv_1.visible = true then
       Rows := GA9830S.adv_1.RowCount -1
   ELSE IF  GA9830S.adv_2.visible = true then
       Rows := GA9830S.adv_2.RowCount -1   ;

   i := 1;
end;

procedure TGA9830P.QuickRep1NeedData(Sender: TObject;
  var MoreData: Boolean);
begin
    if GA9830S.adv_1.Visible = true then
      begin
      QR_02.Caption := GA9830S.adv_1.Cells[ 1, i];
      QR_04.Caption := GA9830S.adv_1.Cells[ 2, i];
      QR_05.Caption := GA9830S.adv_1.Cells[ 3, i];
      QR_06.Caption := GA9830S.adv_1.Cells[ 4, i];
      QR_03.Caption := IntToStr(i) ;
      end
    else if GA9830S.adv_2.Visible = true then
      begin
      QR_02.Caption := GA9830S.adv_2.Cells[ 1, i];
      QR_04.Caption := GA9830S.adv_2.Cells[ 2, i];
      QR_05.Caption := GA9830S.adv_2.Cells[ 3, i];
      QR_06.Caption := GA9830S.adv_2.Cells[ 4, i];
      QR_03.Caption :=  IntToStr(i);
      end   ;


   MoreData := (i < Rows);
   i := i + 1;
end;

end.
