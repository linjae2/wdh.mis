unit GC1270T1;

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
   TGC1270S1 = class(TForm)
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
      CDSet1: TADOQuery;
      CDSet1CaDEPT_CD: TStringField;
      CDSet1CaDEPT_NM: TStringField;
      CDSet1ACCT_CD: TStringField;
      CDSet1ACCT_NM: TStringField;
      CDSet1DEPT_CD: TStringField;
      CDSet1DEPT_NM: TStringField;
      CDSet1IPGO_MONY: TBCDField;
      CDSet1IPGO_CNT: TIntegerField;
      CDSet1RPLC_MONY: TBCDField;
      CDSet1RPLC_CNT: TIntegerField;
      CDSet1FINS_MONY: TBCDField;
      CDSet1FINS_CNT: TIntegerField;
      CDSet1NON_MONY: TBCDField;
      CDSet1NON_CNT: TIntegerField;
      QRLabel45: TQRLabel;
      procedure QRBand4AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure CDSet1CalcFields(DataSet: TDataSet);
      procedure FormCreate(Sender: TObject);
      procedure QRBand6BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
   private
      fDEPT_CD: string;
   public
   end;

var
   GC1270S1: TGC1270S1;

implementation

uses GCCommon,
   GC1270T;

{$R *.DFM}

// 합계찍은 후

procedure TGC1270S1.QRBand4AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   HideWait;
end;

procedure TGC1270S1.CDSet1CalcFields(DataSet: TDataSet);
begin
   // 같은 부서코드,코드명은 지운다.
   if ((QuickRep1.RecordNumber = 0)) or
      (fDEPT_CD <> CDSet1.FieldByName('DEPT_CD').AsString) then
   begin
      CDSet1.FieldByName('CaDEPT_CD').AsString := CDSet1.FieldByName('DEPT_CD').AsString;
      CDSet1.FieldByName('CaDEPT_NM').AsString := CDSet1.FieldByName('DEPT_NM').AsString;
      fDEPT_CD := CDSet1.FieldByName('DEPT_CD').AsString;
   end
   else
   begin
      CDSet1.FieldByName('CaDEPT_CD').AsString := '';
      CDSet1.FieldByName('CaDEPT_NM').AsString := '';
   end;
end;

procedure TGC1270S1.FormCreate(Sender: TObject);
begin
   fDEPT_CD := '';
end;

procedure TGC1270S1.QRBand6BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   PAGE.Caption := '- ' + IntToStr(QuickRep1.PageNumber) + ' -';
end;

end.
