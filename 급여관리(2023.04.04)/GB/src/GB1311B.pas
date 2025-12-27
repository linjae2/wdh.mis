unit GB1311B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, ADODB, DB;

type
  TGB1311R = class(TForm)
    DS1: TDataSource;
    CDSet1: TADOQuery;
    CDSet1JOBTYPE1_CD: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1JOBTYPE_NM: TStringField;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1SSN: TStringField;
    CDSet1NEW_PYSTEP: TStringField;
    CDSet1IN_HOSPI_DT: TStringField;
    CDSet1PY_BOOK_1: TStringField;
    CDSet1TEACH_MN: TBCDField;
    CDSet1NPEN_MONY: TBCDField;
    CDSet1TEEN_FEE: TBCDField;
    CDSet1UNIV_FEE: TBCDField;
    CDSet1SERIALNO: TBCDField;
    CDSet1Lu_CostUntNm: TStringField;
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRShape2: TQRShape;
    QRLabel14: TQRLabel;
    QRLabel1: TQRLabel;
    qrlb_Y_M: TQRLabel;
    QRLabel2: TQRLabel;
    qrlb_Sequence: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel21: TQRLabel;
    qrlb_Date: TQRLabel;
    qrlb_Page: TQRLabel;
    QRShape1: TQRShape;
    QRLabel9: TQRLabel;
    QRLabel56: TQRLabel;
    QRLabel57: TQRLabel;
    QRLabel62: TQRLabel;
    QRLabel63: TQRLabel;
    QRShape3: TQRShape;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel16: TQRLabel;
    QRSysData_Page: TQRSysData;
    qrlb_Sysdate: TQRLabel;
    PageFooterBand1: TQRBand;
    QRLabel18: TQRLabel;
    QRShape5: TQRShape;
    DetailBand1: TQRBand;
    QRDBText2: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    SummaryBand1: TQRBand;
    QRShape4: TQRShape;
    QRExpr1: TQRExpr;
    QRLabel10: TQRLabel;
    QRShape6: TQRShape;
    QRExpr2: TQRExpr;
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB1311R: TGB1311R;

implementation

uses GBDMT;


{$R *.DFM}

procedure TGB1311R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

end.
