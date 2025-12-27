//--------------------------------------------------------------------------------//
//  Form Id     : GE4601R0
//  Description : 물품 입고명세 출력
//  Remark      : 특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//--------------------------------------------------------------------------------//
unit GE4601B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db,      
    ADODB;

type
  TGE4601R0 = class(TForm)
    DS_MtrIn: TDataSource;
    CDSet_MtrIn: TADOQuery;
    CDSet_MtrInA_PUTIN_CLS: TStringField;
    CDSet_MtrInA_DEPT_CD: TStringField;
    CDSet_MtrInA_YR: TStringField;
    CDSet_MtrInA_SEQ: TIntegerField;
    CDSet_MtrInA_VENDOR_CD: TStringField;
    CDSet_MtrInA_PUTIN_DTE: TStringField;
    CDSet_MtrInB_LINE_NO: TIntegerField;
    CDSet_MtrInB_QTY: TBCDField;
    CDSet_MtrInB_PRC: TBCDField;
    CDSet_MtrInB_PUTIN_MONY: TBCDField;
    CDSet_MtrInB_MAKER_CD: TStringField;
    CDSet_MtrInC_MTR_NM_KOR: TStringField;
    CDSet_MtrInC_MTR_NM_ENG2: TStringField;
    CDSet_MtrInC_SZ: TStringField;
    CDSet_MtrInC_UNT: TStringField;
    CDSet_MtrInC_ASSET_CLS: TStringField;
    CDSet_MtrInC_MTR_CD: TStringField;
    CDSet_MtrInC_MTR_SUBCD: TStringField;
    CDSet_MtrInD_VENDOR_NM: TStringField;
    CDSet_MtrInE_MAKER_NM: TStringField;
    CDSet_MtrInCaIpNo: TStringField;
    CDSet_MtrInCaMtrCd: TStringField;
    CDSet_MtrInCaSum: TFloatField;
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
    QRLabel16: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel24: TQRLabel;
    DetailBand1: TQRBand;
    QRDBText6: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText15: TQRDBText;
    QRLabel23: TQRLabel;
    PageFooterBand1: TQRBand;
    QRLabel19: TQRLabel;
    QRGroup2: TQRGroup;
    QRBand1: TQRBand;
    QRExpr3: TQRExpr;
    QRLabel20: TQRLabel;
    QRExpr6: TQRExpr;
    QRBand2: TQRBand;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRLabel6: TQRLabel;
    QRGroup1: TQRGroup;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRBand3: TQRBand;
    QRLabel22: TQRLabel;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRDBText1: TQRDBText;
    procedure QRLabel27Print(sender: TObject; var Value: String);
    procedure QRLabel29Print(sender: TObject; var Value: String);
    procedure QRLabel30Print(sender: TObject; var Value: String);
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRLabel24Print(sender: TObject; var Value: String);
    procedure QRDBText5Print(sender: TObject; var Value: String);
    procedure CDSet_MtrInCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4601R0: TGE4601R0;

implementation

uses DBT1, GE4601T0, DBT0;

{$R *.DFM}

procedure TGE4601R0.QRLabel27Print(sender: TObject; var Value: String);
begin
  Value := DateToStr(GE4601S0.DTP_F.Date);
end;

procedure TGE4601R0.QRLabel29Print(sender: TObject; var Value: String);
begin
    Value := DateToStr(GE4601S0.DTP_T.Date);
end;

procedure TGE4601R0.QRLabel30Print(sender: TObject; var Value: String);
begin
    Value := GE4601S0.combx_MgtDept.TEXT;
end;

procedure TGE4601R0.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
    CASE GE4601S0.RadioGroup1.ItemIndex OF
    0 : BEGIN
        QRDBText6.Enabled := TRUE;
        QRLABEL23.Enabled := FALSE;
        END;
    1 : BEGIN
        QRDBText6.Enabled := FALSE;
        QRLABEL23.Enabled := TRUE;
        END;
    END;
end;

procedure TGE4601R0.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
    IF CDSet_MtrIn.FieldByName('C_MTR_NM_ENG2').AsString = '' THEN
    QRLabel23.Caption := CDSet_MtrIn.fieldbyname('C_MTR_NM_KOR').asstring
    ELSE
    QRLabel23.Caption := CDSet_MtrIn.fieldbyname('C_MTR_NM_ENG2').asstring;
end;

procedure TGE4601R0.QRLabel24Print(sender: TObject; var Value: String);
begin
    Value := GE4601S0.stx_MgtDeptNm.Caption;
end;

procedure TGE4601R0.QRDBText5Print(sender: TObject; var Value: String);
begin
IF VALUE = '01' THEN
    VALUE := '';
end;

procedure TGE4601R0.CDSet_MtrInCalcFields(DataSet: TDataSet);
begin
  With DataSet do
  begin
    FieldByName('CaIpNo').Value := //FieldByName('A_SEQ').Value;
                                         FieldByName('A_PUTIN_CLS').AsString
                                 + '-' + FieldByName('A_DEPT_CD').AsString
                                 + '-' + FieldByName('A_YR').AsString
                                 + '-' + IntToStr(FieldByName('A_SEQ').AsInteger);

  //FieldByName('CaMtrCd').Value := FieldByName('C_ASSET_CLS').Value
  //                              +  FieldByName('C_MTR_CD').Value
  //                              +  FieldByName('C_MTR_SUBCD').Value;

  //  FieldByName('CaSum').AsFloat := FieldByName('B_QTY').Value
  //                               *  FieldByName('B_PRC').AsFloat;
  end;
end;

end.
