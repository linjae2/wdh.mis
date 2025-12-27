(*=============================================================================
   시스템  명 : 일반관리-재무회계
   작  성  일 :
   작  성  자 :
   프로그램명 : GC1900S4 - 보조부 조회
   관련 TABLE : 1. GCSLIPFT (전표)
   개      요 : 1. 계정에 대한 전표내역을 조회
   사용 RPC   : <DA서버 : gca_d_02.sql>
                  1. gca_sel_GCSLIPFT_1 - RPC Stubs호출
   특기사항   : 계정 From- To 에 대해서 계정과목을 Filter함..
              : 월계, 누계를 그리드에 보여줘야 함..
                단, 년도 이월일경우는 대차대조표 항목은 잔액을 이월
                    손익계산서 계정은 잔액 0으로 함..

   수  정  일 :
   수  정  자 :
   수정  내용 :
 =============================================================================*)
unit GC1900T3;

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
   ComCtrls,
   StdCtrls,
   Buttons,
   Db,
   DBClient,
   ExtCtrls,
   Mask,
   ADODB,
   MaskUtils;

type
   TGC1900S3 = class(TForm)
      StatusBar1: TStatusBar;
      Panel1: TPanel;
      Label2: TLabel;
      Label1: TLabel;
      Label3: TLabel;
      Panel2: TPanel;
      Label4: TLabel;
      Label5: TLabel;
      ed_sup_acct_nm: TEdit;
      ed_acct_nm: TEdit;
      sgd_data: TStringGrid;
      Panel3: TPanel;
      bbt_print1: TBitBtn;
      bbt_print2: TBitBtn;
      bbt_exit: TBitBtn;
      Label6: TLabel;
      Label7: TLabel;
      bbt_back: TSpeedButton;
      bbt_next: TSpeedButton;
      bbt_Excel: TBitBtn;
      dtp_from_dte: TDateTimePicker;
      dtp_to_dte: TDateTimePicker;
      ed_hospi: TEdit;
      combx_hospi: TComboBox;
      ed_from_acct: TEdit;
      combx_from_acct: TComboBox;
      ed_to_acct: TEdit;
      combx_to_acct: TComboBox;
      bbt_select: TBitBtn;
      CDCursor: TADOQuery;
      CDSet1: TADOQuery;
      CDSet_Data: TADOQuery;
      CDSet_DataSUP_ACCT_CD: TStringField;
      CDSet_DataSUP_ACCT_NM: TStringField;
      CDSet_DataACCT_CD: TStringField;
      CDSet_DataACCT_NM: TStringField;
      CDSet_DataCD_YN: TStringField;
      CDSet_DataBS_PL: TStringField;
      CDSet_DataFIS_DTE: TStringField;
      CDSet_DataD_MONY: TBCDField;
      CDSet_DataC_MONY: TBCDField;
      CDSet_DataREMAINDER: TBCDField;
      Panel4: TPanel;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure FormShow(Sender: TObject);
      procedure bbt_selectClick(Sender: TObject);
      procedure CDSet1AfterScroll(DataSet: TDataSet);
      procedure bbt_backClick(Sender: TObject);
      procedure bbt_nextClick(Sender: TObject);
      procedure sgd_dataDrawCell(Sender: TObject; ACol, ARow: Integer;
         Rect: TRect; State: TGridDrawState);
      procedure bbt_print2Click(Sender: TObject);
      procedure ed_from_acctChange(Sender: TObject);
      procedure combx_from_acctChange(Sender: TObject);
      procedure combx_hospiChange(Sender: TObject);
      procedure ed_hospiChange(Sender: TObject);
      procedure bbt_exitClick(Sender: TObject);
      procedure bbt_ExcelClick(Sender: TObject);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure sgd_dataDblClick(Sender: TObject);
   private
      { Private declarations }
      function SetSQLQuery(aCDSet: TADOQuery; aFrom_Dte, aTo_Dte, aPrior_Dte, aFrom_Acct, aTo_Acct, aHospi: string): Integer;
   public
      { Public declarations }
   end;

var
   GC1900S3: TGC1900S3;

implementation

uses mUtils,
   GCCommon,
   GCCMNDMT,
   GC1900T4,
   GC1900B3;

{$R *.DFM}

function TGC1900S3.SetSQLQuery(aCDSet: TADOQuery; aFrom_Dte, aTo_Dte, aPrior_Dte, aFrom_Acct, aTo_Acct, aHospi: string): Integer;
begin
   Result := 0;
   try
      with aCDSet do
      begin
         SQL.Clear;
         SQL.Text := ' SELECT /*+ RULE */                                                                    '
            + '        B.SUP_ACCT_CD       SUP_ACCT_CD,                                               '
            + '        C.ACCT_NM           SUP_ACCT_NM,                                               '
            + '        B.ACCT_CD           ACCT_CD    ,                                               '
            + '        B.ACCT_NM           ACCT_NM    ,                                               '
            + '        ''''                CD_YN      ,                                               '
            + '        ''''                BS_PL      ,                                               '
            + '        ''00''              FIS_DTE    ,                                               '
            + '        ISNULL(SUM( (CASE WHEN B.CD_YN =''D'' THEN ISNULL(D.MD_SUM,0) - ISNULL(D.MC_SUM,0) ELSE 0 END )) ,0) D_MONY,   '
            + '        ISNULL(SUM( (CASE WHEN B.CD_YN =''C'' THEN ISNULL(D.MC_SUM,0) - ISNULL(D.MD_SUM,0) ELSE 0 END )) ,0) C_MONY,   '
            + '        ISNULL(SUM( (CASE WHEN B.CD_YN =''D'' THEN ISNULL(D.MD_SUM,0) - ISNULL(D.MC_SUM,0) ELSE ISNULL(D.MC_SUM,0) - ISNULL(D.MD_SUM,0) END)) ,0) REMAINDER '
            + '    FROM GCCACCTT B, GCCACCTT C,                                                       '
            + '         (SELECT ACCT_CD,                                                              '
            + '                 MD_SUM,                                                               '
            + '                 MC_SUM                                                                '
            + '            FROM GCSSSMNT                                                              '
            + '            WHERE FIS_YR       = substring(''' + aFrom_Dte + '''  , 1,4)                '
            + '             AND FIS_MONTH    < substring(''' + aFrom_Dte + '''  , 5,2)                '
            + '             AND ACCT_CD BETWEEN isnull(rtrim(''' + aFrom_Acct + ''')  , ACCT_CD)      '
            + '                             AND isnull(rtrim(''' + aTo_Acct + ''')  , ACCT_CD)      '
            + '             AND HOSPI      LIKE isnull(rtrim(''' + aHospi + ''' ), ''%'')              '
            + '             AND MGTITEM1 IS NULL                                                      '
            + '             AND MGTITEM2 IS NULL                                                      '
            + '             AND MGTITEM3 IS NULL                                                      '
            + '          UNION ALL                                                                    '
            + '          SELECT ACCT_CD,                                                              '
            + '                 DD_SUM   MD_SUM,                                                      '
            + '                 DC_SUM   MC_SUM                                                       '
            + '            FROM GCSSSDYT                                                              '
            + '           WHERE FIS_DTE BETWEEN substring(''' + aFrom_Dte + ''' , 1,6)  || ''01''    '
            + '                             AND ''' + aPrior_Dte + '''                               '
            + '             AND ACCT_CD BETWEEN isnull(''' + aFrom_Acct + '''  , ACCT_CD)             '
            + '                             AND isnull(''' + aTo_Acct + '''  , ACCT_CD)             '
            + '             AND HOSPI     LIKE isnull( rtrim (''' + aHospi + ''' ), ''%'')             '
            + '             AND MGTITEM1 IS NULL                                                      '
            + '             AND MGTITEM2 IS NULL                                                      '
            + '             AND MGTITEM3 IS NULL  ) D                                                 '
            + ' WHERE D.ACCT_CD  =* B.ACCT_CD                                                         '
            + '   AND B.ACCT_CD  BETWEEN isnull( rtrim(''' + aFrom_Acct + ''')  ,B.ACCT_CD)           '
            + '                      AND isnull( rtrim(''' + aTo_Acct + ''')  ,B.ACCT_CD)           '
            + '   AND B.TB_YN = ''Y''                                                                 '
            + '   AND C.ACCT_CD = B.SUP_ACCT_CD                                                       '
            + ' GROUP BY B.SUP_ACCT_CD, C.ACCT_NM,  B.ACCT_CD, B.ACCT_NM, B.CD_YN                     '
            + ' UNION ALL                                                                             '
            + ' SELECT B.SUP_ACCT_CD      SUP_ACCT_CD,                                                '
            + '        C.ACCT_NM          SUP_ACCT_NM,                                                '
            + '        B.ACCT_CD          ACCT_CD,                                                    '
            + '        B.ACCT_NM          ACCT_NM,                                                    '
            + '        B.CD_YN            CD_YN  ,                                                    '
            + '        ( case when B.PL_YN =''Y'' then ''PL''                                         '
            + '               else (case when B.BS_YN = ''Y'' then ''BS'' else '''' end)              '
            + '           end )       BS_PL,                                                          '
            + '        A.FIS_DTE      FIS_DTE,                                                        '
            + '        ISNULL(SUM(A.DD_SUM),0)  D_MONY,                                               '
            + '        ISNULL(SUM(A.DC_SUM),0)  C_MONY,                                               '
            + '        isnull(( case when B.CD_YN =''D'' then SUM(isnull(A.DD_SUM,0) - isnull(A.DC_SUM,0)) '
            + '                      else  SUM(isnull(A.DC_SUM,0) - isnull(A.DD_SUM,0))               '
            + '                  end), 0) REMAINDER                                                   '
            + '   FROM  GCCACCTT B, GCCACCTT C,  GCSSSDYT   A                                         '
            + '  WHERE  A.FIS_DTE BETWEEN ''' + aFrom_Dte + '''                                       '
            + '                       AND ''' + aTo_Dte + '''                                       '
            + '    AND  A.ACCT_CD BETWEEN isnull(rtrim(''' + aFrom_Acct + ''')  , A.ACCT_CD)          '
            + '                       AND isnull(rtrim(''' + aTo_Acct + ''')  , A.ACCT_CD)          '
            + '    AND  A.HOSPI      LIKE isnull( rtrim (''' + aHospi + ''' ), ''%'')                  '
            + '    AND  A.MGTITEM1 IS NULL                                                            '
            + '    AND  A.MGTITEM2 IS NULL                                                            '
            + '    AND  A.MGTITEM3 IS NULL                                                            '
            + '    AND  B.ACCT_CD = A.ACCT_CD                                                         '
            + '    AND  B.TB_YN = ''Y''                                                               '
            + '    AND  C.ACCT_CD = B.SUP_ACCT_CD                                                     '
            + ' GROUP BY  B.SUP_ACCT_CD, C.ACCT_NM, B.ACCT_CD, B.ACCT_NM, A.FIS_DTE, B.CD_YN, B.BS_YN, B.PL_YN  '
            + ' ORDER BY  ACCT_CD, FIS_DTE                                                            ';

         Open;
      end;
   except
      Result := 0;
      Exit;
   end;
   Result := 1;
end;

procedure TGC1900S3.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   CDSet1.Close;
end;

procedure TGC1900S3.FormShow(Sender: TObject);
var
   sCodeNm: string;
begin
   sgd_data.Cells[1, 0] := '회계일자';
   sgd_data.Cells[2, 0] := '차변';
   sgd_data.Cells[3, 0] := '대변';
   sgd_data.Cells[4, 0] := '잔액';

   dtp_from_dte.Date := StrToDate(Copy(GetSysDate, 1, 10));
   dtp_to_dte.Date := dtp_from_dte.Date;

   combx_from_acct.Items.Clear;
   combx_to_acct.Items.Clear;

   with GCCmnDMS do
   begin
      if not (CDSet18.Active) then
         CDSet18.Open;
      CDSet18.disableControls;
      CDSet18.First;
      while not (CDSet18.Eof) do                  //사업장 콤보박스에 정보
      begin
         sCodeNm := StrPAD(CDSet18.FieldByName('CODNAME').Value, 50, ' ', 'R')
            + CDSet18.FieldByName('CCD').Value;
         combx_hospi.Items.Append(sCodeNm);
         CDSet18.Next;
      end;
      CDSet18.enableControls;


//// 2010-03-31          \
{
      if not CDSetAC.Active then
         CDSetAC.Open;
      (* GCCmnDMS.CDSetAC에서 시산표계정인것들만 가져와서 콤보에 설정*)
      CDCursor.Clone(GCCmnDMS.CDSetAC);
      CDCursor.Filtered := False;
      CDCursor.Filter := 'TB_YN = ''Y'' ';
      CDCursor.Filtered := True;
}


      CDCursor.Close;
      CDCursor.SQL.Clear;
      CDCursor.SQL.Add(' SELECT * FROM GCCACCTT                      ');
      CDCursor.SQL.Add('  WHERE TB_YN = ''Y''                        ');
      CDCursor.SQL.Add('    AND ISNULL(RTRIM(VALID), ''Y'') <> ''N'' ');
      CDCursor.SQL.Add('  order by ACCT_CD ');      
      CDCursor.Open;

///////////////

      CDCursor.First;
      while not (CDCursor.Eof) do                 //계정과목종류 콤보박스에 정보
      begin
         sCodeNm := StrPAD(CDCursor.FieldByName('ACCT_NM').Value, 50, ' ', 'R')
            + CDCursor.FieldByName('ACCT_CD').Value;
         combx_from_acct.Items.Append(sCodeNm);
         combx_to_acct.Items.Append(sCodeNm);
         CDCursor.Next;
      end;

//// 2010-03-31
//      CDCursor.Close;
//      CDCursor.Free;
///////////////////
   end;                                           //end-with
end;

procedure TGC1900S3.bbt_selectClick(Sender: TObject);
begin
   ClearStringGrid(sgd_data, 2);
   bbt_back.Enabled := False;
   bbt_next.Enabled := False;
   bbt_print1.Enabled := False;
   bbt_print2.Enabled := False;

   if (ed_from_acct.Text <> '') and (combx_from_acct.Text = '') then
   begin
      MessageDlg('계정과목을 정확히 입력해 주십시오', mtWarning, [mbOK], 0);
      ed_from_acct.SetFocus;
      Abort;
   end;

   if (ed_to_acct.Text <> '') and (combx_to_acct.Text = '') then
   begin
      MessageDlg('계정과목을 정확히 입력해 주십시오', mtWarning, [mbOK], 0);
      ed_to_acct.SetFocus;
      Abort;
   end;

   (*계정과목 From-To 하나만 입력했을 경우는 From-to같은 계정으로 설정해줌*)
   if (ed_from_acct.Text = '') then
      ed_from_acct.Text := ed_to_acct.Text;
   if (ed_to_acct.Text = '') then
      ed_to_acct.Text := ed_from_acct.Text;


///// 2010-03-31
//   CDSet1.Clone(GCCmnDMS.CDSetAC);
//   CDSet1.Filtered := False;
//   CDSet1.Filter := 'TB_YN = ''Y''';

   CDSet1.Filtered := False;
   CDSet1.Filter   := '';

   CDSet1.Clone(CDCursor);

////////
   if (ed_from_acct.Text <> '') and
      (ed_to_acct.Text <> '') then
   begin
      CDSet1.Filter := CDSet1.Filter
         + '       ACCT_CD >= ''' + ed_from_acct.Text
         + ''' and ACCT_CD <= ''' + ed_to_acct.Text
         + '''';
      CDSet1.Filtered := True;
   end;

   if not CDSet1.Eof then
   begin
      //    CDSet1.IndexFieldNames := 'acct_cd';
      bbt_back.Enabled := True;
      bbt_next.Enabled := True;
      bbt_print1.Enabled := True;
      bbt_print2.Enabled := True;
      bbt_Excel.Enabled := True;
      CDSet1.First;
   end;

end;

procedure TGC1900S3.CDSet1AfterScroll(DataSet: TDataSet);
var
   rc: LongInt;
   iLp: Integer;
   fAmt, fMDSum, fMCSum, fDSum, fCSum: Double;
   sOldMM: string;
   lsFrom_Dte, lsPrior_Dte, lsTo_Dte, lsFrom_Acct, lsTo_Acct, lsHospi: string;
begin
   if bbt_Next.Enabled = False then
      Exit;

   sOldMM := '';
   fMDSum := 0;
   fMCSum := 0;
   fDSum := 0;
   fCSum := 0;
   fAmt := 0;

   ClearStringGrid(sgd_data, 2);
   lsFrom_Dte := FormatDateTime('YYYYMMDD', dtp_from_dte.Date);
   lsPrior_Dte := FormatDateTime('YYYYMMDD', dtp_from_dte.Date - 1);
   lsTo_Dte := FormatDateTime('YYYYMMDD', dtp_to_dte.Date);
   lsFrom_Acct := CDSet1.FieldByName('acct_cd').AsString;
   lsTo_Acct := CDSet1.FieldByName('acct_cd').AsString;
   lsHospi := Trim(ed_hospi.Text);

   try
      //Screen.Cursor := crHourGlass;
      ShowWait(001);                              (* 작업처리 표시화면 show *)
      Application.ProcessMessages;

      with CDSet_Data do
      begin
         SQL.Clear;
         //DataSet의 sql문 설정
         SetSQLQuery(CDSet_Data, lsFrom_Dte, lsTo_Dte, lsPrior_Dte, lsFrom_Acct, lsTo_Acct, lsHospi);
         Open;
         if RecordCount < 1 then
         begin
            MessageDlgTimer('조회자료가 없습니다.');
            Exit;
         end;
         First;
         ed_sup_acct_nm.Text := FieldByName('SUP_ACCT_CD').AsString + ' ' + FieldByName('SUP_ACCT_NM').AsString;
         ed_acct_nm.Text := FieldByName('ACCT_CD').AsString + ' ' + FieldByName('ACCT_NM').AsString;

         while not (Eof) do
         begin
            if FieldByName('FIS_DTE').AsString <> '00' then
            begin
               if (Copy(FieldByName('FIS_DTE').AsString, 1, 6) <> sOldMM) then
               begin
                  if sOldMM <> '' then
                  begin
                     sgd_data.RowCount := sgd_data.RowCount + 1;
                     sgd_data.Cells[1, sgd_data.RowCount - 1] := FormatMaskText('####-##;0;', sOldMM) + ' 소계';
                     sgd_data.Cells[2, sgd_data.RowCount - 1] := FormatFloat('#,##0', fMDSum);
                     sgd_data.Cells[3, sgd_data.RowCount - 1] := FormatFloat('#,##0', FMCSum);

                     sgd_data.RowCount := sgd_data.RowCount + 1;
                     sgd_data.Cells[1, sgd_data.RowCount - 1] := FormatMaskText('####-##;0;', sOldMM) + ' 누계';
                     sgd_data.Cells[2, sgd_data.RowCount - 1] := FormatFloat('#,##0', fDSum);
                     sgd_data.Cells[3, sgd_data.RowCount - 1] := FormatFloat('#,##0', FCSum);
                     sgd_data.Cells[4, sgd_data.RowCount - 1] := FormatFloat('#,##0', fAmt);
                     fMDSum := 0;
                     fMCSum := 0;

                     if Copy(FieldByName('FIS_DTE').AsString, 1, 4) <> Copy(sOldMM, 1, 4) then
                     begin
                        fDSum := 0;
                        fCsum := 0;
                        if (FieldByName('BS_PL').AsString = 'BS') and (FieldByName('CD_YN').AsString = 'C') then
                           fCsum := fAmt
                        else
                           if (FieldByName('BS_PL').AsString = 'BS') and (FieldByName('CD_YN').AsString = 'D') then
                           fDsum := fAmt
                        else
                           if (FieldByName('BS_PL').AsString = 'PL') then
                           fAmt := 0;
                     end;

                  end;
                  sOldMM := Copy(FieldByName('FIS_DTE').AsString, 1, 6);
               end;
            end;

            if sgd_data.Cells[2, 1] <> '' then
               sgd_data.RowCount := sgd_data.RowCount + 1;

            if FieldByName('FIS_DTE').AsString <> '00' then
            begin
               sgd_data.Cells[1, sgd_data.RowCount - 1] := FormatMaskText('####-##-##;0;', FieldByName('FIS_DTE').AsString);
               fMDSum := fMDSum + FieldByName('D_MONY').AsFloat;
               fMCSum := fMCSum + FieldByName('C_MONY').AsFloat;
            end
            else
               sgd_data.Cells[1, sgd_data.RowCount - 1] := '전월(일)이월';

            sgd_data.Cells[2, sgd_data.RowCount - 1] := FormatFloat('#,##0', FieldByName('D_MONY').AsFloat);
            sgd_data.Cells[3, sgd_data.RowCount - 1] := FormatFloat('#,##0', FieldByName('C_MONY').AsFloat);
            fAmt := fAmt + FieldByName('REMAINDER').AsFloat;
            sgd_data.Cells[4, sgd_data.RowCount - 1] := FormatFloat('#,##0', fAmt);

            fDSum := fDsum + FieldByName('D_MONY').AsFloat;
            fCSum := fCSum + FieldByName('C_MONY').AsFloat;
            Next;
         end;

         if sOldMM <> '' then
         begin
            sgd_data.RowCount := sgd_data.RowCount + 1;
            sgd_data.Cells[1, sgd_data.RowCount - 1] := FormatMaskText('####-##;0;', sOldMM) + ' 월계';
            sgd_data.Cells[2, sgd_data.RowCount - 1] := FormatFloat('#,##0', fMDSum);
            sgd_data.Cells[3, sgd_data.RowCount - 1] := FormatFloat('#,##0', FMCSum);

            sgd_data.RowCount := sgd_data.RowCount + 1;
            sgd_data.Cells[1, sgd_data.RowCount - 1] := FormatMaskText('####-##;0;', sOldMM) + ' 누계';
            sgd_data.Cells[2, sgd_data.RowCount - 1] := FormatFloat('#,##0', fDSum);
            sgd_data.Cells[3, sgd_data.RowCount - 1] := FormatFloat('#,##0', FCSum);
            sgd_data.Cells[4, sgd_data.RowCount - 1] := FormatFloat('#,##0', fAmt);
         end;
         StatusBar1.SimpleText := '조회건수 총 ' + IntToStr(CDSet_Data.RecordCount) + ' 건';
      end;
   finally
      HideWait;
   end;
end;

procedure TGC1900S3.bbt_backClick(Sender: TObject);
begin
   if (ed_from_acct.Text <> '') and
      (ed_to_acct.Text <> '') and
      (ed_from_acct.Text = ed_to_acct.Text) then
      Exit;

   if CDSet1.Bof then
      CDset1.Prior;
end;

procedure TGC1900S3.bbt_nextClick(Sender: TObject);
begin
   if (ed_from_acct.Text <> '') and
      (ed_to_acct.Text <> '') and
      (ed_from_acct.Text = ed_to_acct.Text) then
      Exit;

   if not CDSet1.EOF then
      CDSet1.Next;
end;

procedure TGC1900S3.sgd_dataDrawCell(Sender: TObject; ACol, ARow: Integer;
   Rect: TRect; State: TGridDrawState);
var
   TW: integer;
begin
   (* 컬럼들의 left, center, right 정렬하기 *)
   with sgd_data.Canvas do
   begin
      if Pos('소계', sgd_data.Cells[1, ARow]) > 0 then
      begin
         Brush.color := $00DADADA;
         Font.Color := clBlack;
      end;
      if Pos('누계', sgd_data.Cells[1, ARow]) > 0 then
      begin
         Brush.color := $00BADADA;
         Font.Color := clBlack;
      end;

      FillRect(Rect);
      TW := TextWidth(sgd_data.Cells[ACol, ARow]);

      if ARow = 0 then                            //title행은 중앙 정렬
         TextOut((Rect.Left + Rect.Right - TW) div 2, Rect.Top + 2, sgd_data.Cells[ACol, ARow])
      else
      begin
         if ACol in [2, 3, 4] then                //금액은 오른쪽 정렬
            TextOut(Rect.Right - TW - 2, Rect.Top + 2, sgd_data.Cells[ACol, ARow])
         else
            if ACol = 1 then                      //회계일 중앙정렬
            TextOut((Rect.Left + Rect.Right - TW) div 2, Rect.Top + 2, sgd_data.Cells[ACol, ARow])
         else
            TextOut(Rect.Left + 2, Rect.Top + 2, sgd_data.Cells[ACol, ARow]);
      end;
   end;

end;

procedure TGC1900S3.bbt_print2Click(Sender: TObject);
var
   lsFrom_Dte, lsPrior_Dte, lsTo_Dte, lsFrom_Acct, lsTo_Acct, lsHospi: string;
begin
   try
      ShowWait(001);                              (* 작업처리 표시화면 show *)
      Application.ProcessMessages;

      lsFrom_Dte := FormatDateTime('YYYYMMDD', dtp_from_dte.Date);
      lsPrior_Dte := FormatDateTime('YYYYMMDD', dtp_from_dte.Date - 1);
      lsTo_Dte := FormatDateTime('YYYYMMDD', dtp_to_dte.Date);
      if Sender = bbt_print1 then                 (*해당계정만 출력*)
      begin
         lsFrom_Acct := CDSet1.FieldByName('ACCT_CD').AsString;
         lsTo_Acct := CDSet1.FieldByName('ACCT_CD').AsString;
      end
      else
      begin
         lsFrom_Acct := ed_from_acct.Text;
         lsTo_Acct := ed_to_acct.Text;
      end;
      lsHospi := Trim(ed_hospi.Text);

      GC1900R3 := TGC1900R3.Create(Application);

      GC1900R3.CDSet1.Close;
      GC1900R3.qrlbl_Term.Caption := DateToStr(dtp_from_dte.Date) + ' - ' +
         DateToStr(dtp_to_dte.Date);
      GC1900R3.qrlbl_hospi.Caption := combx_hospi.Text;

      //DataSet의 sql문 설정
      GC1900R3.CDSet1.SQL.Clear;
      SetSQLQuery(GC1900R3.CDSet1, lsFrom_Dte, lsTo_Dte, lsPrior_Dte, lsFrom_Acct, lsTo_Acct, lsHospi);

      GC1900R3.CDSet1.Open;
      HideWait;                                   (*작업처리표시화면 Free*)
      if GC1900R3.CDSet1.Eof then
         MessageDlg('출력자료가 없습니다.', mtWarning, [mbOK], 0)
      else
         GC1900R3.QuickRep1.PreviewModal;

   finally
      GC1900R3.CDSet1.CLose;
      GC1900R3.QuickRep1.Free;
      GC1900R3.Free;
      GC1900R3 := nil;
      Application.ProcessMessages;
   end;

end;

procedure TGC1900S3.ed_from_acctChange(Sender: TObject);
var
   i: Integer;
   tmpCombo: TComboBox;
   tmpEdit: TEdit;
begin
   (*계정과목 From-To  Edit 수정시 각각의 콤보박스재설정에 대해 *)
   if Sender = ed_from_acct then
   begin
      tmpCombo := combx_from_acct;
      tmpEdit := ed_from_acct;
      ed_to_acct.Text := ed_from_acct.Text;
   end
   else
   begin
      tmpCombo := combx_to_acct;
      tmpEdit := ed_to_acct;
   end;

   tmpCombo.ItemIndex := -1;
   //계정과목 표시
   for i := 0 to tmpCombo.Items.Count - 1 do
   begin
      if tmpEdit.Text = Copy(tmpCombo.Items.Strings[i], 51, 6) then
      begin
         tmpCombo.ItemIndex := i;
         break;
      end;
   end;

end;

procedure TGC1900S3.combx_from_acctChange(Sender: TObject);
begin
   if Sender = combx_from_acct then
      ed_from_acct.Text := TRim(Copy(combx_from_acct.Text, 51, 10))
   else
      ed_to_acct.Text := TRim(Copy(combx_to_acct.Text, 51, 10));
end;

procedure TGC1900S3.combx_hospiChange(Sender: TObject);
begin
   ed_hospi.Text := TRim(Copy(combx_hospi.Text, 51, 10));
end;

procedure TGC1900S3.ed_hospiChange(Sender: TObject);
var
   i: Integer;
begin
   combx_hospi.ItemIndex := -1;
   //계정과목 표시
   for i := 0 to combx_hospi.Items.Count - 1 do
   begin
      if ed_hospi.Text = Copy(combx_hospi.Items.Strings[i], 51, 10) then
      begin
         combx_hospi.ItemIndex := i;
         break;
      end;
   end;
end;

procedure TGC1900S3.bbt_exitClick(Sender: TObject);
begin
   Close;
end;

procedure TGC1900S3.bbt_ExcelClick(Sender: TObject);
begin
   GridToExcel(sgd_Data);                         //함수위치 : GCCommon
end;

procedure TGC1900S3.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGC1900S3.sgd_dataDblClick(Sender: TObject);
var
   ld_FisDate: TDateTime;
begin
   try
      if not TryStrToDateTime(sgd_data.Rows[sgd_data.Row].Strings[1], ld_FisDate) then
      begin
         MessageDlgTimer('회계일자가 정상적인 자료가 아닙니다.');
         Exit;
      end;

      CreateChildForm(TForm(GC1900S4), TGC1900S4);

      with GC1900S4 do
      begin

         //회계일자
         dtp_from_dte.Date := StrToDateTime(Self.sgd_data.Rows[Self.sgd_data.Row].Strings[1]);
         dtp_to_dte.Date := StrToDateTime(Self.sgd_data.Rows[Self.sgd_data.Row].Strings[1]);

         ed_from_acct.Text := Trim(Copy(Self.ed_acct_nm.Text, 1, 6));
         ed_to_acct.Text := Trim(Copy(Self.ed_acct_nm.Text, 1, 6));

         combx_hospi.ItemIndex := Self.combx_hospi.ItemIndex;

         bbt_select.Click;

      end;

   except
      GC1900S4.Close;
   end;

end;

end.

