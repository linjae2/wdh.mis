DROP TABLE dbo.GCATCHDC
GO
CREATE TABLE dbo.GCATCHDC(
    HOSPI                varchar(1) NOT NULL,
    REG_NO               varchar(20) NOT NULL,
    KIND                 varchar(1) NOT NULL,
    SEQ                  int NOT NULL,
    IN_YN                varchar(1) DEFAULT '0' NOT NULL,
    REQ_NO               varchar(20),
    SLIP_NO              varchar(20),
    MAIN_NO              varchar(13),
    MAIN_NM              varchar(20),
    CREDIT_NO            varchar(20),
    PUB_DTE              varchar(8),
    REMARK               varchar(500),
    AMOUNT               numeric(15, 2) DEFAULT 0 NOT NULL,
    TAX                  numeric(13, 2) DEFAULT 0 NOT NULL,
    SLP_ACT_CD           varchar(1) DEFAULT '0' NOT NULL,
    SYSDTE               DATE DEFAULT GETDATE() NOT NULL
)
GO

ALTER TABLE dbo.GCATCHDC ADD PRIMARY KEY (HOSPI, REG_NO, KIND, SEQ)
GO
CREATE UNIQUE INDEX GCATCHDC_3701493831 ON dbo.GCATCHDC(HOSPI, REG_NO, KIND, SEQ)
GO

