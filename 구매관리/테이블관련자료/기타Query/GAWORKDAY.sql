CREATE TABLE dbo.GAWORKDAY(
    WORK_GUBN            varchar(1) NOT NULL,
    WORK_YEAR            varchar(4) NOT NULL,
    YEAR                 Int NOT NULL,
    INDTE1               varchar(10),
    INDTE2               varchar(10),
    WORK_BFMM            Int,
    WORK_BFYY            Int,
    YEAR_CNT             Int,
    COMMANT              varchar(40),
    EDIT_DTE             varchar(10),
    EDIT_ID              varchar(5)
)
GO


CREATE UNIQUE INDEX GAWORKDAY_11916722622 ON dbo.GAWORKDAY(WORK_GUBN,WORK_YEAR,YEAR)
GO
