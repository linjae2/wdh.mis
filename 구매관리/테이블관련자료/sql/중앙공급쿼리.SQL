select
       C.ACCT_CD
      ,E.ACCT_NM
      ,A.PUTIN_CLS||'-'||A.DEPT_CD||'-'||A.YR||'-'||CONVERT(VARCHAR,A.SEQ)   PUTIN_NO
      ,B.ASSET_CLS||'-'||B.MTR_CD||'-'||B.MTR_SUBCD  MTR_CD
      ,C.MTR_NM_KOR
      ,C.SZ
      ,C.UNT
      ,A.PUTIN_DTE
      ,B.PRC
      ,B.QTY
      ,B.PUTIN_MONY
      ,A.VENDOR_CD
      ,D.VENDOR_NM
      ,(SELECT distinct AA.CONT_DTE
          FROM GEUNCNDT BB, GEUNCNCT AA
         WHERE AA.CONT_EDTE >= '2004-09-01'
           AND BB.PRC_CONT_CLS = AA.PRC_CONT_CLS
           AND BB.DEPT_CD      = AA.DEPT_CD
           AND BB.YR           = AA.YR
           AND BB.SEQ          = AA.SEQ
           AND BB.ASSET_CLS  =  B.ASSET_CLS
           AND BB.MTR_CD     =  B.MTR_CD
           AND BB.MTR_SUBCD  =  B.MTR_SUBCD
           AND A.PUTIN_DTE  between AA.CONT_SDTE
                               and AA.CONT_EDTE
        )  CONT_DTE
       ,(SELECT distinct BB.PRC
          FROM GEUNCNDT BB, GEUNCNCT AA
         WHERE AA.CONT_EDTE >= '2004-09-01'
           AND BB.PRC_CONT_CLS = AA.PRC_CONT_CLS
           AND BB.DEPT_CD      = AA.DEPT_CD
           AND BB.YR           = AA.YR
           AND BB.SEQ          = AA.SEQ
           AND BB.ASSET_CLS  =  B.ASSET_CLS
           AND BB.MTR_CD     =  B.MTR_CD
           AND BB.MTR_SUBCD  =  B.MTR_SUBCD
           AND A.PUTIN_DTE  between AA.CONT_SDTE
                               and AA.CONT_EDTE
        )  CONT_PRC

  from GEMDPICT A
      ,GEMDPIDT B
      ,GEMTCDIT C
      ,GEVNDIFT D
      ,GCCACCTT E
 where A.PUTIN_DTE between '2004-09-01'
                       and '2005-12-31'
   AND A.DEPT_CD   = '21DA'
   and A.PUTIN_CLS = 'A'
   and B.PUTIN_CLS = A.PUTIN_CLS
   and B.DEPT_CD   = A.DEPT_CD
   and B.YR        = A.YR
   and B.SEQ       = A.SEQ
   and D.VENDOR_CD = A.VENDOR_CD
   and C.ASSET_CLS = B.ASSET_CLS
   AND C.MTR_CD    = B.MTR_CD
   AND C.MTR_SUBCD = B.MTR_SUBCD
   AND E.ACCT_CD   = C.ACCT_CD
