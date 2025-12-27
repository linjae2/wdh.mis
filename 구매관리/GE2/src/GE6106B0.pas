//--------------------------------------------------------------------------------//
//  Form Id     : GE6311R0
//  Description : 제제 출력관리 년 원료약품 내역서 출력
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 3, 4
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE6106B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Qrctrls,
  QuickRpt, ExtCtrls;

type
  TGE6106R0 = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    PageFooterBand1: TQRBand;
    QRLabel20: TQRLabel;
    DetailBand1: TQRBand;
    QRL_MtrCd: TQRLabel;
    QRL_MtrNm: TQRLabel;
    QRL_MtrSz: TQRLabel;
    QRL_MtrUnt: TQRLabel;
    QRBand1: TQRBand;
    QRLabel14: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel10: TQRLabel;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText10: TQRDBText;
    QRL_Sum: TQRLabel;
    QRShape3: TQRShape;
    QRLabel54: TQRLabel;
    QRShape7: TQRShape;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRLabel55: TQRLabel;
    QRShape4: TQRShape;
  private
    { Private declarations }
    cTot : array[0..2] of Currency;
  public
    { Public declarations }
  end;

var
  GE6106R0: TGE6106R0;

implementation

uses GE6106T0;// GE6311T0;

{$R *.DFM}

end.
