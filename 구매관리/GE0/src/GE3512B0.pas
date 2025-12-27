//--------------------------------------------------------------------------------//
//  Form Id     : GE3512R0
//  Description : 구매 출력관리 미 계약 명세 출력
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 3, 10
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE3512B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db,     ADODB;

type
  TGE3512R0 = class(TForm)
    CDS_P: TADOQuery;
    QuickRep1: TQuickRep;
    DetailBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    SummaryBand1: TQRBand;
    QRLabel20: TQRLabel;
    QRExpr1: TQRExpr;
    QRLabel12: TQRLabel;
    QRBand1: TQRBand;
    QRLabel6: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel13: TQRLabel;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    CDS_PA_DEPT_CD: TStringField;
    CDS_PA_ACCT_CD: TStringField;
    CDS_PA_AUTH_QTY: TFloatField;
    CDS_PB_ACPTNO: TStringField;
    CDS_PB_ACPT_DTE: TStringField;
    CDS_PC_MTR_NM_KOR: TStringField;
    CDS_PC_SZ: TStringField;
    CDS_PD_DEPT_NM: TStringField;
    CDS_PA_MTR_CD: TStringField;
    CDS_PA_MONY: TFloatField;
    procedure QRLabel4Print(sender: TObject; var Value: String);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE3512R0: TGE3512R0;

implementation

uses GE3512T0, DBT2, DBT0;

{$R *.DFM}

procedure TGE3512R0.QRLabel4Print(sender: TObject; var Value: String);
begin
//  Value := GE3512S0.ComboBxAcct.Text;
end;

end.
