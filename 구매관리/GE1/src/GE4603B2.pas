//--------------------------------------------------------------------------------//
//  Form Id     : GE4407R0
//  Description :
//  Remark      : 입고금액별 입고현황
//  Table       : GEMDPIDT, GEMDPICT, GEMTCDIT, GEMANCOT
//
//  DATE        : 1999.07.19
//  AUTHOR      : 박 선 미
//  수정이력    : 수정일자 :
//                수 정 자 :
//                수정내역 :
//--------------------------------------------------------------------------------//

unit GE4603B2;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db,      
  ADODB;

type
  TGE4603R2 = class(TForm)
    CDS: TADOQuery;
    CDSACCT_CD: TStringField;
    CDSASSET_CLS: TStringField;
    CDSMTR_CD: TStringField;
    CDSMTR_SUBCD: TStringField;
    CDSMTR_NM_KOR: TStringField;
    CDSMTR_NM_ENG: TStringField;
    CDSSZ: TStringField;
    CDSUNT: TStringField;
    CDSDTE: TStringField;
    CDSVENDOR_CD: TStringField;
    CDSVENDOR_NM: TStringField;
    CDSMAKER_CD: TStringField;
    CDSMAKER_NM: TStringField;
    CDSAVERAGE_PRICE: TFloatField;
    CDSQTY: TFloatField;
    CDSMONY: TFloatField;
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
    QRLabel11: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel24: TQRLabel;
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRSysData5: TQRSysData;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText11: TQRDBText;
    QRGroup1: TQRGroup;
    QRBand3: TQRBand;
    QRLabel18: TQRLabel;
    QRDBText13: TQRDBText;
    QRExpr1: TQRExpr;
    QRBand4: TQRBand;
    QRLabel29: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel31: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel10: TQRLabel;
    QRDBText12: TQRDBText;
    procedure QRDBText9Print(sender: TObject; var Value: String);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4603R2: TGE4603R2;

implementation

{$R *.DFM}


procedure TGE4603R2.QRDBText9Print(sender: TObject; var Value: String);
begin
//  IF VALUE = '01' THEN VALUE := '';
end;

end.
