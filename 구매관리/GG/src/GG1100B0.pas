unit GG1100B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBClient, Provider, EntProv, Qrctrls, QuickRpt, ExtCtrls, endbclient;

type
  TGG1100R0 = class(TForm)
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRSysData1: TQRSysData;
    QRSysData2: TQRSysData;
    QRLabel5: TQRLabel;
    QRLabel10: TQRLabel;
    DetailBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText7: TQRDBText;
    TitleBand1: TQRBand;
    QRLabel9: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    SummaryBand1: TQRBand;
    QRLabel14: TQRLabel;
    QRBand1: TQRBand;
    QRLabel15: TQRLabel;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRLabel16: TQRLabel;
    QRDBText10: TQRDBText;
    QuickRep1: TQuickRep;
    CDSET_1100: TClientDataSet;
    CDSET_1100lu_reqdept_nm: TStringField;
    CDSET_1100lu_operdept_nm: TStringField;
    CDSET_1100lineno: TStringField;
    CDSET_1100EQUIP_MGTNO: TStringField;
    CDSET_1100REQ_NO: TStringField;
    CDSET_1100REQ_DEPT: TStringField;
    CDSET_1100REP_REQ_PSN: TStringField;
    CDSET_1100REP_REQ_DTETM: TStringField;
    CDSET_1100REQ_CTNT: TStringField;
    CDSET_1100RSN: TStringField;
    CDSET_1100REMK: TStringField;
    CDSET_1100MODEL_NM: TStringField;
    CDSET_1100SZ: TStringField;
    CDSET_1100ASSET_OPER_DEPT: TStringField;
    CDSET_1100REP_DID: TStringField;
    CDSET_1100NM: TStringField;
    CDSET_1100ACPT_DTE: TStringField;
    CDSET_1100EDIT_ID: TStringField;
    CDSET_1100ASSET_USE_DEPT: TStringField;
    procedure QRLabel10Print(sender: TObject; var Value: String);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GG1100R0: TGG1100R0;

implementation

uses GG1100T;

{$R *.DFM}

procedure TGG1100R0.QRLabel10Print(sender: TObject; var Value: String);
begin
  Value := DateToStr(GG1100S0.dtp_f.Date) + ' ~ ' + DateToStr(GG1100S0.dtp_t.Date);
end;

end.
