/*****************************************************************************/
/*  TRIGGER 명   :   예산추산입력/수정/삭제 트리거                           */
/*  DB 명        :   mis                                                     */
/*  Procedure ID :   TR_GCBGAGRT_CHANGES                                     */
/*  내    용     :   예산추산입력/수정/삭제시 처리                           */
/*  개발일자     :   2004.06                                                 */
/*  개 발 자     :                                                           */
/*****************************************************************************/

/* 이미 존재하는 트리거이면 삭제한다. */
IF EXISTS
  ( select 1
     from sysobjects
    where type = 'TR'
      and name = 'TR_GCBGAGRT_CHANGES')
BEGIN
    DROP TRIGGER TR_GCBGAGRT_CHANGES
END
GO

CREATE TRIGGER TR_GCBGAGRT_CHANGES ON GCBGAGRT FOR INSERT, UPDATE, DELETE
AS
    /* 변수선언 */
    DECLARE
        @g_state            VARCHAR(10)    ,
        @g_oldsvg_trs_cd    VARCHAR(5)     ,
        @g_newsvg_trs_cd    VARCHAR(5)     ,
        @g_old_cnt          INT            ,
        @g_new_cnt          INT            ,
        @g_exit_cnt         INT            ,
        @g_FisMonth         VARCHAR(02),
        @iRET_STATUS        INT            ,    /* 프로시져호출상태값   */
        @iERROR             INT            ,    /* SQL ErrorCode        */
        @iKEY               VARCHAR(100)   ,    /* 프린트키값           */
        @oRETMSG            VARCHAR(300)        /* 예산처리메세지       */


    /* 변수선언 */
    DECLARE
        @new_BUD_DTE              VARCHAR(8),
        @new_ACCT_CD              VARCHAR(6),
        @new_AGRENO               NUMERIC(5, 0),
        @new_ROWNO                NUMERIC(4, 0),
        @new_AGRE_STEP            VARCHAR(1),
        @new_BUD_SEQ              NUMERIC(4, 0),
        @new_FIS_YR               VARCHAR(4),
        @new_COST_UNT             VARCHAR(5),
        @new_BUD_CD               VARCHAR(1),
        @new_BUD_SEQNO            NUMERIC(5, 0),
        @new_FIS_MONTH            VARCHAR(2),
        @new_REGDTE               VARCHAR(10),
        @new_REG_USR              VARCHAR(5),
        @new_UPDT_DTE             VARCHAR(10),
        @new_UPDTPS               VARCHAR(5),
        @new_BUY_REQ_NO           VARCHAR(15),
        @new_LINE_NO              NUMERIC(3, 0),
        @new_SLPNO                VARCHAR(13),
        @new_ESTI_MONY            NUMERIC(16, 2),
        @new_USED_MONY            NUMERIC(16, 2),
        @new_CANCEL_DTE           VARCHAR(10),
        @new_CANCEL_STEP          VARCHAR(1),
        @new_TITLE                VARCHAR(100),
        @new_VENDOR               VARCHAR(20),
        @new_BUD_REQ_NO           VARCHAR(16),
        @new_ACCT_MONY            NUMERIC(16, 2),
        @new_BUY_CLS              VARCHAR(1),
        @new_OG_MONY              NUMERIC(16, 2),
        @new_HOSPI                VARCHAR(1)


    /* 변수선언 */
    DECLARE
        @old_BUD_DTE              VARCHAR(8),
        @old_ACCT_CD              VARCHAR(6),
        @old_AGRENO               NUMERIC(5, 0),
        @old_ROWNO                NUMERIC(4, 0),
        @old_AGRE_STEP            VARCHAR(1),
        @old_BUD_SEQ              NUMERIC(4, 0),
        @old_FIS_YR               VARCHAR(4),
        @old_COST_UNT             VARCHAR(5),
        @old_BUD_CD               VARCHAR(1),
        @old_BUD_SEQNO            NUMERIC(5, 0),
        @old_FIS_MONTH            VARCHAR(2),
        @old_REGDTE               VARCHAR(10),
        @old_REG_USR              VARCHAR(5),
        @old_UPDT_DTE             VARCHAR(10),
        @old_UPDTPS               VARCHAR(5),
        @old_BUY_REQ_NO           VARCHAR(15),
        @old_LINE_NO              NUMERIC(3, 0),
        @old_SLPNO                VARCHAR(13),
        @old_ESTI_MONY            NUMERIC(16, 2),
        @old_USED_MONY            NUMERIC(16, 2),
        @old_CANCEL_DTE           VARCHAR(10),
        @old_CANCEL_STEP          VARCHAR(1),
        @old_TITLE                VARCHAR(100),
        @old_VENDOR               VARCHAR(20),
        @old_BUD_REQ_NO           VARCHAR(16),
        @old_ACCT_MONY            NUMERIC(16, 2),
        @old_BUY_CLS              VARCHAR(1),
        @old_OG_MONY              NUMERIC(16, 2),
        @old_HOSPI                VARCHAR(1)

    /* Variable Initialize */
    SELECT @g_state           = ''
    SELECT @g_oldsvg_trs_cd   = ''
    SELECT @g_newsvg_trs_cd   = ''
    SELECT @g_old_cnt         = 0
    SELECT @g_new_cnt         = 0
    SELECT @g_exit_cnt         = 0

    SELECT @iRET_STATUS       = 0
    SELECT @iERROR            = 0
    SELECT @iKEY              = ''
    SELECT @oRETMSG           = ''
    SELECT @g_FisMonth        = ''

    SELECT   @new_BUD_DTE      = ''
    SELECT   @new_ACCT_CD      = ''
    SELECT   @new_AGRENO       = 0
    SELECT   @new_ROWNO        = 0
    SELECT   @new_AGRE_STEP    = ''
    SELECT   @new_BUD_SEQ      = 0
    SELECT   @new_FIS_YR       = ''
    SELECT   @new_COST_UNT     = ''
    SELECT   @new_BUD_CD       = ''
    SELECT   @new_BUD_SEQNO    = 0
    SELECT   @new_FIS_MONTH    = ''
    SELECT   @new_REGDTE       = ''
    SELECT   @new_REG_USR      = ''
    SELECT   @new_UPDT_DTE     = ''
    SELECT   @new_UPDTPS       = ''
    SELECT   @new_BUY_REQ_NO   = ''
    SELECT   @new_LINE_NO      = 0
    SELECT   @new_SLPNO        = ''
    SELECT   @new_ESTI_MONY    = 0
    SELECT   @new_USED_MONY    = 0
    SELECT   @new_CANCEL_DTE   = ''
    SELECT   @new_CANCEL_STEP  = ''
    SELECT   @new_TITLE        = ''
    SELECT   @new_VENDOR       = ''
    SELECT   @new_BUD_REQ_NO   = ''
    SELECT   @new_ACCT_MONY    = 0
    SELECT   @new_BUY_CLS      = ''
    SELECT   @new_OG_MONY      = 0
    SELECT   @new_HOSPI        = ''

    SELECT   @old_BUD_DTE      = ''
    SELECT   @old_ACCT_CD      = ''
    SELECT   @old_AGRENO       = 0
    SELECT   @old_ROWNO        = 0
    SELECT   @old_AGRE_STEP    = ''
    SELECT   @old_BUD_SEQ      = 0
    SELECT   @old_FIS_YR       = ''
    SELECT   @old_COST_UNT     = ''
    SELECT   @old_BUD_CD       = ''
    SELECT   @old_BUD_SEQNO    = 0
    SELECT   @old_FIS_MONTH    = ''
    SELECT   @old_REGDTE       = ''
    SELECT   @old_REG_USR      = ''
    SELECT   @old_UPDT_DTE     = ''
    SELECT   @old_UPDTPS       = ''
    SELECT   @old_BUY_REQ_NO   = ''
    SELECT   @old_LINE_NO      = 0
    SELECT   @old_SLPNO        = ''
    SELECT   @old_ESTI_MONY    = 0
    SELECT   @old_USED_MONY    = 0
    SELECT   @old_CANCEL_DTE   = ''
    SELECT   @old_CANCEL_STEP  = ''
    SELECT   @old_TITLE        = ''
    SELECT   @old_VENDOR       = ''
    SELECT   @old_BUD_REQ_NO   = ''
    SELECT   @old_ACCT_MONY    = 0
    SELECT   @old_BUY_CLS      = ''
    SELECT   @old_OG_MONY      = 0
    SELECT   @old_HOSPI        = ''


    /* 델파이에서 메세지 처리를 하기 위하여 빈쿼리 하나를 select한다..  */
    SELECT @iKEY = ACCT_CD
      FROM GCCACCTT
     WHERE ACCT_CD = '00000'

    /* 입력,수정,삭제여부를 판단하기 위함... */
    SELECT @g_new_cnt=COUNT(*)
      FROM inserted

    SELECT @g_old_cnt=COUNT(*)
      FROM deleted

    /* 입력,수정,삭제 상태값 체크 */
    IF (@g_old_cnt = 0) and (@g_new_cnt > 0)
        SELECT @g_state = 'INSERT'
    ELSE IF (@g_old_cnt > 0) and (@g_new_cnt > 0)
        SELECT @g_state = 'UPDATE'
    ELSE IF (@g_old_cnt > 0) and (@g_new_cnt = 0)
        SELECT @g_state = 'DELETE'
    ELSE
        RETURN

    IF (@g_state = 'DELETE') BEGIN
       declare sel_cur cursor for
         SELECT   BUD_DTE     ,
                  ACCT_CD     ,
                  AGRENO      ,
                  ROWNO       ,
                  AGRE_STEP   ,
                  BUD_SEQ     ,
                  FIS_YR      ,
                  COST_UNT    ,
                  BUD_CD      ,
                  BUD_SEQNO   ,
                  FIS_MONTH   ,
                  REGDTE      ,
                  REG_USR     ,
                  UPDT_DTE    ,
                  UPDTPS      ,
                  BUY_REQ_NO  ,
                  LINE_NO     ,
                  SLPNO       ,
                  ESTI_MONY   ,
                  USED_MONY   ,
                  CANCEL_DTE  ,
                  CANCEL_STEP ,
                  TITLE       ,
                  VENDOR      ,
                  BUD_REQ_NO  ,
                  ACCT_MONY   ,
                  BUY_CLS     ,
                  OG_MONY     ,
                  HOSPI
             FROM deleted 
    END
    ELSE IF (@g_state = 'INSERT') BEGIN
       declare sel_cur cursor for
         SELECT   BUD_DTE     ,
                  ACCT_CD     ,
                  AGRENO      ,
                  ROWNO       ,
                  AGRE_STEP   ,
                  BUD_SEQ     ,
                  FIS_YR      ,
                  COST_UNT    ,
                  BUD_CD      ,
                  BUD_SEQNO   ,
                  FIS_MONTH   ,
                  REGDTE      ,
                  REG_USR     ,
                  UPDT_DTE    ,
                  UPDTPS      ,
                  BUY_REQ_NO  ,
                  LINE_NO     ,
                  SLPNO       ,
                  ESTI_MONY   ,
                  USED_MONY   ,
                  CANCEL_DTE  ,
                  CANCEL_STEP ,
                  TITLE       ,
                  VENDOR      ,
                  BUD_REQ_NO  ,
                  ACCT_MONY   ,
                  BUY_CLS     ,
                  OG_MONY     ,
                  HOSPI
             FROM inserted
    END
    ELSE IF (@g_state = 'UPDATE') BEGIN
       declare sel_cur cursor for
           SELECT a.BUD_DTE     ,
                  a.ACCT_CD     ,
                  a.AGRENO      ,
                  a.ROWNO       ,
                  a.AGRE_STEP   ,
                  a.BUD_SEQ     ,
                  a.FIS_YR      ,
                  a.COST_UNT    ,
                  a.BUD_CD      ,
                  a.BUD_SEQNO   ,
                  a.FIS_MONTH   ,
                  a.REGDTE      ,
                  a.REG_USR     ,
                  a.UPDT_DTE    ,
                  a.UPDTPS      ,
                  a.BUY_REQ_NO  ,
                  a.LINE_NO     ,
                  a.SLPNO       ,
                  a.ESTI_MONY   ,
                  a.USED_MONY   ,
                  a.CANCEL_DTE  ,
                  a.CANCEL_STEP ,
                  a.TITLE       ,
                  a.VENDOR      ,
                  a.BUD_REQ_NO  ,
                  a.ACCT_MONY   ,
                  a.BUY_CLS     ,
                  a.OG_MONY     ,
                  a.HOSPI       ,
                  b.BUD_DTE     ,
                  b.ACCT_CD     ,
                  b.AGRENO      ,
                  b.ROWNO       ,
                  b.AGRE_STEP   ,
                  b.BUD_SEQ     ,
                  b.FIS_YR      ,
                  b.COST_UNT    ,
                  b.BUD_CD      ,
                  b.BUD_SEQNO   ,
                  b.FIS_MONTH   ,
                  b.REGDTE      ,
                  b.REG_USR     ,
                  b.UPDT_DTE    ,
                  b.UPDTPS      ,
                  b.BUY_REQ_NO  ,
                  b.LINE_NO     ,
                  b.SLPNO       ,
                  b.ESTI_MONY   ,
                  b.USED_MONY   ,
                  b.CANCEL_DTE  ,
                  b.CANCEL_STEP ,
                  b.TITLE       ,
                  b.VENDOR      ,
                  b.BUD_REQ_NO  ,
                  b.ACCT_MONY   ,
                  b.BUY_CLS     ,
                  b.OG_MONY     ,
                  b.HOSPI
             FROM deleted a, inserted b
            WHERE a.BUD_DTE   = b.BUD_DTE
              AND a.ACCT_CD   = b.ACCT_CD
              AND a.AGRENO    = b.AGRENO
              AND a.ROWNO     = b.ROWNO
              AND a.AGRE_STEP = b.AGRE_STEP
    END

    open sel_cur

    IF (@g_state = 'DELETE') BEGIN
        fetch sel_cur into
            @old_BUD_DTE    ,
            @old_ACCT_CD    ,
            @old_AGRENO     ,
            @old_ROWNO      ,
            @old_AGRE_STEP  ,
            @old_BUD_SEQ    ,
            @old_FIS_YR     ,
            @old_COST_UNT   ,
            @old_BUD_CD     ,
            @old_BUD_SEQNO  ,
            @old_FIS_MONTH  ,
            @old_REGDTE     ,
            @old_REG_USR    ,
            @old_UPDT_DTE   ,
            @old_UPDTPS     ,
            @old_BUY_REQ_NO ,
            @old_LINE_NO    ,
            @old_SLPNO      ,
            @old_ESTI_MONY  ,
            @old_USED_MONY  ,
            @old_CANCEL_DTE ,
            @old_CANCEL_STEP,
            @old_TITLE      ,
            @old_VENDOR     ,
            @old_BUD_REQ_NO ,
            @old_ACCT_MONY  ,
            @old_BUY_CLS    ,
            @old_OG_MONY    ,
            @old_HOSPI
    END
    ELSE IF (@g_state = 'INSERT') BEGIN
         fetch sel_cur into
               @new_BUD_DTE    ,
               @new_ACCT_CD    ,
               @new_AGRENO     ,
               @new_ROWNO      ,
               @new_AGRE_STEP  ,
               @new_BUD_SEQ    ,
               @new_FIS_YR     ,
               @new_COST_UNT   ,
               @new_BUD_CD     ,
               @new_BUD_SEQNO  ,
               @new_FIS_MONTH  ,
               @new_REGDTE     ,
               @new_REG_USR    ,
               @new_UPDT_DTE   ,
               @new_UPDTPS     ,
               @new_BUY_REQ_NO ,
               @new_LINE_NO    ,
               @new_SLPNO      ,
               @new_ESTI_MONY  ,
               @new_USED_MONY  ,
               @new_CANCEL_DTE ,
               @new_CANCEL_STEP,
               @new_TITLE      ,
               @new_VENDOR     ,
               @new_BUD_REQ_NO ,
               @new_ACCT_MONY  ,
               @new_BUY_CLS    ,
               @new_OG_MONY    ,
               @new_HOSPI
    END
    ELSE IF (@g_state = 'UPDATE') BEGIN
         fetch sel_cur into
               @old_BUD_DTE    ,
               @old_ACCT_CD    ,
               @old_AGRENO     ,
               @old_ROWNO      ,
               @old_AGRE_STEP  ,
               @old_BUD_SEQ    ,
               @old_FIS_YR     ,
               @old_COST_UNT   ,
               @old_BUD_CD     ,
               @old_BUD_SEQNO  ,
               @old_FIS_MONTH  ,
               @old_REGDTE     ,
               @old_REG_USR    ,
               @old_UPDT_DTE   ,
               @old_UPDTPS     ,
               @old_BUY_REQ_NO ,
               @old_LINE_NO    ,
               @old_SLPNO      ,
               @old_ESTI_MONY  ,
               @old_USED_MONY  ,
               @old_CANCEL_DTE ,
               @old_CANCEL_STEP,
               @old_TITLE      ,
               @old_VENDOR     ,
               @old_BUD_REQ_NO ,
               @old_ACCT_MONY  ,
               @old_BUY_CLS    ,
               @old_OG_MONY    ,
               @old_HOSPI      ,
               @new_BUD_DTE    ,
               @new_ACCT_CD    ,
               @new_AGRENO     ,
               @new_ROWNO      ,
               @new_AGRE_STEP  ,
               @new_BUD_SEQ    ,
               @new_FIS_YR     ,
               @new_COST_UNT   ,
               @new_BUD_CD     ,
               @new_BUD_SEQNO  ,
               @new_FIS_MONTH  ,
               @new_REGDTE     ,
               @new_REG_USR    ,
               @new_UPDT_DTE   ,
               @new_UPDTPS     ,
               @new_BUY_REQ_NO ,
               @new_LINE_NO    ,
               @new_SLPNO      ,
               @new_ESTI_MONY  ,
               @new_USED_MONY  ,
               @new_CANCEL_DTE ,
               @new_CANCEL_STEP,
               @new_TITLE      ,
               @new_VENDOR     ,
               @new_BUD_REQ_NO ,
               @new_ACCT_MONY  ,
               @new_BUY_CLS    ,
               @new_OG_MONY    ,
               @new_HOSPI
    END

    WHILE @@sqlstatus = 0 BEGIN

          IF (@g_state = 'DELETE') BEGIN
              insert into GCBGAGHT
              select getdate()
                    ,BUD_DTE
                    ,ACCT_CD
                    ,AGRENO
                    ,ROWNO
                    ,AGRE_STEP
                    ,BUD_SEQ
                    ,FIS_YR
                    ,COST_UNT
                    ,BUD_CD
                    ,BUD_SEQNO
                    ,FIS_MONTH
                    ,REGDTE
                    ,REG_USR
                    ,UPDT_DTE
                    ,UPDTPS
                    ,BUY_REQ_NO
                    ,LINE_NO
                    ,SLPNO
                    ,ESTI_MONY
                    ,USED_MONY
                    ,CANCEL_DTE
                    ,CANCEL_STEP
                    ,TITLE
                    ,VENDOR
                    ,BUD_REQ_NO
                    ,ACCT_MONY
                    ,BUY_CLS
                    ,OG_MONY
                    ,HOSPI
                    ,BUD_USE_NO
                    ,ISNULL(WORK_VALUE,'|*|') + '|GCBGAGRT_CHANGES|'
                from deleted
          END -- IF (@g_state = 'DELETE') BEGIN

          IF (@g_state = 'UPDATE') or (@g_state = 'DELETE') BEGIN
              -- 실행예산에 추산및 집행액 변동금액을 반영한다.
              UPDATE GCBGEXTT
                 SET ESTI_MONY  = ISNULL(ESTI_MONY,0) - CASE WHEN ISNULL(@old_AGRE_STEP,'*') = '3' THEN ISNULL(@old_ESTI_MONY,0) ELSE 0 END
                   , USED_MONY  = ISNULL(USED_MONY,0) - CASE WHEN ISNULL(@old_AGRE_STEP,'*') = '3' THEN ISNULL(@old_USED_MONY,0) ELSE 0 END
               WHERE FIS_YR     = SUBSTRING(@old_BUD_DTE, 1,4)
                 AND COST_UNT   = CASE @old_ACCT_CD WHEN '12350' THEN '21CA' ELSE @old_COST_UNT END
                 AND BUD_CD     = @old_BUD_CD
                 AND ACCT_CD    = @old_ACCT_CD
                 AND BUD_SEQNO  = ( SELECT MIN(BUD_SEQNO)
                                      FROM GCBGEXTT
                                     WHERE FIS_YR   = SUBSTRING(@old_BUD_DTE, 1,4)
                                       AND COST_UNT = CASE @old_ACCT_CD WHEN '12350' THEN '21CA' ELSE @old_COST_UNT END
                                       AND BUD_CD   = @old_BUD_CD
                                       AND ACCT_CD  = @old_ACCT_CD)
                 --AND CONVERT(INT, FIS_MONTH)  = ((CONVERT(INT, SUBSTRING(@old_BUD_DTE, 5, 2)) - 1) / 3) * 3 + 1
                 AND FIS_MONTH  = CASE DATEPART(QUARTER, CONVERT(DATE, @old_BUD_DTE) ) WHEN 1 THEN '01' WHEN 2 THEN '04' WHEN 3 THEN '07' ELSE '10' END
          END
          
          IF (@g_state = 'INSERT') or (@g_state = 'UPDATE') BEGIN

              SELECT @g_exit_cnt =COUNT(*)
                FROM GCBGEXTT
               WHERE FIS_YR     = SUBSTRING(@new_BUD_DTE, 1,4)
                 AND COST_UNT   = CASE @new_ACCT_CD WHEN '12350' THEN '21CA' ELSE @new_COST_UNT END
                 AND BUD_CD     = @new_BUD_CD
                 AND ACCT_CD    = @new_ACCT_CD
                 --AND CONVERT(INT, FIS_MONTH) = ((CONVERT(INT, SUBSTRING(@new_BUD_DTE, 5, 2)) - 1) / 3) * 3 + 1
                 AND FIS_MONTH  = CASE DATEPART(QUARTER, CONVERT(DATE, @new_BUD_DTE) ) WHEN 1 THEN '01' WHEN 2 THEN '04' WHEN 3 THEN '07' ELSE '10' END


              if @g_exit_cnt = 0 BEGIN

                 SET @g_FisMonth = CASE DATEPART(QUARTER, CONVERT(DATE, @new_BUD_DTE) ) WHEN 1 THEN '01' WHEN 2 THEN '04' WHEN 3 THEN '07' ELSE '10' END
/*
                 if ((CONVERT(INT, SUBSTRING(@new_BUD_DTE, 5, 2)) - 1) / 3) * 3 + 1 < 10 BEGIN
                    SELECT @g_FisMonth = '0' + CONVERT(VARCHAR(2), ((CONVERT(INT, SUBSTRING(@new_BUD_DTE, 5, 2)) - 1) / 3) * 3 + 1)
                 END
                 ELSE BEGIN
                    SELECT @g_FisMonth = CONVERT(VARCHAR(2), ((CONVERT(INT, SUBSTRING(@new_BUD_DTE, 5, 2)) - 1) / 3) * 3 + 1)
                 END
*/
                 INSERT INTO GCBGEXTT( FIS_YR
                                     ,COST_UNT
                                     ,BUD_CD
                                     ,ACCT_CD
                                     ,BUD_SEQNO
                                     ,FIS_MONTH
                                     ,ESTI_MONY
                                     ,USED_MONY
                                     ,HOSPI   )
                              SELECT SUBSTRING(@new_BUD_DTE, 1,4)
                                    ,CASE @new_ACCT_CD WHEN '12350' THEN '21CA' ELSE @new_COST_UNT END
                                    ,@new_BUD_CD
                                    ,@new_ACCT_CD
                                    , 1
                                    ,@g_FisMonth

                                    ,CASE WHEN ISNULL(@new_AGRE_STEP, '*') = '3' THEN ISNULL(@new_ESTI_MONY,0) ELSE 0 END
                                    ,CASE WHEN ISNULL(@new_AGRE_STEP, '*') = '3' THEN ISNULL(@new_USED_MONY,0) ELSE 0 END
                                    ,HSP_CLS
                                FROM CCDEPART
                               where DEPT_CD = CASE @new_ACCT_CD WHEN '12350' THEN '21CA' ELSE @new_COST_UNT END   
             END
             ELSE BEGIN
                  UPDATE GCBGEXTT
                     SET ESTI_MONY = ISNULL(ESTI_MONY,0) + CASE WHEN ISNULL(@new_AGRE_STEP, '*') = '3' THEN ISNULL(@new_ESTI_MONY,0) ELSE 0 END
                        ,USED_MONY = ISNULL(USED_MONY,0) + CASE WHEN ISNULL(@new_AGRE_STEP, '*') = '3' THEN ISNULL(@new_USED_MONY,0) ELSE 0 END
                  WHERE FIS_YR     = SUBSTRING(@new_BUD_DTE, 1,4)
                    AND COST_UNT   = CASE @new_ACCT_CD WHEN '12350' THEN '21CA' ELSE @new_COST_UNT END
                    AND BUD_CD     = @new_BUD_CD
                    AND ACCT_CD    = @new_ACCT_CD
                    AND BUD_SEQNO  = ( SELECT MIN(BUD_SEQNO)
                                         FROM GCBGEXTT
                                         WHERE FIS_YR     = SUBSTRING(@new_BUD_DTE, 1,4)
                                           AND COST_UNT   = CASE @new_ACCT_CD WHEN '12350' THEN '21CA' ELSE @new_COST_UNT END
                                           AND BUD_CD     = @new_BUD_CD
                                           AND ACCT_CD    = @new_ACCT_CD)
                    --AND CONVERT(INT, FIS_MONTH)  = ((CONVERT(INT, SUBSTRING(@new_BUD_DTE, 5, 2)) - 1) / 3) * 3 + 1
                    AND FIS_MONTH  = CASE DATEPART(QUARTER, CONVERT(DATE, @new_BUD_DTE) ) WHEN 1 THEN '01' WHEN 2 THEN '04' WHEN 3 THEN '07' ELSE '10' END

             END
          END
          
          IF (@g_state = 'DELETE') BEGIN
              fetch sel_cur into
                  @old_BUD_DTE    ,
                  @old_ACCT_CD    ,
                  @old_AGRENO     ,
                  @old_ROWNO      ,
                  @old_AGRE_STEP  ,
                  @old_BUD_SEQ    ,
                  @old_FIS_YR     ,
                  @old_COST_UNT   ,
                  @old_BUD_CD     ,
                  @old_BUD_SEQNO  ,
                  @old_FIS_MONTH  ,
                  @old_REGDTE     ,
                  @old_REG_USR    ,
                  @old_UPDT_DTE   ,
                  @old_UPDTPS     ,
                  @old_BUY_REQ_NO ,
                  @old_LINE_NO    ,
                  @old_SLPNO      ,
                  @old_ESTI_MONY  ,
                  @old_USED_MONY  ,
                  @old_CANCEL_DTE ,
                  @old_CANCEL_STEP,
                  @old_TITLE      ,
                  @old_VENDOR     ,
                  @old_BUD_REQ_NO ,
                  @old_ACCT_MONY  ,
                  @old_BUY_CLS    ,
                  @old_OG_MONY    ,
                  @old_HOSPI
          END
          ELSE IF  (@g_state = 'INSERT') BEGIN
              fetch sel_cur into
                  @new_BUD_DTE    ,
                  @new_ACCT_CD    ,
                  @new_AGRENO     ,
                  @new_ROWNO      ,
                  @new_AGRE_STEP  ,
                  @new_BUD_SEQ    ,
                  @new_FIS_YR     ,
                  @new_COST_UNT   ,
                  @new_BUD_CD     ,
                  @new_BUD_SEQNO  ,
                  @new_FIS_MONTH  ,
                  @new_REGDTE     ,
                  @new_REG_USR    ,
                  @new_UPDT_DTE   ,
                  @new_UPDTPS     ,
                  @new_BUY_REQ_NO ,
                  @new_LINE_NO    ,
                  @new_SLPNO      ,
                  @new_ESTI_MONY  ,
                  @new_USED_MONY  ,
                  @new_CANCEL_DTE ,
                  @new_CANCEL_STEP,
                  @new_TITLE      ,
                  @new_VENDOR     ,
                  @new_BUD_REQ_NO ,
                  @new_ACCT_MONY  ,
                  @new_BUY_CLS    ,
                  @new_OG_MONY    ,
                  @new_HOSPI
          END
          ELSE IF (@g_state = 'UPDATE') BEGIN
               fetch sel_cur into
                     @old_BUD_DTE    ,
                     @old_ACCT_CD    ,
                     @old_AGRENO     ,
                     @old_ROWNO      ,
                     @old_AGRE_STEP  ,
                     @old_BUD_SEQ    ,
                     @old_FIS_YR     ,
                     @old_COST_UNT   ,
                     @old_BUD_CD     ,
                     @old_BUD_SEQNO  ,
                     @old_FIS_MONTH  ,
                     @old_REGDTE     ,
                     @old_REG_USR    ,
                     @old_UPDT_DTE   ,
                     @old_UPDTPS     ,
                     @old_BUY_REQ_NO ,
                     @old_LINE_NO    ,
                     @old_SLPNO      ,
                     @old_ESTI_MONY  ,
                     @old_USED_MONY  ,
                     @old_CANCEL_DTE ,
                     @old_CANCEL_STEP,
                     @old_TITLE      ,
                     @old_VENDOR     ,
                     @old_BUD_REQ_NO ,
                     @old_ACCT_MONY  ,
                     @old_BUY_CLS    ,
                     @old_OG_MONY    ,
                     @old_HOSPI      ,
                     @new_BUD_DTE    ,
                     @new_ACCT_CD    ,
                     @new_AGRENO     ,
                     @new_ROWNO      ,
                     @new_AGRE_STEP  ,
                     @new_BUD_SEQ    ,
                     @new_FIS_YR     ,
                     @new_COST_UNT   ,
                     @new_BUD_CD     ,
                     @new_BUD_SEQNO  ,
                     @new_FIS_MONTH  ,
                     @new_REGDTE     ,
                     @new_REG_USR    ,
                     @new_UPDT_DTE   ,
                     @new_UPDTPS     ,
                     @new_BUY_REQ_NO ,
                     @new_LINE_NO    ,
                     @new_SLPNO      ,
                     @new_ESTI_MONY  ,
                     @new_USED_MONY  ,
                     @new_CANCEL_DTE ,
                     @new_CANCEL_STEP,
                     @new_TITLE      ,
                     @new_VENDOR     ,
                     @new_BUD_REQ_NO ,
                     @new_ACCT_MONY  ,
                     @new_BUY_CLS    ,
                     @new_OG_MONY    ,
                     @new_HOSPI
          END
    END

    /* Cursor Close */
    close sel_cur

    /* Cusor Deallocate */
    deallocate cursor sel_cur

    RETURN
GO
