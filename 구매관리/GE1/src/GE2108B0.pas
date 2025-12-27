unit GE2108B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, DB, ADODB;

type
  TGE2108R0 = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    DetailBand1: TQRBand;
    TitleBand1: TQRBand;
    QRLabel21: TQRLabel;
    QRLabel6: TQRLabel;
    QRDBT2: TQRDBText;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel13: TQRLabel;
    QRDBT3: TQRDBText;
    QRDBT4: TQRDBText;
    QRDBT5: TQRDBText;
    QRDBT6: TQRDBText;
    PageFooterBand1: TQRBand;
    QRLabel10: TQRLabel;
    ADOQuery1: TADOQuery;
    ADOQuery1SEQ: TStringField;
    ADOQuery1MTR_NM_KOR: TStringField;
    ADOQuery1BUY_REQ_RSN: TStringField;
    ADOQuery1TOT_MONY: TFloatField;
    ADOQuery1EZ_SEND: TStringField;
    QRLabel3: TQRLabel;
  private
    { Private declarations }
    bView : Boolean;   //   PageFooter 의 소계 찍을까???
    nNumber : Integer; //   장당 들어가는 자료수
  public
    { Public declarations }
  end;

var
  GE2108R0: TGE2108R0;

implementation

uses DBT2, GE8304T0, DBT0;

{$R *.DFM}

end.
