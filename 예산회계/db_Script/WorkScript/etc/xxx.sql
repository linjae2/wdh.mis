CREATE PROCEDURE GCBGAGRT_INSERT_PROC3
AS
  DECLARE
    @BUD_DTE              varchar(8),
    @ACCT_CD              varchar(9) NOT NULL,
    @AGRENO               numeric(5, 0) NOT NULL,
    @ROWNO                numeric(5, 0),
    @AGRE_STEP            varchar(1) NOT NULL,
    @BUD_SEQ              numeric(4, 0),
    @FIS_YR               varchar(4),
    @HOSPI                varchar(1),
    @COST_UNT             varchar(5),
    @BUD_CD               varchar(1),
    @BUD_SEQNO            numeric(5, 0),
    @FIS_MONTH            varchar(2),
    @BUY_REQ_NO           varchar(15),
    @REG_DTE              varchar(8) NOT NULL,
    @REG_USR              varchar(5) NOT NULL,
    @BUD_REQ_NO           varchar(16),
    @TITLE                varchar(100),
    @VENDOR               varchar(20),
    @BUY_CLS              varchar(1),
    @ESTI_MONY            int NOT NULL,
    @CNSLT_MONY           numeric(38, 2),
        @retmsg         VARCHAR(300)



    begin transaction


    declare sel_cur cursor for

SELECT substring(B.CONT_DTE,1,4) + substring(B.CONT_DTE,6,2) + substring(B.CONT_DTE,9,2) as BUD_DTE,
 A.*, 0 AS ESTI_MONY, B.CNSLT_MONY --INTO GCBGAGRT_IMSI
  FROM(SELECT A.ACCT_CD,A.AGRENO,
  0 AS ROWNO,
  A.AGRE_STEP,
              A.BUD_SEQ, A.FIS_YR, A.HOSPI, A.COST_UNT, A.BUD_CD, A.BUD_SEQNO, A.FIS_MONTH,
              A.BUY_REQ_NO, CONVERT(VARCHAR(8),GETDATE(),112) AS REG_DTE, 'DBADM' AS REG_USR,
              A.BUD_REQ_NO, A.TITLE, A.VENDOR, A.BUY_CLS
--              SUM(ISNULL(A.ESTI_MONY,0)) AS ESTI_MONY
       FROM GCBGAGRT A
       WHERE A.BUD_DTE LIKE '2005%'
       GROUP BY A.BUD_DTE,A.ACCT_CD,A.AGRENO,A.AGRE_STEP,
       A.BUD_SEQ, A.FIS_YR, A.HOSPI, A.COST_UNT, A.BUD_CD, A.BUD_SEQNO, A.FIS_MONTH,
       A.BUY_REQ_NO, A.BUD_REQ_NO, A.TITLE, A.VENDOR, A.BUY_CLS )A,
      (

SELECT DISTINCT SUBSTRING(B.BUY_REQ_NO,1,5) + ' ' + RTRIM(SUBSTRING(B.BUY_REQ_NO,7,4))
            + RIGHT('0000'+RTRIM(SUBSTRING(B.BUY_REQ_NO,11,5)),5) BUY_REQ_NO,
              C.MTR_NM_KOR, C.ACCT_CD,

             (SELECT ISNULL(MAX(DD.CONT_DTE),'') FROM GECDCMNT DD
              WHERE DD.CONT_SEND_CD = SUBSTRING(B.CONT_NO,1,1)
               AND DD.DEPT_CD = SUBSTRING(B.CONT_NO,2,4)
               AND DD.YR = '2005'
               AND DD.SEQ = CONVERT(NUMERIC,SUBSTRING(B.CONT_NO,11,5))
              ) CONT_DTE,
              SUM(ISNULL(B.CNSLT_MONY,0)) AS CNSLT_MONY

       FROM GECNSTDT B, GEMTCDIT C, GCCACCTT F
       WHERE B.ASSET_CLS = C.ASSET_CLS
       AND B.MTR_CD = C.MTR_CD
       AND B.MTR_SUBCD = C.MTR_SUBCD
       AND B.YR = '2005'
       AND C.ACCT_CD = F.ACCT_CD
       AND F.BUD_CD = '4'
       GROUP BY B.BUY_REQ_NO, C.MTR_NM_KOR, C.ACCT_CD, B.CONT_NO

)B,
       GCCACCTT F
 WHERE A.BUY_REQ_NO = B.BUY_REQ_NO
   AND A.ACCT_CD = B.ACCT_CD
   AND A.ACCT_CD = F.ACCT_CD
   AND F.BUD_CD = '4'
   AND A.TITLE = B.MTR_NM_KOR
 ORDER BY 1,2,3,4






    open sel_cur

    fetch sel_cur into
    @BUD_DTE,
    @ACCT_CD,
    @AGRENO  ,
    @ROWNO    ,
    @AGRE_STEP ,
    @BUD_SEQ    ,
    @FIS_YR      ,
    @HOSPI        ,
    @COST_UNT      ,
    @BUD_CD         ,
    @BUD_SEQNO       ,
    @FIS_MONTH        ,
    @BUY_REQ_NO        ,
    @REG_DTE           ,
    @REG_USR           ,
    @BUD_REQ_NO        ,
    @TITLE             ,
    @VENDOR            ,
    @BUY_CLS           ,
    @ESTI_MONY         ,
    @CNSLT_MONY

    /* 입력된 건수만큼 처리한다 */
    WHILE @@sqlstatus = 0 BEGIN

        /* 전표에 예산번호 넣기 위함 : ex) 200502180001 */
        SELECT @sBUD_AGRE_NO = @FIS_DTE + REPLICATE('0', 4-LEN(CONVERT(VARCHAR, ISNULL(MAX(AGRENO),0)+1))) + CONVERT(VARCHAR, ISNULL(MAX(AGRENO),0)+1)
          FROM GCBGAGRT
         WHERE BUD_DTE = @FIS_DTE


 INSERT INTO GCBGAGRT (BUD_DTE,ACCT_CD,AGRENO,ROWNO,AGRE_STEP,BUD_SEQ, FIS_YR, HOSPI, COST_UNT,
                       BUD_CD, BUD_SEQNO, FIS_MONTH,BUY_REQ_NO, REGDTE, REG_USR, BUD_REQ_NO,
                       TITLE, VENDOR, BUY_CLS, ESTI_MONY, USED_MONY )
select

    @BUD_DTE,
    @ACCT_CD,
    @AGRENO  ,
    isnull(max(ROWNO),0)+1
    @AGRE_STEP ,
    @BUD_SEQ    ,
    @FIS_YR      ,
    @HOSPI        ,
    @COST_UNT      ,
    @BUD_CD         ,
    @BUD_SEQNO       ,
    @FIS_MONTH        ,
    @BUY_REQ_NO        ,
    @REG_DTE           ,
    @REG_USR           ,
    @BUD_REQ_NO        ,
    @TITLE             ,
    @VENDOR            ,
    @BUY_CLS           ,
    @ESTI_MONY         ,
    @CNSLT_MONY

from GCBGAGRT
where BUD_DTE = @BUD_DTE


        IF @@ERROR <> 0 BEGIN
            rollback transaction
            SELECT @retmsg = 'GCBGAGRT_IN_PROC : old 계정코드에 대한 예산편성구분정보 조회시 오류발생...'
            RETURN @@ERROR
        END

        fetch sel_cur into
    @BUD_DTE,
    @ACCT_CD,
    @AGRENO  ,
    @ROWNO    ,
    @AGRE_STEP ,
    @BUD_SEQ    ,
    @FIS_YR      ,
    @HOSPI        ,
    @COST_UNT      ,
    @BUD_CD         ,
    @BUD_SEQNO       ,
    @FIS_MONTH        ,
    @BUY_REQ_NO        ,
    @REG_DTE           ,
    @REG_USR           ,
    @BUD_REQ_NO        ,
    @TITLE             ,
    @VENDOR            ,
    @BUY_CLS           ,
    @ESTI_MONY         ,
    @CNSLT_MONY

    END

    /* Cursor Close */
    close sel_cur

    /* Cusor Deallocate */
    deallocate cursor sel_cur

    commit transaction



    return

