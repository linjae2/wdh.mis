unit GE4638B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db,     ADODB;

type
  TGE4638R0 = class(TForm)
    DS_4638: TDataSource;
    CDSET_4638: TADOQuery;
    CDSET_4638FEECD: TStringField;
    CDSET_4638MTR_CD: TStringField;
    CDSET_4638SZ: TStringField;
    CDSET_4638PRC: TFloatField;
    CDSET_4638QTY: TFloatField;
    CDSET_4638PUTIN_DTE: TStringField;
    CDSET_4638SUGA_DTE: TStringField;
    CDSET_4638EDI_NO: TStringField;
    CDSET_4638MTR_NM_KOR: TStringField;
    CDSET_4638MTR_NM_ENG2: TStringField;
    CDSET_4638ASSET_CLS: TStringField;
    CDSET_4638MTR_SUBCD: TStringField;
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
    procedure QRLabel13Print(sender: TObject; var Value: String);
    procedure QRLabel17Print(sender: TObject; var Value: String);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4638R0: TGE4638R0;

implementation
uses GE4638T0, DBT9, DBT0;
{$R *.DFM}

procedure TGE4638R0.QRLabel13Print(sender: TObject; var Value: String);
begin
  Value := DateToStr(GE4638S0.DTP_F.Date) + ' ~ ' + DateToStr(GE4638S0.DTP_T.Date);
end;

procedure TGE4638R0.QRLabel17Print(sender: TObject; var Value: String);
begin
  if (GE4638S0.Edit1.Text = '') and (GE4638S0.Edit2.Text = '') then
  Value := 'Àü  Ã¼'
  else
  Value := GE4638S0.Edit1.Text + ' ~ ' + GE4638S0.Edit2.Text;
end;

end.
