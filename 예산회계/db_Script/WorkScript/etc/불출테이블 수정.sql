CREATE TABLE dbo.GCSLPOUT(
    FIS_YR               varchar(4) NOT NULL,
    FIS_MONTH            varchar(2) NOT NULL,
    HOSPI                varchar(1) NOT NULL,
    ACCT_CD              varchar(9) NOT NULL,
    DEPT_CD              varchar(5) NOT NULL,
    ROWNO                numeric(4, 0) NOT NULL,
    AVE_PRC              numeric(16, 2),
    REGDTE               varchar(10),
    REG_USR              varchar(5),
    UPDT_DTE             varchar(10),
    UPDTPS               varchar(5),
    SLPNO                varchar(13),
    CALC_AVE             numeric(16, 2),
    AVE_RETURN           numeric(16, 2),
    AVE_RETURN1          numeric(16, 2)
)
GO

ALTER TABLE dbo.GCSLPOUT ADD PRIMARY KEY (FIS_YR, FIS_MONTH, HOSPI, ACCT_CD, DEPT_CD, ROWNO)
GO
CREATE UNIQUE INDEX GCSLPOUT_14407211541 ON dbo.GCSLPOUT(FIS_YR, FIS_MONTH, HOSPI, ACCT_CD, DEPT_CD, ROWNO)
GO




INSERT INTO GCSLPOUT (    FIS_YR,
    FIS_MONTH,
    HOSPI,
    ACCT_CD,
    DEPT_CD,
    ROWNO,
    AVE_PRC,
    REGDTE,
    REG_USR,
    UPDT_DTE,
    UPDTPS,
    SLPNO,
    CALC_AVE,
    AVE_RETURN,
    AVE_RETURN1
)

SELECT    FIS_YR,
    FIS_MONTH,
    HOSPI,
    ACCT_CD,
    '22BB',
    ROWNO,
    AVE_PRC,
    REGDTE,
    REG_USR,
    UPDT_DTE,
    UPDTPS,
    SLPNO,
    CALC_AVE,
    AVE_RETURN,
    AVE_RETURN1
 FROM GCSLPOUT_0324

insert into GCSLPOUT( FIS_YR,FIS_MONTH,HOSPI,ACCT_CD,DEPT_CD,AVE_PRC,AVE_RETURN,AVE_RETURN1,SLPNO,ROWNO,CALC_AVE,REGDTE,REG_USR)

     select '2005','02',HOSPI,ACCT_CD,DEPT_CD,SUM(C_MONY),0,0,'200502286014',ROWNO,SUM(C_MONY),'20050228','P0019'
         from GCSLIPFT
        where FIS_DTE = '20050228'
       AND ACCT_CD LIKE '1%'
          and SLP_CD  = '6'
       and SEQNO = '014'
GROUP BY      HOSPI,ACCT_CD,DEPT_CD, ROWNO





