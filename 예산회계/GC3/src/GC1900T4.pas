unit GC1900T4;

interface

uses
   Windows , Messages, SysUtils, Classes  , Graphics ,
   Controls, Forms   , Dialogs , myDialogs, Grids    ,
   ComCtrls, StdCtrls, Buttons , Db       , DBClient ,
   ExtCtrls, Mask    , Menus   , ADODB    , MaskUtils,
   DBCtrls  ;

type
   TGC1900S4 = class(TForm)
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
      bbt_exit: TBitBtn;
      Label6: TLabel;
      Label7: TLabel;
      bbt_next: TSpeedButton;
      bbt_back: TSpeedButton;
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
      bbt_print1: TBitBtn;
      bbt_print2: TBitBtn;
      bbt_Excel2: TBitBtn;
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
      CDSet_DataHOSPI: TStringField;
      CDSet_DataLuHOSPI: TStringField;
      bbt_Excel: TBitBtn;
      StatusBar1: TStatusBar;
      Panel4: TPanel;
      CDSet1ACCT_CD: TStringField;
      CDSet1ACCT_BLN: TIntegerField;
      CDSet1ACCT1: TStringField;
      CDSet1ACCT2: TStringField;
      CDSet1ACCT3: TStringField;
      CDSet1ACCT4: TStringField;
      CDSet1ACCT5: TStringField;
      CDSet1ACCT_NM: TStringField;
      CDSet1VALID: TStringField;
      CDSet1REGDTE: TStringField;
      CDSet1REG_USR: TStringField;
      CDSet1UPDT_DTE: TStringField;
      CDSet1UPDTPS: TStringField;
      CDSet1OLD_CD: TStringField;
      CDSet1CD_YN: TStringField;
      CDSet1LEVL: TIntegerField;
      CDSet1D_MONY_CD: TStringField;
      CDSet1C_MONY_CD: TStringField;
      CDSet1BIL_CD: TStringField;
      CDSet1SUP_ACCT_CD: TStringField;
      CDSet1IN_ACCT_YN: TStringField;
      CDSet1BS_YN: TStringField;
      CDSet1PL_YN: TStringField;
      CDSet1CFLOW_YN: TStringField;
      CDSet1TB_YN: TStringField;
      CDSet1BUD_CD: TStringField;
      CDSet1BUD_AGRE_YN: TStringField;
      CDSet1VENDOR_YN: TStringField;
      CDSet1BNK_YN: TStringField;
      CDSet1ACCNO_YN: TStringField;
      CDSet1MGTNO_YN: TStringField;
      CDSet1EXC_RAT_YN: TStringField;
      CDSet1NOFX_ACCT_YN: TStringField;
      CDSet1SDTE_YN: TStringField;
      CDSet1EDTE_YN: TStringField;
      CDSet1MGTITEM1_NM: TStringField;
      CDSet1MGTITEM2_NM: TStringField;
      CDSet1MGTITEM3_NM: TStringField;
      CDSet1D_ACCT_CD: TStringField;
      CDSet1C_ACCT_CD: TStringField;
      CDSet1DPRC_YN: TStringField;
      CDSet1BUD_CALC: TStringField;
      CDSet1MSTER_CD: TStringField;
      CDSet1PASS_YN: TStringField;
      CDSet1LEASE_YN: TStringField;
      CDSet1RENT_YN: TStringField;
      CDSet1BUD_YN: TStringField;
      CDSet1BUD_ACCT_CD: TStringField;
      bbtnDateSelector: TBitBtn;
    Memo1: TMemo;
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
      procedure bbt_print3Click(Sender: TObject);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure bbt_Excel2Click(Sender: TObject);
      procedure sgd_dataDblClick(Sender: TObject);
      procedure bbtnDateSelectorClick(Sender: TObject);
      procedure FormDestroy(Sender: TObject);
   private
      { Private declarations }
      function SetSQLQuery(aCDSet: TADOQuery; aFrom_Dte, aTo_Dte, aPrior_Dte, aFrom_Acct, aTo_Acct, aHospi: string): Integer;
   public
      { Public declarations }
   end;

var
   GC1900S4: TGC1900S4;

implementation

uses mUtils, GCCommon, GCCMNDMT, GC1900B4, GC1900B5, GC1100T;

{$R *.DFM}

function TGC1900S4.SetSQLQuery(aCDSet: TADOQuery; aFrom_Dte, aTo_Dte, aPrior_Dte, aFrom_Acct, aTo_Acct, aHospi: string): Integer;
begin
   Result := 0;

   try
      with aCDSet do
      begin
         SQL.Clear;
         SQL.Text := ' SELECT  B.SUP_ACCT_CD                     SUP_ACCT_CD                            ' + #13
            + '         ,C.ACCT_NM                               SUP_ACCT_NM                            ' + #13
            + '         ,B.ACCT_CD                               ACCT_CD                                ' + #13
            + '         ,B.ACCT_NM                               ACCT_NM                                ' + #13
            //  + '     ,   CONVERT(VARCHAR,''''  )              CD_YN                                  '
            + '         ,B.CD_YN                                 CD_YN                                  ' + #13
            + '         ,CONVERT(VARCHAR,''''  )                 BS_PL                                  ' + #13
            + '         ,CONVERT(VARCHAR,''00'')                 FIS_DTE                                ' + #13
            + '         ,CONVERT(VARCHAR,''''  )                 VENDOR                                 ' + #13
            + '         ,''전월(일)이월''                        TITLE                                  ' + #13
            + '         ,CONVERT(VARCHAR,'''')                   GRP_ACCT_CD                            ' + #13
            + '         ,CONVERT(VARCHAR,'''')                   SLPNO                                  ' + #13
            + '         ,sum(isnull(D.MD_SUM,0))                 D_MONY                                 ' + #13
            + '         ,sum(isnull(D.MC_SUM,0))                 C_MONY                                 ' + #13
            + '         ,isnull(sum((CASE when B.CD_YN =''D'' then isnull(D.MD_SUM,0) - isnull(D.MC_SUM,0) else isnull(D.MC_SUM,0) - isnull(D.MD_SUM,0) end)) ,0) REMAINDER  ' + #13
            + '         ,CONVERT(VARCHAR,'''')                   MGTNO                                  ' + #13
            + '         ,CONVERT(VARCHAR,'''')                   COST_NM                                ' + #13
            + '         ,CONVERT(VARCHAR,'''')                   DEPT_NM                                ' + #13
            + '         ,CONVERT(VARCHAR,'''')                   RP_VENDOR                              ' + #13
            + '         ,CONVERT(VARCHAR,'''')                   HOSPI                                  ' + #13
            + '     FROM GCCACCTT B, GCCACCTT C,                                                        ' + #13
            (*월별요약에서 FROM일지난달까지의 계정잔액구함 - 전월(일)이월액 구하기*)
            + '          (SELECT  ACCT_CD                                                               ' + #13
            + '                  ,MD_SUM                                                                ' + #13
            + '                  ,MC_SUM                                                                ' + #13
            + '                  ,HOSPI                                                                 ' + #13
            + '             FROM GCSSSMNT                                                               ' + #13
            + '            WHERE FIS_YR       = substring(''' + aFrom_Dte + '''  , 1,4)                 ' + #13
            + '              AND FIS_MONTH    < substring(''' + aFrom_Dte + '''  , 5,2)                 ' + #13
            + '              AND ACCT_CD BETWEEN isnull(rtrim(''' + aFrom_Acct + ''')  , ACCT_CD)       ' + #13
            + '                              AND isnull(rtrim(''' + aTo_Acct + ''')  , ACCT_CD)         ' + #13
            + '              AND HOSPI      LIKE isnull(rtrim(''' + aHospi + ''' ), ''%'')              ' + #13
            + '              AND MGTITEM1 IS NULL                                                       ' + #13
            + '              AND MGTITEM2 IS NULL                                                       ' + #13
            + '              AND MGTITEM3 IS NULL                                                       ' + #13
            + '          UNION ALL                                                                      ' + #13
            (*전표에서 당월의 1일에서 FROM전일까지 계정잔액구함 - 전월(일)이월액 구하기 *)
            + '           SELECT  ACCT_CD                                                               ' + #13
            + '                 , D_MONY  MD_SUM                                                        ' + #13
            + '                 , C_MONY  MC_SUM                                                        ' + #13
            + '                 , HOSPI                                                                 ' + #13
            + '             FROM GCSLIPFT                                                               ' + #13
            + '            WHERE FIS_DTE BETWEEN substring(''' + aFrom_Dte + ''' , 1,6)  || ''01''      ' + #13
            + '                              AND ''' + aPrior_Dte + '''                                 ' + #13
            + '              AND ACCT_CD BETWEEN isnull(''' + aFrom_Acct + '''  , ACCT_CD)              ' + #13
            + '                              AND isnull(''' + aTo_Acct + '''  , ACCT_CD)                ' + #13
            + '              AND HOSPI     LIKE isnull( rtrim (''' + aHospi + ''' ), ''%'')     )   D   ' + #13
            + '  WHERE B.ACCT_CD  BETWEEN isnull( rtrim(''' + aFrom_Acct + ''')  ,B.ACCT_CD)            ' + #13
            + '                       AND isnull( rtrim(''' + aTo_Acct + ''')  ,B.ACCT_CD)              ' + #13
            + '    AND D.ACCT_CD    =* B.ACCT_CD                                                        ' + #13
            + '    AND B.IN_ACCT_YN = ''Y''                                                             ' + #13
            + '    AND C.ACCT_CD = B.SUP_ACCT_CD                                                        ' + #13
            + ' GROUP BY B.SUP_ACCT_CD, C.ACCT_NM,  B.ACCT_CD, B.ACCT_NM, B.CD_YN                       ' + #13
            + '  UNION ALL                                                                              ' + #13
            + '     SELECT  B.SUP_ACCT_CD   SUP_ACCT_CD                                                 ' + #13
            + '             ,C.ACCT_NM      SUP_ACCT_NM                                                 ' + #13
            + '             ,B.ACCT_CD      ACCT_CD                                                     ' + #13
            + '             ,B.ACCT_NM      ACCT_NM                                                     ' + #13
            + '             ,B.CD_YN        CD_YN                                                       ' + #13
            + '             ,( case when B.PL_YN =''Y'' then ''PL''                                     ' + #13
            + '                    else (case when B.BS_YN = ''Y'' then ''BS'' else '''' end)           ' + #13
            + '                end )       BS_PL                                                        ' + #13
            + '             ,A.FIS_DTE      FIS_DTE                                                     ' + #13
            + '             ,(case when A.SLP_CD = ''5'' then isnull(E.VENDOR_NM, A.VENDOR) else isnull(G.DEPT_NM, A.COST_UNT) end) VENDOR ' + #13
            + '             ,A.TITLE                                              TITLE                                                    ' + #13
            + '             ,(case when isnull(A.C_MONY,0) =0 then D.C_TITLE else D.D_TITLE end)      GRP_ACCT_CD                          ' + #13
            + '             ,(A.SLP_CD||''-''||A.BIL_NO)                            SLPNO               ' + #13
            + '             ,isnull(A.D_MONY,0)                                     D_MONY              ' + #13
            + '             ,isnull(A.C_MONY,0)                                     C_MONY              ' + #13
            + '             ,isnull(( case when B.CD_YN =''D'' then isnull(D_MONY,0) - isnull(C_MONY,0) else  isnull(C_MONY,0) - isnull(D_MONY,0) end), 0) REMAINDER  ' + #13
            + '             ,A.MGTNO                                              MGTNO                 ' + #13
            + '             ,isnull(G.DEPT_NM, A.COST_UNT)                        COST_NM               ' + #13
            + '             ,isnull(F.DEPT_NM, A.DEPT_CD )                        DEPT_NM               ' + #13
            + '             ,(case A.BIL_CD when ''1'' then isnull(E.VENDOR_NM, A.VENDOR)               ' + #13
            + '                            when ''2'' then H.DEPT_NM                                    ' + #13
            + '                            when ''4'' then K.CODNAME                                    ' + #13
            + '                            else  VENDOR                                                 ' + #13
            + '               end )                             RP_VENDOR                               ' + #13
            + '              ,A.HOSPI       HOSPI                                                       ' + #13
            + '        FROM  GCSLIPFT A ,                                                               ' + #13
            + '              (SELECT FIS_DTE, SLP_CD, BIL_NO ,                                          ' + #13
            + '                      (case when sum( (case when SIGN(D_MONY-1)=1 then 1 else 0 end))=1 then MAX((case when SIGN(D_MONY-1)=1 then ACCT_CD else '' '' end)) else  ''제좌'' end ) D_TITLE , ' + #13
            + '                      (case when sum( (case when SIGN(C_MONY-1)=1 then 1 else 0 end))=1 then MAX((case when SIGN(C_MONY-1)=1 then ACCT_CD else '' '' end)) else  ''제좌'' end ) C_TITLE   ' + #13
            + '                FROM GCSLIPFT                                                            ' + #13
            + '               WHERE FIS_DTE BETWEEN ''' + aFrom_Dte + '''                               ' + #13
            + '                                 AND ''' + aTo_Dte + '''                                 ' + #13
            + '            GROUP BY FIS_DTE, SLP_CD, BIL_NO) D,                                         ' + #13
            + '             GCCACCTT B,                                                                 ' + #13
            + '             GCCACCTT C,                                                                 ' + #13
            + '             (SELECT BIZSNO, VENDOR_NM                                                   ' + #13
            + '               FROM GEVNDIFT                                                             ' + #13
            + '              WHERE isnull(VALID, ''Y'') != ''N'')  E,                                   ' + #13
            + '             CCDEPART F, CCDEPART G , CCDEPART H, (SELECT CCD, CODNAME                   ' + #13
            + '                                                     FROM CCCODEST                       ' + #13
            + '                                                    WHERE CODEGUBN = ''107'')  K         ' + #13
            + '       WHERE  A.FIS_DTE BETWEEN ''' + aFrom_Dte + '''                                    ' + #13
            + '                            AND ''' + aTo_Dte + '''                                      ' + #13
            + '         AND  A.ACCT_CD BETWEEN isnull(rtrim(''' + aFrom_Acct + ''')  , A.ACCT_CD)       ' + #13
            + '                            AND isnull(rtrim(''' + aTo_Acct + ''')  , A.ACCT_CD)         ' + #13
            + '         AND  A.HOSPI      LIKE isnull(rtrim (''' + aHospi + ''' ), ''%'')               ' + #13
            + '         AND  D.FIS_DTE      =  A.FIS_DTE                                                ' + #13
            + '         AND  D.SLP_CD       =  A.SLP_CD                                                 ' + #13
            + '         AND  D.BIL_NO       =  A.BIL_NO                                                 ' + #13
            + '         AND  B.ACCT_CD      =  A.ACCT_CD                                                ' + #13
            + '         AND  C.ACCT_CD      =  B.SUP_ACCT_CD                                            ' + #13
            + '         AND  E.BIZSNO       =* A.VENDOR                                                 ' + #13
            + '         AND  F.DEPT_CD      =* A.DEPT_CD                                                ' + #13
            + '         AND  G.DEPT_CD      =* A.COST_UNT                                               ' + #13
            + '         AND  H.DEPT_CD      =* A.VENDOR                                                 ' + #13
            + '         AND  K.CCD          =* A.VENDOR                                                 ' + #13
            + '    ORDER BY  ACCT_CD, FIS_DTE, SLPNO                                                    ';

         SQLWriter(aCDSet);
         memo1.Lines.Add(aCDSet.SQL.Text);
      end;
   except
      Result := 0;
      Exit;
   end;
   Result := 1;
end;

procedure TGC1900S4.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   CDSet1.Close;
   Action := caFree;
end;

procedure TGC1900S4.FormShow(Sender: TObject);
var
   sCodeNm: string;
begin
   sgd_data.Cells[ 1, 0] := '회계일자';
   sgd_data.Cells[ 2, 0] := '거래처';
   sgd_data.Cells[ 3, 0] := '적요';
   sgd_data.Cells[ 4, 0] := '전표번호';
   sgd_data.Cells[ 5, 0] := '상대계정';
   sgd_data.Cells[ 6, 0] := '차변';
   sgd_data.Cells[ 7, 0] := '대변';
   sgd_data.Cells[ 8, 0] := '잔액';
   sgd_data.Cells[ 9, 0] := '사업장';
   sgd_data.Cells[10, 0] := '관리번호';
   sgd_data.Cells[11, 0] := '신청부서';
   sgd_data.Cells[12, 0] := '작성부서';
   sgd_data.Cells[13, 0] := '상대처';

   dtp_from_dte.Date := StrToDate(Copy(GetSysDate, 1, 10));
   dtp_to_dte.Date   := dtp_from_dte.Date;

   combx_from_acct.Items.Clear;
   combx_to_acct.Items.Clear;

   with GCCmnDMS do
   begin
      if not (CDSet18.Active) then
         CDSet18.Open;

      CDSet18.DisableControls;
      CDSet18.First;
      while not (CDSet18.Eof) do                  //사업장 콤보박스에 정보
      begin
         sCodeNm := StrPAD( CDSet18.FieldByName('CODNAME').Value, 50, ' ', 'R')
                          + CDSet18.FieldByName('CCD').Value;
         combx_hospi.Items.Append(sCodeNm);
         CDSet18.Next;
      end;
      CDSet18.EnableControls;

      if not CDSetAC.Active then
         CDSetAC.Open;


      CDCursor.Close;
      CDCursor.SQL.Clear;
      CDCursor.SQL.Add(' SELECT * FROM GCCACCTT                      ');
      CDCursor.SQL.Add('  WHERE IN_ACCT_YN = ''Y''                   ');
      CDCursor.SQL.Add('    AND ISNULL(RTRIM(VALID), ''Y'') <> ''N'' ');
      CDCursor.SQL.Add('  order by ACCT_CD ');
      CDCursor.Open;


      CDCursor.First;
      while not (CDCursor.Eof) do                 //계정과목종류 콤보박스에 정보
      begin
         sCodeNm := StrPAD(CDCursor.FieldByName('ACCT_NM').Value, 50, ' ', 'R')
                         + CDCursor.FieldByName('ACCT_CD').Value;
         combx_from_acct.Items.Append(sCodeNm);
         combx_to_acct.Items.Append(sCodeNm);
         CDCursor.Next;
      end;


      CDSet07.Close;
      CDSet07.Open;
   end;
end;

procedure TGC1900S4.bbt_selectClick(Sender: TObject);
begin
   ClearStringGrid(sgd_data, 2);
   bbt_back.Enabled  := False;
   bbt_next.Enabled  := False;
   bbt_Excel.Enabled := False;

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

   CDSet1.Clone(CDCursor);

   CDSet1.DisableControls;
   CDSet1.Filtered := False;

      CDSet1.Filter :=
           '    ACCT_CD  >= ''' + ed_from_acct.Text + ''' '
         + 'and ACCT_CD  <= ''' + ed_to_acct.Text   + ''' ';


   memo1.Lines.Add(CDSet1.SQL.Text);
   CDSet1.Filtered := True;

   if not CDSet1.Eof then
   begin
      bbt_back.Enabled  := True;
      bbt_Excel.Enabled := True;
      bbt_next.Enabled  := True;
      CDSet1.First;
   end;

   CDSet1.EnableControls;
end;

procedure TGC1900S4.CDSet1AfterScroll(DataSet: TDataSet);
var
   rc : LongInt;
   iLp: Integer;
   fAmt, fMDSum, fMCSum, fDSum, fCSum: Double;
   lsFrom_Dte, lsPrior_Dte, lsTo_Dte, lsFrom_Acct, lsTo_Acct, lsHospi: string;
   sOldMM: string;
begin
   if bbt_Next.Enabled = False then
      Exit;

   sOldMM := '';
   fMDSum := 0;
   fMCSum := 0;
   fDSum  := 0;
   fCSum  := 0;
   fAmt   := 0;

   try
      ShowWait(001);
      Application.ProcessMessages;

      ClearStringGrid(sgd_data, 2);
      lsFrom_Dte  := FormatDateTime('YYYYMMDD', dtp_from_dte.Date);
      lsPrior_Dte := FormatDateTime('YYYYMMDD', dtp_from_dte.Date - 1);
      lsTo_Dte    := FormatDateTime('YYYYMMDD', dtp_to_dte.Date);
      lsFrom_Acct := CDSet1.FieldByName('ACCT_CD').AsString;
      lsTo_Acct   := CDSet1.FieldByName('ACCT_CD').AsString;
      lsHospi     := Trim(ed_hospi.Text);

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
         ed_acct_nm.Text     := FieldByName('ACCT_CD').AsString + ' ' + FieldByName('ACCT_NM').AsString;
         while not (Eof) do
         begin
            if FieldByName('FIS_DTE').AsString <> '00' then
            begin
               if (Copy(FieldByName('FIS_DTE').AsString, 1, 6) <> sOldMM) then
               begin
                  (* 소계 출력 *)
                  if sOldMM <> '' then
                  begin
                     sgd_data.RowCount := sgd_data.RowCount + 1;
                     sgd_data.Cells[3, sgd_data.RowCount - 1] := FormatMaskText('####-##;0;', sOldMM) + '  월계';
                     sgd_data.Cells[6, sgd_data.RowCount - 1] := FormatFloat('#,##0', fMDSum);
                     sgd_data.Cells[7, sgd_data.RowCount - 1] := FormatFloat('#,##0', fMCSum);

                     sgd_data.RowCount := sgd_data.RowCount + 1;
                     sgd_data.Cells[3, sgd_data.RowCount - 1] := FormatMaskText('####-##;0;', sOldMM) + '  누계';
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
               sgd_data.Cells[1, sgd_data.RowCount - 1] := FormatMaskText('####-##-##;0;', FieldByName('FIS_DTE').AsString);
               fMDSum := fMDSum + FieldByName('D_MONY').AsFloat;
               fMCSum := fMCSum + FieldByName('C_MONY').AsFloat;
            end;

            (* Data Display *)
            sgd_data.Cells[2, sgd_data.RowCount - 1] := FieldByName('RP_VENDOR').AsString;
            sgd_data.Cells[3, sgd_data.RowCount - 1] := FieldByName('TITLE').AsString;
            sgd_data.Cells[4, sgd_data.RowCount - 1] := FieldByName('SLPNO').AsString;
            sgd_data.Cells[5, sgd_data.RowCount - 1] := FieldByName('GRP_ACCT_CD').AsString;
            sgd_data.Cells[6, sgd_data.RowCount - 1] := FormatFloat('#,##0', FieldByName('D_MONY').AsFloat);
            sgd_data.Cells[7, sgd_data.RowCount - 1] := FormatFloat('#,##0', FieldByName('C_MONY').AsFloat);

            fAmt := fAmt + FieldByName('REMAINDER').AsFloat;
            sgd_data.Cells[8, sgd_data.RowCount - 1] := FormatFloat('#,##0', fAmt);
            sgd_data.Cells[9, sgd_data.RowCount - 1] := FieldByName('LuHOSPI').AsString;

            sgd_data.Cells[10, sgd_data.RowCount - 1] := FieldByName('MGTNO').AsString;
            sgd_data.Cells[11, sgd_data.RowCount - 1] := FieldByName('COST_NM').AsString;
            sgd_data.Cells[12, sgd_data.RowCount - 1] := FieldByName('DEPT_NM').AsString;
            sgd_data.Cells[13, sgd_data.RowCount - 1] := FieldByName('RP_VENDOR').AsString;

            fDSum := fDsum + FieldByName('D_MONY').AsFloat;
            fCSum := fCSum + FieldByName('C_MONY').AsFloat;
            Next;
         end;
      end;
      StatusBar1.SimpleText := '조회건수 총 ' + IntToStr(CDSet_Data.RecordCount) + ' 건';

      (* 마지막 소계 출력 *)
      if sOldMM <> '' then
      begin
         sgd_data.RowCount := sgd_data.RowCount + 1;
         sgd_data.Cells[3, sgd_data.RowCount - 1] := FormatMaskText('####-##;0;', sOldMM) + '  월계';
         sgd_data.Cells[6, sgd_data.RowCount - 1] := FormatFloat('#,##0', fMDSum);
         sgd_data.Cells[7, sgd_data.RowCount - 1] := FormatFloat('#,##0', fMCSum);

         sgd_data.RowCount := sgd_data.RowCount + 1;
         sgd_data.Cells[3, sgd_data.RowCount - 1] := FormatMaskText('####-##;0;', sOldMM) + '  누계';
         sgd_data.Cells[6, sgd_data.RowCount - 1] := FormatFloat('#,##0', fDSum);
         sgd_data.Cells[7, sgd_data.RowCount - 1] := FormatFloat('#,##0', fCSum);
         sgd_data.Cells[8, sgd_data.RowCount - 1] := FormatFloat('#,##0', fAmt);
      end;

   finally
      HideWait;
   end;
end;

procedure TGC1900S4.bbt_backClick(Sender: TObject);
begin
   if (ed_from_acct.Text <> '') and
      (ed_to_acct.Text <> '')   and
      (ed_from_acct.Text = ed_to_acct.Text) then
      Exit;
   if not CDSet1.Bof then
      CDset1.Prior;
end;

procedure TGC1900S4.bbt_nextClick(Sender: TObject);
begin
   if (ed_from_acct.Text <> '') and
      (ed_to_acct.Text <> '')   and
      (ed_from_acct.Text = ed_to_acct.Text) then
      Exit;

   if not CDSet1.EOF then
      CDSet1.Next;
end;

procedure TGC1900S4.sgd_dataDrawCell(Sender: TObject; ACol, ARow: Integer;
   Rect: TRect; State: TGridDrawState);
var
   TW: integer;
begin
   (* 컬럼들의 left, center, right 정렬하기 *)
   with sgd_data.Canvas do
   begin
      if Pos('월계', sgd_data.Cells[3, ARow]) > 0 then
      begin
         Brush.color := $00DADADA;
         Font.Color  := clBlack;
      end;
      if Pos('누계', sgd_data.Cells[3, ARow]) > 0 then
      begin
         Brush.color := $00BADADA;
         Font.Color  := clBlack;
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

procedure TGC1900S4.bbt_print2Click(Sender: TObject);
var
   lsFrom_Dte, lsPrior_Dte, lsTo_Dte, lsFrom_Acct, lsTo_Acct, lsHospi: string;
begin
   try
      lsFrom_Dte  := FormatDateTime('YYYYMMDD', dtp_from_dte.Date);
      lsPrior_Dte := FormatDateTime('YYYYMMDD', dtp_from_dte.Date - 1);
      lsTo_Dte    := FormatDateTime('YYYYMMDD', dtp_to_dte.Date);
      if Sender = bbt_print1 then                 (*해당계정만 출력*)
      begin
         lsFrom_Acct := CDSet1.FieldByName('ACCT_CD').AsString;
         lsTo_Acct   := CDSet1.FieldByName('ACCT_CD').AsString;
      end
      else
      begin
         lsFrom_Acct := ed_from_acct.Text;
         lsTo_Acct   := ed_to_acct.Text;
      end;
      lsHospi := Trim(ed_hospi.Text);

      ShowWait(001);
      Application.ProcessMessages;

      GC1900R4 := TGC1900R4.Create(Application);
      GC1900R4.qrlbl_Term.Caption := DateToStr(dtp_from_dte.Date) + ' - ' +
                                     DateToStr(dtp_to_dte.Date);
      GC1900R4.qrlbl_hospi.Caption := combx_hospi.Text;

      //DataSet의 sql문 설정
      GC1900R4.CDSet1.SQL.Clear;
      SetSQLQuery(GC1900R4.CDSet1, lsFrom_Dte, lsTo_Dte, lsPrior_Dte, lsFrom_Acct, lsTo_Acct, lsHospi);

      GC1900R4.CDSet1.Open;
      HideWait;
      if GC1900R4.CDSet1.Eof then
         MessageDlg('출력자료가 없습니다.', mtWarning, [mbOK], 0)
      else
         GC1900R4.QuickRep1.PreviewModal;

   finally
      GC1900R4.CDSet1.CLose;
      GC1900R4.QuickRep1.Free;
      GC1900R4.Free;
      GC1900R4 := nil;
      Application.ProcessMessages;
   end;
end;

procedure TGC1900S4.ed_from_acctChange(Sender: TObject);
var
   i: Integer;
   tmpCombo: TComboBox;
   tmpEdit: TEdit;
begin
   (*계정과목 From-To  Edit 수정시 각각의 콤보박스재설정에 대해 *)
   if Sender = ed_from_acct then
   begin
      tmpCombo := combx_from_acct;
      tmpEdit  := ed_from_acct;
      (*계정From설정시 To는 Default로 From값을 가짐*)
      ed_to_acct.Text := ed_from_acct.Text;
   end
   else
   begin
      tmpCombo := combx_to_acct;
      tmpEdit  := ed_to_acct;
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

procedure TGC1900S4.combx_from_acctChange(Sender: TObject);
begin
   if Sender = combx_from_acct then
      ed_from_acct.Text := TRim(Copy(combx_from_acct.Text, 51, 10))
   else
      ed_to_acct.Text := TRim(Copy(combx_to_acct.Text, 51, 10));
end;

procedure TGC1900S4.combx_hospiChange(Sender: TObject);
begin
   ed_hospi.Text := TRim(Copy(combx_hospi.Text, 51, 10));
end;

procedure TGC1900S4.ed_hospiChange(Sender: TObject);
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

procedure TGC1900S4.bbt_exitClick(Sender: TObject);
begin
   Close;
end;

procedure TGC1900S4.bbt_ExcelClick(Sender: TObject);
begin
   sgd_Data.ColCount := 13;
   GridToExcel(sgd_Data);
   sgd_Data.ColCount := 10;
end;

procedure TGC1900S4.bbt_print3Click(Sender: TObject);
var
   lsFrom_Dte, lsPrior_Dte, lsTo_Dte, lsFrom_Acct, lsTo_Acct, lsHospi: string;
begin
   try
      lsFrom_Dte  := FormatDateTime('YYYYMMDD', dtp_from_dte.Date);
      lsPrior_Dte := FormatDateTime('YYYYMMDD', dtp_from_dte.Date - 1);
      lsTo_Dte    := FormatDateTime('YYYYMMDD', dtp_to_dte.Date);
      if Sender = bbt_print1 then                 (*해당계정만 출력*)
      begin
         lsFrom_Acct := CDSet1.FieldByName('ACCT_CD').AsString;
         lsTo_Acct   := CDSet1.FieldByName('ACCT_CD').AsString;
      end
      else
      begin
         lsFrom_Acct := ed_from_acct.Text;
         lsTo_Acct   := ed_to_acct.Text;
      end;
      lsHospi := Trim(ed_hospi.Text);

      ShowWait(001);
      Application.ProcessMessages;

      GC1900R5 := TGC1900R5.Create(Application);
      GC1900R5.qrlbl_Term.Caption := DateToStr(dtp_from_dte.Date) + ' - ' +
                                     DateToStr(dtp_to_dte.Date);
      GC1900R5.qrlbl_hospi.Caption := combx_hospi.Text;
      GC1900R5.CDSet1.Close;
      //DataSet의 sql문 설정
      GC1900R5.CDSet1.SQL.Clear;
      SetSQLQuery(GC1900R5.CDSet1, lsFrom_Dte, lsTo_Dte, lsPrior_Dte, lsFrom_Acct, lsTo_Acct, lsHospi);
      GC1900R5.CDSet1.Open;

      HideWait;
      if GC1900R5.CDSet1.Eof then
         MessageDlg('출력자료가 없습니다.', mtWarning, [mbOK], 0)
      else
         GC1900R5.QuickRep1.PreviewModal;

   finally
      GC1900R5.CDSet1.CLose;
      GC1900R5.QuickRep1.Free;
      GC1900R5.Free;
      GC1900R5 := nil;
      Application.ProcessMessages;
   end;
end;

procedure TGC1900S4.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = vk_RETURN then
      PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGC1900S4.bbt_Excel2Click(Sender: TObject);
var
   lsFrom_Dte, lsPrior_Dte, lsTo_Dte, lsFrom_Acct, lsTo_Acct, lsHospi: string;
begin
   try
      lsFrom_Dte  := FormatDateTime('YYYYMMDD', dtp_from_dte.Date);
      lsPrior_Dte := FormatDateTime('YYYYMMDD', dtp_from_dte.Date - 1);
      lsTo_Dte    := FormatDateTime('YYYYMMDD', dtp_to_dte.Date);
      lsFrom_Acct := ed_from_acct.Text;
      lsTo_Acct   := ed_to_acct.Text;
      lsHospi     := Trim(ed_hospi.Text);

      ShowWait(001);
      Application.ProcessMessages;

      GC1900R4 := TGC1900R4.Create(Application);
      //DataSet의 sql문 설정
      GC1900R4.CDSet1.SQL.Clear;
      SetSQLQuery(GC1900R4.CDSet1, lsFrom_Dte, lsTo_Dte, lsPrior_Dte, lsFrom_Acct, lsTo_Acct, lsHospi);
      GC1900R4.CDSet1.Open;
      HideWait;
      if GC1900R4.CDSet1.Eof then
         MessageDlg('출력자료가 없습니다.', mtWarning, [mbOK], 0)
      else
         CDSToExcel(GC1900R4.CDSet1);

   finally
      GC1900R4.CDSet1.CLose;
      GC1900R4.Free;
      GC1900R4 := nil;
      Application.ProcessMessages;
   end;
end;

procedure TGC1900S4.sgd_dataDblClick(Sender: TObject);
var
   i, li_Hospi: integer;
   ls_Hospi: string;
   ld_FisDate: TDateTime;
begin
   try
      if not TryStrToDateTime(sgd_data.Rows[sgd_data.Row].Strings[1], ld_FisDate) then
      begin
         MessageDlgTimer('회계일자가 정상적인 자료가 아닙니다.');
         Exit;
      end;

      CreateChildForm(TForm(GC1100S), TGC1100S);

      with GC1100S do
      begin

         dtp1.Date := StrToDateTime(Self.sgd_data.Rows[Self.sgd_data.Row].Strings[1]);
         dtp5.Date := StrToDateTime(Self.sgd_data.Rows[Self.sgd_data.Row].Strings[1]);

         Edit1.Clear;
         Edit3.Clear;

         DBLCBox06.KeyValue := Copy(Self.sgd_data.Rows[Self.sgd_data.Row].Strings[4], 1, 1);

         MEdit1.Text := Copy(Self.sgd_data.Rows[Self.sgd_data.Row].Strings[4], 3, 3);
         MEdit2.Text := Copy(Self.sgd_data.Rows[Self.sgd_data.Row].Strings[4], 3, 3);

         ls_Hospi := Self.sgd_data.Rows[Self.sgd_data.Row].Strings[9];
         for i := 0 to Self.combx_hospi.Items.Count - 1 do
         begin
            if SameText(ls_Hospi, Trim(Copy(Self.combx_hospi.Text, 1, 50))) then
            begin
               ls_Hospi := Trim(Copy(Self.combx_hospi.Text, 51, 3));
               Break;
            end;
         end;

         if TryStrToint(ls_Hospi, li_Hospi) then
            DBLCBox07.KeyValue := ls_Hospi;

         BitBtnSel.Click;

         Panel1.Enabled      := False;
         bbt_Print.Enabled   := False;
         BTn_PrintAll.Enabled:= False;

      end;

   except
      GC1100S.Close;
   end;
end;

procedure TGC1900S4.bbtnDateSelectorClick(Sender: TObject);
begin
   getSearchDateRange(dtp_from_dte, dtp_to_dte);
end;

procedure TGC1900S4.FormDestroy(Sender: TObject);
begin
   GC1900S4 := nil;
end;

end.
