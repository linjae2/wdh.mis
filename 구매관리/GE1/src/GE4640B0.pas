unit GE4640B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db,      
    ADODB;

type
  TGE4640R0 = class(TForm)
    DS_4640: TDataSource;
    CDSET_4640: TADOQuery;
    CDSET_4640C_ASSET_CLS: TStringField;
    CDSET_4640C_MTR_CD: TStringField;
    CDSET_4640C_MTR_SUBCD: TStringField;
    CDSET_4640C_MTR_NM_KOR: TStringField;
    CDSET_4640C_MTR_NM_ENG2: TStringField;
    CDSET_4640C_SZ: TStringField;
    CDSET_4640A1: TFloatField;
    CDSET_4640A2: TFloatField;
    CDSET_4640A3: TFloatField;
    CDSET_4640A4: TFloatField;
    CDSET_4640A5: TFloatField;
    CDSET_4640A6: TFloatField;
    CDSET_4640A7: TFloatField;
    CDSET_4640A8: TFloatField;
    CDSET_4640B1: TFloatField;
    CDSET_4640B2: TFloatField;
    CDSET_4640B3: TFloatField;
    CDSET_4640B4: TFloatField;
    CDSET_4640B5: TFloatField;
    CDSET_4640B6: TFloatField;
    CDSET_4640B7: TFloatField;
    CDSET_4640B8: TFloatField;
    CDSET_4640CAQTY: TFloatField;
    CDSET_4640CAMONY: TFloatField;
    CDSET_4640zero: TFloatField;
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
    QRLabel23: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel24: TQRLabel;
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
    SummaryBand1: TQRBand;
    QRLabel20: TQRLabel;
    SummaryBand2: TQRBand;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRExpr1: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr4: TQRExpr;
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
    CDSET_4640C_LST_PRC: TFloatField;
    procedure CDSET_4640_1CalcFields(DataSet: TDataSet);
    procedure QRDBText2Print(sender: TObject; var Value: String);
    procedure QRLabel3Print(sender: TObject; var Value: String);
    procedure QRLabel24Print(sender: TObject; var Value: String);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4640R0: TGE4640R0;

implementation
USES DBT9, GE4640T0, DBT0;

{$R *.DFM}

procedure TGE4640R0.CDSET_4640_1CalcFields(DataSet: TDataSet);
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
                                  + FieldByName('A8').AsFloat;


    FieldByName('CAQTY').Value := FieldByName('B1').AsFloat
                                   + FieldByName('B2').AsFloat
                                   + FieldByName('B3').AsFloat
                                   + FieldByName('B4').AsFloat
                                   + FieldByName('B5').AsFloat
                                   + FieldByName('B6').AsFloat
                                   + FieldByName('B7').AsFloat
                                   + FieldByName('B8').AsFloat;

  end;

end;

procedure TGE4640R0.QRDBText2Print(sender: TObject; var Value: String);
begin
  if Value = '01' then
    Value := '';
end;

procedure TGE4640R0.QRLabel3Print(sender: TObject; var Value: String);
begin
  Value := DateToStr(GE4640S0.DTP_F.Date) + ' ~ ' + DateToStr(GE4640S0.DTP_T.Date);

end;

procedure TGE4640R0.QRLabel24Print(sender: TObject; var Value: String);
begin
  if (GE4640S0.Edit1.Text = '') and (GE4640S0.Edit2.Text = '') then
  Value := 'Àü  Ã¼'
  else
  Value := GE4640S0.Edit1.Text + ' ~ ' + GE4640S0.Edit2.Text;
end;

end.
