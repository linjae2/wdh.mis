/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : GCSLIPFT_IMSI_PROC                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Sep  8 2005  8:48PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : GCSLIPFT_IMSI_PROC                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'GCSLIPFT_IMSI_PROC')
begin
    DROP procedure GCSLIPFT_IMSI_PROC
end
go

CREATE PROCEDURE GCSLIPFT_IMSI_PROC
AS
/*
    자금관련 전표가 대체로 발생되면서
    자금수지일보 데이터에 반영되지 않은 자료를 일괄로 처리하기위한 프로시져..
*/
    DECLARE
        @g_state            VARCHAR(10)    ,
        @g_oldsvg_trs_cd    VARCHAR(5)     ,
        @g_newsvg_trs_cd    VARCHAR(5)     ,

        @g_old_cnt          INT            ,
        @g_new_cnt          INT            ,
        @iRET_STATUS        INT            ,    /* 프로시져호출상태값   */
        @iERROR             INT         ,    /* SQL ErrorCode        */
        @iKEY           VARCHAR(100)   ,    /* 프린트키값           */
        @oRETMSG            VARCHAR(300)        /* 예산처리메세지       */

    DECLARE
        @new_REGDTE         VARCHAR(10)    ,
        @new_SLP_CD         VARCHAR(2)     ,
        @new_SEQNO          VARCHAR(3)     ,
        @new_ROWNO          NUMERIC(3,0)   ,
        @new_FIS_DTE        VARCHAR(8)     ,
        @new_HOSPI          VARCHAR(1)     ,
        @new_VALID          VARCHAR(1)   ,
        @new_OCC_DTE        VARCHAR(10)    ,
        @new_REG_USR        VARCHAR(5)     ,
        @new_UPDT_DTE       VARCHAR(10)    ,
        @new_UPDTPS         VARCHAR(5)     ,
        @new_DEPT_CD        VARCHAR(5)     ,
        @new_COST_UNT   VARCHAR(5)   ,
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
        @new_VENDOR         VARCHAR(20) ,
        @new_BNK_CD         VARCHAR(2)     ,
        @new_ACCNO          VARCHAR(22)    ,
        @new_MGTNO          VARCHAR(9)     ,
        @new_BIL_CD         VARCHAR(1)     ,
        @new_BIL_NO         VARCHAR(20)    ,
        @new_CUR_CD     VARCHAR(2)     ,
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
        @new_BUD_SEQNO NUMERIC(5, 0)

    /* 입력값 변수 */
    DECLARE
        @old_REGDTE         VARCHAR(10)    ,
        @old_SLP_CD         VARCHAR(2)     ,
        @old_SEQNO          VARCHAR(3)     ,
        @old_ROWNO          NUMERIC(3,0)   ,
        @old_FIS_DTE        VARCHAR(8)     ,
    @old_HOSPI          VARCHAR(1)     ,
        @old_VALID          VARCHAR(1)     ,
        @old_OCC_DTE        VARCHAR(10)    ,
        @old_REG_USR        VARCHAR(5)     ,
        @old_UPDT_DTE       VARCHAR(10) ,
        @old_UPDTPS         VARCHAR(5)     ,
        @old_DEPT_CD        VARCHAR(5)     ,
        @old_COST_UNT       VARCHAR(5)     ,
        @old_FUNDS_KND_CD   VARCHAR(2)     ,
        @old_ACCT_CD        VARCHAR(9)     ,
        @old_D_MONY       NUMERIC(16, 2) ,
        @old_C_MONY    NUMERIC(16, 2) ,
        @old_FUNDS_CD       VARCHAR(9)     ,
        @old_BUD_AGRE_NO    VARCHAR(12)    ,
        @old_DET_REQ_NO     VARCHAR(25)    ,
        @old_RPLC_SLPNO     VARCHAR(13)    ,
        @old_SLP_ACT_CD     VARCHAR(2)     ,
        @old_TITLE          VARCHAR(100)   ,
        @old_VENDOR         VARCHAR(20)    ,
        @old_BNK_CD         VARCHAR(2)     ,
        @old_ACCNO          VARCHAR(22)    ,
        @old_MGTNO   VARCHAR(9)     ,
        @old_BIL_CD         VARCHAR(1)     ,
       @old_BIL_NO         VARCHAR(20)    ,
        @old_CUR_CD         VARCHAR(2)     ,
        @old_EXC_RAT        NUMERIC(9, 4)  ,
        @old_SDTE           VARCHAR(10)    ,
        @old_EDTE           VARCHAR(10)    ,
        @old_COMMENTS       VARCHAR(200)   ,
        @old_SVG_TRS_CD     VARCHAR(2)     ,
        @old_MGTITEM1       VARCHAR(22)    ,
        @old_MGTITEM2       VARCHAR(22)    ,
        @old_MGTITEM3       VARCHAR(22)    ,
        @old_EXCG_DTE       VARCHAR(8)     ,
        @old_CHECK_NO       VARCHAR(8)     ,
        @old_BUD_SEQNO      NUMERIC(5, 0)

--GCSLIPFT_IMSI_PROC

        declare sel_cur cursor for
        SELECT REGDTE         ,              '1' AS  SLP_CD  ,               SEQNO          ,
               ROWNO          ,              FIS_DTE        ,               HOSPI          ,
               VALID          ,               OCC_DTE        ,               REG_USR        ,
               UPDT_DTE       ,               UPDTPS         ,               DEPT_CD        ,
          COST_UNT       ,               FUNDS_KND_CD   ,               ACCT_CD        ,
               D_MONY         ,               C_MONY         ,               FUNDS_CD       ,
               BUD_AGRE_NO    ,               DET_REQ_NO     ,     RPLC_SLPNO     ,
               SLP_ACT_CD     ,               TITLE          ,               VENDOR         ,
--               'H' AS BNK_CD         ,        '001' AS       ACCNO          ,               '00001' as MGTNO          ,
               BNK_CD         ,               ACCNO          ,               MGTNO          ,
               BIL_CD         ,               BIL_NO         ,               CUR_CD         ,
               EXC_RAT        ,               SDTE           ,               EDTE        ,
               COMMENTS       ,               SVG_TRS_CD     ,               MGTITEM1       ,
--               'H' as MGTITEM2       ,        '001' as     MGTITEM3       ,               EXCG_DTE       ,
               MGTITEM2       ,    MGTITEM3       ,               EXCG_DTE       ,
               CHECK_NO       ,               BUD_SEQNO
          FROM GCSLIPFT--GCPSLPFT
         WHERE SLP_CD = '3'
           AND ACCT_CD = '12140'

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
                @new_BIL_CD   ,
                @new_BIL_NO       ,
                @new_CUR_CD       ,
                @new_EXC_RAT      ,
                @new_SDTE         ,
                @new_EDTE         ,
                @new_COMMENTS     ,
                @new_SVG_TRS_CD,
                @new_MGTITEM1     ,
                @new_MGTITEM2     ,
                @new_MGTITEM3     ,
                @new_EXCG_DTE     ,
                @new_CHECK_NO     ,
                @new_BUD_SEQNO

    WHILE @@sqlstatus = 0 BEGIN

    /* 예금처리구분 설정하기 */
            -- 예금처리구분코드가 없으면
            IF ISNULL(@old_SVG_TRS_CD, '') = '' BEGIN
                -- 수입전표이면.
                IF @old_SLP_CD = '1'
                    SELECT @g_oldsvg_trs_cd = '0' -- 예금처리구분을 '불입'으로 한다.
                -- 지출이나 자동지출전표이면
                ELSE IF @old_SLP_CD in ('2','5')
                    SELECT @g_oldsvg_trs_cd = '1' -- 예금처리구분을 '인출'로 한다.
                ELSE IF  @old_SLP_CD = '3' BEGIN
                      IF @old_D_MONY > 0
                            SELECT @g_oldsvg_trs_cd = '0'
                        ELSE
                            SELECT @g_oldsvg_trs_cd = '1'
                    END

            END
            ELSE
     -- 기존 예금처리구분코드가 있으면 기존값을 가져온다.
                SELECT @g_oldsvg_trs_cd = @old_SVG_TRS_CD

            /* 예금처리구분 설정하기 */
            IF ISNULL(@new_SVG_TRS_CD, '') = '' BEGIN
                IF @new_SLP_CD = '1'
             SELECT @g_newsvg_trs_cd = '0'
                ELSE IF  @new_SLP_CD in ('2','5')
                    SELECT @g_newsvg_trs_cd = '1'
                ELSE IF  @new_SLP_CD = '3' BEGIN
                    IF @new_D_MONY > 0
    SELECT @g_newsvg_trs_cd = '0'
                        ELSE
                            SELECT @g_newsvg_trs_cd = '1'
                    END

            END
            ELSE
                SELECT @g_newsvg_trs_cd = @new_SVG_TRS_CD


            /* 예금거래내역 생성 프로시져 호출  */
            EXEC @iRET_STATUS = GCSLIPFT_PROC 'INSERT'          ,
                                              @old_FIS_DTE      ,
                                              @old_SLP_CD       ,
                        @old_BIL_NO       ,
                                              @old_ROWNO        ,
                                              @old_ACCT_CD      ,
                                              @old_FUNDS_KND_CD ,
                                 @old_BNK_CD       ,
                                              @old_ACCNO        ,
                                              @old_MGTNO        ,
                                              @g_oldsvg_trs_cd  ,
                                          @old_REG_USR      ,
                                              @old_REGDTE       ,
                                              @old_D_MONY       ,
                                              @old_C_MONY   ,
                                              @old_SDTE         ,
                                              @old_EDTE         ,
                                              @old_COMMENTS     ,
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

            fetch sel_cur into
                    @new_REGDTE       ,
                    @new_SLP_CD       ,
                    @new_SEQNO    ,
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
                    @new_MGTNO,
                    @new_BIL_CD       ,
                    @new_BIL_NO       ,
                    @new_CUR_CD       ,
                    @new_EXC_RAT      ,
                    @new_SDTE         ,
                    @new_EDTE         ,
                    @new_COMMENTS     ,
                    @new_SVG_TRS_CD ,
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

    RETURN

