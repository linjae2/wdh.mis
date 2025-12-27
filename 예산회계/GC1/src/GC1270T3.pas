unit GC1270T3;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   myDialogs,
   ExtCtrls,
   QuickRpt,
   Qrctrls,
   Db,
   DBClient,
   ADODB;

type
   TGC1270S3 = class(TForm)
      QuickRep1: TQuickRep;
      QRBand2: TQRBand;
      QRBand3: TQRBand;
      QRBand4: TQRBand;
      QRLabel3: TQRLabel;
      QRLabel4: TQRLabel;
      QRLabel5: TQRLabel;
      QRLabel6: TQRLabel;
      QRLabel7: TQRLabel;
      QRLabel8: TQRLabel;
      QRDBText1: TQRDBText;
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
      QRExpr9: TQRExpr;
      QRExpr10: TQRExpr;
      QRExpr11: TQRExpr;
      QRExpr12: TQRExpr;
      QRExpr13: TQRExpr;
      QRExpr14: TQRExpr;
      QRExpr15: TQRExpr;
      QRExpr16: TQRExpr;
      QRLabel10: TQRLabel;
      QRBand1: TQRBand;
      Qrl_Title: TQRLabel;
      QRGroup1: TQRGroup;
      QRBand5: TQRBand;
      QRLabel9: TQRLabel;
      QRExpr1: TQRExpr;
      QRExpr2: TQRExpr;
      QRExpr3: TQRExpr;
      QRExpr4: TQRExpr;
      QRExpr5: TQRExpr;
      QRExpr6: TQRExpr;
      QRExpr7: TQRExpr;
      QRExpr8: TQRExpr;
      QRBand6: TQRBand;
      PAGE: TQRLabel;
      QRLabel1: TQRLabel;
      QRSysData1: TQRSysData;
      CDSet4: TADOQuery;
      CDSet4CaACCT_CD: TStringField;
      CDSet4CaACCT_NM: TStringField;
      CDSet4ACCT_CD: TStringField;
      CDSet4ACCT_NM: TStringField;
      CDSet4DEPT_CD: TStringField;
      CDSet4DEPT_NM: TStringField;
      CDSet4IPGO_MONY: TBCDField;
      CDSet4IPGO_CNT: TIntegerField;
      CDSet4RPLC_MONY: TBCDField;
      CDSet4RPLC_CNT: TIntegerField;
      CDSet4FINS_MONY: TBCDField;
      CDSet4FINS_CNT: TIntegerField;
      CDSet4NON_MONY: TBCDField;
      CDSet4NON_CNT: TIntegerField;
      procedure QRBand4AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure FormCreate(Sender: TObject);
      procedure QRBand6BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure CDSet4CalcFields(DataSet: TDataSet);
   private
      fACCT_CD: string;
   public
   end;

var
   GC1270S3: TGC1270S3;

implementation

uses GCCommon,
   GC1270T;

{$R *.DFM}

// 합계찍은 후

procedure TGC1270S3.QRBand4AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   HideWait;
end;

procedure TGC1270S3.FormCreate(Sender: TObject);
begin
   fACCT_CD := '';
end;

procedure TGC1270S3.QRBand6BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   PAGE.Caption := '- ' + IntToStr(QuickRep1.PageNumber) + ' -';
end;

procedure TGC1270S3.CDSet4CalcFields(DataSet: TDataSet);
begin
   // 같은 부서코드,코드명은 지운다.
   if ((QuickRep1.RecordNumber = 0)) or
      (fACCT_CD <> CDSet4.FieldByName('ACCT_CD').AsString) then
   begin
      CDSet4.FieldByName('CaACCT_CD').AsString := CDSet4.FieldByName('ACCT_CD').AsString;
      CDSet4.FieldByName('CaACCT_NM').AsString := CDSet4.FieldByName('ACCT_NM').AsString;
      fACCT_CD := CDSet4.FieldByName('ACCT_CD').AsString;
   end
   else
   begin
      CDSet4.FieldByName('CaACCT_CD').AsString := '';
      CDSet4.FieldByName('CaACCT_NM').AsString := '';
   end;
end;

end.
