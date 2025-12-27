-- 계정일별 집계에서
-- 특정일자에 생성되거나 편집된 결의서에 포함된
-- 계정집계내역을 상위 집계계정을 포함하여 조회하는 쿼리.

SELECT M.*
FROM GCSSSDYT M
WHERE M.FIS_YR = '2005'
AND M.FIS_MONTH = '10'
AND (EXISTS (
SELECT 1
FROM GCSLIPFT D
WHERE D.FIS_DTE LIKE '200510%'
AND (D.REGDTE = '20051007' OR D.UPDT_DTE = '20051007')
AND D.ACCT_CD = M.ACCT_CD
AND D.FIS_DTE = M.FIS_DTE
AND D.SLP_ACT_CD >= '7')
OR EXISTS (
        SELECT *
          FROM GCCACCTT_CON MM
         WHERE ACCT_CD IN (SELECT DISTINCT ACCT_CD
                             FROM GCSLIPFT D
                            WHERE D.FIS_DTE LIKE '200510%'
                              AND (D.REGDTE = '20051007' OR D.UPDT_DTE = '20051007')
                              AND D.ACCT_CD = MM.ACCT_CD
                              AND D.SLP_ACT_CD >= '7')
           AND (MM.ACCT0 = M.ACCT_CD
            OR  MM.ACCT1 = M.ACCT_CD
            OR  MM.ACCT2 = M.ACCT_CD
            OR  MM.ACCT3 = M.ACCT_CD
            OR  MM.ACCT4 = M.ACCT_CD
            OR  MM.ACCT5 = M.ACCT_CD ))
)
