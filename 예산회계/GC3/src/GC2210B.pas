unit GC2210B;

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
   Qrctrls,
   quickrpt,
   StdCtrls,
   ExtCtrls,
   ADODB,
   Variants;

type
   TGC2210R = class(TForm)
      QuickRep1: TQuickRep;
      ColumnHeaderBand1: TQRBand;
      Label1: TLabel;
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
      qrlbl_hospi: TQRLabel;
      DetailBand1: TQRBand;
      QRExpr1: TQRExpr;
      qrlbl_acctnm: TQRLabel;
      qrlbl_pre_totamt: TQRLabel;
      qrlbl_curr_add: TQRLabel;
      qrlbl_curr_totamt: TQRLabel;
      qrlbl_curr_dis: TQRLabel;
      PageFooterBand1: TQRBand;
      QRLabel4: TQRLabel;
      QRLabel3: TQRLabel;
      procedure qrlbl_curr_totamtPrint(sender: TObject; var Value: string);
      procedure QRExpr1Print(sender: TObject; var Value: string);
      procedure QuickRep1NeedData(Sender: TObject; var MoreData: Boolean);
   private
      { Private declarations }
      rc: LongInt;
      iIdx: Integer;
      //vacct_bln,
      vacct_cd, vacct_cdnm, vlevl, vcd_yn,
         vpreyr_totamt, vpreyr_amt,
         vpre_totamt, vcurr_add,
         vcurr_dis, vcurr_amt, vcurr_totamt: variant;
      fBUNMO: Double;
      { Private declarations }
   public
      function MakeData(lsQuery: string): LongInt;

   end;

var
   GC2210R: TGC2210R;

implementation

uses mUtils,
   GCCommon,
   GCCMNDMT;

{$R *.DFM}

function TGC2210R.MakeData(lsQuery: string): LongInt;
var
   ADOQuery9: TADOQuery;
   liInx: Integer;
begin
   liInx := 0;
   Result := liInx;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := GCCmnDMS.ADOConnection1;

      with ADOQuery9 do
      begin
         Close;
         SQL.Clear;
         SQL.Text := lsQuery;
         Open;

         rc := RecordCount;
         if rc > 0 then
         begin
            vacct_cd := VarArrayCreate([0, rc - 1], VarOleStr);
            vacct_cdnm := VarArrayCreate([0, rc - 1], VarOleStr);
            vlevl := VarArrayCreate([0, rc - 1], VarOleStr);
            vcd_yn := VarArrayCreate([0, rc - 1], VarOleStr);
            vpreyr_totamt := VarArrayCreate([0, rc - 1], VarOleStr);
            vpreyr_amt := VarArrayCreate([0, rc - 1], VarOleStr);
            vpre_totamt := VarArrayCreate([0, rc - 1], VarOleStr);
            vcurr_add := VarArrayCreate([0, rc - 1], VarOleStr);
            vcurr_dis := VarArrayCreate([0, rc - 1], VarOleStr);
            vcurr_amt := VarArrayCreate([0, rc - 1], VarOleStr);
            vcurr_totamt := VarArrayCreate([0, rc - 1], VarOleStr);

            fBUNMO := 0;
            liInx := 0;
            First;
            while not Eof do
            begin
               // 구성비를 구하기 위함 (모든계정의 금액을 의료수익(40000)의 금액으로 나눠줘야함 (04-11-30))
               if FieldByName('ACCT_CD').AsString = '40000' then
                  fBUNMO := FieldByName('CURR_TOTAMT').AsFloat;

               vacct_cd[liInx] := FieldByName('ACCT_CD').AsString;
               vacct_cdnm[liInx] := FieldByName('ACCT_CDNM').AsString;
               vlevl[liInx] := IntToStr(FieldByName('LEVL').AsInteger);
               vcd_yn[liInx] := FieldByName('CD_YN').AsString;
               vpreyr_totamt[liInx] := FloatToStr(FieldByName('PREYR_TOTAMT').AsFloat);
               vpreyr_amt[liInx] := FloatToStr(FieldByName('PREYR_AMT').AsFloat);
               vpre_totamt[liInx] := FloatToStr(FieldByName('PRE_TOTAMT').AsFloat);
               vcurr_add[liInx] := FloatToStr(FieldByName('CURR_ADD').AsFloat);
               vcurr_dis[liInx] := FloatToStr(FieldByName('CURR_DIS').AsFloat);
               vcurr_amt[liInx] := FloatToStr(FieldByName('CURR_AMT').AsFloat);
               vcurr_totamt[liInx] := FloatToStr(FieldByName('CURR_TOTAMT').AsFloat);
               Inc(liInx);
               Next;
            end;
         end;
      end;
   except
      on E: Exception do
      begin
         MessageDlgTimer(E.Message);
         Exit;
      end;
   end;

   result := rc;
end;

procedure TGC2210R.QuickRep1NeedData(Sender: TObject; var MoreData: Boolean);
var
   iSize: Integer;
begin
   if iIdx >= (rc) then
   begin
      MoreData := False;
      iIdx := 0;
      Exit;
   end;

   MoreData := True;
   Inc(iIdx);
   qrlbl_acctnm.Caption := '';
   qrlbl_pre_totamt.Caption := '';
   qrlbl_curr_add.Caption := '';
   qrlbl_curr_dis.Caption := '';
   qrlbl_curr_totamt.Caption := '';

   //관,항,목,세목에 따라 (2칸씩 안으로) 들여쓰기 한다.
   iSize := (StrToIntDef(vlevl[iIdx - 1], 0) - 1) * 2;
   qrlbl_acctnm.Caption := strPAD('', iSize, ' ', 'L') + vacct_cdnm[iIdx - 1];
   qrlbl_pre_totamt.Caption := vpre_totamt[iIdx - 1];
   qrlbl_curr_add.Caption := vcurr_add[iIdx - 1];
   qrlbl_curr_dis.Caption := vcurr_dis[iIdx - 1];
   qrlbl_curr_totamt.Caption := vcurr_totamt[iIdx - 1];
end;

procedure TGC2210R.qrlbl_curr_totamtPrint(sender: TObject;
   var Value: string);
begin
   Value := FormatFloat('#,##0', To_Number(Value));
   Value := Replace(Value, '-', '△');
end;

procedure TGC2210R.QRExpr1Print(sender: TObject; var Value: string);
var
   icurr_totamt: Double;
begin
   //당기순이익계정은 처리안함..
   if vacct_cd[iIdx - 1] = '99999' then
      Exit;
   Value := '0.00';
   icurr_totamt := vcurr_totamt[iIdx - 1];
   if fBUNMO = 0 then
      Value := '0'
   else
      Value := FormatFloat('#,##0.00', icurr_totamt / fBUNMO);
end;

end.
