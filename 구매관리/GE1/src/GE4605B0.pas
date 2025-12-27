//--------------------------------------------------------------------------------//
//  Form Id     : GE4605R0
//  Description : 물품 불출명세 출력
//  Remark      : 특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  TABEL       : GEMDPODT, GEMDPOCT, GEMTCDIT, GEMAVPRT
//--------------------------------------------------------------------------------//
unit GE4605B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db,      
    ADODB;

type
  TGE4605R0 = class(TForm)
    DS_Out: TDataSource;
    CDSet_Out: TADOQuery;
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
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel25: TQRLabel;
    DetailBand1: TQRBand;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRLabel26: TQRLabel;
    SummaryBand1: TQRBand;
    QRLabel20: TQRLabel;
    QRGroup1: TQRGroup;
    QRBand1: TQRBand;
    QRLabel16: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRBand2: TQRBand;
    QRLabel24: TQRLabel;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRGroup2: TQRGroup;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRBand3: TQRBand;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRLabel27: TQRLabel;
    CDSet_OutA_TOUT_CLS: TStringField;
    CDSet_OutA_DEPT_CD: TStringField;
    CDSet_OutA_YR: TStringField;
    CDSet_OutA_SEQ: TIntegerField;
    CDSet_OutA_LINE_NO: TIntegerField;
    CDSet_OutB_TOUT_DTE: TStringField;
    CDSet_OutB_RECE_DEPT_CD: TStringField;
    CDSet_OutA_ASSET_CLS: TStringField;
    CDSet_OutA_MTR_CD: TStringField;
    CDSet_OutA_MTR_SUBCD: TStringField;
    CDSet_OutC_MTR_NM_KOR: TStringField;
    CDSet_OutC_MTR_NM_ENG2: TStringField;
    CDSet_OutC_SZ: TStringField;
    CDSet_OutC_UNT: TStringField;
    CDSet_OutD_AVE_PRC: TBCDField;
    CDSet_OutA_QTY: TBCDField;
    CDSet_OutMONY: TBCDField;
    CDSet_OutCaOutNo: TStringField;
    CDSet_OutCaMtrCd: TStringField;
    CDSet_OutLuDeptNm: TStringField;
    CDSet_OutCaSum: TFloatField;
    procedure QRLabel17Print(sender: TObject; var Value: String);
    procedure QRLabel19Print(sender: TObject; var Value: String);
    procedure QRLabel23Print(sender: TObject; var Value: String);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure QRLabel25Print(sender: TObject; var Value: String);
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRDBText13Print(sender: TObject; var Value: String);
    procedure CDSet_OutCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4605R0: TGE4605R0;

implementation

uses GE4605T0, DBT0, DBT1;

{$R *.DFM}

procedure TGE4605R0.QRLabel17Print(sender: TObject; var Value: String);
begin
   Value := GE4605S0.combx_MgtDept.Text;

end;

procedure TGE4605R0.QRLabel19Print(sender: TObject; var Value: String);
begin
   Value := DateToStr(GE4605S0.DTP_F.Date);
end;

procedure TGE4605R0.QRLabel23Print(sender: TObject; var Value: String);
begin
   Value := DateToStr(GE4605S0.DTP_T.Date);
end;

procedure TGE4605R0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TGE4605R0.QRLabel25Print(sender: TObject; var Value: String);
begin
    Value := GE4605S0.stx_MgtDeptNm.Caption; 
end;

procedure TGE4605R0.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
    CASE GE4605S0.RadioGroup2.ItemIndex OF
    0 : BEGIN
        QRDBText6.Enabled := TRUE;
        QRLABEL26.Enabled := FALSE;
        END;
    1 : BEGIN
        QRDBText6.Enabled := FALSE;
        QRLABEL26.Enabled := TRUE;
        END;
    END;
end;

procedure TGE4605R0.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
    IF CDSet_OUT.FieldByName('C_MTR_NM_ENG2').AsString = '' THEN
    QRLabel26.Caption := CDSet_OUT.fieldbyname('C_MTR_NM_KOR').asstring
    ELSE
    QRLabel26.Caption := CDSet_OUT.fieldbyname('C_MTR_NM_ENG2').asstring;
end;

procedure TGE4605R0.QRDBText13Print(sender: TObject; var Value: String);
begin
  IF VALUE = '01' THEN
    VALUE := '';
end;

procedure TGE4605R0.CDSet_OutCalcFields(DataSet: TDataSet);
begin
  With DataSet do
  begin
    // 물품코드
    //FieldByName('CaMtrCd').Value := FieldByName('A_ASSET_CLS').AsString
    //                           +  FieldByName('A_MTR_CD').AsString
    //                           +  FieldByName('A_MTR_SUBCD').AsString;


    //불출번호
    FieldByName('CaOutNo').Value := FieldByName('A_TOUT_CLS').AsString
                               + '-' + FieldByName('A_DEPT_CD').AsString
                               + '-' + FieldByName('A_YR').AsString
                               + '-' + FieldByName('A_SEQ').AsString;
    // 합계
    FieldByName('CaSum').Value := FieldByName('A_QTY').AsFloat
                               * FieldByName('D_AVE_PRC').AsFloat;

  end;
end;

end.
