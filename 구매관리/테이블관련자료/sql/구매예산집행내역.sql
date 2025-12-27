select ACCT_CD
     , sum(isnull(Q_BASE     ,0))   Q_BASE
     , sum(isnull(Q_ESTI_MONY,0))   Q_ESTI_MONY
     , sum(isnull(Q_USED_MONY,0))   Q_USED_MONY
     , sum(isnull(Q_BASE     ,0))-sum(isnull(Q_ESTI_MONY,0)) QR_ESTI_MONY
     , sum(isnull(Q_BASE     ,0))-sum(isnull(Q_USED_MONY,0)) QR_USED_MONY
     , sum(isnull(YR_BASE    ,0))   YR_BASE
     , sum(isnull(ESTI_MONY  ,0))   ESTI_MONY
     , sum(isnull(USED_MONY  ,0))   USED_MONY
     , sum(isnull(YR_BASE    ,0))-sum(isnull(ESTI_MONY  ,0)) R_ESTI_MONY
     , sum(isnull(YR_BASE    ,0))-sum(isnull(USED_MONY  ,0)) R_USED_MONY
from (
SELECT ACCT_CD
      , ISNULL(BASE_BUD,0)+ISNULL(ADD_BUD,0)+ ISNULL(TRANS_BUD,0)     YR_BASE
      , (case when (FIS_MONTH between '01' and '03') then ISNULL(BASE_BUD,0)+ISNULL(ADD_BUD,0)+ ISNULL(TRANS_BUD,0)
              else 0
         end) Q_BASE
      , 0 Q_ESTI_MONY
      , 0 ESTI_MONY
      , 0 Q_USED_MONY
      , 0 USED_MONY
 FROM GCBGEXTT
WHERE FIS_YR     =   '2005'
  AND COST_UNT  LIKE '22BB'
  AND ACCT_CD   LIKE '%'
  AND BUD_CD    LIKE '3'
union all
select A.ACCT_CD     ACCT_CD
      , 0  YR_BASE
      , 0  Q_BASE
      ,(case when (B.DTE between '2005-02-01' and '2005-02-28') then A.MONY
              else 0
         end     )   Q_ESTI_MONY
      ,A.MONY        ESTI_MONY
      ,0             Q_USED_MONY
      ,0             USED_MONY
  from GEBRDEST A, GEBRCMST B, GCCACCTT C
 where B.DTE     between '2005-01-01' and '2005-02-28'
   and B.DEPT_CD = '22BB'
   and A.BUY_CLS = B.BUY_CLS
   and A.DEPT_CD = B.DEPT_CD
   and A.YR      = B.YR
   and A.SEQ     = B.SEQ
   and C.ACCT_CD = A.ACCT_CD
   and C.BUD_CD  = '3'
   and BUY_REQ_CLS = '1'
   and B.EZ_DEL_DATE is null
 UNION ALL
select A.ACCT_CD     ACCT_CD
      , 0  YR_BASE
      , 0  Q_BASE
      ,(case when (B.CONT_DTE between '2005-02-01' and '2005-02-28') then A.MONY
              else 0
         end     )   Q_ESTI_MONY
      ,A.MONY        ESTI_MONY
      ,0             Q_USED_MONY
      ,0             USED_MONY
  from GECDDETT A, GECDCMNT B, GCCACCTT C
 where B.CONT_DTE between '2005-01-01' and '2005-02-28'
   and B.DEPT_CD = '22BB'
   and A.CONT_SEND_CD    = B.CONT_SEND_CD
   and A.DEPT_CD = B.DEPT_CD
   and A.YR      = B.YR
   and A.SEQ     = B.SEQ
   and A.CONT_SEND_CD  = 'R'
   and C.ACCT_CD = A.ACCT_CD
   and C.BUD_CD  = '3'
   UNION ALL
select C.ACCT_CD     ACCT_CD
      ,0             YR_BASE
      ,0             Q_BASE
      ,0             Q_ESTI_MONY
      ,0             ESTI_MONY
      ,(case when (B.PUTIN_DTE between '2005-02-01' and '2005-02-28') then A.PUTIN_MONY
              else 0
         end     )   Q_USED_MONY
      ,A.PUTIN_MONY  USED_MONY
  from GEMDPIDT A, GEMDPICT B, GEMTCDIT C, GCCACCTT D
 where B.PUTIN_DTE between '2005-01-01' and '2005-02-28'
   and B.DEPT_CD = '22BB'
   and A.PUTIN_CLS    = B.PUTIN_CLS
   and A.DEPT_CD = B.DEPT_CD
   and A.YR      = B.YR
   and A.SEQ     = B.SEQ
   and A.PUTIN_CLS  = 'A'
   and C.ASSET_CLS = A.ASSET_CLS
   and C.MTR_CD    = A.MTR_CD
   and C.MTR_SUBCD = A.MTR_SUBCD
   and D.ACCT_CD   = C.ACCT_CD
   and D.BUD_CD  = '3'
    )  KK
GROUP BY  KK.ACCT_CD




