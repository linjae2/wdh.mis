unit GC1280B2;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, myDialogs,
  ExtCtrls, QuickRpt, Qrctrls, Db,  ADODB;

type
  TGC1280R2 = class(TForm)
    QuickRep1: TQuickRep;
    QRBand2: TQRBand;
    QRBand3: TQRBand;
    QRBand4: TQRBand;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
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
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    QRExpr11: TQRExpr;
    QRExpr12: TQRExpr;
    QRExpr13: TQRExpr;
    QRExpr14: TQRExpr;
    QRExpr15: TQRExpr;
    QRExpr16: TQRExpr;
    QRLabel10: TQRLabel;
    QRBand1: TQRBand;
    Qrl_Title: TQRLabel;
    QRGroup1: TQRGroup;
    QRBand5: TQRBand;
    QRLabel9: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRBand6: TQRBand;
    PAGE: TQRLabel;
    QRLabel1: TQRLabel;
    QRSysData1: TQRSysData;
    CDSet2: TADOQuery;
    StringField1: TStringField;
    StringField2: TStringField;
    StringField3: TStringField;
    StringField4: TStringField;
    IntegerField1: TIntegerField;
    BCDField1: TBCDField;
    IntegerField2: TIntegerField;
    BCDField2: TBCDField;
    IntegerField3: TIntegerField;
    BCDField3: TBCDField;
    BCDField4: TBCDField;
    IntegerField4: TIntegerField;
    StringField5: TStringField;
    StringField6: TStringField;
    procedure QRBand4AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure QRBand6BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure CDSet2CalcFields(DataSet: TDataSet);
  private
    fACCT_CD : String;
  public
  end;

var
  GC1280R2: TGC1280R2;

implementation

uses GCCommon, GC1280T;

{$R *.DFM}

// 합계찍은 후
procedure TGC1280R2.QRBand4AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  HideWait;
end;

procedure TGC1280R2.FormCreate(Sender: TObject);
begin
  fACCT_CD := '';
end;

procedure TGC1280R2.QRBand6BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  PAGE.Caption := '- ' + IntToStr(QuickRep1.PageNumber) + ' -';
end;

procedure TGC1280R2.CDSet2CalcFields(DataSet: TDataSet);
begin
  // 같은 부서코드,코드명은 지운다.
  if ((QuickRep1.RecordNumber = 0)) or
     (fACCT_CD <> CDSet2.FieldByName('ACCT_CD').AsString) then begin
    CDSet2.FieldByName('CaACCT_CD').AsString := CDSet2.FieldByName('ACCT_CD').AsString;
    CDSet2.FieldByName('CaACCT_NM').AsString := CDSet2.FieldByName('ACCT_NM').AsString;
    fACCT_CD := CDSet2.FieldByName('ACCT_CD').AsString;
  end
  else begin
    CDSet2.FieldByName('CaACCT_CD').AsString := '';
    CDSet2.FieldByName('CaACCT_NM').AsString := '';
  end;
end;

end.
