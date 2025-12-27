unit GB2531B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db, DBClient,  ADODB;


type
  TGB2531R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel14: TQRLabel;
    DS1: TDataSource;
    QRShape2: TQRShape;
    QRLabel1: TQRLabel;
    qrlb_Y_M: TQRLabel;
    QRShape3: TQRShape;
    QRShape1: TQRShape;
    qrlb_Date: TQRLabel;
    qrlb_Page: TQRLabel;
    QRSysData_Page: TQRSysData;
    qrlb_Sysdate: TQRLabel;
    QRLabel2: TQRLabel;
    qrlb_Sequence: TQRLabel;
    DetailBand1: TQRBand;
    PageFooterBand1: TQRBand;
    QRLabel18: TQRLabel;
    QRShape4: TQRShape;
    SummaryBand1: TQRBand;
    qrexpr_GrandTotal: TQRExpr;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel63: TQRLabel;
    qrdbtx_Id: TQRDBText;
    qrdbtx_Nm: TQRDBText;
    qrdbtx_Ssn: TQRDBText;
    qrdbtx_Jobtype_Cd: TQRDBText;
    QRDBText3: TQRDBText;
    qrdbtx_Cost_Unt_Nm: TQRDBText;
    QRDBText52: TQRDBText;
    qrdbtx_New_Pystep: TQRDBText;
    QRDBText1: TQRDBText;
    QRExpr1: TQRExpr;
    qrdbtx_LuJobNm: TQRDBText;
    qrexpr_Total: TQRExpr;
    QRLabel11: TQRLabel;
    CDSet1: TADOQuery;
    CDSet1Lu_CostUntNm: TStringField;
    CDSet1Lu_BnkNm: TStringField;
    CDSet1Lu_JobNm: TStringField;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1JOBTYPE1_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1NEW_PYSTEP: TStringField;
    CDSet1OLD_PYSTEP: TStringField;
    CDSet1CU_DUTY_CD: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1IN_HOSPI_DT: TStringField;
    CDSet1PY_BNK_CD1: TStringField;
    CDSet1PY_BOOK_1: TStringField;
    CDSet1ONWTCH_MN: TFloatField;
    CDSet1PY_T_SUM: TFloatField;
    CDSet1NETINCOM: TFloatField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB2531R: TGB2531R;

implementation

uses GBDMT;

{$R *.DFM}

procedure TGB2531R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

end.
