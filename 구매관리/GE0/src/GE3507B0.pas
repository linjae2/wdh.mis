//--------------------------------------------------------------------------------//
//  Form Id     : GE3507R0
//  Description : 구매요구관리 구매요구 접수대장 출력
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        :
//  AUTHOR      :
//--------------------------------------------------------------------------------//
unit GE3507B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db,     Grids,
  DBGrids,     ADODB;

type
  TGE3507R0 = class(TForm)
    DS_BuyDemand: TDataSource;
    CDSet_BuyDemand: TADOQuery;
    CDSet_BuyDemandACPT_YEAR: TStringField;
    CDSet_BuyDemandACPT_SEQ: TIntegerField;
    CDSet_BuyDemandA_DEPT_CD: TStringField;
    CDSet_BuyDemandA_BUY_NO: TStringField;
    CDSet_BuyDemandA_ACPT_DTE: TStringField;
    CDSet_BuyDemandA_MTR_CNT: TIntegerField;
    CDSet_BuyDemandA_TOT_MONY: TBCDField;
    CDSet_BuyDemandB_ACCT_CD: TStringField;
    CDSet_BuyDemandB_ASSET_CLS: TStringField;
    CDSet_BuyDemandB_MTR_CD: TStringField;
    CDSet_BuyDemandB_MTR_SUBCD: TStringField;
    CDSet_BuyDemandD_DEPT_NM: TStringField;
    CDSet_BuyDemandC_MTR_NM_KOR: TStringField;
    CDSet_BuyDemandEXP_NM: TStringField;
    CDSet_BuyDemandA_ACPTNO: TStringField;
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRSysData1: TQRSysData;
    QRSysData2: TQRSysData;
    DetailBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText6: TQRDBText;
    QRLabel10: TQRLabel;
    SummaryBand1: TQRBand;
    QRLabel13: TQRLabel;
    QRBand1: TQRBand;
    QRLabel5: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel8: TQRLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE3507R0: TGE3507R0;

implementation

uses GE3507T0, DBT0;

{$R *.DFM}

procedure TGE3507R0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
  GE3507R0 := nil;
end;

end.
