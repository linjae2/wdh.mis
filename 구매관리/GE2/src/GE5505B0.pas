//--------------------------------------------------------------------------------//
//  Form Id     : GE5505R0
//  Description :  재고 결산관리 사용부서 재고 누락 현황
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        :
//  AUTHOR      :
//--------------------------------------------------------------------------------//
unit GE5505B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Db,
      Qrctrls, QuickRpt, ExtCtrls,  
    ADODB;

type
  TGE5505R0 = class(TForm)
    CDSet1: TADOQuery;
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel6: TQRLabel;
    DetailBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    SummaryBand1: TQRBand;
    QRLabel20: TQRLabel;
    CDSet1A_ASSET_CLS: TStringField;
    CDSet1A_MTR_CD: TStringField;
    CDSet1A_MTR_SUBCD: TStringField;
    CDSet1A_B_M_STCK_QTY: TBCDField;
    CDSet1B_MTR_NM_KOR: TStringField;
    CDSet1B_SZ: TStringField;
    CDSet1B_UN: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE5505R0: TGE5505R0;

implementation

uses
   DBT0;

{$R *.DFM}

end.
