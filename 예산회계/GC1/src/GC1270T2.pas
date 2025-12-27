unit GC1270T2;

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
   TGC1270S2 = class(TForm)
      QuickRep1: TQuickRep;
      QRBand1: TQRBand;
      Qrl_Title: TQRLabel;
      QRBand2: TQRBand;
      QRLabel3: TQRLabel;
      QRLabel4: TQRLabel;
      QRLabel6: TQRLabel;
      QRLabel12: TQRLabel;
      QRLabel7: TQRLabel;
      QRLabel9: TQRLabel;
      DetailBand1: TQRBand;
      QRDBText1: TQRDBText;
      QRDBText4: TQRDBText;
      QRDBText5: TQRDBText;
      QRDBText7: TQRDBText;
      QRDBText9: TQRDBText;
      QRDBVendor: TQRDBText;
      QRBand3: TQRBand;
      QRBand4: TQRBand;
      PAGE: TQRLabel;
      QRLabel2: TQRLabel;
      QRLabel5: TQRLabel;
      QRDBText2: TQRDBText;
      QRDBText3: TQRDBText;
      QRDBText10: TQRDBText;
      QRDBText11: TQRDBText;
      QRGroup1: TQRGroup;
      QRBand5: TQRBand;
      QRExpr7: TQRExpr;
      QRLabel11: TQRLabel;
      QRExpr1: TQRExpr;
      QRLabel1: TQRLabel;
      QRSysData1: TQRSysData;
      CDSet1: TADOQuery;
      CDSet1PUTIN_NO: TStringField;
      CDSet1DEPT_CD: TStringField;
      CDSet1FIS_DTE: TStringField;
      CDSet1ORDER_DTE: TStringField;
      CDSet1ROWNO: TIntegerField;
      CDSet1COST_UNT: TStringField;
      CDSet1ACCT_CD: TStringField;
      CDSet1VENDOR_CD: TStringField;
      CDSet1MONY: TBCDField;
      CDSet1OG_SCHDTE: TStringField;
      CDSet1OG_DTE: TStringField;
      CDSet1CHECK_NO: TStringField;
      CDSet1DELAY_DAYS: TIntegerField;
      CDSet1DELAY_MONY: TBCDField;
      CDSet1TEXT: TStringField;
      CDSet1VENDOR_NM: TStringField;
      CDSet1ACCNO: TStringField;
      CDSet1DEPT_NM: TStringField;
      CDSet1ACCT_NM: TStringField;
      CDSet1CaDEPT_NM: TStringField;
      CDSet1CaDEPT_CD: TStringField;
      CDSet1CaACCT_CD: TStringField;
      CDSet1CaACCT_NM: TStringField;
      QRLabel45: TQRLabel;
      QRGroup2: TQRGroup;
      QRBand6: TQRBand;
      QRExpr2: TQRExpr;
      QRLabel8: TQRLabel;
      QRExpr3: TQRExpr;
      procedure QRBand3AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure QRBand4BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure CDSet1CalcFields(DataSet: TDataSet);
      procedure FormCreate(Sender: TObject);
   private
      fDEPT_CD: string;
      fACCT_CD: string;
   public
      { Public declarations }
   end;

var
   GC1270S2: TGC1270S2;

implementation

uses GCCommon,
   GCCmnDMT;

{$R *.DFM}

procedure TGC1270S2.QRBand3AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   HideWait;
end;

procedure TGC1270S2.QRBand4BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   PAGE.Caption := '- ' + IntToStr(QuickRep1.PageNumber) + ' -';
end;

procedure TGC1270S2.CDSet1CalcFields(DataSet: TDataSet);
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

   // 같은 계정코드,계정명은 지운다.
   if ((QuickRep1.RecordNumber = 0)) or
      (fACCT_CD <> CDSet1.FieldByName('ACCT_CD').AsString) then
   begin
      CDSet1.FieldByName('CaACCT_CD').AsString := CDSet1.FieldByName('ACCT_CD').AsString;
      CDSet1.FieldByName('CaACCT_NM').AsString := CDSet1.FieldByName('ACCT_NM').AsString;
      fACCT_CD := CDSet1.FieldByName('ACCT_CD').AsString;
   end
   else
   begin
      CDSet1.FieldByName('CaACCT_CD').AsString := '';
      CDSet1.FieldByname('CaACCT_NM').AsString := '';
   end;
end;

procedure TGC1270S2.FormCreate(Sender: TObject);
begin
   fDEPT_CD := '';
end;

end.
