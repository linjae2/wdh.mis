SELECT ISNULL(AA.ACCT_CD, ' ')                                                  ACCT_CD     ,
       ISNULL(AA.PRE_TOT ,0)                                                      PRE_TOT     ,
       ISNULL(AA.CURR_ADD,0)                                                      CURR_ADD    ,
       ISNULL(AA.CURR_DIS,0)                                                      CURR_DIS    ,
       ISNULL(BB.AVE_PRC,     ISNULL(ROUND(FF.AVE_PRC,0),0))                               AVE_PRC     ,
       ISNULL(BB.AVE_RETURN,  ISNULL(ROUND(FF.AVE_RETURN,0),0))                            AVE_RETURN  ,
       ISNULL(BB.AVE_RETURN1, ISNULL(GG.AVE_RETURN1,0))                           AVE_RETURN1 ,
       BB.SLPNO                                                                   SLPNO       ,
       BB.ROWNO                                                                   ROWNO       ,
       ISNULL(case BB.SLPNO WHEN NULL THEN (AA.CURR_TOT + ISNULL(BB.AVE_PRC, 0))
                                      else  AA.CURR_TOT END, 0)                   CURR_TOT    ,
       ISNULL(BB.CALC_AVE, ISNULL(ROUND(FF.AVE_PRC,0)+ROUND(FF.AVE_RETURN,0)+GG.AVE_RETURN1, 0))    AVE_MONY    ,
       FF.DEPT_CD                                                                 DEPT_CD     ,
       CC.DEPT_NM                                                                 DEPT_NM     ,
       ' ' FLAG
     FROM CCDEPART CC,
      (
        SELECT ISNULL(B.ACCT_CD, ' ')                                                  ACCT_CD,
   	          SUM(case SIGN(CONVERT(NUMERIC,ISNULL(A.FIS_MONTH,'0'))-CONVERT(NUMERIC,'01')) WHEN -1 THEN ISNULL(A.MD_SUM,0)-ISNULL(A.MC_SUM, 0) else 0 END) PRE_TOT,
   	          SUM(case SIGN(CONVERT(NUMERIC,ISNULL(A.FIS_MONTH,'0'))-CONVERT(NUMERIC,'01')) WHEN  0 THEN ISNULL(A.MD_SUM,0) else 0 END)  CURR_ADD,
   	          SUM(case SIGN(CONVERT(NUMERIC,ISNULL(A.FIS_MONTH,'0'))-CONVERT(NUMERIC,'01')) WHEN  0 THEN ISNULL(A.MC_SUM,0) else 0 END)  CURR_DIS,
   	          SUM(ISNULL(A.MD_SUM,0) - ISNULL(A.MC_SUM,0))                              CURR_TOT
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
           AND A.FIS_MONTH   <= '01'
           AND A.HOSPI     LIKE rtrim('1') + '%'
           AND A.MGTITEM1  IS NULL
           AND A.MGTITEM2  IS NULL
           AND A.MGTITEM3  IS NULL
           AND A.ACCT_CD =* B.ACCT_CD
         GROUP BY B.ACCT_CD
      )  AA,
      (
        SELECT ISNULL(ACCT_CD, ' ')              ACCT_CD
              ,ISNULL(DEPT_CD, '22BB')            DEPT_CD
              ,ISNULL(MAX(SLPNO), '0')           SLPNO
              ,ISNULL(MAX(ROWNO), 0)               ROWNO
              ,ISNULL(SUM(AVE_PRC), 0)             AVE_PRC
              ,ISNULL(SUM(AVE_RETURN), 0)          AVE_RETURN
              ,ISNULL(SUM(AVE_RETURN1), 0)         AVE_RETURN1
              ,ISNULL(SUM(CALC_AVE), 0)            CALC_AVE
         FROM GCSLPOUT
        WHERE FIS_YR    = '2005'
          AND FIS_MONTH = '01'
          AND HOSPI LIKE rtrim('1') + '%'
        GROUP BY ACCT_CD,DEPT_CD
      ) BB ,
      (
        SELECT ISNULL(D.ACCT_CD, ' ')   ACCT_CD,
               A.DEPT_CD                  DEPT_CD,
               SUM(CASE WHEN A.DEPT_CD = '14AA' THEN (CASE WHEN A.TOUT_CLS in ('B', 'D')
                                                             THEN (B.QTY * P.AVE_PRC) ELSE 0 END)
                        ELSE (CASE WHEN A.TOUT_CLS = 'B' THEN (B.QTY * P.AVE_PRC) ELSE 0 END) END) AVE_PRC,
               SUM(case A.TOUT_CLS WHEN 'C' THEN (B.QTY * P.AVE_PRC) ELSE 0 END) AVE_RETURN
          FROM GEMDPOCT A,
               GEMDPODT B,
               GEMTCDIT D,
               GEMAVPRT P
         WHERE A.TOUT_DTE  BETWEEN '2005-01-01' AND '2005-01-31'
           AND B.TOUT_CLS     = A.TOUT_CLS
           AND B.DEPT_CD      = A.DEPT_CD
           AND B.YR           = A.YR
           AND B.SEQ          = A.SEQ
           AND D.ASSET_CLS    = B.ASSET_CLS
           AND D.MTR_CD       = B.MTR_CD
           AND D.MTR_SUBCD    = B.MTR_SUBCD
           AND P.ASSET_CLS    = B.ASSET_CLS
           AND P.MTR_CD       = B.MTR_CD
           AND P.OCC_DTE      = A.TOUT_DTE
         GROUP BY D.ACCT_CD, A.DEPT_CD
      )  FF,
      (
        SELECT ISNULL(D.ACCT_CD, ' ')   ACCT_CD,
               A.DEPT_CD                  DEPT_CD,
               SUM(case A.PUTIN_CLS WHEN 'C' THEN ISNULL(B.PUTIN_MONY, 0) ELSE 0 END) AVE_RETURN1
          FROM GEMDPICT A,
               GEMDPIDT B,
               GEMTCDIT D
         WHERE A.PUTIN_DTE  BETWEEN '2005-01-01' AND '2005-01-31'
           AND B.PUTIN_CLS    = A.PUTIN_CLS
           AND B.DEPT_CD      = A.DEPT_CD
           AND B.YR           = A.YR
           AND B.SEQ          = A.SEQ
           AND D.ASSET_CLS    = B.ASSET_CLS
           AND D.MTR_CD       = B.MTR_CD
           AND D.MTR_SUBCD    = B.MTR_SUBCD
         GROUP BY D.ACCT_CD, A.DEPT_CD
      )  GG
   WHERE BB.ACCT_CD =* AA.ACCT_CD
     AND FF.ACCT_CD =* AA.ACCT_CD
     AND GG.ACCT_CD =* AA.ACCT_CD
     AND FF.DEPT_CD =* BB.DEPT_CD
     AND FF.DEPT_CD =* GG.DEPT_CD
     AND CC.DEPT_CD =* FF.DEPT_CD


