                 SELECT  AA.ACCT_CD
                       , BB.ACCT_NM
                       , ISNULL(SUM(CC.BASIC_QTY            ),0)  BASIC_QTY
                       , ISNULL(SUM(CC.BASIC_MONY           ),0)  BASIC_MONY
                       , ISNULL(SUM(CC.PUTIN_SUM_QTY        ),0)  PUTIN_SUM_QTY
                       , ISNULL(SUM(CC.TOUT_SUM_QTY         ),0)  TOUT_SUM_QTY
                       , ISNULL(SUM(CC.BACK_PUTIN_SUM_QTY   ),0)  BACK_PUTIN_SUM_QTY
                       , ISNULL(SUM(CC.BACK_POUT_SUM_QTY    ),0)  BACK_POUT_SUM_QTY
                       , ISNULL(SUM(CC.ADJ_SUM_QTY          ),0)  ADJ_SUM_QTY
                       , ISNULL(SUM(CC.PUTIN_SUM_MONY       ),0)  PUTIN_SUM_MONY
                       , ISNULL(SUM(CC.TOUT_SUM_MONY        ),0)  TOUT_SUM_MONY
                       , ISNULL(SUM(CC.BACK_PUTIN_SUM_MONY  ),0)  BACK_PUTIN_SUM_MONY
                       , ISNULL(SUM(CC.BACK_POUT_SUM_MONY   )*-1,0)  BACK_POUT_SUM_MONY
                       , ISNULL(SUM(CC.ADJ_SUM_MONY         ),0)  ADJ_SUM_MONY
                       , ISNULL(SUM(CC.END_QTY              ),0)  END_QTY
                       , ISNULL(SUM(CC.END_MONY             ),0)  END_MONY
                 FROM GEMGTACT AA
                    , GCCACCTT BB
                    , ( SELECT  C.ACCT_CD
                               ,C.ASSET_CLS
                               ,C.MTR_CD
                               ,C.MTR_SUBCD
                               ,B.MGT_DEPT
                               ,(SELECT B_M_STCK_QTY
                                   FROM GEMTSTDT
                                  WHERE DTE    <  '2005-12'||'-01'
                                    AND MTR_CD = '4100001'
                                    AND ASSET_CLS = C.ASSET_CLS
                                    AND MTR_CD    = C.MTR_CD
                                    AND MTR_SUBCD = C.MTR_SUBCD
                               GROUP BY ASSET_CLS, MTR_CD, MTR_SUBCD
                                 HAVING DTE = MAX(DTE)
                                 )   BASIC_QTY
                              , (SELECT B_M_STCK_MONY
                                   FROM GEMTSTDT
                                  WHERE DTE    <  '2005-12'||'-01'
                                    AND ASSET_CLS = C.ASSET_CLS
                                    AND MTR_CD    = C.MTR_CD
                                    AND MTR_SUBCD = C.MTR_SUBCD
                               GROUP BY ASSET_CLS, MTR_CD, MTR_SUBCD
                                 HAVING DTE = MAX(DTE)
                                 )   BASIC_MONY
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
                               ,(SELECT B_M_STCK_QTY
                                   FROM GEMTSTDT
                                  WHERE DTE    <= '2005-12'||'-31'
                                    AND ASSET_CLS = C.ASSET_CLS
                                    AND MTR_CD    = C.MTR_CD
                                    AND MTR_SUBCD = C.MTR_SUBCD
                               GROUP BY ASSET_CLS, MTR_CD, MTR_SUBCD
                                 HAVING DTE = MAX(DTE)
                                 )   END_QTY

                               ,(SELECT B_M_STCK_MONY
                                   FROM GEMTSTDT
                                  WHERE DTE    <= '2005-12'||'-31'
                                    AND MTR_CD = '4100001'
                                    AND ASSET_CLS = C.ASSET_CLS
                                    AND MTR_CD    = C.MTR_CD
                                    AND MTR_SUBCD = C.MTR_SUBCD
                               GROUP BY ASSET_CLS, MTR_CD, MTR_SUBCD
                                 HAVING DTE = MAX(DTE)
                                 )   END_MONY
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
                                 WHERE A.DTE    BETWEEN '2005-12'||'-01'
                                                    AND '2005-12'||'-31'
                                   AND A.MTR_CD = '4100001'
                                   AND A.ASSET_CLS = '1') A
                              ,( SELECT ASSET_CLS, MTR_CD, MTR_SUBCD, INIT_YM, MGT_DEPT
                                FROM GEMTINIT
                               WHERE 1 = 1
                                 AND MGT_DEPT   = '22BB'
                                 AND ASSET_CLS  = '1'
                              GROUP BY  ASSET_CLS, MTR_CD, MTR_SUBCD,MGT_DEPT
                              HAVING INIT_YM = MAX(INIT_YM)   ) B
                              ,GEMTCDIT C
                 WHERE A.ASSET_CLS =* B.ASSET_CLS
                   AND A.MTR_CD    =* B.MTR_CD
                   AND A.MTR_SUBCD =* B.MTR_SUBCD
                   AND B.ASSET_CLS =  C.ASSET_CLS
                   AND B.MTR_CD    =  C.MTR_CD
                   AND B.MTR_SUBCD =  C.MTR_SUBCD
                   AND C.ASSET_CLS = '1'
                   AND C.ACCT_CD = '11341'
                   AND A.MTR_CD = '4100001'
--                   AND C.ACCT_CD BETWEEN ISNULL(RTRIM(''+aFROM_ACCT+''),C.ACCT_CD)
--                                     AND ISNULL(RTRIM(''+aTO_ACCT+''),C.ACCT_CD)
                 GROUP BY C.ACCT_CD
                         ,C.ASSET_CLS
                         ,C.MTR_CD
                         ,C.MTR_SUBCD
                         ,B.MGT_DEPT  ) CC
                 WHERE CC.ASSET_CLS    =* AA.ASSET_CLS
                   AND CC.ACCT_CD      =* AA.ACCT_CD
                   AND CC.MGT_DEPT     =* AA.MGT_DEPT_CD
                   AND BB.ACCT_CD      = AA.ACCT_CD
                   AND AA.MGT_DEPT_CD  = '22BB'
                   AND AA.ASSET_CLS    = '1'
                 GROUP BY AA.ACCT_CD, BB.ACCT_NM





select B.*,T_STCK,T_STCK_MONY,D.AVE_PRC,OCC_DTE from GEMDPOCT A,GEMDPODT B,GEMTCDIT C,GEMAVPRT D
WHERE TOUT_DTE LIKE '2005-12%'
AND A.TOUT_CLS = B.TOUT_CLS
AND A.DEPT_CD = B.DEPT_CD
AND A.YR = B.YR
AND A.SEQ = B.SEQ
AND B.MTR_CD = C.MTR_CD
AND C.ACCT_CD = '11341'
AND B.MTR_CD = D.MTR_CD
AND A.TOUT_DTE = D.OCC_DTE
--AND B.MTR_CD = '4100001'


SELECT * FROM GEMTSTDT
WHERE MTR_CD = '4100001'
AND DTE = '2005-12-30'


--SELECT * FROM GEMAVPRT




select B.* from GEMDPOCT A,GEMDPODT B
WHERE TOUT_DTE LIKE '2005-12%'
AND A.TOUT_CLS = B.TOUT_CLS
AND A.DEPT_CD = B.DEPT_CD
AND A.YR = B.YR
AND A.SEQ = B.SEQ

select DISTINCT A.SEQ from GEMDPOCT A,GEMDPODT B
WHERE TOUT_DTE LIKE '2005-12%'
AND A.TOUT_CLS = B.TOUT_CLS
AND A.DEPT_CD = B.DEPT_CD
AND A.YR = B.YR
AND A.SEQ = B.SEQ



INSERT INTO GEMDPODT_20060404
SELECT *  from GEMDPODT
where YR = '2005'
AND DEPT_CD = '22BB'
--AND MTR_CD = '4100001'
AND SEQ IN (
select DISTINCT A.SEQ from GEMDPOCT A,GEMDPODT B
WHERE TOUT_DTE LIKE '2005-12%'
AND A.TOUT_CLS = B.TOUT_CLS
AND A.DEPT_CD = B.DEPT_CD
AND A.YR = B.YR
AND A.SEQ = B.SEQ)



SELECT *   FROM GEMTSTDT
  WHERE DTE    BETWEEN '2005-12'||'-01'
                     AND '2005-12'||'-31'

