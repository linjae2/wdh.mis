SELECT BB.CONT_SEND_CD||'-'||BB.DEPT_CD||replicate(' ',5-LEN(BB.DEPT_CD))||'-'||BB.YR||'-'||convert(varchar,BB.SEQ )          CONT_NO
      ,BB.CONT_SEND_CD                                                                 CONT_SEND_CD
      ,BB.DEPT_CD                                                                      DEPT_CD
      ,BB.YR                                                                           YR
      ,BB.SEQ                                                                          SEQ
      ,BB.ASSET_CLS                                                                    ASSET_CLS
      ,BB.MTR_CD                                                                       MTR_CD
      ,BB.MTR_SUBCD                                                                    MTR_SUBCD
      ,BB.MTR_NM_KOR                                                                   MTR_NM_KOR
      ,BB.VENDOR_CD                                                                    VENDOR_CD
      ,BB.VENDOR_NM                                                                    VENDOR_NM
      ,BB.CONT_DTE                                                                     CONT_DTE
      ,BB.CONT_EDTE                                                                    CONT_EDTE
       , ( case when (BB.CONT_QTY - isnull(AA.PUTIN_QTY,0)) > 0 then '미입고'
                else ( case when AA.PUTIN_DTE is null then '미입고'
                           else AA.PUTIN_DTE
                       end)
            end)                                                          PUTIN_DTE
       ,( case when (BB.CONT_QTY - isnull(AA.PUTIN_QTY,0)) > 0 then '미입고'
                else ( case when AA.PUTIN_DTE is null then '미입고'
                           else AA.PUTIN_NO
                       end)
            end)                                                          PUTIN_NO
       ,datediff(day,  convert(datetime,BB.CONT_EDTE),isnull(convert(datetime,AA.PUTIN_DTE),getDate()))  DELAY_DATE
       ,BB.CONT_QTY                                                                      CONT_QTY
       ,isnull(AA.PUTIN_QTY, 0)                                                          PUTIN_QTY
       ,isnull(AA.PUTIN_MONY,0)                                                          PUTIN_MONY
   FROM
       ( /* 물품별 입고내역 */
         SELECT   substring(A.SUB_DOC_NO, 1,1)                          CONT_SEND_CD
                  ,str_replace(substring(A.SUB_DOC_NO, 2,5), '-',null)              DEPT_CD
                  ,substring(A.SUB_DOC_NO, 7,4)                          YR
                  ,substring(A.SUB_DOC_NO, 11,5)                         SEQ
                  ,A.PUTIN_DTE                                        PUTIN_DTE
                  ,A.PUTIN_CLS||'-'||A.DEPT_CD||replicate(' ',5-LEN(A.DEPT_CD))||'-'||A.YR||'-'||convert(varchar,A.SEQ)   PUTIN_NO
                  ,B.LINE_NO                                          LINE_NO
                  ,B.ASSET_CLS                                        ASSET_CLS
                  ,B.MTR_CD                                           MTR_CD
                  ,B.MTR_SUBCD                                        MTR_SUBCD
                  ,B.QTY                                              PUTIN_QTY
                  ,B.PUTIN_MONY                                       PUTIN_MONY
            FROM  GEMDPICT  A,  GEMDPIDT B
           WHERE  A.PUTIN_CLS  = 'A'
             AND  A.DEPT_CD    = ::inDEPT_CD
             AND  A.VENDOR_CD  like isnull(rtrim(::inVENDOR_CD) ,'%')
             AND  A.PUTIN_DTE  >= ::FROM_DATE   /*2001-11-08이창남 추가 */
             AND  A.SUB_DOC_NO > ' '
             AND  A.BACK_RSN   IS NULL
             AND  B.PUTIN_CLS  = A.PUTIN_CLS
             AND  B.DEPT_CD    = A.DEPT_CD
             AND  B.YR         = A.YR
             AND  B.SEQ        = A.SEQ  ) AA ,
         ( /* 물품별 납품지시내역*/
           SELECT /*+ index (A GECDCMNT_SI02) */
                  A.CONT_SEND_CD                               CONT_SEND_CD
                 ,A.DEPT_CD                                    DEPT_CD
                 ,A.YR                                         YR
                 ,A.SEQ                                        SEQ
                 ,A.CONT_DTE                                   CONT_DTE
                 ,A.CONT_EDTE                                  CONT_EDTE
                 ,A.VENDOR_CD                                  VENDOR_CD
                 ,C.VENDOR_NM                                  VENDOR_NM
                 ,B.ASSET_CLS                                  ASSET_CLS
                 ,B.MTR_CD                                     MTR_CD
                 ,B.MTR_SUBCD                                  MTR_SUBCD
                 ,D.MTR_NM_KOR ||'('||D.SZ||')'                MTR_NM_KOR
                 ,B.CONT_POINT_QTY                             CONT_QTY
                 ,B.MONY                                       CONT_MONY
            FROM  GECDCMNT A, GECDDETT B, GEVNDIFT C, GEMTCDIT D
           WHERE A.CONT_SEND_CD = 'R'
             AND A.DEPT_CD      = ::inDEPT_CD
             AND A.VENDOR_CD  like isnull(rtrim(::inVENDOR_CD ),'%')
             AND A.CONT_DTE     BETWEEN  ::FROM_DATE  AND ::TO_DATE
             AND B.CONT_SEND_CD = A.CONT_SEND_CD
             AND B.DEPT_CD      = A.DEPT_CD
             AND B.YR           = A.YR
             AND B.SEQ          = A.SEQ
             AND C.VENDOR_CD    = A.VENDOR_CD
             AND D.ASSET_CLS    = B.ASSET_CLS
             and D.MTR_CD       = B.MTR_CD
             and D.MTR_SUBCD    = B.MTR_SUBCD ) BB
WHERE AA.CONT_SEND_CD =* BB.CONT_SEND_CD
  AND AA.DEPT_CD      =* BB.DEPT_CD
  AND AA.YR           =* BB.YR
  AND convert(int,AA.SEQ )=* BB.SEQ
  AND AA.ASSET_CLS    =* BB.ASSET_CLS
  AND AA.MTR_CD       =* BB.MTR_CD
  AND AA.MTR_SUBCD    =* BB.MTR_SUBCD
ORDER BY  CONT_SEND_CD
         ,DEPT_CD
         ,YR
         ,SEQ
         ,VENDOR_CD
         ,VENDOR_NM
         ,CONT_DTE
         ,CONT_EDTE
         ,PUTIN_DTE
