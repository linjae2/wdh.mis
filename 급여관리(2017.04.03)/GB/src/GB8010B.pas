unit GB8010B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db, ADODB;

type
  TGB8010R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    DetailBand1: TQRBand;
    DS1: TDataSource;
    qrdbtx_New_Pystep: TQRDBText;
    qrdbtx_Sa_2: TQRDBText;
    qrdbtx_Sa_4: TQRDBText;
    qrdbtx_Sa_5: TQRDBText;
    qrdbtx_Sa_6: TQRDBText;
    qrdbtx_Me_1: TQRDBText;
    qrdbtx_Me_2: TQRDBText;
    qrdbtx_Me_3: TQRDBText;
    qrdbtx_Me_4: TQRDBText;
    qrdbtx_Nu_1: TQRDBText;
    qrdbtx_Nu_2: TQRDBText;
    qrdbtx_Nu_3: TQRDBText;
    qrdbtx_Nu_4: TQRDBText;
    qrdbtx_Nu_5: TQRDBText;
    qrdbtx_Wu_1: TQRDBText;
    qrdbtx_Wu_2: TQRDBText;
    qrdbtx_Wu_3: TQRDBText;
    qrdbtx_Wu_4: TQRDBText;
    qrdbtx_Nuw_1: TQRDBText;
    qrdbtx_Nuw_2: TQRDBText;
    qrdbtx_Nuw_3: TQRDBText;
    qrdbtx_Nuw_4: TQRDBText;
    QRBand2: TQRBand;
    QRExpr11: TQRExpr;
    QRExpr12: TQRExpr;
    QRExpr13: TQRExpr;
    QRExpr14: TQRExpr;
    QRExpr15: TQRExpr;
    QRExpr16: TQRExpr;
    QRExpr17: TQRExpr;
    QRExpr18: TQRExpr;
    QRExpr19: TQRExpr;
    QRExpr20: TQRExpr;
    QRExpr21: TQRExpr;
    QRExpr22: TQRExpr;
    QRExpr23: TQRExpr;
    QRExpr24: TQRExpr;
    QRExpr25: TQRExpr;
    QRExpr26: TQRExpr;
    QRExpr27: TQRExpr;
    QRExpr28: TQRExpr;
    QRExpr29: TQRExpr;
    QRExpr30: TQRExpr;
    QRDBText1: TQRDBText;
    QRExpr2: TQRExpr;
    QRShape2: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel14: TQRLabel;
    qrlb_Y_M: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel21: TQRLabel;
    qrlb_Date: TQRLabel;
    qrlb_Page: TQRLabel;
    QRSysData_Page: TQRSysData;
    qrlb_Sysdate: TQRLabel;
    QRShape1: TQRShape;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    PageFooterBand1: TQRBand;
    QRLabel18: TQRLabel;
    QRShape10: TQRShape;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel31: TQRLabel;
    QRLabel32: TQRLabel;
    QRLabel33: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabel35: TQRLabel;
    QRLabel36: TQRLabel;
    QRLabel37: TQRLabel;
    QRLabel38: TQRLabel;
    QRLabel39: TQRLabel;
    QRLabel40: TQRLabel;
    QRLabel41: TQRLabel;
    QRLabel42: TQRLabel;
    QRLabel43: TQRLabel;
    QRLabel44: TQRLabel;
    QRLabel45: TQRLabel;
    QRLabel46: TQRLabel;
    QRLabel47: TQRLabel;
    QRLabel48: TQRLabel;
    QRLabel49: TQRLabel;
    QRShape3: TQRShape;
    QRShape4: TQRShape;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRDBText15: TQRDBText;
    QRDBText16: TQRDBText;
    QRDBText17: TQRDBText;
    QRDBText18: TQRDBText;
    QRDBText19: TQRDBText;
    QRDBText20: TQRDBText;
    QRDBText21: TQRDBText;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    QRLabel29: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    QRExpr31: TQRExpr;
    QRExpr32: TQRExpr;
    QRExpr33: TQRExpr;
    QRExpr34: TQRExpr;
    QRExpr35: TQRExpr;
    QRExpr36: TQRExpr;
    QRExpr37: TQRExpr;
    QRExpr38: TQRExpr;
    QRExpr39: TQRExpr;
    QRExpr40: TQRExpr;
    QRExpr41: TQRExpr;
    QRExpr42: TQRExpr;
    CDSet1: TADOQuery;
    CDSet1JOBCD: TStringField;
    CDSet1JOBNM: TStringField;
    CDSet1H00: TIntegerField;
    CDSet1H01: TIntegerField;
    CDSet1H02: TIntegerField;
    CDSet1H03: TIntegerField;
    CDSet1H04: TIntegerField;
    CDSet1H05: TIntegerField;
    CDSet1H06: TIntegerField;
    CDSet1H07: TIntegerField;
    CDSet1H08: TIntegerField;
    CDSet1H09: TIntegerField;
    CDSet1H10: TIntegerField;
    CDSet1H11: TIntegerField;
    CDSet1H12: TIntegerField;
    CDSet1H13: TIntegerField;
    CDSet1H14: TIntegerField;
    CDSet1H15: TIntegerField;
    CDSet1H16: TIntegerField;
    CDSet1H17: TIntegerField;
    CDSet1H18: TIntegerField;
    CDSet1H19: TIntegerField;
    CDSet1H20: TIntegerField;
    CDSet1H21: TIntegerField;
    CDSet1H22: TIntegerField;
    CDSet1H23: TIntegerField;
    CDSet1H24: TIntegerField;
    CDSet1H25: TIntegerField;
    CDSet1H26: TIntegerField;
    CDSet1H27: TIntegerField;
    CDSet1H28: TIntegerField;
    CDSet1H29: TIntegerField;
    CDSet1H30: TIntegerField;
    CDSet1H31: TIntegerField;
    CDSet1H32: TIntegerField;
    CDSet1H33: TIntegerField;
    CDSet1H34: TIntegerField;
    CDSet1H35: TIntegerField;
    CDSet1H36: TIntegerField;
    CDSet1H37: TIntegerField;
    CDSet1H38: TIntegerField;
    CDSet1H39: TIntegerField;
    CDSet1H40: TIntegerField;
    CDSet1HSUM: TIntegerField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB8010R: TGB8010R;

implementation

uses GBDMT;

{$R *.DFM}

procedure TGB8010R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action:=caFree;
end;

end.
