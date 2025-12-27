            insert into GCBGAGRT
                 ( BUD_DTE
                  ,BUD_SEQ
                  ,FIS_YR
                  ,COST_UNT
                  ,BUD_CD
                  ,ACCT_CD
                  ,BUD_SEQNO
                  ,FIS_MONTH
                  ,REGDTE
                  ,REG_USR
                  ,BUD_REQ_NO
                  ,ROWNO
                  ,ESTI_MONY
                  ,USED_MONY
                  ,AGRENO
                  ,TITLE
                  ,VENDOR
                  ,HOSPI
                  ,AGRE_STEP )
            SELECT FIS_DTE
                  ,1
                  ,'2005'
                  ,COST_UNT
                  ,'4'
                  ,ACCT_CD
                  ,1
                  ,'12'
                  ,CONVERT(VARCHAR(10), GETDATE(), 112)
                  ,REG_USR
                  ,FIS_DTE + SLP_CD + SEQNO
                  ,ROWNO
                  ,D_MONY
                  ,D_MONY
                  ,47
                  ,TITLE
                  ,VENDOR
                  ,'1'
                  ,'3'
FROM GCPSLPFT WHERE FIS_DTE = '20051230' AND SLP_CD = '2' AND SEQNO = '002' AND ACCT_CD = '12431'

SELECT * FROM GCBGAGRT WHERE BUD_DTE = '20051227' AND AGRENO = 47

SELECT * FROM GCBGAGRT WHERE BUD_DTE = '20051230' AND AGRENO = 47



