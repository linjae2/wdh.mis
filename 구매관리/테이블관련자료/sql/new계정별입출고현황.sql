    SELECT    a.ACCT_CD
            , b.ACCT_NM
            , sum((
                SELECT B_M_STCK_MONY
                FROM GEMTSTDT
                WHERE   ASSET_CLS = c.ASSET_CLS
                    AND MTR_CD = c.MTR_CD
                    AND MTR_SUBCD = c.MTR_SUBCD
                    AND DTE < '20004-09-01'
                GROUP BY ASSET_CLS, MTR_CD, MTR_SUBCD
                HAVING DTE = MAX(DTE))) as basic_mony
            , isNull( sum((
                SELECT SUM(PUTIN_SUM_MONY)
                FROM GEMTSTDT
                WHERE   ASSET_CLS = c.ASSET_CLS
                    AND MTR_CD = c.MTR_CD
                    AND MTR_SUBCD = c.MTR_SUBCD
                    AND DTE BETWEEN '20004-09-01' AND '20004-12-31'
                GROUP BY ASSET_CLS, MTR_CD, MTR_SUBCD)), 0) as PUTIN_SUM_MONY
            , isNull( sum((
                SELECT SUM(BACK_POUT_SUM_MONY)
                FROM GEMTSTDT
                WHERE   ASSET_CLS = c.ASSET_CLS
                    AND MTR_CD = c.MTR_CD
                    AND MTR_SUBCD = c.MTR_SUBCD
                    AND DTE BETWEEN '20004-09-01' AND '20004-12-31'
                GROUP BY ASSET_CLS, MTR_CD, MTR_SUBCD)), 0) as BACK_POUT_SUM_MONY
            , sum((
                SELECT B_M_STCK_MONY
                FROM GEMTSTDT
                WHERE   ASSET_CLS = c.ASSET_CLS
                    AND MTR_CD = c.MTR_CD
                    AND MTR_SUBCD = c.MTR_SUBCD
                    AND DTE < '20004-12-31'
                GROUP BY ASSET_CLS, MTR_CD, MTR_SUBCD
                HAVING DTE = MAX(DTE))) as End_mony
    FROM GEMGTACT a                 JOIN GCCACCTT b
    ON  a.ACCT_CD     = b.ACCT_CD       LEFT JOIN GEMTCDIT c
    ON  a.ASSET_CLS = c.ASSET_CLS
    AND a.MGT_DEPT_CD = c.MGT_DEPT
    AND a.ACCT_CD = c.ACCT_CD
    WHERE a.ASSET_CLS = '1'
    AND a.MGT_DEPT_CD = '22BB'
    GROUP BY a.ACCT_CD, b.ACCT_NM
    ORDER BY ACCT_CD