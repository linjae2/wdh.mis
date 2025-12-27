unit GE4101B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  QuickRpt, Qrctrls, ExtCtrls, Db,     ADODB ;

type
  TGE4101R0 = class(TForm)
    QuickRep1: TQuickRep;
    PageHeader: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    TitleBand1: TQRBand;
    QRShape1: TQRShape;
    QRLabel9: TQRLabel;
    QRShape2: TQRShape;
    QRShape5: TQRShape;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRShape4: TQRShape;
    QRShape29: TQRShape;
    QRShape37: TQRShape;
    QRShape38: TQRShape;
    QRShape43: TQRShape;
    QRShape82: TQRShape;
    QRShape10: TQRShape;
    QRShape11: TQRShape;
    QRLabel4: TQRLabel;
    QRShape12: TQRShape;
    QRShape13: TQRShape;
    QRShape14: TQRShape;
    QRShape24: TQRShape;
    QRShape25: TQRShape;
    QRShape26: TQRShape;
    QRShape27: TQRShape;
    QRShape15: TQRShape;
    QRShape30: TQRShape;
    QRShape31: TQRShape;
    QRShape32: TQRShape;
    QRLabel5: TQRLabel;
    QRShape34: TQRShape;
    QRShape35: TQRShape;
    QRShape36: TQRShape;
    QRShape39: TQRShape;
    QRShape40: TQRShape;
    QRShape41: TQRShape;
    QRShape42: TQRShape;
    QRShape44: TQRShape;
    QRShape45: TQRShape;
    QRShape46: TQRShape;
    QRShape33: TQRShape;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel31: TQRLabel;
    QRLabel32: TQRLabel;
    QRLabel33: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabel35: TQRLabel;
    QRLabel36: TQRLabel;
    QRLabel37: TQRLabel;
    QRLabel38: TQRLabel;
    QRLabel39: TQRLabel;
    QRLabel40: TQRLabel;
    QRShape9: TQRShape;
    QRShape28: TQRShape;
    QRShape3: TQRShape;
    QRShape6: TQRShape;
    QRShape7: TQRShape;
    QRLabel3: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel46: TQRLabel;
    QRLabel50: TQRLabel;
    QRLabel51: TQRLabel;
    QRLabel52: TQRLabel;
    QRBand1: TQRBand;
    QRLabel57: TQRLabel;
    QRLb4: TQRLabel;
    QRDBT1: TQRDBText;
    QRDBT2: TQRDBText;
    QRDBT3: TQRDBText;
    QRDBT4: TQRDBText;
    QRDBT5: TQRDBText;
    QRDBT6: TQRDBText;
    QRDBT7: TQRDBText;
    QRDBT8: TQRDBText;
    QRSysData1: TQRSysData;
    QRDBT9: TQRDBText;
    QRDBT10: TQRDBText;
    QRDBT11: TQRDBText;
    QRDBT12: TQRDBText;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRBand2: TQRBand;
    QRShape18: TQRShape;
    QRLabel10: TQRLabel;
    QRShape19: TQRShape;
    QRLabel53: TQRLabel;
    QRBand3: TQRBand;
    QRLabel49: TQRLabel;
    QRShape16: TQRShape;
    QRShape48: TQRShape;
    QRShape49: TQRShape;
    QRShape50: TQRShape;
    QRShape51: TQRShape;
    QRShape52: TQRShape;
    QRShape53: TQRShape;
    QRShape54: TQRShape;
    QRShape55: TQRShape;
    QRLabel41: TQRLabel;
    QRLabel42: TQRLabel;
    QRLabel43: TQRLabel;
    QRLabel44: TQRLabel;
    QRShape56: TQRShape;
    QRLabel45: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel47: TQRLabel;
    QRLabel48: TQRLabel;
    QRShape8: TQRShape;
    QRShape17: TQRShape;
    CDSet1: TADOQuery;
    CDSet1PUTIN_DTE: TStringField;
    CDSet1ACCT_CD: TStringField;
    CDSet1MTR_CD: TStringField;
    CDSet1LINE_NO: TIntegerField;
    CDSet1EDI_NO: TStringField;
    CDSet1MTR_NM_KOR: TStringField;
    CDSet1MTR_NM_ENG2: TStringField;
    CDSet1SZ: TStringField;
    CDSet1UNT: TStringField;
    CDSet1CASE_UNT: TStringField;
    CDSet1QTY: TBCDField;
    CDSet1CONV_QTY: TBCDField;
    CDSet1PRC: TBCDField;
    CDSet1MONY: TBCDField;
    CDSet1TOT_MONY: TBCDField;
    CDSet1SUB_DOC_NO: TStringField;
    CDSet1IN_NO: TStringField;
    CDSet1SUM09: TBCDField;
    CDSet1SUM01: TBCDField;
    CDSet1VENDOR_CD: TStringField;
    CDSet1VENDOR_NM: TStringField;
    CDSet1ADDR: TStringField;
    CDSet1BIZSNO: TStringField;
    CDSet1PHONE: TStringField;
    CDSet1PRESI: TStringField;
    CDSet1ACCNO: TStringField;
    procedure FormCreate(Sender: TObject);
    procedure PageHeaderAfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QRBand3AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4101R0: TGE4101R0;

implementation

uses DBT0, GE4106T0, GEFunc;

{$R *.DFM}

procedure TGE4101R0.FormCreate(Sender: TObject);
var
rv :String;
BIZSNO :String;
PRESI :String;
ADDR :String;
PHONE1 :String;
date :String;

begin

   PageHeader.Enabled := True;
//   showmessage(CDSet1.fieldByName('PUTIN_DTE').AsString);
//   date := CDSet1.fieldByName('PUTIN_DTE').AsString;
//   rv := BizInfo(date, BIZSNO, PRESI, ADDR, PHONE1);
//   showmessage(BIZSNO);
//   QRLabel19.Caption := BIZSNO;

end;

procedure TGE4101R0.PageHeaderAfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
   QRBand2.Enabled := True;
   QRBand3.Enabled := True;
end;

procedure TGE4101R0.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
   QRBand2.Enabled := False;
end;

procedure TGE4101R0.QRBand3AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  QRBand3.Enabled := False;
end;

end.
