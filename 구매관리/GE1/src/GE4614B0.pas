unit GE4614B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db,      
    ADODB;

type
  TGE4614R0 = class(TForm)
    DS_4614: TDataSource;
    CDSet_4614: TADOQuery;
    CDSet_4614A_ASSET_CLS: TStringField;
    CDSet_4614A_MTR_CD: TStringField;
    CDSet_4614A_MTR_SUBCD: TStringField;
    CDSet_4614A_MTR_NM_KOR: TStringField;
    CDSet_4614A_SZ: TStringField;
    CDSet_4614A_UNT: TStringField;
    CDSet_4614A_ACCT_CD: TStringField;
    CDSet_4614A_REQ_PERS_NO: TStringField;
    CDSet_4614C_LST_PUTIN_DTE: TStringField;
    CDSet_4614C_LST_TOUT_DTE: TStringField;
    CDSet_4614QTY: TFloatField;
    CDSet_4614MONY: TFloatField;
    CDSet_4614PRC: TFloatField;
    CDSet_4614DAY: TFloatField;
    CDSet_4614GUBUN: TStringField;
    CDSet_4614A_MTR_NM_ENG2: TStringField;
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    QRLabel17: TQRLabel;
    QRLabel21: TQRLabel;
    QRLb10: TQRLabel;
    QRLb9: TQRLabel;
    QRDBT1: TQRDBText;
    TitleBand1: TQRBand;
    QRLabel9: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel18: TQRLabel;
    QRBand4: TQRBand;
    QRBand1: TQRBand;
    QRDBT2: TQRDBText;
    QRDBT3: TQRDBText;
    QRDBT4: TQRDBText;
    QRDBT5: TQRDBText;
    QRDBT6: TQRDBText;
    QRDBT9: TQRDBText;
    QRDBT8: TQRDBText;
    QRDBT7: TQRDBText;
    QRDBT10: TQRDBText;
    QRDBT11: TQRDBText;
    QRDBT12: TQRDBText;
    QRDBT13: TQRDBText;
    QRDBText1: TQRDBText;
    QRGroup1: TQRGroup;
    QRBand2: TQRBand;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4614R0: TGE4614R0;

implementation

uses DBT1, DBT0;

{$R *.DFM}

procedure TGE4614R0.FormCreate(Sender: TObject);
begin
   // ∞Ë¡§∫∞
   QRGroup1.Height := 0;
end;

end.
