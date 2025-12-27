SELECT * FROM (
        SELECT AGRE_STEP, BUD_DTE, ACCT_CD, COST_UNT, ESTI_MONY, TITLE
        FROM GCBGAGRT D
        WHERE D.BUD_DTE like '2005%'
        AND AGRE_STEP = '3'
        ) MA
WHERE EXISTS(
        SELECT '*' FROM (
                -- 회계전표가 존재하는 예산반려자료
                SELECT BUD_DTE, ACCT_CD, COST_UNT, ESTI_MONY, TITLE
                FROM GCBGAGRT D
                WHERE D.BUD_DTE like '2005%'
                AND USED_MONY = 0
                AND AGRE_STEP = '6'
                AND EXISTS (
                SELECT '*' FROM GCSLIPFT M
                WHERE M.FIS_DTE = SUBSTRING(D.BUD_REQ_NO,1,8)
                AND M.SLP_CD = SUBSTRING(D.BUD_REQ_NO,9,1)
                AND M.SEQNO = SUBSTRING(D.BUD_REQ_NO,10,3))
        ) DE
        WHERE MA.ACCT_CD = DE.ACCT_CD
        AND MA.ESTI_MONY = DE.ESTI_MONY
)


