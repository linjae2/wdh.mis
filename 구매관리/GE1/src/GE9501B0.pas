//--------------------------------------------------------------------------------//
//  Form Id     : GE9501R0
//  Description :  선납물품재고현황출력
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 3, 6
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE9501B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db,  Provider ;

type
  TGE9501R0 = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    DetailBand1: TQRBand;
    SummaryBand1: TQRBand;
    QRLabel20: TQRLabel;
    QRShape1: TQRShape;
    QRLabel10: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel16: TQRLabel;
    QRDBText2: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRLabel17: TQRLabel;
    QRLabel19: TQRLabel;
    QRDBText1: TQRDBText;
    QRShape2: TQRShape;
    QRDBText3: TQRDBText;
    QRLabel5: TQRLabel;
    procedure QRLabel17Print(sender: TObject; var Value: String);
    procedure QRLabel19Print(sender: TObject; var Value: String);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE9501R0: TGE9501R0;

implementation

uses DBT1, GE9501T0;

{$R *.DFM}

procedure TGE9501R0.QRLabel17Print(sender: TObject; var Value: String);
begin
  Value := GE9501S0.edtDept.Text + ' '+ GE9501S0.stxDept.Caption;
end;

procedure TGE9501R0.QRLabel19Print(sender: TObject; var Value: String);
begin
  Value := GE9501S0.cboAcct.Text + ' '+ GE9501S0.stxAcct.Caption;
end;

end.
