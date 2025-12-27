SELECT A.*
FROM GCSLIPFT A, GCCACCTT C
WHERE A.SLP_CD > '2' --IN ('1','2')
AND A.FIS_DTE LIKE '2005%'
AND A.ACCT_CD = C.ACCT_CD
AND C.BUD_CD = '1'
AND A.SLP_ACT_CD > '6'
AND ISNULL(A.BUD_AGRE_NO,'') = ''
AND NOT EXISTS (
        SELECT '*' FROM (
                SELECT D.REGDTE, D.SLP_CD, D.SEQNO, D.ROWNO
                FROM GCBGAGRT B, (
                        -- 수입및 지출전표중 수익계정으로 처리된 전표
                        SELECT A.*
                        FROM GCSLIPFT A, GCCACCTT C
                        WHERE A.SLP_CD > '2' --IN ('1','2')
                        AND A.FIS_DTE LIKE '2005%'
                        AND A.ACCT_CD = C.ACCT_CD
                        AND C.BUD_CD = '1'
                        AND A.SLP_ACT_CD > '6'
                        AND ISNULL(A.BUD_AGRE_NO,'') = ''   ) D
                WHERE B.BUD_DTE LIKE '2005%'
                AND B.ACCT_CD = D.ACCT_CD
                AND B.COST_UNT = D.COST_UNT
                AND B.TITLE = D.TITLE
                AND B.ESTI_MONY = (D.C_MONY + D.D_MONY)
                AND SUBSTRING(B.BUD_DTE,1,6) = SUBSTRING(D.FIS_DTE,1,6)  ) R
        WHERE A.REGDTE = R.REGDTE
        AND A.SLP_CD = R.SLP_CD
        AND A.SEQNO = R.SEQNO
        AND A.ROWNO = R.ROWNO  )


--sp_help GCSLIPFT


