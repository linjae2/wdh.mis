unit GE4508B1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Db, Dialogs,
      quickrpt, Qrctrls, ExtCtrls,  
    ADODB;

type
  TGE4508R1 = class(TForm)
    DS_InOut: TDataSource;
    CDSet_InOut: TADOQuery;
    CDSet_InOutDTE: TStringField;
    CDSet_InOutTOUT_SUM_MONY: TBCDField;
    CDSet_InOutPUTIN_SUM_MONY: TBCDField;
    CDSet_InOutBACK_PUTIN_SUM_QTY: TBCDField;
    CDSet_InOutBACK_POUT_SUM_QTY: TBCDField;
    CDSet_InOutADJ_SUM_MONY: TBCDField;
    QuickRep1: TQuickRep;
    DetailBand1: TQRBand;
    QRDBText2: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText1: TQRDBText;
    SummaryBand1: TQRBand;
    QRLabel18: TQRLabel;
    QRBand1: TQRBand;
    QRLabel5: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRShape4: TQRShape;
    QRShape3: TQRShape;
    PageHeaderBand1: TQRBand;
    QRLabel2: TQRLabel;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel6: TQRLabel;
    QRShape5: TQRShape;
    QRLabel26: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel7: TQRLabel;
    QRSysData2: TQRSysData;
    QRLabel8: TQRLabel;
    QRSysData3: TQRSysData;
    QRLabel15: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    procedure QRLabel11Print(sender: TObject; var Value: String);
    procedure QRLabel20Print(sender: TObject; var Value: String);
    procedure QRLabel12Print(sender: TObject; var Value: String);
    procedure QRLabel13Print(sender: TObject; var Value: String);
    procedure QRLabel10Print(sender: TObject; var Value: String);
    procedure QRLabel16Print(sender: TObject; var Value: String);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4508R1: TGE4508R1;

implementation

uses
   DBT0, ge4508t0, DBT1;

{$R *.DFM}

procedure TGE4508R1.QRLabel11Print(sender: TObject; var Value: String);
begin
   Value := Copy(DateToStr(GE4508S0.dtp_Dte.Date),1,7);
end;

procedure TGE4508R1.QRLabel20Print(sender: TObject; var Value: String);
begin
   Value := Copy(DateToStr(GE4508S0.dtp_Dte_t.Date),1,7);
end;

procedure TGE4508R1.QRLabel12Print(sender: TObject; var Value: String);
begin
   Value := GE4508S0.combx_MgtDept.text;
end;

procedure TGE4508R1.QRLabel13Print(sender: TObject; var Value: String);
begin
 Value := GE4508S0.stx_MgtDeptNm.Caption;
end;

procedure TGE4508R1.QRLabel10Print(sender: TObject; var Value: String);
begin
   Value := GE4508S0.cbo_acct1.Text;
end;

procedure TGE4508R1.QRLabel16Print(sender: TObject; var Value: String);
begin
   Value := GE4508S0.cbo_acct2.Text;
end;

end.
