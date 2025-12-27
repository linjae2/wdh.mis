unit GC2203B;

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
   TGC2203R = class(TForm)
      CDSet1: TADOQuery;
      QuickRep1: TQuickRep;
      ColumnHeaderBand1: TQRBand;
      QRShape1: TQRShape;
      qrlbl_title: TQRLabel;
      qrme_term: TQRMemo;
      qrlbl_pre: TQRLabel;
      QRLabel6: TQRLabel;
      qrlbl_curr: TQRLabel;
      QRLabel2: TQRLabel;
      QRLabel8: TQRLabel;
      QRSysData1: TQRSysData;
      QRSysData2: TQRSysData;
      QRLabel5: TQRLabel;
      QRLabel4: TQRLabel;
      DetailBand1: TQRBand;
      qrdbtxt_currtot: TQRDBText;
      qrdbtxt_curamt: TQRDBText;
      qrdbtxt_pretot: TQRDBText;
      QRExpr9: TQRExpr;
      qrlbl_acctnm: TQRLabel;
      PageFooterBand1: TQRBand;
      SummaryBand1: TQRBand;
      QRLabel1: TQRLabel;
      qrlbl_preTot: TQRLabel;
      qrlbl_currAmt: TQRLabel;
      qrlbl_currTot: TQRLabel;
      qrlbl_hospi: TQRLabel;
      Label1: TLabel;
      QRLabel3: TQRLabel;
      procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRExpr9Print(sender: TObject; var Value: string);
      procedure qrdbtxt_pretotPrint(sender: TObject; var Value: string);
      procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
         var PrintReport: Boolean);
      procedure SummaryBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
   private
      f_preTot, f_currAmt,
         f_currTot: Double;                       //부채+자본에 대한 금액
      fi_acct1, fi_acct2, fi_acct3, fi_acct4: Double; //구성비 구하기 위한 누적변수
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC2203R: TGC2203R;

implementation

uses mUtils,
   GCCommon,
   GCCMNDMT;

{$R *.DFM}

procedure TGC2203R.DetailBand1BeforePrint(Sender: TQRCustomBand; var PrintBand: Boolean);
var
   sAcctBln, sAcctNm: string;
   iSize: Integer;
begin
   sAcctBln := CDSet1.FieldByName('acct_bln').AsString;
   sAcctNm := CDSet1.FieldByName('acct_cdnm').AsString;

   if ((Copy(sAcctBln, 1, 1) = '2') or (Copy(sAcctBln, 1, 1) = '3')) and
      (CDSet1.FieldByName('LEVL').AsString = '0') then
   begin
      f_preTot := f_preTot + CDSet1.FieldByName('pre_totamt').AsFloat;
      f_currAmt := f_currAmt + CDSet1.FieldByName('curr_amt').AsFloat;
      f_currTot := f_currTot + CDSet1.FieldByName('curr_totamt').AsFloat;
   end;

   //관,항,목,세목에 따라 (2칸씩 안으로) 들여쓰기 한다.
   iSize := (StrToIntDef(CDSet1.FieldByName('LEVL').AsString, 0) - 1) * 2;
   qrlbl_acctnm.Caption := strPAD('', iSize, ' ', 'L') + sAcctNm;

end;

procedure TGC2203R.QRExpr9Print(sender: TObject; var Value: string);
var
   icurr_amt: Double;
begin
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
               value := '0.00'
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
end;

procedure TGC2203R.qrdbtxt_pretotPrint(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', To_Number(Value));
   Value := Replace(Value, '-', '△');
end;

procedure TGC2203R.QuickRep1BeforePrint(Sender: TCustomQuickRep;
   var PrintReport: Boolean);
begin
   f_preTot := 0;
   f_currAmt := 0;
   f_currTot := 0;
   fi_acct1 := 0;
   fi_acct2 := 0;
   fi_acct3 := 0;
   fi_acct4 := 0;
end;

procedure TGC2203R.SummaryBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   qrlbl_preTot.Caption := FormatFloat('#,##0.00', f_preTot);
   qrlbl_currAmt.Caption := FormatFloat('#,##0.00', f_currAmt);
   qrlbl_currTot.Caption := FormatFloat('#,##0.00', f_currTot);
end;

end.
