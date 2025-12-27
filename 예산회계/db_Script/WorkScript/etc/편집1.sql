          SELECT A.SHEET_NO              SHEET_NO,                                                              	           
                B.VENDOR_NM             VENDOR_NM,                                                                                
                A.FIS_DTE               FIS_DTE,                                                                                  
                (CASE A.DET_REQ_NO WHEN '0' THEN null ELSE A.DET_REQ_NO END) DET_REQ_NO,                                        
                A.TITLE                 TITLE,                                                                                    
                A.ORDER_DTE             ORDER_DTE,                                                                                
                (CASE A.SUB_DOC_NO WHEN 'N' THEN null ELSE A.SUB_DOC_NO END) SUB_DOC_NO,                                        
                (CASE SUBSTRING(A.SUB_DOC_NO,1,1) WHEN 'R' THEN '단가계약' WHEN 'N' THEN '일반계약' ELSE '' END) CONT_DESC, 
                (CASE D.CONT_RN WHEN '' THEN (CASE SUBSTRING(A.SUB_DOC_NO,1,1) WHEN 'R' THEN 0.38 WHEN 'N' THEN 0.6 ELSE 0.00 END) ELSE D.FEE END) FEE,' + #13
                A.ACCT_CD               ACCT_CD,                                                                                  	' + #13
                C.ACCT_NM               ACCT_NM,                                                                                  
                SUM(A.D_MONY)           D_MONY,                                                                                   
                SUM(A.C_MONY)           C_MONY,                                                                                   
                SUM(A.DELAY_MONY)       DELAY_MONY,                                                                               
                (CASE ISNULL(D.CONT_RN,'*') WHEN '*' THEN SUM(FLOOR(A.D_MONY* (CASE SUBSTRING(A.SUB_DOC_NO,1,1) WHEN 'R' THEN 0.38 WHEN 'N' THEN 0.6 ELSE 0.0 END)) / 100) ELSE D.FEE_MONY END) FEE_MONY,
                ISNULL(D.YN, 'N')     YN,                                                                                       
                A.CHK_DTE               CHK_DTE,                                                                                  
                MAX(A.ROWNO)            ROWNO,                                                                                    
                ' '                   FLAG                                                                                      
            + ' FROM                                                                                                                     
             (                                                                                                                    
                 SELECT  a.SHEET_NO,                                                                                              
                         a.VENDOR,                                                                                                
                         a.CHECK_NO,                                                                                              
                         a.FIS_DTE,                                                                                               
                         a.DET_REQ_NO,                                                                                            
                         a.TITLE,                                                                                                 
                         a.ORDER_DTE,                                                                                             
                         a.SUB_DOC_NO,                                                                                            
                         a.ACCT_CD,                                                                                               
                         ISNULL(SUM(a.D_MONY),0)     D_MONY,                                                                      
                         ISNULL(SUM(a.C_MONY),0)     C_MONY,                                                                      
                         ISNULL(SUM(a.DELAY_MONY),0) DELAY_MONY,                                                                  
                         a.CHK_DTE,                                                                                               
                         0 ROWNO                                                                                                  
                 FROM                                                                                                             
                 (                                                                                                                
                     SELECT  A.SHEET_NO,                                                                                          
                             A.VENDOR,                                                                                            
                             A.CHECK_NO,                                                                                          
                             A.FIS_DTE,                                                                                           
                             A.DET_REQ_NO,                                                                                        
                             A.TITLE,                                                                                             
                             B.ORDER_DTE,                                                                                         
                             ISNULL(C.SUB_DOC_NO, B.MGTNO) SUB_DOC_NO,                                                            
                             (CASE A.ACCT_CD WHEN '612992' THEN B.ACCT_CD ELSE A.ACCT_CD END) ACCT_CD,                          
                             ISNULL(SUM(A.C_MONY + A.DELAY_MONY),0) D_MONY,                                                       
                             ISNULL(SUM(A.C_MONY),0) C_MONY,                                                                      
                             ISNULL(SUM(A.DELAY_MONY),0) DELAY_MONY,                                                              
                             B.CHK_DTE                                                                                            
                     FROM                                                                                                         
                         (                                                                                                        
                         SELECT  FIS_DTE || '-' || SLP_CD || '-' || BIL_NO SHEET_NO,                                          
                                 ROWNO,                                                                                           
                                 VENDOR,                                                                                          
                                 CHECK_NO,                                                                                        
                                 FIS_DTE,                                                                                         
                                 ISNULL(DET_REQ_NO, '0') DET_REQ_NO,                                                            
                                 TITLE,                                                                                           
                                 (CASE ACCT_CD WHEN '' + gsGIACCT_CD + '' THEN FUNDS_CD ELSE ACCT_CD END) ACCT_CD,                  
                                 0 D_MONY,                                                                                        
                                 (CASE ACCT_CD WHEN '' + gsGIACCT_CD + '' THEN C_MONY ELSE 0 END) C_MONY,                           
                                 0 DELAY_MONY                                                                                     
                           FROM GCSLIPFT                                                                                          
                          WHERE FIS_DTE BETWEEN '' + wSDte + '' AND '' + wEDte + ''                                                   
                            AND ACCT_CD IN ('' + gsGIACCT_CD + '')                                                                  
                            AND SLP_CD IN ('5')                                                                                 
                            AND LEN(VENDOR) >= 10                                                                                 
                            AND CHECK_NO IS NOT NULL                                                                              
                            AND CHECK_NO LIKE rtrim('') + '%'                                                                 
                            AND C_MONY > 0                                                                                        
                         ) A,                                                                                                     
                         (                                                                                                        
                         SELECT  PUTIN_NO,                                                                                        
                                 VENDOR_CD,                                                                                       
                                 CHECK_NO,                                                                                        
                                 OG_DTE,                                                                                          
                                 TEXT,                                                                                            
                                 ORDER_DTE,                                                                                       
                                 ACCT_CD,                                                                                         
                                 MGTNO,                                                                                           
                                 FIS_DTE CHK_DTE                                                                                  
                         FROM GCSLNPYT                                                                                            
                         WHERE OG_DTE IS NOT NULL                                                                                 
                           AND OG_DTE BETWEEN '' + wSDte + '' AND '' + wEDte + ''                                                     
                           AND LEN(VENDOR_CD) >= 10                                                                               
                           AND CHECK_NO IS NOT NULL                                                                               
                           AND CHECK_NO LIKE rtrim('') + '%'                                                                  
                           AND RPLC_YN = 'Y'                                                                                    
                           AND COMP_YN = 'M'                                                                                    
                           AND EZTRAN = 'Y'                                                                                    
                           AND MONY > 0                                                                                           
                         ) B,                                                                                                     
                         GEMDPICT C                                                                                               
                     WHERE A.FIS_DTE BETWEEN '' + wSDte + '' AND '' + wEDte + ''                                                      
                       AND A.DET_REQ_NO  = B.PUTIN_NO                                                                             
                       AND A.VENDOR      = B.VENDOR_CD                                                                            
                       AND A.CHECK_NO    = B.CHECK_NO                                                                             
                       AND A.FIS_DTE     = B.OG_DTE                                                                               
                       AND RTRIM(A.TITLE) = RTRIM(B.TEXT)                                                                         
                       AND A.ACCT_CD     = B.ACCT_CD                                                                              
                       AND C.PUTIN_CLS   =* SUBSTRING(A.DET_REQ_NO, 1, 1)                                                         
                       AND C.DEPT_CD     =* RTRIM(SUBSTRING(A.DET_REQ_NO, 2, 5))                                                  
                       AND C.YR          =* SUBSTRING(A.DET_REQ_NO, 7, 4)                                                         
                       AND CONVERT(VARCHAR, C.SEQ)  =* RTRIM(SUBSTRING(A.DET_REQ_NO, 11, 5))                                      
                     GROUP BY A.SHEET_NO, A.VENDOR, A.CHECK_NO, A.FIS_DTE, A.DET_REQ_NO, A.TITLE, B.ORDER_DTE, C.SUB_DOC_NO, B.MGTNO, A.ACCT_CD, B.ACCT_CD, B.CHK_DTE ';

         SQL.Text := SQL.Text + #13
                     UNION ALL                                                                                                    
                     SELECT  A.SHEET_NO,                                                                                          
                             A.VENDOR,                                                                                            
                             A.CHECK_NO,                                                                                          
                             A.FIS_DTE,                                                                                           
                             A.DET_REQ_NO,                                                                                        
                             A.TITLE,                                                                                             
                             B.ORDER_DTE,                                                                                         
                             ISNULL(C.SUB_DOC_NO, B.MGTNO) SUB_DOC_NO,                                                            
                             (CASE A.ACCT_CD WHEN '612992' THEN B.ACCT_CD ELSE A.ACCT_CD END) ACCT_CD,                          
                             SUM(A.C_MONY + ISNULL(A.DELAY_MONY,0)) D_MONY,                                                       
                             SUM(A.C_MONY) C_MONY,                                                                                
                             SUM(A.DELAY_MONY) DELAY_MONY,                                                                        
                             CHK_DTE                                                                                              
                     FROM                                                                                                         
                         (                                                                                                        
                         SELECT  FIS_DTE || '-' || SLP_CD || '-' || BIL_NO SHEET_NO,                                          
                                 VENDOR,                                                                                          
                                 CHECK_NO,                                                                                        
                                 FIS_DTE,                                                                                         
                                 ISNULL(DET_REQ_NO, '0') DET_REQ_NO,                                                            
                                 TITLE,                                                                                           
                                 (CASE ACCT_CD WHEN '' + gsGIACCT_CD + '' THEN FUNDS_CD ELSE ACCT_CD END) ACCT_CD,                            
                                 0 D_MONY,                                                                                        
                                 0 C_MONY,                                                                                        
                                 (CASE ACCT_CD WHEN '612992' THEN C_MONY ELSE 0 END) DELAY_MONY                                 
                           FROM GCSLIPFT                                                                                          
                          WHERE FIS_DTE BETWEEN '' + wSDte + '' AND '' + wEDte + ''                                                   
                            AND ACCT_CD IN ('612992')                                                                           
                            AND SLP_CD IN ('5')                                                                                 
                            AND LEN(VENDOR) >= 10                                                                                 
                            AND CHECK_NO IS NOT NULL                                                                              
                            AND CHECK_NO LIKE rtrim('') + '%'                                                                 
                            AND C_MONY > 0                                                                                        
                         ) A,                                                                                                     
                         (                                                                                                        
                         SELECT  PUTIN_NO,                                                                                        
                                 VENDOR_CD,                                                                                       
                                 CHECK_NO,                                                                                        
                                 OG_DTE,                                                                                          
                                 TEXT,                                                                                            
                                 ORDER_DTE,                                                                                       
                                 ACCT_CD,                                                                                         
                                 MGTNO,                                                                                           
                                 FIS_DTE CHK_DTE                                                                                  
                         FROM GCSLNPYT                                                                                            
                         WHERE OG_DTE IS NOT NULL                                                                                 
                           AND OG_DTE BETWEEN '' + wSDte + '' AND '' + wEDte + ''                                             
                           AND LEN(VENDOR_CD) >= 10                                                                               
                           AND CHECK_NO IS NOT NULL                                                                               
                           AND CHECK_NO LIKE rtrim('') + '%'                                                                  
                           AND RPLC_YN = 'Y'                                                                                    
                           AND COMP_YN = 'M'                                                                                    
                           AND EZTRAN = 'Y'                                                                                    
                           AND MONY > 0                                                                                           
                         ) B,                                                                                                     
                         GEMDPICT C                                                                                               
                     WHERE A.FIS_DTE BETWEEN '' + wSDte + '' AND '' + wEDte + ''                                              
                       AND A.DET_REQ_NO  = B.PUTIN_NO                                                                             
                       AND A.VENDOR      = B.VENDOR_CD                                                                            
                       AND A.CHECK_NO    = B.CHECK_NO                                                                             
                       AND A.FIS_DTE     = B.OG_DTE                                                                               
                       AND A.TITLE       = B.TEXT                                                                                 
                       AND C.PUTIN_CLS   =* SUBSTRING(A.DET_REQ_NO, 1, 1)                                                         
                       AND C.DEPT_CD     =* RTRIM(SUBSTRING(A.DET_REQ_NO, 2, 5))                                                  
                       AND C.YR          =* SUBSTRING(A.DET_REQ_NO, 7, 4)                                                         
                       AND CONVERT(VARCHAR,C.SEQ)  =* RTRIM(SUBSTRING(A.DET_REQ_NO, 11, 5))                                       
                     GROUP BY A.SHEET_NO, A.VENDOR, A.CHECK_NO, A.FIS_DTE, A.DET_REQ_NO, A.TITLE, B.ORDER_DTE, C.SUB_DOC_NO, B.MGTNO, A.ACCT_CD, B.ACCT_CD, B.CHK_DTE
                 ) a                                                                                                             	' + #13
                 GROUP BY SHEET_NO, VENDOR, CHECK_NO, FIS_DTE, DET_REQ_NO, TITLE, ORDER_DTE, SUB_DOC_NO, ACCT_CD, CHK_DTE          ';
         SQL.Text := SQL.Text
                 UNION ALL                                                                                                        
                 SELECT  A.SHEET_NO,                                                                                              
                         A.VENDOR,                                                                                                
                         A.CHECK_NO,                                                                                              
                         A.FIS_DTE,                                                                                               
                         A.DET_REQ_NO,                                                                                            
                         A.TITLE,                                                                                                 
                         '' ORDER_DTE,                                                                                          
                         (CASE ISNULL(C.CONT_RN,'*') WHEN '*' THEN 'N' ELSE C.CONT_RN END) SUB_DOC_NO,                      
                         (CASE A.ACCT_CD WHEN '' + gsGIACCT_CD + '' THEN B.ACCT_CD ELSE (CASE A.ACCT_CD WHEN '612992' THEN B.ACCT_CD ELSE A.ACCT_CD END) END) ACCT_CD,
                         ISNULL(SUM(A.C_MONY + A.DELAY_MONY),0) D_MONY,                                                           
                         ISNULL(SUM(A.C_MONY),0)    C_MONY,                                                                       
                         ISNULL(SUM(A.DELAY_MONY),0) DELAY_MONY,                                                                  
                         C.PUTIN_DTE,                                                                                             
                         MAX(B.ROWNO) ROWNO                                                                                       
                 FROM                                                                                                             
                 (                                                                                                                
                 SELECT  FIS_DTE || '-' || SLP_CD || '-' || BIL_NO SHEET_NO,                                                  
                         VENDOR,                                                                                                  
                         CHECK_NO,                                                                                                
                         FIS_DTE,                                                                                                 
                         ISNULL(DET_REQ_NO, '0') DET_REQ_NO,                                                                    
                         TITLE,                                                                                                   
                         ACCT_CD,                                                                                                 
                         0 D_MONY,                                                                                                
                         (CASE ACCT_CD WHEN '' + gsGIACCT_CD + ''  THEN C_MONY ELSE 0 END) C_MONY,                                            
                         (CASE ACCT_CD WHEN '612992' THEN C_MONY ELSE 0 END) DELAY_MONY                                         
                   FROM GCSLIPFT                                                                                                  
                  WHERE FIS_DTE BETWEEN '' + wSDte + '' AND '' + wEDte + ''                                                           
                    AND ACCT_CD IN ('' + gsGIACCT_CD + '', '612992')                                                                        
                    AND SLP_CD IN ('2')                                                                                         
                    AND LEN(VENDOR) >= 10                                                                                         
                    AND CHECK_NO IS NOT NULL                                                                                      
                    AND CHECK_NO LIKE rtrim('') + '%'                                                                         
                    AND C_MONY > 0                                                                                                
                 ) A,                                                                                                             
                 (                                                                                                                
                 SELECT  FIS_DTE || '-' || SLP_CD || '-' || BIL_NO SHEET_NO,                                                  
                         MAX(ROWNO) ROWNO,                                                                                        
                         VENDOR,                                                                                                  
                         CHECK_NO,                                                                                                
                         FIS_DTE,                                                                                                 
                         ISNULL(DET_REQ_NO, '0') DET_REQ_NO,                                                                    
                         TITLE,                                                                                                   
                         MAX(ACCT_CD) ACCT_CD                                                                                     
                    FROM GCSLIPFT                                                                                                 
                   WHERE FIS_DTE BETWEEN '' + wSDte + '' AND '' + wEDte + ''                                                          
                     AND ACCT_CD NOT IN ('' + gsGIACCT_CD + '', '612992')                                                                   
                     AND SLP_CD IN ('2')                                                                                        
                     AND LEN(VENDOR) >= 10                                                                                        
                     AND CHECK_NO IS NOT NULL                                                                                     
                     AND CHECK_NO LIKE rtrim('') + '%'                                                                        
                     AND D_MONY > 0                                                                                               
                   GROUP BY FIS_DTE || '-' || SLP_CD || '-' || BIL_NO, VENDOR, CHECK_NO, FIS_DTE, DET_REQ_NO, TITLE           
                 ) B                                                                                                             
                 ,GCSLNFET C                                                                                                       
                 WHERE A.FIS_DTE BETWEEN '' + wSDte + '' AND '' + wEDte + ''                                                          
                   AND A.SHEET_NO   = B.SHEET_NO                                                                                  
                   AND A.VENDOR     = B.VENDOR                                                                                    
                   AND A.CHECK_NO   = B.CHECK_NO                                                                                  
                   AND A.FIS_DTE    = B.FIS_DTE                                                                                   
                   AND A.DET_REQ_NO = B.DET_REQ_NO                                                                                
                   AND A.TITLE      = B.TITLE                                                                                     
                   AND C.SHEET_NO   =* B.SHEET_NO                                                                                 
                   AND C.PUTIN_NO   =* CONVERT(VARCHAR, B.ROWNO)                                                                  
                 GROUP BY A.SHEET_NO, A.VENDOR, A.CHECK_NO, A.FIS_DTE, A.DET_REQ_NO, A.TITLE, A.ACCT_CD, B.ACCT_CD, C.PUTIN_DTE, C.CONT_RN
             ) A,                                                                                                         	      	' + #13
             (                                                                                                                    
                 SELECT VENDOR_CD, VENDOR_NM, BIZSNO, ACCNO, PRESI, PHONE1                                                        
                   FROM GEVNDIFT                                                                                                  
                  WHERE ISNULL(VALID, 'Y') != 'N'                                                                             
             ) B,                                                                                                                 
               GCCACCTT C,                                                                                                        
               GCSLNFET D                                                                                                         
            + ' WHERE A.VENDOR  *= B.BIZSNO                                                                                              
           AND A.ACCT_CD *= C.ACCT_CD                                                                                             
           AND D.SHEET_NO =* A.SHEET_NO                                                                                           
           AND D.PUTIN_NO =* A.DET_REQ_NO                                                                                         
           AND D.CONT_RN  =* ISNULL(SUBSTRING(A.SUB_DOC_NO,1,1), 'Z')                                                           
           AND D.ACCT_CD  =* A.ACCT_CD                                                                                            
            + ' GROUP BY A.SHEET_NO, B.VENDOR_NM, A.FIS_DTE, A.DET_REQ_NO, A.TITLE, A.ORDER_DTE, A.SUB_DOC_NO, D.CONT_RN, D.FEE, D.FEE_MONY, A.ACCT_CD, C.ACCT_NM, D.YN, A.CHK_DTE
            + ' ORDER BY A.SHEET_NO 										                                                                            			';
