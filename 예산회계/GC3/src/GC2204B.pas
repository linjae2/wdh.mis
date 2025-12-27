unit GC2204B;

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
   TGC2204R = class(TForm)
      CDSet1: TADOQuery;
      QuickRep1: TQuickRep;
      ColumnHeaderBand1: TQRBand;
      QRShape1: TQRShape;
      qrlbl_pre: TQRLabel;
      QRLabel6: TQRLabel;
      qrlbl_curr: TQRLabel;
      QRLabel2: TQRLabel;
      QRLabel8: TQRLabel;
      QRLabel1: TQRLabel;
      qrme_term: TQRMemo;
      qrlbl_title: TQRLabel;
      QRLabel5: TQRLabel;
      QRSysData2: TQRSysData;
      QRSysData1: TQRSysData;
      QRLabel4: TQRLabel;
      DetailBand1: TQRBand;
      qrdbtxt_currtot: TQRDBText;
      qrdbtxt_curamt: TQRDBText;
      qrdbtxt_pretot: TQRDBText;
      QRDBText1: TQRDBText;
      QRExpr1: TQRExpr;
      qrlbl_acctnm: TQRLabel;
      PageFooterBand1: TQRBand;
      SummaryBand1: TQRBand;
      QRLabel3: TQRLabel;
      qrlbl_preTot: TQRLabel;
      qrlbl_currAdd: TQRLabel;
      qrlbl_currTot: TQRLabel;
      qrlbl_currDis: TQRLabel;
      qrlbl_hospi: TQRLabel;
      Label1: TLabel;
      QRLabel7: TQRLabel;
      procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRExpr1Print(sender: TObject; var Value: string);
      procedure qrdbtxt_currtotPrint(sender: TObject; var Value: string);
      procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
         var PrintReport: Boolean);
      procedure SummaryBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
   private
      f_preTot, f_currAdd, f_currDis,
         f_currTot: Double;                       //부채+자본에 대한 금액
      fi_acct1, fi_acct2, fi_acct3, fi_acct4: Double; //구성비 구하기 위한 누적변수
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC2204R: TGC2204R;

implementation

uses mUtils,
   GCCommon,
   GCCMNDMT;

{$R *.DFM}

procedure TGC2204R.DetailBand1BeforePrint(Sender: TQRCustomBand; var PrintBand: Boolean);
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
      f_currAdd := f_currAdd + CDSet1.FieldByName('curr_add').AsFloat;
      f_currDis := f_currDis + CDSet1.FieldByName('curr_dis').AsFloat;
      f_currTot := f_currTot + CDSet1.FieldByName('curr_totamt').AsFloat;
   end;

   iSize := (StrToIntDef(CDSet1.FieldByName('LEVL').AsString, 0) - 1) * 2;
   qrlbl_acctnm.Caption := strPAD('', iSize, ' ', 'L') + sAcctNm;
end;

procedure TGC2204R.QRExpr1Print(sender: TObject; var Value: string);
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

procedure TGC2204R.qrdbtxt_currtotPrint(sender: TObject;
   var Value: string);
begin
   Value := FormatFloat('#,##0', To_Number(Value));
   Value := Replace(Value, '-', '△');
end;

procedure TGC2204R.QuickRep1BeforePrint(Sender: TCustomQuickRep;
   var PrintReport: Boolean);
begin
   f_preTot := 0;
   f_currAdd := 0;
   f_currDis := 0;
   f_currTot := 0;
   fi_acct1 := 0;
   fi_acct2 := 0;
   fi_acct3 := 0;
   fi_acct4 := 0;
end;

procedure TGC2204R.SummaryBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   qrlbl_preTot.Caption := FormatFloat('#,##0.00', f_preTot);
   qrlbl_currAdd.Caption := FormatFloat('#,##0.00', f_currAdd);
   qrlbl_currDis.Caption := FormatFloat('#,##0.00', f_currDis);
   qrlbl_currTot.Caption := FormatFloat('#,##0.00', f_currTot);
end;

end.
