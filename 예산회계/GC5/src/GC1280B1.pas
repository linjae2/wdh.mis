unit GC1280B1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, myDialogs,
  QuickRpt, Db,  Qrctrls, StdCtrls, ExtCtrls,Mask, ADODB;

type
  TGC1280R1 = class(TForm)
    QuickRep1: TQuickRep;
    DetailBand1: TQRBand;
    PageFooterBand1: TQRBand;
    QRGroup1: TQRGroup;
    QRBand2: TQRBand;
    QRShape1: TQRShape;
    QRLabel5: TQRLabel;
    QRSysData1: TQRSysData;
    QRLabel8: TQRLabel;
    qrlbl_page: TQRLabel;
    QRGroup2: TQRGroup;
    QRBand1: TQRBand;
    QRLabel10: TQRLabel;
    QRLabel13: TQRLabel;
    qrlbl_term: TQRLabel;
    QRBand3: TQRBand;
    qrlbl_title: TQRLabel;
    qrColumnBand: TQRBand;
    QRShape2: TQRShape;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRSysData2: TQRSysData;
    QRLabel27: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel31: TQRLabel;
    QRLabel33: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabel35: TQRLabel;
    QRLabel36: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel37: TQRLabel;
    QRLabel38: TQRLabel;
    QRLabel39: TQRLabel;
    QRLabel40: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText12: TQRDBText;
    Label1: TLabel;
    QRLabel29: TQRLabel;
    QRDBText8: TQRDBText;
    QRDBText13: TQRDBText;
    QRLabel4: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRDBText14: TQRDBText;
    QRDBText15: TQRDBText;
    QRLabel14: TQRLabel;
    QRExpr4: TQRExpr;
    CDSet_gcslnpyt: TADOQuery;
    StringField1: TStringField;
    StringField2: TStringField;
    StringField3: TStringField;
    StringField4: TStringField;
    StringField5: TStringField;
    StringField6: TStringField;
    BCDField1: TBCDField;
    BCDField2: TBCDField;
    StringField7: TStringField;
    StringField8: TStringField;
    StringField9: TStringField;
    StringField10: TStringField;
    procedure QRBand2AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure qrlbl_pagePrint(sender: TObject; var Value: String);
    procedure QRGroup1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QRLabel31Print(sender: TObject; var Value: String);
    procedure QRBand3BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure qrColumnBandBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure QRBand2BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure QRExpr3Print(sender: TObject; var Value: String);
  private
    { Private declarations }
    f_oldAcct   : String;
    f_og_mony   : Double;
  public
    { Public declarations }
  end;

var
  GC1280R1: TGC1280R1;

implementation

uses GC7DMT, GCCommon;

{$R *.DFM}

procedure TGC1280R1.QRBand2AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  if not CDSet_gcslnpyt.Eof then QuickRep1.NewPage;
end;

procedure TGC1280R1.qrlbl_pagePrint(sender: TObject; var Value: String);
begin
  // 페이지는 Group1(계정과목별)에 따라서 증가해야함-계산해서 보여줌
  qrlbl_page.Tag := qrlbl_page.Tag + 1;
  Value := Format('%d', [qrlbl_page.Tag]);
end;

procedure TGC1280R1.QRGroup1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  // 계정과목 그룹헤더
  if (f_OldAcct <> '') or (qrlbl_Page.Tag <= 1 ) then begin
    if CDSet_gcslnpyt.FieldByName('acct_cd').AsString <> f_OldAcct then begin
      f_OldAcct := CDSet_gcslnpyt.FieldByName('acct_cd').AsString;
    end;
  end;

  //컬럼 헤더 출력했으면 그룹헤더 출력하지 않음
  if qrlbl_Page.Tag > 1  then begin
    PrintBand := False;
    Exit;
  end;
end;

procedure TGC1280R1.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  QRBand2.Height  := 0;
  QRGroup2.Height := 0;
  qrlbl_page.Tag  := 0;
  f_og_mony       := 0;
  qrColumnBand.Enabled := True;  //컬럼헤더 출력함..
end;

procedure TGC1280R1.QRLabel31Print(sender: TObject; var Value: String);
begin
  Value := qrlbl_Term.Caption;
end;

procedure TGC1280R1.QRBand3BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  // 페이지헤더
  PageFooterBand1.Enabled := True;
end;

procedure TGC1280R1.qrColumnBandBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  // 컬럼헤더
  if (f_OldAcct = '') or (qrlbl_page.Tag = 0)  then PrintBand := False
  else PrintBand := True;
end;

procedure TGC1280R1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TGC1280R1.QRBand2BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  qrlbl_page.Tag :=  0;
end;

procedure TGC1280R1.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if CDSet_gcslnpyt.FieldByName('og_dte').AsString <> '' then
    f_og_mony := f_og_mony + CDSet_gcslnpyt.FieldByName('sac_mony').AsFloat;
end;

procedure TGC1280R1.QRBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  f_og_mony := 0;
end;

procedure TGC1280R1.QRExpr3Print(sender: TObject; var Value: String);
begin
  Value := FormatFloat('#,##0', f_og_mony);
end;

end.




