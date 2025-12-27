unit GE3504B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db,     ADODB ;

type
  TGE3504R0 = class(TForm)
    DS_T: TDataSource;
    CDS_T: TADOQuery;
    CDS_TC_REM: TStringField;
    CDS_TB_BID_SEQ: TIntegerField;
    CDS_TBID_NO: TStringField;
    CDS_TMTR_NO: TStringField;
    CDS_TC_BID_CLS_CD: TStringField;
    CDS_TC_SEQ_NO: TIntegerField;
    CDS_TD_MTR_NM_KOR: TStringField;
    CDS_TD_SZ: TStringField;
    CDS_TD_UNT: TStringField;
    CDS_TE_VENDOR_NM: TStringField;
    CDS_TC_WIN_MONY: TFloatField;
    CDS_TC_NOWIN_CNT: TIntegerField;
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel5: TQRLabel;
    QRSysData1: TQRSysData;
    QRDBText1: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText11: TQRDBText;
    QRLabel14: TQRLabel;
    DetailBand1: TQRBand;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText10: TQRDBText;
    QRShape1: TQRShape;
    TitleBand1: TQRBand;
    QRLabel12: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel6: TQRLabel;
    QRBand1: TQRBand;
    QRExpr1: TQRExpr;
    QRLabel11: TQRLabel;
    QRLabel4: TQRLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE3504R0: TGE3504R0;

implementation

uses GE3504T0, GEWait, DBT0;

{$R *.DFM}

procedure TGE3504R0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  CDS_T.Active    := False;

  Action          := caFree;
  GE3504R0        := nil;
end;

end.
