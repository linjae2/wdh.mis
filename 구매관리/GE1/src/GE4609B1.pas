unit GE4609B1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, QuickRpt, QRCtrls, ExtCtrls, DB, ADODB, StdCtrls, Mask, DBCtrls;

type
  TGE4609R1 = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel7: TQRLabel;
    QRSysData2: TQRSysData;
    QRLabel8: TQRLabel;
    QRSysData3: TQRSysData;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
    QRLabel19: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    DetailBand1: TQRBand;
    CDSet_OutDept: TADOQuery;
    CDSet_OutDeptDEPT_NM: TStringField;
    CDSet_OutDeptSUM21: TBCDField;
    CDSet_OutDeptSUM22: TBCDField;
    CDSet_OutDeptSUM23: TBCDField;
    CDSet_OutDeptSUM24: TBCDField;
    CDSet_OutDeptSUM25: TBCDField;
    CDSet_OutDeptSUM28: TBCDField;
    CDSet_OutDeptSUM29: TBCDField;
    CDSet_OutDeptSUM42: TBCDField;
    CDSet_OutDeptTOTAL: TBCDField;
    QRLabel11: TQRLabel;
    SummaryBand1: TQRBand;
    QRShape3: TQRShape;
    QRShape5: TQRShape;
    QRShape9: TQRShape;
    QRShape12: TQRShape;
    QRShape15: TQRShape;
    QRShape18: TQRShape;
    QRShape21: TQRShape;
    QRShape24: TQRShape;
    QRShape27: TQRShape;
    QRShape6: TQRShape;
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
    QRShape7: TQRShape;
    QRShape10: TQRShape;
    QRShape13: TQRShape;
    QRShape16: TQRShape;
    QRShape19: TQRShape;
    QRShape22: TQRShape;
    QRShape25: TQRShape;
    QRShape29: TQRShape;
    QRShape30: TQRShape;
    QRShape4: TQRShape;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRShape8: TQRShape;
    QRShape11: TQRShape;
    QRShape14: TQRShape;
    QRShape17: TQRShape;
    QRExpr4: TQRExpr;
    QRShape20: TQRShape;
    QRExpr5: TQRExpr;
    QRShape23: TQRShape;
    QRExpr6: TQRExpr;
    QRShape26: TQRShape;
    QRExpr7: TQRExpr;
    QRShape28: TQRShape;
    QRExpr8: TQRExpr;
    QRShape31: TQRShape;
    QRExpr9: TQRExpr;
    QRLabel15: TQRLabel;
    procedure CDSet_OutDept_backupCalcFields(DataSet: TDataSet);
    procedure QRLabel21Print(sender: TObject; var Value: String);
    procedure QRLabel6Print(sender: TObject; var Value: String);
    procedure QRLabel22Print(sender: TObject; var Value: String);
    procedure QRLabel24Print(sender: TObject; var Value: String);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4609R1: TGE4609R1;

implementation

uses DBT1, GE4609T1, DBT9, DBT0;

{$R *.dfm}

procedure TGE4609R1.CDSet_OutDept_backupCalcFields(DataSet: TDataSet);
begin
  With DataSet do
  begin
    //´ëÇ¥°ª
    if (RecNo = 1) or (sAcct_cd <> FieldByName('ACCT_CD').Value) then
    begin
       sAcct_cd := FieldByName('Acct_Cd').AsString;
       FieldByName('CaAcct_Cd').Value := FieldByName('ACCT_CD').Value;
       FieldByName('CaAcct_Nm').Value := FieldByName('ACCT_NM').Value;
    end;
  end;
end;

procedure TGE4609R1.QRLabel21Print(sender: TObject; var Value: String);
begin
  Value := GE4609S1.combx_MgtDept.text;
end;

procedure TGE4609R1.QRLabel6Print(sender: TObject; var Value: String);
begin
  Value := GE4609S1.stx_MgtDeptNm.Caption;
end;

procedure TGE4609R1.QRLabel22Print(sender: TObject; var Value: String);
begin
  Value := DateToStr(GE4609S1.DTP_F.Date);
end;

procedure TGE4609R1.QRLabel24Print(sender: TObject; var Value: String);
begin
  Value := DateToStr(GE4609S1.DTP_T.Date);
end;

end.
