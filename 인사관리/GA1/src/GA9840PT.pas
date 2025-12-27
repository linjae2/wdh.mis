unit GA9840PT;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, UltraGrid, QRCtrls, QuickRpt, ExtCtrls;

type
  TGA9840P = class(TForm)
    QuickRep1: TQuickRep;
    QRBand2: TQRBand;
    lb_1: TQRLabel;
    lb_2: TQRLabel;
    lb_3: TQRLabel;
    lb_4: TQRLabel;
    lb_5: TQRLabel;
    lb_7: TQRLabel;
    lb_9: TQRLabel;
    lb_10: TQRLabel;
    lb_8: TQRLabel;
    lb_6: TQRLabel;
    lb_11: TQRLabel;
    QRBand1: TQRBand;
    QRShape9: TQRShape;
    QRShape7: TQRShape;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    QRSysData1: TQRSysData;
    QRLabel3: TQRLabel;
    QRLabel5: TQRLabel;
    QRShape2: TQRShape;
    QRLabel13: TQRLabel;
    QRShape3: TQRShape;
    QRLabel6: TQRLabel;
    QRShape4: TQRShape;
    QRLabel7: TQRLabel;
    QRShape5: TQRShape;
    QRLabel4: TQRLabel;
    QRLabel9: TQRLabel;
    QRShape8: TQRShape;
    QRLabel11: TQRLabel;
    QRShape10: TQRShape;
    QRLabel10: TQRLabel;
    T_2: TQRLabel;
    QRShape6: TQRShape;
    QRLabel2: TQRLabel;
    QRLabel8: TQRLabel;
    QRShape11: TQRShape;
    QRLabel12: TQRLabel;
    PageFooterBand1: TQRBand;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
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
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QuickRep1NeedData(Sender: TObject; var MoreData: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA9840P: TGA9840P;
   Rows, i : LongInt;
implementation

uses GA9840T, GA9830T;

{$R *.dfm}

procedure TGA9840P.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
    T_2.Caption := '조회년도:   '+copy(FormatDateTime('yyyy/mm/dd', GA9840S.DTP1.Date),1,4)+ '년도';
       Rows := GA9840S.adv_1.RowCount -1   ;

   i := 1;
end;

procedure TGA9840P.QuickRep1NeedData(Sender: TObject;
  var MoreData: Boolean);
begin

      lb_1.Caption  := IntToStr(i) ;
      lb_2.Caption  := GA9840S.adv_1.Cells[ 1, i];
      lb_3.Caption  := GA9840S.adv_1.Cells[ 2, i];
      lb_4.Caption  := GA9840S.adv_1.Cells[ 3, i];
      lb_5.Caption  := GA9840S.adv_1.Cells[ 4, i];
      lb_6.Caption  := GA9840S.adv_1.Cells[ 5, i];
      lb_7.Caption  := GA9840S.adv_1.Cells[ 6, i];
      lb_8.Caption  := GA9840S.adv_1.Cells[ 7, i];
      lb_9.Caption  := GA9840S.adv_1.Cells[ 8, i];
      lb_10.Caption := GA9840S.adv_1.Cells[ 9, i];
      lb_11.Caption := GA9840S.adv_1.Cells[ 10, i];

   MoreData := (i < Rows);
   i := i + 1;
end;

end.
