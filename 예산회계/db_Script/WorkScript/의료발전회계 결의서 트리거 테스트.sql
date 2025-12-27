select * s from GCMDSUMT
WHERE FIS_YR = '2007'


SELECT * --DELETE
FROM GCMDSLIP
WHERE FIS_DTE LIKE '2007%'


DELETE FROM DEBUG

UPDATE GCMDSLIP SET D_MONY = CASE WHEN ROWNO = 1 THEN 10000 ELSE 0 END
                   ,C_MONY = CASE WHEN ROWNO = 1 THEN 0 ELSE 10000 END
--SELECT * FROM GCMDSLIP
WHERE REGDTE = '20070212'


insert into GCMDSLIP     (    FIS_DTE                ,  SLP_CD                 ,  SEQNO                ,  ROWNO                ,  HOSPI                ,  VALID                ,  OCC_DTE                ,  REGDTE                ,  REG_USR                 ,  UPDT_DTE              ,  UPDTPS                ,  DEPT_CD                ,  COST_UNT                 ,  FUNDS_KND_CD             ,  ACCT_CD              ,  D_MONY                 ,  C_MONY                   ,  FUNDS_CD               ,  BUD_AGRE_NO           ,  DET_REQ_NO            ,  RPLC_SLPNO            ,  SLP_ACT_CD            ,  TITLE                 ,  VENDOR                ,  BNK_CD                ,  ACCNO                   ,  MGTNO                ,  BIL_CD                   ,  BIL_NO                   ,  CUR_CD                   ,  EXC_RAT                ,  SDTE                     ,  EDTE                     ,  COMMENTS              ,  SVG_TRS_CD            ,  MGTITEM1              ,  MGTITEM2              ,  MGTITEM3              ,  CHECK_NO              ,  BUD_SEQNO    )      values                   (   rtrim('20070212')    , rtrim('3')    , rtrim('001')    , 1   , rtrim('1')    , rtrim('')    , '20070212'   , CASE '' WHEN '' THEN '20070212' ELSE '' END    , rtrim('D0023')    , rtrim('')    , rtrim('')    , rtrim('22CA')    , rtrim('22CA')    , rtrim('%')    , rtrim('51539')    , 356000   , 0   , rtrim('51539')    , rtrim('')    , rtrim('')    , rtrim('')    , rtrim('7')    , rtrim('たっびたっ')    , rtrim('22CA')    , rtrim('')    , rtrim('')    , rtrim('')    , rtrim('2')    , rtrim('002')    , rtrim('')    , 0   , rtrim('')    , rtrim('')    , rtrim('')    , rtrim('')    , rtrim('22CA')    , rtrim('')    , rtrim('')    , rtrim('')    , 0   )


insert into GCMDSLIP     (    FIS_DTE                ,  SLP_CD                 ,  SEQNO                ,  ROWNO                ,  HOSPI                ,  VALID                ,  OCC_DTE                ,  REGDTE                ,  REG_USR                 ,  UPDT_DTE              ,  UPDTPS                ,  DEPT_CD                ,  COST_UNT                 ,  FUNDS_KND_CD             ,  ACCT_CD              ,  D_MONY                 ,  C_MONY                   ,  FUNDS_CD               ,  BUD_AGRE_NO           ,  DET_REQ_NO            ,  RPLC_SLPNO            ,  SLP_ACT_CD            ,  TITLE                 ,  VENDOR                ,  BNK_CD                ,  ACCNO                   ,  MGTNO                ,  BIL_CD                   ,  BIL_NO                   ,  CUR_CD                   ,  EXC_RAT                ,  SDTE                     ,  EDTE                     ,  COMMENTS              ,  SVG_TRS_CD            ,  MGTITEM1              ,  MGTITEM2              ,  MGTITEM3              ,  CHECK_NO              ,  BUD_SEQNO    )
 values                   (   rtrim('20070212')    , rtrim('3')    , rtrim('001')    , 2   , rtrim('1')    , rtrim('')    , '20070212'   , CASE '' WHEN '' THEN '20070212' ELSE '' END    , rtrim('D0023')    , rtrim('')    , rtrim('')    , rtrim('22CA')    , rtrim('22CA')    , rtrim('%')    , rtrim('51539')    , 0   , 356000   , rtrim('51539')    , rtrim('')    , rtrim('')    , rtrim('')    , rtrim('7')    , rtrim('たっびたっ')    , rtrim('22CA')    , rtrim('')    , rtrim('')    , rtrim('')    , rtrim('2')    , rtrim('002')    , rtrim('')    , 0   , rtrim('')    , rtrim('')    , rtrim('')    , rtrim('')    , rtrim('')    , rtrim('')    , rtrim('')    , rtrim('')    , 0   )




DECLARE  @oRETMSG VARCHAR(300),
        @iRET_STATUS        INT

EXEC @iRET_STATUS = GCMDSUMT_PROC 'INSERT', '' , '' , '' , 0.00, 0.00, '**', '**', '**',
                                            '20070212', '51539', '1', 356000.00, 0.00, '22CA', '**', '**', @oRETMSG out


--sp_myhelptext2 GCMDSUMT_PROC



SELECT * FROM DEBUG




--DELETE FROM GCMDSLIP WHERE FIS_DTE LIKE '2007%'


SELECT * FROM GCSLIPFT
WHERE REGDTE LIKE '2007%'

SELECT * FROM GCSSSMNT WHERE FIS_YR = '2007'


UPDATE GCSLIPFT SET D_MONY = CASE WHEN ROWNO = 1 THEN 3500 ELSE 0 END
                   ,C_MONY = CASE WHEN ROWNO = 1 THEN 0 ELSE 3500 END
--SELECT * FROM GCMDSLIP
WHERE REGDTE = '20070205'





