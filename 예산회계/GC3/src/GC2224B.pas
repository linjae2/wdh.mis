unit GC2224B;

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
   TGC2224R = class(TForm)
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
      QRLabel5: TQRLabel;
      QRSysData2: TQRSysData;
      QRSysData1: TQRSysData;
      QRLabel4: TQRLabel;
      DetailBand1: TQRBand;
      qrdbtxt_currtot1: TQRDBText;
      qrdbtxt_accnm: TQRDBText;
      qrdbtxt_currtot2: TQRDBText;
      qrex_dsum1: TQRExpr;
      qrex_dsum2: TQRExpr;
      QRBand2: TQRBand;
      QRExpr5: TQRExpr;
      QRExpr6: TQRExpr;
      QRExpr7: TQRExpr;
      QRExpr1: TQRExpr;
      QRLabel10: TQRLabel;
      PageFooterBand1: TQRBand;
      Label1: TLabel;
      qrlbl_hospi: TQRLabel;
      QRLabel7: TQRLabel;
      procedure qrdbtxt_currtot2Print(sender: TObject; var Value: string);
      procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure qrdbtxt_curamt1Print(sender: TObject; var Value: string);
      procedure qrex_dsum2Print(sender: TObject; var Value: string);
      procedure qrex_dsum1Print(sender: TObject; var Value: string);
      procedure QRExpr1Print(sender: TObject; var Value: string);
      procedure QRExpr6Print(sender: TObject; var Value: string);
      procedure QRExpr5Print(sender: TObject; var Value: string);
      procedure QRExpr7Print(sender: TObject; var Value: string);
      procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
         var PrintReport: Boolean);
      procedure QRBand2BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
   private
      fcurr_amt1, fcurr_amt2,
         fcurr_tot1, fcurr_tot2: Double;
      { Private declarations }
   public
      { Public declarations }
      f_profit: Double;
      fcurr_profit: Double;
      fpre_profit: Double;
   end;

var
   GC2224R: TGC2224R;

implementation

uses mUtils,
   GCCommon,
   GCCMNDMT;

{$R *.DFM}

procedure TGC2224R.qrdbtxt_currtot2Print(sender: TObject; var Value: string);
begin
   if CDSet1.FieldByName('CD_YN').Value = 'D' then
      Value := '0'
   else
      Value := FormatFloat('#,##0', To_Number(Value));

   // 목계정의 합계만 구한다. (04-12-17)
   if (CDSet1.FieldByName('LEVL').AsInteger <= 3) then
      fcurr_tot2 := fcurr_tot2 + To_Number(Value);

   Value := Replace(Value, '-', '△');
end;

procedure TGC2224R.DetailBand1BeforePrint(Sender: TQRCustomBand; var PrintBand: Boolean);
begin
   //누계사항 표시안함.
   if Copy(CDSet1.FieldByName('ACCT_BLN').Value, 2, 1) = '9' then
      PrintBand := False;
end;

procedure TGC2224R.qrdbtxt_curamt1Print(sender: TObject;
   var Value: string);
begin
   if CDSet1.FieldByName('CD_YN').Value = 'C' then
      Value := '0'
   else
      Value := FormatFloat('#,##0', To_Number(Value));

   // 목계정의 합계만 구한다. (04-12-17)
   if CDSet1.FieldByName('LEVL').AsInteger <= 3 then
      fcurr_tot1 := fcurr_tot1 + To_Number(Value);

   Value := Replace(Value, '-', '△');
end;

procedure TGC2224R.qrex_dsum2Print(sender: TObject; var Value: string);
var
   iCsum: Double;
begin
   iCsum := 0;

   (*대변계정일경우는 전월잔액+당월증가 *)
   if CDSet1.FieldByName('CD_YN').Value = 'C' then
   begin
      iCsum := To_Number(CDSet1.FieldByName('PRE_TOTAMT').AsString);
      iCsum := iCsum + To_Number(CDSet1.FieldByName('CURR_ADD').AsString);
   end
   else                                           (* 차변계정일경우는 당월감소 *)
      iCsum := iCsum + To_Number(CDSet1.FieldByName('CURR_DIS').AsString);
   Value := FormatFloat('#,##0', iCsum);

   // 목계정의 합계만 구한다. (04-12-17)
   if CDSet1.FieldByName('LEVL').AsInteger <= 3 then
      fcurr_amt2 := fcurr_amt2 + To_Number(Value);

   Value := Replace(Value, '-', '△');
end;

procedure TGC2224R.qrex_dsum1Print(sender: TObject; var Value: string);
var
   iDsum: Double;
begin
   iDsum := 0;

   (*차변계정일경우는 전월잔액+당월증가 *)
   if CDSet1.FieldByName('CD_YN').Value = 'D' then
   begin
      iDsum := To_Number(CDSet1.FieldByName('PRE_TOTAMT').AsString);
      iDsum := iDsum + To_Number(CDSet1.FieldByName('CURR_ADD').AsString);
   end
   else                                           (* 대변계정일경우는 당월감소 *)
      iDsum := iDsum + To_Number(CDSet1.FieldByName('CURR_DIS').AsString);
   Value := FormatFloat('#,##0', iDsum);

   // 목계정의 합계만 구한다. (04-12-17)
   if CDSet1.FieldByName('LEVL').AsInteger <= 3 then
      fcurr_amt1 := fcurr_amt1 + To_Number(Value);

   Value := Replace(Value, '-', '△');
end;

procedure TGC2224R.QRExpr1Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fcurr_amt2);
   Value := Replace(Value, '-', '△');
end;

procedure TGC2224R.QRExpr6Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fcurr_amt1);
   Value := Replace(Value, '-', '△');
end;

procedure TGC2224R.QRExpr5Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fcurr_tot1);
   Value := Replace(Value, '-', '△');
end;

procedure TGC2224R.QRExpr7Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fcurr_tot2);
   Value := Replace(Value, '-', '△');
end;

procedure TGC2224R.QuickRep1BeforePrint(Sender: TCustomQuickRep;
   var PrintReport: Boolean);
begin
   fcurr_amt1 := 0;
   fcurr_amt2 := 0;
   fcurr_tot1 := 0;
   fcurr_tot2 := 0;
end;

procedure TGC2224R.QRBand2BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin

   if f_profit < 0 then
   begin
      fcurr_amt1 := fcurr_amt1 - f_profit * -1;
      fcurr_tot1 := fcurr_tot1 - f_profit * -1;
   end
   else
   begin
      fcurr_amt2 := fcurr_amt2 - f_profit;
      fcurr_tot2 := fcurr_tot2 - f_profit;
   end;

end;

end.
