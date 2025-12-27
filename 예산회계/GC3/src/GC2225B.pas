unit GC2225B;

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
   ExtCtrls,
   StdCtrls,
   ADODB;

type
   TGC2225R = class(TForm)
      CDSet1: TADOQuery;
      QuickRep1: TQuickRep;
      ColumnHeaderBand1: TQRBand;
      QRShape1: TQRShape;
      qrlbl_title: TQRLabel;
      qrme_term: TQRMemo;
      qrlbl_pre: TQRLabel;
      QRLabel6: TQRLabel;
      qrlbl_curr: TQRLabel;
      QRLabel8: TQRLabel;
      QRLabel1: TQRLabel;
      QRLabel2: TQRLabel;
      QRLabel3: TQRLabel;
      QRLabel7: TQRLabel;
      QRLabel9: TQRLabel;
      QRLabel5: TQRLabel;
      QRSysData2: TQRSysData;
      QRSysData1: TQRSysData;
      QRLabel4: TQRLabel;
      DetailBand1: TQRBand;
      qrdbtxt_curr_totamt2: TQRDBText;
      qrdbtxt_pre_totamt1: TQRDBText;
      qrdbtxt_accnm: TQRDBText;
      qrdbtxt_pre_totamt2: TQRDBText;
      qrdbtxt_curr_totamt1: TQRDBText;
      QRExpr4: TQRExpr;
      QRExpr8: TQRExpr;
      QRBand2: TQRBand;
      qrex_sumcurrtot1: TQRExpr;
      qrex_sumpretot1: TQRExpr;
      qrex_sumcurrtot2: TQRExpr;
      qrex_sumpretot2: TQRExpr;
      qrex_sumcurramt1: TQRExpr;
      qrex_sumcurramt2: TQRExpr;
      QRLabel10: TQRLabel;
      PageFooterBand1: TQRBand;
      Label1: TLabel;
      qrlbl_hospi: TQRLabel;
      QRLabel11: TQRLabel;
      procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRExpr8Print(sender: TObject; var Value: string);
      procedure QRExpr4Print(sender: TObject; var Value: string);
      procedure qrdbtxt_pre_totamt2Print(sender: TObject; var Value: string);
      procedure qrdbtxt_curr_totamt1Print(sender: TObject;
         var Value: string);
      procedure qrex_sumpretot1Print(sender: TObject; var Value: string);
      procedure qrex_sumcurrtot2Print(sender: TObject; var Value: string);
      procedure qrex_sumcurrtot1Print(sender: TObject; var Value: string);
      procedure qrex_sumcurramt1Print(sender: TObject; var Value: string);
      procedure qrex_sumcurramt2Print(sender: TObject; var Value: string);
      procedure qrex_sumpretot2Print(sender: TObject; var Value: string);
      procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
         var PrintReport: Boolean);
      procedure QRBand2BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
   private
      { Private declarations }
      fpre_tot1, fpre_tot2,
         fcurr_amt1, fcurr_amt2,
         fcurr_tot1, fcurr_tot2: Double;
   public
      { Public declarations }
      f_profit: Double;
      fcurr_profit: Double;
      fpre_profit: Double;
   end;

var
   GC2225R: TGC2225R;

implementation

uses mUtils,
   GCCommon,
   GCCMNDMT;

{$R *.DFM}

procedure TGC2225R.DetailBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin

   //누계사항 표시안함.
   if Copy(CDSet1.FieldByName('ACCT_BLN').Value, 2, 1) = '9' then
      PrintBand := False;
end;

procedure TGC2225R.QRExpr8Print(sender: TObject; var Value: string);
var
   iCsum: Double;
begin
   if CDSet1.FieldByName('CD_YN').Value = 'C' then
      (*대변계정일경우는 당월증가 *)
      iCsum := To_Number(CDSet1.FieldByName('CURR_ADD').AsString)
   else
      (* 차변계정일경우는 당월감소 *)
      iCsum := To_Number(CDSet1.FieldByName('CURR_DIS').AsString);

   Value := FormatFloat('#,##0', iCsum);

   // 목계정의 합계만 구한다. (04-12-17)
   if CDSet1.FieldByName('LEVL').AsInteger <= 3 then
      fcurr_amt2 := fcurr_amt2 + To_Number(Value);

   Value := Replace(Value, '-', '△');
end;

procedure TGC2225R.QRExpr4Print(sender: TObject; var Value: string);
var
   iDsum: Double;
begin
   (*대변계정일경우는 당월증가 *)
   if CDSet1.FieldByName('CD_YN').Value = 'D' then
      iDsum := To_Number(CDSet1.FieldByName('CURR_ADD').AsString)
   else                                           (* 차변계정일경우는 당월감소 *)
      iDsum := To_Number(CDSet1.FieldByName('CURR_DIS').AsString);
   Value := FormatFloat('#,##0', iDsum);

   // 목계정의 합계만 구한다. (04-12-17)
   if CDSet1.FieldByName('LEVL').AsInteger <= 3 then
      fcurr_amt1 := fcurr_amt1 + To_Number(Value);

   Value := Replace(Value, '-', '△');
end;

procedure TGC2225R.qrdbtxt_pre_totamt2Print(sender: TObject; var Value: string);
begin
   (*차변계정일경우만 잔액표시*)
   if CDSet1.FieldByName('CD_YN').Value = 'D' then
      Value := '0'
   else
      Value := FormatFloat('#,##0', To_Number(Value));

   // 목계정의 합계만 구한다. (04-12-17)
   if CDSet1.FieldByName('LEVL').AsInteger <= 3 then
   begin

      if Sender = qrdbtxt_curr_totamt2 then
         fcurr_tot2 := fcurr_tot2 + To_Number(Value)
      else
         fpre_tot2 := fpre_tot2 + To_Number(Value);
   end;

   Value := Replace(Value, '-', '△');
end;

procedure TGC2225R.qrdbtxt_curr_totamt1Print(sender: TObject; var Value: string);
begin
   (*대변계정일경우만 잔액표시*)
   if CDSet1.FieldByName('CD_YN').Value = 'C' then
      Value := '0'
   else
      Value := FormatFloat('#,##0', To_Number(Value));

   // 목계정의 합계만 구한다. (04-12-17)
   if CDSet1.FieldByName('LEVL').AsInteger <= 3 then
   begin
      if Sender = qrdbtxt_curr_totamt1 then
         fcurr_tot1 := fcurr_tot1 + To_Number(Value)
      else
         fpre_tot1 := fpre_tot1 + To_Number(Value);
   end;

   Value := Replace(Value, '-', '△');
end;

procedure TGC2225R.qrex_sumpretot1Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fpre_tot1);
   Value := Replace(Value, '-', '△');
end;

procedure TGC2225R.qrex_sumcurrtot2Print(sender: TObject;
   var Value: string);
begin
   Value := FormatFloat('#,##0', fcurr_tot2);
   Value := Replace(Value, '-', '△');
end;

procedure TGC2225R.qrex_sumcurrtot1Print(sender: TObject;
   var Value: string);
begin
   Value := FormatFloat('#,##0', fcurr_tot1);
   Value := Replace(Value, '-', '△');
end;

procedure TGC2225R.qrex_sumcurramt1Print(sender: TObject;
   var Value: string);
begin
   Value := FormatFloat('#,##0', fcurr_amt1);
   Value := Replace(Value, '-', '△');
end;

procedure TGC2225R.qrex_sumcurramt2Print(sender: TObject;
   var Value: string);
begin
   Value := FormatFloat('#,##0', fcurr_amt2);
   Value := Replace(Value, '-', '△');
end;

procedure TGC2225R.qrex_sumpretot2Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fpre_tot2);
   Value := Replace(Value, '-', '△');
end;

procedure TGC2225R.QuickRep1BeforePrint(Sender: TCustomQuickRep;
   var PrintReport: Boolean);
begin
   fpre_tot1 := 0;
   fpre_tot2 := 0;
   fcurr_amt1 := 0;
   fcurr_amt2 := 0;
   fcurr_tot1 := 0;
   fcurr_tot2 := 0;
end;

procedure TGC2225R.QRBand2BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin

   //
   //2010년 
   //


   // 잔액
   if f_profit < 0 then
   begin
      fcurr_tot1 := fcurr_tot1 - f_profit * -1;
   end
   else
   begin
      fcurr_tot2 := fcurr_tot2 - f_profit;
   end;

   // 당월
   if fcurr_profit < 0 then
   begin
      fcurr_amt1 := fcurr_amt1 - fcurr_profit * -1;
   end
   else
   begin
      fcurr_amt2 := fcurr_amt2 - fcurr_profit;
   end;

   // 전월

   if fpre_profit < 0 then
   begin
      fpre_tot1 := fpre_tot1 - fpre_profit * -1;
   end
   else
   begin
      fpre_tot2 := fpre_tot2 - fpre_profit;
   end;

end;

end.
