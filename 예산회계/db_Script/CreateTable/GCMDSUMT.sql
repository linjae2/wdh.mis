DROP TABLE GCMDSUMT
GO

CREATE TABLE GCMDSUMT(
    HOSPI                varchar(1),
    FIS_YR               varchar(4),
    FIS_MONTH            varchar(2),
    ACCT_CD              varchar(9),
---- 2007.06.20 (*)
--    MGTITEM1             varchar(2),
--    MGTITEM2             varchar(2),
--    MGTITEM3             varchar(2),
    MGTITEM1             varchar(22),
    MGTITEM2             varchar(22),
    MGTITEM3             varchar(22),
------------------
    MD_SUM               numeric(16, 2),
    MC_SUM               numeric(16, 2),
    D_REMAINDER          numeric(16, 2),
    C_REMAINDER          numeric(16, 2)
)
GO

CREATE UNIQUE INDEX GCMDSUMT_IDX ON dbo.GCMDSUMT(FIS_YR, FIS_MONTH, ACCT_CD, HOSPI, MGTITEM1, MGTITEM2, MGTITEM3)
GO





