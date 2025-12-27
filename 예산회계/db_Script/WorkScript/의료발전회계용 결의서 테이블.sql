/*의료발전회계용 결의서 테이블.*/
CREATE TABLE dbo.GCMDSLIP(
    REGDTE               varchar(10) NOT NULL,
    SLP_CD               varchar(2) NOT NULL,
    SEQNO                varchar(3) NOT NULL,
    ROWNO                numeric(4, 0) NOT NULL,
    FIS_DTE              varchar(8) NOT NULL,
    HOSPI                varchar(1),
    VALID                varchar(1),
    OCC_DTE              varchar(10),
    REG_USR              varchar(5),
    UPDT_DTE             varchar(10),
    UPDTPS               varchar(5),
    DEPT_CD              varchar(5),
    COST_UNT             varchar(5),
    FUNDS_KND_CD         varchar(2),
    ACCT_CD              varchar(9),
    D_MONY               numeric(16, 2),
    C_MONY               numeric(16, 2),
    FUNDS_CD             varchar(9),
    BUD_AGRE_NO          varchar(12),
    DET_REQ_NO           varchar(25),
    RPLC_SLPNO           varchar(16),
    SLP_ACT_CD           varchar(2),
    TITLE                varchar(100),
    VENDOR               varchar(20),
    BNK_CD               varchar(2),
    ACCNO                varchar(22),
    MGTNO                varchar(15),
    BIL_CD               varchar(1),
    BIL_NO               varchar(20),
    CUR_CD               varchar(2),
    EXC_RAT              numeric(9, 4),
    SDTE                 varchar(10),
    EDTE                 varchar(10),
    COMMENTS             varchar(200),
    SVG_TRS_CD           varchar(2),
    MGTITEM1             varchar(22),
    MGTITEM2             varchar(22),
    MGTITEM3             varchar(22),
    EXCG_DTE             varchar(8),
    CHECK_NO             varchar(8),
    BUD_SEQNO            numeric(5, 0),
    RPLC_NO              varchar(16),
    SV_CK                varchar(1),
    SV_DTE               varchar(8),
    CONSTRAINT GCMDSLIP_PK PRIMARY KEY (REGDTE, SLP_CD, SEQNO, ROWNO)
)
GO





