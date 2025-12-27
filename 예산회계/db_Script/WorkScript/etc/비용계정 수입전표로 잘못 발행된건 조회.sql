-- 비용예산 계정이 수입전표로 끊긴 자료 조회...
        SELECT A.REGDTE,
               A.FIS_DTE,
               A.ACCT_CD,
               A.SLP_CD,
               A.BIL_NO,
               A.ROWNO,
               A.COST_UNT,
               -- 금액의 차대구분에 따라
               CASE WHEN C.CD_YN = 'C' THEN
                    ISNULL(A.C_MONY,0) - ISNULL(A.D_MONY,0)
               ELSE
                    ISNULL(A.D_MONY,0) - ISNULL(A.C_MONY,0)
               END,
               A.TITLE,
               A.VENDOR,
               A.HOSPI
          FROM GCSLIPFT A, GCCACCTT C
         WHERE A.ACCT_CD IN (SELECT D.ACCT_CD FROM GCCACCTT D WHERE D.BUD_CD = '2' AND D.IN_ACCT_YN = 'Y')
           AND A.ACCT_CD = C.ACCT_CD
           AND A.SLP_ACT_CD > '6'
           AND A.FIS_DTE LIKE '2005%'
           AND A.SLP_CD = '1'
         ORDER BY A.FIS_DTE, A.ACCT_CD

