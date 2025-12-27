{==============================================================================
   화일이름 : GE4623B0.PAS
   작 성 일 :     년   월   일
   작 성 자 :
   화일설명 : 구매/재고 재고 결산관리 년도별 월별 신규물품 명세 물품
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE4623B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Qrctrls,
  quickrpt, ExtCtrls, Db,      
    ADODB;

type
  TGE4623R0 = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    DetailBand1: TQRBand;
    SummaryBand1: TQRBand;
    QRLabel12: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel17: TQRLabel;
    QRShape1: TQRShape;
    PageFooterBand1: TQRBand;
    QRLabel20: TQRLabel;
    QRExpr2: TQRExpr;
    QRExpr4: TQRExpr;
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
    QRLabel22: TQRLabel;
    QRDBText12: TQRDBText;
    QRGroup1: TQRGroup;
    QRBand1: TQRBand;
    QRShape2: TQRShape;
    QRLabel23: TQRLabel;
    QRDBText13: TQRDBText;
    QRLabel19: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr3: TQRExpr;
    CDSet1: TADOQuery;
    CDSet1A_ASSET_CLS: TStringField;
    CDSet1A_MTR_CD: TStringField;
    CDSet1A_MTR_SUBCD: TStringField;
    CDSet1MONTH: TStringField;
    CDSet1A_FST_PUTIN_DTE: TStringField;
    CDSet1A_FST_TOUT_DTE: TStringField;
    CDSet1B_MTR_NM_KOR: TStringField;
    CDSet1B_SZ: TStringField;
    CDSet1B_UNT: TStringField;
    CDSet1B_REQ_PERS_NO: TStringField;
    CDSet1B_FRM_CLS: TStringField;
    CDSet1B_LST_PRC: TFloatField;
    CDSet1C_VENDOR_NM: TStringField;
    CDSet1C_MAKER_NM: TStringField;
    procedure DetailBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure PageFooterBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    bIsData : Boolean;
  public
    { Public declarations }
  end;

var
  GE4623R0: TGE4623R0;

implementation

uses
   DBT3, DBT1, DBT0;

{$R *.DFM}

procedure TGE4623R0.DetailBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
   bIsData := (QuickRep1.RecordNumber <> QuickRep1.RecordCount);
end;

procedure TGE4623R0.PageFooterBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
//   QRLabel21.Enabled := bIsData;
//   QRExpr5.Enabled   := bIsData;
//   QRExpr6.Enabled   := bIsData;
end;

procedure TGE4623R0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := Cafree;
  GE4623R0 := nil;
end;

end.
