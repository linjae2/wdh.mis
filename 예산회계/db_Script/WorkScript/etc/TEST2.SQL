SELECT A.BUD_DTE              BUD_DTE,                                     	    		   
 	      A.BUD_SEQ              BUD_SEQ   ,                                               
 	      B.FIS_YR	             FIS_YR	  ,	                                               
 	      B.HOSPI	               HOSPI	  ,	                                               
         B.COST_UNT	           COST_UNT  ,	                                             
         B.BUD_CD	             BUD_CD	  ,                                                
         B.ACCT_CD	             ACCT_CD	  ,	 		                                         
         A.BUD_SEQNO	           BUD_SEQNO ,	 		                                         
         A.FIS_MONTH	           FIS_MONTH ,	                                             
         A.REGDTE	             REGDTE	  ,	 		                                           
         A.BUD_REQ_NO	         BUD_REQ_NO,	 		                                         
         A.ROWNO                ROWNO     ,                                               
         A.AGRE_STEP	           AGRE_STEP ,                                               
         A.AGRENO               AGRENO	  ,                                                
         A.VENDOR	             VENDOR    ,                                               
         ISNULL(SUM(A.ESTI_MONY),0)	ESTI_MONY,	 		                                     
         ISNULL(SUM(A.USED_MONY),0)	USED_MONY, 		                                       
         CASE COUNT(B.ACCT_CD) WHEN 1 THEN MAX(A.TITLE)                                   
                                      ELSE MAX(A.TITLE) + '외' + CONVERT(VARCHAR(40),   
                                           COUNT(B.ACCT_CD) -1) + '건' END TITLE,       
         A.BUD_DTE                   OLD_BUD_DTE  ,                                       
         B.COST_UNT	                OLD_COST_UNT ,	                                     
         B.BUD_CD	                  OLD_BUD_CD   ,                                       
         B.ACCT_CD	                  OLD_ACCT_CD  ,	 	                                   
         ISNULL(SUM(A.ESTI_MONY),0)  OLD_EST1     ,                                       
         ISNULL(SUM(A.USED_MONY),0)  OLD_USED                                             
 	  FROM GCBGAGRT A, (SELECT DISTINCT HOSPI, FIS_YR, BUD_CD, COST_UNT, ACCT_CD           
                         FROM GCBGEXTT WHERE FIS_YR = SUBSTRING('20050101',1,4)    
                                         AND BUD_CD LIKE rtrim('2')+'%' ) B
    WHERE A.FIS_YR   =* B.FIS_YR                                                          
      AND A.COST_UNT =* B.COST_UNT                                                        
      AND A.ACCT_CD  =* B.ACCT_CD                                                         
      AND A.BUD_CD   =* B.BUD_CD                                                          
      AND A.HOSPI    =* B.HOSPI                                                           
      AND A.BUD_DTE BETWEEN '20050101' AND '20051231'               
 	   AND A.COST_UNT   LIKE rtrim('') + '%'                         
 	   AND A.BUD_CD     LIKE rtrim('2') + '%'                           
      AND ( B.ACCT_CD  IN ( SELECT A.ACCT_CD                                              
                              FROM GCCACCTT A,                                            
                                 ( SELECT ACCT0, ACCT1, ACCT2, ACCT3, ACCT4, ACCT5 from GCCACCTT_CON WHERE ACCT_CD = '') V  
                                    WHERE A.ACCT_CD IN (V.ACCT0, V.ACCT1, V.ACCT2, V.ACCT3, V.ACCT4, V.ACCT5)  
                                      AND A.IN_ACCT_YN = 'Y' )
             OR                                                                           
       B.ACCT_CD   IN (                                                                 
                      SELECT A.ACCT_CD                                                  
                        FROM GCCACCTT_CON A, GCCACCTT B                                 
                       WHERE A.ACCT_CD Like '%'                                       
                         AND A.ACCT_CD = B.ACCT_CD                                      
                         AND B.IN_ACCT_YN = 'Y')                                      
 )                                                                                      
 	 AND A.AGRE_STEP BETWEEN '3'  AND '3'      
    AND ISNULL(A.BUD_REQ_NO,'%') LIKE rtrim('') + '%'          
  GROUP BY A.BUD_DTE, A.BUD_SEQ, B.FIS_YR, B.HOSPI, B.COST_UNT,                           
           B.BUD_CD , B.ACCT_CD, A.BUD_SEQNO, A.FIS_MONTH,                                
           A.REGDTE , A.BUD_REQ_NO, A.ROWNO    ,                                          
           A.AGRE_STEP , A.AGRENO , A.VENDOR                                              
 UNION                                                                                    
  SELECT A.BUD_DTE              BUD_DTE,	    		                                         
 	      A.BUD_SEQ              BUD_SEQ   ,                                               
 	      A.FIS_YR	             FIS_YR	  ,	                                               
 	      A.HOSPI	               HOSPI	  ,	                                               
         A.COST_UNT	           COST_UNT  ,	                                             
         A.BUD_CD	             BUD_CD	  ,                                                
         A.ACCT_CD	             ACCT_CD	  ,	 		                                         
         A.BUD_SEQNO	           BUD_SEQNO ,	 		                                         
         A.FIS_MONTH	           FIS_MONTH ,	                                             
         A.REGDTE	             REGDTE	  ,	 		                                           
         A.BUD_REQ_NO	         BUD_REQ_NO,	 		                                         
         A.ROWNO                ROWNO     ,                                               
         A.AGRE_STEP	           AGRE_STEP ,                                               
         A.AGRENO               AGRENO	  ,                                                
         A.VENDOR	             VENDOR    ,                                               
         ISNULL(SUM(A.ESTI_MONY),0)	ESTI_MONY,	 		                                     
         ISNULL(SUM(A.USED_MONY),0)	USED_MONY, 		                                       
         CASE COUNT(A.ACCT_CD) WHEN 1 THEN MAX(A.TITLE)                                   
                                      ELSE MAX(A.TITLE) + '외' + CONVERT(VARCHAR(40),   
                                           COUNT(A.ACCT_CD) -1) + '건' END TITLE,       
         A.BUD_DTE                   OLD_BUD_DTE  ,                                       
         A.COST_UNT	                OLD_COST_UNT ,	                                     
         A.BUD_CD	                  OLD_BUD_CD   ,                                       
         A.ACCT_CD	                  OLD_ACCT_CD  ,	 	                                   
         ISNULL(SUM(A.ESTI_MONY),0)  OLD_EST1     ,                                       
         ISNULL(SUM(A.USED_MONY),0)  OLD_USED                                             
 	  FROM GCBGAGRT A, (SELECT DISTINCT HOSPI, FIS_YR, BUD_CD, COST_UNT, ACCT_CD           
                         FROM GCBGEXTT WHERE FIS_YR = SUBSTRING('20050101',1,4)    
                                         AND BUD_CD LIKE rtrim('2')+'%' ) B
    WHERE A.FIS_YR   *= B.FIS_YR                                                          
      AND A.COST_UNT *= B.COST_UNT                                                        
      AND A.ACCT_CD  *= B.ACCT_CD                                                         
      AND A.BUD_CD   *= B.BUD_CD                                                          
      AND A.HOSPI    *= B.HOSPI                                                           
      AND A.BUD_DTE BETWEEN '20050101' AND '20051231'               
 	   AND A.COST_UNT   LIKE rtrim('') + '%'                         
 	   AND A.BUD_CD     LIKE rtrim('2') + '%'                           
      AND ( A.ACCT_CD  IN ( SELECT A.ACCT_CD                                              
                              FROM GCCACCTT A,                                            
                                 ( SELECT ACCT0, ACCT1, ACCT2, ACCT3, ACCT4, ACCT5 from GCCACCTT_CON WHERE ACCT_CD = '') V  
                                    WHERE A.ACCT_CD IN (V.ACCT0, V.ACCT1, V.ACCT2, V.ACCT3, V.ACCT4, V.ACCT5)  
                                      AND A.IN_ACCT_YN = 'Y' )
             OR                                                                           
       A.ACCT_CD   IN (                                                                 
                      SELECT A.ACCT_CD                                                  
                        FROM GCCACCTT_CON A, GCCACCTT B                                 
                       WHERE A.ACCT_CD Like '%'                                       
                         AND A.ACCT_CD = B.ACCT_CD                                      
                         AND B.IN_ACCT_YN = 'Y')                                      
 )                                                                                      
 	 AND A.AGRE_STEP BETWEEN '3'  AND '3'      
    AND ISNULL(A.BUD_REQ_NO,'%') LIKE rtrim('') + '%'          
  GROUP BY A.BUD_DTE, A.BUD_SEQ, A.FIS_YR, A.HOSPI, A.COST_UNT,                           
           A.BUD_CD , A.ACCT_CD, A.BUD_SEQNO, A.FIS_MONTH,                                
           A.REGDTE , A.BUD_REQ_NO, A.ROWNO    ,                                          
           A.AGRE_STEP , A.AGRENO , A.VENDOR                                              
  ORDER BY BUD_CD, ACCT_CD, COST_UNT, BUD_DTE                                             
