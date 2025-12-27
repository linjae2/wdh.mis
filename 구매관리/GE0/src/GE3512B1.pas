//--------------------------------------------------------------------------------//
//  Form Id     : GE3512R0
//  Description : 구매 출력관리 미 계약 명세 출력
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 3, 10
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE3512B1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db,     ADODB;

type
  TGE3512R1 = class(TForm)
    CDS_P: TADOQuery;
    QuickRep1: TQuickRep;
    DetailBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText9: TQRDBText;
    QRSysData1: TQRSysData;
    QRShape1: TQRShape;
    SummaryBand1: TQRBand;
    QRLabel20: TQRLabel;
    QRExpr1: TQRExpr;
    QRLabel12: TQRLabel;
    QRBand1: TQRBand;
    QRLabel6: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel13: TQRLabel;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    procedure QRLabel4Print(sender: TObject; var Value: String);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE3512R1: TGE3512R1;

implementation

uses GE3512T0, DBT2, DBT0;

{$R *.DFM}

procedure TGE3512R1.QRLabel4Print(sender: TObject; var Value: String);
begin
//  Value := GE3512S0.ComboBxAcct.Text;
end;

end.
