 SELECT AA.ACCT_CD,
 REPLICATE('', (AA.LEVL-1)*2) + AA.ACCT_NM           ACCT_NM,
 (case when '22BB%' = '%' then '' else CC.COST_UNT end) COST_UNT,
  SUM(ISNULL(CC.YR_BASE,0))           YR_BASE,
  SUM(ISNULL(CC.Q_BASE,0))            Q_BASE,
  SUM(ISNULL(CC.ESTI_MONY,0))         ESTI_MONY,
  SUM(ISNULL(CC.USED_MONY,0))         USED_MONY,
  SUM(ISNULL(CC.Q_ESTI_MONY,0))       Q_ESTI_MONY,
  SUM(ISNULL(CC.Q_USED_MONY,0))       Q_USED_MONY
  from GCCACCTT AA, GCCACCTT_CON BB,
      ( SELECT E.ACCT_CD                           ACCT_CD  ,
              E.ACCT_NM                           ACCT_NM  ,
              A.COST_UNT                          COST_UNT ,
              FLOOR(ISNULL(A.YR_BASE,0)/1000)     YR_BASE  ,
              FLOOR(ISNULL(B.Q_BASE,0)/1000)      Q_BASE   ,
              FLOOR(ISNULL(C.ESTI_MONY,0)/1000)   ESTI_MONY ,
              FLOOR(ISNULL(C.USED_MONY,0)/1000)   USED_MONY ,
              FLOOR(ISNULL(D.ESTI_MONY,0)/1000)   Q_ESTI_MONY ,
              FLOOR(ISNULL(D.USED_MONY,0)/1000)   Q_USED_MONY
      FROM GCCACCTT E,
          ( SELECT ACCT_CD,
                  COST_UNT,
                  ISNULL(SUM(BASE_BUD),0)+ISNULL(SUM(ADD_BUD),0)+
                  ISNULL(SUM(TRANS_BUD),0)     YR_BASE
          FROM GCBGEXTT
          WHERE FIS_YR     =   '2005'
            AND COST_UNT  LIKE '22BB%'
            AND ACCT_CD   LIKE '%'
            AND BUD_CD    LIKE '2%'
            AND FIS_MONTH <= '01'
            GROUP BY ACCT_CD, COST_UNT )  A,
          ( SELECT ACCT_CD,
                  COST_UNT,
                  ISNULL(SUM(BASE_BUD),0)  Q_BASE
            FROM GCBGEXTT
            WHERE FIS_YR     =   '2005'
             AND COST_UNT  LIKE '22BB%'
             AND ACCT_CD   LIKE '%'
             AND BUD_CD    LIKE '2%'
             AND FIS_MONTH BETWEEN '01' AND '01'
           GROUP BY ACCT_CD, COST_UNT )  B,
          ( SELECT ACCT_CD,
                  COST_UNT,
                  ISNULL(SUM(ESTI_MONY),0) ESTI_MONY,
                  ISNULL(SUM(USED_MONY),0) USED_MONY
            FROM GCBGAGRT
            WHERE FIS_YR   =   '2005'
              AND BUD_DTE  <= '20050331'
              AND COST_UNT  LIKE '22BB%'
              AND ACCT_CD   LIKE '%'
              AND BUD_CD    LIKE '2%'
              AND AGRE_STEP = '3'
           GROUP BY ACCT_CD, COST_UNT ) C,
          ( SELECT ACCT_CD,
                   COST_UNT,
                   ISNULL(SUM(ESTI_MONY),0) ESTI_MONY,
                   ISNULL(SUM(USED_MONY),0) USED_MONY
            FROM GCBGAGRT
            WHERE BUD_DTE BETWEEN '20050301'            AND '20050331'
              AND COST_UNT  LIKE '22BB%'
              AND ACCT_CD   LIKE '%'
              AND BUD_CD    LIKE '2%'
              AND AGRE_STEP = '3'
            GROUP BY ACCT_CD, COST_UNT ) D
      WHERE B.ACCT_CD  =* A.ACCT_CD
        AND C.ACCT_CD  =* A.ACCT_CD
        AND D.ACCT_CD  =* A.ACCT_CD
        AND E.ACCT_CD  =* A.ACCT_CD
        AND B.COST_UNT =* A.COST_UNT
        AND C.COST_UNT =* A.COST_UNT
        AND D.COST_UNT =* A.COST_UNT  
        AND E.COST_UNT =* A.COST_UNT  ) CC
WHERE AA.ACCT_CD in (BB.ACCT0, BB.ACCT1,BB.ACCT2, BB.ACCT3,BB.ACCT4, BB.ACCT5)
AND BB.ACCT_CD in ( SELECT DISTINCT ACCT_CD
FROM GCBGEXTT
WHERE FIS_YR      = '2005'
AND COST_UNT LIKE '22BB%'
AND ACCT_CD  LIKE '%'
AND BUD_CD   LIKE '2%')                  
AND AA.LEVL <= 3
AND BB.ACCT_CD *= CC.ACCT_CD
GROUP BY AA.ACCT_CD,AA.ACCT_NM,AA.LEVL,(case when '22BB%' = '%' then '' else CC.COST_UNT end )
