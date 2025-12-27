      select A.TOUT_DTE,B.* from GEMDPOCT A,GEMDPODT B,GEMTCDIT C
      WHERE (TOUT_DTE > '2005-12-01' and TOUT_DTE <= '2005-12-31')
      AND A.TOUT_CLS = B.TOUT_CLS
      AND A.DEPT_CD = B.DEPT_CD
      AND B.DEPT_CD = '22BB'
      AND A.YR = B.YR
      AND A.SEQ = B.SEQ
      AND B.MTR_CD = C.MTR_CD
      AND B.MTR_SUBCD = C.MTR_SUBCD
      AND B.ASSET_CLS = C.ASSET_CLS
      AND C.ACCT_CD = '11323'
      ORDER BY B.MTR_CD,TOUT_DTE

      select *  from GEMTSTDT
      WHERE (DTE > '2005-12-01' and DTE <= '2005-12-31')
      AND MTR_CD IN
                  (
                     SELECT MTR_CD FROM GEMTCDIT WHERE MGT_DEPT = '22BB'
                     AND ACCT_CD = '11323'
                  )

SELECT * FROM GEMAVPRT
      WHERE (OCC_DTE > '2005-12-01' and OCC_DTE <= '2005-12-31')
      AND MTR_CD IN
                  (
                     SELECT MTR_CD FROM GEMTCDIT WHERE MGT_DEPT = '22BB'
                     AND ACCT_CD = '11323'
                  )

      select A.TOUT_DTE,D.AVE_PRC,D.AVE_PRC*QTY,  B.* from GEMDPOCT A,GEMDPODT B,GEMTCDIT C,GEMAVPRT D
      WHERE (TOUT_DTE > '2005-12-01' and TOUT_DTE <= '2005-12-31')
      AND A.TOUT_CLS = B.TOUT_CLS
      AND A.DEPT_CD = B.DEPT_CD
      AND B.DEPT_CD = '22BB'
      AND A.YR = B.YR
      AND A.SEQ = B.SEQ
      AND B.MTR_CD = C.MTR_CD
      AND B.MTR_SUBCD = C.MTR_SUBCD
      AND B.ASSET_CLS = C.ASSET_CLS
      AND C.ACCT_CD = '11323'
      AND B.MTR_CD = D.MTR_CD
      AND B.MTR_SUBCD = D.MTR_SUBCD
      AND B.ASSET_CLS = D.ASSET_CLS
      AND TOUT_DTE = OCC_DTE
      ORDER BY B.MTR_CD,TOUT_DTE


