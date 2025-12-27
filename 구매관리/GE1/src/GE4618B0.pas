//--------------------------------------------------------------------------------//
//  Form Id     : GE4618R0
//  Description : 복수지정품목의 사용현황 출력
//  Remark      : 선정제조회사의 선정여부가 y인 자료 중 물품코드 갯수가 1보다 큰 자료(n건)
//  DATE        : 1999. 9.15
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE4618B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db,      
    ADODB;

type
  TGE4618R0 = class(TForm)
    CDSet_Makers: TADOQuery;
    CDSet_MakersASSET_CLS: TStringField;
    CDSet_MakersMTR_CD: TStringField;
    CDSet_MakersMTR_SUBCD: TStringField;
    CDSet_MakersMTR_NM_KOR: TStringField;
    CDSet_MakersMTR_NM_ENG2: TStringField;
    CDSet_MakersSZ: TStringField;
    CDSet_MakersUNT: TStringField;
    CDSet_MakersACCT_CD: TStringField;
    CDSet_MakersMAKER_NM: TStringField;
    CDSet_MakersAVE_PRC: TFloatField;
    CDSet_MakersTOUT_QTY: TFloatField;
    CDSet_MakersTOUT_MONY: TFloatField;
    CDSet_MakersDTE: TStringField;
    CDSet_MakersMONTH: TStringField;
    CDSet_MakersNAT_YN: TStringField;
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
    QRLabel10: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    DetailBand1: TQRBand;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRExpr3: TQRExpr;
    QRGroup1: TQRGroup;
    QRBand1: TQRBand;
    QRLabel11: TQRLabel;
    QRDBText1: TQRDBText;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRBand2: TQRBand;
    QRLabel19: TQRLabel;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    procedure QRLabel20Print(sender: TObject; var Value: String);
    procedure QRLabel21Print(sender: TObject; var Value: String);
    procedure QRLabel22Print(sender: TObject; var Value: String);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4618R0: TGE4618R0;

implementation

uses DBT1, GE4618T0, DBT0;

{$R *.DFM}

procedure TGE4618R0.QRLabel20Print(sender: TObject; var Value: String);
begin
  Value := GE4618S0.Combx_MgtDept.Text + '  '+ GE4618S0.stx_MgtDeptNm.Caption;
end;

procedure TGE4618R0.QRLabel21Print(sender: TObject; var Value: String);
begin
  Value := Copy(DateToStr(GE4618S0.DTP1.Date),1,7) + ' ~ ' + Copy(DateToStr(GE4618S0.DTP2.Date),1,7);
end;

procedure TGE4618R0.QRLabel22Print(sender: TObject; var Value: String);
begin
  Value := GE4618S0.ed_ACCT_CD_F.Text + ' ~ ' + GE4618S0.ed_ACCT_CD_T.Text;
end;

end.
