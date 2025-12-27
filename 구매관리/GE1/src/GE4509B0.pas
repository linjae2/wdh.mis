unit GE4509B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Db, Dialogs,
      quickrpt, Qrctrls, ExtCtrls,  
    ADODB;

type
  TGE4509R0 = class(TForm)
    CDSet1: TADOQuery;
    CDSet1ACCT_CD: TStringField;
    CDSet1ACCT_NM: TStringField;
    CDSet1PUTIN_DTE: TStringField;
    CDSet1SEND_DEPT_CD: TStringField;
    CDSet1MTR_NM_KOR: TStringField;
    CDSet1MTR_NM_ENG2: TStringField;
    CDSet1BACK_RSN: TStringField;
    CDSet1MTR_CNT: TIntegerField;
    CDSet1TOT_MONY: TBCDField;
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
    QRDBText8: TQRDBText;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel19: TQRLabel;
    DetailBand1: TQRBand;
    QRDBText4: TQRDBText;
    QRLabel9: TQRLabel;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText6: TQRDBText;
    SummaryBand1: TQRBand;
    QRLabel20: TQRLabel;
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
    CDSet1lu_BACKNM: TStringField;
    CDSet1lu_deptnm: TStringField;
    procedure FormCreate(Sender: TObject);
    procedure QRBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRLabel17Print(sender: TObject; var Value: String);
    procedure QRLabel19Print(sender: TObject; var Value: String);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4509R0: TGE4509R0;

implementation

uses
   DBT4, GE4509T, DBT1, DBT0;

{$R *.DFM}

procedure TGE4509R0.FormCreate(Sender: TObject);
begin
   QRGroup1.Height := 0;
end;

procedure TGE4509R0.QRBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
    QRDBText8.Caption := CDSet1.FieldByName('ACCT_NM').AsString;
end;

procedure TGE4509R0.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
    QRDBText7.Caption := CDSet1.FieldByName('ACCT_CD').AsString;
    QRDBText8.Caption := CDSet1.FieldByName('ACCT_NM').AsString;
end;

procedure TGE4509R0.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
   // 영문 한글 선택
   with GE4509S do begin
      if (RG_koeg.ItemIndex = 0) then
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

end;

procedure TGE4509R0.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
   // 영문에 데이터가 없을 경우 한글로 대체
   if CDSet1.FieldByName('MTR_NM_ENG2').Value = '' then
      QRLabel9.Caption := CDSet1.FieldByName('MTR_NM_KOR').AsString
   else
      QRLabel9.Caption := CDSet1.FieldByName('MTR_NM_ENG2').AsString;
end;

procedure TGE4509R0.QRLabel17Print(sender: TObject; var Value: String);
begin
  Value := GE4509S.stx_MgtDeptNm.Caption + '   ( '
         + GE4509S.combx_MgtDept.Text + ' )';
end;

procedure TGE4509R0.QRLabel19Print(sender: TObject; var Value: String);
begin
  Value := DateToStr(GE4509S.DTP_F.Date) + ' ~ '
         + DateToStr(GE4509S.DTP_T.Date);
end;

end.
