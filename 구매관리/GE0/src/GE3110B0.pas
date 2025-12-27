unit GE3110B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  QuickRpt, Qrctrls, ExtCtrls, Db,    
  ADODB;

type
  TGE3110R0 = class(TForm)
    CDSet2: TADOQuery;
    CDSet2A_CNSLT_CLS: TStringField;
    CDSet2A_DEPT_CD: TStringField;
    CDSet2A_YR: TStringField;
    CDSet2A_SEQ: TIntegerField;
    CDSet2A_OCC_WRK_DTE: TStringField;
    CDSet2A_EXP_NM: TStringField;
    CDSet2A_PURPOSE: TStringField;
    CDSet2A_REM: TStringField;
    CDSet2A_CONT_WAY_CD: TStringField;
    CDSet2A_NAT_CLS: TStringField;
    CDSet2A_TOT_MONY: TFloatField;
    CDSet2A_MTR_CNT: TIntegerField;
    CDSet2A_BUD_MONY_CD: TStringField;
    CDSet2Cal_yr: TStringField;
    CDSet2Cal_nm: TStringField;
    CDSet2Cal_dd: TStringField;
    DS2: TDataSource;
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRShape78: TQRShape;
    QRShape12: TQRShape;
    QRShape76: TQRShape;
    QRShape14: TQRShape;
    QRShape79: TQRShape;
    QRShape77: TQRShape;
    QRShape4: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRShape16: TQRShape;
    QRShape17: TQRShape;
    QRShape18: TQRShape;
    QRShape19: TQRShape;
    QRShape20: TQRShape;
    QRShape21: TQRShape;
    QRShape22: TQRShape;
    QRShape23: TQRShape;
    QRShape26: TQRShape;
    QRShape27: TQRShape;
    QRLabel19: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel24: TQRLabel;
    QRShape8: TQRShape;
    QRShape10: TQRShape;
    QRLabel4: TQRLabel;
    QRLabel50: TQRLabel;
    QRShape61: TQRShape;
    QRShape82: TQRShape;
    QRLabel52: TQRLabel;
    QRDBT1: TQRDBText;
    QRDBT2: TQRDBText;
    QRLabel30: TQRLabel;
    QRLabel31: TQRLabel;
    QRLabel32: TQRLabel;
    QRDBT3: TQRDBText;
    QRDBT4: TQRDBText;
    QRImg0: TQRImage;
    QRImg1: TQRImage;
    QRImg2: TQRImage;
    QRImg3: TQRImage;
    QRImg4: TQRImage;
    QRImg6: TQRImage;
    QRShape74: TQRShape;
    QRShape59: TQRShape;
    QRShape66: TQRShape;
    QRShape75: TQRShape;
    QRLabel18: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel28: TQRLabel;
    QRDBT6: TQRDBText;
    QRDBT7: TQRDBText;
    QRDBT8: TQRDBText;
    QRMemo1: TQRMemo;
    QRDBText1: TQRDBText;
    QRLabel29: TQRLabel;
    QRShape11: TQRShape;
    QRShape13: TQRShape;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel17: TQRLabel;
    QRDBT_yr: TQRDBText;
    QRDBT_mm: TQRDBText;
    QRDBT_dd: TQRDBText;
    QRDBT5: TQRDBText;
    PageHeaderBand1: TQRBand;
    procedure FormCreate(Sender: TObject);
    procedure CDSet2CalcFields(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE3110R0: TGE3110R0;

implementation

uses GE3110T0, DBT2, DBT0;//, GE3110B1;

{$R *.DFM}

procedure TGE3110R0.FormCreate(Sender: TObject);
begin
//   QRShape17.Brush
end;

procedure TGE3110R0.CDSet2CalcFields(DataSet: TDataSet);
begin
   CDSet2.FieldByName('Cal_yr').Value := COPY((CDSet2.FieldByName('A_OCC_WRK_DTE').Value), 1, 4);
   CDSet2.FieldByName('Cal_nm').Value := COPY((CDSet2.FieldByName('A_OCC_WRK_DTE').Value), 6, 2);
   CDSet2.FieldByName('Cal_dd').Value := COPY((CDSet2.FieldByName('A_OCC_WRK_DTE').Value), 9, 2);
end;

procedure TGE3110R0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TGE3110R0.FormDestroy(Sender: TObject);
begin
  GE3110R0 := nil;
end;

end.
