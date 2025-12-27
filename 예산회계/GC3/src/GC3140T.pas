unit GC3140T;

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
   Grids,
   DBGrids,
   ComCtrls,
   StdCtrls,
   Mask,
   Buttons,
   ExtCtrls,
   DBCtrls,
   MaskUtils,
   Variants,
   ADODB;

type
   TGC3140S = class(TForm)
      Panel1: TPanel;
      bbt_select: TBitBtn;
      Panel2: TPanel;
      bbt_close: TBitBtn;
      bbt_print1: TBitBtn;
      bbt_print2: TBitBtn;
      med_month: TMaskEdit;
      UpDown1: TUpDown;
      Label4: TLabel;
      lbl_slp_no: TLabel;
      Label6: TLabel;
      ed_hospi: TEdit;
      bbt_New: TBitBtn;
      bbt_save: TBitBtn;
      bbt_trans: TBitBtn;
      dblcombx_hospi: TDBLookupComboBox;
      lbl_fis_dte: TLabel;
      bbt_Delete: TBitBtn;
      med_yr: TMaskEdit;
      UpDown3: TUpDown;
      BitBtn1: TBitBtn;
      Panel3: TPanel;
      sgd_list1: TStringGrid;
      Panel5: TPanel;
      sgd_list2: TStringGrid;
      Panel4: TPanel;
      pn_totsave: TPanel;
      Label8: TLabel;
      pn_totcalc: TPanel;
      Label7: TLabel;
      Splitter1: TSplitter;
      procedure bbt_selectClick(Sender: TObject);
      procedure bbt_closeClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure sgd_list2Click(Sender: TObject);
      procedure sgd_list1DrawCell(Sender: TObject; Col, Row: Integer;
         Rect: TRect; State: TGridDrawState);
      procedure sgd_list2DrawCell(Sender: TObject; Col, Row: Integer;
         Rect: TRect; State: TGridDrawState);
      procedure FormShow(Sender: TObject);
      procedure sgd_list2SelectCell(Sender: TObject; Col, Row: Integer;
         var CanSelect: Boolean);
      procedure bbt_saveClick(Sender: TObject);
      procedure sgd_list2SetEditText(Sender: TObject; ACol, ARow: Integer;
         const Value: string);
      procedure bbt_transClick(Sender: TObject);
      procedure bbt_print1Click(Sender: TObject);
      procedure ed_hospiChange(Sender: TObject);
      procedure bbt_NewClick(Sender: TObject);
      procedure dblcombx_hospiClick(Sender: TObject);
      procedure bbt_DeleteClick(Sender: TObject);
      procedure BitBtn1Click(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure lbl_slp_noClick(Sender: TObject);
   private
      f_MisuDte: TDateTime;                       //미수이자 상계회계일자 (계상월의 마지막 회계일)
      fi_oldValue: Integer;                       //미수이자(저장후)금액 바뀌면 누계자동 계산위해 이전 금액 가짐..
      IsDataSave: Boolean;                        //그리드의 내용이 저장된 내용인지여부..
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC3140S: TGC3140S;

implementation

uses mUtils,
   GCCMNDMT,
   GCCommon,
   GC3130T,
   GC3710B,
   GC3720B,
   gca_p_10,
   GC1100T;

{$R *.DFM}

procedure TGC3140S.bbt_selectClick(Sender: TObject);
var
   iLp, term: LongInt;
   itotsave, itotcalc: Double;
   wCURR_MISU, wCURR_TOTMISU, wCURR_CALC_AMT: Double;
   wADOQuery: TADOQuery;
   dte, dte1, dte2, dte3, ToDte: string;

   p_TO_DTE: string;
begin
   iLp := 1;
   itotsave := 0;
   itotcalc := 0;
   lbl_fis_dte.Caption := '';

   try
      ShowWait(001);
      Application.ProcessMessages;

      if med_month.Text = '' then
         Exit;
      med_month.Text := StrPAD(med_month.Text, 2, '0', 'L'); //사용자함수

      if sgd_list1.Cells[1, 1] <> '' then
      begin
         (*그리드에 내용 존재시 Clear-mUtils.pas에 선언된 사용자 정의함수*)
         ClearStringGrid(sgd_list1, 2);
         ClearStringGrid(sgd_list2, 2);
         pn_totsave.Caption := FormatFloat('#,##0', 0);
         pn_totcalc.Caption := FormatFloat('#,##0', 0);
      end;

      lbl_slp_no.Caption := EmptyStr;             //전표번호
      sgd_list2.Cells[1, 0] := '미수이자(저장)';

      // 서버위치 : gca_d_02_c  (gca_d_02.sql)
      wADOQuery := TADOQuery.Create(Application);
      wADOQuery.Connection := GCCmnDMS.ADOConnection1;

      with wADOQuery do
      begin
         DisableControls;
         Close;
         Sql.Clear;
         SQL.Text := ' SELECT  /*+ RULE */                                                                 '
            + '         A.FIS_DTE                     FIS_DTE     ,                                 '
            + '         A.FUNDS_KND_CD                FUNDS_KND_CD,                                 '
            + '         B.CODNAME                     FUNDS_KND_NM,                                 '
            + '         A.SVG_CD                      SVG_CD      ,                                 '
            + '         D.CODNAME                     SVG_NM      ,                                 '
            + '         A.BNK_CD                      BNK_CD      ,                                 '
            + '         E.CODNAME                     BNK_NM      ,                                 '
            + '         F.ACCNO                       ACCNO       ,                                 '
            + '         A.SDTE                        FROM_DTE    ,                                 '
            + '         A.EDTE                        TO_DTE      ,                                 '
            + '         A.DAYS                        TERM        ,                                 '
            + '         ''365''                       BUNMO       ,                                 '
            + '         A.YR_RAT                      YR_RAT      ,                                 '
            + '         A.SV_REMAINDER                TOT_ACCAMT  ,                                 '
            + '         A.OTHER1                      PRE_TOTMISU ,                                 '
            + '         A.MISU_IJA                    CURR_MISU   ,                                 '
            + '         CONVERT(NUMERIC, ISNULL(A.OTHER1,''0'')) + ISNULL(MISU_IJA,0) CURR_TOTMISU, '
            + '         A.OTHER2                      CURR_CALC_AMT,                                '
            + '         A.OTHER3                      SLPNO_1      ,                                '
            + '         A.SEQNO                       SEQNO                                         '
            + '    FROM CCCODEST B, CCCODEST D, CCCODEST E,                                         '
            + '         GCMSVMMT A, GCMSVMBT F                                                      '
            + '   WHERE B.CCD          =  A.FUNDS_KND_CD                                            '
            + '     AND D.CCD          =  A.SVG_CD                                                  '
            + '     AND E.CCD          =  A.BNK_CD                                                  '
            + '     AND F.FUNDS_KND_CD = A.FUNDS_KND_CD                                             '
            + '     AND F.SVG_CD       = A.SVG_CD                                                   '
            + '     AND F.BNK_CD       = A.BNK_CD                                                   '
            + '     AND F.SEQNO        = A.SEQNO                                                    '
            + '     AND F.HOSPI        LIKE rtrim(:i_HOSPI) + ''%''                                 '
            + '     AND B.CODEGUBN     = ''106''                                                    '
            + '     AND D.CODEGUBN     = ''108''                                                    '
            + '     AND E.CODEGUBN     = ''107''                                                    '
            + '     AND A.SDTE        >= :i_FROM_DTE                                                '
            + '     AND A.EDTE        <= :i_TO_DTE                                                  '
            + '     AND A.FUNDS_KND_CD LIKE ''%''                                                   ';

         Parameters.ParamByName('i_HOSPI').Value := ed_hospi.Text;
         Parameters.ParamByName('i_FROM_DTE').Value := med_yr.Text + med_month.Text + '01';
         Parameters.ParamByName('i_TO_DTE').Value := med_yr.Text + med_month.Text + GetLastDay(Copy(med_yr.Text + med_month.Text, 1, 4), Copy(med_yr.Text + med_month.Text, 5, 2));
         Parameters.ParamByName('i_HOSPI').Value := ed_hospi.Text;
         Open;
         First;
         EnableControls;

         if RecordCount > 0 then
         begin
            lbl_slp_no.Caption := Trim(FieldByName('SLPNO_1').AsString); //전표번호
            lbl_fis_dte.Caption := FormatMaskText('####-##-##;0;', FieldByName('FIS_DTE').AsString); //저장일자
            if not SameText(lbl_slp_no.Caption, EmptyStr) then
            begin
               sgd_list2.Color := $00E0E0E0;
            end;
            IsDataSave := True;
         end
         else
         begin
            sgd_list2.Cells[1, 0] := '미수이자(계산)';
            Close;
            Sql.Clear;

            p_TO_DTE := med_yr.Text + med_month.Text + GetLastDay(Copy(med_yr.Text + med_month.Text, 1, 4), Copy(med_yr.Text + med_month.Text, 5, 2));

            SQL.Text := ' SELECT /*+ RULE */                                                                           ' + #13
               + '        A.FUNDS_KND_CD                FUNDS_KND_CD,                                           ' + #13
               + '        D.CODNAME                     FUNDS_KND_NM,                                           ' + #13
               + '        A.SVG_CD                      SVG_CD      ,                                           ' + #13
               + '        E.CODNAME                     SVG_NM      ,                                           ' + #13
               + '        A.BNK_CD                      BNK_CD      ,                                           ' + #13
               + '        F.CODNAME                     BNK_NM      ,                                           ' + #13
               + '        A.ACCNO                       ACCNO       ,                                           ' + #13
               + '        ''99''                        FROM_DTE    ,                                           ' + #13
               + '        ' + QuotedStr(p_TO_DTE) + '                     TO_DTE      ,                                           ' + #13
               + '        ''99''                        TERM        ,                                           ' + #13
               + '        ISNULL(A.IJA_DTE, A.CONT_DTE) IJA_DTE     ,                                           ' + #13
               + '        A.CONT_DTE                    CONT_DTE    ,                                           ' + #13
               + '        ''365''                       BUNMO       ,                                           ' + #13
               + '        A.YR_RAT                      YR_RAT      ,                                           ' + #13
               + '        ISNULL(B.TOTAMT,0)            TOT_ACCAMT  ,                                           ' + #13
               + '        ISNULL(C.TOTMISU,0)           PRE_TOTMISU  ,                                          ' + #13
               + '        0                             CURR_MISU,                                              ' + #13
               + '        0                             CURR_TOTMISU,                                           ' + #13
               + '        0                             CURR_CALC_AMT,                                          ' + #13
               + '        A.SEQNO                       SEQNO                                                   ' + #13
               + '  FROM                                                                                        ' + #13
               + '      CCCODEST D,  CCCODEST E,  CCCODEST F,                                                   ' + #13
               + '    (                                                                                         ' + #13
               + '      SELECT  A.FUNDS_KND_CD  FUNDS_KND_CD,                                                   ' + #13
               + '              A.BNK_CD        BNK_CD,                                                         ' + #13
               + '              A.SVG_CD        SVG_CD,                                                         ' + #13
               + '              A.SEQNO         SEQNO ,                                                         ' + #13
               + '              A.ACCNO         ACCNO,                                                          ' + #13
               + '              B.IJA_DTE       IJA_DTE,                                                        ' + #13
               + '              A.CONT_DTE      CONT_DTE,                                                       ' + #13
               + '              C.NEW_RAT       YR_RAT                                                          ' + #13
               + '        FROM  GCMSVMBT  A,                                                                    ' + #13
               + '              (                                                                               ' + #13
               + '                SELECT FUNDS_KND_CD, SVG_CD, BNK_CD, SEQNO, NEW_RAT                           ' + #13
               + '                  FROM GCMNIJAT                                                               ' + #13
               + '                 WHERE (FUNDS_KND_CD + SVG_CD + BNK_CD + SEQNO + UPDT_DTE)                    ' + #13
               + '                    IN (SELECT FUNDS_KND_CD + SVG_CD + BNK_CD + SEQNO + MAX(UPDT_DTE)         ' + #13
               + '                          FROM GCMNIJAT                                                       ' + #13
               + '                         WHERE UPDT_DTE <= ' + QuotedStr(p_TO_DTE) + '                                         ' + #13
               + '                         GROUP BY FUNDS_KND_CD, SVG_CD, BNK_CD, SEQNO)                        ' + #13
               + '              ) C,                                                                            ' + #13
               + '              (                                                                               ' + #13
               + '                SELECT FUNDS_KND_CD,SVG_CD,BNK_CD,SEQNO, CONVERT(VARCHAR(8), DATEADD(DD, 1, CONVERT(DATE, MAX(FIS_DTE))), 112)  IJA_DTE  ' + #13
               + '                  FROM GCMSVTMT                                                               ' + #13
               + '                 WHERE SVG_TRS_CD IN (''5'',''6'')                                            ' + #13
               + '                   AND FIS_DTE BETWEEN ' + QuotedStr(Trim(med_yr.Text) + Trim(med_month.Text) + '01') + ' ' + #13
               + '                   AND ' + QuotedStr(p_TO_DTE) + '                             ' + #13
               + '                 GROUP BY FUNDS_KND_CD,SVG_CD,BNK_CD,SEQNO                                    ' + #13
               + '              ) B                                                                             ' + #13
               + '       WHERE A.SVG_CD IN (''D'', ''E'', ''F'', ''G'', ''H'', ''O'')                           ' + #13
               + '         AND A.CONT_DTE       <=  ' + QuotedStr(p_TO_DTE) + '                                                 ' + #13
               + '         AND A.HOSPI LIKE ' + QuotedStr(Trim(ed_hospi.Text) + '%') + '           ' + #13
               + '         AND B.FUNDS_KND_CD =* A.FUNDS_KND_CD                                                 ' + #13
               + '         AND B.SVG_CD       =* A.SVG_CD                                                       ' + #13
               + '         AND B.BNK_CD       =* A.BNK_CD                                                       ' + #13
               + '         AND B.SEQNO        =* A.SEQNO                                                        ' + #13
               + '         AND C.FUNDS_KND_CD = A.FUNDS_KND_CD                                                  ' + #13
               + '         AND C.SVG_CD       = A.SVG_CD                                                        ' + #13
               + '         AND C.BNK_CD       = A.BNK_CD                                                        ' + #13
               + '         AND C.SEQNO        = A.SEQNO                                                         ' + #13
               + '         AND ISNULL(RTRIM(A.CLOSE_DTE),''99991231'') > ' + QuotedStr(p_TO_DTE) + '            ' + #13
               + '         AND NOT EXISTS ( SELECT 1                                                            ' + #13
               + '                            FROM GCMSVMMT                                                     ' + #13
               + '                           WHERE SDTE >= ' + QuotedStr(Trim(med_yr.Text) + Trim(med_month.Text) + '01') + '     ' + #13
               + '                             AND EDTE <= ' + QuotedStr(p_TO_DTE) + ' )                                         ' + #13
               + '     ) A,                                                                                     ' + #13
               + '     (                                                                                        ' + #13
               + '      SELECT FUNDS_KND_CD,SVG_CD,BNK_CD,SEQNO, ISNULL(TOT_DSUM,0) - ISNULL(TOT_CSUM,0) TOTAMT ' + #13
               + '        FROM GCMSVDYT                                                                         ' + #13
               + '       WHERE (FUNDS_KND_CD + SVG_CD + BNK_CD + SEQNO + FIS_DTE)                               ' + #13
               + '          IN (SELECT FUNDS_KND_CD + SVG_CD + BNK_CD + SEQNO + MAX(FIS_DTE)                    ' + #13
               + '                FROM GCMSVDYT                                                                 ' + #13
               + '               WHERE FIS_DTE <= ' + QuotedStr(p_TO_DTE) + '                                                    ' + #13
               + '               GROUP BY FUNDS_KND_CD,SVG_CD,BNK_CD,SEQNO)                                     ' + #13
               + '     )  B,                                                                                    ' + #13
               + '     (                                                                                        ' + #13
               + '      SELECT A.FUNDS_KND_CD           FUNDS_KND_CD,                                           ' + #13
               + '             A.BNK_CD                 BNK_CD,                                                 ' + #13
               + '             A.SVG_CD                 SVG_CD,                                                 ' + #13
               + '             A.SEQNO                  SEQNO,                                                  ' + #13
               + '             SUM(ISNULL(A.D_MONY,0))  TOTMISU                                                 ' + #13
               + '        FROM GCMSVTMT A , GCMSVMBT B                                                          ' + #13
               + '       WHERE B.SVG_CD IN (''D'', ''E'', ''F'', ''G'', ''H'', ''O'')                           ' + #13
               + '         AND B.CONT_DTE      <= ' + QuotedStr(p_TO_DTE) + '                                                    ' + #13
               + '         AND A.FIS_DTE       <= ' + QuotedStr(Trim(med_yr.Text) + Trim(med_month.Text) + '01') + '                                 ' + #13
               + '         AND B.HOSPI LIKE ' + QuotedStr(Trim(ed_hospi.Text) + '%') + '             ' + #13
               + '         AND A.FUNDS_KND_CD   = B.FUNDS_KND_CD                                                ' + #13
               + '         AND A.SVG_CD         = B.SVG_CD                                                      ' + #13
               + '         AND A.BNK_CD         = B.BNK_CD                                                      ' + #13
               + '         AND A.SEQNO          = B.SEQNO                                                       ' + #13
               + '         AND B.CLOSE_DTE IS NULL                                                              ' + #13
               + '         AND A.SVG_TRS_CD     =   ''8''                                                       ' + #13
               + '         AND ISNULL(A.VALID,''Y'') <> ''N''                                                   ' + #13
               + '       GROUP BY A.FUNDS_KND_CD, A.BNK_CD, A.SVG_CD, A.SEQNO                                   ' + #13
               + '     )  C                                                                                     ' + #13
               + 'WHERE A.FUNDS_KND_CD  = D.CCD                                                                 ' + #13
               + '  AND A.SVG_CD        = E.CCD                                                                 ' + #13
               + '  AND A.BNK_CD        = F.CCD                                                                 ' + #13
               + '  AND D.CODEGUBN      = ''106''                                                               ' + #13
               + '  AND E.CODEGUBN      = ''108''                                                               ' + #13
               + '  AND F.CODEGUBN      = ''107''                                                               ' + #13
               + '  AND C.FUNDS_KND_CD  =* B.FUNDS_KND_CD                                                       ' + #13
               + '  AND C.SVG_CD        =* B.SVG_CD                                                             ' + #13
               + '  AND C.BNK_CD        =* B.BNK_CD                                                             ' + #13
               + '  AND C.SEQNO         =* B.SEQNO                                                              ' + #13
               + '  AND A.FUNDS_KND_CD  = B.FUNDS_KND_CD                                                        ' + #13
               + '  AND A.SVG_CD        = B.SVG_CD                                                              ' + #13
               + '  AND A.BNK_CD        = B.BNK_CD                                                              ' + #13
               + '  AND A.SEQNO         = B.SEQNO                                                               ' + #13
               + 'ORDER BY A.ACCNO, A.FUNDS_KND_CD, A.BNK_CD, A.SVG_CD, A.SEQNO                                 ' + #13;

            SQLWriter(sql);

            Open;
            First;

            if RecordCount = 0 then
            begin
               MessageDlgTimer('미수이자계상대상 자료가 없습니다. ');
               Screen.Cursor := crDefault;
               bbt_save.Enabled := False;
               bbt_trans.enabled := False;
               Exit;
            end;
         end;

         // StatusBar1.SimpleText := '총 조회건수 ' +  InttoStr(rc);
         sgd_list1.RowCount := RecordCount + 1;
         sgd_list2.RowCount := RecordCount + 1;

         while not eof do
         begin
            sgd_list1.Cells[1, iLp] := FieldByName('BNK_NM').AsString;
            sgd_list1.Cells[2, iLp] := FieldByName('ACCNO').AsString;
            sgd_list1.Cells[4, iLp] := FormatFloat('###.##', FieldByName('YR_RAT').AsFloat);
            sgd_list1.Cells[5, iLp] := FieldByName('BUNMO').AsString;
            sgd_list1.Cells[6, iLp] := FormatFloat('#,##0', FieldByName('TOT_ACCAMT').AsFloat);

            // FROM_DTE, TERM, 금액계산
            if FieldByName('FROM_DTE').AsString = '99' then
            begin
               dte1 := med_yr.Text + med_month.Text + '01';
               dte2 := FieldByName('IJA_DTE').AsString;
               dte3 := FieldByName('CONT_DTE').AsString;
               ToDte := FieldByName('TO_DTE').AsString;
               term := 0;

               // 제일 큰 날짜를 구한다. (GREATEST)
               if (dte1 >= dte2) and (dte1 >= dte3) then
                  dte := dte1
               else
                  if (dte2 >= dte1) and (dte2 >= dte3) then
                  dte := dte2
               else
                  if (dte3 >= dte1) and (dte3 >= dte2) then
                  dte := dte3;

               sgd_list1.Cells[7, iLp] := FormatMaskText('####-##-##;0;', dte);

               // SQL문 계산로직을 클라이언트로 옮김 (JJY)
               if DateDiff(dte, ToDte) = DateDiff(dte1, ToDte) then
               begin
                  sgd_list1.Cells[3, iLp] := IntToStr(DateDiff(dte1, ToDte) + 1);
                  term := DateDiff(dte1, ToDte) + 1;
               end
               else
               begin
                  sgd_list1.Cells[3, iLp] := IntToStr(DateDiff(dte, ToDte) + 1);
                  term := DateDiff(dte, ToDte) + 1;
               end;

               if FieldByName('TOT_ACCAMT').AsFloat <= 0 then
               begin
                  wCURR_MISU := 0.0;
                  wCURR_TOTMISU := FieldByName('PRE_TOTMISU').AsFloat;
                  wCURR_CALC_AMT := 0;
               end
               else
               begin
                  // wCURR_MISU := RealTrunc(FieldByName('TOT_ACCAMT').AsFloat * RealTrunc(term / 365, 3) * (FieldByName('YR_RAT').AsFloat / 100), 3);
                  wCURR_MISU := (FieldByName('TOT_ACCAMT').AsFloat * (term / 365) * (FieldByName('YR_RAT').AsFloat / 100));
                  // 변영만 선생님 요청 (2007-02-23) 천단위 구분 없이 있는 금액 그대로 계산되게 해달라.
                  wCURR_TOTMISU := FieldByName('PRE_TOTMISU').AsFloat + wCURR_MISU;
                  wCURR_CALC_AMT := wCURR_MISU;
               end;
            end
            else
            begin
               sgd_list1.Cells[3, iLp] := FieldByName('TERM').AsString;
               sgd_list1.Cells[7, iLp] := FormatMaskText('####-##-##;0;', FieldByName('FROM_DTE').AsString);

               wCURR_MISU := FieldByName('CURR_MISU').AsFloat;
               wCURR_TOTMISU := FieldByName('CURR_TOTMISU').AsFloat;
               wCURR_CALC_AMT := FieldByName('CURR_CALC_AMT').AsFloat;
            end;

            sgd_list1.Cells[8, iLp] := FormatMaskText('####-##-##;0;', FieldByName('TO_DTE').AsString);
            sgd_list1.Cells[9, iLp] := FieldByName('FUNDS_KND_NM').AsString;
            sgd_list1.Cells[10, iLp] := FieldByName('SVG_NM').AsString;

            // 계좌에 대한 정보 Hiddend Column
            sgd_list1.Cells[12, iLp] := FieldByName('FUNDS_KND_CD').AsString; // 게좌자금종류코드
            //sgd_list1.Cells[13, iLp] := vacct_cd[iLp-1];      //계좌계정과목 코드
            sgd_list1.Cells[14, iLp] := FieldByName('SVG_CD').AsString; // 계좌예금종목코드
            sgd_list1.Cells[15, iLp] := FieldByName('BNK_CD').AsString; // 계좌은행코드
            sgd_list1.Cells[16, iLp] := FieldByName('SEQNO').AsString; // 계좌관리일련번호
            sgd_list2.Cells[0, iLp] := FormatFloat('#,##0', FieldByName('PRE_TOTMISU').AsFloat);

            sgd_list2.Cells[1, iLp] := FormatFloat('#,##0', wCURR_MISU);
            sgd_list2.Cells[2, iLp] := FormatFloat('#,##0', wCURR_TOTMISU);
            sgd_list2.Cells[3, iLp] := FormatFloat('#,##0', wCURR_CALC_AMT); // 최초계산된 미수이자(hidden)

            itotsave := itotsave + To_Number(sgd_list2.Cells[1, iLp]); // 총계구하기
            itotcalc := itotcalc + To_Number(sgd_list2.Cells[3, iLp]);

            Next;
            Inc(iLp);
         end;

         pn_totsave.Caption := FormatFloat('#,##0', itotsave);
         pn_totcalc.Caption := FormatFloat('#,##0', itotcalc);

         (*계상처리년월의 마지막일 구하기-GCCommon.pas에 선언됨..(GetLastDay) *)
         f_MisuDte := StrToDate(copy(med_yr.Text + med_month.Text, 1, 4) + '-' +
            copy(med_yr.Text + med_month.Text, 5, 2) + '-' +
            GetLastDay(copy(med_yr.Text + med_month.Text, 1, 4), Copy(med_yr.Text + med_month.Text, 5, 2)));

         (* 계상월의 마지막일이 일요일이면 하루 전일을 회계일자로 함*)
         if DayOfWeek(f_MisuDte) = 1 then
            f_MisuDte := f_MisuDte - 1;

         (*계상처리년월의 마지막회계일자가 아니면 저장.결의처리 불가능함..  *)
         if Trunc(f_MisuDte) > StrToDate(gSysDate_1) then
         begin
            bbt_Save.Enabled := False;
            bbt_Trans.Enabled := False;
            sgd_list2.Options := sgd_list2.Options - [goEditing];
         end
         else
         begin
            (* 전표번호가 존재하지 않으면 저장, 삭제 버튼 활성화 *)
            if SameText(lbl_slp_no.Caption, EmptyStr) then
            begin
               bbt_Save.Enabled := True;
               sgd_list2.Options := sgd_list2.Options + [goEditing];
               sgd_list2.Color := clWindow;
            end
            else
            begin
               sgd_list2.Options := sgd_list2.Options - [goEditing];
               sgd_list2.Color := $00E0E0E0;
            end;

            (*저장일자 존재하면 대체결의.삭제버튼 활성화*)
            if lbl_fis_dte.Caption <> '' then
            begin
               bbt_Trans.Enabled := True;
               bbt_print1.Enabled := True;
               bbt_print2.Enabled := True;
               if SameText(lbl_slp_no.Caption, EmptyStr) then
                  bbt_Delete.Enabled := True;
            end;
         end;

         sgd_list2.Col := 1;
         sgd_list2.Setfocus;
      end;

   finally
      wADOQuery.Destroy;
      HideWait;
   end;
end;

procedure TGC3140S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGC3140S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GC3140S := nil;
end;

procedure TGC3140S.sgd_list2Click(Sender: TObject);
begin
   sgd_list2.Row := TStringGrid(Sender).Row;
   sgd_list1.Row := TStringGrid(Sender).Row;
   sgd_list2.Col := 1;
   sgd_list2.SetFocus;
end;

procedure TGC3140S.sgd_list1DrawCell(Sender: TObject; Col, Row: Integer; Rect: TRect; State: TGridDrawState);
var
   TW: integer;
begin
   (* 컬럼들의 left, center, right 정렬하기 *)
   with sgd_list1.Canvas do
   begin
      FillRect(Rect);
      TW := TextWidth(sgd_list1.Cells[Col, Row]);

      if Row = 0 then                             //title행은 중앙 정렬
         TextOut((Rect.Left + Rect.Right - TW) div 2, Rect.Top + 2, sgd_list1.Cells[Col, Row])
      else
      begin
         if Col in [3, 4, 5, 6] then              //일수, 연이율, 분모, 예치금액 오른쪽 정렬
            TextOut(Rect.Right - TW - 2, Rect.Top + 2, sgd_list1.Cells[Col, Row])
         else
            if Col in [6, 7] then                 //날짜는 중앙정렬
            TextOut((Rect.Left + Rect.Right - TW) div 2, Rect.Top + 2, sgd_list1.Cells[Col, Row])
         else                                     //그외는 왼쪽정렬
            TextOut(Rect.Left + 2, Rect.Top + 2, sgd_list1.Cells[Col, Row]);
      end;
   end;
end;

procedure TGC3140S.sgd_list2DrawCell(Sender: TObject; Col, Row: Integer; Rect: TRect; State: TGridDrawState);
var
   TW: integer;
begin
   (* 컬럼들의 left, center, right 정렬하기 *)
   with sgd_list2.Canvas do
   begin
      FillRect(Rect);
      TW := TextWidth(sgd_list2.Cells[Col, Row]);
      if Row = 0 then                             //title행은 중앙 정렬
         TextOut((Rect.Left + Rect.Right - TW) div 2, Rect.Top + 2, sgd_list2.Cells[Col, Row])
      else
         //오른쪽 정렬
         TextOut(Rect.Right - TW - 2, Rect.Top + 2, sgd_list2.Cells[Col, Row]);
   end;
end;

procedure TGC3140S.FormShow(Sender: TObject);
begin
   sgd_list1.Cells[1, 0] := '예치기관';
   sgd_list1.Cells[2, 0] := '계좌번호';
   sgd_list1.Cells[3, 0] := '일수';
   sgd_list1.Cells[4, 0] := '연이율';
   sgd_list1.Cells[5, 0] := '분모';
   sgd_list1.Cells[6, 0] := '예치원금';
   sgd_list1.Cells[7, 0] := '기간-From';
   sgd_list1.Cells[8, 0] := '기간-To';
   sgd_list1.Cells[9, 0] := '자금종류';
   sgd_list1.Cells[10, 0] := '예금종목';
   sgd_list2.Cells[0, 0] := '전월말누계';
   sgd_list2.Cells[1, 0] := '당월미수이자';
   sgd_list2.Cells[2, 0] := '당월말누계';
   sgd_list2.Cells[3, 0] := '자동계산액';

   ed_hospi.Text := gUserHospi;                   //사업장 기본 -LogON사용자 사업장
   lbl_fis_dte.Caption := '';
   med_yr.Text := Copy(gSysDate, 1, 4);
   med_month.Text := Copy(gSysDate, 5, 2);
   (* 화면 Clear버튼 click한 상태로  *)
   bbt_NewClick(Sender);
end;

procedure TGC3140S.sgd_list2SelectCell(Sender: TObject; Col, Row: Integer; var CanSelect: Boolean);
begin
   if Col <> 1 then
   begin
      CanSelect := False;
      sgd_list2.Col := 1;
      fi_oldValue := StrToIntDef(sgd_list2.Cells[Col, Row], 0);
      Exit;
   end;
end;

procedure TGC3140S.bbt_saveClick(Sender: TObject);
var
   rc: Longint;
   iLp: Integer;
   vfis_dte, vfunds_knd_cd, vsvg_cd,
      vbnk_cd, vseqno, vsdte, vedte, vdays,
      vyr_rat, vsv_remainder, vpre_misu,
      vmisu_ija, vcalc_ija: variant;
begin
   if not SameText(lbl_slp_no.Caption, EmptyStr) then
   begin
      MessageDlg('결의처리가 완료되었습니다. 수정할수 없습니다.', mtWarning, [mbOK], 0);
      Abort;
   end;

   if lbl_fis_dte.Caption <> '' then
   begin
      if MessageDlg('기존 저장내용을 수정하시겠습니까', mtConfirmation, [mbYes] + [mbNo], 0) = mrNo then
         Abort;
   end;

   vfis_dte := VarArrayCreate([0, sgd_list1.rowcount - 1], VarOleStr);
   vfunds_knd_cd := VarArrayCreate([0, sgd_list1.rowcount - 1], VarOleStr);
   vsvg_cd := VarArrayCreate([0, sgd_list1.rowcount - 1], VarOleStr);
   vbnk_cd := VarArrayCreate([0, sgd_list1.rowcount - 1], VarOleStr);
   vseqno := VarArrayCreate([0, sgd_list1.rowcount - 1], VarOleStr);
   vsdte := VarArrayCreate([0, sgd_list1.rowcount - 1], VarOleStr);
   vedte := VarArrayCreate([0, sgd_list1.rowcount - 1], VarOleStr);
   vyr_rat := VarArrayCreate([0, sgd_list1.rowcount - 1], VarOleStr);
   vdays := VarArrayCreate([0, sgd_list1.rowcount - 1], VarOleStr);
   vsv_remainder := VarArrayCreate([0, sgd_list1.rowcount - 1], VarOleStr);
   vpre_misu := VarArrayCreate([0, sgd_list2.rowcount - 1], VarOleStr);
   vmisu_ija := VarArrayCreate([0, sgd_list2.rowcount - 1], VarOleStr);
   vcalc_ija := VarArrayCreate([0, sgd_list2.rowcount - 1], VarOleStr);

   for iLp := 1 to sgd_list1.RowCount do
   begin
      vfis_dte[iLp - 1] := Replace(DateToStr(f_MisuDte), '-', ''); //회계일자
      vfunds_knd_cd[iLp - 1] := sgd_list1.Cells[12, iLp]; //자금종류
      vsvg_cd[iLp - 1] := sgd_list1.Cells[14, iLp]; //예금종목
      vbnk_cd[iLp - 1] := sgd_list1.Cells[15, iLp]; //예치기관
      vseqno[iLp - 1] := sgd_list1.Cells[16, iLp]; //계좌관리일련번호
      vsdte[iLp - 1] := Replace(sgd_list1.Cells[7, iLp], '-', ''); //계상 시작일
      vedte[iLp - 1] := Replace(sgd_list1.Cells[8, iLp], '-', ''); //계상 종료일
      vdays[iLp - 1] := sgd_list1.Cells[3, iLp];  //일수
      vyr_rat[iLp - 1] := sgd_list1.Cells[4, iLp]; //연이율
      vsv_remainder[iLp - 1] := To_number(sgd_list1.Cells[6, iLp]); //예치원금
      vpre_misu[iLp - 1] := To_number(sgd_list2.Cells[0, iLp]); //전월 미수이자누계
      vmisu_ija[iLp - 1] := To_number(sgd_list2.Cells[1, iLp]); //최종 미수이자발생액
      vcalc_ija[iLp - 1] := To_number(sgd_list2.Cells[3, iLp]); //초기 자동계산된 미수이자
   end;

   //미수이자계상 저장처리 gca_p_10.pas  (gca_p_11.pc)
   rc := gca_p_saveGCMSVMMT(IntToStr(sgd_list1.RowCount - 1),
      vfis_dte,
      vfunds_knd_cd,
      vsvg_cd,
      vbnk_cd,
      vseqno,
      vsdte,
      vedte,
      vdays,
      vyr_rat,
      vsv_remainder,
      vpre_misu,
      vmisu_ija,
      vcalc_ija);

   if rc > 0 then
   begin
      MessageDlg('저장되었습니다.', mtInformation, [mbOK], 0);
      sgd_list2.Cells[1, 0] := '미수이자(저장후)';
      lbl_fis_dte.Caption := DateToStr(f_MisuDte);
      IsDataSave := True;
      bbt_SelectClick(Sender);                    //재조회
   end;
end;

procedure TGC3140S.sgd_list2SetEditText(Sender: TObject; ACol, ARow: Integer; const Value: string);
var
   iLp: Integer;
   itotsave: Double;
begin
   itotsave := 0;
   if ACol = 1 then
   begin
      if value = '' then
         Exit;
      sgd_list2.Cells[2, ARow] := FormatFloat('#,##0',
         To_number(sgd_list2.Cells[0, ARow]) +
         To_number(sgd_list2.Cells[1, ARow]));
      for iLp := 1 to sgd_list2.RowCount - 1 do
         itotsave := itotsave + To_number(sgd_list2.Cells[1, iLp]);
      pn_totsave.Caption := FormatFloat('#,##0', itotsave);
   end;
end;

procedure TGC3140S.bbt_transClick(Sender: TObject);
begin
   if not IsDataSave then
   begin
      MessageDlg('조회자료를 먼저 저장하십시오', mtWarning, [mbOK], 0);
      Abort;
   end;

   if ed_hospi.Text = '' then
   begin
      MessageDlg('사업장을 입력하십시오.', mtWarning, [mbOK], 0);
      ed_hospi.SetFocus;
      Abort;
   end;

   GC3130S := TGC3130S.Create(Application);
   GC3130S.ed_slpcd.Text := '7';                  (* 전표구분 - 7(예금대체) *)
   GC3130S.pn_input.Enabled := False;

   if not SameText(lbl_slp_no.Caption, EmptyStr) then
   begin
      GC3130S.dtp_fisdte.Date := StrToDate(FormatMaskText('####-##-##;0;',
         Copy(lbl_slp_no.Caption, 1, 8)));
      GC3130S.ed_slpcd.Text := Copy(lbl_slp_no.Caption, 9, 1); //Copy(lbl_slp_no.Caption,9,2);
      GC3130S.ed_seqno.Text := Copy(lbl_slp_no.Caption, 10, 3); //Copy(lbl_slp_no.Caption,11,3);
      GC3130S.bbt_selectClick(Sender);
   end
   else
   begin
      with GC3130S.CDSet1 do
      begin
         //    LockWindowUpdate(GC3130S.Handle);  // Form의 update 자체를 locking 한다

         Close;
         Open;
         Append;
         FieldByName('ROWNO').VAlue := '001';
         FieldByName('ACCT_CD').Value := MISUIJA; //회계상 계정과목
         FieldByName('D_MONY').Value := pn_totsave.Caption; //차변금액
         FieldByName('SVG_TRS_CD').Value := '8';  //예금처리구분 8(미수이자계상);
         FieldByName('COMMENTS').Value := FormatMaskText('####-##;0;', med_yr.Text + med_month.Text) + '월 미수이자 계상';

         Append;
         FieldByName('ROWNO').VAlue := '002';
         FieldByName('ACCT_CD').Value := SUIBIJA; //회계상 계정과목
         FieldByName('C_MONY').Value := pn_totsave.Caption; //대변금액
         FieldByName('SVG_TRS_CD').Value := '8';  //예금처리구분 8(미수이자계상);
         FieldByName('COMMENTS').Value := FormatMaskText('####-##;0;', med_yr.Text + med_month.Text) + '월 미수이자 계상';

         GC3130S.fs_sdte := med_yr.Text + med_month.Text + '01';
         GC3130S.fs_edte := med_yr.Text + med_month.Text
            + GetLastDay(Copy(med_yr.Text + med_month.Text, 1, 4), Copy(med_yr.Text + med_month.Text, 5, 2));
         GC3130S.dtp_fisdte.Date := f_MisuDte;    //회계일자 계상월의 마지막 회계일
         GC3130S.ed_seqno.Text := '';

         GC3130S.ed_comments.Text := FormatMaskText('####-##;0;', med_yr.Text + med_month.Text) + '월 미수이자 계상';
         GC3130S.ed_dept.Text := gUserDept;
         GC3130S.ed_hospi.Text := ed_hospi.Text;
         GC3130S.pn_csum.Caption := pn_totsave.Caption;
         GC3130S.pn_dsum.Caption := pn_totsave.Caption;
         GC3130S.pn_Rslt.Caption := '0';
         GC3130S.bbt_Add.Enabled := True;
         GC3130S.bbt_RowDel.Enabled := True;

         //mUtils선언 함수 (Enable False시 색깔 회색으로)
         DetailEnabledChange(GC3130S, GC3130S.pn_data, False);
         GC3130S.DBGrid1.Color := $00DADADA;      //clSilver;
         GC3130S.DBGrid1.Options := GC3130S.DBGrid1.Options + [dgRowSelect] - [dgEditing] - [dgAlwaysShowSelection];
         //      LockWindowUpdate(0);  // Form의 update 자체를 lock해제
      end;

      GC3130S.Show;
   end;
end;

procedure TGC3140S.bbt_print1Click(Sender: TObject);
begin
   { if lbl_slp_no.Caption = '' then
    begin
       MessageDlg('대체결의를 먼저 하십시오', mtWarning, [mbOK], 0);
       Exit;
    end;  }

   if Sender = bbt_print1 then
   begin
      GC3710R := TGC3710R.Create(Application);    //미수이자 명세서 출력
      with GC3710R do
      begin
         CDSet1.Close;
         CDSet1.Parameters.ParamByName('i_HOSPI').Value := Trim(ed_hospi.Text);
         CDSet1.Parameters.ParamByName('i_FROM_DTE').Value := med_yr.Text + med_month.Text + '01';
         CDSet1.Parameters.ParamByName('i_TO_DTE').Value :=
            med_yr.Text + med_month.Text + GetLastDay(Copy(med_yr.Text + med_month.Text, 1, 4), Copy(med_yr.Text + med_month.Text, 5, 2));

         qrme_term.Lines.Clear;
         qrme_term.Lines.Text := med_yr.Text + '년' + med_month.Text + '말 계상분' + chr(13)
            + '전표번호 : ' + lbl_slp_no.Caption;

         CDSet1.Open;
         if not CDSet1.Eof then
            QuickRep1.PreViewModal
         else
            MessageDlg('미수이자가 저장되지 않았습니다.', mtwarning, [mbOK], 0);
         CDSet1.Close;
         Free;
      end;
   end
   else
   begin
      GC3720R := TGC3720R.Create(Application);    //대체미수이자 집계표 출력
      with GC3720R do
      begin
         CDSet1.Close;
         CDSet1.Parameters.ParamByName('i_HOSPI').Value := Trim(ed_hospi.Text);
         CDSet1.Parameters.ParamByName('i_FROM_DTE').Value := med_yr.Text + med_month.Text + '01';
         CDSet1.Parameters.ParamByName('i_TO_DTE').Value :=
            med_yr.Text + med_month.Text + GetLastDay(Copy(med_yr.Text + med_month.Text, 1, 4), Copy(med_yr.Text + med_month.Text, 5, 2));

         qrme_term.Lines.Text := med_yr.Text + '년' + med_month.Text + '말 계상분' + chr(13)
            + '전표번호 : ' + lbl_slp_no.Caption;
         CDSet1.Open;
         if not CDSet1.Eof then
            QuickRep1.PreViewModal
         else
            MessageDlg('미수이자가 저장되지 않았습니다.', mtwarning, [mbOK], 0);
         CDSet1.Close;
         Free;
      end;
   end;
   Application.ProcessMessages;
end;

procedure TGC3140S.ed_hospiChange(Sender: TObject);
begin
   dblCombx_hospi.KeyValue := ed_Hospi.Text;

end;

procedure TGC3140S.bbt_NewClick(Sender: TObject);
begin
   if sgd_list1.Cells[0, 1] <> '' then
   begin
      (*그리드에 내용 존재시 Clear-GCCommon.pas에 선언된 사용자 정의함수*)
      ClearStringGrid(sgd_list1, 2);
      ClearStringGrid(sgd_list2, 2);
   end;

   ClearStringGrid(sgd_list1, 2);
   ClearStringGrid(sgd_list2, 2);

   lbl_slp_no.Caption := EmptyStr;                //전표번호
   pn_Totsave.Caption := '';                      //총계1
   pn_Totcalc.Caption := '';                      //자동계산미수이자총계2
   lbl_fis_dte.Caption := '';
   bbt_print1.Enabled := False;
   bbt_print2.Enabled := False;
   bbt_trans.Enabled := False;
   bbt_save.Enabled := False;
   bbt_delete.Enabled := False;
   med_month.Setfocus;
end;

procedure TGC3140S.dblcombx_hospiClick(Sender: TObject);
begin
   ed_hospi.Text := dblCombx_hospi.KeyValue;
end;

procedure TGC3140S.bbt_DeleteClick(Sender: TObject);
var
   wQuery: TADOQuery;
   wRC: Integer;
   wDteS, wDteE: string;
begin
   if not SameText(lbl_slp_no.Caption, EmptyStr) then
   begin
      MessageDlgTimer('결의처리가 완료되었습니다. 삭제할 수 없습니다.');
      Exit;
   end;

   if MessageDlg('삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      Exit;

   // 기존자료 삭제시
   wQuery := TADOQuery.Create(Application);
   wQuery.Connection := GCCmnDMS.ADOConnection1;
   wRc := begin_work(wQuery);

   wDteS := med_yr.Text + med_month.Text + '01';
   wDteE := med_yr.Text + med_month.Text
      + GetLastDay(Copy(med_yr.Text + med_month.Text, 1, 4), Copy(med_yr.Text + med_month.Text, 5, 2));

   try
      wQuery.SQL.Clear;
      wQuery.SQL.Text := ' delete GCMSVMMT                  '
         + '  where FIS_DTE = ''' + Replace(DateToStr(f_MisuDte), '-', '') + ''''
         + '    and SDTE	   = ''' + wDteS + ''''
         + '    and EDTE	   = ''' + wDteE + ''''
         + '    and OTHER3 IS NULL            ';
      wQuery.ExecSQL;

   except
      on E: Exception do
      begin
         wRc := rollback_work(wQuery);
         wQuery.Destroy;
         MessageDlgTimer('삭제중 오류가 발생했습니다.' + #13#10 + '[' + E.Message + ']');
         Exit;
      end;
   end;

   wRc := commit_work(wQuery);
   wQuery.Destroy;

   MessageDlg('삭제가 완료되었습니다.', mtInformation, [mbOK], 0);
   bbt_NewClick(Sender);
end;

procedure TGC3140S.BitBtn1Click(Sender: TObject);
begin
   try
      GridToExcel(sgd_list1);
   except
   end;

   try
      GridToExcel(sgd_list2, ADDSheet);
   except
   end;
end;

procedure TGC3140S.FormCreate(Sender: TObject);
begin
   GCCmnDMS.CDSet18.Close;
   GCCmnDMS.CDSet18.Open;
end;

procedure TGC3140S.lbl_slp_noClick(Sender: TObject);
begin
   GC1100S.GCSLIPFTView(lbl_slp_no.Caption);
end;

end.
