/*****************************************************************************/
/*  TRIGGER 명   :   의료발전회계 전표입력/수정/삭제 트리거                  */
/*  DB 명        :   mis                                                     */
/*  Procedure ID :   TR_GCMDSLIP                                             */
/*  내    용     :   전표입력/수정/삭제시 계정별일별월별요약                 */
/*  개발일자     :   2007.02                                                 */
/*  개 발 자     :                                                           */
/*****************************************************************************/

/* 이미 존재하는 트리거이면 삭제한다. */
IF EXISTS
  ( select 1
     from sysobjects
    where type = 'TR'
      and name = 'TR_GCMDSLIP')
BEGIN
    DROP TRIGGER TR_GCMDSLIP
END
GO

CREATE TRIGGER TR_GCMDSLIP ON GCMDSLIP FOR INSERT, UPDATE, DELETE
AS

    /* 변수선언 */
    DECLARE
        @g_state            VARCHAR(10)    ,
        @g_old_cnt          INT            ,
        @g_new_cnt          INT            ,
        @iRET_STATUS        INT            ,    /* 프로시져호출상태값   */
        @iERROR             INT            ,    /* SQL ErrorCode        */
        @iKEY               VARCHAR(100)   ,    /* 프린트키값           */
        @oRETMSG            VARCHAR(300)        /* 예산처리메세지       */

    /* 입력값 변수 */
    DECLARE
        @new_FIS_DTE        VARCHAR(8)     ,
        @new_HOSPI          VARCHAR(1)     ,
        @new_ACCT_CD        VARCHAR(9)     ,
        @new_D_MONY         NUMERIC(16, 2) ,
        @new_C_MONY         NUMERIC(16, 2) ,
        @new_MGTITEM1       VARCHAR(22)    ,
        @new_MGTITEM2       VARCHAR(22)    ,
        @new_MGTITEM3       VARCHAR(22)

    /* 입력값 변수 */
    DECLARE
        @old_FIS_DTE        VARCHAR(8)     ,
        @old_HOSPI          VARCHAR(1)     ,
        @old_ACCT_CD        VARCHAR(9)     ,
        @old_D_MONY         NUMERIC(16, 2) ,
        @old_C_MONY         NUMERIC(16, 2) ,
        @old_MGTITEM1       VARCHAR(22)    ,
        @old_MGTITEM2       VARCHAR(22)    ,
        @old_MGTITEM3       VARCHAR(22)

    /* Variable Initialize */
    SELECT @g_state           = ''
    SELECT @g_old_cnt         = 0
    SELECT @g_new_cnt         = 0

    SELECT @iRET_STATUS       = 0
    SELECT @iERROR            = 0
    SELECT @iKEY              = ''
    SELECT @oRETMSG           = ''

    /* Insert Value */
    SELECT @new_FIS_DTE       = ''
    SELECT @new_HOSPI         = ''
    SELECT @new_ACCT_CD       = ''
    SELECT @new_D_MONY        = 0
    SELECT @new_C_MONY        = 0
    SELECT @new_MGTITEM1      = ''
    SELECT @new_MGTITEM2      = ''
    SELECT @new_MGTITEM3      = ''
    /* Delete Value */
    SELECT @old_FIS_DTE       = ''
    SELECT @old_HOSPI         = ''
    SELECT @old_ACCT_CD       = ''
    SELECT @old_D_MONY        = 0
    SELECT @old_C_MONY        = 0
    SELECT @old_MGTITEM1      = ''
    SELECT @old_MGTITEM2      = ''
    SELECT @old_MGTITEM3      = ''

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

    /* 델파이에서 메세지 처리를 하기 위하여 빈쿼리 하나를 select한다..  */
    SELECT @iKEY = ACCT_CD
      FROM GCCACCTT
     WHERE ACCT_CD = '00000'


    IF (@g_state = 'INSERT') BEGIN
        /* 입력된 건수만큼 처리하기 위하여 커서를 설정한다...일괄적으로 전표삭제를 할수도 있으므로 커서설정함...(04.23) */
        declare sel_cur cursor for

        /* 입력된 값 가져오기 */
        SELECT
               a.FIS_DTE        ,
               a.HOSPI          ,
               a.ACCT_CD        ,
               a.D_MONY         ,
               a.C_MONY         ,
               a.MGTITEM1       ,
               a.MGTITEM2       ,
               a.MGTITEM3
          FROM inserted a

    END
    ELSE IF (@g_state = 'DELETE') BEGIN
        /* 입력된 건수만큼 처리하기 위하여 커서를 설정한다...일괄적으로 전표삭제를 할수도 있으므로 커서설정함...(04.23) */
        declare sel_cur cursor for

        /* 삭제된 값 가져오기 */
        SELECT
               b.FIS_DTE        ,
               b.HOSPI          ,
               b.ACCT_CD        ,
               b.D_MONY         ,
               b.C_MONY         ,
               b.MGTITEM1       ,
               b.MGTITEM2       ,
               b.MGTITEM3
          FROM deleted b

    END
    ELSE IF (@g_state = 'UPDATE') BEGIN
        /* 입력된 건수만큼 처리하기 위하여 커서를 설정한다...일괄적으로 전표삭제를 할수도 있으므로 커서설정함...(04.23) */
        declare sel_cur cursor for

        /* 수정시 수정전 값과 수정 후값 가져오기 */
        SELECT
               a.FIS_DTE        ,
               a.HOSPI          ,
               a.ACCT_CD        ,
               a.D_MONY         ,
               a.C_MONY         ,
               a.MGTITEM1       ,
               a.MGTITEM2       ,
               a.MGTITEM3       ,
               b.FIS_DTE        ,
               b.HOSPI          ,
               b.ACCT_CD        ,
               b.D_MONY         ,
               b.C_MONY         ,
               b.MGTITEM1       ,
               b.MGTITEM2       ,
               b.MGTITEM3
          FROM inserted a, deleted b
         WHERE a.REGDTE = b.REGDTE
           AND a.SLP_CD = b.SLP_CD
           AND a.SEQNO  = b.SEQNO
           AND a.ROWNO  = b.ROWNO

    END

    /* Open Cursor */
    open sel_cur

    /*  입력이면 입력테이블서 내용조회..    */
    IF (@g_state = 'INSERT') BEGIN
        fetch sel_cur into
                @new_FIS_DTE      ,
                @new_HOSPI        ,
                @new_ACCT_CD      ,
                @new_D_MONY       ,
                @new_C_MONY       ,
                @new_MGTITEM1     ,
                @new_MGTITEM2     ,
                @new_MGTITEM3
    END
    /* 삭제이면 삭제테이블서 내용조회..    */
    ELSE IF (@g_state = 'DELETE') BEGIN
        fetch sel_cur into
                @old_FIS_DTE      ,
                @old_HOSPI        ,
                @old_ACCT_CD      ,
                @old_D_MONY       ,
                @old_C_MONY       ,
                @old_MGTITEM1     ,
                @old_MGTITEM2     ,
                @old_MGTITEM3
    END
    /* 수정이면 입력삭제테이블서 내용조회..    */
    ELSE IF (@g_state = 'UPDATE') BEGIN
        fetch sel_cur into
                @new_FIS_DTE      ,
                @new_HOSPI        ,
                @new_ACCT_CD      ,
                @new_D_MONY       ,
                @new_C_MONY       ,
                @new_MGTITEM1     ,
                @new_MGTITEM2     ,
                @new_MGTITEM3     ,
                @old_FIS_DTE      ,
                @old_HOSPI        ,
                @old_ACCT_CD      ,
                @old_D_MONY       ,
                @old_C_MONY       ,
                @old_MGTITEM1     ,
                @old_MGTITEM2     ,
                @old_MGTITEM3
    END

    /* 입력된 건수만큼 처리한다 */
    WHILE @@sqlstatus = 0 BEGIN
        IF (ISNULL(@old_FIS_DTE , '**') != ISNULL(@new_FIS_DTE , '**')) or
           (ISNULL(@old_ACCT_CD , '**') != ISNULL(@new_ACCT_CD , '**')) or
           (ISNULL(@old_HOSPI   , '**') != ISNULL(@new_HOSPI   , '**')) or
           (ISNULL(@old_D_MONY  ,   0)  != ISNULL(@new_D_MONY  ,    0)) or
           (ISNULL(@old_C_MONY  ,   0)  != ISNULL(@new_C_MONY  ,    0)) or
           (ISNULL(@old_MGTITEM1, '**') != ISNULL(@new_MGTITEM1, '**')) or
           (ISNULL(@old_MGTITEM2, '**') != ISNULL(@new_MGTITEM2, '**')) or
           (ISNULL(@old_MGTITEM3, '**') != ISNULL(@new_MGTITEM3, '**')) BEGIN

            /* Null로 입력되는걸 방지하기 위함.. JJY */
            SELECT @old_MGTITEM1 = ISNULL(RTRIM(@old_MGTITEM1),'**')
            SELECT @old_MGTITEM2 = ISNULL(RTRIM(@old_MGTITEM2),'**')
            SELECT @old_MGTITEM3 = ISNULL(RTRIM(@old_MGTITEM3),'**')
            SELECT @new_MGTITEM1 = ISNULL(RTRIM(@new_MGTITEM1),'**')
            SELECT @new_MGTITEM2 = ISNULL(RTRIM(@new_MGTITEM2),'**')
            SELECT @new_MGTITEM3 = ISNULL(RTRIM(@new_MGTITEM3),'**')

            /* 계정일별요약, 월별요약 프로시저 호출 */
            EXEC @iRET_STATUS = GCMDSUMT_PROC  @g_state     ,
                                               @old_FIS_DTE ,
                                               @old_ACCT_CD ,
                                               @old_HOSPI   ,
                                               @old_D_MONY  ,
                                               @old_C_MONY  ,
                                               @old_MGTITEM1,
                                               @old_MGTITEM2,
                                               @old_MGTITEM3,
                                               @new_FIS_DTE ,
                                               @new_ACCT_CD ,
                                               @new_HOSPI   ,
                                               @new_D_MONY  ,
                                               @new_C_MONY  ,
                                               @new_MGTITEM1,
                                               @new_MGTITEM2,
                                               @new_MGTITEM3,
                                               @oRETMSG  out




            /* 프로시져 에러 체크 */
            IF @iRET_STATUS <> 0 BEGIN
                SELECT @iERROR = 30000 + @iRET_STATUS
                ROLLBACK TRIGGER WITH RAISERROR @iERROR @oRETMSG
            END

        END

        /*  입력이면 입력테이블서 내용조회..    */
        IF (@g_state = 'INSERT') BEGIN
            fetch sel_cur into
                @new_FIS_DTE      ,
                @new_HOSPI        ,
                @new_ACCT_CD      ,
                @new_D_MONY       ,
                @new_C_MONY       ,
                @new_MGTITEM1     ,
                @new_MGTITEM2     ,
                @new_MGTITEM3
        END
        /* 삭제이면 삭제테이블서 내용조회..    */
        ELSE IF (@g_state = 'DELETE') BEGIN
            fetch sel_cur into
                @old_FIS_DTE      ,
                @old_HOSPI        ,
                @old_ACCT_CD      ,
                @old_D_MONY       ,
                @old_C_MONY       ,
                @old_MGTITEM1     ,
                @old_MGTITEM2     ,
                @old_MGTITEM3
        END
        /* 수정이면 입력삭제테이블서 내용조회..    */
        ELSE IF (@g_state = 'UPDATE') BEGIN
            fetch sel_cur into
                @new_FIS_DTE      ,
                @new_HOSPI        ,
                @new_ACCT_CD      ,
                @new_D_MONY       ,
                @new_C_MONY       ,
                @new_MGTITEM1     ,
                @new_MGTITEM2     ,
                @new_MGTITEM3     ,
                @old_FIS_DTE      ,
                @old_HOSPI        ,
                @old_ACCT_CD      ,
                @old_D_MONY       ,
                @old_C_MONY       ,
                @old_MGTITEM1     ,
                @old_MGTITEM2     ,
                @old_MGTITEM3
        END
    END

    /* Cursor Close */
    close sel_cur

    /* Cusor Deallocate */
    deallocate cursor sel_cur

    RETURN
GO
