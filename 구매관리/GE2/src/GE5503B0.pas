//--------------------------------------------------------------------------------//
//  Form Id     : GE5503R0
//  Description :  사용부서 물품 반납 명세 출력
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        :
//  AUTHOR      : 
//--------------------------------------------------------------------------------//
unit GE5503B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Db,
      Qrctrls, QuickRpt, ExtCtrls,  
    ADODB;

type
  TGE5503R0 = class(TForm)
    CDOut: TADOQuery;
    CDOutBackNum: TStringField;
    CDOutA_RECE_DEPT_CD: TStringField;
    CDOutA_TOUT_DTE: TStringField;
    CDOutA_BACK_RSN: TStringField;
    CDOutB_ASSET_CLS: TStringField;
    CDOutB_MTR_CD: TStringField;
    CDOutB_MTR_SUBCD: TStringField;
    CDOutB_QTY: TBCDField;
    CDOutC_MTR_NM_KOR: TStringField;
    CDOutC_SZ: TStringField;
    CDOutC_UNT: TStringField;
    CDOutD_AVE_PRC: TBCDField;
    CDOutTotMony: TBCDField;
    CDOutE_DEPT_NM: TStringField;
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
    QRShape1: TQRShape;
    QRLabel9: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel6: TQRLabel;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRLabel19: TQRLabel;
    QRDBText2: TQRDBText;
    QRDBText1: TQRDBText;
    QRDBText13: TQRDBText;
    DetailBand1: TQRBand;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText7: TQRDBText;
    SummaryBand1: TQRBand;
    QRLabel20: TQRLabel;
    QRGroup1: TQRGroup;
    QRBand1: TQRBand;
    QRExpr3: TQRExpr;
    QRLabel10: TQRLabel;
    QRExpr2: TQRExpr;
    QRLabel16: TQRLabel;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE5503R0: TGE5503R0;

implementation

uses
   DBT0;

{$R *.DFM}

procedure TGE5503R0.FormCreate(Sender: TObject);
begin
   QRGroup1.Height := 0;
end;

end.
