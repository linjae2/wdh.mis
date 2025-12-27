unit GA9860PT;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, QRCtrls, jpeg, QuickRpt, ExtCtrls;

type
  TGA9860P = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    T_1: TQRLabel;
    QRShape2: TQRShape;
    QRLabel1: TQRLabel;
    QRSysData1: TQRSysData;
    QRShape1: TQRShape;
    QRLabel2: TQRLabel;
    QRShape3: TQRShape;
    QRLabel3: TQRLabel;
    QRShape4: TQRShape;
    QRLabel4: TQRLabel;
    QRShape5: TQRShape;
    QRLabel5: TQRLabel;
    QRShape6: TQRShape;
    QRLabel6: TQRLabel;
    QRShape7: TQRShape;
    QRLabel7: TQRLabel;
    QRShape8: TQRShape;
    QRLabel8: TQRLabel;
    QRShape9: TQRShape;
    QRShape10: TQRShape;
    QRLabel10: TQRLabel;
    QRShape11: TQRShape;
    QRLabel9: TQRLabel;
    QRBand2: TQRBand;
    QRShape17: TQRShape;
    QR_1: TQRLabel;
    QRShape18: TQRShape;
    QR_2: TQRLabel;
    QRShape19: TQRShape;
    QR_3: TQRLabel;
    QRShape20: TQRShape;
    QR_4: TQRLabel;
    QRShape21: TQRShape;
    QR_5: TQRLabel;
    QRShape22: TQRShape;
    QR_6: TQRLabel;
    QRShape23: TQRShape;
    QR_7: TQRLabel;
    QRShape24: TQRShape;
    QR_8: TQRLabel;
    QRShape25: TQRShape;
    QR_9: TQRLabel;
    QRShape26: TQRShape;
    QR_10: TQRLabel;
    QRShape27: TQRShape;
    QR_11: TQRLabel;
    QRBand3: TQRBand;
    QRSysData2: TQRSysData;
    QRLabel17: TQRLabel;
    QRLabel11: TQRLabel;
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QuickRep1NeedData(Sender: TObject; var MoreData: Boolean);
    procedure QRBand2BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA9860P: TGA9860P;
  Rows, i : LongInt;
implementation

uses GA9860T;

{$R *.dfm}

procedure TGA9860P.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  Rows := GA9860S.adv_1.RowCount   ;
   i := 1;
end;

procedure TGA9860P.QuickRep1NeedData(Sender: TObject;
  var MoreData: Boolean);
begin

      MoreData := (i < Rows);
      QRLabel2.Caption  := copy(GA9860S.adv_1.Cells[ 2 , 0],1,4)+'-'+copy(GA9860S.adv_1.Cells[ 2 , 0],5,2)+'-'+copy(GA9860S.adv_1.Cells[2 , 0],7,2);
      QRLabel3.Caption  := copy(GA9860S.adv_1.Cells[ 3 , 0],1,4)+'-'+copy(GA9860S.adv_1.Cells[ 3 , 0],5,2)+'-'+copy(GA9860S.adv_1.Cells[3 , 0],7,2);
      QRLabel4.Caption  := copy(GA9860S.adv_1.Cells[ 4 , 0],1,4)+'-'+copy(GA9860S.adv_1.Cells[ 4 , 0],5,2)+'-'+copy(GA9860S.adv_1.Cells[4 , 0],7,2);
      QRLabel5.Caption  := copy(GA9860S.adv_1.Cells[ 5 , 0],1,4)+'-'+copy(GA9860S.adv_1.Cells[ 5 , 0],5,2)+'-'+copy(GA9860S.adv_1.Cells[5 , 0],7,2);
      QRLabel6.Caption  := copy(GA9860S.adv_1.Cells[ 6 , 0],1,4)+'-'+copy(GA9860S.adv_1.Cells[ 6 , 0],5,2)+'-'+copy(GA9860S.adv_1.Cells[6 , 0],7,2);
      QRLabel7.Caption  := copy(GA9860S.adv_1.Cells[ 7 , 0],1,4)+'-'+copy(GA9860S.adv_1.Cells[ 7 , 0],5,2)+'-'+copy(GA9860S.adv_1.Cells[7 , 0],7,2);
      QRLabel8.Caption  := copy(GA9860S.adv_1.Cells[ 8 , 0],1,4)+'-'+copy(GA9860S.adv_1.Cells[ 8 , 0],5,2)+'-'+copy(GA9860S.adv_1.Cells[8 , 0],7,2);
      QRLabel9.Caption  := copy(GA9860S.adv_1.Cells[ 9 , 0],1,4)+'-'+copy(GA9860S.adv_1.Cells[ 9 , 0],5,2)+'-'+copy(GA9860S.adv_1.Cells[9 , 0],7,2);
      QRLabel10.Caption := copy(GA9860S.adv_1.Cells[ 10, 0],1,4)+'-'+copy(GA9860S.adv_1.Cells[ 10, 0],5,2)+'-'+copy(GA9860S.adv_1.Cells[10, 0],7,2);
      QRLabel11.Caption := copy(GA9860S.adv_1.Cells[ 11, 0],1,4)+'-'+copy(GA9860S.adv_1.Cells[ 11, 0],5,2)+'-'+copy(GA9860S.adv_1.Cells[11, 0],7,2);

      QR_1.Caption  :=  GA9860S.adv_1.Cells[ 0 , i] +  GA9860S.adv_1.Cells[ 1 , i] ;
      QR_2.Caption  :=  GA9860S.adv_1.Cells[ 2 , i];
      QR_3.Caption  :=  GA9860S.adv_1.Cells[ 3 , i];
      QR_4.Caption  :=  GA9860S.adv_1.Cells[ 4 , i];
      QR_5.Caption  :=  GA9860S.adv_1.Cells[ 5 , i];
      QR_6.Caption  :=  GA9860S.adv_1.Cells[ 6 , i];
      QR_7.Caption  :=  GA9860S.adv_1.Cells[ 7 , i];
      QR_8.Caption  :=  GA9860S.adv_1.Cells[ 8 , i];
      QR_9.Caption  :=  GA9860S.adv_1.Cells[ 9 , i];
      QR_10.Caption :=  GA9860S.adv_1.Cells[ 10 ,i];
      QR_11.Caption :=  GA9860S.adv_1.Cells[ 11, i];

   inc(i);

end;


procedure TGA9860P.QRBand2BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
//  if (i mod 10 = 1) and (i > 10) then
//    QuickRep1.NewPage;
end;

end.
