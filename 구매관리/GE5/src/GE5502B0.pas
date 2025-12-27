//--------------------------------------------------------------------------------//
//  Form Id     : GE5502R0
//  Description : 재고 출력관리 사용부서 물품불출명세출력
//  Remark      :
//  DATE        :
//  AUTHOR      :
//--------------------------------------------------------------------------------//
unit GE5502B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Db,
      Qrctrls, QuickRpt, ExtCtrls ;

type
  TGE5502R0 = class(TForm)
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
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel16: TQRLabel;
    QRShape1: TQRShape;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRLabel6: TQRLabel;
    QRLabel15: TQRLabel;
    QRDBText10: TQRDBText;
    QRGroup1: TQRGroup;
    QRBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE5502R0: TGE5502R0;

implementation

uses
   DBT3;
   
{$R *.DFM}

end.
