unit GB2551B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db, DBClient, ADODB;

type
  TGB2551R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel3: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRShape2: TQRShape;
    QRLabel2: TQRLabel;
    QRShape3: TQRShape;
    QRShape1: TQRShape;
    QRLabel4: TQRLabel;
    qrlb_Date: TQRLabel;
    qrlb_Page: TQRLabel;
    QRLabel6: TQRLabel;
    QRSysData_Page: TQRSysData;
    qrlb_Sysdate: TQRLabel;
    QRLabel13: TQRLabel;
    qrlb_Sequence: TQRLabel;
    QRLabel8: TQRLabel;
    QRDBText9: TQRDBText;
    DetailBand1: TQRBand;
    QRDBText1: TQRDBText;
    qrdbtx_New_Pystep: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText7: TQRDBText;
    QRExpr1: TQRExpr;
    QRDBText3: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText8: TQRDBText;
    SummaryBand1: TQRBand;
    QRLabel10: TQRLabel;
    QRExpr3: TQRExpr;
    QRShape4: TQRShape;
    QRShape6: TQRShape;
    PageFooterBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRShape5: TQRShape;
    QRGroup1: TQRGroup;
    QRBand1: TQRBand;
    QRLabel5: TQRLabel;
    QRExpr2: TQRExpr;
    QRShape7: TQRShape;
    QRShape8: TQRShape;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    CDSet1: TADOQuery;
    CDSet1Lu_BnkNm: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1NEW_PYSTEP: TStringField;
    CDSet1BNK_CD: TStringField;
    CDSet1PY_YR: TStringField;
    CDSet1PY_SDT: TStringField;
    CDSet1EDT: TStringField;
    CDSet1CANCEL_DT: TStringField;
    CDSet1MN_PY_MONY: TBCDField;
    CDSet1FUND_MN: TBCDField;
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB2551R: TGB2551R;

implementation

{$R *.DFM}

uses GBDMT;


procedure TGB2551R.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  QRGroup1.Height := 0;
end;

procedure TGB2551R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TGB2551R.FormShow(Sender: TObject);
begin
     if GBDMS.CDSet_Bank1.Active = False then GBDMS.CDSet_Bank1.Active := True;
end;

procedure TGB2551R.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
     if GBDMS.CDSet_Bank1.Active = True then GBDMS.CDSet_Bank1.Active := False;
end;

end.
