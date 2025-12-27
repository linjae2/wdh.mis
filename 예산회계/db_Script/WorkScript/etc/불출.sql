SELECT ISNULL(AA.ACCT_CD, ' ')                                                    ACCT_CD     ,
       ISNULL(AA.DEPT_CD,'**')                                                    DEPT_CD     ,
       SUM(ISNULL(AA.PRE_TOT ,0))                                                 PRE_TOT     ,
       SUM(ISNULL(AA.CURR_ADD,0))                                                 CURR_ADD    ,
       SUM(ISNULL(AA.CURR_DIS,0))                                                 CURR_DIS    ,
       SUM(ISNULL(AA.AVE_PRC,0))                          AVE_PRC     ,
       SUM(ISNULL(AA.AVE_RETURN,0))                       AVE_RETURN  ,
       SUM(ISNULL(AA.AVE_RETURN1,0))                      AVE_RETURN1 ,
       MAX(AA.SLPNO)                                                              SLPNO       ,
       MAX(AA.ROWNO)                                                              ROWNO       ,
       SUM(CASE AA.SLPNO WHEN '0' THEN
                              ISNULL(AA.CURR_TOT,0) + ISNULL(AA.AVE_PRC, 0)
                         ELSE ISNULL(AA.CURR_TOT,0) END)                  CURR_TOT    ,
       SUM(CASE AA.CALC_AVE WHEN 0 THEN
                              ISNULL(AA.AVE_PRC,0) + ISNULL(AA.AVE_RETURN,0) + ISNULL(AA.AVE_RETURN1,0) ELSE 0 END) AVE_MONY   ,
       ' '                                                                        FLAG
  FROM(SELECT ISNULL(A.ACCT_CD, ' ')                                                   ACCT_CD,
              '**'                                                                     DEPT_CD,
              (case SIGN(CONVERT(NUMERIC,ISNULL(A.FIS_MONTH,'0'))-CONVERT(NUMERIC,'02')) WHEN -1 THEN
                                 ISNULL(A.MD_SUM,0)-ISNULL(A.MC_SUM, 0) else 0 END)    PRE_TOT,
              (case SIGN(CONVERT(NUMERIC,ISNULL(A.FIS_MONTH,'0'))-CONVERT(NUMERIC,'02')) WHEN  0 THEN
                                 ISNULL(A.MD_SUM,0) else 0 END)                        CURR_ADD,
              (case SIGN(CONVERT(NUMERIC,ISNULL(A.FIS_MONTH,'0'))-CONVERT(NUMERIC,'02')) WHEN  0 THEN
                                 ISNULL(A.MC_SUM,0) else 0 END)                        CURR_DIS,
              (ISNULL(A.MD_SUM,0) - ISNULL(A.MC_SUM,0))                                CURR_TOT,
              0                                                                        AVE_PRC,
              0                                                                        AVE_RETURN,
              0                                                                        AVE_RETURN1,
              0                                                                        CALC_AVE,
              '0'                                                                      SLPNO,
              0                                                                        ROWNO
         FROM GCSSSMNT A, (
                             SELECT AA.ACCT_CD
                               FROM GCCACCTT_CON AA, ( SELECT ACCT_CD, LEVL
                                                         FROM GCCACCTT
                                                        WHERE ACCT_CD = '11300'
                                                      ) BB, GCCACCTT CC
                              WHERE BB.ACCT_CD = (CASE BB.LEVL WHEN 0 THEN AA.ACCT0
                                                               WHEN 1 THEN AA.ACCT1
                                                               WHEN 2 THEN AA.ACCT2
                                                               WHEN 3 THEN AA.ACCT3
                                                               WHEN 4 THEN AA.ACCT4
                                                               WHEN 5 THEN AA.ACCT5 END)
                                and AA.ACCT_CD <> '11300'
                                and AA.ACCT_CD = CC.ACCT_CD
                                and CC.IN_ACCT_YN = 'Y'
                            ) B
         WHERE A.FIS_YR       = '2005'
           AND A.FIS_MONTH   <= '02'
           AND A.HOSPI     LIKE rtrim('1') + '%'
           AND A.MGTITEM1  IS NULL
           AND A.MGTITEM2  IS NULL
           AND A.MGTITEM3  IS NULL
           AND A.ACCT_CD = B.ACCT_CD
UNION ALL
      SELECT ISNULL(ACCT_CD, ' ')                 ACCT_CD,
              '**'                                 DEPT_CD,
              0                                    PRE_TOT,
              0                                    CURR_ADD,
              0                                    CURR_DIS,
              0                                    CURR_TOT,
              ISNULL(AVE_PRC, 0)                   AVE_PRC,
              ISNULL(AVE_RETURN, 0)                AVE_RETURN,
              ISNULL(AVE_RETURN1, 0)               AVE_RETURN1,
              ISNULL(CALC_AVE, 0)                  CALC_AVE,
              ISNULL(SLPNO, '0')                   SLPNO,
              ISNULL(ROWNO, 0)                     ROWNO
         FROM GCSLPOUT
        WHERE FIS_YR    = '2005'
          AND FIS_MONTH = '02'
          AND HOSPI LIKE rtrim('1') + '%'
UNION ALL
      SELECT ISNULL(D.ACCT_CD, ' ')                                               ACCT_CD,
              A.DEPT_CD                                                            DEPT_CD,
              0                                                                    PRE_TOT,
              0                                                                    CURR_ADD,
              0                                                                    CURR_DIS,
              0                                                                    CURR_TOT,
              (CASE WHEN A.DEPT_CD = '14AA' THEN
                         (CASE WHEN A.TOUT_CLS in ('B', 'D') THEN
                                    ISNULL(B.TOUT_MONY,0) ELSE 0 END)
                    ELSE (CASE WHEN A.TOUT_CLS = 'B' THEN
                                    ISNULL(B.TOUT_MONY, 0) ELSE 0 END)
                    END)                                                           AVE_PRC,
              (case A.TOUT_CLS WHEN 'C' THEN ISNULL(B.TOUT_MONY, 0) ELSE 0 END)    AVE_RETURN,
              0                                                                    AVE_RETURN1,
              0                                                                    CALC_AVE,
              '0'                                                                  SLPNO,
              0                                                                    ROWNO
          FROM GEMDPOCT A,
               GEMDPODT B,
               GEMTCDIT D
         WHERE A.TOUT_DTE  BETWEEN '2005-02-01' AND '2005-02-31'
           AND B.TOUT_CLS     = A.TOUT_CLS
           AND B.DEPT_CD      = A.DEPT_CD
           AND B.YR           = A.YR
           AND B.SEQ          = A.SEQ
           AND D.ASSET_CLS    = B.ASSET_CLS
           AND D.MTR_CD       = B.MTR_CD
           AND D.MTR_SUBCD    = B.MTR_SUBCD
UNION ALL
      SELECT ISNULL(D.ACCT_CD, ' ')   ACCT_CD,
              A.DEPT_CD                                                            DEPT_CD,
              0                                                                    PRE_TOT,
              0                                                                    CURR_ADD,
              0                                                                    CURR_DIS,
              0                                                                    CURR_TOT,
              0                                                                    AVE_PRC,
              0                                                                    AVE_RETURN,
              (case A.PUTIN_CLS WHEN 'C' THEN ISNULL(B.PUTIN_MONY, 0) ELSE 0 END)  AVE_RETURN1,
              0                                                                    CALC_AVE,
              '0'                                                                  SLPNO,
              0                                                                    ROWNO
         FROM GEMDPICT A,
              GEMDPIDT B,
              GEMTCDIT D
         WHERE A.PUTIN_DTE  BETWEEN '2005-02-01' AND '2005-02-31'
           AND B.PUTIN_CLS    = A.PUTIN_CLS
           AND B.DEPT_CD      = A.DEPT_CD
           AND B.YR           = A.YR
           AND B.SEQ          = A.SEQ
           AND D.ASSET_CLS    = B.ASSET_CLS
           AND D.MTR_CD       = B.MTR_CD
           AND D.MTR_SUBCD    = B.MTR_SUBCD
) AA
GROUP BY AA.ACCT_CD, AA.DEPT_CD
ORDER BY 1, 2
