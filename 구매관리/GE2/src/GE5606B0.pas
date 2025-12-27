unit GE5606B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms,
     Db,  QuickRpt, Qrctrls, ExtCtrls, ADODB;

type
  TGE5606R0 = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    DetailBand1: TQRBand;
    SummaryBand1: TQRBand;
    QRLabel20: TQRLabel;
    QRDBT3: TQRDBText;
    QRDBT5: TQRDBText;
    QRDBT6: TQRDBText;
    QRDBT7: TQRDBText;
    QRDBT10: TQRDBText;
    QRLb9: TQRLabel;
    QRLb10: TQRLabel;
    QRGroup1: TQRGroup;
    QRBand1: TQRBand;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel9: TQRLabel;
    QRShape1: TQRShape;
    QRLabel6: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel14: TQRLabel;
    QRDBText1: TQRDBText;
    QRLabel10: TQRLabel;
    QRExpr1: TQRExpr;
    CDSet_MtrQry: TADOQuery;
    CDSet_MtrQryASSET_CLS: TStringField;
    CDSet_MtrQryMTR_CD: TStringField;
    CDSet_MtrQryMTR_SUBCD: TStringField;
    CDSet_MtrQryMTR_NM_ENG2: TStringField;
    CDSet_MtrQryMTR_NM_KOR: TStringField;
    CDSet_MtrQrySZ: TStringField;
    CDSet_MtrQryACCT_CD: TStringField;
    CDSet_MtrQryUNT: TStringField;
    CDSet_MtrQryMONY: TFloatField;
    procedure QRDBT4Print(sender: TObject; var Value: String);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure QRGroup1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE5606R0: TGE5606R0;

implementation

uses DBT0, GE5504T0, GE5606T0;

{$R *.DFM}

procedure TGE5606R0.QRDBT4Print(sender: TObject; var Value: String);
begin
  if Value = '01' then Value := '';
end;

procedure TGE5606R0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
 GE5606R0 := nil;
 Action := cafree;
end;

procedure TGE5606R0.QRGroup1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if GE5606S0.cboAcct.Text = '' then QRGroup1.Height := 0
                       else QRGroup1.Height := 24;
end;

end.
