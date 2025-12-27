/*****************************************************************************/
/*  PROCEDURE 명 :   집계테이블 재생성.                                      */
/*  DB 명        :   mis                                                     */
/*  Procedure ID :   GSSLIPFT_REPAIRE_PROC                                   */
/*  내    용     :   계정별, 일계, 월계를 재생성                             */
/*  개발일자     :   2005.10                                                 */
/*  개 발 자     :                                                           */
/*****************************************************************************/
/*
    SELECT * INTO GCMNDABT_REPAIRE_BAK FROM GCMNDABT WHERE 1=0

    SELECT * INTO GCSSSDYT_REPAIRE_BAK FROM GCSSSDYT WHERE 1=0

    SELECT * INTO GCSSSMNT_REPAIRE_BAK FROM GCSSSMNT WHERE 1=0


    SELECT * FROM GCMNDABT_REPAIRE_BAK

    SELECT * FROM GCSSSDYT_REPAIRE_BAK

    SELECT * FROM GCSSSMNT_REPAIRE_BAK

*/
/* 이미 존재하는 프로시져이면 삭제한다. */
IF EXISTS
  ( select 1
     from sysobjects
    where type = 'P'
      and name = 'GSSLIPFT_REPAIRE_PROC')
BEGIN
    DROP PROC GSSLIPFT_REPAIRE_PROC
END
GO

CREATE PROCEDURE GSSLIPFT_REPAIRE_PROC
               (  @workYYYYMM       VARCHAR(6) )
AS
BEGIN

    /* 변수선언 */
    DECLARE
        @g_newsvg_trs_cd    VARCHAR(5)     ,
        @g_new_cnt          INT            ,
        @iRET_STATUS        INT            ,    /* 프로시져호출상태값   */
        @iERROR             INT            ,    /* SQL ErrorCode        */
        @iKEY               VARCHAR(100)   ,    /* 프린트키값           */
        @oRETMSG            VARCHAR(300)        /* 예산처리메세지       */

    /* 입력값 변수 */
    DECLARE
        @new_REGDTE         VARCHAR(10)    ,
        @new_SLP_CD         VARCHAR(2)     ,
        @new_SEQNO          VARCHAR(3)     ,
        @new_ROWNO          NUMERIC(3,0)   ,
        @new_FIS_DTE        VARCHAR(8)     ,
        @new_HOSPI          VARCHAR(1)     ,
        @new_VALID          VARCHAR(1)     ,
        @new_OCC_DTE        VARCHAR(10)    ,
        @new_REG_USR        VARCHAR(5)     ,
        @new_UPDT_DTE       VARCHAR(10)    ,
        @new_UPDTPS         VARCHAR(5)     ,
        @new_DEPT_CD        VARCHAR(5)     ,
        @new_COST_UNT       VARCHAR(5)     ,
        @new_FUNDS_KND_CD   VARCHAR(2)     ,
        @new_ACCT_CD        VARCHAR(9)     ,
        @new_D_MONY         NUMERIC(16, 2) ,
        @new_C_MONY         NUMERIC(16, 2) ,
        @new_FUNDS_CD       VARCHAR(9)     ,
        @new_BUD_AGRE_NO    VARCHAR(12)    ,
        @new_DET_REQ_NO     VARCHAR(25)    ,
        @new_RPLC_SLPNO     VARCHAR(13)    ,
        @new_SLP_ACT_CD     VARCHAR(2)     ,
        @new_TITLE          VARCHAR(100)   ,
        @new_VENDOR         VARCHAR(20)    ,
        @new_BNK_CD         VARCHAR(2)     ,
        @new_ACCNO          VARCHAR(22)    ,
        @new_MGTNO          VARCHAR(9)     ,
        @new_BIL_CD         VARCHAR(1)     ,
        @new_BIL_NO         VARCHAR(20)    ,
        @new_CUR_CD         VARCHAR(2)     ,
        @new_EXC_RAT        NUMERIC(9, 4)  ,
        @new_SDTE           VARCHAR(10)    ,
        @new_EDTE           VARCHAR(10)    ,
        @new_COMMENTS       VARCHAR(200)   ,
        @new_SVG_TRS_CD     VARCHAR(2)     ,
        @new_MGTITEM1       VARCHAR(22)    ,
        @new_MGTITEM2       VARCHAR(22)    ,
        @new_MGTITEM3       VARCHAR(22)    ,
        @new_EXCG_DTE       VARCHAR(8)     ,
        @new_CHECK_NO       VARCHAR(8)     ,
        @new_BUD_SEQNO      NUMERIC(5, 0)

    -- 처리대상건을 모두 지운다.

    --DELETE FROM GCMNDABT_REPAIRE_BAK
    DELETE FROM GCSSSDYT_REPAIRE_BAK
    DELETE FROM GCSSSMNT_REPAIRE_BAK

    INSERT INTO GCMNDABT_REPAIRE_BAK
    SELECT * FROM GCMNDABT WHERE FIS_DTE LIKE @workYYYYMM + '%'

    INSERT INTO GCSSSDYT_REPAIRE_BAK
    SELECT * FROM GCSSSDYT WHERE FIS_DTE LIKE @workYYYYMM + '%'

    INSERT INTO GCSSSMNT_REPAIRE_BAK
    SELECT * FROM GCSSSMNT WHERE FIS_YR = SUBSTRING(@workYYYYMM,1,4) AND FIS_MONTH = SUBSTRING(@workYYYYMM,5,2)

    --DELETE FROM GCMNDABT WHERE FIS_DTE LIKE @workYYYYMM + '%'
    DELETE FROM GCSSSDYT WHERE FIS_DTE LIKE @workYYYYMM + '%'
    DELETE FROM GCSSSMNT WHERE FIS_YR = SUBSTRING(@workYYYYMM,1,4) AND FIS_MONTH = SUBSTRING(@workYYYYMM,5,2)

    /* Variable Initialize */
    SELECT @g_newsvg_trs_cd   = ''
    SELECT @g_new_cnt         = 0

    SELECT @iRET_STATUS       = 0
    SELECT @iERROR            = 0
    SELECT @iKEY              = ''
    SELECT @oRETMSG           = ''

    /* Insert Value */
    SELECT @new_REGDTE        = ''
    SELECT @new_SLP_CD        = ''
    SELECT @new_SEQNO         = ''
    SELECT @new_ROWNO         = 0
    SELECT @new_FIS_DTE       = ''
    SELECT @new_HOSPI         = ''
    SELECT @new_VALID         = ''
    SELECT @new_OCC_DTE       = ''
    SELECT @new_REG_USR       = ''
    SELECT @new_UPDT_DTE      = ''
    SELECT @new_UPDTPS        = ''
    SELECT @new_DEPT_CD       = ''
    SELECT @new_COST_UNT      = ''
    SELECT @new_FUNDS_KND_CD  = ''
    SELECT @new_ACCT_CD       = ''
    SELECT @new_D_MONY        = 0
    SELECT @new_C_MONY        = 0
    SELECT @new_FUNDS_CD      = ''
    SELECT @new_BUD_AGRE_NO   = ''
    SELECT @new_DET_REQ_NO    = ''
    SELECT @new_RPLC_SLPNO    = ''
    SELECT @new_SLP_ACT_CD    = ''
    SELECT @new_TITLE         = ''
    SELECT @new_VENDOR        = ''
    SELECT @new_BNK_CD        = ''
    SELECT @new_ACCNO         = ''
    SELECT @new_MGTNO         = ''
    SELECT @new_BIL_CD        = ''
    SELECT @new_BIL_NO        = ''
    SELECT @new_CUR_CD        = ''
    SELECT @new_EXC_RAT       = 0
    SELECT @new_SDTE          = ''
    SELECT @new_EDTE          = ''
    SELECT @new_COMMENTS      = ''
    SELECT @new_SVG_TRS_CD    = ''
    SELECT @new_MGTITEM1      = ''
    SELECT @new_MGTITEM2      = ''
    SELECT @new_MGTITEM3      = ''
    SELECT @new_EXCG_DTE      = ''
    SELECT @new_CHECK_NO      = ''
    SELECT @new_BUD_SEQNO     = 0


        declare sel_cur cursor for

        /* 입력된 값 가져오기 */
        SELECT REGDTE         ,
               SLP_CD         ,
               SEQNO          ,
               ROWNO          ,
               FIS_DTE        ,
               HOSPI          ,
               VALID          ,
               OCC_DTE        ,
               REG_USR        ,
               UPDT_DTE       ,
               UPDTPS         ,
               DEPT_CD        ,
               COST_UNT       ,
               FUNDS_KND_CD   ,
               ACCT_CD        ,
               D_MONY         ,
               C_MONY         ,
               FUNDS_CD       ,
               BUD_AGRE_NO    ,
               DET_REQ_NO     ,
               RPLC_SLPNO     ,
               SLP_ACT_CD     ,
               TITLE          ,
               VENDOR         ,
               BNK_CD         ,
               ACCNO          ,
               MGTNO          ,
               BIL_CD         ,
               BIL_NO         ,
               CUR_CD         ,
               EXC_RAT        ,
               SDTE           ,
               EDTE           ,
               COMMENTS       ,
               SVG_TRS_CD     ,
               MGTITEM1       ,
               MGTITEM2       ,
               MGTITEM3       ,
               EXCG_DTE       ,
               CHECK_NO       ,
               BUD_SEQNO
          FROM GCSLIPFT
         WHERE FIS_DTE LIKE @workYYYYMM + '%'
           AND SLP_ACT_CD >= '7'
         ORDER BY FIS_DTE, SLP_CD, BIL_NO, ROWNO

    /* Open Cursor */
    open sel_cur

        fetch sel_cur into
                @new_REGDTE       ,
                @new_SLP_CD       ,
                @new_SEQNO        ,
                @new_ROWNO        ,
                @new_FIS_DTE      ,
                @new_HOSPI        ,
                @new_VALID        ,
                @new_OCC_DTE      ,
                @new_REG_USR      ,
                @new_UPDT_DTE     ,
                @new_UPDTPS       ,
                @new_DEPT_CD      ,
                @new_COST_UNT     ,
                @new_FUNDS_KND_CD ,
                @new_ACCT_CD      ,
                @new_D_MONY       ,
                @new_C_MONY       ,
                @new_FUNDS_CD     ,
                @new_BUD_AGRE_NO  ,
                @new_DET_REQ_NO   ,
                @new_RPLC_SLPNO   ,
                @new_SLP_ACT_CD   ,
                @new_TITLE        ,
                @new_VENDOR       ,
                @new_BNK_CD       ,
                @new_ACCNO        ,
                @new_MGTNO        ,
                @new_BIL_CD       ,
                @new_BIL_NO       ,
                @new_CUR_CD       ,
                @new_EXC_RAT      ,
                @new_SDTE         ,
                @new_EDTE         ,
                @new_COMMENTS     ,
                @new_SVG_TRS_CD   ,
                @new_MGTITEM1     ,
                @new_MGTITEM2     ,
                @new_MGTITEM3     ,
                @new_EXCG_DTE     ,
                @new_CHECK_NO     ,
                @new_BUD_SEQNO

    /* 입력된 건수만큼 처리한다 */
    WHILE @@sqlstatus = 0 BEGIN


            /* Null로 입력되는걸 방지하기 위함.. JJY */
            SELECT @new_MGTITEM1 = ISNULL(@new_MGTITEM1,'**')
            SELECT @new_MGTITEM2 = ISNULL(@new_MGTITEM2,'**')
            SELECT @new_MGTITEM3 = ISNULL(@new_MGTITEM3,'**')


            /* 계정일별요약, 월별요약 프로시저 호출 */
            EXEC @iRET_STATUS = GCSSSMNT_PROC  'INSERT'     ,
                                               '' ,
                                               '' ,
                                               ''   ,
                                               0  ,
                                               0  ,
                                               '',
                                               '',
                                               '',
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

/*
            IF ISNULL(@new_SVG_TRS_CD, '') = '' BEGIN
                IF @new_SLP_CD = '1'
                    SELECT @g_newsvg_trs_cd = '0'
                ELSE IF  @new_SLP_CD in ('2','5')
                    SELECT @g_newsvg_trs_cd = '1'
            END
            ELSE
                SELECT @g_newsvg_trs_cd = @new_SVG_TRS_CD


            EXEC @iRET_STATUS = GCSLIPFT_PROC 'UPDATE'          ,
                                              @new_FIS_DTE      ,
                                              @new_SLP_CD       ,
                                              @new_BIL_NO       ,
                                              @new_ROWNO        ,
                                              @new_ACCT_CD      ,
                                              @new_FUNDS_KND_CD ,
                                              @new_BNK_CD       ,
                                              @new_ACCNO        ,
                                              @new_MGTNO        ,
                                              @g_newsvg_trs_cd  ,
                                              @new_REG_USR      ,
                                              @new_REGDTE       ,
                                              @new_D_MONY       ,
                                              @new_C_MONY       ,
                                              @new_SDTE         ,
                                              @new_EDTE         ,
                                              @new_COMMENTS     ,
                                              @new_FIS_DTE      ,
                                              @new_SLP_CD       ,
                                              @new_BIL_NO       ,
                                              @new_ROWNO        ,
                                              @new_ACCT_CD      ,
                                              @new_FUNDS_KND_CD ,
                                              @new_BNK_CD       ,
                                              @new_ACCNO        ,
                                              @new_MGTNO        ,
                                              @g_newsvg_trs_cd  ,
                                              @new_REG_USR      ,
                                              @new_REGDTE       ,
                                              @new_D_MONY       ,
                                              @new_C_MONY       ,
                                              @new_SDTE         ,
                                              @new_EDTE         ,
                                              @new_COMMENTS     ,
                                              @oRETMSG out

            -- 프로시져 에러 체크
            IF @iRET_STATUS <> 0 BEGIN
                SELECT @iERROR = 30000 + @iRET_STATUS
                ROLLBACK TRIGGER WITH RAISERROR @iERROR @oRETMSG
            END
*/

        IF RTRIM(@new_FIS_DTE) IS NOT NULL AND
           RTRIM(@new_FUNDS_CD) IS NOT NULL AND
           ((ISNULL(@new_D_MONY,0) + ISNULL(@new_C_MONY,0)) > 0 ) BEGIN

            EXEC @iRET_STATUS = GCMNDABT_PROC 'INSERT'      ,
                                              ''  ,
                                              @new_FIS_DTE  ,
                                              '' ,
                                              @new_FUNDS_CD ,
                                              0   ,
                                              0   ,
                                              @new_D_MONY   ,
                                              @new_C_MONY   ,
                                              @oRETMSG out
            -- 프로시져 에러 체크
            IF @iRET_STATUS <> 0 BEGIN
                SELECT @iERROR = 30000 + @iRET_STATUS
                ROLLBACK TRIGGER WITH RAISERROR @iERROR @oRETMSG
            END
        END


        /*  입력이면 입력테이블서 내용조회..    */
        fetch sel_cur into
                @new_REGDTE       ,
                @new_SLP_CD       ,
                @new_SEQNO        ,
                @new_ROWNO        ,
                @new_FIS_DTE      ,
                @new_HOSPI        ,
                @new_VALID        ,
                @new_OCC_DTE      ,
                @new_REG_USR      ,
                @new_UPDT_DTE     ,
                @new_UPDTPS       ,
                @new_DEPT_CD      ,
                @new_COST_UNT     ,
                @new_FUNDS_KND_CD ,
                @new_ACCT_CD      ,
                @new_D_MONY       ,
                @new_C_MONY       ,
                @new_FUNDS_CD     ,
                @new_BUD_AGRE_NO  ,
                @new_DET_REQ_NO   ,
                @new_RPLC_SLPNO   ,
                @new_SLP_ACT_CD   ,
                @new_TITLE        ,
                @new_VENDOR       ,
                @new_BNK_CD       ,
                @new_ACCNO        ,
                @new_MGTNO        ,
                @new_BIL_CD       ,
                @new_BIL_NO       ,
                @new_CUR_CD       ,
                @new_EXC_RAT      ,
                @new_SDTE         ,
                @new_EDTE         ,
                @new_COMMENTS     ,
                @new_SVG_TRS_CD   ,
                @new_MGTITEM1     ,
                @new_MGTITEM2     ,
                @new_MGTITEM3     ,
                @new_EXCG_DTE     ,
                @new_CHECK_NO     ,
                @new_BUD_SEQNO

    END

    /* Cursor Close */
    close sel_cur

    /* Cusor Deallocate */
    deallocate cursor sel_cur

END
GO




--EXEC GSSLIPFT_REPAIRE_PROC '200510'

--EXEC GSSLIPFT_REPAIRECHK_PROC '200510'

--EXEC GSSLIPFT_REPAIRE_ROLLBACK_PROC '200510'


