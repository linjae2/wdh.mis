unit GE4630B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db,     ADODB ;

type
  TGE4630R0 = class(TForm)
    DS_PHM: TDataSource;
    CDSET_PHM: TADOQuery;
    CDSET_PHMRECE_DEPT_CD: TStringField;
    CDSET_PHMDEPT_NM: TStringField;
    CDSET_PHMAA: TFloatField;
    CDSET_PHMBB: TFloatField;
    CDSET_PHMCC: TFloatField;
    CDSET_PHMDD: TFloatField;
    CDSET_PHMEE: TFloatField;
    CDSET_PHMSUM_MONY: TFloatField;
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
    QRLabel5: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    SummaryBand1: TQRBand;
    QRLabel20: TQRLabel;
    QRBand1: TQRBand;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRBand2: TQRBand;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRLabel21: TQRLabel;
    QRGroup1: TQRGroup;
    CDSET_PHMAA_BACK: TFloatField;
    CDSET_PHMBB_BACK: TFloatField;
    CDSET_PHMCC_BACK: TFloatField;
    CDSET_PHMDD_BACK: TFloatField;
    CDSET_PHMEE_BACK: TFloatField;
    QRLabel19: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel31: TQRLabel;
    QRLabel32: TQRLabel;
    QRLabel33: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabel35: TQRLabel;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    QRExpr11: TQRExpr;
    procedure QRLabel22Print(sender: TObject; var Value: String);
    procedure QRLabel23Print(sender: TObject; var Value: String);
    procedure QRLabel24Print(sender: TObject; var Value: String);
    procedure QRLabel26Print(sender: TObject; var Value: String);
    procedure QRLabel21Print(sender: TObject; var Value: String);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4630R0: TGE4630R0;

implementation
uses DBT9, GE4630T0, DBT0;
{$R *.DFM}

procedure TGE4630R0.QRLabel22Print(sender: TObject; var Value: String);
begin
  value := GE4630S0.combx_MgtDept.TEXT;
end;

procedure TGE4630R0.QRLabel23Print(sender: TObject; var Value: String);
begin
  VALUE := GE4630S0.stx_MgtDeptNm.CAPTION;
end;

procedure TGE4630R0.QRLabel24Print(sender: TObject; var Value: String);
begin
  Value := COPY(DateToStr(GE4630S0.DTP_F.Date),1,7);
end;

procedure TGE4630R0.QRLabel26Print(sender: TObject; var Value: String);
begin
  Value := COPY(DateToStr(GE4630S0.DTP_T.Date),1,7);
end;

procedure TGE4630R0.QRLabel21Print(sender: TObject; var Value: String);
var Sum : Extended;
begin
   Sum := QRExpr1.Value.dblResult + QRExpr2.Value.dblResult
        + QRExpr3.Value.dblResult + QRExpr4.Value.dblResult
        + QRExpr5.Value.dblResult - QRExpr7.Value.dblResult
        - QRExpr8.Value.dblResult - QRExpr9.Value.dblResult
        - QRExpr10.Value.dblResult - QRExpr11.Value.dblResult;
   Value := FormatFloat('#,##0', Sum);
end;

end.
