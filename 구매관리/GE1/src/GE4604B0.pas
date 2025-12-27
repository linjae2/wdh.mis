//--------------------------------------------------------------------------------//
//  Form Id     : GE4604R0
//  Description : 재고 결산관리 제조회사별 물품입고현황 출력
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 3, 8
//  AUTHOR      : 강 윤 덕
//  수정이력    : 수정일자 : 1999, 7, 20
//                수 정 자 : 박 선 미
//                수정내역 :
//--------------------------------------------------------------------------------//
unit GE4604B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db,      
    ADODB;

type
  TGE4604R0 = class(TForm)
    DS_MAKER: TDataSource;
    CDSET_MAKER: TADOQuery;
    CDSET_MAKERASSET_CLS: TStringField;
    CDSET_MAKERMTR_CD: TStringField;
    CDSET_MAKERMTR_SUBCD: TStringField;
    CDSET_MAKERMTR_NM_KOR: TStringField;
    CDSET_MAKERMTR_NM_ENG2: TStringField;
    CDSET_MAKERSZ: TStringField;
    CDSET_MAKERUNT: TStringField;
    CDSET_MAKERPUTIN_DTE: TStringField;
    CDSET_MAKERVENDOR_CD: TStringField;
    CDSET_MAKERQTY: TFloatField;
    CDSET_MAKERPRC: TFloatField;
    CDSET_MAKERPUTIN_MONY: TFloatField;
    CDSET_MAKERMAKER_CD: TStringField;
    CDSET_MAKERACCT_CD: TStringField;
    CDSET_MAKERMAKER_NM: TStringField;
    CDSET_MAKERNAT_YN: TStringField;
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel23: TQRLabel;
    QRSysData1: TQRSysData;
    QRSysData4: TQRSysData;
    QRLabel25: TQRLabel;
    QRBand1: TQRBand;
    QRExpr1: TQRExpr;
    QRGroup1: TQRGroup;
    QRBand2: TQRBand;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText10: TQRDBText;
    QRSysData2: TQRSysData;
    procedure QRLabel5Print(sender: TObject; var Value: String);
    procedure QRLabel12Print(sender: TObject; var Value: String);
    procedure QRLabel15Print(sender: TObject; var Value: String);
    procedure QRLabel20Print(sender: TObject; var Value: String);
    procedure QRLabel23Print(sender: TObject; var Value: String);
    procedure CDSet_MakerMasterCalcFields(DataSet: TDataSet);
    procedure QRBand2BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4604R0: TGE4604R0;

implementation

uses DBT9, GE4604T0, DBT0;


{$R *.DFM}

procedure TGE4604R0.QRLabel5Print(sender: TObject; var Value: String);
begin
  Value := GE4604S0.combx_MgtDept.TEXT;
end;

procedure TGE4604R0.QRLabel12Print(sender: TObject; var Value: String);
begin
  Value := DateToStr(GE4604S0.DTP_F.Date);
end;

procedure TGE4604R0.QRLabel15Print(sender: TObject; var Value: String);
begin
  Value := DateToStr(GE4604S0.DTP_T.Date);
end;

procedure TGE4604R0.QRLabel20Print(sender: TObject; var Value: String);
begin
  Value := IntToStr(GE4604S0.SpinEdit_F.Value);
end;


procedure TGE4604R0.QRLabel23Print(sender: TObject; var Value: String);
begin
  Value := IntToStr(GE4604S0.SpinEdit_T.Value);
end;



procedure TGE4604R0.CDSet_MakerMasterCalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('CaRecNo').Value := GE4604S0.SpinEdit_F.Value + DataSet.RecNo -1;//GE4631S0.SpinEdit_F.Value + RecNo -1 ;
end;



procedure TGE4604R0.QRBand2BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  IF (GE4604S0.RADIOGROUP1.ITEMINDEX = 0) AND (GE4604S0.RADIOGROUP2.ITEMINDEX = 0)  THEN
    BEGIN
    IF (QuickRep1.RecordNumber >= STRTOINT(GE4604S0.SpinEdit_F.Text)) AND ( QuickRep1.RecordNumber <= STRTOINT(GE4604S0.SpinEdit_T.Text))THEN
        QRBand2.Height := 26
    ELSE
        QRBand2.Height := 0;
    END;
end;



end.
