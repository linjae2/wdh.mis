unit GE3509B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Qrctrls,
  quickrpt, ExtCtrls, Db,     ADODB;

type
  TGE3509R0 = class(TForm)
    CDS_C: TADOQuery;
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    QRL_2: TQRLabel;
    QRLabel27: TQRLabel;
    QRL_3: TQRLabel;
    DetailBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRBand1: TQRBand;
    QRLabel6: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRBand2: TQRBand;
    QRExpr1: TQRExpr;
    QRLabel4: TQRLabel;
    CDS_CC_MONY: TBCDField;
    CDS_CC_CNT: TIntegerField;
    CDS_CC_VENDOR_CD: TStringField;
    CDS_CC_VENDOR_NM: TStringField;
  private
    { Private declarations }
    bView : Boolean;
  public
    { Public declarations }
  end;

var
  GE3509R0: TGE3509R0;

implementation

uses GE3509T0, DBT1, DBT0;

{$R *.DFM}

end.

