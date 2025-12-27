unit GE4629B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db,      
    ADODB;

type
  TGE4629R0 = class(TForm)
    DS_4629: TDataSource;
    CDSet_4629: TADOQuery;
    CDSet_4629PUTIN_NO: TStringField;
    CDSet_4629A_PUTIN_CLS: TStringField;
    CDSet_4629A_DEPT_CD: TStringField;
    CDSet_4629A_YR: TStringField;
    CDSet_4629A_SEQ: TIntegerField;
    CDSet_4629A_ASSET_CLS: TStringField;
    CDSet_4629A_MTR_CD: TStringField;
    CDSet_4629A_MTR_SUBCD: TStringField;
    CDSet_4629A_QTY: TBCDField;
    CDSet_4629B_PUTIN_DTE: TStringField;
    CDSet_4629C_MTR_NM_KOR: TStringField;
    CDSet_4629C_SZ: TStringField;
    CDSet_4629C_UNT: TStringField;
    CDSet_4629C_ACCT_CD: TStringField;
    CDSet_4629D_AVE_PRC: TBCDField;
    CDSet_4629MONY: TBCDField;
    CDSet_4629E_ACCT_NM: TStringField;
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    QRLabel17: TQRLabel;
    QRLb10: TQRLabel;
    QRLb12: TQRLabel;
    QRLb11: TQRLabel;
    QRLb9: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel22: TQRLabel;
    QRBand0: TQRBand;
    QRDBT3: TQRDBText;
    QRDBT4: TQRDBText;
    QRDBT5: TQRDBText;
    QRDBT6: TQRDBText;
    QRDBT7: TQRDBText;
    QRDBT8: TQRDBText;
    QRDBT9: TQRDBText;
    QRDBT10: TQRDBText;
    QRDBT11: TQRDBText;
    QRDBT12: TQRDBText;
    QRSysData1: TQRSysData;
    QRDBText2: TQRDBText;
    QRGroup2: TQRGroup;
    QRDBText1: TQRDBText;
    QRBand2: TQRBand;
    QRLb2_1: TQRLabel;
    QRExpr1: TQRExpr;
    QRBand4: TQRBand;
    QRLabel14: TQRLabel;
    QRExpr2: TQRExpr;
    QRBand1: TQRBand;
    QRLabel3: TQRLabel;
    procedure FormCreate(Sender: TObject);
    procedure QRDBT4Print(sender: TObject; var Value: String);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4629R0: TGE4629R0;

implementation

uses GE4629T0, DBT9, DBT0;

{$R *.DFM}

procedure TGE4629R0.FormCreate(Sender: TObject);
begin
   //QRGroup2.Height := 0; // ∞Ë¡§ ∫∞
end;

procedure TGE4629R0.QRDBT4Print(sender: TObject; var Value: String);
begin
  if value = '01' then
  value := '';
end;

end.
