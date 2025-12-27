unit GC6300T;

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
   Grids,
   DBGrids,
   ComCtrls,
   StdCtrls,
   Buttons,
   ExtCtrls,
   DBCtrls,
   Db,
   DBClient,
   Mask,
   Variants,
   ADODB,
   Menus;

type
   TGC6300S = class(TForm)
      Panel1: TPanel;
      Panel2: TPanel;
      Panel3: TPanel;
      Label1: TLabel;
      Label5: TLabel;
      Label8: TLabel;
      Label9: TLabel;
      DS1: TDataSource;
      DBGrid1: TDBGrid;
      BitBtnEnd: TBitBtn;
      Panel4: TPanel;
      Label4: TLabel;
      st_TotCnt: TStaticText;
      Label2: TLabel;
      st_VendorCnt: TStaticText;
      Label10: TLabel;
      st_Mony: TStaticText;
      Label12: TLabel;
      Label13: TLabel;
      BitBtnPri: TBitBtn;
      bbt_Excel: TBitBtn;
      DBCHospi: TDBLookupComboBox;
      Cbo_BuyYn: TComboBox;
      edt_BookNo1: TEdit;
      edt_BookNo2: TEdit;
      edt_SeqNo1: TEdit;
      edt_SeqNo2: TEdit;
      BitBtnSel: TBitBtn;
      Label14: TLabel;
      BitBtnSav: TBitBtn;
      CDSet1: TADOQuery;
      CDSet1HOSPI: TStringField;
      CDSet1FIS_YR: TStringField;
      CDSet1QUARTER: TStringField;
      CDSet1SEQ: TIntegerField;
      CDSet1BOOK_NO: TIntegerField;
      CDSet1SEQNO: TIntegerField;
      CDSet1BUY_YN: TStringField;
      CDSet1MTR_CLS_CD: TStringField;
      CDSet1ISSUE_DTE: TStringField;
      CDSet1SPACE_CNT: TIntegerField;
      CDSet1VENDOR_CD: TStringField;
      CDSet1VENDOR_NM: TStringField;
      CDSet1TEXT: TStringField;
      CDSet1SUP_MONY: TBCDField;
      CDSet1TAX: TBCDField;
      CDSet1MONY: TBCDField;
      CDSet1COST_UNT: TStringField;
      CDSet1TAXBIL_CD: TStringField;
      CDSet1FLAG: TStringField;
      CDSet1LuVENDOR_nm: TStringField;
      CDSet1LuMTR_CLS_CD: TStringField;
      CDSetDelta: TADOQuery;
      StringField1: TStringField;
      StringField2: TStringField;
      StringField3: TStringField;
      StringField4: TStringField;
      StringField5: TStringField;
      IntegerField1: TIntegerField;
      IntegerField2: TIntegerField;
      IntegerField3: TIntegerField;
      StringField6: TStringField;
      StringField7: TStringField;
      StringField8: TStringField;
      IntegerField4: TIntegerField;
      StringField9: TStringField;
      StringField10: TStringField;
      StringField11: TStringField;
      BCDField1: TBCDField;
      BCDField2: TBCDField;
      BCDField3: TBCDField;
      StringField12: TStringField;
      StringField13: TStringField;
      StringField14: TStringField;
      CDSetVendor: TADOQuery;
      CDSetCount: TADOQuery;
      CDSetCountBUY_YN: TStringField;
      CDSetCountBOOK_NO: TIntegerField;
      CDSetCountCNT: TIntegerField;
      Label15: TLabel;
      Med_Vendor: TMaskEdit;
      DBCVendor: TDBLookupComboBox;
      Label3: TLabel;
      Label11: TLabel;
      Dtp_FromDte: TDateTimePicker;
      Dtp_ToDte: TDateTimePicker;
      CDSet1DEPT_NM: TStringField;
      CDSet1PSLPFT_NO: TStringField;
      CDSet1SLIPFT_NO: TStringField;
      bbtnDateSelector: TBitBtn;
      procedure BitBtnSelClick(Sender: TObject);
      procedure BitBtnEndClick(Sender: TObject);
      procedure EnterKeyPress(Sender: TObject; var Key: Char);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure BackKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure FormCreate(Sender: TObject);
      procedure bbt_ExcelClick(Sender: TObject);
      procedure BitBtnPriClick(Sender: TObject);
      procedure Cbo_BuyYnKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure DBGrid1DblClick(Sender: TObject);
      procedure BitBtnSavClick(Sender: TObject);
      procedure CDSet1BeforePost(DataSet: TDataSet);
      procedure CDSet1BeforeInsert(DataSet: TDataSet);
      procedure FormShow(Sender: TObject);
      procedure CDSet1AfterEdit(DataSet: TDataSet);
      procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
      procedure Med_VendorChange(Sender: TObject);
      procedure DBCVendorClick(Sender: TObject);
      procedure bbtnDateSelectorClick(Sender: TObject);
   private
      rv: Integer;
      wMsg: string;
      procedure DisplaySumMony;                   // 금액,건수 Display
   public
      function MeasureCount(sBookNo: Integer; sGubun: string): string; // 그룹별 레포트의 건수측정
   end;

var
   GC6300S: TGC6300S;

implementation

uses GCCMNDMT,
   GCCommon,
   mUtils,
   gca_p_30,
   GC6300T1;

{$R *.DFM}

procedure TGC6300S.BitBtnSelClick(Sender: TObject);
var
   wBuy_yn: string;
begin
   try
      ShowWait(001);
      Application.ProcessMessages;

      if Cbo_BuyYn.ItemIndex = -1 then
         wBuy_yn := ''
      else
         wBuy_yn := IntToStr(Cbo_BuyYn.ItemIndex + 1);

      with CDSet1 do
      begin
         DisableControls;
         Close;
         Sql.Clear;
         SQL.Text := ' select a.HOSPI                                    HOSPI,                                      '
            + '        a.FIS_YR                                   FIS_YR,                                     '
            + '        a.QUARTER                                  QUARTER,                                    '
            + '        a.SEQ                                      SEQ,                                        '
            + '        a.BOOK_NO                                  BOOK_NO,                                    '
            + '        a.SEQNO                                    SEQNO,                                      '
            + '        (case a.BUY_YN WHEN ''1'' THEN ''매출'' WHEN ''2'' THEN ''매입'' else '''' END) BUY_YN,'
            + '        a.MTR_CLS_CD                               MTR_CLS_CD,                                 '
            + '        a.ISSUE_DTE                                ISSUE_DTE,                                  '
            + '        (10 - LEN(CONVERT(VARCHAR, a.SUP_MONY)))   SPACE_CNT,                                  '
            + '        a.VENDOR_CD                                VENDOR_CD,                                  '
            + '        b.VENDOR_NM                                VENDOR_NM,                                  '
            + '        a.TEXT                                     TEXT,                                       '
            + '        ISNULL(a.SUP_MONY,0)                       SUP_MONY,                                   '
            + '        ISNULL(a.TAX,0)                            TAX,                                        '
            + '        ISNULL(a.MONY,0)                           MONY,                                       '
            + '        a.COST_UNT                                 COST_UNT,                                   '
            + '        c.DEPT_NM                                  DEPT_NM,                                   '
            + '        a.TAXBIL_CD                                TAXBIL_CD,                                  '
            + '        a.PSLPFT_NO                                PSLPFT_NO,                                              '
            + '        a.SLIPFT_NO                                SLIPFT_NO,                                                 '
            + '        '' ''                                      FLAG                                        '
            + '   from GCTAXBLT a,                                                                            '
            + '       (                                                                                       '
            + '            select VENDOR_CD, VENDOR_NM, BIZSNO, ACCNO, PRESI, PHONE1                          '
            + '              from GEVNDIFT                                                                    '
            + '             where ISNULL(VALID, ''Y'') != ''N''                                               '
            + '       ) b, CCDEPART c                                                                         '
            + '  where a.HOSPI      = ''' + DBCHospi.KeyValue + '''                                           '
            + '    and a.ISSUE_DTE between ''' + DateToStr2(Dtp_FromDte.Date) + ''' AND ''' + DateToStr2(Dtp_ToDte.Date) + ''' '
            + '    and a.BUY_YN  like rtrim(''' + wBuy_yn + ''') + ''%''                                      '
            + '    and a.BOOK_NO between ' + IntToStr(StrToIntDef(edt_BookNo1.Text, 0001)) + ' and ' + IntToStr(StrToIntDef(edt_BookNo2.Text, 9999))
            + '    and a.SEQNO   between ' + IntToStr(StrToIntDef(edt_SeqNo1.Text, 001)) + ' and ' + IntToStr(StrToIntDef(edt_SeqNo2.Text, 999))
            + '    and a.VENDOR_CD like rtrim(''' + Med_Vendor.Text + ''') + ''%''                             '
            + '    and a.VENDOR_CD *= b.BIZSNO                                                                 '
            + '    and a.COST_UNT *= c.DEPT_CD                                                                 '
            + '    and a.BOOK_NO    > 0                                                                        '
            + '    and a.SEQNO      > 0                                                                        '
            // 계산서는 분기를 0로 세팅하므로 0인것만 조회한다. (04-11-15)
         + '    and a.QUARTER = ''0''                                                                      '
            + '  order by a.BOOK_NO, a.SEQNO, a.BUY_YN                                                        ';
         Open;
         First;
         EnableControls;
      end;

      DisplaySumMony;

   finally
      HideWait;
      DBGrid1.SelectedIndex := 4;
      DBGrid1.SetFocus;
   end;
end;

procedure TGC6300S.BitBtnEndClick(Sender: TObject);
begin
   Close;
end;

procedure TGC6300S.EnterKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
      SelectNext(TWinControl(Sender), True, True);
end;

procedure TGC6300S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GC6300S := nil;
end;

procedure TGC6300S.BackKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (Key = VK_Back) or (Key = VK_Delete) then
      TDBLookupComboBox(Sender).KeyValue := '';
end;

procedure TGC6300S.FormCreate(Sender: TObject);
begin
   with GCCmnDMS do
   begin
      CDSet07.Close;
      CDSet07.Open;
      CDSet15.Close;
      CDSet15.Open;
      CDSetVC.Close;
      CDSetVC.Open;
   end;
end;

procedure TGC6300S.FormShow(Sender: TObject);
begin
   Dtp_FromDte.Date := StrToDate(Copy(gSysDate_1, 1, 4) + '-01-01');
   Dtp_ToDte.Date := StrToDate(Copy(gSysDate_1, 1, 4) + '-12-31');
   DBCHospi.KeyValue := DBCHospi.ListSource.DataSet.FieldByName('CCD').Value;
   Cbo_BuyYn.ItemIndex := 1;
end;

// 조회건수, 업체수, 공급가액, 세액, 합계의 합계를 구한다.

procedure TGC6300S.DisplaySumMony;
var
   wBuy_yn: string;
begin
   if Cbo_BuyYn.ItemIndex = -1 then
      wBuy_yn := ''
   else
      wBuy_yn := IntToStr(Cbo_BuyYn.ItemIndex + 1);

   // 업체수와 총금액을 구한다.
   with CDSetVendor do
   begin
      Close;
      Sql.Clear;
      SQL.Text := ' select COUNT(1)                    CNT,                                                       '
         + '        COUNT(DISTINCT a.VENDOR_CD) VENDOR_CNT,                                                '
         + '        SUM(a.MONY)                 MONY                                                       '
         + '   from GCTAXBLT a,                                                                            '
         + '       (                                                                                       '
         + '         select a.VENDOR_CD,                                                                   '
         + '                a.VENDOR_NM,                                                                   '
         + '                a.BIZSNO,                                                                      '
         + '                Str_replace(b.CODNAME,''은행'','''')+'' ''+a.ACCNO ACCNO,                      '
         + '                a.PRESI,                                                                       '
         + '                a.PHONE1                                                                       '
         + '           from GEVNDIFT a, (SELECT CCD, CODNAME FROM CCCODEST WHERE CODEGUBN = ''107'') b     '
         + '          where ISNULL(VALID, ''Y'') != ''N''                                                  '
         + '            and a.BNK_CD *= b.CCD                                                              '
         + '        ) b                                                                                    '
         + '  where a.HOSPI      = ''' + DBCHospi.KeyValue + '''                                           '
         // 계산서는 분기를 0로 세팅하므로 0인것만 조회한다. (04-11-15)
      + '    and a.QUARTER = ''0''                                                                      '
         + '    and a.ISSUE_DTE between ''' + DateToStr2(Dtp_FromDte.Date) + ''' AND ''' + DateToStr2(Dtp_ToDte.Date) + ''' '
         + '    and a.BUY_YN  like rtrim(''' + wBuy_yn + ''') + ''%''                                      '
         + '    and a.BOOK_NO between ' + IntToStr(StrToIntDef(edt_BookNo1.Text, 0001)) + ' and ' + IntToStr(StrToIntDef(edt_BookNo2.Text, 9999))
         + '    and a.SEQNO   between ' + IntToStr(StrToIntDef(edt_SeqNo1.Text, 001)) + ' and ' + IntToStr(StrToIntDef(edt_SeqNo2.Text, 999))
         + '    and a.VENDOR_CD like rtrim(''' + Med_Vendor.Text + ''') + ''%''                                '
         + '    and a.VENDOR_CD *= b.BIZSNO                                                                ';
      Open;

      // 총건수, 업체수, 공급가액, 세액, 금액을 Display
      st_TotCnt.Caption := InsertComma(IntToStr(FieldByName('CNT').AsInteger));
      st_VendorCnt.Caption := InsertComma(IntToStr(FieldByName('VENDOR_CNT').AsInteger));
      st_Mony.Caption := Format('%m', [FieldByName('MONY').AsFloat]);

      Close;
   end;
end;

procedure TGC6300S.bbt_ExcelClick(Sender: TObject);
begin
   if (not CDSet1.Active) and (CDSet1.RecordCount = 0) then
      exit;
   CDSToExcel(CDSet1);
end;

procedure TGC6300S.BitBtnPriClick(Sender: TObject);
var
   wYY, wMM, wDD: Word;
   sBookNo: Integer;
   sGubun: string;
begin
   try
      ShowWait(005);
      Application.ProcessMessages;

      CDSet1.DisableControls;
      Application.CreateForm(TGC6300S1, GC6300S1);

      // CDSet Copy
      GC6300S1.CDSet1.Clone(CDSet1);

      // Variable declare
      sBookNo := CDSet1.FieldByName('BOOK_NO').AsInteger;
      if CDSet1.FieldByName('BUY_YN').AsString = '매출' then
         sGubun := '1'
      else
         if CDSet1.FieldByName('BUY_YN').AsString = '매입' then
         sGubun := '2'
      else
         sGubun := '';

      with GC6300S1 do
      begin
         Qrl_Count.Caption := MeasureCount(sBookNo, sGubun);
         Qrl_Hospi.Caption := DBCHospi.KeyValue + ' ' + SNUDH_NM;
         Qrl_Year.Caption := DateToStr2(Dtp_FromDte.Date) + ' ~ ' + DateToStr2(Dtp_ToDte.Date);
         DecodeDate(Now, wYY, wMM, wDD);
         Qrl_Date.Caption := Copy(IntToStr(wYY), 1, 4) + '/' + Format('%2.2d', [wMM]) + '/'
            + Format('%2.2d', [wDD]);
      end;

      GC6300S1.QuickRep1.Zoom := 30;
      GC6300S1.QuickRep1.Preview;

   finally
      GC6300S1 := nil;
      GC6300S1.Free;
      CDSet1.EnableControls;
   end;
end;

// 첫번째 그룹에 대한 건수를 구한다.

function TGC6300S.MeasureCount(sBookNo: Integer; sGubun: string): string;
var
   wBuy_yn: string;
begin
   Result := '0';

   if Cbo_BuyYn.ItemIndex = -1 then
      wBuy_yn := ''
   else
      wBuy_yn := IntToStr(Cbo_BuyYn.ItemIndex + 1);

   with CDSetCount do
   begin
      Close;
      Sql.Clear;
      SQL.Text := ' select BUY_YN,                                     '
         + '        BOOK_NO,                                    '
         + '        COUNT(1)  CNT                               '
         + '   from GCTAXBLT                                    '
         + '  where HOSPI   LIKE ''' + DBCHospi.KeyValue + '%''     '
         + '    and BUY_YN  like rtrim(''' + wBuy_yn + ''') + ''%'' '
         + '    and BOOK_NO between ' + IntToStr(StrToIntDef(edt_BookNo1.Text, 0001)) + ' and ' + IntToStr(StrToIntDef(edt_BookNo2.Text, 9999))
         + '    and SEQNO   between ' + IntToStr(StrToIntDef(edt_SeqNo1.Text, 001)) + ' and ' + IntToStr(StrToIntDef(edt_SeqNo2.Text, 999))
         + '    and ISSUE_DTE between ''' + DateToStr2(Dtp_FromDte.Date) + ''' AND ''' + DateToStr2(Dtp_ToDte.Date) + ''' '
         + '    and BOOK_NO > 0                                 '
         + '    and SEQNO   > 0                                 '
         + '  group by BUY_YN, BOOK_NO                          ';
      Open;
   end;

   if CDSetCount.Locate('BUY_YN;BOOK_NO', VarArrayOf([sGubun, sBookNo]), [loCaseInsensitive]) then
      Result := InsertComma(IntToStr(CDSetCount.FieldByName('CNT').AsInteger));
end;

procedure TGC6300S.Cbo_BuyYnKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (Key = VK_Back) or (Key = VK_Delete) then
      TComboBox(Sender).ItemIndex := -1;
end;

procedure TGC6300S.DBGrid1DblClick(Sender: TObject);
var
   wQuery: TADOQuery;
   wRC: Integer;
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
      exit;

   if (DBGrid1.SelectedIndex = 3) then
   begin
      try
         ShowWait(110);
         Application.ProcessMessages;

         // MTR_CLS_CD Update
         CDSet1.DisableControls;
         CDSet1.Edit;
         CDSet1.FieldByName('MTR_CLS_CD').AsString := '9';
         CDSet1.Post;

         wQuery := TADOQuery.Create(Application);
         wQuery.Connection := GCCmnDMS.ADOConnection1;
         wRc := begin_work(wQuery);

         try
            wQuery.Close;
            wQuery.SQL.Clear;
            wQuery.SQL.Text := ' update GCTAXBLT '
               + '    set BOOK_NO    = (CASE SEQ WHEN ' + IntToStr(CDSet1.FieldByName('SEQ').AsInteger) + ' THEN   0    ELSE (CASE SEQNO WHEN 1 THEN BOOK_NO-1 ELSE BOOK_NO END) END) '
               + '      , SEQNO      = (CASE SEQ WHEN ' + IntToStr(CDSet1.FieldByName('SEQ').AsInteger) + ' THEN   0    ELSE (CASE SEQNO WHEN 1 THEN 500       ELSE SEQNO-1 END) END) '
               + '      , MTR_CLS_CD = (CASE SEQ WHEN ' + IntToStr(CDSet1.FieldByName('SEQ').AsInteger) + ' THEN ''9''  ELSE MTR_CLS_CD  END) '
               + '      , SUP_MONY   = (CASE SEQ WHEN ' + IntToStr(CDSet1.FieldByName('SEQ').AsInteger) + ' THEN   0    ELSE SUP_MONY    END) '
               + '      , TAX        = (CASE SEQ WHEN ' + IntToStr(CDSet1.FieldByName('SEQ').AsInteger) + ' THEN   0    ELSE TAX         END) '
               + '      , BUY_YN     = (CASE SEQ WHEN ' + IntToStr(CDSet1.FieldByName('SEQ').AsInteger) + ' THEN ''0''  ELSE BUY_YN      END) '
               + '  where HOSPI   LIKE ''' + DBCHospi.KeyValue + '%'' '
               + '    and FIS_YR  = ''' + CDSet1.FieldByName('FIS_YR').AsString + ''' '
               + '    and QUARTER = ''' + CDSet1.FieldByName('QUARTER').AsInteger + ''' '
               + '    and BOOK_NO + SEQNO >= ' + IntToStr(CDSet1.FieldByName('BOOK_NO').AsInteger + CDSet1.FieldByName('SEQNO').AsInteger)
               + '    and CONVERT(VARCHAR, BOOK_NO) LIKE SUBSTRING(CONVERT(VARCHAR, ' + IntToStr(CDSet1.FieldByName('BOOK_NO').AsInteger) + '), 1, 2) + ''%''  ';
            wQuery.ExecSQL;
         except
            on E: Exception do
            begin
               wRc := rollback_work(wQuery);
               wQuery.Destroy;
               MessageDlgTimer('계산서 반려 처리중 오류가 발생하였습니다.' + #13#10 + '[' + E.Message + ']');
               Exit;
            end;
         end;

         wRc := commit_work(wQuery);
         wQuery.Destroy;
         CDSet1.EnableControls;

         BitBtnSelClick(Sender);

      finally
         HideWait;
      end;
   end;
end;

procedure TGC6300S.BitBtnSavClick(Sender: TObject);
var
   FLAG: Variant;
   NEW_HOSPI: Variant;
   NEW_FIS_YR: Variant;
   NEW_QUARTER: Variant;
   SEQ: Variant;
   ISSUE_DTE: Variant;
   REGDTE: Variant;
   REG_USR: Variant;
   VALID: Variant;
   BOOK_NO: Variant;
   SEQNO: Variant;
   MTR_CLS_CD: Variant;
   TAXBIL_CD: Variant;
   NEW_BUY_YN: Variant;
   VENDOR_CD: Variant;
   SUP_MONY: Variant;
   TAX: Variant;
   TEXT: Variant;
   COST_UNT: Variant;
   MONY: Variant;
   OLD_HOSPI: Variant;
   OLD_FIS_YR: Variant;
   OLD_QUARTER: Variant;
   OLD_BUY_YN: Variant;
   Rows: Integer;
   i: LongInt;
begin
   try
      ShowWait(003);
      Application.ProcessMessages;

      if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
         exit;

      if (CDSet1.State = dsEdit) or (CDSet1.State = dsInsert) then
         CDSet1.Post;

      // 총 처리건수
      Rows := CDSet1.RecordCount;
      //메모리를 할당한다.
      FLAG := VarArrayCreate([0, Rows - 1], VarOleStr);
      NEW_HOSPI := VarArrayCreate([0, Rows - 1], VarOleStr);
      NEW_FIS_YR := VarArrayCreate([0, Rows - 1], VarOleStr);
      NEW_QUARTER := VarArrayCreate([0, Rows - 1], VarOleStr);
      SEQ := VarArrayCreate([0, Rows - 1], VarOleStr);
      ISSUE_DTE := VarArrayCreate([0, Rows - 1], VarOleStr);
      REGDTE := VarArrayCreate([0, Rows - 1], VarOleStr);
      REG_USR := VarArrayCreate([0, Rows - 1], VarOleStr);
      VALID := VarArrayCreate([0, Rows - 1], VarOleStr);
      BOOK_NO := VarArrayCreate([0, Rows - 1], VarOleStr);
      SEQNO := VarArrayCreate([0, Rows - 1], VarOleStr);
      MTR_CLS_CD := VarArrayCreate([0, Rows - 1], VarOleStr);
      TAXBIL_CD := VarArrayCreate([0, Rows - 1], VarOleStr);
      NEW_BUY_YN := VarArrayCreate([0, Rows - 1], VarOleStr);
      VENDOR_CD := VarArrayCreate([0, Rows - 1], VarOleStr);
      SUP_MONY := VarArrayCreate([0, Rows - 1], VarOleStr);
      TAX := VarArrayCreate([0, Rows - 1], VarOleStr);
      TEXT := VarArrayCreate([0, Rows - 1], VarOleStr);
      COST_UNT := VarArrayCreate([0, Rows - 1], VarOleStr);
      MONY := VarArrayCreate([0, Rows - 1], VarOleStr);
      OLD_HOSPI := VarArrayCreate([0, Rows - 1], VarOleStr);
      OLD_FIS_YR := VarArrayCreate([0, Rows - 1], VarOleStr);
      OLD_QUARTER := VarArrayCreate([0, Rows - 1], VarOleStr);
      OLD_BUY_YN := VarArrayCreate([0, Rows - 1], VarOleStr);

      CDSetDelta.Clone(CDSet1);
      CDSetDelta.First;

      i := 0;
      with CDSetDelta do
      begin
         while not eof do
         begin
            if FieldByName('FLAG').AsString <> '' then
            begin
               FLAG[i] := 'U';
               NEW_HOSPI[i] := DBCHospi.keyValue;
               NEW_FIS_YR[i] := FieldByName('FIS_YR').AsString;
               NEW_QUARTER[i] := FieldByName('QUARTER').AsString;
               SEQ[i] := IntToStr(FieldByName('SEQ').AsInteger);
               ISSUE_DTE[i] := FieldByName('ISSUE_DTE').AsString;
               REGDTE[i] := Replace(copy(gSysdate, 1, 10), '-', '');
               REG_USR[i] := s_USERID;
               VALID[i] := 'Y';
               BOOK_NO[i] := FieldByName('BOOK_NO').AsString;
               SEQNO[i] := IntToStr(FieldByName('SEQNO').AsInteger);
               MTR_CLS_CD[i] := FieldByName('MTR_CLS_CD').AsString;
               TAXBIL_CD[i] := FieldByName('TAXBIL_CD').AsString;
               NEW_BUY_YN[i] := Cbo_BuyYn.ItemIndex + 1;
               VENDOR_CD[i] := FieldByName('VENDOR_CD').AsString;
               SUP_MONY[i] := FieldByName('SUP_MONY').AsString;
               TAX[i] := FieldByName('TAX').AsString;
               TEXT[i] := FieldByName('TEXT').AsString;
               COST_UNT[i] := FieldByName('COST_UNT').AsString;
               MONY[i] := FieldByName('MONY').AsString;
               OLD_HOSPI[i] := DBCHospi.keyValue;
               OLD_FIS_YR[i] := FieldByName('FIS_YR').AsString;
               OLD_QUARTER[i] := FieldByName('QUARTER').AsString;
               OLD_BUY_YN[i] := Cbo_BuyYn.ItemIndex + 1;

               Inc(i);
            end;
            Next;
         end;
      end;

      (* gca_p_30_c.pas (gca_p_36.pc)  *)
      rv := gca_p_updGCTAXBLT(FLAG,
         NEW_HOSPI,
         NEW_FIS_YR,
         NEW_QUARTER,
         SEQ,
         ISSUE_DTE,
         REGDTE,
         REG_USR,
         VALID,
         BOOK_NO,
         SEQNO,
         MTR_CLS_CD,
         TAXBIL_CD,
         NEW_BUY_YN,
         VENDOR_CD,
         SUP_MONY,
         TAX,
         TEXT,
         COST_UNT,
         MONY,
         OLD_HOSPI,
         OLD_FIS_YR,
         OLD_QUARTER,
         OLD_BUY_YN,
         i);

      // 대체처리중 에러발생시
      if rv <= 0 then
      begin
         MessageDlg('계산서 저장중 오류발생:' + wMsg + 'rv : ' + IntToStr(rv), mtWarning, [mbOK], 0);
         Exit;
      end
      else
      begin
         MessageDlg('계산서의 저장이 완료되었습니다.', mtInformation, [mbOK], 0);
         //      fDelCount := 0;
      end;

   finally
      VarClear(FLAG);
      VarClear(NEW_HOSPI);
      VarClear(NEW_FIS_YR);
      VarClear(NEW_QUARTER);
      VarClear(SEQ);
      VarClear(ISSUE_DTE);
      VarClear(REGDTE);
      VarClear(REG_USR);
      VarClear(VALID);
      VarClear(BOOK_NO);
      VarClear(SEQNO);
      VarClear(MTR_CLS_CD);
      VarClear(TAXBIL_CD);
      VarClear(NEW_BUY_YN);
      VarClear(VENDOR_CD);
      VarClear(SUP_MONY);
      VarClear(TAX);
      VarClear(TEXT);
      VarClear(COST_UNT);
      VarClear(MONY);
      VarClear(OLD_HOSPI);
      VarClear(OLD_FIS_YR);
      VarClear(OLD_QUARTER);
      VarClear(OLD_BUY_YN);

      // 저장후 자료를 다시 조회한다.
  //    if (Sender <> nil) and (rv > 0) then SelectGCTAXBLT;

      HideWait;
   end;
end;

procedure TGC6300S.CDSet1BeforePost(DataSet: TDataSet);
begin
   if CDSet1.State = dsBrowse then
      CDSet1.Edit;
   if CDSet1.FieldByName('FLAG').AsString = '' then
      CDSet1.FieldByName('FLAG').AsString := 'U';
end;

procedure TGC6300S.CDSet1BeforeInsert(DataSet: TDataSet);
begin
   Abort;
end;

procedure TGC6300S.CDSet1AfterEdit(DataSet: TDataSet);
begin
   if CDSet1.FieldByName('FLAG').AsString = ' ' then
      CDSet1.FieldByName('FLAG').AsString := 'U';
end;

procedure TGC6300S.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
   if (Key = #13) then
   begin
      if (DBGrid1.SelectedIndex) < (DBGrid1.Columns.Count - 1) then
         DBGrid1.SelectedIndex := DBGrid1.SelectedIndex + 1
      else
      begin
         if not CDSet1.Eof then
         begin
            CDSet1.Next;
            DBGrid1.SelectedIndex := 4;
            DBGrid1.SetFocus;
         end;
      end;
   end;
end;

procedure TGC6300S.Med_VendorChange(Sender: TObject);
begin
   DBCVendor.KeyValue := Med_Vendor.Text;
end;

procedure TGC6300S.DBCVendorClick(Sender: TObject);
begin
   Med_Vendor.Text := DBCVendor.KeyValue;
end;

procedure TGC6300S.bbtnDateSelectorClick(Sender: TObject);
begin
   getSearchDateRange(Dtp_FromDte, Dtp_ToDte);
end;

end.
