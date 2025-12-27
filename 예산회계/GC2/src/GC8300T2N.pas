unit GC8300T2N;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, ADODB, QRCtrls, QuickRpt, ExtCtrls;

type
  TGC8300S2N = class(TForm)
    QuickRep1: TQuickRep;
    ColumnHeaderBand1: TQRBand;
    QRLabel3: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel4: TQRLabel;
    DetailBand1: TQRBand;
    QRDBText3: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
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
    QRSysData5: TQRSysData;
    QRLabel1: TQRLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GC8300S2N: TGC8300S2N;

implementation
uses
   GCCMNDMT,   mUtils, GCCommon;

{$R *.dfm}

procedure TGC8300S2N.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TGC8300S2N.FormDestroy(Sender: TObject);
begin
   GC8300S2N := nil;
end;

procedure TGC8300S2N.FormCreate(Sender: TObject);
begin
     //SetWindowPos(Handle, HWND_TOPMOST, 0, 0, 0, 0, SWP_NOMOVE or SWP_NOSIZE);
     //GC8300S2N.Left := 0;
     //GC8300S2N.Top  := 0;
end;

end.
