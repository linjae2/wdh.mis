unit GC8300T2M;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, ADODB, QRCtrls, QuickRpt, ExtCtrls;

type
  TGC8300S2M = class(TForm)
    QuickRep1: TQuickRep;
    ColumnHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    DetailBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    PageFooterBand1: TQRBand;
    QRSysData3: TQRSysData;
    QRSysData4: TQRSysData;
    PageHeaderBand1: TQRBand;
    SummaryBand1: TQRBand;
    QRSysData2: TQRSysData;
    QRExpr1: TQRExpr;
    TitleBand1: TQRBand;
    QRSysData1: TQRSysData;
    qry_BNK_ID: TADOQuery;
    StringField7: TStringField;
    StringField12: TStringField;
    qry_BNK_IDBNK_NM: TStringField;
    StringField30: TStringField;
    BCDField1: TBCDField;
    qry_BNK_IDSVG_OWNR: TStringField;
    StringField37: TStringField;
    StringField38: TStringField;
    StringField33: TStringField;
    StringField3: TStringField;
    StringField5: TStringField;
    StringField4: TStringField;
    IntegerField1: TIntegerField;
    StringField31: TStringField;
    StringField32: TStringField;
    BCDField6: TBCDField;
    BCDField7: TBCDField;
    StringField34: TStringField;
    StringField35: TStringField;
    StringField36: TStringField;
    qry_BNK_IDBNK_CD: TStringField;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel4: TQRLabel;
    QRDBText8: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GC8300S2M: TGC8300S2M;


implementation
uses
   GCCMNDMT,   mUtils, GCCommon;


{$R *.dfm}

procedure TGC8300S2M.FormClose(Sender: TObject; var Action: TCloseAction);
begin
 Action := caFree;
end;

procedure TGC8300S2M.FormDestroy(Sender: TObject);
begin
  GC8300S2M := nil;
end;

end.
