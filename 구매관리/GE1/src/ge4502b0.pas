unit GE4502B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Db, Dialogs,
      quickrpt, Qrctrls, ExtCtrls, ADODB;

type
  TGE4502R0 = class(TForm)
    CDSet1: TADOQuery;
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRDBText7: TQRDBText;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    QRLabel10: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel16: TQRLabel;
    QRDBText8: TQRDBText;
    QRShape5: TQRShape;
    QRLabel17: TQRLabel;
    QRShape14: TQRShape;
    QRLabel19: TQRLabel;
    QRShape15: TQRShape;
    QRShape16: TQRShape;
    QRShape17: TQRShape;
    QRLabel20: TQRLabel;
    QRShape18: TQRShape;
    QRShape19: TQRShape;
    QRLabel21: TQRLabel;
    DetailBand1: TQRBand;
    QRDBText4: TQRDBText;
    QRLabel9: TQRLabel;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText9: TQRDBText;
    SummaryBand1: TQRBand;
    QRGroup1: TQRGroup;
    QRBand1: TQRBand;
    QRLabel18: TQRLabel;
    QRExpr5: TQRExpr;
    QRShape4: TQRShape;
    QRLabel6: TQRLabel;
    QRShape2: TQRShape;
    QRExpr1: TQRExpr;
    QRShape3: TQRShape;
    SummaryBand2: TQRBand;
    QRLabel13: TQRLabel;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    CDSet1PUTIN_DTE: TStringField;
    CDSet1PUTIN_CLS: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1YR: TStringField;
    CDSet1SEQ: TFloatField;
    CDSet1PUTIN_NUM: TStringField;
    CDSet1TOT_MONY: TFloatField;
    CDSet1MTR_NM_KOR: TStringField;
    CDSet1MTR_NM_ENG2: TStringField;
    CDSet1MTR_CNT1: TStringField;
    CDSet1MTR_CNT: TIntegerField;
    CDSet1ACCT_CD: TStringField;
    CDSet1ACCT_NM: TStringField;
    CDSet1VENDOR_NM: TStringField;
    procedure FormCreate(Sender: TObject);
    procedure QRBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRDBText7Print(sender: TObject; var Value: String);
  private
    sACCT_CD : String;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4502R0: TGE4502R0;

implementation

uses
   DBT4, ge4502t0, DBT1, DBT0;

{$R *.DFM}

procedure TGE4502R0.FormCreate(Sender: TObject);
begin
   QRGroup1.Height := 0;

//   sACCT_CD := CDSet1.FieldByName('ACCT_CD').AsString;
end;

procedure TGE4502R0.QRBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
    QRDBText8.Caption := CDSet1.FieldByName('ACCT_NM').AsString;
end;

procedure TGE4502R0.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
    QRDBText7.Caption := CDSet1.FieldByName('ACCT_CD').AsString;
    QRDBText8.Caption := CDSet1.FieldByName('ACCT_NM').AsString;
end;

procedure TGE4502R0.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
   // 영문 한글 선택
   with GE4502S0 do begin
      if (rdoName.ItemIndex = 0) then
        begin
         QRLabel9.Enabled := False;
         QRDBText4.Enabled := True;
        end
      else
        begin
         QRLabel9.Enabled := True;
         QRDBText4.Enabled := False;
        end;
   end;

   sACCT_CD := '';
end;

procedure TGE4502R0.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
   // 영문에 데이터가 없을 경우 한글로 대체
   if CDSet1.FieldByName('MTR_NM_ENG2').Value = '' then
      QRLabel9.Caption := CDSet1.FieldByName('MTR_NM_KOR').AsString
   else
      QRLabel9.Caption := CDSet1.FieldByName('MTR_NM_ENG2').AsString;
end;

procedure TGE4502R0.QRDBText7Print(sender: TObject; var Value: String);
begin
{2004-07-13
  if sACCT_CD = Value then
     begin
     QRLabel17.Enabled := False;
     QRLabel19.Enabled := False;
     QRLabel21.Enabled := False;
     QRShape5.Enabled := False;
     QRShape14.Enabled := False;
     QRShape15.Enabled := False;
     QRShape16.Enabled := False;
     QRShape17.Enabled := False;
     QRShape18.Enabled := False;
     QRShape19.Enabled := False;
     end
  else
     begin
     QRLabel17.Enabled := True;
     QRLabel19.Enabled := True;
     QRLabel21.Enabled := True;
     QRShape5.Enabled := True;
     QRShape14.Enabled := True;
     QRShape15.Enabled := True;
     QRShape16.Enabled := True;
     QRShape17.Enabled := True;
     QRShape18.Enabled := True;
     QRShape19.Enabled := True;
     sACCT_CD := Value;
  end;
}
end;

end.
