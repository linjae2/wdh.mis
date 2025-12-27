 insert into GEBRDEST( BUY_CLS,
                       DEPT_CD,
                       YR,
                       SEQ,
                       LINE_NO,
                       ASSET_CLS,
                       MTR_CD,
                       MTR_SUBCD,
                       CASE_UNT,
                       CONV_QTY,
                       REQ_DTE,
                       ACCT_CD,
                       CURR_STCK_QTY,
                       AUTH_QTY,
                       MAYB_PRC,
                       MONY,
                       MGT_CLS,
                       REQ_QTY 
                  )
select 'K',
       '14AA',
       '2005',
       ::SEQ,
       B.LINE_NO,
       A.ASSET_CLS,
       B.MTR_CD,
       A.MTR_SUBCD,
       A.CASE_UNT,
       A.CONV_QTY,
       ::REQ_DTE,
       B.ACCT_CD,
(select B_M_STCK_QTY
                 from GEMTSTDT  BB
                where BB.ASSET_CLS = A.ASSET_CLS
                  and BB.MTR_CD    = A.MTR_CD
                  and BB.MTR_SUBCD = A.MTR_SUBCD
               group by BB.ASSET_CLS, BB.MTR_CD, BB.MTR_SUBCD
               having BB.DTE = max(BB.DTE)),

       B.AUTH_QTY,
       B.MAYB_PRC,
       B.MONY,
       A.MGT_CLS,
       B.AUTH_QTY

  from GEMTCDIT A
      ,GEBRDEST_14AA B
where A.ASSET_CLS = '1'
  and A.MTR_CD    = B.MTR_CD











 insert into GEBRCMST(                         
                    BUY_CLS      ,             
                    DEPT_CD      ,             
                    YR           ,             
                    SEQ          ,             
                    DTE          ,             
                    TOT_MONY     ,             
                    MTR_CNT      ,             
                    BUY_REQ_RSN  ,             
                    REG_CD       ,             
                    BUY_REQ_CLS  ,             
                    ID           ,             
                    USER_DATE    ,             
                    HOSPI        ,             
                    BUD_SEQNO                 
                    )                          
select BUY_CLS,
       DEPT_CD,
       YR,
       SEQ,
       ::REQ_DTE,
       sum(MONY),
       count(1),
       '2005단가계약요구',
       '1', --정규REG_CD
       '2', --단가
       'GE001',
       '2004-02-14',
       '1',
       0
 from GEBRDEST
 where BUY_CLS = 'K'
 and DEPT_CD = '14AA'
 and YR = '2005'
 and SEQ =  ::SEQ      
 group by BUY_CLS,
       DEPT_CD,
       YR,
       SEQ       