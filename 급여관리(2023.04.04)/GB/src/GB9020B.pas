unit GB9020B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db,  ADODB;

type
  TGB9020R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRShape2: TQRShape;
    QRLabel14: TQRLabel;
    qrlb_YYYY: TQRLabel;
    DetailBand1: TQRBand;
    qrdbtx_Id: TQRDBText;
    qrdbtx_Nm: TQRDBText;
    qrdbtx_Ssn: TQRDBText;
    qrdbtx_Jobtype_Cd: TQRDBText;
    QRExpr_Cnt1: TQRExpr;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRShape3: TQRShape;
    QRShape1: TQRShape;
    PageFooterBand1: TQRBand;
    QRLabel18: TQRLabel;
    QRShape4: TQRShape;
    qrlb_Date: TQRLabel;
    qrlb_Page: TQRLabel;
    QRSysData_Page: TQRSysData;
    qrlb_Sysdate: TQRLabel;
    QRLabel2: TQRLabel;
    qrlb_Sequence: TQRLabel;
    lblTitle: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    SummaryBand1: TQRBand;
    QRLabel12: TQRLabel;
    QRDBText14: TQRDBText;
    QRDBText15: TQRDBText;
    QRDBText16: TQRDBText;
    QRDBText18: TQRDBText;
    QRDBText21: TQRDBText;
    QRDBText24: TQRDBText;
    QRDBText25: TQRDBText;
    QRDBText26: TQRDBText;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr8: TQRExpr;
    QRExpr11: TQRExpr;
    QRExpr12: TQRExpr;
    QRExpr13: TQRExpr;
    CDSet_Report: TADOQuery;
    QRLabel9: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel15: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr3: TQRExpr;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure qrdbtx_SsnPrint(sender: TObject; var Value: String);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB9020R: TGB9020R;

implementation

uses GBDMT, GB9020T;

{$R *.DFM}

procedure TGB9020R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TGB9020R.qrdbtx_SsnPrint(sender: TObject; var Value: String);
begin
   Value := Copy(CDSet_Report.FieldByName('SSN').AsString,1,6) + '-' +
            Copy(CDSet_Report.FieldByName('SSN').AsString,7,7);
end;

end.
