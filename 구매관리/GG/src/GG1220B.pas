unit GG1220B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db, DBClient, Provider, EntProv;

type
  TGG1220R0 = class(TForm)
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRSysData1: TQRSysData;
    QRSysData2: TQRSysData;
    DetailBand1: TQRBand;
    TitleBand1: TQRBand;
    QRLabel9: TQRLabel;
    SummaryBand1: TQRBand;
    QRLabel14: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel7: TQRLabel;
    QRBand1: TQRBand;
    QRLabel5: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    EP_1220: TEnteraProvider;
    CDSET_1220: TClientDataSet;
    DS_1220: TDataSource;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    CDSET_1220A_EQUIP_MGTNO: TStringField;
    CDSET_1220C_MODEL_NM: TStringField;
    CDSET_1220B_REQ_DEPT: TStringField;
    CDSET_1220D_DEPT_NM: TStringField;
    CDSET_1220A_REP_END_DTE: TStringField;
    CDSET_1220A_REP_WKMA_1: TStringField;
    CDSET_1220A_REP_WKMA_2: TStringField;
    CDSET_1220A_REP_WKMA_3: TStringField;
    CDSET_1220A_DETAIL: TStringField;
    CDSET_1220A_REP_IN_MONY: TFloatField;
    CDSET_1220A_OUT_CST: TFloatField;
    CDSET_1220summony: TFloatField;
    QRLabel10: TQRLabel;
    QuickRep1: TQuickRep;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure QRLabel10Print(sender: TObject; var Value: String);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GG1220R0: TGG1220R0;

implementation

uses GGDMT, GG1220T;

{$R *.DFM}

procedure TGG1220R0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GG1220R0 := nil;
  Action := caFree;
end;

procedure TGG1220R0.QRLabel10Print(sender: TObject; var Value: String);
begin
  Value := DateToStr(GG1220S0.dtp_Fromdate.Date) + ' ~ ' + DateToStr(GG1220S0.dtp_Todate.Date);
end;

end.
