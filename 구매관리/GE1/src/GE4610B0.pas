unit GE4610B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db,      
    ADODB;

type
  TGE4610R0 = class(TForm)
    DS_OUT: TDataSource;
    CDSET_OUT: TADOQuery;
    CDSET_OUTRECE_DEPT_CD: TStringField;
    CDSET_OUTASSET_CLS: TStringField;
    CDSET_OUTMTR_CD: TStringField;
    CDSET_OUTMTR_SUBCD: TStringField;
    CDSET_OUTOUT_NO: TStringField;
    CDSET_OUTTOUT_DTE: TStringField;
    CDSET_OUTMTR_NM_KOR: TStringField;
    CDSET_OUTMTR_NM_ENG2: TStringField;
    CDSET_OUTSZ: TStringField;
    CDSET_OUTUNT: TStringField;
    CDSET_OUTAVE_PRC: TFloatField;
    CDSET_OUTQTY: TFloatField;
    CDSET_OUTMONY: TFloatField;
    CDSET_OUTDEPT_NM: TStringField;
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    QRLabel17: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel10: TQRLabel;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRLabel16: TQRLabel;
    DetailBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText2: TQRDBText;
    QRGroup1: TQRGroup;
    QRBand1: TQRBand;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRLabel15: TQRLabel;
    QRBand2: TQRBand;
    QRLabel20: TQRLabel;
    procedure QRLabel11Print(sender: TObject; var Value: String);
    procedure QRLabel12Print(sender: TObject; var Value: String);
    procedure QRLabel13Print(sender: TObject; var Value: String);
    procedure QRLabel14Print(sender: TObject; var Value: String);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4610R0: TGE4610R0;

implementation
USES DBT9, GE4610T0, DBT0;
{$R *.DFM}

procedure TGE4610R0.QRLabel11Print(sender: TObject; var Value: String);
begin
   VALUE := GE4610S0.combx_MgtDept.text;
end;

procedure TGE4610R0.QRLabel12Print(sender: TObject; var Value: String);
begin
  value := GE4610S0.stx_MgtDeptNm.CAPTION;
end;

procedure TGE4610R0.QRLabel13Print(sender: TObject; var Value: String);
begin
  Value := COPY(DateToStr(GE4610S0.DTP_F.Date),1,7);
end;

procedure TGE4610R0.QRLabel14Print(sender: TObject; var Value: String);
begin
  Value := COPY(DateToStr(GE4610S0.DTP_T.Date),1,7);
end;

end.
