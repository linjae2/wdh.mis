insert into  GEBFCSTT
(ASSET_CLS      
,MTR_CD         
,MTR_SUBCD      
,CONT_DTE       
,CASE_UNT       
,CONV_QTY       
,VENDOR_CD      
,MAKER_CD       
,CONT_PRC       
,MGT_CLS        
,BUY_REQ_CLS    
,SDTE           
,EDTE           )
select distinct
A.ASSET_CLS,
A.MTR_CD,
A.MTR_SUBCD,
B.CONT_DTE,
A.CASE_UNT,
A.CONV_QTY,
B.VENDOR_CD,
A.MAKER_CD,
A.PRC,
A.CNSLT_GRP_CD,
'1',
B.CONT_SDTE,
B.CONT_EDTE
  from GECDDETT A, GECDCMNT B
 where B.CONT_SEND_CD = 'N'
 --and B.CONT_DTE like '2005%'
and A.CONT_SEND_CD = B.CONT_SEND_CD
AND A.DEPT_CD = B.DEPT_CD
AND A.YR = B.YR
AND A.SEQ = B.SEQ
and not exists (select 'Y'
                      from GEBFCSTT
                     where ASSET_CLS   = A.ASSET_CLS
                       and MTR_CD      = A.MTR_CD
                       and MTR_SUBCD   = A.MTR_SUBCD
                       and CONT_DTE    = B.CONT_DTE  )
                       
                       


insert into  GEBFCSTT
(ASSET_CLS      
,MTR_CD         
,MTR_SUBCD      
,CONT_DTE       
,CASE_UNT       
,CONV_QTY       
,VENDOR_CD      
,MAKER_CD       
,CONT_PRC       
,MGT_CLS        
,BUY_REQ_CLS    
,SDTE           
,EDTE           )                       
select distinct
A.ASSET_CLS,
A.MTR_CD,
A.MTR_SUBCD,
B.CONT_DTE,
A.CASE_UNT,
A.CONV_QTY,
B.VENDOR_CD,
A.MAKER_CD,
A.PRC,
A.CNSLT_GRP_CD,
'2',
B.CONT_SDTE,
B.CONT_EDTE
  from GEUNCNDT A, GEUNCNCT B
 where B.PRC_CONT_CLS = 'N'
 --and B.CONT_DTE like '2005%'
and A.PRC_CONT_CLS = B.PRC_CONT_CLS
AND A.DEPT_CD = B.DEPT_CD
AND A.YR = B.YR
AND A.SEQ = B.SEQ
and not exists (select 'Y'
                      from GEBFCSTT
                     where ASSET_CLS   = A.ASSET_CLS
                       and MTR_CD      = A.MTR_CD
                       and MTR_SUBCD   = A.MTR_SUBCD
                       and CONT_DTE    = B.CONT_DTE  )                       