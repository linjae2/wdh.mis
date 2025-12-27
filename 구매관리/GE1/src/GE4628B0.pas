//--------------------------------------------------------------------------------//
//  Form Id     : GE4628R0
//  Description : 자산관리부  물품 반납 명세 출력
//  Remark      : 특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 3, 5
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE4628B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db,      
    ADODB;

type
  TGE4628R0 = class(TForm)
    DS_Out: TDataSource;
    CDSet_Out: TADOQuery;
    CDSet_OutA_TOUT_CLS: TStringField;
    CDSet_OutA_DEPT_CD: TStringField;
    CDSet_OutA_YR: TStringField;
    CDSet_OutA_SEQ: TIntegerField;
    CDSet_OutB_TOUT_DTE: TStringField;
    CDSet_OutB_RECE_DEPT_CD: TStringField;
    CDSet_OutA_ASSET_CLS: TStringField;
    CDSet_OutA_MTR_CD: TStringField;
    CDSet_OutA_MTR_SUBCD: TStringField;
    CDSet_OutC_ACCT_CD: TStringField;
    CDSet_OutC_MTR_NM_KOR: TStringField;
    CDSet_OutC_MTR_NM_ENG2: TStringField;
    CDSet_OutB_BACK_RSN: TStringField;
    CDSet_OutC_SZ: TStringField;
    CDSet_OutC_UNT: TStringField;
    CDSet_OutA_QTY: TBCDField;
    CDSet_OutF_AVE_PRC: TBCDField;
    CDSet_OutMONY: TBCDField;
    CDSet_OutLuDeptNm: TStringField;
    CDSet_OutLu_B_BACK_RSN: TStringField;
    CDSet_OutCaMtrCd: TStringField;
    CDSet_OutCaBackNo: TStringField;
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRShape1: TQRShape;
    QRLabel5: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel16: TQRLabel;
    DetailBand1: TQRBand;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText14: TQRDBText;
    SummaryBand1: TQRBand;
    QRLabel20: TQRLabel;
    QRGroup1: TQRGroup;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText13: TQRDBText;
    QRBand1: TQRBand;
    QRLabel24: TQRLabel;
    QRExpr1: TQRExpr;
    QRDBText16: TQRDBText;
    QRBand2: TQRBand;
    QRLabel26: TQRLabel;
    QRExpr2: TQRExpr;
    QRGroup2: TQRGroup;
    QRBand3: TQRBand;
    QRLabel27: TQRLabel;
    QRExpr3: TQRExpr;
    QRDBText15: TQRDBText;
    procedure QRLabel17Print(sender: TObject; var Value: String);
    procedure QRLabel19Print(sender: TObject; var Value: String);
    procedure DetailBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure QRGroup2AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure CDSet_OutCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4628R0: TGE4628R0;

implementation

uses DBT1, GE4628T0, DBT0;

{$R *.DFM}

procedure TGE4628R0.QRLabel17Print(sender: TObject; var Value: String);
begin
  Value := GE4628S0.stx_MgtDeptNm.Caption + '   ( '
         + GE4628S0.combx_MgtDept.Text + ' )';
end;

procedure TGE4628R0.QRLabel19Print(sender: TObject; var Value: String);
begin
  Value := DateToStr(GE4628S0.DTP_F.Date) + ' ~ '
         + DateToStr(GE4628S0.DTP_T.Date);
end;

procedure TGE4628R0.DetailBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  QRDBText14.Enabled := False;
end;

procedure TGE4628R0.QRGroup2AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  QRDBText14.Enabled := True;
end;

procedure TGE4628R0.CDSet_OutCalcFields(DataSet: TDataSet);
begin
  With DataSet do
    FieldByName('CaBackNo').Value := FieldByName('A_TOUT_CLS').AsString + '-'
                                   +  FieldByName('A_DEPT_CD').AsString + '-'
                                   +  FieldByName('A_YR').AsString + '-'
                                   +  FieldByName('A_SEQ').AsString;
end;

end.
