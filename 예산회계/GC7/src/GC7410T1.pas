unit GC7410T1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, myDialogs,
  QuickRpt, Qrctrls, ExtCtrls, Db, DBClient;

type
  TGC7410S1 = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    QRBand3: TQRBand;
    QRBand4: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRBand5: TQRBand;
    QRBand6: TQRBand;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRSysData1: TQRSysData;
    QRSysData2: TQRSysData;
    QRShape2: TQRShape;
    QRLabel11: TQRLabel;
    QRDBText1: TQRDBText;
    QRLabel3: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    QRDBText2: TQRDBText;
    QRDBText12: TQRDBText;
    QRLabel17: TQRLabel;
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
    QRLabel41: TQRLabel;
    QRLabel42: TQRLabel;
    QRLabel43: TQRLabel;
    QRLabel44: TQRLabel;
    QRLabel45: TQRLabel;
    QRLabel46: TQRLabel;
    QRLabel47: TQRLabel;
    QRLabel48: TQRLabel;
    QRLabel49: TQRLabel;
    QRLabel50: TQRLabel;
    QRLabel51: TQRLabel;
    QRLabel52: TQRLabel;
    QRLabel53: TQRLabel;
    QRLabel54: TQRLabel;
    QRLabel55: TQRLabel;
    QRLabel56: TQRLabel;
    QRLabel57: TQRLabel;
    QRLabel58: TQRLabel;
    QRDBText13: TQRDBText;
    CDSET1: TClientDataSet;
    CDSET1MGTNO: TStringField;
    CDSET1ACCT_CD: TStringField;
    CDSET1ACCT_NM: TStringField;
    CDSET1ASSET_OPER_DEPT: TStringField;
    CDSET1ASSET_USE_DEPT: TStringField;
    CDSET1POS_CD: TStringField;
    CDSET1SEQNO: TIntegerField;
    CDSET1MODEL_NM: TStringField;
    CDSET1SZ: TStringField;
    CDSET1ACQ_DTE: TStringField;
    CDSET1MAKER_CD: TStringField;
    CDSET1ASSET_ACQ_CD: TStringField;
    CDSET1ACQ_PRC: TFloatField;
    CDSET1ROOM_NM: TStringField;
    CDSET1lu_dept_cd: TStringField;
    QRDBText14: TQRDBText;
    QRBand7: TQRBand;
    QRLabel59: TQRLabel;
    QRLabel64: TQRLabel;
    QRExpr5: TQRExpr;
    QRLabel65: TQRLabel;
    QRExpr6: TQRExpr;
    CDSET2: TClientDataSet;
    CDSET2cMGTNO: TFloatField;
    CDSET2ACCT_CD: TStringField;
    CDSET2ACCT_NM: TStringField;
    CDSET2ACQ_PRC: TFloatField;
    QuickRep2: TQuickRep;
    QRBand8: TQRBand;
    QRDBText15: TQRDBText;
    QRDBText16: TQRDBText;
    QRDBText17: TQRDBText;
    QRDBText18: TQRDBText;
    QRBand9: TQRBand;
    QRLabel61: TQRLabel;
    QRLabel62: TQRLabel;
    QRLabel60: TQRLabel;
    QRLabel63: TQRLabel;
    procedure QRGroup1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure QRGroup2AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure QRBand7AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GC7410S1: TGC7410S1;

implementation

{$R *.DFM}

procedure TGC7410S1.QRGroup1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  //QRGroup1..ForceNewPage := False;
end;

procedure TGC7410S1.QRGroup2AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  //QRGroup1.ForceNewPage := True;
end;

procedure TGC7410S1.QRBand7AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  //ChildBand1.ForceNewPage := True;
  //QRBand1.Enabled := False;
  //QRBand2.Enabled := False;
end;

procedure TGC7410S1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := CaFree;
  GC7410S1 := nil;
end;

end.
