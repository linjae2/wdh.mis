unit GC5120T;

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
   Db,
   ComCtrls,
   StdCtrls,
   Variants,
   Buttons,
   DBCtrls,
   ExtCtrls,
   ADODB;

type
   TGC5120S = class(TForm)
      pn_cond: TPanel;
      Label4: TLabel;
      pn_job: TPanel;
      bbt_print: TBitBtn;
      bbt_Exit: TBitBtn;
      DataSource1: TDataSource;
      DBGrid1: TDBGrid;
      Label1: TLabel;
      bbt_Change: TBitBtn;
      Panel1: TPanel;
      sttxt_BaseBud: TStaticText;
      sttxt_Add: TStaticText;
      sttxt_Trans: TStaticText;
      sttxt_Rslt: TStaticText;
      sttxt_Esti: TStaticText;
      sttxt_totBud: TStaticText;
      Label2: TLabel;
      ed_Dept: TEdit;
      dblcombx_dept: TDBLookupComboBox;
      dblcombx_Bud_Cd: TDBLookupComboBox;
      ed_Acct: TEdit;
      dblcombx_Acct_cd: TDBLookupComboBox;
      dtp_Regdte: TDateTimePicker;
      bbt_select: TBitBtn;
      CDSet1: TADOQuery;
      CDSet1COST_UNT: TStringField;
      CDSet1LuCOST_UNT: TStringField;
      CDSet1BUD_CD: TStringField;
      CDSet1LuBUD_CD: TStringField;
      CDSet1ACCT_CD: TStringField;
      CDSet1LuACCT_CD: TStringField;
      CDSet1BASE_BUD: TFloatField;
      CDSet1ADD_MONY: TFloatField;
      CDSet1TRANS_MONY: TFloatField;
      CDSet1TOT_BUD: TFloatField;
      CDSet1ESTI_MONY: TFloatField;
      BitBtn1: TBitBtn;
      StaticText1: TStaticText;
      Label8: TLabel;
      Label9: TLabel;
      BitBtn3: TBitBtn;
      CDSet1ACCT_NM: TStringField;
      CDSet1LEVL: TIntegerField;
      CDSetTemp: TADOQuery;
      CDSet1FIS_YR: TStringField;
      CDSet1RSLT_MONY: TBCDField;
      CDSet1COST_UNT_GRP: TStringField;
      CDSet1IN_ACCT_YN: TStringField;
      Label3: TLabel;
      combx_levl: TComboBox;
      bbt_Excel: TBitBtn;
      cb_kind: TComboBox;
      Label5: TLabel;
      procedure bbt_selectClick(Sender: TObject);
      procedure ed_DeptChange(Sender: TObject);
      procedure ed_AcctChange(Sender: TObject);
      procedure dblcombx_Acct_cdClick(Sender: TObject);
      procedure dblcombx_deptClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure FormShow(Sender: TObject);
      procedure dblcombx_Bud_CdKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure bbt_ExitClick(Sender: TObject);
      procedure bbt_ChangeClick(Sender: TObject);
      procedure bbt_printClick(Sender: TObject);
      procedure CDSet1AfterClose(DataSet: TDataSet);
      procedure CDSet1AfterOpen(DataSet: TDataSet);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure BitBtn2Click(Sender: TObject);
      procedure BitBtn1Click(Sender: TObject);
      procedure BitBtn3Click(Sender: TObject);
      procedure DataSource1DataChange(Sender: TObject; Field: TField);
      procedure bbt_ExcelClick(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure DBGrid1TitleClick(Column: TColumn);
   private
      { Private declarations }
      function GetAcctCd(sAcctCd: string): string; // 계정에 대해 같은 레밸및 하위 레밸의 계정찾기
   public
      { Public declarations }
   end;

var
   GC5120S: TGC5120S;

const
   START_LEVEL = 3;

implementation

uses GC7DMT,
   GCCommon,
   mUtils,
   GC5210T,
   GC5120T1,
   GC9003T1,
   GC9002T1;

{$R *.DFM}

// 계정에 대해 같은 레밸및 하위 레밸의 계정찾기

function TGC5120S.GetAcctCd(sAcctCd: string): string;
var
   wAcctCd: string;
begin
   Result := '';

   with CDSetTemp do
   begin
      Close;
      Sql.Clear;
      SQL.Text := 'SELECT AA.ACCT_CD FROM GCCACCTT_CON AA,                       '
         + '     ( SELECT ACCT_CD, LEVL                                   '
         + '         FROM GCCACCTT                                        '
         + '        WHERE ACCT_CD = ( select AA.ACCT_CD                   '
         + '                            from GCCACCTT AA, GCCACCTT_CON BB '
         + '                           where AA.ACCT_CD in (BB.ACCT0, BB.ACCT1,BB.ACCT2, BB.ACCT3,BB.ACCT4, BB.ACCT5) '
         + '                             and BB.ACCT_CD = ''' + sAcctCd + ''' '
         + '                             and AA.LEVL = 2 )                '
         + '      ) BB                                                    '
         + ' WHERE BB.ACCT_CD = (CASE BB.LEVL WHEN 0 THEN AA.ACCT0        '
         + '                                  WHEN 1 THEN AA.ACCT1        '
         + '                                  WHEN 2 THEN AA.ACCT2        '
         + '                                  WHEN 3 THEN AA.ACCT3        '
         + '                                  WHEN 4 THEN AA.ACCT4        '
         + '                                  WHEN 5 THEN AA.ACCT5        '
         + '                      END)                                    '
         + ' ORDER BY AA.ACCT_CD                                          ';
      Open;
      First;
      wAcctCd := '';
      while not eof do
      begin
         if wAcctCd <> '' then
            wAcctCd := wAcctCd + ',' + QuotedStr(FieldByName('ACCT_CD').AsString)
         else
            wAcctCd := QuotedStr(FieldByName('ACCT_CD').AsString);
         Next;
      end;
      Close;
   end;

   Delete(wAcctCd, 1, 1);
   Delete(wAcctCd, Length(wAcctCd), 1);

   Result := wAcctCd;
end;

procedure TGC5120S.bbt_selectClick(Sender: TObject);
var
   st_Year, st_Budseq, st_Acct, st_Budcd, st_Regdte, st_CostUt: string;
   wLevl: string;                                 // 목, 세목, 보조계정까지 출력및 조회조건.
begin

   try
      ShowWait(001);
      Application.ProcessMessages;

      st_Year := Copy(DateToStr2(dtp_Regdte.Date), 1, 4);
      st_Budseq := '1%';
      st_CostUt := Trim(ed_Dept.Text) + '%';
      st_Budcd := Trim(VarToStr(dblcombx_bud_cd.KeyValue)) + '%';
      st_Regdte := DateToStr2(dtp_Regdte.Date);

      // 출력범위
      wLevl := IntToStr(combx_levl.ItemIndex + START_LEVEL);

      if ed_Acct.Text = EmptyStr then
         st_Acct := '%'
      else
         st_Acct := ed_Acct.Text + '%';

      with CDSet1 do
      begin
         Close;
         Sql.Clear;
         // 목단위까지 조회하기 위하여 쿼리문 수정함 (04-12-14)
         Sql.Add(' SELECT CC.FIS_YR,                                                               ');
         Sql.Add('        AA.BUD_CD,                                                               ');
         Sql.Add('        AA.ACCT_CD,                                                              ');
         Sql.Add('        AA.LEVL,                                                                 ');
         Sql.Add('        AA.IN_ACCT_YN  IN_ACCT_YN,                                               ');
         Sql.Add('        REPLICATE('''', (AA.LEVL-2)*2) + AA.ACCT_NM ACCT_NM                     ');
         // SQL문 수정 (05-02-02)
         if cb_kind.ItemIndex = 0 then
         begin
            Sql.Add('        ,CASE WHEN (AA.LEVL >= 3) AND (AA.IN_ACCT_YN = ''Y'') THEN CC.COST_UNT ELSE '''' END COST_UNT_GRP');
            //      Sql.Add('        CASE WHEN (AA.ACCT_CD=CC.ACCT_CD) OR (AA.LEVL <= 3) THEN CC.COST_UNT ELSE '''' END COST_UNT_GRP,');
                  // 부서조회
            Sql.Add('        ,CASE WHEN MAX(CC.COST_UNT)=MIN(CC.COST_UNT) THEN MAX(CC.COST_UNT) ELSE '''' END COST_UNT,');
         end
         else
         begin
            Sql.Add('        ,'''' COST_UNT_GRP');
            Sql.Add('        ,'''' COST_UNT,');
         end;

         Sql.Add('        CONVERT(NUMERIC(12,2),SUM(ISNULL(CC.BASE_BUD,0)))     BASE_BUD,                    ');
         Sql.Add('        CONVERT(NUMERIC(12,2),SUM(ISNULL(CC.ADD_MONY,0)))      ADD_MONY,                    ');
         Sql.Add('        CONVERT(NUMERIC(12,2),SUM(ISNULL(CC.TRANS_MONY,0)))    TRANS_MONY,                  ');
         Sql.Add('        CONVERT(NUMERIC(12,2),SUM(ISNULL(CC.ESTI_MONY,0)))     ESTI_MONY,                   ');
         Sql.Add('        CONVERT(NUMERIC(12,2),SUM(ISNULL(CC.BASE_BUD,0)+ISNULL(CC.ADD_MONY,0)+ISNULL(CC.TRANS_MONY,0))) TOT_BUD , ');
         Sql.Add('        CONVERT(NUMERIC(12,2),SUM(ISNULL(CC.BASE_BUD,0)+ISNULL(CC.ADD_MONY,0)+ISNULL(CC.TRANS_MONY,0)-ISNULL(CC.ESTI_MONY,0))) RSLT_MONY ');
         Sql.Add('   from GCCACCTT AA, GCCACCTT_CON BB,                                            ');
         Sql.Add('     (  SELECT  M.FIS_YR                                                           ');
         Sql.Add('              , M.COST_UNT                                                         ');
         Sql.Add('              , M.BUD_CD                                                           ');
         Sql.Add('              , M.ACCT_CD                       ACCT_CD                            ');
         Sql.Add('              , ROUND(SUM(ISNULL(M.BASE_BUD,0) * (CASE WHEN C.ACCT_CD LIKE ''4%'' AND C.CD_YN = ''D'' THEN -1 ELSE 1 END))/1000,0)       BASE_BUD                           ');
         //         Sql.Add('              , ROUND(SUM(ISNULL(M.TRANS_BUD,0) * (CASE WHEN C.ACCT_CD LIKE ''4%'' AND C.CD_YN = ''D'' THEN -1 ELSE 1 END))/1000,0)      TRANS_MONY                       ');
         Sql.Add('              , 0                             TRANS_MONY                       ');
         //         Sql.Add('              , SUM(ROUND(ISNULL(M.BASE_BUD,0)/1000,0) * (CASE WHEN C.ACCT_CD LIKE ''4%'' AND C.CD_YN = ''D'' THEN -1 ELSE 1 END))       BASE_BUD                           ');
         //         Sql.Add('              , SUM(ROUND(ISNULL(M.TRANS_BUD,0)/1000,0) * (CASE WHEN C.ACCT_CD LIKE ''4%'' AND C.CD_YN = ''D'' THEN -1 ELSE 1 END))      TRANS_MONY                       ');
         Sql.Add('              , 0                             ADD_MONY                           ');
         Sql.Add('              , 0                             ESTI_MONY                          ');
         Sql.Add('           FROM GCBGEXTT M, GCCACCTT C                            ');
         Sql.Add('          WHERE M.ACCT_CD  = C.ACCT_CD                                           ');
         Sql.Add('            AND M.FIS_YR = ''' + st_Year + '''                                   ');
         Sql.Add('            AND M.COST_UNT LIKE CASE ''' + Copy(st_Acct, 1, 5) + ''' WHEN ''12350'' THEN ''' + gsBE + ''' ELSE ''' + st_CostUt + ''' END  ');
         Sql.Add('            AND M.ACCT_CD  LIKE ''' + st_Acct + '''                              ');
         Sql.Add('            AND M.BUD_CD   LIKE ''' + st_Budcd + '''                             ');
         Sql.Add('          GROUP BY M.FIS_YR, M.COST_UNT, M.BUD_CD, M.ACCT_CD                     ');
         Sql.Add('  UNION ALL                                                                         ');
         Sql.Add('        SELECT  T.FIS_YR          ');
         Sql.Add('              , T.COST_UNT          ');
         Sql.Add('              , T.BUD_CD          ');
         Sql.Add('              , T.ACCT_CD                       ACCT_CD          ');
         Sql.Add('              , 0     BASE_BUD          ');
         Sql.Add('              , ROUND(SUM(ISNULL(T.TRANS_MONY,0) * (CASE WHEN C.ACCT_CD LIKE ''4%'' AND C.CD_YN = ''D'' THEN -1 ELSE 1 END))/1000,0)      TRANS_MONY                       ');
         Sql.Add('              , 0                             ADD_MONY          ');
         Sql.Add('              , 0                             ESTI_MONY          ');
         Sql.Add('           FROM VW_GCBGTRAN T, GCCACCTT C          ');
         Sql.Add('          WHERE T.ACCT_CD  = C.ACCT_CD          ');
         Sql.Add('            AND T.FIS_YR = ''' + st_Year + '''                                   ');
         Sql.Add('            AND T.COST_UNT LIKE CASE ''' + Copy(st_Acct, 1, 5) + ''' WHEN ''12350'' THEN ''' + gsBE + ''' ELSE ''' + st_CostUt + ''' END  ');
         Sql.Add('            AND T.ACCT_CD  LIKE ''' + st_Acct + '''                              ');
         Sql.Add('            AND T.BUD_CD   LIKE ''' + st_Budcd + '''                             ');
         Sql.Add('            AND T.TRANS_DTE <=   ''' + st_Regdte + '''                            ');
         Sql.Add('          GROUP BY T.FIS_YR, T.COST_UNT, T.BUD_CD, T.ACCT_CD                     ');
         Sql.Add('  UNION ALL                                                                         ');
         Sql.Add('         SELECT  M.FIS_YR                                                        ');
         Sql.Add('               , M.COST_UNT                                                      ');
         Sql.Add('               , M.BUD_CD                                                        ');
         Sql.Add('               , M.ACCT_CD                                                       ');
         Sql.Add('               , 0                          BASE_BUD                             ');
         Sql.Add('               , 0                          TRANS_MONY                           ');
         Sql.Add('               , ROUND(SUM(ISNULL(M.ALLO_MONY,0) * (CASE WHEN C.ACCT_CD LIKE ''4%'' AND C.CD_YN = ''D'' THEN -1 ELSE 1 END))/1000,0)   ADD_MONY                             ');
         //         Sql.Add('               , SUM(ROUND(ISNULL(M.ALLO_MONY,0)/1000,0) * (CASE WHEN C.ACCT_CD LIKE ''4%'' AND C.CD_YN = ''D'' THEN -1 ELSE 1 END))   ADD_MONY                             ');
         Sql.Add('               , 0                          ESTI_MONY                            ');
         Sql.Add('            FROM GCBGADTT M, GCCACCTT C                                                        ');
         Sql.Add('           WHERE M.FIS_YR = ''' + st_Year + '''                                     ');
         Sql.Add('             AND M.COST_UNT LIKE CASE ''' + Copy(st_Acct, 1, 5) + ''' WHEN ''12350'' THEN ''' + gsBE + ''' ELSE ''' + st_CostUt + ''' END  ');
         Sql.Add('             AND M.ACCT_CD  LIKE ''' + st_Acct + '''                               ');
         Sql.Add('             AND M.BUD_CD   LIKE ''' + st_Budcd + '''                              ');
         Sql.Add('             AND M.REGDTE   <=   ''' + st_Regdte + '''                             ');
         Sql.Add('             AND M.ACCT_CD  = C.ACCT_CD                                           ');
         Sql.Add('             AND M.ACT_STEP = ''2''                                                ');
         Sql.Add('          GROUP BY M.FIS_YR, M.COST_UNT, M.BUD_CD, M.ACCT_CD                             ');
         Sql.Add('  UNION ALL                                                                          ');
         Sql.Add('       SELECT  M.FIS_YR                                                            ');
         Sql.Add('             , M.COST_UNT                                                          ');
         Sql.Add('             , M.BUD_CD                                                            ');
         Sql.Add('             , M.ACCT_CD                                                           ');
         Sql.Add('             , 0                          BASE_BUD                               ');
         Sql.Add('             , 0                          TRANS_MONY                             ');
         Sql.Add('             , 0                          ADD_MONY                               ');
         Sql.Add('             , ROUND(SUM(ISNULL(M.ESTI_MONY,0) * (CASE WHEN C.ACCT_CD LIKE ''4%'' AND C.CD_YN = ''D'' THEN -1 ELSE 1 END))/1000,0)   ESTI_MONY   ');
         //         Sql.Add('             , SUM(ROUND(ISNULL(M.ESTI_MONY,0)/1000,0) * (CASE WHEN C.ACCT_CD LIKE ''4%'' AND C.CD_YN = ''D'' THEN -1 ELSE 1 END))   ESTI_MONY                              ');
         Sql.Add('          FROM GCBGAGRT M, GCCACCTT C                                                          ');
         Sql.Add('         WHERE M.FIS_YR = ''' + st_Year + '''                                       ');
         Sql.Add('           AND M.COST_UNT LIKE CASE ''' + Copy(st_Acct, 1, 5) + ''' WHEN ''12350''  THEN ''' + gsBE + ''' ELSE ''' + st_CostUt + '''  END    ');
         Sql.Add('           AND M.ACCT_CD  LIKE ''' + st_Acct + '''                                 ');
         Sql.Add('           AND M.BUD_CD   LIKE ''' + st_Budcd + '''                                ');
         Sql.Add('           AND M.BUD_DTE   <= ''' + st_Regdte + '''                                ');
         Sql.Add('           AND M.ACCT_CD  = C.ACCT_CD                                           ');
         Sql.Add('           AND M.AGRE_STEP = ''3''                                                 ');
         Sql.Add('         GROUP BY M.FIS_YR, M.COST_UNT, M.BUD_CD, M.ACCT_CD   ) CC                       ');
         Sql.Add('   WHERE AA.ACCT_CD in (BB.ACCT0,BB.ACCT1,BB.ACCT2, BB.ACCT3,BB.ACCT4,BB.ACCT5)  ');
         {
               Sql.Add('     AND ( BB.ACCT_CD in (  SELECT DISTINCT ACCT_CD                              ');
               Sql.Add('                              FROM GCBGEXTT                                      ');
               Sql.Add('                             WHERE FIS_YR      = ''' + st_Year  + '''            ');
               Sql.Add('                               AND COST_UNT LIKE CASE '''+Copy(st_Acct,1,5)+''' WHEN ''12350'' THEN '''+gsBE+''' ELSE '''+st_CostUt+''' END ');
               Sql.Add('                               AND ACCT_CD  LIKE ''' + st_Acct + '''             ');
               Sql.Add('                               AND BUD_CD   LIKE ''' + st_Budcd + ''')           ');
               // 추산액만 있어도 조회되어야 함 (05-01-14)
               sql.Add('      OR BB.ACCT_CD in   (  SELECT DISTINCT ACCT_CD                              ');
               Sql.Add('                              FROM GCBGAGRT                                      ');
               Sql.Add('                             WHERE FIS_YR      = ''' + st_Year  + '''            ');
               Sql.Add('                               AND COST_UNT LIKE CASE '''+Copy(st_Acct,1,5)+''' WHEN ''12350'' THEN '''+gsBE+''' ELSE '''+st_CostUt+''' END ');
               Sql.Add('                               AND ACCT_CD  LIKE ''' + st_Acct + '''             ');
               Sql.Add('                               AND BUD_CD   LIKE ''' + st_Budcd + '''            ');
               Sql.Add('                               AND AGRE_STEP = ''3''                             ');
               Sql.Add('                               AND BUD_DTE <= ''' + st_Regdte + ''') )           ');
         }
         // 목단위부터 조회
         //      Sql.Add('     AND AA.LEVL >= 3                                                    ');

         // 관부터 선택된 단계까지출력...
         //      SQL.Add('     AND AA.LEVL <= ' + wLevl );

         // 항부터 선택항목까지 출력..
         SQL.Add('     AND AA.LEVL BETWEEN ' + intTostr(START_LEVEL) + ' AND ' + wLevl);

         Sql.Add('     AND BB.ACCT_CD = CC.ACCT_CD                                                ');
         // SQL문 수정 (05-02-02)
         Sql.Add('  GROUP BY CC.FIS_YR,AA.BUD_CD,AA.ACCT_CD,AA.ACCT_NM,AA.LEVL,AA.IN_ACCT_YN      ');
         //      Sql.Add('  CASE WHEN (AA.ACCT_CD=CC.ACCT_CD) OR (AA.LEVL <= 3) THEN CC.COST_UNT ELSE '''' END               ');
         if cb_kind.ItemIndex = 0 then
         begin
            Sql.Add('  ,CASE WHEN (AA.LEVL >= 3) AND (AA.IN_ACCT_YN = ''Y'') THEN CC.COST_UNT ELSE '''' END               ');
         end;
         Sql.Add('  ORDER BY 1, 2, 3                                                               ');

         SQLWriter(CDset1);

         //MessageDlgTimer(CDSET1.Connection.ConnectionString);
         //MessageDlgTimer(CDSET1.Connection.DefaultDatabase);

         Open;

         //MessageDlgTimer(inttostr(CDSet1.recordcount));
      end;

      bbt_Print.Enabled := not (CDSet1.Eof);

      // 예산부서일때만 열어준다.
      //if s_DEPT_CD = gsPL then bbt_Change.Enabled := Not(CDSet1.Eof);
      // 22CA 기획경영팀만 예산전용메뉴 사용가능.
      bbt_Change.Enabled := (s_Dept_CD = '22CA');

      CDSet1.First;
      if CDSet1.Eof then
         MessageDlg('조회자료가 존재하지 않습니다', mtInformation, [mbOK], 0);

   finally
      HideWait;
   end;
end;

procedure TGC5120S.ed_DeptChange(Sender: TObject);
begin
   dblcombx_Dept.KeyValue := ed_Dept.Text;
end;

procedure TGC5120S.ed_AcctChange(Sender: TObject);
begin
   dblcombx_Acct_cd.KeyValue := ed_Acct.Text;
end;

procedure TGC5120S.dblcombx_Acct_cdClick(Sender: TObject);
begin
   ed_Acct.Text := dblcombx_Acct_cd.KeyValue;
end;

procedure TGC5120S.dblcombx_deptClick(Sender: TObject);
begin
   ed_Dept.Text := dblcombx_Dept.KeyValue;
end;

procedure TGC5120S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GC5120S := nil;
end;

procedure TGC5120S.FormShow(Sender: TObject);
begin
   //CDSetAC에 대해 예산계정만  필터링을 실시해야 한다.
   GC7DMS.pc_CDSet_pro('118', GC7DMS.CDSet05);
   GC7DMS.pc_CDSet_pro('101', GC7DMS.CDSet07);    // 예산구분
   GC7DMS.pc_CDSet_pro('111', GC7DMS.CDSet03);
   GC7DMS.pc_CDSetAC_pro;                         // 계정코드 조회
   GC7DMS.pc_CDSetCU_pro;                         // 부서코드 조회
   GC7DMS.pc_CDSET_ACBUD_pro;                     // 예산계정코드

   dtp_Regdte.Date := StrToDate(gSysDate_1);
   ed_Dept.Text := '';
   if (gUserDept = gsPL) or (gUserID = gsAdmin) then
      Exit;
   (* 사용자 LogIn 부서 Default 보여줌. *)
   ed_Dept.Text := gUserDept;
   dblcombx_Dept.ReadOnly := True;
   ed_Dept.ReadOnly := True;
   ed_Dept.TabStop := False;
   dblcombx_Dept.TabStop := False;
   ed_Dept.Color := $00DADADA;
   dblcombx_Dept.Color := $00DADADA;
end;

procedure TGC5120S.dblcombx_Bud_CdKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (Key = VK_BACK) or (Key = VK_DELETE) then
      dblcombx_Bud_Cd.KeyValue := '';
end;

procedure TGC5120S.bbt_ExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGC5120S.bbt_ChangeClick(Sender: TObject);
begin
   //예산전용관리
   CreateChildForm(TForm(GC5210S), TGC5210S);

   if not (GC5210S.CDSet1.Active) then
      GC5210S.CDSet1.Open;
   GC5210S.CDSet1.Append;

   ed_Dept.Text := CDSet1.FieldByName('COST_UNT').AsString;
   GC5210S.CDSet1.FieldByName('FIS_YR').AsString := CDSet1.FieldByName('FIS_YR').AsString;
   GC5210S.CDSet1.FieldByName('COST_UNT').AsString := CDSet1.FieldByName('COST_UNT').AsString;
   GC5210S.CDSet1.FieldByName('BUD_CD').AsString := CDSet1.FieldByName('BUD_CD').AsString;
   GC5210S.CDSet1.FieldByName('ACCT_CD').AsString := CDSet1.FieldByName('ACCT_CD').AsString;
   GC5210S.CDSet1.FieldByName('BUD_SEQNO').AsString := '1';
   GC5210S.CDSet1.FieldByName('TRANS_MONY').AsString := CDSet1.FieldByName('RSLT_MONY').AsString;
   GC5210S.CDSet1.FieldByName('TRANS_DTE').AsString := Replace(gSysDate, '-', '');
   GC5210S.dbed_To_Cost.Setfocus;
end;

procedure TGC5120S.bbt_printClick(Sender: TObject);
begin
   try
      Application.ProcessMessages;
      GC5120S1 := TGC5120S1.Create(Application);
      GC5120S1.qrlbl_Term.Caption := DateToStr(dtp_Regdte.Date);
      GC5120S1.CDSet1.Clone(CDSet1);
      GC5120S1.QuickRep1.PreView;
      Application.ProcessMessages;

   finally
      GC5120S1.Free;
      HideWait;
   end;
end;

procedure TGC5120S.CDSet1AfterClose(DataSet: TDataSet);
begin
   sttxt_BaseBud.Caption := '0';
   sttxt_Add.Caption := '0';
   sttxt_Trans.Caption := '0';
   sttxt_totBud.Caption := '0';
   sttxt_Esti.Caption := '0';
   sttxt_Rslt.Caption := '0';
end;

procedure TGC5120S.CDSet1AfterOpen(DataSet: TDataSet);
var
   totBase, totAdd, totTrans,
      totBud, totEsti, totRslt: Double;
begin
   totBase := 0;
   totAdd := 0;
   totTrans := 0;
   totBud := 0;
   totEsti := 0;
   totRslt := 0;

   if CDSet1.Eof then
      Exit;

   CDSet1.DisableControls;
   CDSet1.First;
   while not (CDSet1.Eof) do
   begin
      // 항단위로 조회하기 때문에 항계정의 합계만 구한다. (04-12-18)
      // 입력계정단위로 합계를 구한다. (05-02-15)
  //    if CDSet1.FieldByName('IN_ACCT_YN').AsString = 'Y' then begin
  // 목, 세목, 보조항목단위로 했을겨우 입력항목이없으면 집계가 안되기때문에 목(3)을 집계
      if CDSet1.FieldByName('LEVL').AsInteger = START_LEVEL then
      begin
         totBase := totBase + CDSet1.FieldByName('BASE_BUD').AsFloat;
         totAdd := totAdd + CDSet1.FieldByName('ADD_MONY').AsFloat;
         totTrans := totTrans + CDSet1.FieldByName('TRANS_MONY').AsFloat;
         totBud := totBud + CDSet1.FieldByName('TOT_BUD').AsFloat;
         totEsti := totEsti + CDSet1.FieldByName('ESTI_MONY').AsFloat;
         totRslt := totRslt + CDSet1.FieldByName('RSLT_MONY').AsFloat;
      end;
      CDSet1.Next;
   end;
   CDSet1.First;
   CDSet1.EnableControls;

   sttxt_BaseBud.Caption := FormatFloat('#,##0', totBase);
   sttxt_Add.Caption := FormatFloat('#,##0', totAdd);
   sttxt_Trans.Caption := FormatFloat('#,##0', totTrans);
   sttxt_totBud.Caption := FormatFloat('#,##0', totBud);
   sttxt_Esti.Caption := FormatFloat('#,##0', totEsti);
   sttxt_Rslt.Caption := FormatFloat('#,##0', totRslt);
end;

procedure TGC5120S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGC5120S.BitBtn2Click(Sender: TObject);
begin
   GC9003S1 := TGC9003S1.Create(Application);
   GC9003S1.ShowModal;
   // 인수를 받는다.
   if Length(GC9003S1.sDeptCd) > 0 then
      ed_Dept.Text := GC9003S1.sDeptCd;
   GC9003S1.Free;
end;

procedure TGC5120S.BitBtn1Click(Sender: TObject);
begin
   GCCommon.st_Gb := '1';
   GC9002S1 := TGC9002S1.Create(Application);
   GC9002S1.ShowModal;
   // 인수를 받는다.
   if Length(GC9002S1.sAcctCd) > 0 then
      ed_Acct.Text := GC9002S1.sAcctCd;

   GC9002S1.Free;
end;

procedure TGC5120S.BitBtn3Click(Sender: TObject);
begin
   GC9003S1 := TGC9003S1.Create(Application);
   GC9003S1.ShowModal;
   // 인수를 받는다.
   Ed_Dept.Text := GC9003S1.sDeptCd;
   GC9003S1.Free;
end;

procedure TGC5120S.DataSource1DataChange(Sender: TObject; Field: TField);
begin
   // 22CA 기획경영팀만 예산전용메뉴 사용가능.
   bbt_Change.Enabled := (s_Dept_CD = '22CA');

   // 입력계정인 경우에만 예산전용을 할 수 있다. (2005-02-15)
   if s_Dept_CD = '22CA' then
      bbt_Change.Enabled := (CDSet1.FieldByName('IN_ACCT_YN').AsString = 'Y');
end;

procedure TGC5120S.bbt_ExcelClick(Sender: TObject);
begin
   if not CDSet1.Active or (CDSet1.RecordCount <= 0) then
   begin
      MessageDlg('엑셀로 내보내기할 자료가 없습니다.' + #13 + #10 + '' + #13 + #10 + '자료조회를 먼저 실행하신 후 작업하십시오.', mtInformation, [mbOK], 0);
      exit;
   end;

   CDSToExcel(CDSet1);
end;

procedure TGC5120S.FormCreate(Sender: TObject);
begin
   if START_LEVEL = 3 then
      combx_levl.Items.Delete(0);

   combx_levl.ItemIndex := 0;

end;

procedure TGC5120S.DBGrid1TitleClick(Column: TColumn);
begin
   DBGridSort(Column);
end;

end.
