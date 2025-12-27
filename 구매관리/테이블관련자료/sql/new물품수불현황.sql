
 SELECT   AA.PUTIN_DTE                                                      PUTIN_DTE
         ,AA.VENDOR_NM                                                      VENDOR_NM
         ,AA.SUB_DOC_NO                                                     SUB_DOC_NO
         ,AA.PRC                                                            PRC
         ,AA.PUTIN_QTY                                                      PUTIN_QTY
         ,AA.PUTIN_MONY                                                     PUTIN_MONY
         ,AA.TOUT_QTY                                                       TOUT_QTY
         ,AA.TOUT_MONY                                                      TOUT_MONY
         ,AA.PUTIN_NUM                                                      PUTIN_NUM
        ,CC.ASSET_CLS                                                      ASSET_CLS
         ,CC.MTR_CD                                                         MTR_CD
         ,CC.MTR_SUBCD                                                      MTR_SUBCD
         ,CC.MTR_NM_ENG2                                                    MTR_NM_ENG2
         ,CC.MTR_NM_KOR                                                     MTR_NM_KOR
         ,CC.SZ                                                             SZ
         ,CC.UNT                                                            UNT
         ,CC.ACCT_CD                                                        ACCT_CD
         ,CC.MAKER_NM                                                       MAKER_NM
   from
        ( select    CC.ASSET_CLS                                                      ASSET_CLS
                   ,CC.MTR_CD                                                         MTR_CD
                   ,CC.MTR_SUBCD                                                      MTR_SUBCD
                   ,CC.MTR_NM_ENG2                                                    MTR_NM_ENG2
                   ,CC.MTR_NM_KOR                                                     MTR_NM_KOR
                   ,CC.SZ                                                             SZ
                   ,CC.UNT                                                            UNT
                   ,CC.ACCT_CD                                                        ACCT_CD
                   ,DD.MAKER_CD||' '||DD.MAKER_NM                                     MAKER_NM
               from GEMTCDIT CC, GEMANCOT DD
          where CC.ACCT_CD   BETWEEN isnull(rtrim('' ), CC.ACCT_CD   )
                                 AND isnull(rtrim('' ), CC.ACCT_CD   )
            AND CC.ASSET_CLS = '1'
            AND CC.MTR_CD    BETWEEN isnull(rtrim('3000051' ), CC.MTR_CD )
                                 AND isnull(rtrim('3000051' ), CC.MTR_CD )
            AND DD.MAKER_CD =*CC.MAKER_CD
            AND exists (select 1
                          from GEMTINIT DD
                        where DD.ASSET_CLS = CC.ASSET_CLS
                          AND DD.MTR_CD    = CC.MTR_CD
                          AND DD.MTR_SUBCD = CC.MTR_SUBCD
                          AND DD.MGT_DEPT  = '22BB'
                          AND DD.INIT_YM BETWEEN isnull(rtrim('2004-09'  ), DD.INIT_YM )
                                             AND isnull(rtrim('2005-01'  ), DD.INIT_YM ))

            AND exists (select 1
                          from GEMTSTDT DD
                        where DD.ASSET_CLS = CC.ASSET_CLS
                          AND DD.MTR_CD    = CC.MTR_CD
                          AND DD.MTR_SUBCD = CC.MTR_SUBCD
                          AND DD.DTE BETWEEN isnull(rtrim('2004-09-01'  ), DD.DTE )
                                         AND isnull(rtrim('2005-01-31'  ), DD.DTE )))    CC
        ,( SELECT   'IN'                                                                CLS
                ,A.PUTIN_DTE                                                           PUTIN_DTE
                ,D.VENDOR_NM                                                           VENDOR_NM
                ,A.SUB_DOC_NO                                                          SUB_DOC_NO
                ,B.PRC                                                                 PRC
                ,B.QTY * (CASE WHEN A.PUTIN_CLS ='C' THEN -1 ELSE 1 END)             PUTIN_QTY
                ,B.PUTIN_MONY* (CASE WHEN A.PUTIN_CLS='C' THEN -1 ELSE 1 END)        PUTIN_MONY
                ,convert(numeric(12,2),0.0)                                            TOUT_QTY
                ,convert(numeric(16,2),0.0)                                            TOUT_MONY
                ,A.PUTIN_CLS||'-'||A.DEPT_CD||'-'||A.YR||'-'||convert(varchar,A.SEQ)   PUTIN_NUM
                ,B.ASSET_CLS                                                           ASSET_CLS
                ,B.MTR_CD                                                              MTR_CD
                ,B.MTR_SUBCD                                                           MTR_SUBCD
            FROM GEMDPICT A, GEMDPIDT B, GEVNDIFT D
           WHERE A.PUTIN_CLS            = B.PUTIN_CLS
             AND A.DEPT_CD              = B.DEPT_CD
             AND A.YR                   = B.YR
             AND A.SEQ                  = B.SEQ
             AND D.VENDOR_CD            = A.VENDOR_CD
             AND A.DEPT_CD              = '22BB'
             AND B.QTY                 <> 0
             AND B.MTR_CD     BETWEEN isnull(rtrim('3000051' ), B.MTR_CD )
                                  AND isnull(rtrim('3000051' ), B.MTR_CD )
             AND A.PUTIN_DTE  BETWEEN isnull(rtrim('2004-09-01'  ), A.PUTIN_DTE )
                                  AND isnull(rtrim('2005-01-31'  ), A.PUTIN_DTE )
       union all
        SELECT   'OUT'                                                               CLS
                 ,A.TOUT_DTE                                                           PUTIN_DTE
                 ,D.DEPT_NM                                                            VENDOR_NM
                 ,A.SUB_DOC_NO                                                         SUB_DOC_NO
                 ,0                                                                    PRC
                 ,convert(numeric(12,2),0.0)                                           PUTIN_QTY
                 ,convert(numeric(16,2),0.0)                                           PUTIN_MONY
                 ,B.QTY * (CASE WHEN A.TOUT_CLS='C' THEN -1 ELSE 1 END)                TOUT_QTY
                 ,round(B.QTY * C.AVE_PRC,0) * (CASE WHEN A.TOUT_CLS='C' THEN -1 ELSE 1 END)  TOUT_MONY
                  ,A.TOUT_CLS||'-'||A.DEPT_CD||'-'||A.YR||'-'||convert(varchar,A.SEQ)  PUTIN_NUM
                  ,B.ASSET_CLS                                                         ASSET_CLS
                  ,B.MTR_CD                                                            MTR_CD
                  ,B.MTR_SUBCD                                                         MTR_SUBCD
            FROM GEMDPOCT A
               , GEMDPODT B
               , CCDEPART D
               , GEMAVPRT C
           WHERE A.TOUT_CLS             = B.TOUT_CLS
             AND A.DEPT_CD              = B.DEPT_CD
             AND A.YR                   = B.YR
             AND A.SEQ                  = B.SEQ
             AND D.DEPT_CD              = A.RECE_DEPT_CD
             AND A.DEPT_CD              = '22BB'
             AND C.ASSET_CLS            = B.ASSET_CLS
             AND C.MTR_CD               = B.MTR_CD
             AND C.MTR_SUBCD            = B.MTR_SUBCD
             AND C.OCC_DTE              = A.TOUT_DTE
             AND B.QTY                 <> 0
             AND B.MTR_CD    BETWEEN isnull(rtrim('3000051' ), B.MTR_CD )
                                 AND isnull(rtrim('3000051' ), B.MTR_CD )
             AND A.TOUT_DTE  BETWEEN isnull(rtrim('2004-09-01'  ), A.TOUT_DTE )
                                 AND isnull(rtrim('2005-01-31'  ), A.TOUT_DTE )       ) AA
    WHERE AA.ASSET_CLS =* CC.ASSET_CLS
      AND AA.MTR_CD    =* CC.MTR_CD
      AND AA.MTR_SUBCD =* CC.MTR_SUBCD
    ORDER BY CC.ASSET_CLS, CC.MTR_CD, CC.MTR_SUBCD, AA.PUTIN_DTE, AA.PUTIN_NUM
