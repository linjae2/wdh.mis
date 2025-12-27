  SELECT A.BUD_DTE                        BUD_DTE,' + #13  
 + '          A.BUD_SEQ                        BUD_SEQ,' + #13  
 + '          A.FIS_YR                         FIS_YR,' + #13  
 + '          A.HOSPI                          HOSPI,' + #13  
 + '          A.COST_UNT                       COST_UNT,' + #13  
 + '          ISNULL(D.DEPT_NM, A.COST_UNT)    COST_UNT_NM,' + #13  
 + '          A.BUD_CD                         BUD_CD,' + #13  
 + '          A.ACCT_CD                        ACCT_CD,' + #13  
 + '          ISNULL(AC.ACCT_NM, A.ACCT_CD)    ACCT_NM,' + #13  
 + '          A.BUD_SEQNO                      BUD_SEQNO,' + #13  
 + '          A.FIS_MONTH                      FIS_MONTH,' + #13  
 + '          A.REGDTE                         REGDTE,' + #13  
 + '          A.BUD_REQ_NO                     BUD_REQ_NO,' + #13  
 + '          A.ROWNO                          ROWNO,' + #13  
 + '          A.AGRE_STEP                      AGRE_STEP,' + #13  
 + '          A.AGRENO                         AGRENO,' + #13  
 + '          A.VENDOR                         VENDOR,' + #13  
 + '          ISNULL(V.VENDOR_NM, A.VENDOR)    VENDOR_NM,' + #13  
 + '          SUM(ISNULL(A.ESTI_MONY,0) * (CASE WHEN A.BUD_CD = ''1'' AND AC.CD_YN = ''D'' THEN -1 ELSE 1 END)) ESTI_MONY,' + #13  
 + '          SUM(ISNULL(A.USED_MONY,0) * (CASE WHEN A.BUD_CD = ''1'' AND AC.CD_YN = ''D'' THEN -1 ELSE 1 END)) USED_MONY,' + #13  
 + '          CASE COUNT(A.ACCT_CD) WHEN 1 THEN MAX(A.TITLE)' + #13  
 + '                                       ELSE MAX(A.TITLE) + ''¿Ü'' + CONVERT(VARCHAR(40),' + #13  
 + '                                            COUNT(A.ACCT_CD) -1) + ''°Ç'' END TITLE' + #13  
 + '     FROM GCBGAGRT A, GCCACCTT AC, CCDEPART D, GEVNDIFT V' + #13  
 + '    WHERE A.BUD_DTE     BETWEEN ''20050101'' AND ''20051231''' + #13  
 + '      AND A.COST_UNT    LIKE ''%''' + #13  
 + '      AND A.BUD_CD      LIKE ''1%''' + #13  
 + '      AND A.ACCT_CD     =    AC.ACCT_CD' + #13  
 + '      AND AC.IN_ACCT_YN =    ''Y''' + #13  
 + '      AND AC.ACCT_CD    LIKE ''%''' + #13  
 + '      AND A.COST_UNT   *=    D.DEPT_CD' + #13  
 + '      AND ISNULL(V.VALID, ''Y'') <> ''N''' + #13  
 + '      AND A.VENDOR     *= V.BIZSNO' + #13  
 + '      AND A.AGRE_STEP   BETWEEN ''3'' AND ''3''' + #13  
 + '      AND ISNULL(A.BUD_REQ_NO,'''') LIKE ''%''' + #13  
 + '    GROUP BY A.BUD_DTE,   A.BUD_SEQ,    A.FIS_YR,    A.HOSPI,     A.COST_UNT,    A.BUD_CD,    ' + #13  
 + '             A.ACCT_CD,   A.BUD_SEQNO,  A.FIS_MONTH, A.REGDTE,    A.BUD_REQ_NO,  A.ROWNO,' + #13  
 + '             A.AGRE_STEP, A.AGRENO,     A.VENDOR,    D.DEPT_NM,   V.VENDOR_NM,   AC.ACCT_NM' + #13  
 + '    ORDER BY BUD_CD, ACCT_CD, COST_UNT, BUD_DTE' + #13  
 + ' 