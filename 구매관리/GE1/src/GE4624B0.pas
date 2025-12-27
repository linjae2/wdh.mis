//--------------------------------------------------------------------------------//
//  Form Id     : GE4624R0
//  Description : 신규 약품 사용현황 명세
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 3, 12
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE4624B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db,      
    ADODB;

type
  TGE4624R0 = class(TForm)
    DS_NewDrug: TDataSource;
    CDSet_NewDrug: TADOQuery;
    CDSet_NewDrugLuMakerNm: TStringField;
    CDSet_NewDrugB_ASSET_CLS: TStringField;
    CDSet_NewDrugB_MTR_CD: TStringField;
    CDSet_NewDrugB_MTR_SUBCD: TStringField;
    CDSet_NewDrugB_ACCT_CD: TStringField;
    CDSet_NewDrugB_MTR_NM_KOR: TStringField;
    CDSet_NewDrugB_MTR_NM_ENG2: TStringField;
    CDSet_NewDrugB_SZ: TStringField;
    CDSet_NewDrugB_UNT: TStringField;
    CDSet_NewDrugB_MAKER_CD: TStringField;
    CDSet_NewDrugSTCK_QTY: TFloatField;
    CDSet_NewDrugD_FST_PUTIN_DTE: TStringField;
    CDSet_NewDrugB_REQ_PERS_NO: TStringField;
    CDSet_NewDrugLST_PRC: TFloatField;
    CDSet_NewDrugD_LST_TOUT_DTE: TStringField;
    CDSet_NewDrugQTY: TFloatField;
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
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel20: TQRLabel;
    DetailBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText12: TQRDBText;
    QRGroup1: TQRGroup;
    QRBand1: TQRBand;
    procedure QRLabel19Print(sender: TObject; var Value: String);
    procedure QRLabel22Print(sender: TObject; var Value: String);
    procedure QRLabel6Print(sender: TObject; var Value: String);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4624R0: TGE4624R0;

implementation

uses DBT1, GE4624T0, DBT0;

{$R *.DFM}

procedure TGE4624R0.QRLabel19Print(sender: TObject; var Value: String);
begin
  Value := Copy(DateToStr(GE4624S0.DTP_F.Date),1,7);
end;

procedure TGE4624R0.QRLabel22Print(sender: TObject; var Value: String);
begin
 Value := Copy(DateToStr(GE4624S0.DTP_T.Date),1,7);
end;

procedure TGE4624R0.QRLabel6Print(sender: TObject; var Value: String);
begin
 Value := GE4624S0.stx_MgtDeptNm.Caption;
end;

end.
