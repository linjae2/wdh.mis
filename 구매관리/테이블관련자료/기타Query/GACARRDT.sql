drop table GACARRDT
go

CREATE TABLE dbo.GACARRDT(
    YEAR                 varchar(5) NOT NULL,
    ID                   varchar(5) NOT NULL,
    SEQ                  int NOT NULL,
    JOB_TYPE             varchar(60),
    WORK_FDTE            varchar(10),
    WORK_EDTE            varchar(10),
    APLY_DTE             varchar(10),
    WORK_YYYY            numeric(12, 3),
    WORK_MMMM            numeric(12, 3),
    APLY_RATE            numeric(12, 3),
    APLY_VALE            numeric(12, 3),
    EDIT_DT              varchar(10),
    EDIT_ID              varchar(5)
)
GO

ALTER TABLE dbo.GACARRDT ADD PRIMARY KEY (YEAR, ID, SEQ)
GO
CREATE UNIQUE INDEX GACARRDT_8967712711 ON dbo.GACARRDT(YEAR, ID, SEQ)
GO
