unit GC1900T5;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms
, Dialogs, myDialogs, Grids, ComCtrls, StdCtrls, Buttons, Db, DBClient
, ExtCtrls, Mask, Menus, ADODB, MaskUtils;

type
  TGC1900S5 = class(TForm)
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
    bbt_next: TSpeedButton;
    bbt_back: TSpeedButton;
    bbt_Excel: TBitBtn;
    bbt_print3: TBitBtn;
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
    CDSet_DataKBN: TStringField;
    CDSet_DataSUP_ACCT_CD: TStringField;
    CDSet_DataSUP_ACCT_NM: TStringField;
    CDSet_DataACCT_CD: TStringField;
    CDSet_DataACCT_NM: TStringField;
    CDSet_DataIN_ACCT_CD: TStringField;
    CDSet_DataIN_ACCT_NM: TStringField;
    CDSet_DataCD_YN: TStringField;
    CDSet_DataBS_PL: TStringField;
    CDSet_DataFIS_DTE: TStringField;
    CDSet_DataVENDOR: TStringField;
    CDSet_DataTITLE: TStringField;
    CDSet_DataGRP_ACCT_CD: TStringField;
    CDSet_DataSLPNO: TStringField;
    CDSet_DataD_MONY: TBCDField;
    CDSet_DataC_MONY: TBCDField;
    CDSet_DataREMAINDER: TBCDField;
    CDSet_DataMGTNO: TStringField;
    CDSet_DataCOST_NM: TStringField;
    CDSet_DataDEPT_NM: TStringField;
    CDSet_DataRP_VENDOR: TStringField;
    bbtnDateSelector: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure bbt_selectClick(Sender: TObject);
    procedure CDSet1AfterScroll(DataSet: TDataSet);
    procedure bbt_backClick(Sender: TObject);
    procedure bbt_nextClick(Sender: TObject);
    procedure sgd_dataDrawCell(Sender: TObject; ACol, ARow: Integer; Rect: TRect; State: TGridDrawState);
    procedure bbt_print2Click(Sender: TObject);
    procedure ed_from_acctChange(Sender: TObject);
    procedure combx_from_acctChange(Sender: TObject);
    procedure combx_hospiChange(Sender: TObject);
    procedure ed_hospiChange(Sender: TObject);
    procedure bbt_exitClick(Sender: TObject);
    procedure bbt_ExcelClick(Sender: TObject);
    procedure bbt_print3Click(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure bbtnDateSelectorClick(Sender: TObject);

   private
    { Private declarations }
    function SetSQLQuery(aCDSet: TADOQuery; aFrom_Dte, aTo_Dte, aPrior_Dte, aFrom_Acct, aTo_Acct, aHospi: string): Integer;

   public
    { Public declarations }

  end;

var
  GC1900S5: TGC1900S5;

implementation

uses
  mUtils, GCCommon, GCCMNDMT, GC1900B6, GC1900B7
, DebugPrint, uLoggerConst, uLogger;

{$R *.DFM}

function TGC1900S5.SetSQLQuery(aCDSet: TADOQuery; aFrom_Dte, aTo_Dte, aPrior_Dte, aFrom_Acct, aTo_Acct, aHospi: string): Integer;
begin
  Result := 0;
  try
    with aCDSet do begin
      SQL.Clear;
      SQL.Text :=
          'SELECT ''00'' KBN'
        + '     , B.SUP_ACCT_CD SUP_ACCT_CD, C.ACCT_NM SUP_ACCT_NM, B.ACCT_CD ACCT_CD'
        + '     , B.ACCT_NM ACCT_NM, CONVERT(VARCHAR, '''') IN_ACCT_CD, CONVERT(VARCHAR, '''') IN_ACCT_NM'
        + '     , CONVERT(VARCHAR, '''') CD_YN, CONVERT(VARCHAR, '''') BS_PL, CONVERT(VARCHAR, ''00'') FIS_DTE'
        + '     , CONVERT(VARCHAR, '''') VENDOR, ''전월(일)이월'' TITLE, CONVERT(VARCHAR, '''') GRP_ACCT_CD, CONVERT(VARCHAR, '''') SLPNO'
        + '     , IsNull(sum( (case when B.CD_YN =''D'' then isnull(D.MD_SUM,0) - isnull(D.MC_SUM,0) else 0 end )) ,0) D_MONY'
        + '     , IsNull(sum( (case when B.CD_YN =''C'' then isnull(D.MC_SUM,0) - isnull(D.MD_SUM,0) else 0 end )) ,0) C_MONY'
        + '     , IsNull(sum( (case when B.CD_YN =''D'' then isnull(D.MD_SUM,0) - isnull(D.MC_SUM,0) else isnull(D.MC_SUM,0) - isnull(D.MD_SUM,0) end)) ,0) REMAINDER'
        + '     , CONVERT(VARCHAR, '''') MGTNO, CONVERT(VARCHAR, '''') COST_NM, CONVERT(VARCHAR, '''') DEPT_NM, CONVERT(VARCHAR, '''') RP_VENDOR'
        + '  FROM GCCACCTT B, GCCACCTT C,'
          (*월별요약에서 FROM일지난달까지의 계정잔액구함 - 전월(일)이월액 구하기*)
        + '          (SELECT ACCT_CD,                                                              '
        + '                  MD_SUM ,                                                              '
        + '                  MC_SUM                                                                '
        + '             FROM GCSSSMNT                                                              '
        + '            WHERE FIS_YR       = substring(''' + aFrom_Dte + '''  , 1,4)                '
        + '              AND FIS_MONTH    < substring(''' + aFrom_Dte + '''  , 5,2)                '
        + '              AND ACCT_CD BETWEEN isnull(rtrim(''' + aFrom_Acct + ''')  , ACCT_CD)      '
        + '                              AND isnull(rtrim(''' + aTo_Acct + ''')  , ACCT_CD)      '
        + '              AND HOSPI      LIKE isnull( rtrim (''' + aHospi + ''' ), ''%'')            '
        + '              AND MGTITEM1 IS NULL                                                      '
        + '              AND MGTITEM2 IS NULL                                                      '
        + '              AND MGTITEM3 IS NULL                                                      '
        + '          UNION ALL                                                                     '
          (*전표에서 당월의 1일에서 FROM전일까지 계정잔액구함 - 전월(일)이월액 구하기*)
        + '           SELECT ACCT_CD       ,                                                       '
        + '                  D_MONY  MD_SUM,                                                       '
        + '                  C_MONY  MC_SUM                                                        '
        + '             FROM GCSLIPFT                                                              '
        + '            WHERE FIS_DTE BETWEEN substring(''' + aFrom_Dte + ''' , 1,6)  || ''01''    '
        + '                              AND ''' + aPrior_Dte + '''                               '
        + '              AND ACCT_CD BETWEEN isnull(''' + aFrom_Acct + '''  , ACCT_CD)             '
        + '                              AND isnull(''' + aTo_Acct + '''  , ACCT_CD)             '
        + '              AND HOSPI     LIKE isnull( rtrim (''' + aHospi + ''' ), ''%'')     )   D   '
        + '  WHERE B.ACCT_CD  BETWEEN isnull( rtrim(''' + aFrom_Acct + ''')  ,B.ACCT_CD)           '
        + '                       AND isnull( rtrim(''' + aTo_Acct + ''')  ,B.ACCT_CD)           '
        + '    AND B.LEVL         = 3                                                              '
        + '    AND D.ACCT_CD      =* B.ACCT_CD                                                     '
        + '    AND C.ACCT_CD      = B.SUP_ACCT_CD                                                  '
        + ' GROUP BY B.SUP_ACCT_CD, C.ACCT_NM,  B.ACCT_CD, B.ACCT_NM, B.CD_YN                      '
        + '   UNION ALL                                                                            '
        + '     SELECT  /* + ORDERED USE_HASH(A D) */                                              '
        + '             ''99''||substring(A.FIS_DTE, 1,6)                        KBN        ,      '
        + '             C.ACCT_CD                                                SUP_ACCT_CD,      '
        + '             C.ACCT_NM                                                SUP_ACCT_NM,      '
        + '             B.ACCT_CD                                                ACCT_CD    ,      '
        + '             B.ACCT_NM                                                ACCT_NM    ,      '
        + '             B.IN_ACCT_CD                                             IN_ACCT_CD ,      '
        + '             B.IN_ACCT_NM                                             IN_ACCT_NM ,      '
        + '             B.CD_YN                                                  CD_YN      ,      '
        + '             ( case when B.PL_YN =''Y'' then ''PL''                                     '
        + '                    else (case when B.BS_YN = ''Y'' then ''BS'' else '''' end)          '
        + '                end )                                                 BS_PL,            '
        + '             A.FIS_DTE                                                FIS_DTE    ,      '
        + '             (case when A.SLP_CD = ''5'' then isnull(E.VENDOR_NM, A.VENDOR) else isnull(G.DEPT_NM, A.COST_UNT) end) VENDOR, '
        + '             A.TITLE                                                                       TITLE      ,                     '
        + '             (case when isnull(A.C_MONY,0) =0 then D.C_TITLE else D.D_TITLE end)           GRP_ACCT_CD,                     '
        + '             (A.SLP_CD||''-''||A.BIL_NO)                                                   SLPNO      ,                     '
        + '             isnull(A.D_MONY,0)                                                            D_MONY     ,                     '
        + '             isnull(A.C_MONY,0)                                                            C_MONY     ,                     '
        + '             isnull(( case when B.CD_YN =''D'' then isnull(D_MONY,0) - isnull(C_MONY,0) else  isnull(C_MONY,0) - isnull(D_MONY,0) end), 0) REMAINDER, '
        + '             A.MGTNO                                                       MGTNO      , '
        + '             isnull(G.DEPT_NM, A.COST_UNT)                                 COST_NM    , '
        + '             isnull(F.DEPT_NM, A.DEPT_CD )                                 DEP_NM     , '
        + '             (case A.BIL_CD when ''1'' then isnull(E.VENDOR_NM, A.VENDOR)               '
        + '                            when ''2'' then H.DEPT_NM                                   '
        + '                            when ''4'' then K.CODNAME                                   '
        + '                            else  VENDOR                                                '
        + '               end )                                                       RP_VENDOR    '
        + '        FROM  GCSLIPFT A ,                                                              '
        + '              GCCACCTT C,                                                               '
          (*상대계정 제좌OR특정계정과목 *)
        + '              (SELECT FIS_DTE, SLP_CD, BIL_NO ,                                         '
        + '                      (case when sum( (case when SIGN(D_MONY-1)=1 then 1 else 0 end))=1 then MAX((case when SIGN(D_MONY-1)=1 then ACCT_CD else '' '' end)) else  ''제좌'' end ) D_TITLE , '
        + '                      (case when sum( (case when SIGN(C_MONY-1)=1 then 1 else 0 end))=1 then MAX((case when SIGN(C_MONY-1)=1 then ACCT_CD else '' '' end)) else  ''제좌'' end ) C_TITLE   '
        + '                FROM GCSLIPFT                                                           '
        + '               WHERE FIS_DTE BETWEEN ''' + aFrom_Dte + '''                              '
        + '                                 AND ''' + aTo_Dte + '''                              '
        + '            GROUP BY FIS_DTE, SLP_CD, BIL_NO) D,                                        '
          (*입력계정의 계정명과 입력계정의 목계정의 정보 가져오기위한 테이블*)
        + '             (SELECT   A.ACCT_CD      IN_ACCT_CD    ,                                   '
        + '                       A.ACCT_NM      IN_ACCT_NM    ,                                   '
        + '                       C.ACCT_CD      ACCT_CD       ,                                   '
        + '                       C.ACCT_NM      ACCT_NM       ,                                   '
        + '                       C.LEVL         LEVL          ,                                   '
        + '                       C.SUP_ACCT_CD  SUP_ACCT_CD   ,                                   '
        + '                       C.CD_YN        CD_YN         ,                                   '
        + '                       C.BS_YN        BS_YN         ,                                   '
        + '                       C.PL_YN        PL_YN                                             '
        + '               FROM  GCCACCTT A                                                         '
        + '                    ,GCCACCTT C                                                         '
        + '                    ,(SELECT DISTINCT                                                   '
        + '                             A.ACCT_CD, B.ACCT_NM, A.SUP_ACCT_CD, A.LEVL                '
        + '                        FROM GCCACCTT_CON A, GCCACCTT B                                 '
        + '                       WHERE A.ACCT_CD = B.ACCT_CD                                      '
        + '                         AND B.LEVL >= 3                                                '
        + '                         AND A.ACCT3 IN                                                 '
        + '                             (SELECT ACCT_CD                                            '
        + '                                FROM GCCACCTT                                           '
        + '                               WHERE LEVL = 3                                           '
        + '                                 AND ACCT_CD BETWEEN isnull(''' + aFrom_Acct + '''  , ACCT_CD)        '
        + '                                                 AND isnull(''' + aTo_Acct + '''  , ACCT_CD) ))  B  '
        + '              WHERE A.IN_ACCT_YN = ''Y''                                                '
        + '                AND B.ACCT_CD    = (CASE WHEN A.LEVL = 3 THEN A.ACCT_CD ELSE A.SUP_ACCT_CD END)      '
        + '                AND C.ACCT_CD    = (CASE WHEN B.LEVL = 3 THEN B.ACCT_CD ELSE B.SUP_ACCT_CD END) ) B  '
        + '        ,(SELECT BIZSNO, VENDOR_NM                                                      '
        + '            FROM GEVNDIFT                                                               '
        + '           WHERE isnull(VALID, ''Y'') != ''N'')  E                                      '
        + '        ,CCDEPART F                                                                     '
        + '        ,CCDEPART G                                                                     '
        + '        ,CCDEPART H                                                                     '
        + '        ,(SELECT CCD, CODNAME                                                           '
        + '            FROM CCCODEST                                                               '
        + '           WHERE CODEGUBN = ''107'')  K                                                 '
        + '       WHERE  A.HOSPI        LIKE isnull( rtrim (''' + aHospi + ''' ), ''%'')            '
        + '         AND  A.FIS_DTE      = D.FIS_DTE                                                '
        + '         AND  A.SLP_CD       = D.SLP_CD                                                 '
        + '         AND  A.BIL_NO       = D.BIL_NO                                                 '
        + '         AND  B.IN_ACCT_CD   = A.ACCT_CD                                                '
        + '         AND  C.ACCT_CD      = B.SUP_ACCT_CD                                            '
        + '         AND  E.BIZSNO       =* A.VENDOR                                                '
        + '         AND  F.DEPT_CD      =* A.DEPT_CD                                               '
        + '         AND  G.DEPT_CD      =* A.COST_UNT                                              '
        + '         AND  H.DEPT_CD      =* A.VENDOR                                                '
        + '         AND  K.CCD          =* A.VENDOR                                                '
        + '    ORDER BY  ACCT_CD, KBN , IN_ACCT_CD, FIS_DTE, SLPNO                                 ';
      LogWrite(TraceValue, 'TGC1900S5', 'SetSQLQuery' + CRLF + SQLDebug(aCDSet));
      Open;
    end;
  except
    Result := 0;
    Exit;
  end;
  Result := 1;
end;

procedure TGC1900S5.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
  CDSet1.Close;
end;

procedure TGC1900S5.FormShow(Sender: TObject);
var
  sCodeNm: string;
begin
  sgd_data.Cells[ 0, 0] := '세목계정';
  sgd_data.Cells[ 1, 0] := '회계일자';
  sgd_data.Cells[ 2, 0] := '거래처';
  sgd_data.Cells[ 3, 0] := '적요';
  sgd_data.Cells[ 4, 0] := '전표번호';
  sgd_data.Cells[ 5, 0] := '상대계정';
  sgd_data.Cells[ 6, 0] := '차변';
  sgd_data.Cells[ 7, 0] := '대변';
  sgd_data.Cells[ 8, 0] := '잔액';
  sgd_data.Cells[ 9, 0] := '관리번호';
  sgd_data.Cells[10, 0] := '신청부서';
  sgd_data.Cells[11, 0] := '작성부서';
  sgd_data.Cells[12, 0] := '상대처';

  dtp_from_dte.Date := StrToDate(Copy(GetSysDate, 1, 10));
  dtp_to_dte.Date   := dtp_from_dte.Date;

  combx_from_acct.Items.Clear;
  combx_to_acct.Items.Clear;

  with GCCmnDMS do begin
    if not (CDSet18.Active) then CDSet18.Open;
    CDSet18.DisableControls;

    CDSet18.First;
    while not (CDSet18.Eof) do                  //사업장 콤보박스에 정보
    begin
       sCodeNm := StrPAD(CDSet18.FieldByName('CODNAME').Value, 50, ' ', 'R')
          + CDSet18.FieldByName('CCD').Value;
       combx_hospi.Items.Append(sCodeNm);
       CDSet18.Next;
    end;
    CDSet18.EnableControls;
    if not CDSetAC.Active then
       CDSetAC.Open;

////// 2010-03-31
      (* GCCmnDMS.CDSetAC에서 입력계정인것들만 가져와서 콤보에 설정*)
//      CDCursor.Clone(GCCmnDMS.CDSetAC);
//      CDCursor.Filtered := False;
//      CDCursor.Filter := 'levl = 3 ';
      //    CDCursor.IndexFieldNames := 'acct_nm';
//      CDCursor.Filtered := True;

      CDCursor.Close;
      CDCursor.SQL.Clear;
      CDCursor.SQL.Add(' SELECT * FROM GCCACCTT                      ');
      CDCursor.SQL.Add('  WHERE LEVL = 3                             ');
      CDCursor.SQL.Add('    AND ISNULL(RTRIM(VALID), ''Y'') <> ''N'' ');
      CDCursor.SQL.Add('  order by ACCT_CD ');
      CDCursor.Open;

////////////////////////

      CDCursor.First;
      while not (CDCursor.Eof) do                 //계정과목종류 콤보박스에 정보
      begin
         sCodeNm := StrPAD(CDCursor.FieldByName('ACCT_NM').Value, 30, ' ', 'R')
            + CDCursor.FieldByName('ACCT_CD').Value;
         combx_from_acct.Items.Append(sCodeNm);
         combx_to_acct.Items.Append(sCodeNm);
         CDCursor.Next;
      end;

///// 2010-03-31
//      CDCursor.Close;
//      CDCursor.Free;
/////////////////////
  end;                                           //end-with
end;

procedure TGC1900S5.bbt_selectClick(Sender: TObject);
begin
   ClearStringGrid(sgd_data, 2);
   bbt_back.Enabled := False;
   bbt_next.Enabled := False;
   bbt_print1.Enabled := False;
   bbt_print2.Enabled := False;
   bbt_print3.Enabled := False;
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
//   CDSet1.DisableControls;
//   CDSEt1.Filtered := False;
//   CDSet1.Filter := 'levl = 3 ';
//   if not ((ed_from_acct.Text = '') and (ed_to_acct.Text = '')) then
//      CDSet1.Filter := CDSet1.Filter
//         + 'and acct_cd  >= ''' + ed_from_acct.Text + ''' '
//         + 'and acct_cd  <= ''' + ed_to_acct.Text + ''' ';

   CDSet1.Clone(CDCursor);
   CDSet1.DisableControls;
   CDSEt1.Filtered := False;
   CDSet1.Filter   := '';

   if not ((ed_from_acct.Text = '') and (ed_to_acct.Text = '')) then
      CDSet1.Filter :=
           '    acct_cd  >= ''' + ed_from_acct.Text + ''' '
         + 'and acct_cd  <= ''' + ed_to_acct.Text + ''' ';
///////////////////////////

   //  CDSet1.IndexFieldNames := 'acct_cd';
   CDSet1.Filtered := True;

   if not CDSet1.Eof then
   begin
      //    CDSet1.IndexFieldNames := 'acct_cd';
      bbt_back.Enabled := True;
      bbt_next.Enabled := True;
      bbt_print1.Enabled := True;
      bbt_print2.Enabled := True;
      bbt_print3.Enabled := True;
      bbt_Excel.Enabled := True;
      CDSet1.First;
   end;
   CDSet1.EnableControls;

end;

procedure TGC1900S5.CDSet1AfterScroll(DataSet: TDataSet);
var
   rc: LongInt;
   iLp: Integer;
   fAmt, fMDSum, fMCSum, fDSum, fCSum: Double;
   fACDSum, fACCSum: Double;
   sOldMM, sOld_inAcctCD: string;
   lsFrom_Dte, lsPrior_Dte, lsTo_Dte, lsFrom_Acct, lsTo_Acct, lsHospi: string;
begin
  if bbt_Next.Enabled = False then Exit;

  sOldMM          := '';
  sOld_inAcctCD   := '';
  fMDSum          :=  0;
  fMCSum          :=  0;
  fDSum           :=  0;
  fCSum           :=  0;
  fACDSum         :=  0;
  fACCSum         :=  0;
  fAmt            :=  0;

  ClearStringGrid(sgd_data, 2);
  lsFrom_Dte    := FormatDateTime('YYYYMMDD', dtp_from_dte.Date);
  lsPrior_Dte   := FormatDateTime('YYYYMMDD', dtp_from_dte.Date - 1);
  lsTo_Dte      := FormatDateTime('YYYYMMDD', dtp_to_dte.Date);
  lsFrom_Acct   := CDSet1.FieldByName('acct_cd').AsString;
  lsTo_Acct     := CDSet1.FieldByName('acct_cd').AsString;
  lsHospi       := Trim(ed_hospi.Text);

  try
    ShowWait(001);                              (* 작업처리 표시화면 show *)
    Application.ProcessMessages;

    with CDSet_Data do begin
      SQL.Clear;
      //DataSet의 sql문 설정
      SetSQLQuery(CDSet_Data, lsFrom_Dte, lsTo_Dte, lsPrior_Dte, lsFrom_Acct, lsTo_Acct, lsHospi);
      Open;
      if RecordCount < 1 then begin
        MessageDlgTimer('조회자료가 없습니다.');
        Exit;
      end;
      First;
      ed_sup_acct_nm.Text := FieldByName('SUP_ACCT_CD').AsString + ' ' + FieldByName('SUP_ACCT_NM').AsString;
      ed_acct_nm.Text := FieldByName('ACCT_CD').AsString + ' ' + FieldByName('ACCT_NM').AsString;

      while not (Eof) do begin
        if FieldByName('FIS_DTE').AsString <> '00' then begin
          (* 월별 계정소계 *)
          if ((FieldByName('IN_ACCT_CD').AsString) <> sOld_inAcctCD) or
             ((Copy(FieldByName('FIS_DTE').AsString, 1, 6) <> sOldMM) and (sOldMM <> '')) then
          begin
            if sOld_inAcctCD <> '' then begin
              (* 계정 소계 출력 *)
              sgd_data.RowCount := sgd_data.RowCount + 1;
              sgd_data.Cells[3, sgd_data.RowCount - 1] := Format('%-10s', [sOld_inAcctCD]) + '소계';
              sgd_data.Cells[6, sgd_data.RowCount - 1] := FormatFloat('#,##0', fACDSum);
              sgd_data.Cells[7, sgd_data.RowCount - 1] := FormatFloat('#,##0', fACCSum);

              fACDSum := 0;
              fACCSum := 0;
            end;
            sOld_inAcctCD := FieldByName('IN_ACCT_CD').AsString;
          end;

            (* 월소계, 출력*)
            if (Copy(FieldByName('FIS_DTE').AsString, 1, 6) <> sOldMM) then
            begin
               if sOldMM <> '' then
               begin                           (* 소계 출력 *)
                  sgd_data.RowCount := sgd_data.RowCount + 1;
                  sgd_data.Cells[3, sgd_data.RowCount - 1] := FormatMaskText('####-##;0;', sOldMM) + '   월계';
                  sgd_data.Cells[6, sgd_data.RowCount - 1] := FormatFloat('#,##0', fMDSum);
                  sgd_data.Cells[7, sgd_data.RowCount - 1] := FormatFloat('#,##0', fMCSum);

                  sgd_data.RowCount := sgd_data.RowCount + 1;
                  sgd_data.Cells[3, sgd_data.RowCount - 1] := FormatMaskText('####-##;0;', sOldMM) + '   누계';
                  sgd_data.Cells[6, sgd_data.RowCount - 1] := FormatFloat('#,##0', fDSum);
                  sgd_data.Cells[7, sgd_data.RowCount - 1] := FormatFloat('#,##0', fCSum);
                  sgd_data.Cells[8, sgd_data.RowCount - 1] := FormatFloat('#,##0', fAmt);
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

         if sgd_data.Cells[3, 1] <> '' then
            sgd_data.RowCount := sgd_data.RowCount + 1;

         if FieldByName('FIS_DTE').AsString <> '00' then
         begin
            sgd_data.Cells[0, sgd_data.Rowcount - 1] := FieldByName('IN_ACCT_NM').AsString;
            sgd_data.Cells[1, sgd_data.RowCount - 1] := FormatMaskText('####-##-##;0;', FieldByName('FIS_DTE').AsString);

            fACDSum := fACDSum + FieldByName('D_MONY').AsFloat;
            fACCSum := fACCSum + FieldByName('C_MONY').AsFloat;

            fMDSum := fMDSum + FieldByName('D_MONY').AsFloat;
            fMCSum := fMCSum + FieldByName('C_MONY').AsFloat;
         end;

         (* Data Display *)
         sgd_data.Cells[2, sgd_data.RowCount - 1] := FieldByName('RP_VENDOR').AsString; //FieldByName('VENDOR').AsString 2001-06-14 수정 ;
         sgd_data.Cells[3, sgd_data.RowCount - 1] := FieldByName('TITLE').AsString;
         sgd_data.Cells[4, sgd_data.RowCount - 1] := FieldByName('SLPNO').AsString;
         sgd_data.Cells[5, sgd_data.RowCount - 1] := FieldByName('GRP_ACCT_CD').AsString;
         sgd_data.Cells[6, sgd_data.RowCount - 1] := FormatFloat('#,##0', FieldByName('D_MONY').AsFloat);
         sgd_data.Cells[7, sgd_data.RowCount - 1] := FormatFloat('#,##0', FieldByName('C_MONY').AsFloat);
         fAmt := fAmt + FieldByName('REMAINDER').AsFloat;
         sgd_data.Cells[8, sgd_data.RowCount - 1] := FormatFloat('#,##0', fAmt);
         sgd_data.Cells[9, sgd_data.RowCount - 1] := FieldByName('MGTNO').AsString;
         sgd_data.Cells[10, sgd_data.RowCount - 1] := FieldByName('COST_NM').AsString;
         sgd_data.Cells[11, sgd_data.RowCount - 1] := FieldByName('DEPT_NM').AsString;
         sgd_data.Cells[12, sgd_data.RowCount - 1] := FieldByName('RP_VENDOR').AsString;

         fDSum := fDsum + FieldByName('D_MONY').AsFloat;
         fCSum := fCSum + FieldByName('C_MONY').AsFloat;
         Next;
      end;
      StatusBar1.SimpleText := '조회건수 총 ' + IntToStr(CDSet_Data.RecordCount) + ' 건';
    end;

      (* 마지막 계정 소계 출력 *)
      if sOld_inAcctCD <> '' then
      begin
         sgd_data.RowCount := sgd_data.RowCount + 1;
         sgd_data.Cells[3, sgd_data.RowCount - 1] := Format('%-10s', [sOld_inAcctCD]) + '소계';
         sgd_data.Cells[6, sgd_data.RowCount - 1] := FormatFloat('#,##0', fACDSum);
         sgd_data.Cells[7, sgd_data.RowCount - 1] := FormatFloat('#,##0', fACCSum);

         fACDSum := 0;
         fACCSum := 0;
      end;

      (* 마지막 소계 출력 *)
      if sOldMM <> '' then
      begin
         sgd_data.RowCount := sgd_data.RowCount + 1;
         sgd_data.Cells[3, sgd_data.RowCount - 1] := FormatMaskText('####-##;0;', sOldMM) + '   월계';
         sgd_data.Cells[6, sgd_data.RowCount - 1] := FormatFloat('#,##0', fMDSum);
         sgd_data.Cells[7, sgd_data.RowCount - 1] := FormatFloat('#,##0', fMCSum);

         sgd_data.RowCount := sgd_data.RowCount + 1;
         sgd_data.Cells[3, sgd_data.RowCount - 1] := FormatMaskText('####-##;0;', sOldMM) + '   누계';
         sgd_data.Cells[6, sgd_data.RowCount - 1] := FormatFloat('#,##0', fDSum);
         sgd_data.Cells[7, sgd_data.RowCount - 1] := FormatFloat('#,##0', fCSum);
         sgd_data.Cells[8, sgd_data.RowCount - 1] := FormatFloat('#,##0', fAmt);
      end;

   finally
      HideWait;                                   (*작업처리표시화면 Free*)
   end;
end;

procedure TGC1900S5.bbt_backClick(Sender: TObject);
begin
   if (ed_from_acct.Text <> '') and
      (ed_to_acct.Text <> '') and
      (ed_from_acct.Text = ed_to_acct.Text) then
      Exit;
   if not CDSet1.Bof then
      CDset1.Prior;
end;

procedure TGC1900S5.bbt_nextClick(Sender: TObject);
begin
   if (ed_from_acct.Text <> '') and
      (ed_to_acct.Text <> '') and
      (ed_from_acct.Text = ed_to_acct.Text) then
      Exit;

   if not CDSet1.EOF then
      CDSet1.Next;
end;

procedure TGC1900S5.sgd_dataDrawCell(Sender: TObject; ACol, ARow: Integer;
   Rect: TRect; State: TGridDrawState);
var
   TW: integer;
begin
   (* 컬럼들의 left, center, right 정렬하기 *)
   with sgd_data.Canvas do
   begin
      if ACol >= 3 then
      begin
         if Pos('소계', sgd_data.Cells[3, ARow]) > 0 then
         begin
            Brush.color := $00EADADA;
            Font.Color := clBlack;
         end;

         if Pos('월계', sgd_data.Cells[3, ARow]) > 0 then
         begin
            Brush.color := $00CADADA;
            Font.Color := clBlack;
         end;
         if Pos('누계', sgd_data.Cells[3, ARow]) > 0 then
         begin
            Brush.color := $00BADADA;
            Font.Color := clBlack;
         end;
      end;

      FillRect(Rect);
      TW := TextWidth(sgd_data.Cells[ACol, ARow]);

      if ARow = 0 then                            //title행은 중앙 정렬
         TextOut((Rect.Left + Rect.Right - TW) div 2, Rect.Top + 2, sgd_data.Cells[ACol, ARow])
      else
      begin
         if ACol in [6, 7, 8] then                //금액은 오른쪽 정렬
            TextOut(Rect.Right - TW - 2, Rect.Top + 2, sgd_data.Cells[ACol, ARow])
         else
            if ACol = 1 then                      //회계일 중앙정렬
            TextOut((Rect.Left + Rect.Right - TW) div 2, Rect.Top + 2, sgd_data.Cells[ACol, ARow])
         else
            TextOut(Rect.Left + 2, Rect.Top + 2, sgd_data.Cells[ACol, ARow]);
      end;
   end;

end;

procedure TGC1900S5.bbt_print2Click(Sender: TObject);
var
   lsFrom_Dte, lsPrior_Dte, lsTo_Dte, lsFrom_Acct, lsTo_Acct, lsHospi: string;
begin
   try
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

      ShowWait(001);                              (* 작업처리 표시화면 show *)
      Application.ProcessMessages;

      GC1900R7 := TGC1900R7.Create(Application);

      GC1900R7.CDSet1.Close;
      GC1900R7.qrlbl_Term.Caption := DateToStr(dtp_from_dte.Date) + ' - ' +
         DateToStr(dtp_to_dte.Date);
      GC1900R7.qrlbl_hospi.Caption := combx_hospi.Text;

      //DataSet의 sql문 설정
      GC1900R7.CDSet1.SQL.Clear;
      SetSQLQuery(GC1900R7.CDSet1, lsFrom_Dte, lsTo_Dte, lsPrior_Dte, lsFrom_Acct, lsTo_Acct, lsHospi);
      GC1900R7.CDSet1.Open;
      HideWait;                                   (*작업처리표시화면 Free*)
      if GC1900R7.CDSet1.Eof then
         MessageDlg('출력자료가 없습니다.', mtWarning, [mbOK], 0)
      else
         GC1900R7.QuickRep1.PreviewModal;

   finally
      GC1900R7.CDSet1.CLose;
      GC1900R7.QuickRep1.Free;
      GC1900R7.Free;
      GC1900R7 := nil;
      Application.ProcessMessages;
   end;

end;

procedure TGC1900S5.ed_from_acctChange(Sender: TObject);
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
      (*계정From설정시 To는 Default로 From값을 가짐*)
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
      if tmpEdit.Text = Copy(tmpCombo.Items.Strings[i], 31, 5) then
      begin
         tmpCombo.ItemIndex := i;
         break;
      end;
   end;

end;

procedure TGC1900S5.combx_from_acctChange(Sender: TObject);
begin
   if Sender = combx_from_acct then
      ed_from_acct.Text := TRim(Copy(combx_from_acct.Text, 31, 10))
   else
      ed_to_acct.Text := TRim(Copy(combx_to_acct.Text, 31, 10));
end;

procedure TGC1900S5.combx_hospiChange(Sender: TObject);
begin
   ed_hospi.Text := TRim(Copy(combx_hospi.Text, 51, 10));
end;

procedure TGC1900S5.ed_hospiChange(Sender: TObject);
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

procedure TGC1900S5.bbt_exitClick(Sender: TObject);
begin
   Close;
end;

procedure TGC1900S5.bbt_ExcelClick(Sender: TObject);
begin
   sgd_Data.ColCount := 13;
   GridToExcel(sgd_Data);
   sgd_Data.ColCount := 9;
end;

procedure TGC1900S5.bbt_print3Click(Sender: TObject);
var
   lsFrom_Dte, lsPrior_Dte, lsTo_Dte, lsFrom_Acct, lsTo_Acct, lsHospi: string;
begin
   try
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

      ShowWait(001);                              (* 작업처리 표시화면 show *)
      Application.ProcessMessages;

      GC1900R6 := TGC1900R6.Create(Application);
      //DataSet의 sql문 설정
      GC1900R6.CDSet1.SQL.Clear;
      SetSQLQuery(GC1900R6.CDSet1, lsFrom_Dte, lsTo_Dte, lsPrior_Dte, lsFrom_Acct, lsTo_Acct, lsHospi);
      GC1900R6.CDSet1.Open;
      GC1900R6.qrlbl_Term.Caption := DateToStr(dtp_from_dte.Date) + ' - ' +
         DateToStr(dtp_to_dte.Date);
      GC1900R6.qrlbl_hospi.Caption := combx_hospi.Text;

      GC1900R6.CDSet1.Open;
      HideWait;                                   (*작업처리표시화면 Free*)
      if GC1900R6.CDSet1.Eof then
         MessageDlg('출력자료가 없습니다.', mtWarning, [mbOK], 0)
      else
         GC1900R6.QuickRep1.PreviewModal;

   finally
      GC1900R6.CDSet1.CLose;
      GC1900R6.QuickRep1.Free;
      GC1900R6.Free;
      GC1900R6 := nil;
      Application.ProcessMessages;
   end;
end;

procedure TGC1900S5.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = vk_RETURN then
      PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGC1900S5.bbtnDateSelectorClick(Sender: TObject);
begin
   getSearchDateRange(dtp_from_dte, dtp_to_dte);
end;

end.

