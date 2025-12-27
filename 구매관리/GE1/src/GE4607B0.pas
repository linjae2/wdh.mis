{==========================================================================
   화일이름 : GE4607B0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 박 선 미
   화일설명 : 구매/재고 재고 출력관리 부서별 물품불출 명세
   수정이력 : 수정일자 : 1999.7.21
              수 정 자 : 박 선 미
              수정내역 :
 ==============================================================================}
unit GE4607B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Qrctrls,
  quickrpt, ExtCtrls, Db,      ADODB;

type
  TGE4607R0 = class(TForm)
    CDSET_OUT: TADOQuery;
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
    QRLabel11: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel22: TQRLabel;
    QRDBText12: TQRDBText;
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
    QRLabel23: TQRLabel;
    SummaryBand1: TQRBand;
    QRGroup1: TQRGroup;
    QRBand1: TQRBand;
    QRLabel27: TQRLabel;
    QRExpr6: TQRExpr;
    QRExpr2: TQRExpr;
    QRGroup2: TQRGroup;
    QRBand2: TQRBand;
    QRLabel25: TQRLabel;
    QRExpr3: TQRExpr;
    QRExpr1: TQRExpr;
    DS_OUT: TDataSource;
    CDSET_OUTRECE_DEPT_CD: TStringField;
    CDSET_OUTASSET_CLS: TStringField;
    CDSET_OUTMTR_CD: TStringField;
    CDSET_OUTMTR_SUBCD: TStringField;
    CDSET_OUTMTR_NM_KOR: TStringField;
    CDSET_OUTMTR_NM_ENG2: TStringField;
    CDSET_OUTSZ: TStringField;
    CDSET_OUTUNT: TStringField;
    CDSET_OUTACCT_CD: TStringField;
    CDSET_OUTVENDOR_CD: TStringField;
    CDSET_OUTVENDOR_NM: TStringField;
    CDSET_OUTMAKER_CD: TStringField;
    CDSET_OUTMAKER_NM: TStringField;
    CDSET_OUTAVE_PRC: TFloatField;
    CDSET_OUTQTY: TFloatField;
    CDSET_OUTMONY: TFloatField;
    CDSET_OUTCaAcct_Cd: TStringField;
    procedure QRLabel11Print(sender: TObject; var Value: String);
    procedure QRLabel14Print(sender: TObject; var Value: String);
    procedure QRLabel15Print(sender: TObject; var Value: String);
    procedure QRLabel16Print(sender: TObject; var Value: String);
    procedure QRLabel18Print(sender: TObject; var Value: String);
    procedure QRLabel21Print(sender: TObject; var Value: String);
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRDBText3Print(sender: TObject; var Value: String);
    procedure CDSET_OUT1CalcFields(DataSet: TDataSet);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
    sAcct_cd : String;
  public
    { Public declarations }
  end;

var
  GE4607R0: TGE4607R0;

implementation
uses DBT9, GE4607T0, DBT1, DBT0;
{$R *.DFM}

procedure TGE4607R0.QRLabel11Print(sender: TObject; var Value: String);
begin
  VALUE := GE4607S0.combx_MgtDept.text;
end;

procedure TGE4607R0.QRLabel14Print(sender: TObject; var Value: String);
begin
  value := GE4607S0.stx_MgtDeptNm.CAPTION;
end;

procedure TGE4607R0.QRLabel15Print(sender: TObject; var Value: String);
begin
  Value := COPY(DateToStr(GE4607S0.DTP_F.Date),1,7);
end;

procedure TGE4607R0.QRLabel16Print(sender: TObject; var Value: String);
begin
  Value := COPY(DateToStr(GE4607S0.DTP_T.Date),1,7);
end;

procedure TGE4607R0.QRLabel18Print(sender: TObject; var Value: String);
begin
  Value := GE4607S0.EDIT3.TEXT;
end;

procedure TGE4607R0.QRLabel21Print(sender: TObject; var Value: String);
begin
  Value := GE4607S0.EDIT4.TEXT;
end;

procedure TGE4607R0.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  sAcct_cd          := '';
  QRDBText9.Enabled := (GE4607S0.RadioGroup1.ItemIndex = 0);
  QRLABEL23.Enabled :=  not (GE4607S0.RadioGroup1.ItemIndex = 0);
end;

procedure TGE4607R0.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  IF cdset_OUT.FieldByName('MTR_NM_ENG2').AsString = '' THEN
    QRLabel23.Caption := cdset_out.fieldbyname('MTR_NM_KOR').asstring
    ELSE
    QRLabel23.Caption := cdset_out.fieldbyname('MTR_NM_ENG2').asstring;
end;

procedure TGE4607R0.QRDBText3Print(sender: TObject; var Value: String);
begin
    IF VALUE = '01' THEN
    VALUE := '';
end;

procedure TGE4607R0.CDSET_OUT1CalcFields(DataSet: TDataSet);
begin
  With DataSet do
  begin
    //대표값
    if (RecNo = 1) or (sAcct_cd <> FieldByName('ACCT_CD').Value) then
    begin
       sAcct_cd := FieldByName('ACCT_CD').AsString;
       FieldByName('CaAcct_Cd').Value := FieldByName('ACCT_CD').Value;
    end;
  end;
end;

procedure TGE4607R0.FormCreate(Sender: TObject);
begin
   QRGroup1.Height := 0;
   QRGroup2.Height := 0;
end;

end.
