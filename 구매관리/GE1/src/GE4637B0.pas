unit GE4637B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db,      
    ADODB;

type
  TGE4637R0 = class(TForm)
    DS_4637: TDataSource;
    CDSET_4637: TADOQuery;
    CDSET_4637ASSET_CLS: TStringField;
    CDSET_4637MTR_CD: TStringField;
    CDSET_4637MTR_SUBCD: TStringField;
    CDSET_4637PRC: TFloatField;
    CDSET_4637PUTIN_DTE: TStringField;
    CDSET_4637CONT_PRC: TFloatField;
    CDSET_4637CONT_DTE: TStringField;
    CDSET_4637FEECD: TStringField;
    CDSET_4637MTR_NM_KOR: TStringField;
    CDSET_4637MTR_NM_ENG2: TStringField;
    CDSET_4637SZ: TStringField;
    CDSET_4637EDI_NO: TStringField;
    CDSET_4637VENDOR_CD: TStringField;
    CDSET_4637VENDOR_NM: TStringField;
    CDSET_4637MTR_FRCT_CLS: TStringField;
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    QRLabel5: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    SummaryBand1: TQRBand;
    QRLabel20: TQRLabel;
    QRBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRBand3: TQRBand;
    QRLabel16: TQRLabel;
    procedure QRLabel17Print(sender: TObject; var Value: String);
    procedure QRLabel13Print(sender: TObject; var Value: String);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4637R0: TGE4637R0;

implementation
USES DBT9, GE4637T0, DBT0;
{$R *.DFM}

procedure TGE4637R0.QRLabel17Print(sender: TObject; var Value: String);
begin
  Value := DateToStr(GE4637S0.DTP_T.Date);
end;

procedure TGE4637R0.QRLabel13Print(sender: TObject; var Value: String);
begin
  Value := GE4637S0.cbobunryu.Text;
end;

end.
