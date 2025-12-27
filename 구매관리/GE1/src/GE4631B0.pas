//--------------------------------------------------------------------------------//
//  Form Id     : GE4631R0
//  Description : 재고 결산관리 제조회사별 순위 현황 출력
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 3, 7
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE4631B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db,     ADODB ;

type
  TGE4631R0 = class(TForm)
    DS_MAKER: TDataSource;
    CDSET_MAKER: TADOQuery;
    CDSET_MAKERMAKER_CD: TStringField;
    CDSET_MAKERMAKER_NM: TStringField;
    CDSET_MAKERASSET_CLS: TStringField;
    CDSET_MAKERMTR_CD: TStringField;
    CDSET_MAKERMTR_SUBCD: TStringField;
    CDSET_MAKERSZ: TStringField;
    CDSET_MAKERUNT: TStringField;
    CDSET_MAKERACCT_CD: TStringField;
    CDSET_MAKERSUM_QTY: TFloatField;
    CDSET_MAKERPUTIN_MONY: TFloatField;
    CDSET_MAKERPUTIN_SUM_MONY: TFloatField;
    CDSET_MAKERNAT_YN: TStringField;
    CDSET_MAKERCAMAKER_CD: TStringField;
    CDSET_MAKERCAMAKER_NM: TStringField;
    CDSET_MAKERCANUM1: TIntegerField;
    CDSET_MAKERCANUM: TIntegerField;
    CDSET_MAKERMTR_NM_KOR: TStringField;
    CDSET_MAKERMTR_NM_ENG2: TStringField;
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
    QRLabel17: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel_Acct: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel28: TQRLabel;
    QRGroup1: TQRGroup;
    QRExpr4: TQRExpr;
    QRBand1: TQRBand;
    QRLabel24: TQRLabel;
    QRBand2: TQRBand;
    QRLabel25: TQRLabel;
    QRExpr2: TQRExpr;
    QRExpr6: TQRExpr;
    QRBand3: TQRBand;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRLabel26: TQRLabel;
    QRDBText2: TQRDBText;
    QRDBText11: TQRDBText;
    QRExpr3: TQRExpr;
    QRDBText12: TQRDBText;
    QRBand4: TQRBand;
    QRExpr5: TQRExpr;
    QRLabel29: TQRLabel;

    procedure QRBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure QRLabel6Print(sender: TObject; var Value: String);
    procedure QRLabel10Print(sender: TObject; var Value: String);
    procedure QRLabel12Print(sender: TObject; var Value: String);
    procedure QRLabel13Print(sender: TObject; var Value: String);
    procedure QRLabel18Print(sender: TObject; var Value: String);
    procedure PageHeaderBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRDBText10Print(sender: TObject; var Value: String);
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QRBand3BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRLabel27Print(sender: TObject; var Value: String);
    procedure QRLabel28Print(sender: TObject; var Value: String);
    procedure CDSET_MAKER_1CalcFields(DataSet: TDataSet);
    procedure QRBand2BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRGroup1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4631R0: TGE4631R0;
  SMAKER_CD : STRING;
  INCNUM : INTEGER;
  implementation
uses DBT1, GE4631T0, DBT9, DBT0;

{$R *.DFM}





procedure TGE4631R0.QRBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  //QRDBText_CaRecNo.Enabled := True;
end;


procedure TGE4631R0.QRLabel6Print(sender: TObject; var Value: String);
begin
  Value := GE4631S0.combx_MgtDept.Text;
end;


procedure TGE4631R0.QRLabel10Print(sender: TObject; var Value: String);
begin
  Value := DateToStr(GE4631S0.DTP_F.Date);
end;

procedure TGE4631R0.QRLabel12Print(sender: TObject; var Value: String);
begin
   Value := DateToStr(GE4631S0.DTP_T.Date);
end;

procedure TGE4631R0.QRLabel13Print(sender: TObject; var Value: String);
begin
  Value := IntToStr(GE4631S0.SpinEdit_F.Value);
end;

procedure TGE4631R0.QRLabel18Print(sender: TObject; var Value: String);
begin
  Value := IntToStr(GE4631S0.SpinEdit_T.Value);
end;

procedure TGE4631R0.PageHeaderBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
   //if GE4631S0.RadioGroup1.ItemIndex = 0 then  // 전체
   //begin
   //  QRLabel_Acct.Enabled := False;
   //  QRDBText_Acct.Enabled := False;
   //end;
end;

procedure TGE4631R0.QRDBText10Print(sender: TObject; var Value: String);
begin
  IF VALUE = '01' THEN VALUE := '';
end;

procedure TGE4631R0.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  INCNUM := 0;
  QRDBText5.Enabled := (GE4631S0.RadioGroup3.ItemIndex = 0);
  QRLABEL26.Enabled :=  not (GE4631S0.RadioGroup3.ItemIndex = 0);
end;

procedure TGE4631R0.QRBand3BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  IF CDSET_MAKER.FieldByName('MTR_NM_ENG2').AsString = '' THEN
    QRLabel26.Caption := CDSET_MAKER.fieldbyname('MTR_NM_KOR').asstring
  ELSE
    QRLabel26.Caption := CDSET_MAKER.fieldbyname('MTR_NM_ENG2').asstring;

    IF (CDSET_MAKER.FieldByName('CANUM').VALUE >= STRTOINT(GE4631S0.SpinEdit_F.Text)) AND
       (CDSET_MAKER.FieldByName('CANUM').VALUE <= STRTOINT(GE4631S0.SpinEdit_T.TEXT)) THEN
    BEGIN
      QRBand2.Height := 30;
      QRBand3.Height := 26;
    END
    ELSE BEGIN
      QRBand2.Height := 0;
      QRBand3.Height := 0;
    END;


end;

procedure TGE4631R0.QRLabel27Print(sender: TObject; var Value: String);
begin
    Value := GE4631S0.stx_MgtDeptNm.Caption;
end;

procedure TGE4631R0.QRLabel28Print(sender: TObject; var Value: String);
begin
  if GE4631S0.combx_acct.text = '' then
  Value := '전체계정과목'
  else
  Value := GE4631S0.combx_acct.text;
end;

procedure TGE4631R0.CDSET_MAKER_1CalcFields(DataSet: TDataSet);
begin
  //CDSET_MAKER.FieldByName('CANUM1').VALUE := INCNUM;
  With DataSet do
  begin
    //대표값
    if (SMAKER_CD <> FieldByName('MAKER_CD').Value) then
    begin
       SMAKER_CD := FieldByName('MAKER_CD').AsString;
       FieldByName('CAMAKER_CD').Value := FieldByName('MAKER_CD').Value;
       FieldByName('CAMAKER_NM').Value := FieldByName('MAKER_NM').Value;
       CDSET_MAKER.FieldByName('CANUM').Value := INCNUM + 1;
       QRDBText12.Enabled := True;
    end
    ELSE
    BEGIN
      CDSET_MAKER.FieldByName('CANUM').VALUE := INCNUM + 1;
      QRDBText12.Enabled := False;
    END;
  end;

  end;

procedure TGE4631R0.QRBand2BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  INC(INCNUM);
  QREXPR3.Reset;
end;

procedure TGE4631R0.QRGroup1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  //INC(INCNUM);
  //CDSET_MAKER.FieldByName('CANUM').VALUE := INCNUM;
end;

end.
