 select  distinct
        substring(A.BUY_NO,1,1)||'-'||rtrim(Str_replace(substring(A.BUY_NO,2,5),'-',''))
                 ||'-'||substring(A.BUY_NO,7,4)||'-'||substring(A.BUY_NO,11,5)            BUY_NO

      ,  A.BUY_CLS||'-'||A.DEPT_CD||'-'||A.YR||'-'||convert(varchar,A.SEQ)                BUY_REQ_NO
      ,  A.BUY_REQ_RSN                                                                    A_BUY_REQ_RSN
      ,  A.DTE                                                                            A_DTE
      ,  B.MONY                                                                           TOT_MONY
      ,  C.MONY                                                                           CONT_TOT_MONY
      ,  A.MTR_CNT                                                                        A_MTR_CNT
      ,  A.ACPTNO                                                                         A_ACPTNO
      ,  B.ASSET_CLS                                                                      B_ASSET_CLS
      ,  B.CNSLT_NO                                                                       B_CNSLT_NO
      ,  B.BID_NO                                                                         B_BID_NO
      ,  C.CONT_SEND_CD||'-'||C.DEPT_CD||'-'||C.YR||'-'||convert(varchar,C.SEQ)           CONT_NO
      ,  A.BUD_AGRE_NO                                                                    A_BUD_AGRE_NO
       , A.BUY_CLS||'-'||A.DEPT_CD||'-'||A.YR||'-'|| replicate('0',3-LEN(convert(varchar,A.SEQ))) || convert(varchar,A.SEQ) SUNBUN
    from GEBRCMST A,
         GEBRDEST B,
         GECDDETT C
   where B.BUY_CLS    = A.BUY_CLS
     and B.DEPT_CD    = A.DEPT_CD
     and B.YR         = A.YR
     and B.SEQ        = A.SEQ
     and ( rtrim(Str_replace(substring(A.BUY_NO,2,5),'-','')) = isnull(rtrim( '24AO' ),A.DEPT_CD)
          or  A.DEPT_CD  = isnull(rtrim( '24AO'),A.DEPT_CD))
     and C.ACPTNO     =* A.ACPTNO
     and C.ASSET_CLS  =* B.ASSET_CLS
     and C.MTR_CD     =* B.MTR_CD
     and C.MTR_SUBCD  =* B.MTR_SUBCD
     and A.DTE between '2004-01-01' and  '2005-10-31'
union
 select  distinct
          A.BUY_CLS||'-'||A.DEPT_CD||'-'||A.YR||'-'||convert(varchar,A.SEQ)                BUY_NO
      ,  substring(A.SUM_BUY_NO,1,1)||'-'||rtrim(Str_replace(substring(A.SUM_BUY_NO,2,5),'-',''))
                 ||'-'||substring(A.SUM_BUY_NO,7,4)||'-'||substring(A.SUM_BUY_NO,11,5)            BUY_REQ_NO

      ,  A.BUY_REQ_RSN                                                                    A_BUY_REQ_RSN
      ,  A.DTE                                                                            A_DTE
      ,  B.BUY_REQ_MONY                                                                          TOT_MONY
      , 0
      ,  A.MTR_CNT                                                                        A_MTR_CNT
      ,  ''                                                                         A_ACPTNO
      ,  B.ASSET_CLS                                                                      B_ASSET_CLS
      ,  ''                                                                       B_CNSLT_NO
      ,  ''                                                                         B_BID_NO
      ,''
      ,  A.BUD_AGRE_NO                                                                    A_BUD_AGRE_NO
       , A.BUY_CLS||'-'||A.DEPT_CD||'-'||A.YR||'-'|| replicate('0',3-LEN(convert(varchar,A.SEQ))) || convert(varchar,A.SEQ) SUNBUN
    from GEBRCMOT A,
         GEBRDEOT B
   where B.BUY_CLS    = A.BUY_CLS
     and B.DEPT_CD    = A.DEPT_CD
     and B.YR         = A.YR
     and B.SEQ        = A.SEQ
     and A.DEPT_CD    = isnull(rtrim( '24AO'),A.DEPT_CD)
     and A.SUM_BUY_NO  is null
     and A.DTE between '2004-01-01' and  '2005-10-31'

 order by SUNBUN


