unit GB8030B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db, ADODB;

type
  TGB8030R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel3: TQRLabel;
    DetailBand1: TQRBand;
    SummaryBand1: TQRBand;
    qrdbtx_Jobtype_Cd: TQRDBText;
    qrdbtx_Nm: TQRDBText;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText10: TQRDBText;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRLabel15: TQRLabel;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    QRDBText7: TQRDBText;
    QRLabel6: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRShape3: TQRShape;
    QRShape1: TQRShape;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    PageFooterBand1: TQRBand;
    QRLabel18: TQRLabel;
    QRShape4: TQRShape;
    QRShape2: TQRShape;
    QRLabel1: TQRLabel;
    qrlb_Y_M: TQRLabel;
    qrlb_Date: TQRLabel;
    qrlb_Page: TQRLabel;
    QRSysData_Page: TQRSysData;
    qrlb_Sysdate: TQRLabel;
    QRExpr8: TQRExpr;
    QRExpr9: TQRExpr;
    CDSet1: TADOQuery;
    CDSet1INPUT_DEPT: TStringField;
    CDSet1ID: TStringField;
    CDSet1YR_MON: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1NEW_PYSTEP: TStringField;
    CDSet1PY_BOOK_1: TStringField;
    CDSet1PY_BNK_CD1: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1IL_ITM_MN: TFloatField;
    CDSet1ONWATCH1: TIntegerField;
    CDSet1SUK_ITM_MN: TFloatField;
    CDSet1ONWATCH2: TIntegerField;
    CDSet1LuCostUntNm: TStringField;
    CDSet1LuJobNm: TStringField;
    CDSet1LuPosrkNm: TStringField;
    CDSet1LuBnkNm: TStringField;
    CDSet1ONWATCH3: TIntegerField;
    QRExpr10: TQRExpr;
    QRDBText9: TQRDBText;
    QRLabel5: TQRLabel;
    QRExpr11: TQRExpr;
    QRExpr12: TQRExpr;
    CDSet1SUK_ITM_MN2: TCurrencyField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB8030R: TGB8030R;

implementation

uses GB8030T, GADMCOT;

{$R *.DFM}

procedure TGB8030R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action:=caFree;
end;

end.
