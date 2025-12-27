{==============================================================================
   화일이름 : GE5508T0.PAS
   작 성 일 :
   작 성 자 :  
   화일설명 : 구매/재고 사용부서재고 출력관리 사용부서 일반약품 관리카드 출력
   비고     : 반납량 = 반납사유 == '1'..'3', '8'
              파손량 = 반납사유 == '5'..'7'
              불출량 = 불출구분코드 == '1'..'6'
 ==============================================================================}
unit GE5508B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Db,
      Qrctrls, QuickRpt, ExtCtrls,  
    ADODB;

type
  TGE5508R0 = class(TForm)
    CDSet1: TADOQuery;
    CDSet1ASSETCLS: TStringField;
    CDSet1MTRCD: TStringField;
    CDSet1MTRSUBCD: TStringField;
    CDSet1MTRNMKOR: TStringField;
    CDSet1SZ: TStringField;
    CDSet1FRMCLS: TStringField;
    CDSet1ACCTCD: TStringField;
    CDSet1DRUGCLS: TStringField;
    CDSet1DRUGMGTCLS: TStringField;
    CDSet1UNT: TStringField;
    CDSet1DTE: TStringField;
    CDSet1MONTH: TStringField;
    CDSet1BMSTCKQTY: TBCDField;
    CDSet1PUTINQTY: TBCDField;
    CDSet1TOUTQTY: TBCDField;
    CDSet1BACKPUTINQTY: TBCDField;
    CDSet1BACKPOUTQTY: TBCDField;
    CDSet1BADQTY: TBCDField;
    CDSet1BEFQTY: TBCDField;
    QuickRep1: TQuickRep;
    PageHeaderBand2: TQRBand;
    QRShape2: TQRShape;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    QRLabel17: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel10: TQRLabel;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    DetailBand2: TQRBand;
    PageFooterBand2: TQRBand;
    QRGroup3: TQRGroup;
    QRBand3: TQRBand;
    QRGroup4: TQRGroup;
    QRBand4: TQRBand;
    QRLabel5: TQRLabel;
    QRDBText14: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText10: TQRDBText;
    QRLabel13: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr2: TQRExpr;
    QRDBText12: TQRDBText;
    QRExpr9: TQRExpr;
    QRLabel20: TQRLabel;
    QRDBText11: TQRDBText;
    QRLabel6: TQRLabel;
    QRExpr3: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRLabel12: TQRLabel;
    QRLabel31: TQRLabel;
    QRLabel32: TQRLabel;
    QRLabel33: TQRLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure QRBand3AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure DetailBand2BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure QRBand4BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE5508R0: TGE5508R0;
  A1,A2,A3,A4 : Double;

implementation

uses
   DBT0;

{$R *.DFM}

procedure TGE5508R0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action   := Cafree;
  GE5508R0 := nil;

end;

procedure TGE5508R0.QRBand3AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
     QRExpr3.Reset;
     QRExpr5.Reset;
     QRExpr6.Reset;
   A1 := 0;
   A2 := 0;
   A3 := 0;
   A4 := 0;
end;

procedure TGE5508R0.DetailBand2BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  QRDBText11.Enabled := (QRDBText6.DataSet.FieldByName('DTE').AsString <> '불출 수량');
     A1 := A1 + CDSet1.FieldByName('PUTINQTY').AsInteger;
     A2 := A2 + CDSet1.FieldByName('BACKPUTINQTY').AsInteger;
     A3 := A3 + CDSet1.FieldByName('TOUTQTY').AsInteger;
end;

procedure TGE5508R0.FormCreate(Sender: TObject);
begin
   A1 := 0;
   A2 := 0;
   A3 := 0;
   A4 := 0;
end;

procedure TGE5508R0.QRBand4BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
   QRLabel31.Caption := FormatFloat('##,##0',A1);
   QRLabel32.Caption := FormatFloat('##,##0',A2);
   QRLabel33.Caption := FormatFloat('##,##0',A3);
end;

end.

