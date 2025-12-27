unit GA9850PT;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, QuickRpt, QRCtrls, ExtCtrls;

type
  TGA9850P = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel15: TQRLabel;
    QRSysData1: TQRSysData;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel6: TQRLabel;
    QRSubDetail1: TQRSubDetail;
    lb_1: TQRLabel;
    lb_2: TQRLabel;
    lb_3: TQRLabel;
    lb_9: TQRLabel;
    lb_10: TQRLabel;
    lb_4: TQRLabel;
    lb_5: TQRLabel;
    lb_6: TQRLabel;
    lb_7: TQRLabel;
    lb_8: TQRLabel;
    QRBand2: TQRBand;
    QRSysData2: TQRSysData;
    QRLabel17: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel31: TQRLabel;
    QRLabel32: TQRLabel;
    QRLabel33: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabel35: TQRLabel;
    QRLabel36: TQRLabel;
    QRLabel37: TQRLabel;
    QRLabel38: TQRLabel;
    QRLabel39: TQRLabel;
    QRLabel40: TQRLabel;
    QRLabel41: TQRLabel;
    QRLabel42: TQRLabel;
    lb_11: TQRLabel;
    lb_12: TQRLabel;
    lb_13: TQRLabel;
    lb_14: TQRLabel;
    lb_16: TQRLabel;
    lb_17: TQRLabel;
    lb_15: TQRLabel;
    lb_18: TQRLabel;
    lb_19: TQRLabel;
    lb_20: TQRLabel;
    lb_21: TQRLabel;
    lb_22: TQRLabel;
    lb_23: TQRLabel;
    lb_24: TQRLabel;
    lb_25: TQRLabel;
    lb_26: TQRLabel;
    QRShape1: TQRShape;
    QRlblTo: TQRLabel;
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QuickRep1NeedData(Sender: TObject; var MoreData: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA9850P: TGA9850P;
   Rows, i : LongInt;
implementation

uses  GA9850T  ;
{$R *.dfm}

procedure TGA9850P.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
    QRlblTo.Caption := '조회년도:   ' +copy( Trim(DateToStr(GA9850S.DTP1.Date)) ,1,4)+'년'
                                      +copy( Trim(DateToStr(GA9850S.DTP1.Date)),6,2)+'월' ; //FormatDateTime('yyyymm', .DTP1.Date) ;


       Rows := GA9850S.adv_1.RowCount -1   ;

   i := 1;
end;

procedure TGA9850P.QuickRep1NeedData(Sender: TObject;
  var MoreData: Boolean);
begin

      lb_1.Caption  :=  GA9850S.adv_1.Cells[ 1 , i];
      lb_2.Caption  :=  GA9850S.adv_1.Cells[ 3 , i];
      lb_3.Caption  :=  GA9850S.adv_1.Cells[ 4 , i];
      lb_4.Caption  :=  GA9850S.adv_1.Cells[ 5 , i];
      lb_5.Caption  :=  GA9850S.adv_1.Cells[ 6 , i];
      lb_6.Caption  :=  GA9850S.adv_1.Cells[ 7 , i];
      lb_7.Caption  :=  GA9850S.adv_1.Cells[ 8 , i];
      lb_8.Caption  :=  GA9850S.adv_1.Cells[ 9 , i];
      lb_9.Caption  :=  GA9850S.adv_1.Cells[ 10, i];
      lb_10.Caption :=  GA9850S.adv_1.Cells[ 11 ,i];
      lb_11.Caption :=  GA9850S.adv_1.Cells[ 12, i];
      lb_12.Caption :=  GA9850S.adv_1.Cells[ 13, i];
      lb_13.Caption :=  GA9850S.adv_1.Cells[ 14, i];
      lb_14.Caption :=  GA9850S.adv_1.Cells[ 15, i];
      lb_15.Caption :=  GA9850S.adv_1.Cells[ 16, i];
      lb_16.Caption :=  GA9850S.adv_1.Cells[ 17, i];
      lb_17.Caption :=  GA9850S.adv_1.Cells[ 18, i];
      lb_18.Caption :=  GA9850S.adv_1.Cells[ 19, i];
      lb_19.Caption :=  GA9850S.adv_1.Cells[ 20, i];
      lb_20.Caption :=  GA9850S.adv_1.Cells[ 21, i];
      lb_21.Caption :=  GA9850S.adv_1.Cells[ 22, i];
      lb_22.Caption :=  GA9850S.adv_1.Cells[ 23, i];
      lb_23.Caption :=  GA9850S.adv_1.Cells[ 24, i];
      lb_24.Caption :=  GA9850S.adv_1.Cells[ 25, i];
      lb_25.Caption :=  GA9850S.adv_1.Cells[ 26, i];
      lb_26.Caption :=  GA9850S.adv_1.Cells[ 27,i];

   MoreData := (i < Rows);
   i := i + 1;
end;
end.
