unit GE4612B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db,      
    ADODB;

type
  TGE4612R0 = class(TForm)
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
    QRLabel14: TQRLabel;
    QRShape2: TQRShape;
    QRLabel9: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRShape1: TQRShape;
    QRGroup1: TQRGroup;
    QRBand1: TQRBand;
    QRBand2: TQRBand;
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
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRLabel15: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    DS_DayQty: TDataSource;
    QRLabel20: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRDBText15: TQRDBText;
    QRDBText16: TQRDBText;
    QRBand3: TQRBand;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRDBText17: TQRDBText;
    QRDBText18: TQRDBText;
    QRLabel26: TQRLabel;
    CDSet_BeforeQty: TADOQuery;
    CDSet_DayQty: TADOQuery;
    CDSet_BeforeQtyBEFORE_QTY: TBCDField;
    CDSet_BeforeQtyBEFORE_MONY: TBCDField;
    CDSet_DayQtyASSET_CLS: TStringField;
    CDSet_DayQtyMTR_CD: TStringField;
    CDSet_DayQtyMTR_SUBCD: TStringField;
    CDSet_DayQtyMTR_NM_ENG2: TStringField;
    CDSet_DayQtyMTR_NM_KOR: TStringField;
    CDSet_DayQtySZ: TStringField;
    CDSet_DayQtyUNT: TStringField;
    CDSet_DayQtyVENDOR_NM: TStringField;
    CDSet_DayQtySUB_DOC_NO: TStringField;
    CDSet_DayQtyPUTIN_QTY: TFloatField;
    CDSet_DayQtyPUTIN_MONY: TFloatField;
    CDSet_DayQtyTOUT_QTY: TFloatField;
    CDSet_DayQtyTOUT_MONY: TFloatField;
    CDSet_DayQtySTCK_QTY: TBCDField;
    CDSet_DayQtySTCK_MONY: TBCDField;
    procedure DS_DayQtyDataChange(Sender: TObject; Field: TField);
    procedure QRLabel15Print(sender: TObject; var Value: String);
    procedure QRLabel17Print(sender: TObject; var Value: String);
    procedure QRLabel18Print(sender: TObject; var Value: String);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4612R0: TGE4612R0;

implementation

uses DBT1, GE4612T0, DBT0;

{$R *.DFM}

procedure TGE4612R0.DS_DayQtyDataChange(Sender: TObject; Field: TField);
begin
  with CDSet_BeforeQty do
  begin
    Close;
    SQL.Clear;
    SQL.Text := ' select A.T_STCK      BEFORE_QTY,                         '
              + '        A.T_STCK_MONY BEFORE_MONY                         '
              + '  from  GEMAVPRT A                                        '
              + ' Where  A.ASSET_CLS = :I_ASSET_CLS                        '
              + '   AND  A.MTR_CD    = :I_MTR_CD                           '
              + '   AND  A.MTR_SUBCD = :I_MTR_SUBCD                        '
              + '   AND  A.OCC_DTE   = (Select MAX(AA.OCC_DTE)             '
              + '                        From  GEMAVPRT AA                 '
              + '                       Where  AA.ASSET_CLS = A.ASSET_CLS  '
              + '                         And  AA.MTR_CD    = A.MTR_CD     '
              + '                         And  AA.MTR_SUBCD = A.MTR_SUBCD  '
              + '                         And  AA.OCC_DTE   < :I_DTE     ) ';

    Parameters.ParamByName('I_ASSET_CLS').Value := CDSet_DayQty.FieldByName('ASSET_CLS').AsString;
    Parameters.ParamByName('I_MTR_CD').Value    := CDSet_DayQty.FieldByName('MTR_CD').AsString;
    Parameters.ParamByName('I_MTR_SUBCD').Value := CDSet_DayQty.FieldByName('MTR_SUBCD').AsString;
    Parameters.ParamByName('I_DTE').Value       := FormatDateTime('YYYY-MM-DD',GE4612S0.dtp_Dte.Date);
    Open;
  end;

end;

procedure TGE4612R0.QRLabel15Print(sender: TObject; var Value: String);
begin
  Value := GE4612S0.ed_ACCT_CD_F.Text + '~' + GE4612S0.ed_ACCT_CD_T.Text
end;

procedure TGE4612R0.QRLabel17Print(sender: TObject; var Value: String);
begin
  Value := GE4612S0.Combx_MgtDept.Text + '  '+ GE4612S0.stx_MgtDeptNm.Caption;
end;

procedure TGE4612R0.QRLabel18Print(sender: TObject; var Value: String);
begin
  Value := DateToStr(GE4612S0.dtp_Dte.Date);
end;

end.
