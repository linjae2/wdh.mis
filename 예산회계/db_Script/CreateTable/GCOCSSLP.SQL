use mis
go

DROP TABLE dbo.GCOCSSLP
GO

CREATE TABLE dbo.GCOCSSLP(
    OUTIN                varchar(1) NOT NULL,
    RCPDATE              varchar(8) NOT NULL,
    SEQNO                numeric(3, 0) NOT NULL,
    MONEY                numeric(16, 2) DEFAULT 0 NOT NULL,
    WORKYN               varchar(1) DEFAULT 'N' NOT NULL,
    MGTNO                varchar(15) NULL,
    BNK_CD               varchar(2) NULL,
    ACCNO                varchar(22) NULL,
    FUNDS_KND_CD         varchar(2) NULL
)
GO

ALTER TABLE dbo.GCOCSSLP ADD PRIMARY KEY (OUTIN, RCPDATE, SEQNO)
GO
CREATE UNIQUE INDEX GCOCSSLP_PK ON dbo.GCOCSSLP(OUTIN, RCPDATE, SEQNO)
GO




