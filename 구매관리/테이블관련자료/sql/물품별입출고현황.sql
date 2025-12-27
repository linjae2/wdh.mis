SELECT  C.ACCT_CD
       ,C.ASSET_CLS
       ,C.MTR_CD
       ,C.MTR_SUBCD
       ,B.MGT_DEPT
       ,C.MTR_NM_KOR
       ,C.MTR_NM_ENG2
       ,C.SZ
       ,C.UNT
      ,(select MAKER_NM
          from GEMANCOT
         where MAKER_CD = C.MAKER_CD )           MAKER_NM
       ,isnull((SELECT B_M_STCK_QTY
                  FROM GEMTSTDT
                 WHERE DTE    <  ::FROM_YM||'-01'
                   AND ASSET_CLS = C.ASSET_CLS
                   AND MTR_CD    = C.MTR_CD
                   AND MTR_SUBCD = C.MTR_SUBCD
              GROUP BY ASSET_CLS, MTR_CD, MTR_SUBCD
                HAVING DTE = MAX(DTE)),0)        BASIC_QTY
      ,isnull(SELECT B_M_STCK_MONY
                FROM GEMTSTDT
               WHERE DTE    <  ::FROM_YM||'-01'
                 AND ASSET_CLS = C.ASSET_CLS
                 AND MTR_CD    = C.MTR_CD
                 AND MTR_SUBCD = C.MTR_SUBCD
            GROUP BY ASSET_CLS, MTR_CD, MTR_SUBCD
              HAVING DTE = MAX(DTE)),0)          BASIC_MONY
       ,SUM(ISNULL(A.PUTIN_SUM_QTY        , 0))  PUTIN_SUM_QTY
       ,SUM(ISNULL(A.TOUT_SUM_QTY         , 0))  TOUT_SUM_QTY
       ,SUM(ISNULL(A.BACK_PUTIN_SUM_QTY   , 0))  BACK_PUTIN_SUM_QTY
       ,SUM(ISNULL(A.BACK_POUT_SUM_QTY    , 0))  BACK_POUT_SUM_QTY
       ,SUM(ISNULL(A.ADJ_SUM_QTY          , 0))  ADJ_SUM_QTY
       ,SUM(ISNULL(A.PUTIN_SUM_MONY       , 0))  PUTIN_SUM_MONY
       ,SUM(ISNULL(A.TOUT_SUM_MONY        , 0))  TOUT_SUM_MONY
       ,SUM(ISNULL(A.BACK_PUTIN_SUM_MONY  , 0))  BACK_PUTIN_SUM_MONY
       ,SUM(ISNULL(A.BACK_POUT_SUM_MONY   , 0))  BACK_POUT_SUM_MONY
       ,SUM(ISNULL(A.ADJ_SUM_MONY         , 0))  ADJ_SUM_MONY
       ,isnull((SELECT B_M_STCK_QTY
                  FROM GEMTSTDT
                 WHERE DTE    <= ::TO_YM||'-01'
                   AND ASSET_CLS = C.ASSET_CLS
                   AND MTR_CD    = C.MTR_CD
                   AND MTR_SUBCD = C.MTR_SUBCD
              GROUP BY ASSET_CLS, MTR_CD, MTR_SUBCD
                HAVING DTE = MAX(DTE)),0)        END_QTY
      ,isnull(SELECT B_M_STCK_MONY
                FROM GEMTSTDT
               WHERE DTE    <=  ::TO_YM||'-01'
                 AND ASSET_CLS = C.ASSET_CLS
                 AND MTR_CD    = C.MTR_CD
                 AND MTR_SUBCD = C.MTR_SUBCD
            GROUP BY ASSET_CLS, MTR_CD, MTR_SUBCD
              HAVING DTE = MAX(DTE)),0)          END_MONY
  FROM (SELECT A.ASSET_CLS
              ,A.MTR_CD
              ,A.MTR_SUBCD
              ,A.B_M_STCK_QTY
              ,A.B_M_STCK_MONY
              ,A.PUTIN_SUM_QTY
              ,A.TOUT_SUM_QTY
              ,A.BACK_PUTIN_SUM_QTY
              ,A.BACK_POUT_SUM_QTY
              ,A.ADJ_SUM_QTY
              ,A.PUTIN_SUM_MONY
              ,A.TOUT_SUM_MONY
              ,A.BACK_PUTIN_SUM_MONY
              ,A.BACK_POUT_SUM_MONY
              ,A.ADJ_SUM_MONY
          FROM GEMTSTDT A
         WHERE A.DTE    BETWEEN ::FROM_YM||'-01'
                            AND ::TO_YM  ||'-31') A
      ,( SELECT ASSET_CLS, MTR_CD, MTR_SUBCD, INIT_YM, MGT_DEPT
           FROM GEMTINIT
          WHERE INIT_YM BETWEEN ::FROM_YM
                            AND ::TO_YM
            AND MGT_DEPT   = ::MGT_DEPT
       GROUP BY  ASSET_CLS, MTR_CD, MTR_SUBCD
         HAVING INIT_YM = MAX(INIT_YM)   ) B
      ,GEMTCDIT C
WHERE A.ASSET_CLS =* B.ASSET_CLS
  AND A.MTR_CD    =* B.MTR_CD
  AND A.MTR_SUBCD =* B.MTR_SUBCD
  AND B.ASSET_CLS =  C.ASSET_CLS
  AND B.MTR_CD    =  C.MTR_CD
  AND B.MTR_SUBCD =  C.MTR_SUBCD
  AND C.ASSET_CLS = '1'
  AND C.ACCT_CD BETWEEN ISNULL(RTRIM(::FROM_ACCT),C.ACCT_CD)
                    AND ISNULL(RTRIM(::TO_ACCT),C.ACCT_CD)
GROUP BY C.ACCT_CD
       ,C.ASSET_CLS
       ,C.MTR_CD
       ,C.MTR_SUBCD
       ,B.MGT_DEPT
       ,C.MTR_NM_KOR
       ,C.MTR_NM_ENG2
       ,C.SZ
       ,C.UNT