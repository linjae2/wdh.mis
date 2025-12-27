unit GE5404B0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, QRCtrls, DB, ADODB, QuickRpt, ExtCtrls;

type
  TGE5404R0 = class(TForm)
    QuickRep1: TQuickRep;
    qrGroup1: TQRGroup;
    DetailBand1: TQRBand;
    qrFooter1: TQRBand;
    QRLabel2: TQRLabel;
    CDSet1: TADOQuery;
    CDSet1WARD_CD: TStringField;
    CDSet1MTR_CD: TStringField;
    CDSet1MTR_NM_KOR: TStringField;
    CDSet1SZ: TStringField;
    CDSet1UNT: TStringField;
    CDSet1STCK_QTY: TBCDField;
    CDSet1LST_PRC: TBCDField;
    CDSet1STCK_MONY: TBCDField;
    QRDBText1: TQRDBText;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRShape1: TQRShape;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRLabel10: TQRLabel;
    QRExpr1: TQRExpr;
    QRLabel11: TQRLabel;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    SummaryBand1: TQRBand;
    QRLabel12: TQRLabel;
    QRExpr4: TQRExpr;
    QRLabel13: TQRLabel;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    CDSet1DEPT_NM: TStringField;
    QRDBText8: TQRDBText;
    QRLabel16: TQRLabel;
    qrlblDTE: TQRLabel;
    lblNo: TQRLabel;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel14: TQRLabel;
    QRSysData2: TQRSysData;
    QRLabel15: TQRLabel;
    QRSysData3: TQRSysData;
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure qrFooter1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
  private
    { Private declarations }
    giCnt : Integer;
  public
    { Public declarations }
  end;

var
  GE5404R0: TGE5404R0;

implementation

uses DBT0;

{$R *.dfm}

procedure TGE5404R0.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
   giCnt := 0;
end;

procedure TGE5404R0.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
   Inc(giCnt);
   lblNo.Caption := IntToStr(giCnt);   
end;

procedure TGE5404R0.qrFooter1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  giCnt := 0;
  if QuickRep1.RecordNumber < CDSet1.RecordCount then
     QuickRep1.NewPage ;
end;

end.
