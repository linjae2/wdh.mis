unit GE4639B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db,      
    ADODB;

type
  TGE4639R0 = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    DetailBand1: TQRBand;
    SummaryBand1: TQRBand;
    QRLabel20: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel10: TQRLabel;
    QRShape1: TQRShape;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    DS_4639: TDataSource;
    QRGroup1: TQRGroup;
    QRBand1: TQRBand;
    QRLabel3: TQRLabel;
    QRDBText6: TQRDBText;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRLabel4: TQRLabel;
    QRBand2: TQRBand;
    QRLabel11: TQRLabel;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRLabel13: TQRLabel;
    QRLabel15: TQRLabel;
    CDSET_4639: TADOQuery;
    CDSET_4639ASSET_CLS: TStringField;
    CDSET_4639MTR_CD: TStringField;
    CDSET_4639MTR_SUBCD: TStringField;
    CDSET_4639RECE_DEPT_CD: TStringField;
    CDSET_4639DEPT_NM: TStringField;
    CDSET_4639MTR_NM_KOR: TStringField;
    CDSET_4639MTR_NM_ENG2: TStringField;
    CDSET_4639SZ: TStringField;
    CDSET_4639AVE_PRC: TFloatField;
    CDSET_4639QTY: TFloatField;
    CDSET_4639MONY: TFloatField;
    procedure QRLabel4Print(sender: TObject; var Value: String);
    procedure QRLabel15Print(sender: TObject; var Value: String);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4639R0: TGE4639R0;

implementation
uses GE4639T0, DBT9, DBT0;
{$R *.DFM}

procedure TGE4639R0.QRLabel4Print(sender: TObject; var Value: String);
begin
  Value := DateToStr(GE4639S0.DTP_F.Date) + ' ~ ' + DateToStr(GE4639S0.DTP_T.Date);
end;

procedure TGE4639R0.QRLabel15Print(sender: TObject; var Value: String);
begin
  Value := GE4639S0.StaticText1.Caption ;
end;

end.
