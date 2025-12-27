//--------------------------------------------------------------------------------//
//  Form Id     : GE4627R0
//  Description : 재고 출력관리 물품재고조정명세출력
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//--------------------------------------------------------------------------------//
unit GE4627B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db,      
    ADODB;

type
  TGE4627R0 = class(TForm)
    DS_Adj: TDataSource;
    CDSet_Adj: TADOQuery;
    CDSet_AdjA_TOUT_CLS: TStringField;
    CDSet_AdjA_DEPT_CD: TStringField;
    CDSet_AdjA_YR: TStringField;
    CDSet_AdjA_SEQ: TIntegerField;
    CDSet_AdjB_TOUT_DTE: TStringField;
    CDSet_AdjA_ASSET_CLS: TStringField;
    CDSet_AdjA_MTR_CD: TStringField;
    CDSet_AdjA_MTR_SUBCD: TStringField;
    CDSet_AdjC_MGT_DEPT: TStringField;
    CDSet_AdjC_MTR_NM_KOR: TStringField;
    CDSet_AdjC_SZ: TStringField;
    CDSet_AdjC_UNT: TStringField;
    CDSet_AdjD_AVE_PRC: TBCDField;
    CDSet_AdjA_QTY: TBCDField;
    CDSet_AdjE_B_M_STCK_QTY: TBCDField;
    CDSet_AdjE_PUTIN_SUM_QTY: TBCDField;
    CDSet_AdjE_TOUT_SUM_QTY: TBCDField;
    CDSet_AdjE_BACK_PUTIN_SUM_QTY: TBCDField;
    CDSet_AdjE_BACK_POUT_SUM_QTY: TBCDField;
    CDSet_AdjE_ADJ_SUM_QTY: TBCDField;
    CDSet_AdjCaMtrCd: TStringField;
    CDSet_AdjCaAdjNo: TStringField;
    CDSet_AdjCaNowQty: TFloatField;
    CDSet_AdjCaSum: TFloatField;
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
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel22: TQRLabel;
    DetailBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    SummaryBand1: TQRBand;
    QRLabel20: TQRLabel;
    procedure QRLabel16Print(sender: TObject; var Value: String);
    procedure QRLabel19Print(sender: TObject; var Value: String);
    procedure QRLabel11Print(sender: TObject; var Value: String);
    procedure QRLabel22Print(sender: TObject; var Value: String);
    procedure CDSet_AdjCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4627R0: TGE4627R0;

implementation

uses DBT1, GE4627T0, DBT0;

{$R *.DFM}

procedure TGE4627R0.QRLabel16Print(sender: TObject; var Value: String);
begin
 Value := DateToStr(GE4627S0.DTP_F.Date)
end;

procedure TGE4627R0.QRLabel19Print(sender: TObject; var Value: String);
begin
  Value := DateToStr(GE4627S0.DTP_T.Date)
end;

procedure TGE4627R0.QRLabel11Print(sender: TObject; var Value: String);
begin
  Value := GE4627S0.combx_MgtDept.Text;
end;

procedure TGE4627R0.QRLabel22Print(sender: TObject; var Value: String);
begin
  Value := GE4627S0.stx_MgtDeptNm.Caption;
end;

procedure TGE4627R0.CDSet_AdjCalcFields(DataSet: TDataSet);
var
 fInQty, fOutQty : Real;
begin
  With DataSet do
  begin
    // 물품코드
    FieldByName('CaMtrCd').Value := FieldByName('A_ASSET_CLS').AsString
                               +  FieldByName('A_MTR_CD').AsString
                               +  FieldByName('A_MTR_SUBCD').AsString;
    // 조정번호
    FieldByName('CaAdjNo').Value := FieldByName('A_TOUT_CLS').AsString
                               +  FieldByName('A_DEPT_CD').AsString
                               +  FieldByName('A_YR').AsString
                               +  FieldByName('A_SEQ').AsString;
    // 불출량
    fOutQty := FieldByName('E_TOUT_SUM_QTY').AsFloat
                               +  FieldByName('E_BACK_POUT_SUM_QTY').AsFloat
                               +  FieldByName('E_ADJ_SUM_QTY').AsFloat;

    // 입고량
    fInQty :=  FieldByName('E_PUTIN_SUM_QTY').AsFloat
                               +  FieldByName('E_BACK_PUTIN_SUM_QTY').AsFloat;

    // 현재고량
    FieldByName('CaNowQty').Value := FieldByName('E_B_M_STCK_QTY').AsFloat //  이월재고수량
                               + (fInQty - fOutQty );

    // 금액
    FieldByName('CaSum').Value := FloatToStr(round(FieldByName('A_QTY').Value*FieldByName('D_AVE_PRC').Value));


  end;

end;

end.
