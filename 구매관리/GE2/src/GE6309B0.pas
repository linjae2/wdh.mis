//--------------------------------------------------------------------------------//
//  Form Id     :  GE6309R0
//  Description : 제제 출력관리 일자별 생산 내역 출력
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 2, 28
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE6309B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Qrctrls,
  QuickRpt, ExtCtrls, Db,      
    ADODB;

type
  TGE6309R0 = class(TForm)
    CDS_6309: TADOQuery;
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    QRLabel4: TQRLabel;
    QRLabel12: TQRLabel;
    QRDBText10: TQRDBText;
    DetailBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRShape1: TQRShape;
    PageFooterBand1: TQRBand;
    QRLabel20: TQRLabel;
    QRGroup1: TQRGroup;
    QRBand1: TQRBand;
    QRLabel13: TQRLabel;
    QRExpr1: TQRExpr;
    QRBand2: TQRBand;
    QRLabel14: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel3: TQRLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE6309R0: TGE6309R0;

implementation

uses DBT3, DBT0;

{$R *.DFM}

procedure TGE6309R0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := Cafree;
end;

end.
