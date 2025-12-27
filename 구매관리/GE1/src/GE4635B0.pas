{==============================================================================
   화일이름 : GE4635B0.PAS
   작 성 일 : 2002 년  월  일
   작 성 자 :
   화일설명 : 구매/재고 재고 출력관리 효능별 물품내역 현황 출력
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE4635B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db,      
    ADODB;

type
  TGE4635R0 = class(TForm)
    CDSet_Effect: TADOQuery;
    CDSet_EffectASSET_CLS: TStringField;
    CDSet_EffectMTR_CD: TStringField;
    CDSet_EffectMTR_SUBCD: TStringField;
    CDSet_EffectMTR_NM_KOR: TStringField;
    CDSet_EffectMTR_NM_ENG2: TStringField;
    CDSet_EffectSZ: TStringField;
    CDSet_EffectUNT: TStringField;
    CDSet_EffectACCT_CD: TStringField;
    CDSet_EffectPUBL_EFT: TStringField;
    CDSet_EffectCODNAME: TStringField;
    CDSet_EffectSNUH_EFT: TStringField;
    CDSet_EffectQTY: TFloatField;
    CDSet_EffectPRC: TFloatField;
    CDSet_EffectMONY: TFloatField;
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRShape2: TQRShape;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel17: TQRLabel;
    DetailBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    SummaryBand1: TQRBand;
    QRLabel16: TQRLabel;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRGroup1: TQRGroup;
    QRLabel18: TQRLabel;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRBand1: TQRBand;
    QRLabel19: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRBand2: TQRBand;
    QRLabel20: TQRLabel;
    procedure QRLabel15Print(sender: TObject; var Value: String);
    procedure QRLabel16Print(sender: TObject; var Value: String);
    procedure QRLabel17Print(sender: TObject; var Value: String);
    procedure QRBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4635R0: TGE4635R0;

implementation

uses DBT1, GE4635T0, DBT0;

{$R *.DFM}

procedure TGE4635R0.QRLabel15Print(sender: TObject; var Value: String);
begin
  Value := GE4635S0.Combx_MgtDept.Text +' '+  GE4635S0.stx_MgtDeptNm.Caption;
end;

procedure TGE4635R0.QRLabel16Print(sender: TObject; var Value: String);
begin
   case GE4635S0.rg_Effect.ItemIndex of
     0 : Value := '보사부 효능';
     1 : Value := 'SNUH 효능';
//     2 : Value := '전 체';
     2 : Value := '보사부 효능';
   end;
end;

procedure TGE4635R0.QRLabel17Print(sender: TObject; var Value: String);
begin
   Value := DateToStr(GE4635S0.dtp_Dte.Date) + ' ~ ' + DateToStr(GE4635S0.dtp_Dte1.Date);
end;

procedure TGE4635R0.QRBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
   QRExpr1.Reset;
   QRExpr2.Reset;
end;

end.
