/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_gc_GC1280S_S01                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Sep 15 2005  5:29PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_gc_GC1280S_S01                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_gc_GC1280S_S01')
begin
    DROP procedure sp_gc_GC1280S_S01
end
go
create procedure sp_gc_GC1280S_S01
as
SELECT AC.BUD_CD, AC.ACCT_CD, AC.LEVL,
       RIGHT('　　　　　', (AC.LEVL-1) * 2) + AC.ACCT_NM AS ACCT_NM,
       (CASE WHEN (AC.LEVL >= 3) AND (AC.IN_ACCT_YN = 'Y') THEN ISNULL(DP.DEPT_NM,'') ELSE '' END) COST_UNT,
       CONVERT(NUMERIC(12,2),ROUND(SUM(MA.YR_BASE),0))   YR_BASE,
       CONVERT(NUMERIC(12,2),ROUND(SUM(MA.QTOT_BASE),0)) QTOT_BASE,
       CONVERT(NUMERIC(12,2),ROUND(SUM(MA.Q1),0))        Q1,
       CONVERT(NUMERIC(12,2),ROUND(SUM(MA.Q2),0))       Q2,
       CONVERT(NUMERIC(12,2),ROUND(SUM(MA.Q3),0))        Q3,
       CONVERT(NUMERIC(12,2),ROUND(SUM(MA.Q4),0))        Q4,
       CONVERT(NUMERIC(12,2),ROUND(SUM(MA.Q5),0))        Q5
FROM (
         SELECT M.FIS_YR, M.BUD_CD, M.ACCT_CD,
              (CASE WHEN C.LEVL >= 3 AND C.IN_ACCT_YN = 'Y' THEN M.COST_UNT ELSE '' END) COST_UNT,
                SUM((ISNULL(M.BASE_BUD,0) + ISNULL(M.ADD_BUD,0) + ISNULL(M.TRANS_BUD,0))
                   * (CASE WHEN C.ACCT_CD LIKE '4%' AND C.CD_YN = 'D' THEN -1 ELSE 1 END) / 1000
                   )  YR_BASE,
                SUM(CASE WHEN FIS_MONTH BETWEEN '07' AND '09' THEN
                        (ISNULL(M.BASE_BUD,0)+ISNULL(M.ADD_BUD,0)+ISNULL(M.TRANS_BUD,0))
                     * (CASE WHEN C.ACCT_CD LIKE '4%' AND C.CD_YN = 'D' THEN -1 ELSE 1 END) / 1000
                    ELSE 0 END) QTOT_BASE,
                0  Q1,
                0  Q2,
                0  Q3,
                0  Q4,
                0  Q5
           FROM GCBGEXTT M, GCCACCTT C
          WHERE M.ACCT_CD     = C.ACCT_CD
            AND M.FIS_YR      =  '2005'
            AND M.ACCT_CD   LIKE '%'
            AND M.COST_UNT  LIKE '%'
            AND M.BUD_CD    LIKE '1%'
          GROUP BY M.FIS_YR, M.BUD_CD, M.ACCT_CD
                 ,(CASE WHEN C.LEVL >= 3 AND C.IN_ACCT_YN = 'Y' THEN M.COST_UNT ELSE '' END)
UNION ALL
         SELECT M.FIS_YR, M.BUD_CD, M.ACCT_CD,
                (CASE WHEN C.LEVL >= 3 AND C.IN_ACCT_YN = 'Y' THEN M.COST_UNT ELSE '' END) COST_UNT,
                0  YR_BASE,
                0  QTOT_BASE,
                SUM( CASE WHEN M.BUD_DTE BETWEEN '20050101' AND '20050331' THEN
                    ISNULL(M.ESTI_MONY,0)
                  * (CASE WHEN C.ACCT_CD LIKE '4%' AND C.CD_YN = 'D' THEN -1 ELSE 1 END) / 1000
                ELSE 0 END )    Q1,
                SUM( CASE WHEN M.BUD_DTE BETWEEN '20050401' AND '20050631' THEN
                    ISNULL(M.ESTI_MONY,0)
                  * (CASE WHEN C.ACCT_CD LIKE '4%' AND C.CD_YN = 'D' THEN -1 ELSE 1 END) / 1000
                ELSE 0 END )    Q2,
                SUM( CASE WHEN M.BUD_DTE BETWEEN '20050701' AND '20050931' THEN
                    ISNULL(M.ESTI_MONY,0)
                  * (CASE WHEN C.ACCT_CD LIKE '4%' ANDC.CD_YN = 'D' THEN -1 ELSE 1 END) / 1000
                ELSE 0 END )    Q3,
                SUM( CASE WHEN M.BUD_DTE BETWEEN '20051001' AND '20051231' THEN
                    ISNULL(M.ESTI_MONY,0)
                  * (CASE WHEN C.ACCT_CD LIKE '4%' AND C.CD_YN = 'D' THEN -1 ELSE 1 END) / 1000
                ELSE 0 END )    Q4,
                SUM( CASE WHEN M.BUD_DTE BETWEEN '20050701' AND '20050931' THEN
                    ISNULL(M.ESTI_MONY,0)
                  * (CASE WHEN C.ACCT_CD LIKE '4%' AND C.CD_YN = 'D' THEN -1 ELSE 1 END) / 1000
                ELSE 0 END )    Q5
          FROM GCBGAGRT M, GCCACCTT C
         WHERE M.ACCT_CD      = C.ACCT_CD
           AND M.FIS_YR       = '2005'
           AND M.ACCT_CD   LIKE '%'
           AND M.BUD_DTE     <= '20050931'
           AND M.COST_UNT  LIKE '%'
           AND M.BUD_CD    LIKE '1%'
           AND M.AGRE_STEP    = '3'
         GROUP BY M.FIS_YR, M.BUD_CD, M.ACCT_CD
                ,(CASE WHEN C.LEVL >= 3 AND C.IN_ACCT_YN = 'Y' THEN M.COST_UNT ELSE '' END)
) MA, GCCACCTT AC, GCCACCTT_CON CON, CCDEPART DP
WHERE AC.ACCT_CD IN (CON.ACCT0, CON.ACCT1, CON.ACCT2, CON.ACCT3, CON.ACCT4, CON.ACCT5)
  AND AC.LEVL       <= 3
  AND MA.ACCT_CD  LIKE '%'
  AND CON.ACCT_CD    = MA.ACCT_CD
  AND MA.COST_UNT   *= DP.DEPT_CD
GROUP BY AC.BUD_CD, AC.ACCT_CD, AC.LEVL, AC.ACCT_NM
       ,(CASE WHEN (AC.LEVL >= 3) AND (AC.IN_ACCT_YN = 'Y') THEN ISNULL(DP.DEPT_NM,'') ELSE '' END)
ORDER BY 2,5


