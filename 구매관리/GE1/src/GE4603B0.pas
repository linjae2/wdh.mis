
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

unit GE4603B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db,      
  ADODB;

type
  TGE4603R0 = class(TForm)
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
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel31: TQRLabel;
    QRLabel18: TQRLabel;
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
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    procedure QRDBText9Print(sender: TObject; var Value: String);
    procedure QRBand2AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure QRBand2BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
    Order: integer;
  public
    { Public declarations }
  end;

var
  GE4603R0: TGE4603R0;

implementation

{$R *.DFM}

procedure TGE4603R0.QRDBText9Print(sender: TObject; var Value: String);
begin
  IF VALUE = '01' THEN VALUE := '';
end;

procedure TGE4603R0.QRBand2AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  if Order >= StrToInt(QRLabel22.Caption) then QRBand2.Enabled := False;
end;

procedure TGE4603R0.FormCreate(Sender: TObject);
begin
  Order := 0;
end;

procedure TGE4603R0.QRBand2BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  inc(Order);
end;

end.
