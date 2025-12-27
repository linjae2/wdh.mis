 select ISNULL(sum(a.ALLO_MONY),0)    ALLO_MONY,
ISNULL(sum(b.ESTI_MONY),0)    ESTI_MONY,
ISNULL(sum(c.BASE_BUD ),0)    BASE_BUD ,
ISNULL(sum(d.ESTI_MONY),0)    Q_ESTI_MONY                                                   
from (select FIS_YR  ,
     COST_UNT,
     BUD_CD  ,
     ACCT_CD ,
     sum(ISNULL(BASE_BUD,0) + ISNULL(ADD_BUD,0) + ISNULL(TRANS_BUD,0))    ALLO_MONY               
    from GCBGEXTT -- 실행예산
    where FIS_YR = '2005'                                                                        
    and COST_UNT like (CASE '513111%' WHEN '12350%' THEN '21CA' ELSE '22BA%' END)                                                   
    and BUD_CD   like '%'                                                               
    and ACCT_CD  like '513111%'                                                             
    group by FIS_YR, COST_UNT, BUD_CD, ACCT_CD )a,
    (select FIS_YR  ,
     COST_UNT,
     BUD_CD  ,
     ACCT_CD ,
     sum(ESTI_MONY)  ESTI_MONY                                                                    
    from GCBGAGRT -- 추산
    where FIS_YR = '2005'                                                                        
    and COST_UNT like (CASE '513111%' WHEN '12350%' THEN '21CA' ELSE '22BA%' END)                                                         
    and BUD_CD   like '%'                                                               
    and ACCT_CD  like '513111%'                                                               
    and AGRE_STEP  = '3'                                                                          
    group by FIS_YR, COST_UNT, BUD_CD, ACCT_CD )b,
    (select FIS_YR  ,
     COST_UNT,
     BUD_CD  ,
     ACCT_CD ,
     sum(ISNULL(BASE_BUD,0) + ISNULL(ADD_BUD,0) + ISNULL(TRANS_BUD,0)) BASE_BUD                   
    from GCBGEXTT  -- 실                                                                                  
    where FIS_YR = '2005'                                                                        
    and COST_UNT like (CASE '513111%' WHEN '12350%' THEN '21CA' ELSE '22BA%' END)                                                         
    and BUD_CD   like '%'                                                               
    and ACCT_CD  like '513111%'                                                               
    and FIS_MONTH between '01' AND '03'                                         
    group by FIS_YR, COST_UNT, BUD_CD, ACCT_CD )c,
    (select FIS_YR  ,
     COST_UNT,
     BUD_CD  ,
     ACCT_CD ,
     sum(ESTI_MONY)  ESTI_MONY                                                                    
    from GCBGAGRT                                                                                    
    where FIS_YR = '2005'                                                                        
    and COST_UNT like (CASE '513111%' WHEN '12350%' THEN '21CA' ELSE '22BA%' END)                                                         
    and BUD_CD   like '%'                                                               
    and ACCT_CD  like '513111%'                                                               
    and BUD_DTE  BETWEEN '20050101' AND '20050331'                                            
    and AGRE_STEP  = '3'                                                                          
    group by FIS_YR,COST_UNT,BUD_CD,ACCT_CD    )d    
where a.FIS_YR    *= b.FIS_YR                                                                       
and a.COST_UNT  *= b.COST_UNT                                                                     
and a.BUD_CD    *= b.BUD_CD                                                                       
and a.ACCT_CD   *= b.ACCT_CD                                                                      
and a.FIS_YR    *= c.FIS_YR                                                                       
and a.COST_UNT  *= c.COST_UNT                                                                     
and a.BUD_CD    *= c.BUD_CD                                                                       
and a.ACCT_CD   *= c.ACCT_CD                                                                      
and a.FIS_YR    *= d.FIS_YR                                                                       
and a.COST_UNT  *= d.COST_UNT                                                                     
and a.BUD_CD    *= d.BUD_CD                                                                       
and a.ACCT_CD   *= d.ACCT_CD                                                                               
