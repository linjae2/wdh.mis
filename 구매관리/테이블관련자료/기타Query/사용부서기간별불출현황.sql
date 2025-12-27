                    select MGR_DEPT                            MGR_DEPT
                          ,USER_DEPT                           USER_DEPT
                          ,ASSET_CLS                           ASSET_CLS
                          ,MTR_CD                              MTR_CD
                          ,MTR_SUBCD                           MTR_SUBCD
                          ,DTE                                 DTE
                          ,sum(PUTIN_SUM_QTY        )          PUTIN_SUM_QTY
                          ,sum(BACK_POUT_SUM_QTY    )          BACK_POUT_SUM_QTY
                          ,sum(TOUT_SUM_QTY         )          TOUT_SUM_QTY
                          ,sum(BACK_PUTIN_SUM_QTY   )          BACK_PUTIN_SUM_QTY
                          ,sum(ADJ_SUM_QTY          )          ADJ_SUM_QTY
                          ,sum(OCS_SUM_QTY          )          OCS_SUM_QTY
                          ,sum(REAL_STCK            )          REAL_STCK
                      from (
                      SELECT  C.MGT_DEPT                                                              MGR_DEPT
                              ,A.DEPT_CD                                                              USER_DEPT
                              ,A.PUTIN_DTE    /*일출고내역조회*/                                     DTE
                              ,B.ASSET_CLS                                                           ASSET_CLS
                              ,B.MTR_CD                                                              MTR_CD
                              ,B.MTR_SUBCD                                                           MTR_SUBCD
                              ,(case when A.PUTIN_CLS = 'A' then B.QTY else 0 end)                 PUTIN_SUM_QTY
                              ,(case when A.PUTIN_CLS = 'C' then B.QTY else 0 end)                 BACK_POUT_SUM_QTY
                              , 0                                                                    TOUT_SUM_QTY
                              , 0                                                                    BACK_PUTIN_SUM_QTY
                              , 0                                                                    ADJ_SUM_QTY
                              , 0                                                                    OCS_SUM_QTY
                              , 0                                                                    REAL_STCK
                          FROM GEUSDICT A
                              ,GEUSDIDT B
                              ,GEMTCDIT C
                              ,CCDEPART D
                         WHERE A.PUTIN_CLS            = B.PUTIN_CLS
                           AND A.DEPT_CD              = B.DEPT_CD
                           AND A.YR                   = B.YR
                           AND A.SEQ                  = B.SEQ
                           AND C.ASSET_CLS            = B.ASSET_CLS
                           AND C.MTR_CD               = B.MTR_CD
                           AND C.MTR_SUBCD            = B.MTR_SUBCD
                           AND RTRIM(A.SEND_DEPT_CD) *= D.DEPT_CD
                           AND A.DEPT_CD              =  '14AA'
                           AND B.MTR_CD     BETWEEN isnull(rtrim( 'WFIX5'   ), B.MTR_CD    )
                                                AND isnull(rtrim( 'WFIX5'   ), B.MTR_CD    )
                           AND A.PUTIN_DTE  BETWEEN isnull(rtrim( '2006-01-01'   ), A.PUTIN_DTE )
                                                AND isnull(rtrim( '2008-01-01'   ), A.PUTIN_DTE )
                     union all
                      SELECT   C.MGT_DEPT                                                            MGR_DEPT
                              ,A.DEPT_CD                                                             USER_DEPT
                              ,A.TOUT_DTE                                                            DTE
                              ,B.ASSET_CLS                                                           ASSET_CLS
                              ,B.MTR_CD                                                              MTR_CD
                              ,B.MTR_SUBCD                                                           MTR_SUBCD
                              ,0                                                                     PUTIN_SUM_QTY
                              ,0                                                                     BACK_POUT_SUM_QTY
                              ,(case when A.TOUT_CLS not in ('C','D','T') then B.QTY else 0 end)   TOUT_SUM_QTY
                              ,(case when A.TOUT_CLS = 'C' then B.QTY else 0 end)                      BACK_PUTIN_SUM_QTY
                              ,(case when A.TOUT_CLS in ('D','T') then B.QTY else 0 end)             ADJ_SUM_QTY
                              , 0                                                                    OCS_SUM_QTY
                              ,(case when A.TOUT_CLS in ('D','T') then B.REAL_STCK else 0 end)       REAL_STCK
                          FROM GEUSDOCT A
                             , GEUSDODT B
                             , GEMTCDIT C
                              ,CCDEPART D
                         WHERE A.TOUT_CLS             = B.TOUT_CLS
                           AND A.DEPT_CD              = B.DEPT_CD
                           AND A.YR                   = B.YR
                           AND A.SEQ                  = B.SEQ
                           AND RTRIM(A.RECE_DEPT_CD)  *= D.DEPT_CD
                           AND C.ASSET_CLS            = B.ASSET_CLS
                           AND C.MTR_CD               = B.MTR_CD
                           AND C.MTR_SUBCD            = B.MTR_SUBCD
                           AND A.DEPT_CD              =  '14AA'
                           AND B.MTR_CD    BETWEEN isnull(rtrim( 'WFIX5'   ), B.MTR_CD    )
                                               AND isnull(rtrim( 'WFIX5'   ), B.MTR_CD    )
                           AND A.TOUT_DTE  BETWEEN isnull(rtrim( '2006-01-01'   ), A.TOUT_DTE  )
                                               AND isnull(rtrim( '2008-01-01'   ), A.TOUT_DTE  )
                           UNION ALL
                           SELECT   C.MGT_DEPT                                                            MGR_DEPT
                                   ,A.USE_DEPT_CD                                                         USER_DEPT
                                   ,A.DTE                                                                 DTE
                                   ,A.ASSET_CLS                                                           ASSET_CLS
                                   ,A.MTR_CD                                                              MTR_CD
                                   ,A.MTR_SUBCD                                                           MTR_SUBCD
                                   ,IN_QTY                                                                PUTIN_SUM_QTY
                                   ,0                                                                     BACK_POUT_SUM_QTY
                                   ,0                                                                     TOUT_SUM_QTY
                                   ,0                                                                     BACK_PUTIN_SUM_QTY
                                   ,0                                                                     ADJ_SUM_QTY
                                   ,USE_QTY                                                               OCS_SUM_QTY
                                   ,CURR_QTY                                                              REAL_STCK

                           FROM GEUSSTDT A, GEMTCDIT C
                           WHERE 1 = 1
                           AND A.MTR_CD    BETWEEN isnull(rtrim( 'WFIX5'   ), A.MTR_CD    )
                                               AND isnull(rtrim( 'WFIX5'   ), A.MTR_CD    )
                           AND A.ASSET_CLS            = C.ASSET_CLS
                           AND A.MTR_CD               = C.MTR_CD
                           AND A.MTR_SUBCD            = C.MTR_SUBCD
                           AND A.DTE  BETWEEN isnull(rtrim( '2006-01-01'   ), A.DTE  )
                                      AND isnull(rtrim( '2008-01-01'   ), A.DTE  )
                    )  KK
                    group by  MGR_DEPT,USER_DEPT,ASSET_CLS
                            , MTR_CD
                            , MTR_SUBCD
                            , DTE
