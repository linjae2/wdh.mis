unit GC7410T2;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, myDialogs,
  Db,  Qrctrls, QuickRpt, ExtCtrls;

type
  TGC7410S2 = class(TForm)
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
    CDSET2: TClientDataSet;
    CDSET2cMGTNO: TFloatField;
    CDSET2ACCT_CD: TStringField;
    CDSET2ACCT_NM: TStringField;
    CDSET2ACQ_PRC: TFloatField;
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRLabel2: TQRLabel;
    QRSysData1: TQRSysData;
    QRSysData2: TQRSysData;
    QRShape2: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel11: TQRLabel;
    QRDBText1: TQRDBText;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    QRDBText2: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText14: TQRDBText;
    QRBand2: TQRBand;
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
    QRLabel17: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel31: TQRLabel;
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
    QRGroup1: TQRGroup;
    QRGroup2: TQRGroup;
    QRBand3: TQRBand;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRLabel32: TQRLabel;
    QRLabel51: TQRLabel;
    QRLabel52: TQRLabel;
    QRLabel53: TQRLabel;
    QRLabel54: TQRLabel;
    QRLabel55: TQRLabel;
    QRLabel56: TQRLabel;
    QRLabel57: TQRLabel;
    QRLabel58: TQRLabel;
    QRDBText13: TQRDBText;
    QRBand6: TQRBand;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel22: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr3: TQRExpr;
    QRBand5: TQRBand;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel23: TQRLabel;
    QRExpr2: TQRExpr;
    QRExpr4: TQRExpr;
    QRBand7: TQRBand;
    QRLabel59: TQRLabel;
    QRLabel64: TQRLabel;
    QRExpr5: TQRExpr;
    QRLabel65: TQRLabel;
    QRExpr6: TQRExpr;
    QRBand4: TQRBand;
    QRLabel3: TQRLabel;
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
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GC7410S2: TGC7410S2;

implementation

{$R *.DFM}

procedure TGC7410S2.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := CaFree;
  GC7410S2 := nil;
end;

end.
