unit GB2552B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db, DBClient, ADODB;

type
  TGB2552R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel3: TQRLabel;
    QRLabel12: TQRLabel;
    DetailBand1: TQRBand;
    QRDBText1: TQRDBText;
    qrdbtx_New_Pystep: TQRDBText;
    QRDBText2: TQRDBText;
    SummaryBand1: TQRBand;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText7: TQRDBText;
    QRExpr1: TQRExpr;
    QRLabel20: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    PageFooterBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRShape5: TQRShape;
    QRShape2: TQRShape;
    QRLabel2: TQRLabel;
    QRShape3: TQRShape;
    QRShape1: TQRShape;
    QRLabel4: TQRLabel;
    qrlb_Date: TQRLabel;
    qrlb_Page: TQRLabel;
    QRSysData_Page: TQRSysData;
    qrlb_Sysdate: TQRLabel;
    QRLabel6: TQRLabel;
    QRGroup1: TQRGroup;
    QRBand1: TQRBand;
    QRLabel13: TQRLabel;
    qrlb_Sequence: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel10: TQRLabel;
    QRExpr3: TQRExpr;
    QRShape4: TQRShape;
    QRShape6: TQRShape;
    QRLabel5: TQRLabel;
    QRExpr2: TQRExpr;
    QRShape7: TQRShape;
    QRShape8: TQRShape;
    QRDBText3: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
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
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB2552R: TGB2552R;

implementation

uses GBDMT;

{$R *.DFM}

procedure TGB2552R.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  QRGroup1.Height := 0;
end;

procedure TGB2552R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TGB2552R.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
     if GBDMS.CDSet_Bank1.Active = True then GBDMS.CDSet_Bank1.Active := False;
end;

procedure TGB2552R.FormShow(Sender: TObject);
begin
          if GBDMS.CDSet_Bank1.Active = False then GBDMS.CDSet_Bank1.Active := True;
end;

end.
