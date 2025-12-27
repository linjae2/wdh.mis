unit GC3200T;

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
   ExtCtrls,
   Menus,
   Variants,
   ADODB;

type
   TGC3200S = class(TForm)
      Panel3: TPanel;
      bbt_exit: TBitBtn;
      bbt_printDD: TBitBtn;
      bbt_printMM1: TBitBtn;
      bbt_printMM2: TBitBtn;
      Panel1: TPanel;
      Label1: TLabel;
      Label2: TLabel;
      lbl_dash: TLabel;
      ed_hospi: TEdit;
      combx_hospi: TComboBox;
      dtp_from_dte: TDateTimePicker;
      dtp_to_dte: TDateTimePicker;
      bbt_select: TBitBtn;
      bbt_Excel: TBitBtn;
      pupMnu_Excel: TPopupMenu;
      me_DD: TMenuItem;
      me_MM1: TMenuItem;
      me_MM2: TMenuItem;
      bbt_print: TBitBtn;
      Panel2: TPanel;
      pc_1: TPageControl;
      ts_dd: TTabSheet;
      sgd_data1: TStringGrid;
      sgd_data2: TStringGrid;
      sgd_data3: TStringGrid;
      sgd_data4: TStringGrid;
      ts_mm: TTabSheet;
      PageControl1: TPageControl;
      ts_MM_1: TTabSheet;
      sgd_mm1: TStringGrid;
      ts_MM_2: TTabSheet;
      sgd_mm2: TStringGrid;
      Panel21: TPanel;
      Panel19: TPanel;
      Panel16: TPanel;
      Panel17: TPanel;
      Panel18: TPanel;
      Panel22: TPanel;
      Panel15: TPanel;
      Panel14: TPanel;
      Panel12: TPanel;
      Panel13: TPanel;
      Panel23: TPanel;
      Panel8: TPanel;
      pn_pre_totsum: TPanel;
      pn_dsum: TPanel;
      pn_csum: TPanel;
      pn_curr_totsum: TPanel;
      Panel24: TPanel;
      Panel25: TPanel;
      Panel26: TPanel;
      Panel27: TPanel;
      Panel4: TPanel;
      Panel5: TPanel;
      Panel6: TPanel;
      Panel7: TPanel;
      Panel9: TPanel;
      Panel10: TPanel;
      Panel11: TPanel;
      Panel20: TPanel;
      bbtnDateSelector: TBitBtn;
      procedure FormShow(Sender: TObject);
      procedure sgd_data2DrawCell(Sender: TObject; Col, Row: Integer;
         Rect: TRect; State: TGridDrawState);
      procedure sgd_data1DrawCell(Sender: TObject; Col, Row: Integer;
         Rect: TRect; State: TGridDrawState);
      procedure ed_hospiChange(Sender: TObject);
      procedure combx_hospiChange(Sender: TObject);
      procedure bbt_exitClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_printDDClick(Sender: TObject);
      procedure sgd_mm2DrawCell(Sender: TObject; ACol, ARow: Integer;
         Rect: TRect; State: TGridDrawState);
      procedure dtp_from_dteChange(Sender: TObject);
      procedure bbt_selectClick(Sender: TObject);
      procedure pc_1Change(Sender: TObject);
      procedure bbt_ExcelClick(Sender: TObject);
      procedure me_DDClick(Sender: TObject);
      procedure me_MM1Click(Sender: TObject);
      procedure me_MM2Click(Sender: TObject);
      procedure sgd_data3DrawCell(Sender: TObject; ACol, ARow: Integer;
         Rect: TRect; State: TGridDrawState);
      procedure sgd_data4DrawCell(Sender: TObject; ACol, ARow: Integer;
         Rect: TRect; State: TGridDrawState);
      procedure bbtnDateSelectorClick(Sender: TObject);
   private
      { Private declarations }
      procedure SelectMonthList;
      procedure SelectDayList;
      procedure DisplayData(AGrid: TStringGrid;
         sTitle, pre_sum, curr_mony, curr_sum: string);
   public
      { Public declarations }
   end;

var
   GC3200S: TGC3200S;

implementation

uses mUtils,
   GCCommon,
   GCCMNDMT,
   GC3200B1,
   GC3200B2,
   GC3200B3,
   GC3200B4;

{$R *.DFM}

procedure TGC3200S.FormShow(Sender: TObject);
var
   sCodeNm: string;
begin
   dtp_from_dte.Date := StrToDate(gSysDate_1);
   dtp_to_dte.Date := StrToDate(gSysDate_1);

   sgd_data1.Cells[1, 0] := '자금종류';
   sgd_data1.Cells[2, 0] := '전일잔고';
   sgd_data1.Cells[3, 0] := '금일수입';
   sgd_data1.Cells[4, 0] := '금일지출';
   sgd_data1.Cells[5, 0] := '금일잔고';

   sgd_data2.Cells[1, 0] := '자금종류';
   sgd_data2.Cells[2, 0] := '예금종목';
   sgd_data2.Cells[3, 0] := '구분';
   sgd_data2.Cells[4, 0] := '전일잔고';
   sgd_data2.Cells[5, 0] := '금일수입';
   sgd_data2.Cells[6, 0] := '금일지출';
   sgd_data2.Cells[7, 0] := '금일잔고';

   sgd_data3.Cells[1, 0] := '자금종류';
   sgd_data3.Cells[2, 0] := '예금종목';
   sgd_data3.Cells[3, 0] := '구분';
   sgd_data3.Cells[4, 0] := '전일잔고';
   sgd_data3.Cells[5, 0] := '금일수입';
   sgd_data3.Cells[6, 0] := '금일지출';
   sgd_data3.Cells[7, 0] := '금일잔고';

   sgd_mm1.Cells[1, 0] := '구      분';
   sgd_mm1.Cells[2, 0] := '전월누계';
   sgd_mm1.Cells[3, 0] := '당월';
   sgd_mm1.Cells[4, 0] := '당월누계';

   sgd_mm2.Cells[1, 0] := '구      분';
   sgd_mm2.Cells[2, 0] := '전월누계';
   sgd_mm2.Cells[3, 0] := '당월';
   sgd_mm2.Cells[4, 0] := '당월누계';

   with GCCmnDMS do
   begin
      CDSet18.DisableControls;
      CDSet18.Close;
      CDSEt18.Open;
      CDSet18.First;
      while not (CDSet18.Eof) do                  //사업장구분 콤보박스에 정보
      begin
         sCodeNm := StrPAD(CDSet18.FieldByName('CODNAME').Value, 50, ' ', 'R')
            + CDSet18.FieldByName('CCD').Value;
         combx_hospi.Items.Append(sCodeNm);
         CDSet18.Next;
      end;
      CDSet18.EnableControls;
   end;
   ed_hospi.Text := '1';                          //사업장 기본 본원으로 설정
   pc_1.ActivePage := ts_dd;                      //수지일보 탭을 Default로 함.

   dtp_to_dte.Visible := not (pc_1.ActivePage = ts_dd);
   lbl_dash.Visible := not (pc_1.ActivePage = ts_dd);
   dtp_from_dte.Setfocus;
end;

(*----------------------------------------------------------------
    함수명 : DisplayData
    개요   : 그리드에 데이터 표시(자금수지월보)
-------------------------------------------------------------------*)

procedure TGC3200S.DisplayData(AGrid: TStringGrid;
   sTitle, pre_sum, curr_mony, curr_sum: string);
begin
   if AGRid.Cells[1, 1] <> '' then
      AGrid.RowCount := AGrid.RowCount + 1;

   AGrid.Cells[1, AGrid.RowCount - 1] := Replace(sTitle, '*', ' ');
   if pre_sum <> '' then
      AGrid.Cells[2, AGrid.RowCount - 1] := FormatFloat('#,##0', To_Number(pre_sum));
   if curr_mony <> '' then
      AGrid.Cells[3, AGrid.RowCount - 1] := FormatFloat('#,##0', To_Number(curr_mony));
   if curr_sum <> '' then
      AGrid.Cells[4, AGrid.RowCount - 1] := FormatFloat('#,##0', To_Number(curr_sum));
end;

(*----------------------------------------------------------------
    함수명 : SelectMonthList
    개요   : 자금수지 월보-수입, 지출 그리드 출력
-------------------------------------------------------------------*)

procedure TGC3200S.SelectMonthList;
var
   sgdTmp: TStringGrid;
   wADOQuery: TADOQuery;
   wSDTE, wEDTE: string;
   wMDTE: string;
begin
   sgdTmp := nil;

   (* 변수 초기화 *)
   panel4.Caption := '';
   panel5.Caption := '';
   panel6.Caption := '';
   panel9.Caption := '';
   panel10.Caption := '';
   panel11.Caption := '';

   ClearStringGrid(sgd_mm1, 2);
   ClearStringGrid(sgd_mm2, 2);

   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;

   wSDTE := Replace(DateToStr(dtp_from_dte.Date), '-', '');
   wEDTE := Replace(DateToStr(dtp_to_dte.Date), '-', '');

   // 전월자료 가져오기 기준일 첫날짜를 변수에 저장. (2004-10-07)
   wMDTE := Copy(wSDTE, 1, 6) + '01';

   with wADOQuery do
   begin
      Close;
      Sql.Clear;
      SQL.Text := ' SELECT /*+ RULE */                                                                          '
         + '        ''00''        KBN,                                                                   '
         + '        C.CCD         FUNDS_CD,                                                              '
         + '        REPLICATE(''*'', 5*LEN(RTRIM(Str_replace(C.CCD,''0'','''')))-5) + RTRIM(C.CODNAME) FUNDS_NM, '
         + '        ISNULL(B.PRE_MONTH , 0)         PRE_MONTH,                                           '
         + '        ISNULL(A.CURR_MONTH, 0)         CUR_AMT,                                             '
         + '        ISNULL(B.PRE_MONTH,  0) + ISNULL(A.CURR_MONTH,0)  CUR_MONTH                          '
         + '   FROM                                                                                      '
         + '       (                                                                                     '
         + '         SELECT CCD, CODNAME, CODEGUBN, ETC                                                  '
         + '           FROM CCCODEST A                                                                   '
         + '          WHERE CODEGUBN = ''123''                                                           '
         + '            AND NOT EXISTS ( SELECT ''1''                                                    '
         + '                               FROM CCCODEST                                                 '
         + '                              WHERE CODEGUBN = A.CODEGUBN                                    '
         + '                                AND ETC = A.CCD )                                            '
         + '       )  C,                                                                                 '
         + '       (                                                                                     '
         + '         SELECT FUNDS_CD,                                                                    '
         + '                SUM(DAY_SUM) CURR_MONTH                                                      '
         + '           FROM GCMNDABT                                                                     '
         + '          WHERE FIS_DTE BETWEEN ''' + wSDTE + ''' AND ''' + wEDTE + '''                              '
         + '          GROUP BY FUNDS_CD                                                                  '
         + '       )  A,                                                                                 '
         + '       (                                                                                     '
         + '         SELECT FUNDS_CD,                                                                    '
         + '                TOT_SUM   PRE_MONTH                                                          '
         + '           FROM GCMNDABT                                                                     '
         + '          WHERE (FUNDS_CD + FIS_DTE) IN                                                      '
         + '                (SELECT FUNDS_CD + MAX(FIS_DTE)                                              '
         + '                   FROM GCMNDABT                                                             '
         + '                  WHERE FIS_DTE < ''' + wMDTE + '''                                              '
         + '                  GROUP BY FUNDS_CD)                                                         '
         + '       )  B                                                                                  '
         + '  WHERE B.FUNDS_CD =* C.CCD                                                                  '
         + '    AND A.FUNDS_CD =* C.CCD                                                                  '
         + ' UNION ALL                                                                                   '
         + ' SELECT ''99''                          KBN,                                                 '
         + '        Str_replace(C.CCD,''0'',''A'')  FUNDS_CD,                                            '
         + '        REPLICATE(''*'', 5*LEN(RTRIM(Str_replace(C.CCD,''0'','''')))-5)+RTRIM(C.CODNAME)+''계'' FUNDS_NM,   '
         + '        ISNULL(B.PRE_MONTH ,0)  PRE_MONTH,                                                   '
         + '        ISNULL(A.CURR_MONTH,0)  CUR_AMT  ,                                                   '
         + '        ISNULL(B.PRE_MONTH ,0) + ISNULL(A.CURR_MONTH,0)  CUR_MONTH                           '
         + '   FROM                                                                                      '
         + '       (                                                                                     '
         + '         SELECT CCD, CODNAME, CODEGUBN                                                       '
         + '           FROM CCCODEST A                                                                   '
         + '          WHERE CODEGUBN = ''123''                                                           '
         + '            AND CCD IN (SELECT ETC                                                           '
         + '                          FROM CCCODEST                                                      '
         + '                         WHERE CODEGUBN = A.CODEGUBN)                                        '
         + '       ) C,                                                                                  '
         + '       (                                                                                     '
         + '         SELECT FUNDS_CD,                                                                    '
         + '                SUM(DAY_SUM) CURR_MONTH                                                      '
         + '           FROM GCMNDABT                                                                     '
         + '          WHERE FIS_DTE BETWEEN ''' + wSDTE + ''' AND ''' + wEDTE + '''                              '
         + '          GROUP BY FUNDS_CD                                                                  '
         + '       )  A,                                                                                 '
         + '       (                                                                                     '
         + '         SELECT FUNDS_CD,                                                                    '
         + '                TOT_SUM   PRE_MONTH                                                          '
         + '           FROM GCMNDABT                                                                     '
         + '          WHERE (FUNDS_CD + FIS_DTE) IN (SELECT FUNDS_CD + MAX(FIS_DTE)                      '
         + '                                           FROM GCMNDABT                                     '
         + '                                          WHERE FIS_DTE < ''' + wMDTE + '''                      '
         + '                                          GROUP BY FUNDS_CD)                                 '
         + '       )  B                                                                                  '
         + '  WHERE B.FUNDS_CD =* C.CCD                                                                  '
         + '    AND A.FUNDS_CD =* C.CCD                                                                  '
         + ' UNION ALL                                                                                   '
         + ' SELECT ''00''         KBN,                                                                  '
         + '        CCD            FUNDS_CD,                                                             '
         + '        REPLICATE(''*'', 5*LEN(RTRIM(Str_Replace(CCD,''0'','''')))-5) + CODNAME  FUNDS_NM, '
         + '        0              PRE_MONTH,                                                            '
         + '        0              CUR_AMT  ,                                                            '
         + '        0              CUR_MONTH                                                             '
         + '   FROM CCCODEST A                                                                           '
         + '  WHERE CODEGUBN = ''123''                                                                   '
         + '    AND CCD IN (SELECT ETC FROM CCCODEST WHERE CODEGUBN = A.CODEGUBN )                       '
         + '  ORDER BY FUNDS_CD                                                                          ';
      Open;

      (* 월보내역이 없으면 Exit *)
      if RecordCount = 0 then
      begin
         MessageDlg('수지월보 조회자료가 없습니다.', mtWarning, [mbOK], 0);
         Exit;
      end;

      First;
      while not eof do
      begin
         if (FieldByName('FUNDS_CD').AsString = '1AAA') and (FieldByName('KBN').AsString = '99') then
         begin
            panel4.Caption := FormatFloat('#,##0', FieldByName('PRE_MONTH').AsFloat);
            panel5.Caption := FormatFloat('#,##0', FieldByName('CUR_AMT').AsFloat);
            panel6.Caption := FormatFloat('#,##0', FieldByName('CUR_MONTH').AsFloat);
         end
         else
            if (FieldByName('FUNDS_CD').AsString = '2AAA') and (FieldByName('KBN').AsString = '99') then
         begin
            panel9.Caption := FormatFloat('#,##0', FieldByName('PRE_MONTH').AsFloat);
            panel10.Caption := FormatFloat('#,##0', FieldByName('CUR_AMT').AsFloat);
            panel11.Caption := FormatFloat('#,##0', FieldByName('CUR_MONTH').AsFloat);
         end;

         if Copy(FieldByName('FUNDS_CD').AsString, 1, 1) = '1' then
            DisplayData(sgd_mm1,
               FieldByName('FUNDS_NM').AsString,
               FloatToStr(FieldByName('PRE_MONTH').AsFloat),
               FloatToStr(FieldByName('CUR_AMT').AsFloat),
               FloatToStr(FieldByName('CUR_MONTH').AsFloat))
         else
            DisplayData(sgd_mm2,
               FieldByName('FUNDS_NM').AsString,
               FloatToStr(FieldByName('PRE_MONTH').AsFloat),
               FloatToStr(FieldByName('CUR_AMT').AsFloat),
               FloatToStr(FieldByName('CUR_MONTH').AsFloat));

         Next;
      end;
   end;

   wADOQuery.Free;
end;

(*----------------------------------------------------------------
    함수명 : SelectDayList
    개요   : 자금수지 일보-수입, 지출 그리드 출력
-------------------------------------------------------------------*)

procedure TGC3200S.SelectDayList;
var
   iLp: Integer;
   wADOQuery: TADOQuery;
   wDTE: string;
begin
   ClearStringGrid(sgd_data1, 2);
   ClearStringGrid(sgd_data2, 2);
   ClearStringGrid(sgd_data3, 2);
   ClearStringGrid(sgd_data4, 2);

   pn_pre_totsum.Caption := '0';
   pn_dsum.Caption := '0';
   pn_csum.Caption := '0';
   pn_curr_totsum.Caption := '0';
   Panel12.Caption := '0';
   Panel13.Caption := '0';
   Panel14.Caption := '0';
   Panel15.Caption := '0';
   Panel16.Caption := '0';
   Panel17.Caption := '0';
   Panel18.Caption := '0';
   Panel19.Caption := '0';

   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;

   wDTE := Replace(DateToStr(dtp_from_dte.Date), '-', '');

   (* 자금수지 일보 내역 조회 - 자금종류 (상단 그리드) *)
   with wADOQuery do
   begin
      Close;
      Sql.Clear;
      SQL.Text := ' SELECT /*+ RULE */                                                              ' + #13
         + '        ''00''                          TITLE,                                   ' + #13
         + '        A.FUNDS_KND_CD                  CCD,                                     ' + #13
         + '        B.CODNAME                       FUNDS_KND_NM,                            ' + #13
         + '        ''''                            SVG_NM,                                  ' + #13
         + '        ''''                            ACCT_NM,                                 ' + #13
         + '        SUM(ISNULL(D.PRE_TOT_SUM,0))    PRE_TOTSUM,                              ' + #13
         + '        SUM(ISNULL(E.CASH_DSUM  ,0))    CASH_DSUM,                               ' + #13
         + '        SUM(ISNULL(E.CASH_CSUM  ,0))    CASH_CSUM,                               ' + #13
         + '        SUM(ISNULL(E.TRANS_DSUM ,0))    TRANS_DSUM,                              ' + #13
         + '        SUM(ISNULL(E.TRANS_CSUM ,0))    TRANS_CSUM,                              ' + #13
         + '        SUM(ISNULL(D.PRE_TOT_SUM,0) +                                            ' + #13
         + '        (ISNULL(CASH_DSUM,0)+ISNULL(TRANS_DSUM,0))-(ISNULL(CASH_CSUM,0)+ISNULL(TRANS_CSUM,0))) CURR_TOTSUM ' + #13
         + '   FROM GCMSVMBT  A , CCCODEST B,                                                ' + #13
         // 전일잔고를 구하는 Inline View + #13
      + '       (                                                                         ' + #13
         + '         SELECT FUNDS_KND_CD,                                                    ' + #13
         + '                SVG_CD,                                                          ' + #13
         + '                BNK_CD,                                                          ' + #13
         + '                SEQNO,                                                           ' + #13
         + '                (ISNULL(TOT_DSUM,0) - ISNULL(TOT_CSUM,0))   PRE_TOT_SUM          ' + #13
         + '           FROM GCMSVDYT                                                         ' + #13
         + '          WHERE ( FUNDS_KND_CD + SVG_CD + BNK_CD + SEQNO + FIS_DTE )             ' + #13
         + '             IN ( SELECT FUNDS_KND_CD + SVG_CD + BNK_CD + SEQNO + MAX(FIS_DTE)   ' + #13
         + '                    FROM GCMSVDYT                                                ' + #13
         + '                   WHERE FIS_DTE < ''' + wDTE + '''                                  ' + #13
         + '                   GROUP BY FUNDS_KND_CD, SVG_CD, BNK_CD,SEQNO )                 ' + #13
         + '       ) D,                                                                      ' + #13
         // 당일발생내역을 구하는 Inline View + #13
      + '       (                                                                         ' + #13
         + '         SELECT FUNDS_KND_CD,                                                    ' + #13
         + '                SVG_CD,                                                          ' + #13
         + '                BNK_CD,                                                          ' + #13
         + '                SEQNO,                                                           ' + #13
         + '                CASH_DSUM,                                                       ' + #13
         + '                CASH_CSUM,                                                       ' + #13
         + '                TRANS_DSUM,                                                      ' + #13
         + '                TRANS_CSUM,                                                      ' + #13
         + '                (ISNULL(TOT_DSUM,0) - ISNULL(TOT_CSUM,0)) TOT_SUM                ' + #13
         + '           FROM GCMSVDYT                                                         ' + #13
         + '          WHERE FIS_DTE = ''' + wDTE + '''                                           ' + #13
         + '       )  E                                                                      ' + #13
         + '  WHERE B.CCD          = A.FUNDS_KND_CD                                          ' + #13
         + '    AND B.CODEGUBN     = ''106''                                                 ' + #13
         + '    AND E.BNK_CD       =* A.BNK_CD                                               ' + #13
         + '    AND E.SEQNO        =* A.SEQNO                                                ' + #13
         + '    AND E.SVG_CD       =* A.SVG_CD                                               ' + #13
         + '    AND E.FUNDS_KND_CD =* A.FUNDS_KND_CD                                         ' + #13
         + '    AND D.FUNDS_KND_CD =* A.FUNDS_KND_CD                                         ' + #13
         + '    AND D.SVG_CD       =* A.SVG_CD                                               ' + #13
         + '    AND D.BNK_CD       =* A.BNK_CD                                               ' + #13
         + '    AND D.SEQNO        =* A.SEQNO                                                ' + #13
         + '    AND A.HOSPI LIKE rtrim(''' + ed_hospi.Text + ''') + ''%''                        ' + #13
         + '    AND A.SVG_CD <> '' ''                                                        ' + #13
         + '  GROUP BY A.FUNDS_KND_CD,B.CODNAME                                              ' + #13;

      SQL.Text := SQL.Text + #13
         + ' UNION ALL                                                                       ' + #13
         + ' SELECT /*+ RULE */                                                              ' + #13
         + '        ''11''                          TITLE,                                   ' + #13
         + '        B.CCD                           CCD,                                     ' + #13
         + '        B.CODNAME                       FUNDS_KND_NM,                            ' + #13
         + '        C.CODNAME                       SVG_NM,                                  ' + #13
         + '        (case A.ACCT_CD WHEN ''' + gsGIACCT_CD + ''' THEN (case E.IN_YN WHEN ''Y'' THEN A.ACCNO else '''' END) ' + #13
         + '                        else ''('' + A.ACCT_CD + '')'' END)  ACCT_NM,            ' + #13
         + '        SUM(ISNULL(D.PRE_TOT_SUM,0))    PRE_TOTSUM,                              ' + #13
         + '        SUM(ISNULL(E.CASH_DSUM  ,0))    CASH_DSUM,                               ' + #13
         + '        SUM(ISNULL(E.CASH_CSUM  ,0))    CASH_CSUM,                               ' + #13
         + '        SUM(ISNULL(E.TRANS_DSUM ,0))    TRANS_DSUM,                              ' + #13
         + '        SUM(ISNULL(E.TRANS_CSUM ,0))    TRANS_CSUM,                              ' + #13
         + '        SUM(ISNULL(D.PRE_TOT_SUM,0)                                              ' + #13
         + '                 +(ISNULL(CASH_DSUM,0) + ISNULL(TRANS_DSUM,0))                   ' + #13
         + '                 -(ISNULL(CASH_CSUM,0) + ISNULL(TRANS_CSUM,0))) CURR_TOTSUM      ' + #13
         + '   FROM GCMSVMBT  A, CCCODEST B, CCCODEST C,                                     ' + #13
         + '       (                                                                         ' + #13
         + '         SELECT FUNDS_KND_CD,                                                    ' + #13
         + '                SVG_CD,                                                          ' + #13
         + '                BNK_CD,                                                          ' + #13
         + '                SEQNO,                                                           ' + #13
         + '                ISNULL(TOT_DSUM,0) - ISNULL(TOT_CSUM,0)   PRE_TOT_SUM            ' + #13
         + '           FROM GCMSVDYT                                                         ' + #13
         + '          WHERE (FUNDS_KND_CD + SVG_CD + BNK_CD + SEQNO + FIS_DTE)               ' + #13
         + '             IN (SELECT FUNDS_KND_CD + SVG_CD + BNK_CD + SEQNO + MAX(FIS_DTE)    ' + #13
         + '                   FROM GCMSVDYT                                                 ' + #13
         + '                  WHERE FIS_DTE < ''' + wDTE + '''                                   ' + #13
         + '                  GROUP BY FUNDS_KND_CD, SVG_CD, BNK_CD,SEQNO )                  ' + #13
         + '       ) D,                                                                      ' + #13
         + '       (                                                                         ' + #13
         + '         SELECT FUNDS_KND_CD, SVG_CD, BNK_CD,SEQNO,                              ' + #13
         + '                CASH_DSUM,                                                       ' + #13
         + '                CASH_CSUM,                                                       ' + #13
         + '                TRANS_DSUM,                                                      ' + #13
         + '                TRANS_CSUM,                                                      ' + #13
         + '                (case ISNULL(CASH_DSUM,0) + ISNULL(TRANS_DSUM,0) + ISNULL(CASH_CSUM,0) + ISNULL(TRANS_CSUM,0) WHEN 0 THEN ''N'' else ''Y'' END)  IN_YN, ' + #13
         + '                (ISNULL(TOT_DSUM,0) - ISNULL(TOT_CSUM,0)) TOT_SUM                ' + #13
         + '           FROM GCMSVDYT                                                         ' + #13
         + '          WHERE FIS_DTE = ''' + wDTE + '''                                           ' + #13
         + '       )  E                                                                      ' + #13
         + '  WHERE C.CCD          = A.SVG_CD                                                ' + #13
         + '    AND C.CODEGUBN     = ''108''                                                 ' + #13
         + '    AND B.CCD          = A.FUNDS_KND_CD                                          ' + #13
         + '    AND B.CODEGUBN     = ''106''                                                 ' + #13
         + '    AND E.BNK_CD       =* A.BNK_CD                                               ' + #13
         + '    AND E.SEQNO        =* A.SEQNO                                                ' + #13
         + '    AND E.SVG_CD       =* A.SVG_CD                                               ' + #13
         + '    AND E.FUNDS_KND_CD =* A.FUNDS_KND_CD                                         ' + #13
         + '    AND D.FUNDS_KND_CD =* A.FUNDS_KND_CD                                         ' + #13
         + '    AND D.SVG_CD       =* A.SVG_CD                                               ' + #13
         + '    AND D.BNK_CD       =* A.BNK_CD                                               ' + #13
         + '    AND D.SEQNO        =* A.SEQNO                                                ' + #13
         + '    AND A.HOSPI LIKE rtrim(''' + ed_hospi.Text + ''') + ''%''                        ' + #13
         + '    AND A.FUNDS_KND_CD <> ''5''                                                  ' + #13
         + '  GROUP BY B.CCD,B.CODNAME, A.SVG_CD, C.CODNAME,                                 ' + #13
         + '           A.ACCT_CD, (case A.ACCT_CD WHEN ''' + gsGIACCT_CD + ''' THEN (case E.IN_YN WHEN ''Y'' THEN A.ACCNO else '''' END) ' + #13
         + '                                      else ''('' + A.ACCT_CD + '')'' END)        ' + #13;
      // 자금종류 : 퇴직보험금

      SQL.Text := SQL.Text + #13
         + ' UNION                                                                           ' + #13
         + ' SELECT /*+ RULE */                                                              ' + #13
         + '        ''12''                          TITLE,                                   ' + #13
         + '        A.FUNDS_KND_CD                  CCD,                                     ' + #13
         + '        B.CODNAME                       FUNDS_KND_NM,                            ' + #13
         + '        C.CODNAME                       SVG_NM,                                  ' + #13
         + '        (case A.ACCT_CD WHEN ''' + gsGIACCT_CD + ''' THEN (case E.IN_YN WHEN ''Y'' THEN A.ACCNO else '''' END) ' + #13
         + '                       else ''('' + A.ACCT_CD + '')'' END)  ACCT_NM,             ' + #13
         + '        SUM(ISNULL(D.PRE_TOT_SUM,0))    PRE_TOTSUM,                              ' + #13
         + '        SUM(ISNULL(E.CASH_DSUM  ,0))    CASH_DSUM,                               ' + #13
         + '        SUM(ISNULL(E.CASH_CSUM  ,0))    CASH_CSUM,                               ' + #13
         + '        SUM(ISNULL(E.TRANS_DSUM ,0))    TRANS_DSUM,                              ' + #13
         + '        SUM(ISNULL(E.TRANS_CSUM ,0))    TRANS_CSUM,                              ' + #13
         + '        SUM(ISNULL(D.PRE_TOT_SUM,0)                                              ' + #13
         + '                +(ISNULL(CASH_DSUM,0) + ISNULL(TRANS_DSUM,0))                    ' + #13
         + '                -(ISNULL(CASH_CSUM,0) + ISNULL(TRANS_CSUM,0))) CURR_TOTSUM       ' + #13
         + '   FROM GCMSVMBT  A, CCCODEST B, CCCODEST C,                                     ' + #13
         + '       (                                                                         ' + #13
         + '         SELECT FUNDS_KND_CD,                                                    ' + #13
         + '                SVG_CD,                                                          ' + #13
         + '                BNK_CD,                                                          ' + #13
         + '                SEQNO,                                                           ' + #13
         + '                (ISNULL(TOT_DSUM,0) - ISNULL(TOT_CSUM,0))   PRE_TOT_SUM          ' + #13
         + '           FROM GCMSVDYT                                                         ' + #13
         + '          WHERE (FUNDS_KND_CD + SVG_CD + BNK_CD + SEQNO + FIS_DTE)               ' + #13
         + '             IN (SELECT FUNDS_KND_CD + SVG_CD + BNK_CD + SEQNO + MAX(FIS_DTE)    ' + #13
         + '                   FROM GCMSVDYT                                                 ' + #13
         + '                  WHERE FIS_DTE < ''' + wDTE + '''                                   ' + #13
         + '                  GROUP BY FUNDS_KND_CD, SVG_CD, BNK_CD,SEQNO )                  ' + #13
         + '       ) D,                                                                      ' + #13
         + '       (                                                                         ' + #13
         + '         SELECT FUNDS_KND_CD,                                                    ' + #13
         + '                SVG_CD,                                                          ' + #13
         + '                BNK_CD,                                                          ' + #13
         + '                SEQNO,                                                           ' + #13
         + '                CASH_DSUM,                                                       ' + #13
         + '                CASH_CSUM,                                                       ' + #13
         + '                TRANS_DSUM,                                                      ' + #13
         + '                TRANS_CSUM,                                                      ' + #13
         + '                (case ISNULL(CASH_DSUM,0) + ISNULL(TRANS_DSUM,0) + ISNULL(CASH_CSUM,0) + ISNULL(TRANS_CSUM,0) WHEN 0 THEN ''N'' else ''Y'' END) IN_YN, ' + #13
         + '                (ISNULL(TOT_DSUM,0) - ISNULL(TOT_CSUM,0)) TOT_SUM                ' + #13
         + '           FROM GCMSVDYT                                                         ' + #13
         + '          WHERE FIS_DTE = ''' + wDTE + '''                                           ' + #13
         + '       )  E                                                                      ' + #13
         + '  WHERE C.CCD          = A.SVG_CD                                                ' + #13
         + '    AND C.CODEGUBN     = ''108''                                                 ' + #13
         + '    AND B.CCD          = A.FUNDS_KND_CD                                          ' + #13
         + '    AND B.CODEGUBN     = ''106''                                                 ' + #13
         + '    AND E.BNK_CD       =* A.BNK_CD                                               ' + #13
         + '    AND E.SEQNO        =* A.SEQNO                                                ' + #13
         + '    AND E.SVG_CD       =* A.SVG_CD                                               ' + #13
         + '    AND E.FUNDS_KND_CD =* A.FUNDS_KND_CD                                         ' + #13
         + '    AND D.FUNDS_KND_CD =* A.FUNDS_KND_CD                                         ' + #13
         + '    AND D.SVG_CD       =* A.SVG_CD                                               ' + #13
         + '    AND D.BNK_CD       =* A.BNK_CD                                               ' + #13
         + '    AND D.SEQNO        =* A.SEQNO                                                ' + #13
         + '    AND A.HOSPI LIKE rtrim(''' + ed_hospi.Text + ''') + ''%''                        ' + #13
         + '    AND A.FUNDS_KND_CD = ''5''                                                   ' + #13
         + '  GROUP BY A.FUNDS_KND_CD,B.CODNAME, A.SVG_CD, C.CODNAME,                        ' + #13
         + '           A.ACCT_CD, (case A.ACCT_CD WHEN ''' + gsGIACCT_CD + ''' THEN (case E.IN_YN WHEN ''Y'' THEN A.ACCNO else '''' END)  ' + #13
         + '                                      else ''('' + A.ACCT_CD + '')'' END)        ' + #13;

      SQL.Text := SQL.Text + #13
         + 'UNION ALL                                                                        ' + #13
         + ' SELECT /*+ RULE */                                                              ' + #13
         + '        ''13''                            TITLE,                                 ' + #13
         + '        B.CCD                             CCD,                                   ' + #13
         + '        B.CODNAME                         FUNDS_KND_NM,                          ' + #13
         + '        C.CODNAME                         SVG_NM,                                ' + #13
         + '        (case A.ACCT_CD WHEN ''' + gsGIACCT_CD + ''' THEN (case E.IN_YN WHEN ''Y'' THEN A.ACCNO else '''' END) ' + #13
         + '                        else ''('' + A.ACCT_CD + '')'' END)  ACCT_NM,            ' + #13
         + '        SUM(ISNULL(D.PRE_TOT_SUM,0))      PRE_TOTSUM,                            ' + #13
         + '        SUM(ISNULL(E.CASH_DSUM  ,0))      CASH_DSUM,                             ' + #13
         + '        SUM(ISNULL(E.CASH_CSUM  ,0))      CASH_CSUM,                             ' + #13
         + '        SUM(ISNULL(E.TRANS_DSUM ,0))      TRANS_DSUM,                            ' + #13
         + '        SUM(ISNULL(E.TRANS_CSUM ,0))      TRANS_CSUM,                            ' + #13
         + '        SUM(ISNULL(D.PRE_TOT_SUM,0)                                              ' + #13
         + '                 +(ISNULL(CASH_DSUM,0) + ISNULL(TRANS_DSUM,0))                   ' + #13
         + '                 -(ISNULL(CASH_CSUM,0) + ISNULL(TRANS_CSUM,0))) CURR_TOTSUM      ' + #13
         + '   FROM GCMSVMBT  A, CCCODEST B, CCCODEST C,                                     ' + #13
         + '       (                                                                         ' + #13
         + '         SELECT FUNDS_KND_CD,                                                    ' + #13
         + '                SVG_CD,                                                          ' + #13
         + '                BNK_CD,                                                          ' + #13
         + '                SEQNO,                                                           ' + #13
         + '                (ISNULL(TOT_DSUM,0) - ISNULL(TOT_CSUM,0))   PRE_TOT_SUM          ' + #13
         + '           FROM GCMSVDYT                                                         ' + #13
         + '          WHERE (FUNDS_KND_CD + SVG_CD + BNK_CD + SEQNO + FIS_DTE)               ' + #13
         + '             IN ( SELECT FUNDS_KND_CD + SVG_CD + BNK_CD + SEQNO + MAX(FIS_DTE)   ' + #13
         + '                    FROM GCMSVDYT                                                ' + #13
         + '                   WHERE FIS_DTE < ''' + wDTE + '''                                  ' + #13
         + '                   GROUP BY FUNDS_KND_CD, SVG_CD, BNK_CD,SEQNO )                 ' + #13
         + '       ) D,                                                                      ' + #13
         + '       (                                                                         ' + #13
         + '         SELECT FUNDS_KND_CD,                                                    ' + #13
         + '                SVG_CD,                                                          ' + #13
         + '                BNK_CD,                                                          ' + #13
         + '                SEQNO,                                                           ' + #13
         + '                CASH_DSUM,                                                       ' + #13
         + '                CASH_CSUM,                                                       ' + #13
         + '                TRANS_DSUM,                                                      ' + #13
         + '                TRANS_CSUM,                                                      ' + #13
         + '                (case ISNULL(CASH_DSUM,0) + ISNULL(TRANS_DSUM,0) + ISNULL(CASH_CSUM,0) + ISNULL(TRANS_CSUM,0) WHEN 0 THEN ''N'' else ''Y'' END)  IN_YN, ' + #13
         + '                (ISNULL(TOT_DSUM,0) - ISNULL(TOT_CSUM,0)) TOT_SUM                ' + #13
         + '           FROM GCMSVDYT                                                         ' + #13
         + '          WHERE FIS_DTE = ''' + wDTE + '''                                           ' + #13
         + '       )  E                                                                      ' + #13
         + '  WHERE C.CCD          = A.SVG_CD                                                ' + #13
         + '    AND C.CODEGUBN     = ''108''                                                 ' + #13
         + '    AND B.CCD          = A.FUNDS_KND_CD                                          ' + #13
         + '    AND B.CODEGUBN     = ''106''                                                 ' + #13
         + '    AND E.BNK_CD       =* A.BNK_CD                                               ' + #13
         + '    AND E.SEQNO        =* A.SEQNO                                                ' + #13
         + '    AND E.SVG_CD       =* A.SVG_CD                                               ' + #13
         + '    AND E.FUNDS_KND_CD =* A.FUNDS_KND_CD                                         ' + #13
         + '    AND D.FUNDS_KND_CD =* A.FUNDS_KND_CD                                         ' + #13
         + '    AND D.SVG_CD       =* A.SVG_CD                                               ' + #13
         + '    AND D.BNK_CD       =* A.BNK_CD                                               ' + #13
         + '    AND D.SEQNO        =* A.SEQNO                                                ' + #13
         + '    AND A.HOSPI LIKE rtrim(''' + ed_hospi.Text + ''') + ''%''                        ' + #13
         + '  GROUP BY B.CCD,B.CODNAME, A.SVG_CD, C.CODNAME,                                 ' + #13
         + '           A.ACCT_CD, (case A.ACCT_CD WHEN ''' + gsGIACCT_CD + ''' THEN (case E.IN_YN WHEN ''Y'' THEN A.ACCNO else '''' END) ' + #13
         + '                                     else ''('' + A.ACCT_CD + '')'' END)         ' + #13
         + '  ORDER BY 1, 2, 3, 4                                                            ' + #13;

      SQLWriter(wADOQuery);

      Open;
      First;

      if RecordCount = 0 then
      begin
         MessageDlg('수지일보 조회자료가 없습니다.', mtWarning, [mbOK], 0);
         Exit;
      end
      else
      begin
         while not eof do
         begin
            if FieldByName('TITLE').AsString = '00' then
            begin
               with sgd_data1 do
               begin
                  if Cells[1, RowCount - 1] <> '' then
                     RowCount := RowCount + 1;

                  Cells[1, RowCount - 1] := FieldByName('FUNDS_KND_NM').AsString;
                  Cells[2, RowCount - 1] := FormatFloat('#,##0', FieldByName('PRE_TOTSUM').AsFloat);
                  Cells[3, RowCount - 1] := FormatFloat('#,##0', FieldByName('CASH_DSUM').AsFloat);
                  Cells[4, RowCount - 1] := FormatFloat('#,##0', FieldByName('CASH_CSUM').AsFloat);
                  Cells[5, RowCount - 1] := FormatFloat('#,##0', FieldByName('CURR_TOTSUM').AsFloat);
                  pn_pre_totsum.Caption := FormatFloat('#,##0', To_Number(pn_pre_totsum.Caption) + FieldByName('PRE_TOTSUM').AsFloat);
                  pn_dsum.Caption := FormatFloat('#,##0', To_Number(pn_dsum.Caption) + FieldByName('CASH_DSUM').AsFloat);
                  pn_csum.Caption := FormatFloat('#,##0', To_Number(pn_csum.Caption) + FieldByName('CASH_CSUM').AsFloat);
                  pn_curr_totsum.Caption := FormatFloat('#,##0', To_Number(pn_curr_totsum.Caption) + FieldByName('CURR_TOTSUM').AsFloat);
               end;
            end
            else
               if FieldByName('TITLE').AsString = '11' then
            begin
               (* RPC조회된 내용을 한 Record를 수입.대체로 나뉘어 2줄로 출력해야 함..
                 따라서 그리드RowCount는 타이틀행수 + 총 RecordCount(변수 rc) *2 *)
               (* 수입항목 과 대체 항목으로 나누어 찍음 *)
               with sgd_data2 do
               begin

                  (*  금액이 다 null인것은 제외 *)
                  if (FieldByName('PRE_TOTSUM').AsFloat = 0) and
                     (FieldByName('CASH_DSUM').AsFloat = 0) and
                     (FieldByName('CASH_CSUM').AsFloat = 0) and
                     (FieldByName('TRANS_DSUM').AsFloat = 0) and
                     (FieldByName('TRANS_CSUM').AsFloat = 0) and
                     (FieldByName('CURR_TOTSUM').AsFloat = 0) then
                  begin
                     Next;
                     Continue;
                  end;

                  if Cells[1, RowCount - 1] <> '' then
                     RowCount := RowCount + 1;

                  Cells[1, RowCount - 1] := FieldByName('FUNDS_KND_NM').AsString;
                  Cells[2, RowCount - 1] := FieldByName('SVG_NM').AsString + '   ' + FieldByName('ACCT_NM').AsString;
                  Cells[3, RowCount - 1] := '수';
                  if FieldByName('PRE_TOTSUM').AsFloat <> 0 then
                     Cells[4, RowCount - 1] := FormatFloat('#,##0', FieldByName('PRE_TOTSUM').AsFloat);
                  if FieldByName('CASH_DSUM').AsFloat <> 0 then
                     Cells[5, RowCount - 1] := FormatFloat('#,##0', FieldByName('CASH_DSUM').AsFloat);
                  if FieldByName('CASH_CSUM').AsFloat <> 0 then
                     Cells[6, RowCount - 1] := FormatFloat('#,##0', FieldByName('CASH_CSUM').AsFloat);
                  if FieldByName('CURR_TOTSUM').AsFloat <> 0 then
                     Cells[7, RowCount - 1] := FormatFloat('#,##0', FieldByName('CURR_TOTSUM').AsFloat);

                  if Cells[1, RowCount - 1] <> '' then
                     RowCount := RowCount + 1;
                  Cells[1, RowCount - 1] := FieldByName('FUNDS_KND_NM').AsString;
                  Cells[2, RowCount - 1] := FieldByName('SVG_NM').AsString + '   ' + FieldByName('ACCT_NM').AsString;
                  Cells[3, RowCount - 1] := '대';
                  if FieldByName('TRANS_DSUM').AsFloat <> 0 then
                     Cells[5, RowCount - 1] := '(' + FormatFloat('#,##0', FieldByName('TRANS_DSUM').AsFloat) + ')';
                  if FieldByName('TRANS_CSUM').AsFloat <> 0 then
                     Cells[6, RowCount - 1] := '(' + FormatFloat('#,##0', FieldByName('TRANS_CSUM').AsFloat) + ')';

                  Panel12.Caption := FormatFloat('#,##0', To_Number(Panel12.Caption) + FieldByName('PRE_TOTSUM').AsFloat);
                  Panel13.Caption := FormatFloat('#,##0', To_Number(Panel13.Caption) + FieldByName('CASH_DSUM').AsFloat);
                  Panel14.Caption := FormatFloat('#,##0', To_Number(Panel14.Caption) + FieldByName('CASH_CSUM').AsFloat);
                  Panel15.Caption := FormatFloat('#,##0', To_Number(Panel15.Caption) + FieldByName('CURR_TOTSUM').AsFloat);
               end;
            end
            else
               if FieldByName('TITLE').AsString = '12' then
            begin
               (* RPC조회된 내용을 한 Record를 수입.대체로 나뉘어 2줄로 출력해야 함..
                 따라서 그리드RowCount는 타이틀행수 + 총 RecordCount(변수 rc) *2 *)
               (* 수입항목 과 대체 항목으로 나누어 찍음 *)
               with sgd_data3 do
               begin

                  (*  금액이 다 null인것은 제외 *)
                  if (FieldByName('PRE_TOTSUM').AsFloat = 0) and
                     (FieldByName('CASH_DSUM').AsFloat = 0) and
                     (FieldByName('CASH_CSUM').AsFloat = 0) and
                     (FieldByName('TRANS_DSUM').AsFloat = 0) and
                     (FieldByName('TRANS_CSUM').AsFloat = 0) and
                     (FieldByName('CURR_TOTSUM').AsFloat = 0) then
                  begin
                     Next;
                     Continue;
                  end;

                  if Cells[1, RowCount - 1] <> '' then
                     RowCount := RowCount + 1;

                  Cells[1, RowCount - 1] := FieldByName('FUNDS_KND_NM').AsString;
                  Cells[2, RowCount - 1] := FieldByName('SVG_NM').AsString + '   ' + FieldByName('ACCT_NM').AsString;
                  Cells[3, RowCount - 1] := '수';
                  if FieldByName('PRE_TOTSUM').AsFloat <> 0 then
                     Cells[4, RowCount - 1] := FormatFloat('#,##0', FieldByName('PRE_TOTSUM').AsFloat);
                  if FieldByName('CASH_DSUM').AsFloat <> 0 then
                     Cells[5, RowCount - 1] := FormatFloat('#,##0', FieldByName('CASH_DSUM').AsFloat);
                  if FieldByName('CASH_CSUM').AsFloat <> 0 then
                     Cells[6, RowCount - 1] := FormatFloat('#,##0', FieldByName('CASH_CSUM').AsFloat);
                  if FieldByName('CURR_TOTSUM').AsFloat <> 0 then
                     Cells[7, RowCount - 1] := FormatFloat('#,##0', FieldByName('CURR_TOTSUM').AsFloat);

                  if Cells[1, RowCount - 1] <> '' then
                     RowCount := RowCount + 1;
                  Cells[1, RowCount - 1] := FieldByName('FUNDS_KND_NM').AsString;
                  Cells[2, RowCount - 1] := FieldByName('SVG_NM').AsString + '   ' + FieldByName('ACCT_NM').AsString;
                  Cells[3, RowCount - 1] := '대';
                  if FieldByName('TRANS_DSUM').AsFloat <> 0 then
                     Cells[5, RowCount - 1] := '(' + FormatFloat('#,##0', FieldByName('TRANS_DSUM').AsFloat) + ')';
                  if FieldByName('TRANS_CSUM').AsFloat <> 0 then
                     Cells[6, RowCount - 1] := '(' + FormatFloat('#,##0', FieldByName('TRANS_CSUM').AsFloat) + ')';

                  Panel16.Caption := FormatFloat('#,##0', To_Number(Panel16.Caption) + FieldByName('PRE_TOTSUM').AsFloat);
                  Panel17.Caption := FormatFloat('#,##0', To_Number(Panel17.Caption) + FieldByName('CASH_DSUM').AsFloat);
                  Panel18.Caption := FormatFloat('#,##0', To_Number(Panel18.Caption) + FieldByName('CASH_CSUM').AsFloat);
                  Panel19.Caption := FormatFloat('#,##0', To_Number(Panel19.Caption) + FieldByName('CURR_TOTSUM').AsFloat);
               end;
            end
            else
               if FieldByName('TITLE').AsString = '13' then
            begin
               (* RPC조회된 내용을 한 Record를 수입.대체로 나뉘어 2줄로 출력해야 함..
                 따라서 그리드RowCount는 타이틀행수 + 총 RecordCount(변수 rc) *2 *)
               (* 수입항목 과 대체 항목으로 나누어 찍음 *)
               with sgd_data4 do
               begin
                  (*  금액이 다 null인것은 제외 *)
                  if (FieldByName('PRE_TOTSUM').AsFloat = 0) and
                     (FieldByName('CASH_DSUM').AsFloat = 0) and
                     (FieldByName('CASH_CSUM').AsFloat = 0) and
                     (FieldByName('TRANS_DSUM').AsFloat = 0) and
                     (FieldByName('TRANS_CSUM').AsFloat = 0) and
                     (FieldByName('CURR_TOTSUM').AsFloat = 0) then
                  begin
                     Next;
                     Continue;
                  end;

                  if Cells[1, RowCount - 1] <> '' then
                     RowCount := RowCount + 1;

                  Cells[1, RowCount - 1] := FieldByName('FUNDS_KND_NM').AsString;
                  Cells[2, RowCount - 1] := FieldByName('SVG_NM').AsString + '   ' + FieldByName('ACCT_NM').AsString;
                  Cells[3, RowCount - 1] := '수';
                  if FieldByName('PRE_TOTSUM').AsFloat <> 0 then
                     Cells[4, RowCount - 1] := FormatFloat('#,##0', FieldByName('PRE_TOTSUM').AsFloat);
                  if FieldByName('CASH_DSUM').AsFloat <> 0 then
                     Cells[5, RowCount - 1] := FormatFloat('#,##0', FieldByName('CASH_DSUM').AsFloat);
                  if FieldByName('CASH_CSUM').AsFloat <> 0 then
                     Cells[6, RowCount - 1] := FormatFloat('#,##0', FieldByName('CASH_CSUM').AsFloat);
                  if FieldByName('CURR_TOTSUM').AsFloat <> 0 then
                     Cells[7, RowCount - 1] := FormatFloat('#,##0', FieldByName('CURR_TOTSUM').AsFloat);

                  if Cells[1, RowCount - 1] <> '' then
                     RowCount := RowCount + 1;
                  Cells[1, RowCount - 1] := FieldByName('FUNDS_KND_NM').AsString;
                  Cells[2, RowCount - 1] := FieldByName('SVG_NM').AsString + '   ' + FieldByName('ACCT_NM').AsString;
                  Cells[3, RowCount - 1] := '대';
                  if FieldByName('TRANS_DSUM').AsFloat <> 0 then
                     Cells[5, RowCount - 1] := '(' + FormatFloat('#,##0', FieldByName('TRANS_DSUM').AsFloat) + ')';
                  if FieldByName('TRANS_CSUM').AsFloat <> 0 then
                     Cells[6, RowCount - 1] := '(' + FormatFloat('#,##0', FieldByName('TRANS_CSUM').AsFloat) + ')';

                  {
                              Panel16.Caption  := FormatFloat('#,##0', To_Number(Panel16.Caption) + FieldByName('PRE_TOTSUM').AsFloat);
                              Panel17.Caption  := FormatFloat('#,##0', To_Number(Panel17.Caption) + FieldByName('CASH_DSUM').AsFloat);
                              Panel18.Caption  := FormatFloat('#,##0', To_Number(Panel18.Caption) + FieldByName('CASH_CSUM').AsFloat);
                              Panel19.Caption  := FormatFloat('#,##0', To_Number(Panel19.Caption) + FieldByName('CURR_TOTSUM').AsFloat);
                             }
               end;
            end;

            Inc(iLp);
            Next;
         end;
      end;
   end;
end;

procedure TGC3200S.sgd_data2DrawCell(Sender: TObject; Col, Row: Integer;
   Rect: TRect; State: TGridDrawState);
var
   TW: integer;
begin
   (* 컬럼들의 left, center, right 정렬하기 *)
   with sgd_data2.Canvas do
   begin
      FillRect(Rect);
      TW := TextWidth(sgd_data2.Cells[Col, Row]);

      if Row = 0 then                             //title행은 중앙 정렬
         TextOut((Rect.Left + Rect.Right - TW) div 2, Rect.Top + 2, sgd_data2.Cells[Col, Row])
      else
      begin
         if Col in [4, 5, 6, 7] then              //금액란은 오른쪽정렬
            TextOut(Rect.Right - TW - 2, Rect.Top + 2, sgd_data2.Cells[Col, Row])
         else                                     //그외는 왼쪽정렬
            TextOut(Rect.Left + 2, Rect.Top + 2, sgd_data2.Cells[Col, Row]);
      end;
   end;

end;

procedure TGC3200S.sgd_data1DrawCell(Sender: TObject; Col, Row: Integer;
   Rect: TRect; State: TGridDrawState);
var
   TW: integer;
begin
   (* 컬럼들의 left, center, right 정렬하기 *)
   with sgd_data1.Canvas do
   begin
      FillRect(Rect);
      TW := TextWidth(sgd_data1.Cells[Col, Row]);

      if Row = 0 then                             //title행은 중앙 정렬
         TextOut((Rect.Left + Rect.Right - TW) div 2, Rect.Top + 2, sgd_data1.Cells[Col, Row])
      else
      begin
         if Col in [2, 3, 4, 5] then              //금액란은 오른쪽정렬
            TextOut(Rect.Right - TW - 2, Rect.Top + 2, sgd_data1.Cells[Col, Row])
         else                                     //그외는 왼쪽정렬
            TextOut(Rect.Left + 2, Rect.Top + 2, sgd_data1.Cells[Col, Row]);
      end;
   end;
end;

procedure TGC3200S.ed_hospiChange(Sender: TObject);
var
   i: Integer;
begin
   (*조회된 내용이 있으면 그리드 Clear *)
   if sgd_data1.Cells[1, 1] <> '' then
   begin
      ClearStringGrid(sgd_data1, 2);
      ClearStringGrid(sgd_data2, 2);
      ClearStringGrid(sgd_mm1, 2);
      ClearStringGrid(sgd_mm2, 2);
      pn_pre_totsum.Caption := '0';
      pn_dsum.Caption := '0';
      pn_csum.Caption := '0';
      pn_curr_totsum.Caption := '0';
      Panel12.Caption := '0';
      Panel13.Caption := '0';
      Panel14.Caption := '0';
      Panel15.Caption := '0';
      Panel16.Caption := '0';
      Panel17.Caption := '0';
      Panel18.Caption := '0';
      Panel19.Caption := '0';
   end;

   combx_hospi.ItemIndex := -1;
   //계정과목 표시
   for i := 0 to combx_hospi.Items.Count - 1 do
   begin
      if Trim(ed_hospi.Text) = Trim(Copy(combx_hospi.Items.Strings[i], 51, 10)) then
      begin
         combx_hospi.ItemIndex := i;
         break;
      end;
   end;
end;

procedure TGC3200S.combx_hospiChange(Sender: TObject);
begin
   ed_hospi.Text := Trim(Copy(combx_hospi.Text, 51, 10));
end;

procedure TGC3200S.bbt_exitClick(Sender: TObject);
begin
   Close;
end;

procedure TGC3200S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TGC3200S.bbt_printDDClick(Sender: TObject);
var
   wSDTE, wEDTE: string;
begin
   Screen.Cursor := crHourGlass;
   if Sender = bbt_print then
   begin
      (* 자금수지일보 출력-*)
      GC3200R4 := TGC3200R4.Create(Application);
      with GC3200R4 do
      begin
         qrme_term.Lines.Clear;
         qrme_term.Lines.Text := Copy(DateToStr(dtp_to_dte.Date), 1, 4) + '년' +
            Copy(DateToStr(dtp_to_dte.Date), 6, 2) + '월' +
            Copy(DateToStr(dtp_to_dte.Date), 9, 2) + '일';
         qrlbl_hospi.Caption := Copy(combx_hospi.Text, 1, 50);
         Screen.Cursor := crDefault;
         QuickRep1.PreViewModal;
         GC3200R4 := nil;
         Free;
      end;
   end
   else
      if Sender = bbt_printDD then
   begin
      (* 자금수지일보 출력-*)
      GC3200R1 := TGC3200R1.Create(Application);
      with GC3200R1 do
      begin
         qrme_term.Lines.Clear;
         qrme_term.Lines.Text := Copy(DateToStr(dtp_to_dte.Date), 1, 4) + '년' +
            Copy(DateToStr(dtp_to_dte.Date), 6, 2) + '월' +
            Copy(DateToStr(dtp_to_dte.Date), 9, 2) + '일';
         qrlbl_hospi.Caption := Copy(combx_hospi.Text, 1, 50);
         Screen.Cursor := crDefault;
         QuickRep1.PreViewModal;
         GC3200R1 := nil;
         Free;
      end;
   end
   else
      if Sender = bbt_printMM1 then
   begin
      (* 자금수지월보 출력 *)
      GC3200R2 := TGC3200R2.Create(Application);
      with GC3200R2 do
      begin
         qrme_term.Lines.Clear;
         qrme_term.Lines.Text := Copy(DateToStr(dtp_from_dte.Date), 1, 4) + '년' +
            Copy(DateToStr(dtp_from_dte.Date), 6, 2) + '월' +
            Copy(DateToStr(dtp_from_dte.Date), 9, 2) + '일' + '-' +
            Copy(DateToStr(dtp_to_dte.Date), 1, 4) + '년' +
            Copy(DateToStr(dtp_to_dte.Date), 6, 2) + '월' +
            Copy(DateToStr(dtp_to_dte.Date), 9, 2) + '일';
         qrlbl_hospi.Caption := Copy(combx_hospi.Text, 1, 50);
         Screen.Cursor := crDefault;
         QuickRep1.PreViewModal;
         GC3200R2 := nil;
         Free;
      end;
   end
   else
      if Sender = bbt_printMM2 then
   begin
      (* 자금수지월보 출력-상세내역 *)
      GC3200R3 := TGC3200R3.Create(Application);
      with GC3200R3 do
      begin
         qrme_term.Lines.Clear;
         qrme_term.Lines.Text := Copy(DateToStr(dtp_from_dte.Date), 1, 4) + '년' +
            Copy(DateToStr(dtp_from_dte.Date), 6, 2) + '월' +
            Copy(DateToStr(dtp_from_dte.Date), 9, 2) + '일' + '-' +
            Copy(DateToStr(dtp_to_dte.Date), 1, 4) + '년' +
            Copy(DateToStr(dtp_to_dte.Date), 6, 2) + '월' +
            Copy(DateToStr(dtp_to_dte.Date), 9, 2) + '일';
         qrlbl_hospi.Caption := Copy(combx_hospi.Text, 1, 50);

         wSDTE := Replace(DateToStr(dtp_from_dte.Date), '-', '');
         wEDTE := Replace(DateToStr(dtp_to_dte.Date), '-', '');

         with CDSet1 do
         begin
            Close;
            Sql.Clear;
            SQL.Text := ' SELECT A.FIS_DTE                                                     FIS_DTE,                  '
               + '        (case (case A.SLP_CD WHEN ''5'' THEN ISNULL(A.C_MONY,0)                                 '
               + '                             WHEN ''2'' THEN ISNULL(A.D_MONY,0) END)                            '
               + '               WHEN 0 THEN B.D_MONY_CD else B.C_MONY_CD END)          FUNDS_CD,                 '
               + '        (case (case A.SLP_CD WHEN ''5'' THEN ISNULL(A.C_MONY,0)                                 '
               + '                             WHEN ''2'' THEN ISNULL(A.D_MONY,0) END)                            '
               + '               WHEN 0 THEN B.D_MONY_CD + '' '' + B.D_MONY_NM                                    '
               + '                      else B.C_MONY_CD + '' '' + B.C_MONY_NM END)     FUNDS_NM,                 '
               + '        A.D_MONY                                                      D_MONY,                   '
               + '        A.C_MONY                                                      C_MONY,                   '
               + '        D.DELAY_MONY                                                  DELAY_MONY,               '
               + '        (case A.SLP_CD WHEN ''5'' THEN ISNULL(A.C_MONY,0) - ISNULL(A.D_MONY,0)                  '
               + '                       WHEN ''2'' THEN ISNULL(A.D_MONY,0) - ISNULL(A.C_MONY,0) END)             '
               + '                     - ISNULL(D.DELAY_MONY,0)                         FUNDS_MONY,               '
               + '        (A.SLP_CD + ''-'' + A.BIL_NO)                                 SLPNO,                    '
               + '        B.ACCT_CD                                                     ACCT_CD ,                 '
               + '        B.ACCT_NM                                                     ACCT_NM                   '
               + '   FROM                                                                                         '
               + '       (                                                                                        '
               + '          SELECT AA.ACCT_CD         ACCT_CD,                                                    '
               + '                 AA.ACCT_NM         ACCT_NM,                                                    '
               + '                 AA.D_MONY_CD       D_MONY_CD,                                                  '
               + '                 BB.CODNAME         D_MONY_NM,                                                  '
               + '                 AA.C_MONY_CD       C_MONY_CD,                                                  '
               + '                 CC.CODNAME         C_MONY_NM                                                   '
               + '            FROM GCCACCTT AA,                                                                   '
               + '               ( SELECT CCD, CODNAME                                                            '
               + '                   FROM CCCODEST                                                                '
               + '                  WHERE CODEGUBN = ''123'') BB,                                                 '
               + '               ( SELECT CCD, CODNAME                                                            '
               + '                   FROM CCCODEST                                                                '
               + '                  WHERE CODEGUBN = ''123'') CC                                                  '
               + '           WHERE AA.D_MONY_CD *= BB.CCD                                                         '
               + '             AND AA.C_MONY_CD *= CC.CCD                                                         '
               + '             AND AA.IN_ACCT_YN = ''Y''                                                          '
               + '       ) B,                                                                                     '
               + '       (                                                                                        '
               + '          SELECT AA.FIS_DTE, AA.SLP_CD, AA.BIL_NO,  MAX(AA.ROWNO) ROWNO, BB.C_MONY DELAY_MONY   '
               + '            FROM                                                                                '
               + '                 (  SELECT FIS_DTE, SLP_CD, BIL_NO, ROWNO, D_MONY, ACCT_CD,  VENDOR             '
               + '                      FROM GCSLIPFT A                                                           '
               + '                     WHERE FIS_DTE BETWEEN ''' + wSDTE + ''' AND ''' + wEDTE + '''                      '
               + '                       AND ACCT_CD NOT IN (''612992'',''' + gsGIACCT_CD + ''')                      '
               + '                       AND SLP_CD  = ''2''  )  AA,                                              '
               + '                 (  SELECT FIS_DTE, SLP_CD, BIL_NO,  ROWNO, C_MONY, ACCT_CD,  VENDOR            '
               + '                      FROM GCSLIPFT                                                             '
               + '                     WHERE FIS_DTE BETWEEN ''' + wSDTE + ''' AND ''' + wEDTE + '''                      '
               + '                       AND ACCT_CD = ''612992''                                                  '
               + '                       AND SLP_CD  = ''2'' )  BB                                                '
               + '           WHERE AA.FIS_DTE    = BB.FIS_DTE                                                     '
               + '             AND AA.BIL_NO     = BB.BIL_NO                                                      '
               + '             AND AA.SLP_CD     = BB.SLP_CD                                                      '
               + '             AND AA.VENDOR     = BB.VENDOR                                                      '
               + '             AND AA.ROWNO      < BB.ROWNO                                                       '
               + '           GROUP BY AA.FIS_DTE, AA.SLP_CD, AA.BIL_NO, BB.ROWNO, BB.C_MONY                       '
               + '       ) D,                                                                                     '
               + '         GCSLIPFT A                                                                             '
               + '  WHERE A.FIS_DTE BETWEEN ''' + wSDTE + ''' AND ''' + wEDTE + '''                                       '
               + '    AND A.SLP_CD IN (''2'',''5'')                                                               '
               + '    AND ( ( (A.SLP_CD = ''2'') AND (A.ACCT_CD != ''' + gsGIACCT_CD + ''')) OR (A.SLP_CD = ''5'') )  '
               + '    AND A.ACCT_CD != ''612992''                                                                 '
               + '    AND D.FIS_DTE =* A.FIS_DTE                                                                  '
               + '    AND D.SLP_CD  =* A.SLP_CD                                                                   '
               + '    AND D.BIL_NO  =* A.BIL_NO                                                                   '
               + '    AND D.ROWNO   =* A.ROWNO                                                                    '
               + '    AND B.ACCT_CD = A.FUNDS_CD                                                                  '
               + '  ORDER BY A.FIS_DTE, (case (case A.SLP_CD WHEN ''5'' THEN ISNULL(A.C_MONY,0)                   '
               + '                                           WHEN ''2'' THEN ISNULL(A.D_MONY,0) END)              '
               + '                             WHEN 0 THEN B.D_MONY_CD else B.C_MONY_CD END) DESC, SLPNO          ';
            Open;
            Screen.Cursor := crDefault;

            if Eof then
               MessageDlg('자금수지 내역이 없습니다.', mtWarning, [mbOK], 0)
            else
               QuickRep1.PreViewModal;
            Close;
         end;

         GC3200R3 := nil;
         Free;
      end;
   end;

   Application.ProcessMessages;
end;

procedure TGC3200S.sgd_mm2DrawCell(Sender: TObject; ACol, ARow: Integer;
   Rect: TRect; State: TGridDrawState);
var
   TW: integer;
begin
   (* 컬럼들의 left, center, right 정렬하기 *)
   with TStringGrid(Sender).Canvas do
   begin
      FillRect(Rect);
      TW := TextWidth(TStringGrid(Sender).Cells[ACol, ARow]);

      if ARow = 0 then                            //title행은 중앙 정렬
         TextOut((Rect.Left + Rect.Right - TW) div 2, Rect.Top + 2, TStringGrid(Sender).Cells[ACol, ARow])
      else
      begin
         if ACol in [2, 3, 4] then                //금액란은 오른쪽정렬
            TextOut(Rect.Right - TW - 2, Rect.Top + 2, TStringGrid(Sender).Cells[ACol, ARow])
         else                                     //그외는 왼쪽정렬
            TextOut(Rect.Left + 2, Rect.Top + 2, TStringGrid(Sender).Cells[ACol, ARow]);
      end;
   end;

end;

procedure TGC3200S.dtp_from_dteChange(Sender: TObject);
begin
   if Sender = dtp_from_dte then
      dtp_to_dte.Date := dtp_from_dte.Date;
   (*조회된 내용이 있으면 그리드 Clear *)
   if sgd_data1.Cells[1, 1] <> '' then
   begin
      ClearStringGrid(sgd_data1, 2);
      ClearStringGrid(sgd_data2, 2);
      ClearStringGrid(sgd_data3, 2);
      ClearStringGrid(sgd_data4, 2);
      ClearStringGrid(sgd_mm1, 2);
      ClearStringGrid(sgd_mm2, 2);

      pn_pre_totsum.Caption := '0';
      pn_dsum.Caption := '0';
      pn_csum.Caption := '0';
      pn_curr_totsum.Caption := '0';
      Panel12.Caption := '0';
      Panel13.Caption := '0';
      Panel14.Caption := '0';
      Panel15.Caption := '0';
      Panel16.Caption := '0';
      Panel17.Caption := '0';
      Panel18.Caption := '0';
      Panel19.Caption := '0';
   end;
end;

procedure TGC3200S.bbt_selectClick(Sender: TObject);
begin
   if dtp_from_dte.Date > dtp_to_dte.Date then
   begin
      MessageDlg('기준일자를 정확히 입력하십시오', mtWarning, [mbOK], 0);
      dtp_from_dte.Setfocus;
      Exit;
   end;

   Screen.Cursor := crHourGlass;
   selectDayList;
   selectMonthList;

   bbt_printDD.Enabled := (sgd_data1.Cells[1, 1] <> '');
   bbt_printMM1.Enabled := bbt_printDD.Enabled;
   bbt_printMM2.Enabled := bbt_printDD.Enabled;
   bbt_Excel.Enabled := bbt_printDD.Enabled;
   Screen.Cursor := crDefault;
end;

procedure TGC3200S.pc_1Change(Sender: TObject);
begin
   (* 종료일자는 월보TAB선택시만 표시됨 *)
   dtp_to_dte.Visible := not (pc_1.ActivePage = ts_dd);
   lbl_dash.Visible := not (pc_1.ActivePage = ts_dd);
   dtp_from_dte.Setfocus;
end;

procedure TGC3200S.bbt_ExcelClick(Sender: TObject);
begin
   pupMnu_Excel.Popup(GC3200S.Left + bbt_Excel.Left + 10,
      GC3200S.Top + Panel3.Top + bbt_Excel.Top + 100);

end;

procedure TGC3200S.me_DDClick(Sender: TObject);
begin
   (* 자금수지일보 Excel로 내리기 *)
   GridToExcel(sgd_Data1);
   GridToExcel(sgd_Data2);
   GridToExcel(sgd_Data3);
end;

procedure TGC3200S.me_MM1Click(Sender: TObject);
begin
   (* 자금수지 월보 Excel로 내리기 *)
   GridToExcel(sgd_MM1);
   GridToExcel(sgd_MM2);
end;

procedure TGC3200S.me_MM2Click(Sender: TObject);
var
   wSDTE, wEDTE: string;
begin
   (* 자금수지월보 출력-상세내역 *)
   GC3200R3 := TGC3200R3.Create(Application);

   with GC3200R3.CDSet1 do
   begin
      wSDTE := Replace(DateToStr(dtp_from_dte.Date), '-', '');
      wEDTE := Replace(DateToStr(dtp_to_dte.Date), '-', '');

      Close;
      Sql.Clear;
      SQL.Text := ' SELECT /*+  RULE */                                                                            '
         + '        A.FIS_DTE                                                     FIS_DTE,                  '
         + '        (case (case A.SLP_CD WHEN ''5'' THEN ISNULL(A.C_MONY,0)                                 '
         + '                             WHEN ''2'' THEN ISNULL(A.D_MONY,0) END)                            '
         + '               WHEN 0 THEN B.D_MONY_CD else B.C_MONY_CD END)          FUNDS_CD,                 '
         + '        (case (case A.SLP_CD WHEN ''5'' THEN ISNULL(A.C_MONY,0)                                 '
         + '                             WHEN ''2'' THEN ISNULL(A.D_MONY,0) END)                            '
         + '               WHEN 0 THEN B.D_MONY_CD + '' '' + B.D_MONY_NM                                    '
         + '                      else B.C_MONY_CD + '' '' + B.C_MONY_NM END)     FUNDS_NM,                 '
         + '        A.D_MONY                                                      D_MONY,                   '
         + '        A.C_MONY                                                      C_MONY,                   '
         + '        D.DELAY_MONY                                                  DELAY_MONY,               '
         + '        (case A.SLP_CD WHEN ''5'' THEN ISNULL(A.C_MONY,0) - ISNULL(A.D_MONY,0)                  '
         + '                       WHEN ''2'' THEN ISNULL(A.D_MONY,0) - ISNULL(A.C_MONY,0) END)             '
         + '                     - ISNULL(D.DELAY_MONY,0)                         FUNDS_MONY,               '
         + '        (A.SLP_CD + ''-'' + A.BIL_NO)                                 SLPNO,                    '
         + '        B.ACCT_CD                                                     ACCT_CD ,                 '
         + '        B.ACCT_NM                                                     ACCT_NM                   '
         + '   FROM                                                                                         '
         + '       (                                                                                        '
         + '          SELECT AA.ACCT_CD         ACCT_CD,                                                    '
         + '                 AA.ACCT_NM         ACCT_NM,                                                    '
         + '                 AA.D_MONY_CD       D_MONY_CD,                                                  '
         + '                 BB.CODNAME         D_MONY_NM,                                                  '
         + '                 AA.C_MONY_CD       C_MONY_CD,                                                  '
         + '                 CC.CODNAME         C_MONY_NM                                                   '
         + '            FROM GCCACCTT AA,                                                                   '
         + '               ( SELECT CCD, CODNAME                                                            '
         + '                   FROM CCCODEST                                                                '
         + '                  WHERE CODEGUBN = ''123'') BB,                                                 '
         + '               ( SELECT CCD, CODNAME                                                            '
         + '                   FROM CCCODEST                                                                '
         + '                  WHERE CODEGUBN = ''123'') CC                                                  '
         + '           WHERE AA.D_MONY_CD *= BB.CCD                                                         '
         + '             AND AA.C_MONY_CD *= CC.CCD                                                         '
         + '             AND AA.IN_ACCT_YN = ''Y''                                                          '
         + '       ) B,                                                                                     '
         + '       (                                                                                        '
         + '          SELECT AA.FIS_DTE, AA.SLP_CD, AA.BIL_NO,  MAX(AA.ROWNO) ROWNO, BB.C_MONY DELAY_MONY   '
         + '            FROM                                                                                '
         + '                 (  SELECT FIS_DTE, SLP_CD, BIL_NO, ROWNO, D_MONY, ACCT_CD,  VENDOR             '
         + '                      FROM GCSLIPFT A                                                           '
         + '                     WHERE FIS_DTE BETWEEN ''' + wSDTE + ''' AND ''' + wEDTE + '''                      '
         + '                       AND ACCT_CD NOT IN (''612992'',''' + gsGIACCT_CD + ''')                      '
         + '                       AND SLP_CD  = ''2''  )  AA,                                              '
         + '                 (  SELECT FIS_DTE, SLP_CD, BIL_NO,  ROWNO, C_MONY, ACCT_CD,  VENDOR            '
         + '                      FROM GCSLIPFT                                                             '
         + '                     WHERE FIS_DTE BETWEEN ''' + wSDTE + ''' AND ''' + wEDTE + '''                      '
         + '                       AND ACCT_CD = ''612992''                                                  '
         + '                       AND SLP_CD  = ''2'' )  BB                                                '
         + '           WHERE AA.FIS_DTE    = BB.FIS_DTE                                                     '
         + '             AND AA.BIL_NO     = BB.BIL_NO                                                      '
         + '             AND AA.SLP_CD     = BB.SLP_CD                                                      '
         + '             AND AA.VENDOR     = BB.VENDOR                                                      '
         + '             AND AA.ROWNO      < BB.ROWNO                                                       '
         + '           GROUP BY AA.FIS_DTE, AA.SLP_CD, AA.BIL_NO, BB.ROWNO, BB.C_MONY                       '
         + '       ) D,                                                                                     '
         + '         GCSLIPFT A                                                                             '
         + '  WHERE A.FIS_DTE BETWEEN ''' + wSDTE + ''' AND ''' + wEDTE + '''                                       '
         + '    AND A.SLP_CD IN (''2'',''5'')                                                               '
         + '    AND ( ( (A.SLP_CD = ''2'') AND (A.ACCT_CD != ''' + gsGIACCT_CD + ''')) OR (A.SLP_CD = ''5'') )  '
         + '    AND A.ACCT_CD != ''612992''                                                                 '
         + '    AND D.FIS_DTE =* A.FIS_DTE                                                                  '
         + '    AND D.SLP_CD  =* A.SLP_CD                                                                   '
         + '    AND D.BIL_NO  =* A.BIL_NO                                                                   '
         + '    AND D.ROWNO   =* A.ROWNO                                                                    '
         + '    AND B.ACCT_CD = A.FUNDS_CD                                                                  '
         + '  ORDER BY A.FIS_DTE, (case (case A.SLP_CD WHEN ''5'' THEN ISNULL(A.C_MONY,0)                   '
         + '                                           WHEN ''2'' THEN ISNULL(A.D_MONY,0) END)              '
         + '                             WHEN 0 THEN B.D_MONY_CD else B.C_MONY_CD END) DESC, SLPNO          ';
      Open;

      Screen.Cursor := crDefault;

      if Eof then
         MessageDlg('자금수지 내역이 없습니다.', mtWarning, [mbOK], 0)
      else
         CDSToExcel(GC3200R3.CDSet1);
      Close;
   end;

   GC3200R3 := nil;
   GC3200R3.Free;
end;

procedure TGC3200S.sgd_data3DrawCell(Sender: TObject; ACol, ARow: Integer;
   Rect: TRect; State: TGridDrawState);
var
   TW: integer;
begin
   with sgd_data3.Canvas do
   begin
      FillRect(Rect);
      TW := TextWidth(sgd_data3.Cells[ACol, ARow]);

      if ARow = 0 then                            //title행은 중앙 정렬
         TextOut((Rect.Left + Rect.Right - TW) div 2, Rect.Top + 2, sgd_data3.Cells[ACol, ARow])
      else
      begin
         if ACol in [4, 5, 6, 7] then             //금액란은 오른쪽정렬
            TextOut(Rect.Right - TW - 2, Rect.Top + 2, sgd_data3.Cells[ACol, ARow])
         else                                     //그외는 왼쪽정렬
            TextOut(Rect.Left + 2, Rect.Top + 2, sgd_data3.Cells[ACol, ARow]);
      end;
   end;

end;

procedure TGC3200S.sgd_data4DrawCell(Sender: TObject; ACol, ARow: Integer;
   Rect: TRect; State: TGridDrawState);
var
   TW: integer;
begin
   with sgd_data4.Canvas do
   begin
      FillRect(Rect);
      TW := TextWidth(sgd_data4.Cells[ACol, ARow]);

      if ARow = 0 then                            //title행은 중앙 정렬
         TextOut((Rect.Left + Rect.Right - TW) div 2, Rect.Top + 2, sgd_data4.Cells[ACol, ARow])
      else
      begin
         if ACol in [4, 5, 6, 7] then             //금액란은 오른쪽정렬
            TextOut(Rect.Right - TW - 2, Rect.Top + 2, sgd_data4.Cells[ACol, ARow])
         else                                     //그외는 왼쪽정렬
            TextOut(Rect.Left + 2, Rect.Top + 2, sgd_data4.Cells[ACol, ARow]);
      end;
   end;

end;

procedure TGC3200S.bbtnDateSelectorClick(Sender: TObject);
begin
   getSearchDateRange(dtp_from_dte, dtp_to_dte);
end;

end.
