{==============================================================================
   화일이름 : GE4620B0.PAS
   작 성 일 : 2002년 04월 19일
   작 성 자 :
   화일설명 : 구매/재고 장비별 재고 현황
              물품코드에 장비번호가 SET된 내용에 대해 관리
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE4620B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db,      
    ADODB;

type
  TGE4620R0 = class(TForm)
    DS_4620: TDataSource;
    CDSet_4620: TADOQuery;
    CDSet_4620A_ASSET_CLS: TStringField;
    CDSet_4620A_MTR_CD: TStringField;
    CDSet_4620A_MTR_SUBCD: TStringField;
    CDSet_4620A_MTR_NM_KOR: TStringField;
    CDSet_4620A_SZ: TStringField;
    CDSet_4620A_UNT: TStringField;
    CDSet_4620A_ACCT_CD: TStringField;
    CDSet_4620A_POSI_CD: TStringField;
    CDSet_4620A_EQUIP_MGTNO: TStringField;
    CDSet_4620B_T_STCK: TFloatField;
    CDSet_4620B_T_STCK_MONY: TFloatField;
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel8: TQRLabel;
    QRSysData3: TQRSysData;
    QRLabel17: TQRLabel;
    QRDBT1: TQRDBText;
    QRLb10: TQRLabel;
    QRLb9: TQRLabel;
    QRLabel3: TQRLabel;
    TitleBand1: TQRBand;
    QRLabel9: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel10: TQRLabel;
    QRBand0: TQRBand;
    QRDBT3: TQRDBText;
    QRDBT4: TQRDBText;
    QRDBT5: TQRDBText;
    QRDBT6: TQRDBText;
    QRDBT7: TQRDBText;
    QRDBT8: TQRDBText;
    QRDBT11: TQRDBText;
    QRDBText1: TQRDBText;
    QRExpr1: TQRExpr;
    QRGroup1: TQRGroup;
    QRBand1: TQRBand;
    QRLb1_1: TQRLabel;
    QRExpr6: TQRExpr;
    QRBand4: TQRBand;
    procedure FormCreate(Sender: TObject);
    procedure QRDBT4Print(sender: TObject; var Value: String);
    procedure QRBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4620R0: TGE4620R0;

implementation

uses GE4620T0, DBT1, DBT0;

{$R *.DFM}

procedure TGE4620R0.FormCreate(Sender: TObject);
begin
   QRGroup1.Height := 0; // 물품 별
end;

procedure TGE4620R0.QRDBT4Print(sender: TObject; var Value: String);
begin
  if Value = '01' then Value := '';
end;

procedure TGE4620R0.QRBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  QRExpr1.Reset;
end;

end.
