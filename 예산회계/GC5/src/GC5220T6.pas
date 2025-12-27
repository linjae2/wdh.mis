unit GC5220T6;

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
   Qrctrls,
   QuickRpt,
   ExtCtrls,
   GC5101T,
   Variants,
   ADODB;

type
   TGC5220S6 = class(TForm)
      QuickRep1: TQuickRep;
      PageHeaderBand1: TQRBand;
      qrme_term: TQRMemo;
      DetailBand1: TQRBand;
      PageFooterBand1: TQRBand;
      QRSysData3: TQRSysData;
      QRLabel45: TQRLabel;
      QRShape1: TQRShape;
      QRShape8: TQRShape;
      QRLabel4: TQRLabel;
      QRLabel8: TQRLabel;
      QRLabel9: TQRLabel;
      QRLabel10: TQRLabel;
      QRLabel14: TQRLabel;
      QRLabel22: TQRLabel;
      QRSysData2: TQRSysData;
      QRLabel2: TQRLabel;
      QRLabel3: TQRLabel;
      QRLabel5: TQRLabel;
      QRLabel6: TQRLabel;
      QRLabel7: TQRLabel;
      QRLabel11: TQRLabel;
      QRLabel13: TQRLabel;
      qrlbl_bud_nm: TQRLabel;
      QRLabel12: TQRLabel;
      QRLabel1: TQRLabel;
      CDSet1: TADOQuery;
      CDSet1BUD_CD: TStringField;
      CDSet1ACCT_CD: TStringField;
      CDSet1LEVL: TIntegerField;
      CDSet1ACCT_NM: TStringField;
      CDSet1COST_UNT: TStringField;
      CDSet1YR_BASE: TBCDField;
      CDSet1QTOT_BASE: TBCDField;
      CDSet1Q1: TBCDField;
      CDSet1Q2: TBCDField;
      CDSet1Q3: TBCDField;
      CDSet1Q4: TBCDField;
      QRDBText18: TQRDBText;
      QRDBText19: TQRDBText;
      QRDBText20: TQRDBText;
      QRDBText21: TQRDBText;
      QRDBText22: TQRDBText;
      QRDBText23: TQRDBText;
      QRDBText24: TQRDBText;
      QRDBText2: TQRDBText;
      QRDBText3: TQRDBText;
      QRExpr1: TQRExpr;
      QRShape13: TQRShape;
      QRShape14: TQRShape;
      QRShape15: TQRShape;
      QRShape16: TQRShape;
      QRShape17: TQRShape;
      QRShape18: TQRShape;
      QRShape19: TQRShape;
      QRShape20: TQRShape;
      QRShape23: TQRShape;
      QRShape24: TQRShape;
      QRShape25: TQRShape;
      QRShape26: TQRShape;
      QRExpr2: TQRExpr;
      QRExpr3: TQRExpr;
      QRLabel15: TQRLabel;
      QRExpr4: TQRExpr;
      QRExpr5: TQRExpr;
      QRSysData1: TQRSysData;
      CDSet1Q5: TBCDField;
      procedure qrlbl_bud_nmPrint(sender: TObject; var Value: string);
      procedure QRExpr2Print(sender: TObject; var Value: string);
   private
      { Private declarations }
   public
      function pc_MakeData(AFis_yr, ABud_seqno, ACust_unt, ABud_cd,
         AAcct_cd, AFromMM, AToMM, ALevl: string): LongInt;
   end;

var
   GC5220S6: TGC5220S6;

implementation

uses GC7DMT,
   GCCommon,
   GCCMNDMT;

{$R *.DFM}

function TGC5220S6.pc_MakeData(AFis_yr, ABud_seqno, ACust_unt, ABud_cd,
   AAcct_cd, AFromMM, AToMM, ALevl: string): LongInt;
begin
   Result := 0;

   with CDSet1 do
   begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT AC.BUD_CD, AC.ACCT_CD, AC.LEVL, ');
      //    SQL.Add('      AC.ACCT_NM AS ACCT_NM, ');
      SQL.Add('       RIGHT(''　　　　　'', (AC.LEVL-1) * 2) + AC.ACCT_NM AS ACCT_NM, ');
      if ABud_seqno = '1' then
         SQL.Add('       (CASE WHEN (AC.LEVL >= 3) AND (AC.IN_ACCT_YN = ''Y'') THEN ISNULL(DP.DEPT_NM,'''') ELSE '''' END) COST_UNT, ')
      else
         SQL.Add('        '''' COST_UNT, ');

      // OLEDB DLL 특성때문에 발생하는 오류를 회피하기위해 CONVERT(NUMERIC(12,2),.....)   사용함.
      // 2005.09.15
      SQL.Add('       CONVERT(NUMERIC(12,2),ROUND(SUM(MA.YR_BASE),0))   YR_BASE, ');
      SQL.Add('       CONVERT(NUMERIC(12,2),ROUND(SUM(MA.QTOT_BASE),0)) QTOT_BASE, ');
      SQL.Add('       CONVERT(NUMERIC(12,2),ROUND(SUM(MA.Q1),0))        Q1, ');
      SQL.Add('       CONVERT(NUMERIC(12,2),ROUND(SUM(MA.Q2),0))        Q2, ');
      SQL.Add('       CONVERT(NUMERIC(12,2),ROUND(SUM(MA.Q3),0))        Q3, ');
      SQL.Add('       CONVERT(NUMERIC(12,2),ROUND(SUM(MA.Q4),0))        Q4, ');
      SQL.Add('       CONVERT(NUMERIC(12,2),ROUND(SUM(MA.Q5),0))        Q5 ');
      SQL.Add('FROM ( ');
      SQL.Add('         SELECT M.FIS_YR, M.BUD_CD, M.ACCT_CD, ');
      SQL.Add('                (CASE WHEN C.LEVL >= 3 AND C.IN_ACCT_YN = ''Y'' THEN M.COST_UNT ELSE '''' END) COST_UNT, ');

      SQL.Add('                SUM((ISNULL(M.BASE_BUD,0) + ISNULL(M.ADD_BUD,0) + ISNULL(M.TRANS_BUD,0)) ');
      SQL.Add('                   * (CASE WHEN C.ACCT_CD LIKE ''4%'' AND C.CD_YN = ''D'' THEN -1 ELSE 1 END) / 1000 ');
      SQL.Add('                   )  YR_BASE, ');

      // 분기배정액은 누계액에서 빼달라고 함.
      //    SQL.Add('                SUM(CASE WHEN FIS_MONTH BETWEEN '''+AFromMM+''' AND '''+AToMM+''' OR FIS_MONTH = ''99'' THEN  ');

      SQL.Add('                SUM(CASE WHEN FIS_MONTH BETWEEN ''' + AFromMM + ''' AND ''' + AToMM + ''' THEN  ');
      SQL.Add('                        (ISNULL(M.BASE_BUD,0)+ISNULL(M.ADD_BUD,0)+ISNULL(M.TRANS_BUD,0)) ');
      SQL.Add('                     * (CASE WHEN C.ACCT_CD LIKE ''4%'' AND C.CD_YN = ''D'' THEN -1 ELSE 1 END) / 1000 ');
      SQL.Add('                    ELSE 0 END) QTOT_BASE, ');
      SQL.Add('                0  Q1, ');
      SQL.Add('                0  Q2, ');
      SQL.Add('                0  Q3, ');
      SQL.Add('                0  Q4, ');
      SQL.Add('                0  Q5 ');
      SQL.Add('           FROM GCBGEXTT M, GCCACCTT C ');
      SQL.Add('          WHERE M.ACCT_CD     = C.ACCT_CD ');
      SQL.Add('            AND M.FIS_YR      =  ''' + AFis_yr + ''' ');
      SQL.Add('            AND M.ACCT_CD   LIKE ''' + AAcct_cd + '%'' ');
      SQL.Add('            AND M.COST_UNT  LIKE ''' + ACust_unt + '%'' ');
      SQL.Add('            AND M.BUD_CD    LIKE ''' + ABud_cd + '%'' ');

      // 연간예산액을 조회해야하므로 기간조건은 제외시킴..
      //    SQL.Add('            AND (M.FIS_MONTH <= '''+AToMM+''' OR FIS_MONTH = ''99'') ');
      //SQL.Add('            AND M.FIS_MONTH <= '''+AToMM+'''  ');

      SQL.Add('          GROUP BY M.FIS_YR, M.BUD_CD, M.ACCT_CD ');
      SQL.Add('                 ,(CASE WHEN C.LEVL >= 3 AND C.IN_ACCT_YN = ''Y'' THEN M.COST_UNT ELSE '''' END) ');
      SQL.Add('UNION ALL ');
      SQL.Add('         SELECT M.FIS_YR, M.BUD_CD, M.ACCT_CD, ');
      SQL.Add('                (CASE WHEN C.LEVL >= 3 AND C.IN_ACCT_YN = ''Y'' THEN M.COST_UNT ELSE '''' END) COST_UNT, ');
      SQL.Add('                0  YR_BASE, ');
      SQL.Add('                0  QTOT_BASE, ');
      SQL.Add('                SUM( CASE WHEN M.BUD_DTE BETWEEN ''' + AFis_yr + '0101'' AND ''' + AFis_yr + '0331'' THEN ');
      SQL.Add('                    ISNULL(M.ESTI_MONY,0) ');
      SQL.Add('                  * (CASE WHEN C.ACCT_CD LIKE ''4%'' AND C.CD_YN = ''D'' THEN -1 ELSE 1 END) / 1000 ');
      SQL.Add('                ELSE 0 END )    Q1, ');
      SQL.Add('                SUM( CASE WHEN M.BUD_DTE BETWEEN ''' + AFis_yr + '0401'' AND ''' + AFis_yr + '0631'' THEN ');
      SQL.Add('                    ISNULL(M.ESTI_MONY,0) ');
      SQL.Add('                  * (CASE WHEN C.ACCT_CD LIKE ''4%'' AND C.CD_YN = ''D'' THEN -1 ELSE 1 END) / 1000 ');
      SQL.Add('                ELSE 0 END )    Q2, ');
      SQL.Add('                SUM( CASE WHEN M.BUD_DTE BETWEEN ''' + AFis_yr + '0701'' AND ''' + AFis_yr + '0931'' THEN ');
      SQL.Add('                    ISNULL(M.ESTI_MONY,0) ');
      SQL.Add('                  * (CASE WHEN C.ACCT_CD LIKE ''4%'' AND C.CD_YN = ''D'' THEN -1 ELSE 1 END) / 1000 ');
      SQL.Add('                ELSE 0 END )    Q3, ');
      SQL.Add('                SUM( CASE WHEN M.BUD_DTE BETWEEN ''' + AFis_yr + '1001'' AND ''' + AFis_yr + '1231'' THEN ');
      SQL.Add('                    ISNULL(M.ESTI_MONY,0) ');
      SQL.Add('                  * (CASE WHEN C.ACCT_CD LIKE ''4%'' AND C.CD_YN = ''D'' THEN -1 ELSE 1 END) / 1000 ');
      SQL.Add('                ELSE 0 END )    Q4, ');
      // 조회조건내의 추산액합계
      SQL.Add('                SUM( CASE WHEN M.BUD_DTE BETWEEN ''' + AFis_yr + AFromMM + '01'' AND ''' + AFis_yr + AToMM + '31'' THEN ');
      SQL.Add('                    ISNULL(M.ESTI_MONY,0) ');
      SQL.Add('                  * (CASE WHEN C.ACCT_CD LIKE ''4%'' AND C.CD_YN = ''D'' THEN -1 ELSE 1 END) / 1000 ');
      SQL.Add('                ELSE 0 END )    Q5 ');
      SQL.Add('          FROM GCBGAGRT M, GCCACCTT C ');
      SQL.Add('         WHERE M.ACCT_CD      = C.ACCT_CD ');
      SQL.Add('           AND M.FIS_YR       = ''' + AFis_yr + ''' ');
      SQL.Add('           AND M.ACCT_CD   LIKE ''' + AAcct_cd + '%'' ');
      SQL.Add('           AND M.BUD_DTE     <= ''' + AFis_yr + AToMM + '31'' ');
      SQL.Add('           AND M.COST_UNT  LIKE ''' + ACust_unt + '%'' ');
      SQL.Add('           AND M.BUD_CD    LIKE ''' + ABud_cd + '%'' ');
      SQL.Add('           AND M.AGRE_STEP    = ''3'' ');
      SQL.Add('         GROUP BY M.FIS_YR, M.BUD_CD, M.ACCT_CD ');
      SQL.Add('                ,(CASE WHEN C.LEVL >= 3 AND C.IN_ACCT_YN = ''Y'' THEN M.COST_UNT ELSE '''' END) ');
      SQL.Add(') MA, GCCACCTT AC, GCCACCTT_CON CON, CCDEPART DP ');
      SQL.Add('WHERE AC.ACCT_CD IN (CON.ACCT0, CON.ACCT1, CON.ACCT2, CON.ACCT3, CON.ACCT4, CON.ACCT5) ');
      SQL.Add('  AND AC.LEVL       <= ' + ALevl + ' ');
      SQL.Add('  AND MA.ACCT_CD  LIKE ''' + AAcct_cd + '%'' ');
      SQL.Add('  AND CON.ACCT_CD    = MA.ACCT_CD ');
      SQL.Add('  AND MA.COST_UNT   *= DP.DEPT_CD ');
      SQL.Add('GROUP BY AC.BUD_CD, AC.ACCT_CD, AC.LEVL, AC.ACCT_NM ');
      if ABud_seqno = '1' then
         SQL.Add('       ,(CASE WHEN (AC.LEVL >= 3) AND (AC.IN_ACCT_YN = ''Y'') THEN ISNULL(DP.DEPT_NM,'''') ELSE '''' END) ');
      SQL.Add('ORDER BY 2,5 ');

      SQLWriter(CDSet1);

      Open;
   end;

   Result := 1;
end;

procedure TGC5220S6.qrlbl_bud_nmPrint(sender: TObject; var Value: string);
begin
   // 편성구분을 전체선택할 일이 없으므로 소스수정함 (04-11-15)
   Value := GC5101S.dblcombx_Bud_Cd.Text + '예산';
end;

procedure TGC5220S6.QRExpr2Print(sender: TObject; var Value: string);
begin
   if Pos('Can', Value) > 0 then
      Value := '-';
end;

end.
