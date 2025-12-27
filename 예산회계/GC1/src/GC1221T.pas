unit GC1221T;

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
   StdCtrls,
   ComCtrls,
   Grids,
   Db,
   DBClient,
   DBGrids,
   Buttons,
   ExtCtrls,
   Variants,
   ADODB;

type
   TGC1221S = class(TForm)
      DS1: TDataSource;
      DBGrid1: TDBGrid;
      Panel1: TPanel;
      Panel2: TPanel;
      Label1: TLabel;
      Label3: TLabel;
      BitBtnEnd: TBitBtn;
      BitBtnPri: TBitBtn;
      BitBtnSav: TBitBtn;
      DTP1: TDateTimePicker;
      DTP2: TDateTimePicker;
      BitBtnSel: TBitBtn;
      bbt_Excel: TBitBtn;
      Label9: TLabel;
      Pnl_Mony: TPanel;
      CDSet1: TADOQuery;
      CDSet1OLD_CHECK_NO: TStringField;
      CDSet1NEW_CHECK_NO: TStringField;
      CDSet1OG_DTE: TStringField;
      CDSet1VENDOR_NM: TStringField;
      CDSet1MONY: TBCDField;
      CDSet1TEXT: TStringField;
      CDSet1EXCG_DTE: TStringField;
      CDSet1SHEETNO: TStringField;
      CDSet1COMP_YN: TStringField;
      CDSet1SEQNO: TStringField;
      CDSet1REGDTE: TStringField;
      CDSet1VENDOR_CD: TStringField;
      CDSet1COST_UNT: TStringField;
      CDSet1LuCOST_UNT: TStringField;
      CDSet1FLAG: TStringField;
      sbt_CheckNo: TSpeedButton;
      bbtnDateSelector: TBitBtn;
      procedure BitBtnEndClick(Sender: TObject);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure FormShow(Sender: TObject);
      procedure BitBtnSelClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure CDSet1NewRecord(DataSet: TDataSet);
      procedure EnterKeyPress(Sender: TObject; var Key: Char);
      procedure BitBtnPriClick(Sender: TObject);
      procedure BitBtnSavClick(Sender: TObject);
      procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
      procedure CDSet1BeforeInsert(DataSet: TDataSet);
      procedure CDSet1BeforePost(DataSet: TDataSet);
      procedure sbt_CheckNoClick(Sender: TObject);
      procedure bbt_ExcelClick(Sender: TObject);
      procedure CDSet1AfterEdit(DataSet: TDataSet);
      procedure bbtnDateSelectorClick(Sender: TObject);
   private
      rv: Integer;
      wMsg: string;
      procedure DisplaySumMony;
   public
      { Public declarations }
   end;

var
   GC1221S: TGC1221S;

implementation

uses GCCMNDMT,
   mUtils,
   GCCommon,
   GC1220T,
   GC1221T1,
   gca_p_30;

{$R *.DFM}

// 종료

procedure TGC1221S.BitBtnEndClick(Sender: TObject);
begin
   Close;
end;

// 종료시 변경사항 저장

procedure TGC1221S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   if (CDSet1.State in [dsEdit]) then
   begin
      case MessageDlg('ProgramID : ' + Self.Caption + Chr(13) +
         '변경된 내용을 저장하시겠습니까?', mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
         mrYes:
            begin
               BitBtnSavClick(nil);
               // 대체처리중 에러발생시
               if rv <= 0 then
               begin
                  CanClose := False;
                  Exit;
               end;
            end;

         mrCancel:
            begin
               CanClose := False;
               Self.BringToFront;
               Self.SetFocus;
            end;
      end;                                        // Case Of
   end;                                           // if
end;

// 화면 뜰 때

procedure TGC1221S.FormShow(Sender: TObject);
begin
   DTP1.Date := GC1220S.DTP1.Date;
   DTP2.Date := GC1220S.DTP2.Date;
   rv := 0;
   wMsg := '';
   DTP1.SetFocus;
end;

// 조회

procedure TGC1221S.BitBtnSelClick(Sender: TObject);
var
   wSDTE, wEDTE: string;
begin
   try
      ShowWait(001);
      Application.ProcessMessages;

      wSDTE := DateToStr2(DTP1.Date);
      wEDTE := DateToStr2(DTP2.Date);

      with CDSet1 do
      begin
         DisableControls;
         Close;
         Sql.Clear;
         Sql.Text := '	select a.CHECK_NO  		OLD_CHECK_NO,                                          '
            + '        a.CHECK_NO     NEW_CHECK_NO,                                          '
            + '        a.OG_DTE		    OG_DTE,                                                '
            + '        case a.BIL_CD                                                         '
            + '             WHEN ''1'' THEN (case a.COUNTS WHEN ''1'' THEN b.VENDOR_NM else b.VENDOR_NM+'' 외 ''+CONVERT(VARCHAR(5),CONVERT(NUMERIC,a.COUNTS)-1)+''건'' END)'
            + '             WHEN ''2'' THEN (case a.COUNTS WHEN ''1'' THEN c.DEPT_NM   else c.DEPT_NM  +'' 외 ''+CONVERT(VARCHAR(5),CONVERT(NUMERIC,a.COUNTS)-1)+''건'' END)'
            + '             WHEN ''4'' THEN d.CODNAME                                        '
            + '             ELSE a.VENDOR_CD END         VENDOR_NM,                          '
            + '        a.MONY        	 MONY,                                                  '
            + '        a.TEXT		       TEXT,                                                  '
            + '        a.EXCG_DTE		 EXCG_DTE,                                              '
            + '        a.SHEETNO        SHEETNO,                                               '
            + '        a.COMP_YN	       COMP_YN,                                               '
            + '        a.SEQNO		    SEQNO,                                                 '
            + '        a.REGDTE		    REGDTE,                                                '
            + '        a.VENDOR_CD	    VENDOR_CD,                                             '
            + '        a.COST_UNT	    COST_UNT,                                              '
            + '        '' ''            FLAG                                                   '
            + '  from (                                                                      '
            + '          select b.REGDTE			  REGDTE,                                      '
            + '                 b.CHECK_NO      CHECK_NO,                                    '
            + '                 case b.SLP_CD WHEN ''2'' THEN ''D'' else ''M'' END COMP_YN,  '
            + '                 b.EXCG_DTE	    EXCG_DTE,                                    '
            + '                 max(b.TITLE)    TEXT,                                        '
            + '                 b.FIS_DTE       OG_DTE,                                      '
            + '                 SUM(b.C_MONY)   MONY,                                        '
            + '                 max(b.VENDOR)        VENDOR_CD,                                   '
            + '                 b.BIL_CD	      BIL_CD,                                      '
            + '                 CONVERT(VARCHAR, COUNT(1))    COUNTS,                     '
            + '                 b.FIS_DTE+''-''+b.SLP_CD+''-''+CASE b.BIL_NO WHEN NULL THEN '''' ELSE b.BIL_NO END SHEETNO, '
            + '                 b.SEQNO			    SEQNO,                                       '
            + '                 max(b.COST_UNT)	COST_UNT                                     '
            + '            from GCPSLPFT a, GCSLIPFT b                                       '
            + '           where a.FIS_DTE =* b.FIS_DTE                                       '
            + '             and a.REGDTE  =* b.REGDTE                                        '
            + '             and a.SEQNO   =* b.SEQNO                                         '
            + '             and a.ROWNO   =* b.ROWNO                                         '
            + '             and a.SLP_CD  =* b.SLP_CD                                        '
            + '             and b.SLP_CD in (''2'', ''5'')                                   '
            + '             and b.SLP_ACT_CD >= ''7''                                        '
            + '             and a.ACCT_CD =* b.ACCT_CD                                       '
            + '             and b.ACCT_CD in (''' + gsGIACCT_CD + ''', ''11114'')                '
            //                + '             and b.C_MONY > 0                                                 '
//                + '             and SUBSTRING(b.VENDOR,1,1) > ''0''                              '
//                + '             and SUBSTRING(b.VENDOR,1,1) < ''9''                              '
         + '                and b.FIS_DTE  between ''' + wSDTE + ''' AND ''' + wEDTE + '''           '
            + '             and ((b.CHECK_NO IS NULL) or (b.CHECK_NO between ''' + wSDTE + ''' AND ''' + wEDTE + ''')) '
            + '           group by b.REGDTE, b.CHECK_NO, b.EXCG_DTE, b.FIS_DTE, b.VENDOR, b.BIL_CD, b.SLP_CD,      '
            + '                 b.FIS_DTE+''-''+b.SLP_CD+''-''+CASE b.BIL_NO WHEN NULL THEN '''' ELSE b.BIL_NO END,'
            + '                 b.SEQNO                                                      '
            + '       ) a,                                                                   '
            + '       (                                                                      '
            + '          select a.VENDOR_CD,                                                 '
            + '                 a.VENDOR_NM,                                                 '
            + '                 a.BIZSNO,                                                    '
            + '                 Str_replace(b.CODNAME,''은행'','''') +'' ''+a.ACCNO   ACCNO, '
            + '                 a.PRESI,                                                     '
            + '                 a.PHONE1                                                     '
            + '            from GEVNDIFT  a, (SELECT CCD, CODNAME FROM CCCODEST WHERE CODEGUBN = ''107'') b '
            + '           where ISNULL(a.VALID, ''Y'') <> ''N''                                '
            + '             and a.BNK_CD *= b.CCD                                            '
            + '       ) b, CCDEPART c,                                                       '
            + '       (                                                                      '
            + '          select CCD, CODNAME                                                 '
            + '            from CCCODEST                                                     '
            + '           where CODEGUBN = ''107''                                           '
            + '       ) d                                                                    '
            + '  where a.VENDOR_CD *= b.BIZSNO                                               '
            + '    and a.VENDOR_CD *= c.DEPT_CD                                              '
            + '    and a.VENDOR_CD *= d.CCD                                                  '
            + '  order by a.COMP_YN DESC, a.OG_DTE, a.SEQNO, a.CHECK_NO                      ';

         SQLWriter(CDSet1);

         Open;
         First;
         EnableControls;
      end;

      DisplaySumMony;

   finally
      HideWait;
   end;
end;

// 조회건수, 공급가액, 세액, 합계의 합계를 구한다.

procedure TGC1221S.DisplaySumMony;
var
   wMony: Extended;
begin
   wMony := 0;

   // 총금액을 구한다.
   CDSet1.DisableControls;
   CDSet1.First;
   while not CDSet1.Eof do
   begin
      wMony := wMony + CDSet1.FieldByName('MONY').AsFloat;
      CDSet1.Next;
   end;
   CDSet1.EnableControls;
   CDSet1.First;

   // 총금액 Disply
   pnl_Mony.Caption := Format('%m', [wMony]);
end;

// 화면닫기

procedure TGC1221S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GC1221S := nil;
end;

// 입력불가능케

procedure TGC1221S.CDSet1NewRecord(DataSet: TDataSet);
begin
   Abort;
end;

// 엔터키

procedure TGC1221S.EnterKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
end;

// 저장

procedure TGC1221S.BitBtnSavClick(Sender: TObject);
var
   COMP_YN: Variant;
   OG_DTE: Variant;
   REGDTE: Variant;
   EXCG_DTE: Variant;
   OLD_CHECK_NO: Variant;
   NEW_CHECK_NO: Variant;
   SHEETNO: Variant;
   SEQNO: Variant;
   VENDOR_CD: Variant;
   Rows: Integer;
   i: LongInt;
begin
   try
      if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
         exit;

      if (CDSet1.State = dsEdit) then
         CDSet1.Post;

      ShowWait(003);
      Application.ProcessMessages;

      // 총 처리건수
      Rows := CDSet1.RecordCount;

      //메모리를 할당한다.
      COMP_YN := VarArrayCreate([0, Rows - 1], VarOleStr);
      OG_DTE := VarArrayCreate([0, Rows - 1], VarOleStr);
      REGDTE := VarArrayCreate([0, Rows - 1], VarOleStr);
      NEW_CHECK_NO := VarArrayCreate([0, Rows - 1], VarOleStr);
      OLD_CHECK_NO := VarArrayCreate([0, Rows - 1], VarOleStr);
      EXCG_DTE := VarArrayCreate([0, Rows - 1], VarOleStr);
      SHEETNO := VarArrayCreate([0, Rows - 1], VarOleStr);
      SEQNO := VarArrayCreate([0, Rows - 1], VarOleStr);
      VENDOR_CD := VarArrayCreate([0, Rows - 1], VarOleStr);

      i := 0;

      with CDSet1 do
      begin
         DisableControls;
         First;
         while not eof do
         begin
            if (FieldByName('FLAG').AsString <> ' ') then
            begin
               COMP_YN[i] := FieldByName('COMP_YN').AsString;
               OG_DTE[i] := FieldByName('OG_DTE').AsString;
               REGDTE[i] := FieldByName('REGDTE').AsString;
               OLD_CHECK_NO[i] := FieldByName('OLD_CHECK_NO').AsString;
               NEW_CHECK_NO[i] := FieldByName('NEW_CHECK_NO').AsString;
               EXCG_DTE[i] := FieldByName('EXCG_DTE').AsString;
               SHEETNO[i] := Replace(FieldByName('SHEETNO').AsString, '-', '');
               SEQNO[i] := FieldByName('SEQNO').AsString; // 가전표의 일련번호
               VENDOR_CD[i] := FieldByName('VENDOR_CD').AsString;
               Inc(i);
            end;
            Next;
         end;
         EnableControls;
         First;
      end;

      // 수정건수가 없으면 처리하지 않는다. JJY
      if i = 0 then
         Exit;

      // gca_p_30.pas
      rv := gca_p_updGCCHKT(COMP_YN,
         OG_DTE,
         REGDTE,
         OLD_CHECK_NO,
         NEW_CHECK_NO,
         EXCG_DTE,
         SHEETNO,
         SEQNO,
         VENDOR_CD,
         i);

      // 수표교환일자 수정시
      if rv > 0 then
      begin
         MessageDlg('저장이 완료되었습니다.', mtInformation, [mbOK], 0);
         BitBtnSelClick(nil);
      end;

   finally
      VarClear(COMP_YN);
      VarClear(OG_DTE);
      VarClear(REGDTE);
      VarClear(EXCG_DTE);
      VarClear(NEW_CHECK_NO);
      VarClear(OLD_CHECK_NO);
      VarClear(SHEETNO);
      VarClear(SEQNO);
      VarClear(VENDOR_CD);
      HideWait;
   end;
end;

procedure TGC1221S.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
   if (Key = #13) then
   begin
      if DBGrid1.SelectedIndex = 6 then
         DBGrid1.SelectedIndex := 7
      else
         if DBGrid1.SelectedIndex = 7 then
      begin
         DBGrid1.SelectedIndex := 6;
         if not CDSet1.eof then
            CDSet1.Next;
      end;
   end;
end;

// 입력불가능케 함.

procedure TGC1221S.CDSet1BeforeInsert(DataSet: TDataSet);
begin
   Abort;
end;

// 저장하기전 교환일자를 체크한다.

procedure TGC1221S.CDSet1BeforePost(DataSet: TDataSet);
begin
   {
     if CDSet1.FieldByName('NEW_CHECK_NO').AsString = '' then begin
       if CDSet1.FieldByName('COMP_YN').AsString = 'M' then begin
         MessageDlg('물건비의 수표번호는 지출확인처리화면에서 거래처별로 삭제하십시오.',
                                         mtInformation, [mbOK], 0);
         CDSet1.Cancel;
         Abort;
       end
       else
         CDSet1.FieldByName('EXCG_DTE').AsString := ''
     end
   }

   {*
     // 수표번호를 삭제하면 교환일자를 삭제한다. 2000.01.18
     if CDSet1.FieldByName('NEW_CHECK_NO').AsString = '' then begin
       CDSet1.FieldByName('EXCG_DTE').AsString := '';
     end
     else begin
       // 수표교환일자 체크
       if (CDSet1.FieldByName('EXCG_DTE').AsString <> '') then begin
         if CDSet1.FieldByName('NEW_CHECK_NO').AsString = '' then begin
           MessageDlg('수표번호를 먼저 입력하십시오.', mtInformation, [mbOK], 0);
           CDSet1.Cancel;
           DBGrid1.SelectedIndex := 6;
           DBGrid1.SetFocus;
           Abort;
         end
         else if (CDSet1.FieldByName('OG_DTE').AsString > CDSet1.FieldByName('EXCG_DTE').AsString) then begin
           MessageDlg('수표교환일자는 지출일자보다 이전일 수 없습니다.', mtInformation, [mbOK], 0);
           DBGrid1.SelectedIndex := 7;
           DBGrid1.SetFocus;
           Abort;
         end;
       end;
     end;
   *}
end;

// 수표번호 일괄세팅

procedure TGC1221S.sbt_CheckNoClick(Sender: TObject);
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
      Exit;

   if MessageDlg('전체 자료를 지출완료로 일괄처리 하시겠습니까 ?', mtInformation, [mbOk, mbCancel], 0) = mrOk then
   begin
      try
         ShowWait(107);
         Application.ProcessMessages;
         CDSet1.DisableControls;
         CDSet1.First;
         while not CDSet1.eof do
         begin
            CDSet1.Edit;
            // 치과에서는 수표번호 입력하는 경우가 없으므로 지출일자로 지출완료처리를 한다.
            CDSet1.FieldByName('NEW_CHECK_NO').Value := CDSet1.FieldByName('OG_DTE').Value;
            CDSet1.FieldByName('EXCG_DTE').Value := CDSet1.FieldByName('OG_DTE').Value;
            CDSet1.Post;
            CDSet1.Next;
         end;
         CDSet1.EnableControls;
         CDSet1.First;

      finally
         HideWait;
      end;
   end;
end;

// EXCEL 저장

procedure TGC1221S.bbt_ExcelClick(Sender: TObject);
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
      exit;
   CDSToExcel(CDSet1);
end;

// 출력

procedure TGC1221S.BitBtnPriClick(Sender: TObject);
var
   sDte, eDte: string;
begin
   try
      if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
         exit;

      ShowWait(005);
      Application.ProcessMessages;

      sDte := DateToStr2(GC1221S.DTP1.Date);
      eDte := DateToStr2(GC1221S.DTP2.Date);

      GC1221S1 := TGC1221S1.Create(Application);

      with GC1221S1.CDSet1 do
      begin
         Close;
         Sql.Clear;
         SQL.Text := ' select a.CHECK_NO  	   	CHECK_NO  ,                                          ' + #13
            + '        a.EXCG_DTE			  EXCG_DTE  ,                                          ' + #13
            + '        a.COMP_YN  		  COMP_YN,                                             ' + #13
            + '        a.OG_DTE        	OG_DTE,                                              ' + #13
            + '        case max(a.BIL_CD) WHEN ''1'' THEN (case sum(a.COUNTS) WHEN 1 THEN max(b.VENDOR_NM) else max(b.VENDOR_NM)+'' 외 ''+CONVERT(VARCHAR(5), sum(a.COUNTS)-1)+''건'' END) ' + #13
            + '                           WHEN ''2'' THEN (case sum(a.COUNTS) WHEN 1 THEN max(c.DEPT_NM)   else max(c.DEPT_NM)  +'' 외 ''+CONVERT(VARCHAR(5), sum(a.COUNTS)-1)+''건'' END) ' + #13
            + '		                     WHEN ''3'' THEN (case sum(a.COUNTS) WHEN 1 THEN max(a.VENDOR_CD) else max(a.VENDOR_CD)+'' 외 ''+CONVERT(VARCHAR(5), sum(a.COUNTS)-1)+''건'' END) ' + #13
            + '		                     WHEN ''4'' THEN (case sum(a.COUNTS) WHEN 1 THEN max(d.CODNAME)   else max(d.CODNAME)+''   외 ''+CONVERT(VARCHAR(5), sum(a.COUNTS)-1)+''건'' END) END  VENDOR_NM,     ' + #13
            + '        sum(a.MONY)      MONY,                                                ' + #13
            + '        case when sum(a.COUNTS) = 1 then max(a.TEXT) else ''('' + max(a.TEXT) +'')외 '' + CONVERT(VARCHAR(5), sum(a.COUNTS)-1)+''건'' end as 	TEXT,                        ' + #13
            + '        sum(a.COUNTS)			    CNT		                                               ' + #13
            + '   from                                                                       ' + #13
            + '     (                                                                        ' + #13
            + '         select CHECK_NO           CHECK_NO,                                  ' + #13
            + '                COMP_YN 	        COMP_YN,                                   ' + #13
            + '                EXCG_DTE	        EXCG_DTE,                                  ' + #13
            + '                MAX(TEXT)	        TEXT,                                      ' + #13
            + '                OG_DTE             OG_DTE,                                    ' + #13
            + '                SUM(ISNULL(MONY,0)-ISNULL(DELAY_MONY,0))  	MONY,              ' + #13
            + '                MAX(VENDOR_CD)      VENDOR_CD,                                 ' + #13
            + '                ''1''             	BIL_CD,                                    ' + #13
            + '                COUNT(CHECK_NO) 		COUNTS,              ' + #13
            + '                '''' 	            SEQNO                                      ' + #13
            + '           from GCSLNPYT                                                      ' + #13
            + '          where OG_DTE   between ''' + sDte + ''' AND ''' + eDte + '''                ' + #13
            + '            and CHECK_NO between ''' + sDte + ''' AND ''' + eDte + '''                ' + #13
            + '            and COMP_YN = ''M''                                               ' + #13
            + '          group by CHECK_NO, COMP_YN, EXCG_DTE, OG_DTE                        ' + #13
            + '          UNION                                                               ' + #13
            + '         select CHECK_NO          CHECK_NO,                                   ' + #13
            + '                ''D''             COMP_YN,                                    ' + #13
            + '                EXCG_DTE	         EXCG_DTE,                                   ' + #13
            + '                max(TITLE)        TEXT,                                       ' + #13
            + '                FIS_DTE           OG_DTE,                                     ' + #13
            + '                SUM(C_MONY)       MONY,                                       ' + #13
            + '                MAX(VENDOR)       VENDOR_CD,                                  ' + #13
            + '                BIL_CD	          BIL_CD,                                     ' + #13
            + '                COUNT(CHECK_NO)   COUNTS,              ' + #13
            + '                FIS_DTE+SLP_CD+BIL_NO	SEQNO                                  ' + #13
            + '           from GCSLIPFT                                                      ' + #13
            + '          where SLP_CD  = ''2''                                               ' + #13
            + '            and FIS_DTE  between ''' + sDte + ''' AND ''' + eDte + '''                ' + #13
            + '            and SLP_ACT_CD >= ''7''                                           ' + #13
            + '            and CHECK_NO between ''' + sDte + ''' AND ''' + eDte + '''                ' + #13
            + '            and ACCT_CD in (''' + gsGIACCT_CD + ''', ''11114'')                   ' + #13
            //                + '            and C_MONY > 0                                                    ' + #13
         + '          group by CHECK_NO, EXCG_DTE, FIS_DTE, BIL_CD, FIS_DTE+SLP_CD+BIL_NO, FIS_DTE ' + #13
            + '     ) a,                                                                     ' + #13
            + '     (                                                                        ' + #13
            + '         select a.VENDOR_CD,                                                  ' + #13
            + '                a.VENDOR_NM,                                                  ' + #13
            + '                a.BIZSNO,                                                     ' + #13
            + '                Str_replace(b.CODNAME,''은행'','''')+'' ''+a.ACCNO   ACCNO,   ' + #13
            + '                a.PRESI,                                                      ' + #13
            + '                a.PHONE1                                                      ' + #13
            + '           from GEVNDIFT a, (SELECT CCD, CODNAME FROM CCCODEST WHERE CODEGUBN = ''107'') b ' + #13
            + '          where ISNULL(a.VALID, ''Y'') <> ''N''                               ' + #13
            + '            and a.BNK_CD *= b.CCD                                             ' + #13
            + '     ) b, CCDEPART c,                                                         ' + #13
            + '     (                                                                        ' + #13
            + '         select CCD, CODNAME                                                  ' + #13
            + '           from CCCODEST                                                      ' + #13
            + '          where CODEGUBN = ''107''                                            ' + #13
            + '     ) d                                                                      ' + #13
            + 'Where a.VENDOR_CD *= b.BIZSNO                                                 ' + #13
            + '  and a.VENDOR_CD *= c.DEPT_CD                                                ' + #13
            + '  and a.VENDOR_CD *= d.CCD                                                    ' + #13
            + 'Group by a.COMP_YN, a.OG_DTE, a.CHECK_NO, a.EXCG_DTE                          ' + #13
            + 'order by a.OG_DTE                                                             ' + #13;

         SQLWriter(GC1221S1.CDSet1);

         Open;

         if RecordCount = 0 then
         begin
            MessageDlgTimer('자료가 존재하지 않습니다.');
            HideWait;
            Exit;
         end;
      end;

      GC1221S1.QuickRep1.Preview;

   finally
      GC1221S1 := nil;
      GC1221S1.Free;
   end;
end;

// 미교환수표발행부

procedure TGC1221S.CDSet1AfterEdit(DataSet: TDataSet);
begin
   if CDSet1.FieldByName('FLAG').AsString = ' ' then
      CDSet1.FieldByName('FLAG').AsString := 'U';
end;

procedure TGC1221S.bbtnDateSelectorClick(Sender: TObject);
begin
   getSearchDateRange(DTP1, DTP2);
end;

end.
