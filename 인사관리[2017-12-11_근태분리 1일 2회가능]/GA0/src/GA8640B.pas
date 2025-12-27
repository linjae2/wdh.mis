unit GA8640B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  QuickRpt, Qrctrls, ExtCtrls, Db;

type
  TGA8640R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRSysData1: TQRSysData;
    QRSysData2: TQRSysData;
    QRLabel5: TQRLabel;
    TitleBand1: TQRBand;
    QRLabel4: TQRLabel;
    QRDBText12: TQRDBText;
    ColumnHeaderBand1: TQRBand;
    QRShape33: TQRShape;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel18: TQRLabel;
    QRDBText14: TQRDBText;
    QRDBText15: TQRDBText;
    QRDBText16: TQRDBText;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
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
    QRShape28: TQRShape;
    QRShape29: TQRShape;
    QRShape30: TQRShape;
    QRShape31: TQRShape;
    QRShape32: TQRShape;
    DetailBand1: TQRBand;
    QRShapeSajung: TQRShape;
    QRDBText1: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBTextSajung: TQRDBText;
    QRDBTextRkng: TQRDBText;
    QRDBText13: TQRDBText;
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
    QRShape13: TQRShape;
    QRShape14: TQRShape;
    QRShape15: TQRShape;
    QRDBText10: TQRDBText;
    PageFooterBand1: TQRBand;
    QRLabel3: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRShape12: TQRShape;
    QRSysData3: TQRSysData;
    QRLabel12: TQRLabel;
    QRDBText2: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText17: TQRDBText;
    QRLabel15: TQRLabel;
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA8640R: TGA8640R;

implementation

uses
    GA2400T
    ;
    
{$R *.DFM}

procedure TGA8640R.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  //석차가 9999이면 화면에 보이지 않도록 흰색으로 쓴다.
  if GA2400S.CDSet1.FieldByName('INTV_TEST_Rkng').Value = 9999 then
      QRDBTextRkng.Font.Color := clWhite
    else
      QRDBTextRkng.Font.Color := clBlack;

  //합격자일 때, 바탕색이 연한 회색이 되도록 한다.
  if GA2400S.CDSet1.FieldByName('INTV_TEST_PASS').Value = '합격' then
  begin
    QRDBTextSajung.Color       := $00E5E5E5;
//    QRDBTextRkng.Color         := $00E5E5E5;
    QRShapeSajung.Brush.Color  := $00E5E5E5;
//    QRShapeRkng.Brush.Color    := $00E5E5E5;
  end
  else
  begin
    QRDBTextSajung.Color       := clWhite;
//    QRDBTextRkng.Color         := clWhite;
    QRShapeSajung.Brush.Color  := clWhite;
//    QRShapeRkng.Brush.Color    := clWhite;
  end;
end;

end.
