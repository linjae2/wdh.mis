unit GE4642B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, QuickRpt, Db,     Qrctrls,  
    ADODB;

type
  TGE4642R0 = class(TForm)
    DS_4642: TDataSource;
    CDSET_4642: TADOQuery;
    CDSET_4642C_ASSET_CLS: TStringField;
    CDSET_4642C_MTR_CD: TStringField;
    CDSET_4642C_MTR_SUBCD: TStringField;
    CDSET_4642C_FEECD: TStringField;
    CDSET_4642PRC_CONT_YN: TStringField;
    CDSET_4642C_MTR_NM_KOR: TStringField;
    CDSET_4642C_MTR_NM_ENG2: TStringField;
    CDSET_4642C_SZ: TStringField;
    CDSET_4642C_MTR_FRCT_CLS: TStringField;
    CDSET_4642AVGQTY: TFloatField;
    CDSET_4642B1: TFloatField;
    CDSET_4642A1: TFloatField;
    CDSET_4642B2: TFloatField;
    CDSET_4642A2: TFloatField;
    CDSET_4642B3: TFloatField;
    CDSET_4642A3: TFloatField;
    CDSET_4642B4: TFloatField;
    CDSET_4642A4: TFloatField;
    CDSET_4642B5: TFloatField;
    CDSET_4642A5: TFloatField;
    CDSET_4642B6: TFloatField;
    CDSET_4642A6: TFloatField;
    CDSET_4642B7: TFloatField;
    CDSET_4642A7: TFloatField;
    CDSET_4642B8: TFloatField;
    CDSET_4642A8: TFloatField;
    CDSET_4642B9: TFloatField;
    CDSET_4642A9: TFloatField;
    CDSET_4642B10: TFloatField;
    CDSET_4642A10: TFloatField;
    CDSET_4642B11: TFloatField;
    CDSET_4642A11: TFloatField;
    CDSET_4642B12: TFloatField;
    CDSET_4642A12: TFloatField;
    CDSET_4642CAQTY: TFloatField;
    CDSET_4642CAMONY: TFloatField;
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    QRLabel14: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel19: TQRLabel;
    QRLebel3: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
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
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRDBText15: TQRDBText;
    QRDBText16: TQRDBText;
    QRDBText17: TQRDBText;
    QRDBText18: TQRDBText;
    QRDBText19: TQRDBText;
    QRDBText20: TQRDBText;
    QRDBText21: TQRDBText;
    QRDBText22: TQRDBText;
    QRDBText23: TQRDBText;
    QRDBText24: TQRDBText;
    QRDBText25: TQRDBText;
    QRDBText26: TQRDBText;
    QRDBText27: TQRDBText;
    QRDBText28: TQRDBText;
    QRDBText29: TQRDBText;
    QRDBText30: TQRDBText;
    QRDBText31: TQRDBText;
    SummaryBand1: TQRBand;
    QRLabel20: TQRLabel;
    QRBand1: TQRBand;
    QRLabel25: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    QRExpr11: TQRExpr;
    QRExpr12: TQRExpr;
    QRExpr13: TQRExpr;
    QRExpr14: TQRExpr;
    QRExpr15: TQRExpr;
    QRExpr16: TQRExpr;
    QRExpr17: TQRExpr;
    QRExpr18: TQRExpr;
    QRExpr19: TQRExpr;
    QRExpr20: TQRExpr;
    QRExpr21: TQRExpr;
    QRExpr22: TQRExpr;
    QRExpr23: TQRExpr;
    QRExpr24: TQRExpr;
    QRExpr25: TQRExpr;
    QRExpr26: TQRExpr;
    CDSET_4642C_LST_PRC: TFloatField;
    procedure CDSET_4642_1CalcFields(DataSet: TDataSet);
    procedure QRDBText2Print(sender: TObject; var Value: String);
    procedure QRLebel3Print(sender: TObject; var Value: String);
    procedure QRLabel27Print(sender: TObject; var Value: String);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4642R0: TGE4642R0;

implementation

uses DBT9, GE4642T0, DBT0;

{$R *.DFM}

procedure TGE4642R0.CDSET_4642_1CalcFields(DataSet: TDataSet);
begin
  With DataSet do
  begin

    FieldByName('CAMONY').Value := FieldByName('A1').AsFloat
                                  + FieldByName('A2').AsFloat
                                  + FieldByName('A3').AsFloat
                                  + FieldByName('A4').AsFloat
                                  + FieldByName('A5').AsFloat
                                  + FieldByName('A6').AsFloat
                                  + FieldByName('A7').AsFloat
                                  + FieldByName('A8').AsFloat
                                  + FieldByName('A9').AsFloat
                                  + FieldByName('A10').AsFloat
                                  + FieldByName('A11').AsFloat
                                  + FieldByName('A12').AsFloat;


    FieldByName('CAQTY').Value := FieldByName('B1').AsFloat
                                   + FieldByName('B2').AsFloat
                                   + FieldByName('B3').AsFloat
                                   + FieldByName('B4').AsFloat
                                   + FieldByName('B5').AsFloat
                                   + FieldByName('B6').AsFloat
                                   + FieldByName('B7').AsFloat
                                   + FieldByName('B8').AsFloat
                                   + FieldByName('B9').AsFloat
                                   + FieldByName('B10').AsFloat
                                   + FieldByName('B11').AsFloat
                                   + FieldByName('B12').AsFloat;

  end;

end;

procedure TGE4642R0.QRDBText2Print(sender: TObject; var Value: String);
begin
  if Value = '01' then
    Value := '';
end;

procedure TGE4642R0.QRLebel3Print(sender: TObject; var Value: String);
begin
   Value := DateToStr(GE4642S0.DTP_F.Date);
end;

procedure TGE4642R0.QRLabel27Print(sender: TObject; var Value: String);
begin
  Value := GE4642S0.Edit1.Text + ' ~ ' + GE4642S0.Edit2.Text;
end;

end.
