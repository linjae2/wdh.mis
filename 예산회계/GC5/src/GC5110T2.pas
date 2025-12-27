unit GC5110T2;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, myDialogs,
  QuickRpt, ExtCtrls, Qrctrls, GC5110T, Db,    ADODB;

type
  TGC5110S2 = class(TForm)
    QuickRep1: TQuickRep;
    PageFooterBand1: TQRBand;
    DetailBand1: TQRBand;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRGroup1: TQRGroup;
    QRBand1: TQRBand;
    QRLabel1: TQRLabel;
    qrlbl_levl1: TQRLabel;
    qrlbl_levl2: TQRLabel;
    qrlbl_levl3: TQRLabel;
    qrlbl_levl4: TQRLabel;
    qrlbl_levl5: TQRLabel;
    QRDBText1: TQRDBText;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRLabel13: TQRLabel;
    QRSysData2: TQRSysData;
    QRLabel22: TQRLabel;
    QRSysData1: TQRSysData;
    QRShape2: TQRShape;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel2: TQRLabel;
    QRDBText2: TQRDBText;
    qrlbl_dept: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    CDSet1: TADOQuery;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText14: TQRDBText;
    QRDBText15: TQRDBText;
    QRDBText16: TQRDBText;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    QRExpr11: TQRExpr;
    QRExpr12: TQRExpr;
    QRExpr13: TQRExpr;
    QRExpr14: TQRExpr;
    CDSet1FIS_YR: TStringField;
    CDSet1LuCOST_UNT: TStringField;
    CDSet1CaBASE_BUD: TFloatField;
    CDSet1LuACCT_LEVL: TIntegerField;
    CDSet1COST_UNT: TStringField;
    CDSet1BUD_CD: TStringField;
    CDSet1ACCT_CD: TStringField;
    CDSet1BASE_BUD: TBCDField;
    CDSet1Q1: TBCDField;
    CDSet1Q2: TBCDField;
    CDSet1Q3: TBCDField;
    CDSet1Q4: TBCDField;
    CDSet1AQ1: TBCDField;
    CDSet1AQ2: TBCDField;
    CDSet1AQ3: TBCDField;
    CDSet1AQ4: TBCDField;
    CDSet1TQ1: TBCDField;
    CDSet1TQ2: TBCDField;
    CDSet1TQ3: TBCDField;
    CDSet1TQ4: TBCDField;
    CDSet1LuACCT_CD: TStringField;
    CDSet1LuBUD_CD: TStringField;
    QRShape1: TQRShape;
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure QRDBText1Print(sender: TObject; var Value: String);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure QRDBText2Print(sender: TObject; var Value: String);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GC5110S2: TGC5110S2;

implementation

uses GC7DMT;

{$R *.DFM}
//------------------------------------------------------------------------------
procedure TGC5110S2.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  qrDisLabel : TQRLabel;
begin
  qrDisLabel := nil;
  qrlbl_levl1.Caption := '';
  qrlbl_levl2.Caption := '';
  qrlbl_levl3.Caption := '';
  qrlbl_levl4.Caption := '';
  qrlbl_levl5.Caption := '';

  with CDSet1 do begin
    case FieldByName('LuACCT_LEVL').AsInteger of
       1 : qrDisLabel := qrlbl_levl1;
       2 : qrDisLabel := qrlbl_levl2;
       3 : qrDisLabel := qrlbl_levl3;
       4 : qrDisLabel := qrlbl_levl4;
       5 : qrDisLabel := qrlbl_levl5;
    end;
    if qrDisLabel <> nil then begin
      qrDisLabel.BringToFront;
      qrDisLabel.Caption := FieldByName('ACCT_CD').AsString + ' ' +
                            FieldByName('LuACCT_CD').AsString;
    end;
  end;
  qrDisLabel := nil;     
end;

procedure TGC5110S2.QRBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  if Not(CDSet1.Eof) then
     QuickRep1.NewPage;
end;

procedure TGC5110S2.QRDBText1Print(sender: TObject; var Value: String);
begin
  Value := Value + ' 예산';
end;

procedure TGC5110S2.CDSet1CalcFields(DataSet: TDataSet);
begin
  (* 수시배정액 구하기 *)
  CDSet1.FieldByName('CaBASE_BUD').AsFloat := CDSet1.FieldByName('BASE_BUD').AsFloat -
                                            (CDSet1.FieldByName('Q1').AsFloat +
                                             CDSet1.FieldByName('Q2').AsFloat +
                                             CDSet1.FieldByName('Q3').AsFloat +
                                             CDSet1.FieldByName('Q4').AsFloat) ;

end;

procedure TGC5110S2.QRDBText2Print(sender: TObject; var Value: String);
begin
  //특정부서로 조회시 부서표시하지 않음.
  if qrlbl_Dept.Caption <> '(전체)' then Value := '';
end;

procedure TGC5110S2.FormShow(Sender: TObject);
begin
  GC7DMS.pc_CDSetAC_pro;                         // 계정코드 조회
  GC7DMS.pc_CDSetCU_pro;                         // 부서코드 조회
  GC7DMS.pc_CDSET_ACBUD_pro;                     // 예산계정코드

end;

end.
