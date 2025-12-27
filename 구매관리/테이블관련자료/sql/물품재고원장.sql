 SELECT
        P.ASSET_CLS               ASSET_CLS,
        P.MTR_CD                  MTR_CD,
        P.MTR_SUBCD               MTR_SUBCD,
        P.FEECD                   FEECD,
        P.MTR_FRCT_CLS            MTR_FRCT_CLS,
        P.MTR_NM_KOR              MTR_NM_KOR,
        P.MTR_NM_ENG2             MTR_NM_ENG2,
        P.SZ                      SZ,
        P.UNT                     UNT,
        P.POSI_CD                 POSI_CD,
        P.MAKER_CD                MAKER_CD,
        P.ACCT_CD                 ACCT_CD,
        P.VENDOR_CD               VENDOR_CD,
        X.VENDOR_NM               VENDOR_NM,
        Y.ACCT_NM                 ACCT_NM,
        S.MAKER_NM                MAKER_NM,
        isnull(Q.AVE_PRC, 0)      T_AVE_PRC,
        isnull(Q.B_M_STCK_QTY, 0) T_B_M_STCK_QTY,
        isnull(Q.QTY_MONY, 0)     T_QTY_MONY,
        isnull(Q.MON_AVR_USE, 0)  T_MON_AVR_USE,
        P.MGT_CLS                 MGT_CLS
 FROM   GEMTCDIT P,
       (SELECT
              A.ASSET_CLS     ASSET_CLS,
              A.MTR_CD        MTR_CD,
              A.MTR_SUBCD     MTR_SUBCD,
              B.MTR_NM_KOR    MTR_NM_KOR,
              B.MTR_NM_ENG2   MTR_NM_ENG2,
              B.SZ            SZ,
              B.UNT           UNT,
              C.AVE_PRC       AVE_PRC,
              A.B_M_STCK_QTY  B_M_STCK_QTY,
              A.B_M_STCK_MONY QTY_MONY,
              D.MON_AVR_USE   MON_AVR_USE,
              B.MAKER_CD      MAKER_CD,
              B.POSI_CD       POSI_CD
         FROM GEMTSTDT A, GEMTCDIT B, GEMAVPRT C, GEMDPSRT D
        WHERE A.ASSET_CLS  = B.ASSET_CLS
          AND A.MTR_CD     = B.MTR_CD
          AND A.MTR_SUBCD  = B.MTR_SUBCD
          AND A.ASSET_CLS  = D.ASSET_CLS
          AND A.MTR_CD     = D.MTR_CD
          AND A.MTR_SUBCD  = D.MTR_SUBCD
          AND C.ASSET_CLS  = A.ASSET_CLS
          AND C.MTR_CD     = A.MTR_CD
          AND C.MTR_SUBCD  = A.MTR_SUBCD
          AND C.OCC_DTE    = (SELECT MAX(AA.OCC_DTE)
                                FROM GEMAVPRT AA
                               WHERE AA.ASSET_CLS =  A.ASSET_CLS
                                 AND AA.MTR_CD    =  A.MTR_CD
                                 AND AA.MTR_SUBCD =  A.MTR_SUBCD
                                 AND AA.OCC_DTE   <= A.DTE)
          AND B.BUY_REQ_YN = 'Y'
          AND A.DTE        = (SELECT MAX(BB.DTE)
                              FROM GEMTSTDT BB
                              WHERE BB.ASSET_CLS =  B.ASSET_CLS
                                AND BB.MTR_CD    =  B.MTR_CD
                                AND BB.MTR_SUBCD =  B.MTR_SUBCD
                                AND BB.DTE       <= ::DTE_T )
          AND B.MGT_DEPT   = ::I_MGT_DEPT
       ) Q,
       GEMANCOT S,
       GEVNDIFT X,
       GCCACCTT Y
 WHERE P.ASSET_CLS *= Q.ASSET_CLS
   AND P.MTR_CD    *= Q.MTR_CD
   AND P.MTR_SUBCD *= Q.MTR_SUBCD
   AND P.VENDOR_CD *= X.VENDOR_CD
   AND P.ACCT_CD   *= Y.ACCT_CD
   AND P.MAKER_CD  *= S.MAKER_CD
   AND P.MGT_DEPT  = ::I_MGT_DEPT
   AND P.MTR_CD  BETWEEN isnull(rtrim( ::MTR_CD_F ) , P.MTR_CD)
                     AND isnull(rtrim( ::MTR_CD_T ) , P.MTR_CD)
   AND P.ACCT_CD BETWEEN isnull(rtrim( ::ACCT_CD_F ), P.ACCT_CD)
                     AND isnull(rtrim( ::ACCT_CD_T ), P.ACCT_CD)

