unit GB2561B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db, ADODB;

type
  TGB2561R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRShape2: TQRShape;
    QRLabel14: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    qrlb_Y_M: TQRLabel;
    DetailBand1: TQRBand;
    qrdbtx_Id: TQRDBText;
    qrdbtx_Nm: TQRDBText;
    qrdbtx_Pymt_Bon: TQRDBText;
    qrdbtx_New_Pystep: TQRDBText;
    qrdbtx_Posrk_Cd: TQRDBText;
    qudbtx_Unfee_Ded: TQRDBText;
    PageFooterBand1: TQRBand;
    QRLabel18: TQRLabel;
    DS1: TDataSource;
    QRDBText1: TQRDBText;
    qrlb_Date: TQRLabel;
    qrlb_Page: TQRLabel;
    QRSysData_Page: TQRSysData;
    qrlb_Sysdate: TQRLabel;
    QRShape4: TQRShape;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRDBText2: TQRDBText;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel16: TQRLabel;
    QRShape3: TQRShape;
    QRShape1: TQRShape;
    qrlb_Sequence: TQRLabel;
    SummaryBand1: TQRBand;
    QRLabel12: TQRLabel;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    CDSet1: TADOQuery;
    CDSet1Lu_CostNm: TStringField;
    CDSet1Lu_JobNm: TStringField;
    CDSet1ID: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1JOBTYPE1_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1NEW_PYSTEP: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1IN_HOSPI_DT: TStringField;
    CDSet1PYMT_BON: TFloatField;
    CDSet1UNFEE_DED: TFloatField;
    CDSet1SERIALNO: TBCDField;
    QRLabel3: TQRLabel;
    QRLabel11: TQRLabel;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    CDSet1PY_BNK_CD1: TStringField;
    CDSet1PY_BOOK_1: TStringField;
    CDSet1Lu_Bank_name: TStringField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB2561R: TGB2561R;

implementation

uses GBDMT;

{$R *.DFM}

procedure TGB2561R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TGB2561R.FormCreate(Sender: TObject);
begin
  if GBDMS.CDSet_Bank1.Active = True then GBDMS.CDSet_Bank1.Active := False;
  if GBDMS.CDSet_Bank1.Active = False then GBDMS.CDSet_Bank1.Active := True;
end;

end.
  