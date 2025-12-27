SELECT AC.BUD_CD, AC.ACCT_CD, AC.LEVL,
       RIGHT('          ', AC.LEVL * 2) + AC.ACCT_NM AS ACCT_NM,
       (CASE WHEN AC.LEVL >= 3 THEN MA.COST_UNT ELSE '' END) COST_UNT,
       SUM(MA.YR_BASE) YR_BASE,
       SUM(MA.QTOT_BASE) QTOT_BASE,
       SUM(MA.Q1) Q1,
       SUM(MA.Q2) Q2,
       SUM(MA.Q3) Q3,
       SUM(MA.Q4) Q4,
       SUM(MA.TOT_MONY) TOT_MONY
FROM (
         SELECT M.FIS_YR, M.BUD_CD, M.ACCT_CD,
                (CASE WHEN C.LEVL = 3 AND C.IN_ACCT_YN = 'Y' THEN M.COST_UNT ELSE '' END) COST_UNT,
                SUM(ROUND((ISNULL(M.BASE_BUD,0) + ISNULL(M.ADD_BUD,0) + ISNULL(M.TRANS_BUD,0))
                   * (CASE WHEN C.ACCT_CD LIKE '4%' AND C.CD_YN = 'D' THEN -1 ELSE 1 END) / 1000,0)
                   )  YR_BASE,
                SUM(CASE SIGN(CONVERT(INT, M.FIS_MONTH) - 12) WHEN 1 THEN 0
                    ELSE
                        ROUND((ISNULL(M.BASE_BUD,0)+ISNULL(M.ADD_BUD,0)+ISNULL(M.TRANS_BUD,0))
                     * (CASE WHEN C.ACCT_CD LIKE '4%' AND C.CD_YN = 'D' THEN -1 ELSE 1 END) / 1000,0)
                    END) QTOT_BASE,
                0  Q1,
                0  Q2,
                0  Q3,
                0  Q4,
                0  TOT_MONY
           FROM GCBGEXTT M, GCCACCTT C
          WHERE M.ACCT_CD = C.ACCT_CD
            AND M.FIS_YR     =   '2005'
            AND M.COST_UNT  LIKE '%'
            AND M.BUD_CD    LIKE '1%'
          GROUP BY M.FIS_YR, M.BUD_CD, M.ACCT_CD
                 ,(CASE WHEN C.LEVL = 3 AND C.IN_ACCT_YN = 'Y' THEN M.COST_UNT ELSE '' END)
UNION ALL
         SELECT M.FIS_YR, M.BUD_CD, M.ACCT_CD,
                (CASE WHEN C.LEVL = 3 AND C.IN_ACCT_YN = 'Y' THEN M.COST_UNT ELSE '' END) COST_UNT,
                0  YR_BASE,
                0  QTOT_BASE,
                SUM( CASE WHEN M.BUD_DTE BETWEEN '2005' + '0101' AND '2005' + '0331' THEN
                    ROUND(ISNULL(M.ESTI_MONY,0)
                  * (CASE WHEN C.ACCT_CD LIKE '4%' AND C.CD_YN = 'D' THEN -1 ELSE 1 END) / 1000,0)
                ELSE 0 END )    Q1,
                SUM( CASE WHEN M.BUD_DTE BETWEEN '2005' + '0401' AND '2005' + '0631' THEN
                    ROUND(ISNULL(M.ESTI_MONY,0)
                  * (CASE WHEN C.ACCT_CD LIKE '4%' AND C.CD_YN = 'D' THEN -1 ELSE 1 END) / 1000,0)
                ELSE 0 END )    Q2,
                SUM( CASE WHEN M.BUD_DTE BETWEEN '2005' + '0701' AND '2005' + '0931' THEN
                    ROUND(ISNULL(M.ESTI_MONY,0)
                  * (CASE WHEN C.ACCT_CD LIKE '4%' AND C.CD_YN = 'D' THEN -1 ELSE 1 END) / 1000,0)
                ELSE 0 END )    Q3,
                SUM( CASE WHEN M.BUD_DTE BETWEEN '2005' + '1001' AND '2005' + '1231' THEN
                    ROUND(ISNULL(M.ESTI_MONY,0)
                  * (CASE WHEN C.ACCT_CD LIKE '4%' AND C.CD_YN = 'D' THEN -1 ELSE 1 END) / 1000,0)
                ELSE 0 END )    Q4,
                SUM(ISNULL(ESTI_MONY,0))          TOT_MONY
          FROM GCBGAGRT M, GCCACCTT C
         WHERE M.ACCT_CD = C.ACCT_CD
           AND M.FIS_YR = '2005'
           AND M.BUD_DTE <= '20051231'
           AND M.COST_UNT  LIKE '%'
           AND M.BUD_CD    LIKE '1%'
           AND M.AGRE_STEP = '3'
         GROUP BY M.FIS_YR, M.BUD_CD, M.ACCT_CD
                ,(CASE WHEN C.LEVL = 3 AND C.IN_ACCT_YN = 'Y' THEN M.COST_UNT ELSE '' END)
) MA, GCCACCTT AC, GCCACCTT_CON CON
WHERE AC.ACCT_CD IN (CON.ACCT0, CON.ACCT1, CON.ACCT2, CON.ACCT3, CON.ACCT4, CON.ACCT5)
  AND AC.LEVL <= 5
  AND CON.ACCT_CD = MA.ACCT_CD
GROUP BY AC.BUD_CD, AC.ACCT_CD, AC.LEVL, AC.ACCT_NM
       ,(CASE WHEN AC.LEVL >= 3 THEN MA.COST_UNT ELSE '' END)
ORDER BY 2,5



