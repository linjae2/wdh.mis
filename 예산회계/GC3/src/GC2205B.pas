unit GC2205B;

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
   Db,
   DBClient,
   Qrctrls,
   quickrpt,
   StdCtrls,
   ExtCtrls,
   ADODB;

type
   TGC2205R = class(TForm)
      CDSet1: TADOQuery;
      QuickRep1: TQuickRep;
      ColumnHeaderBand1: TQRBand;
      QRShape1: TQRShape;
      QRLabel4: TQRLabel;
      QRLabel5: TQRLabel;
      qrlbl_pre: TQRLabel;
      QRLabel6: TQRLabel;
      qrlbl_curr: TQRLabel;
      QRLabel2: TQRLabel;
      QRLabel8: TQRLabel;
      QRLabel1: TQRLabel;
      QRLabel3: TQRLabel;
      QRLabel7: TQRLabel;
      QRLabel9: TQRLabel;
      QRLabel10: TQRLabel;
      QRLabel11: TQRLabel;
      QRLabel12: TQRLabel;
      QRLabel13: TQRLabel;
      QRLabel14: TQRLabel;
      QRLabel15: TQRLabel;
      QRLabel16: TQRLabel;
      QRLabel17: TQRLabel;
      QRShape2: TQRShape;
      QRShape3: TQRShape;
      qrme_term: TQRMemo;
      qrlbl_title: TQRLabel;
      QRSysData1: TQRSysData;
      QRSysData2: TQRSysData;
      DetailBand1: TQRBand;
      QRDBText2: TQRDBText;
      QRDBText4: TQRDBText;
      QRDBText6: TQRDBText;
      QRExpr5: TQRExpr;
      qrlbl_acctnm: TQRLabel;
      QRLabel18: TQRLabel;
      QRLabel20: TQRLabel;
      QRLabel21: TQRLabel;
      QRLabel22: TQRLabel;
      PageFooterBand1: TQRBand;
      SummaryBand1: TQRBand;
      QRLabel19: TQRLabel;
      qrlbl_preTot: TQRLabel;
      qrlbl_preyrTot: TQRLabel;
      qrlbl_currTot: TQRLabel;
      qrlbl_totC_A: TQRLabel;
      qrlbl_totC_B: TQRLabel;
      qrlbl_hospi: TQRLabel;
      Label1: TLabel;
      QRLabel23: TQRLabel;
      procedure QRDBText2Print(sender: TObject; var Value: string);
      procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRLabel18Print(sender: TObject; var Value: string);
      procedure QRLabel20Print(sender: TObject; var Value: string);
      procedure QRLabel22Print(sender: TObject; var Value: string);
      procedure QRLabel21Print(sender: TObject; var Value: string);
      procedure QRExpr5Print(sender: TObject; var Value: string);
      procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
         var PrintReport: Boolean);
      procedure SummaryBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
   private
      f_preyrTot, f_preTot,
         f_currTot: Double;                       //부채+자본에 대한 금액
      fi_acct1, fi_acct2, fi_acct3, fi_acct4: Double; //구성비 구하기 위한 누적변수
   public
      { Public declarations }
   end;

var
   GC2205R: TGC2205R;

implementation

uses mUtils,
   GCCommon,
   GCCMNDMT;

{$R *.DFM}

procedure TGC2205R.QRDBText2Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', To_Number(Value));
   Value := Replace(Value, '-', '△');
end;

procedure TGC2205R.DetailBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
var
   sAcctBln, sAcctNm: string;
   iSize: Integer;
begin
   sAcctBln := CDSet1.FieldByName('acct_bln').AsString;
   sAcctNm := CDSet1.FieldByName('acct_cdnm').AsString;

   if ((Copy(sAcctBln, 1, 1) = '2') or (Copy(sAcctBln, 1, 1) = '3')) and
      (CDSet1.FieldByName('LEVL').AsString = '0') then
   begin
      f_preyrTot := f_preyrTot + CDSet1.FieldByName('preyr_totamt').AsFloat;
      f_preTot := f_preTot + CDSet1.FieldByName('pre_totamt').AsFloat;
      f_currTot := f_currTot + CDSet1.FieldByName('curr_totamt').AsFloat;
   end;

   //관,항,목,세목에 따라 (2칸씩 안으로) 들여쓰기 한다.
   iSize := (StrToIntDef(CDSet1.FieldByName('LEVL').AsString, 0) - 1) * 2;
   qrlbl_acctnm.Caption := strPAD('', iSize, ' ', 'L') + sAcctNm;
end;

procedure TGC2205R.QRLabel18Print(sender: TObject; var Value: string);
var
   ipreyrAmt, icurrAmt: Double;
begin
   ipreyrAmt := To_Number(CDSet1.FieldByName('preyr_totamt').AsString);
   icurrAmt := To_Number(CDSet1.FieldByName('curr_totamt').AsString);
   Value := FormatFloat('#,##0', (icurrAmt - ipreyrAmt));
   Value := Replace(Value, '-', '△');
end;

procedure TGC2205R.QRLabel20Print(sender: TObject; var Value: string);
var
   ipreAmt, icurrAmt: Double;
begin
   ipreAmt := To_Number(CDSet1.FieldByName('pre_totamt').AsString);
   icurrAmt := To_Number(CDSet1.FieldByName('curr_totamt').AsString);
   Value := FormatFloat('#,##0', (icurrAmt - ipreAmt));
   Value := Replace(Value, '-', '△');
end;

procedure TGC2205R.QRLabel22Print(sender: TObject; var Value: string);
var
   ipreyrAmt, icurrAmt: Double;
begin
   ipreyrAmt := To_Number(CDSet1.FieldByName('preyr_totamt').AsString);
   icurrAmt := To_Number(CDSet1.FieldByName('curr_totamt').AsString);
   if ipreyrAmt = 0 then
      Value := '0'
   else
      Value := FormatFloat('#,##0.00', ((icurrAmt - ipreyrAmt) / ipreyrAmt));
end;

procedure TGC2205R.QRLabel21Print(sender: TObject; var Value: string);
var
   ipreAmt, icurrAmt: Double;
begin
   ipreAmt := To_Number(CDSet1.FieldByName('preyr_totamt').AsString);
   icurrAmt := To_Number(CDSet1.FieldByName('curr_totamt').AsString);
   if ipreAmt = 0 then
      Value := '0'
   else
      Value := FormatFloat('#,##0.00', ((icurrAmt - ipreAmt) / ipreAmt));
end;

procedure TGC2205R.QRExpr5Print(sender: TObject; var Value: string);
var
   icurr_amt: Double;
begin
   try
      icurr_amt := To_Number(CDSet1.FieldByName('curr_totamt').AsString);
      case StrToIntDef(CDSet1.FieldByName('levl').AsString, 0) of
         1:
            begin
               fi_acct1 := icurr_amt;
               if fi_acct1 = 0 then
                  Value := '0.00'
               else
                  Value := FormatFloat('#,##0.00', icurr_amt / fi_acct1);
            end;
         2:
            begin
               fi_acct2 := icurr_amt;
               if fi_acct1 = 0 then
                  Value := '0.00'
               else
                  Value := FormatFloat('#,##0.00', icurr_amt / fi_acct1);
            end;
         3:
            begin
               fi_acct3 := icurr_amt;
               if fi_acct2 = 0 then
                  Value := '0.00'
               else
                  Value := FormatFloat('#,##0.00', icurr_amt / fi_acct2);
            end;
         4:
            begin
               fi_acct4 := icurr_amt;
               if fi_acct3 = 0 then
                  Value := '0.00'
               else
                  Value := FormatFloat('#,##0.00', icurr_amt / fi_acct3);
            end;
         5:
            begin
               if fi_acct4 = 0 then
                  Value := '0.00'
               else
                  Value := FormatFloat('#,##0.00', icurr_amt / fi_acct4);
            end;
      end;
   except
      Value := '0.00';
   end;
end;

procedure TGC2205R.QuickRep1BeforePrint(Sender: TCustomQuickRep;
   var PrintReport: Boolean);
begin
   f_preyrTot := 0;
   f_preTot := 0;
   f_currTot := 0;
   fi_acct1 := 0;
   fi_acct2 := 0;
   fi_acct3 := 0;
   fi_acct4 := 0;
end;

procedure TGC2205R.SummaryBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   qrlbl_preyrTot.Caption := FormatFloat('#,##0.00', f_preyrTot);
   qrlbl_preTot.Caption := FormatFloat('#,##0.00', f_preTot);
   qrlbl_currTot.Caption := FormatFloat('#,##0.00', f_currTot);
   qrlbl_totC_A.Caption := FormatFloat('#,##0.00', f_currTot - f_preyrTot);
   qrlbl_totC_B.Caption := FormatFloat('#,##0.00', f_currTot - f_preTot);
end;

end.
