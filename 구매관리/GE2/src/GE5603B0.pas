//--------------------------------------------------------------------------------//
//  Form Id     : GE560RS0
//  Description : 사용부서 약제(출력)관리 사용부서 수입의약품 사용현황
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 3, 6
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE5603B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db,      
    ADODB;

type
  TGE5603R0 = class(TForm)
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
    SummaryBand1: TQRBand;
    QRLabel20: TQRLabel;
    DS_ImDrug: TDataSource;
    QRLabel5: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel19: TQRLabel;
    CDSet_ImDrug: TADOQuery;
    CDSet_ImDrugA_ASSET_CLS: TStringField;
    CDSet_ImDrugA_MTR_SUBCD: TStringField;
    CDSet_ImDrugA_MTR_CD: TStringField;
    CDSet_ImDrugB_MTR_NM_KOR: TStringField;
    CDSet_ImDrugB_SZ: TStringField;
    CDSet_ImDrugB_UNT: TStringField;
    CDSet_ImDrugA_TOUT_SUM_MONY: TFloatField;
    CDSet_ImDrugA_TOUT_SUM_QTY: TFloatField;
    CDSet_ImDrugB_MAKER_CD: TStringField;
    CDSet_ImDrugLuMakerNm: TStringField;
    QRShape1: TQRShape;
    QRLabel18: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel17: TQRLabel;
    DetailBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText5: TQRDBText;
    procedure QRLabel5Print(sender: TObject; var Value: String);
    procedure QRLabel13Print(sender: TObject; var Value: String);
    procedure QRLabel19Print(sender: TObject; var Value: String);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE5603R0: TGE5603R0;

implementation

uses DBT0,DBT1,DBT3, GE5603T0;

{$R *.DFM}

procedure TGE5603R0.QRLabel5Print(sender: TObject; var Value: String);
begin
  Value := GE5603S0.edtDept.Text;
end;

procedure TGE5603R0.QRLabel13Print(sender: TObject; var Value: String);
begin
  Value := DateToStr(GE5603S0.DTP_F.Date);
end;

procedure TGE5603R0.QRLabel19Print(sender: TObject; var Value: String);
begin
  Value := DateToStr(GE5603S0.DTP_T.Date);
end;

end.
