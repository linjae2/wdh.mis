/*****************************************************************************/
/*  TRIGGER 명   :   전표입력/수정/삭제 트리거                               */
/*  DB 명        :   mis                                                     */
/*  Procedure ID :   GCSLIPFT_CHANGES                                        */
/*  내    용     :   전표입력/수정/삭제시 계정별일별월별요약,예금거래내역처리*/
/*  개발일자     :   2004.06                                                 */
/*  개 발 자     :                                                           */
/*****************************************************************************/

/* 이미 존재하는 트리거이면 삭제한다. */
IF EXISTS
  ( select 1
     from sysobjects
    where type = 'TR'
      and name = 'GCSLIPFT_CHANGES')
BEGIN
    DROP TRIGGER GCSLIPFT_CHANGES
END
GO

CREATE TRIGGER GCSLIPFT_CHANGES ON GCSLIPFT FOR INSERT, UPDATE, DELETE
AS
    /* 변수선언 */
    DECLARE
        @g_state            VARCHAR(10)    ,
        @g_oldsvg_trs_cd    VARCHAR(5)     ,
        @g_newsvg_trs_cd    VARCHAR(5)     ,
        @g_old_cnt          INT            ,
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
        @old_UPDT_DTE       VARCHAR(10)    ,
        @old_UPDTPS         VARCHAR(5)     ,
        @old_DEPT_CD        VARCHAR(5)     ,
        @old_COST_UNT       VARCHAR(5)     ,
        @old_FUNDS_KND_CD   VARCHAR(2)     ,
        @old_ACCT_CD        VARCHAR(9)     ,
        @old_D_MONY         NUMERIC(16, 2) ,
        @old_C_MONY         NUMERIC(16, 2) ,
        @old_FUNDS_CD       VARCHAR(9)     ,
        @old_BUD_AGRE_NO    VARCHAR(12)    ,
        @old_DET_REQ_NO     VARCHAR(25)    ,
        @old_RPLC_SLPNO     VARCHAR(13)    ,
        @old_SLP_ACT_CD     VARCHAR(2)     ,
        @old_TITLE          VARCHAR(100)   ,
        @old_VENDOR         VARCHAR(20)    ,
        @old_BNK_CD         VARCHAR(2)     ,
        @old_ACCNO          VARCHAR(22)    ,
        @old_MGTNO          VARCHAR(9)     ,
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

    /* Variable Initialize */
    SELECT @g_state           = ''
    SELECT @g_oldsvg_trs_cd   = ''
    SELECT @g_newsvg_trs_cd   = ''
    SELECT @g_old_cnt         = 0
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
    /* Delete Value */
    SELECT @old_REGDTE        = ''
    SELECT @old_SLP_CD        = ''
    SELECT @old_SEQNO         = ''
    SELECT @old_ROWNO         = 0
    SELECT @old_FIS_DTE       = ''
    SELECT @old_HOSPI         = ''
    SELECT @old_VALID         = ''
    SELECT @old_OCC_DTE       = ''
    SELECT @old_REG_USR       = ''
    SELECT @old_UPDT_DTE      = ''
    SELECT @old_UPDTPS        = ''
    SELECT @old_DEPT_CD       = ''
    SELECT @old_COST_UNT      = ''
    SELECT @old_FUNDS_KND_CD  = ''
    SELECT @old_ACCT_CD       = ''
    SELECT @old_D_MONY        = 0
    SELECT @old_C_MONY        = 0
    SELECT @old_FUNDS_CD      = ''
    SELECT @old_BUD_AGRE_NO   = ''
    SELECT @old_DET_REQ_NO    = ''
    SELECT @old_RPLC_SLPNO    = ''
    SELECT @old_SLP_ACT_CD    = ''
    SELECT @old_TITLE         = ''
    SELECT @old_VENDOR        = ''
    SELECT @old_BNK_CD        = ''
    SELECT @old_ACCNO         = ''
    SELECT @old_MGTNO         = ''
    SELECT @old_BIL_CD        = ''
    SELECT @old_BIL_NO        = ''
    SELECT @old_CUR_CD        = ''
    SELECT @old_EXC_RAT       = 0
    SELECT @old_SDTE          = ''
    SELECT @old_EDTE          = ''
    SELECT @old_COMMENTS      = ''
    SELECT @old_SVG_TRS_CD    = ''
    SELECT @old_MGTITEM1      = ''
    SELECT @old_MGTITEM2      = ''
    SELECT @old_MGTITEM3      = ''
    SELECT @old_EXCG_DTE      = ''
    SELECT @old_CHECK_NO      = ''
    SELECT @old_BUD_SEQNO     = 0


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
          FROM inserted

    END
    ELSE IF (@g_state = 'DELETE') BEGIN
        /* 입력된 건수만큼 처리하기 위하여 커서를 설정한다...일괄적으로 전표삭제를 할수도 있으므로 커서설정함...(04.23) */
        declare sel_cur cursor for

        /* 삭제된 값 가져오기 */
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
          FROM deleted

    END
    ELSE IF (@g_state = 'UPDATE') BEGIN
        /* 입력된 건수만큼 처리하기 위하여 커서를 설정한다...일괄적으로 전표삭제를 할수도 있으므로 커서설정함...(04.23) */
        declare sel_cur cursor for

        /* 수정시 수정전 값과 수정 후값 가져오기 */
        SELECT a.REGDTE         ,
               a.SLP_CD         ,
               a.SEQNO          ,
               a.ROWNO          ,
               a.FIS_DTE        ,
               a.HOSPI          ,
               a.VALID          ,
               a.OCC_DTE        ,
               a.REG_USR        ,
               a.UPDT_DTE       ,
               a.UPDTPS         ,
               a.DEPT_CD        ,
               a.COST_UNT       ,
               a.FUNDS_KND_CD   ,
               a.ACCT_CD        ,
               a.D_MONY         ,
               a.C_MONY         ,
               a.FUNDS_CD       ,
               a.BUD_AGRE_NO    ,
               a.DET_REQ_NO     ,
               a.RPLC_SLPNO     ,
               a.SLP_ACT_CD     ,
               a.TITLE          ,
               a.VENDOR         ,
               a.BNK_CD         ,
               a.ACCNO          ,
               a.MGTNO          ,
               a.BIL_CD         ,
               a.BIL_NO         ,
               a.CUR_CD         ,
               a.EXC_RAT        ,
               a.SDTE           ,
               a.EDTE           ,
               a.COMMENTS       ,
               a.SVG_TRS_CD     ,
               a.MGTITEM1       ,
               a.MGTITEM2       ,
               a.MGTITEM3       ,
               a.EXCG_DTE       ,
               a.CHECK_NO       ,
               a.BUD_SEQNO      ,
               b.REGDTE         ,
               b.SLP_CD         ,
               b.SEQNO          ,
               b.ROWNO          ,
               b.FIS_DTE        ,
               b.HOSPI          ,
               b.VALID          ,
               b.OCC_DTE        ,
               b.REG_USR        ,
               b.UPDT_DTE       ,
               b.UPDTPS         ,
               b.DEPT_CD        ,
               b.COST_UNT       ,
               b.FUNDS_KND_CD   ,
               b.ACCT_CD        ,
               b.D_MONY         ,
               b.C_MONY         ,
               b.FUNDS_CD       ,
               b.BUD_AGRE_NO    ,
               b.DET_REQ_NO     ,
               b.RPLC_SLPNO     ,
               b.SLP_ACT_CD     ,
               b.TITLE          ,
               b.VENDOR         ,
               b.BNK_CD         ,
               b.ACCNO          ,
               b.MGTNO          ,
               b.BIL_CD         ,
               b.BIL_NO         ,
               b.CUR_CD         ,
               b.EXC_RAT        ,
               b.SDTE           ,
               b.EDTE           ,
               b.COMMENTS       ,
               b.SVG_TRS_CD     ,
               b.MGTITEM1       ,
               b.MGTITEM2       ,
               b.MGTITEM3       ,
               b.EXCG_DTE       ,
               b.CHECK_NO       ,
               b.BUD_SEQNO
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
    /* 삭제이면 삭제테이블서 내용조회..    */
    ELSE IF (@g_state = 'DELETE') BEGIN
        fetch sel_cur into
                @old_REGDTE       ,
                @old_SLP_CD       ,
                @old_SEQNO        ,
                @old_ROWNO        ,
                @old_FIS_DTE      ,
                @old_HOSPI        ,
                @old_VALID        ,
                @old_OCC_DTE      ,
                @old_REG_USR      ,
                @old_UPDT_DTE     ,
                @old_UPDTPS       ,
                @old_DEPT_CD      ,
                @old_COST_UNT     ,
                @old_FUNDS_KND_CD ,
                @old_ACCT_CD      ,
                @old_D_MONY       ,
                @old_C_MONY       ,
                @old_FUNDS_CD     ,
                @old_BUD_AGRE_NO  ,
                @old_DET_REQ_NO   ,
                @old_RPLC_SLPNO   ,
                @old_SLP_ACT_CD   ,
                @old_TITLE        ,
                @old_VENDOR       ,
                @old_BNK_CD       ,
                @old_ACCNO        ,
                @old_MGTNO        ,
                @old_BIL_CD       ,
                @old_BIL_NO       ,
                @old_CUR_CD       ,
                @old_EXC_RAT      ,
                @old_SDTE         ,
                @old_EDTE         ,
                @old_COMMENTS     ,
                @old_SVG_TRS_CD   ,
                @old_MGTITEM1     ,
                @old_MGTITEM2     ,
                @old_MGTITEM3     ,
                @old_EXCG_DTE     ,
                @old_CHECK_NO     ,
                @old_BUD_SEQNO
    END
    /* 수정이면 입력삭제테이블서 내용조회..    */
    ELSE IF (@g_state = 'UPDATE') BEGIN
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
                @new_BUD_SEQNO    ,
                @old_REGDTE       ,
                @old_SLP_CD       ,
                @old_SEQNO        ,
                @old_ROWNO        ,
                @old_FIS_DTE      ,
                @old_HOSPI        ,
                @old_VALID        ,
                @old_OCC_DTE      ,
                @old_REG_USR      ,
                @old_UPDT_DTE     ,
                @old_UPDTPS       ,
                @old_DEPT_CD      ,
                @old_COST_UNT     ,
                @old_FUNDS_KND_CD ,
                @old_ACCT_CD      ,
                @old_D_MONY       ,
                @old_C_MONY       ,
                @old_FUNDS_CD     ,
                @old_BUD_AGRE_NO  ,
                @old_DET_REQ_NO   ,
                @old_RPLC_SLPNO   ,
                @old_SLP_ACT_CD   ,
                @old_TITLE        ,
                @old_VENDOR       ,
                @old_BNK_CD       ,
                @old_ACCNO        ,
                @old_MGTNO        ,
                @old_BIL_CD       ,
                @old_BIL_NO       ,
                @old_CUR_CD       ,
                @old_EXC_RAT      ,
                @old_SDTE         ,
                @old_EDTE         ,
                @old_COMMENTS     ,
                @old_SVG_TRS_CD   ,
                @old_MGTITEM1     ,
                @old_MGTITEM2     ,
                @old_MGTITEM3     ,
                @old_EXCG_DTE     ,
                @old_CHECK_NO     ,
                @old_BUD_SEQNO
    END

    /* 입력된 건수만큼 처리한다 */
    WHILE @@sqlstatus = 0 BEGIN
        IF (@g_state = 'UPDATE') or (@g_state = 'DELETE') BEGIN
            /* update, delete 시 history 테이블 insert */
            insert into GCSLIPHT
                    (   FIS_DTE,
                        SLP_CD,
                        SEQNO,
                        ROWNO,
                        UPDT_DTETM,
                        HOSPI,
                        VALID,
                        OCC_DTE,
                        REGDTE,
                        REG_USR,
                        UPDT_DTE,
                        UPDTPS,
                        DEPT_CD,
                        COST_UNT,
                        FUNDS_KND_CD,
                        ACCT_CD,
                        D_MONY,
                        C_MONY,
                        FUNDS_CD,
                        BUD_AGRE_NO,
                        DET_REQ_NO,
                        RPLC_SLPNO,
                        SLP_ACT_CD,
                        TITLE,
                        VENDOR,
                        BNK_CD,
                        ACCNO,
                        MGTNO,
                        BIL_CD,
                        BIL_NO,
                        CUR_CD,
                        EXC_RAT,
                        SDTE,
                        EDTE,
                        COMMENTS,
                        SVG_TRS_CD,
                        MGTITEM1,
                        MGTITEM2,
                        MGTITEM3
                    )
                 values
                    (  @old_FIS_DTE,
                       @old_SLP_CD,
                       @old_SEQNO,
                       @old_ROWNO,
                       GETDATE(),
                       @old_HOSPI,
                       @old_VALID,
                       @old_OCC_DTE,
                       @old_REGDTE,
                       @old_REG_USR,
                       @old_UPDT_DTE,
                       @new_UPDTPS,
                       @old_DEPT_CD,
                       @old_COST_UNT,
                       @old_FUNDS_KND_CD,
                       @old_ACCT_CD,
                       @old_D_MONY,
                       @old_C_MONY,
                       @old_FUNDS_CD,
                       @old_BUD_AGRE_NO,
                       @old_DET_REQ_NO,
                       @old_RPLC_SLPNO,
                       @old_SLP_ACT_CD,
                       @old_TITLE,
                       @old_VENDOR,
                       @old_BNK_CD,
                       @old_ACCNO,
                       @old_MGTNO,
                       @old_BIL_CD,
                       @old_BIL_NO,
                       @old_CUR_CD,
                       @old_EXC_RAT,
                       @old_SDTE,
                       @old_EDTE,
                       @old_COMMENTS,
                       @old_SVG_TRS_CD,
                       @old_MGTITEM1,
                       @old_MGTITEM2,
                       @old_MGTITEM3
                    )

            IF @@ERROR <> 0 BEGIN
                SELECT @iERROR = 50000 + @@ERROR
                ROLLBACK TRIGGER WITH RAISERROR @iERROR "GCSLIPFT_CHANGES : GCSLIPFT Insert Error"
            END
        END

        IF (ISNULL(@old_FIS_DTE , '**') != ISNULL(@new_FIS_DTE , '**')) or
           (ISNULL(@old_ACCT_CD , '**') != ISNULL(@new_ACCT_CD , '**')) or
           (ISNULL(@old_HOSPI   , '**') != ISNULL(@new_HOSPI   , '**')) or
           (ISNULL(@old_D_MONY  ,   0)  != ISNULL(@new_D_MONY  ,    0)) or
           (ISNULL(@old_C_MONY  ,   0)  != ISNULL(@new_C_MONY  ,    0)) or
           (ISNULL(@old_MGTITEM1, '**') != ISNULL(@new_MGTITEM1, '**')) or
           (ISNULL(@old_MGTITEM2, '**') != ISNULL(@new_MGTITEM2, '**')) or
           (ISNULL(@old_MGTITEM3, '**') != ISNULL(@new_MGTITEM3, '**')) BEGIN

            /* Null로 입력되는걸 방지하기 위함.. JJY */
            SELECT @old_MGTITEM1 = ISNULL(@old_MGTITEM1,'**')
            SELECT @old_MGTITEM2 = ISNULL(@old_MGTITEM2,'**')
            SELECT @old_MGTITEM3 = ISNULL(@old_MGTITEM3,'**')
            SELECT @new_MGTITEM1 = ISNULL(@new_MGTITEM1,'**')
            SELECT @new_MGTITEM2 = ISNULL(@new_MGTITEM2,'**')
            SELECT @new_MGTITEM3 = ISNULL(@new_MGTITEM3,'**')


            /* 계정일별요약, 월별요약 프로시저 호출 */
            EXEC @iRET_STATUS = GCSSSMNT_PROC  @g_state     ,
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

        IF (ISNULL(@old_FIS_DTE     , '**')  != ISNULL(@new_FIS_DTE     , '**') ) or
           (ISNULL(@old_SLP_CD      , '**')  != ISNULL(@new_SLP_CD      , '**') ) or
           (ISNULL(@old_BIL_NO      , '**')  != ISNULL(@new_BIL_NO      , '**') ) or
           (ISNULL(@old_ROWNO       ,   0 )  != ISNULL(@new_ROWNO       ,   0 ) ) or
           (ISNULL(@old_ACCT_CD     , '**')  != ISNULL(@new_ACCT_CD     , '**') ) or
           (ISNULL(@old_FUNDS_KND_CD, '**')  != ISNULL(@new_FUNDS_KND_CD, '**') ) or
           (ISNULL(@old_BNK_CD      , '**')  != ISNULL(@new_BNK_CD      , '**') ) or
           (ISNULL(@old_ACCNO       , '**')  != ISNULL(@new_ACCNO       , '**') ) or
           (ISNULL(@old_MGTNO       , '**')  != ISNULL(@new_MGTNO       , '**') ) or
           (ISNULL(@old_SVG_TRS_CD  , '**')  != ISNULL(@new_SVG_TRS_CD  , '**') ) or
           (ISNULL(@old_REG_USR     , '**')  != ISNULL(@new_REG_USR     , '**') ) or
           (ISNULL(@old_REGDTE      , '**')  != ISNULL(@new_REGDTE      , '**') ) or
           (ISNULL(@old_D_MONY      ,   0 )  != ISNULL(@new_D_MONY      ,   0 ) ) or
           (ISNULL(@old_C_MONY      ,   0 )  != ISNULL(@new_C_MONY      ,   0 ) ) or
           (ISNULL(@old_SDTE        , '**')  != ISNULL(@new_SDTE        , '**') ) or
           (ISNULL(@old_EDTE        , '**')  != ISNULL(@new_EDTE        , '**') ) or
           (ISNULL(@old_COMMENTS    , '**')  != ISNULL(@new_COMMENTS    , '**') ) BEGIN

            /* 예금처리구분 설정하기 */
            -- 예금처리구분코드가 없으면
            IF ISNULL(@old_SVG_TRS_CD, '') = ''BEGIN
                -- 수입전표이면.
                IF @old_SLP_CD = '1'
                    SELECT @g_oldsvg_trs_cd = '0' -- 예금처리구분을 '불입'으로 한다.
                -- 지출이나 자동지출전표이면
                ELSE IF @old_SLP_CD in ('2','5')
                    SELECT @g_oldsvg_trs_cd = '1' -- 예금처리구분을 '인출'로 한다.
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
            END
            ELSE
                SELECT @g_newsvg_trs_cd = @new_SVG_TRS_CD


            /* 예금거래내역 생성 프로시져 호출  */
            /*

            GCSLIPFT_PROC 에서 GCMSVTMT(예금거래관리)에 INSERT가 일어나며..
            GCMSVTMT_CHANGES 트리거에서 GCMSVDYT(예금거래일별요약)에 반영한다.

            GCMSVDYT <- 자금수지일보 출력시 참조하는 테이블임...

            */
            EXEC @iRET_STATUS = GCSLIPFT_PROC @g_state          ,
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
                                              @old_C_MONY       ,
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

            /* 프로시져 에러 체크 */
            IF @iRET_STATUS <> 0 BEGIN
                SELECT @iERROR = 30000 + @iRET_STATUS
                ROLLBACK TRIGGER WITH RAISERROR @iERROR @oRETMSG
            END
        END

        /* 자금수지일보 <- 월보관련인것 같음--;*/
        IF (ISNULL(@old_FIS_DTE  , '**') != ISNULL(@new_FIS_DTE  , '**')) or
           (ISNULL(@old_FUNDS_CD , '**') != ISNULL(@new_FUNDS_CD , '**')) or
           (ISNULL(@old_D_MONY   ,   0 ) != ISNULL(@new_D_MONY   ,   0 )) or
           (ISNULL(@old_C_MONY   ,   0 ) != ISNULL(@new_C_MONY   ,   0 )) BEGIN
            EXEC @iRET_STATUS = GCMNDABT_PROC @g_state      ,
                                              @old_FIS_DTE  ,
                                              @new_FIS_DTE  ,
                                              @old_FUNDS_CD ,
                                              @new_FUNDS_CD ,
                                              @old_D_MONY   ,
                                              @old_C_MONY   ,
                                              @new_D_MONY   ,
                                              @new_C_MONY   ,
                                              @oRETMSG out
            /* 프로시져 에러 체크 */
            IF @iRET_STATUS <> 0 BEGIN
                SELECT @iERROR = 30000 + @iRET_STATUS
                ROLLBACK TRIGGER WITH RAISERROR @iERROR @oRETMSG
            END
        END

        --// 신규로 전표 테이이블로 입력되는 자료에서 등록일자 전표구분, 일련번호로 가전표 테이블을 검사하여
        --// 11291 전도금계정이 포함되어있으면 수입결의서 처리 프로시져를 실행하지 않는다.
        IF NOT EXISTS (SELECT 1 FROM GCPSLPFT A
                        WHERE EXISTS (
                              SELECT 1 FROM inserted B
                               WHERE B.REGDTE = A.REGDTE
                                 AND B.SLP_CD = A.SLP_CD
                                 AND B.SEQNO = A.SEQNO)
                          AND ACCT_CD = '11291')
        BEGIN

            /* 수입전표인 경우 수익계정을 예산에 반영하기 위함 (2005-02-17) */
            -- 수익계정에대한 금액이 차변에 나타날수도있지 않나
            IF (ISNULL(@old_FIS_DTE    , '**') != ISNULL(@new_FIS_DTE     , '**')) or
               (ISNULL(@old_SLP_CD     , '**') != ISNULL(@new_SLP_CD      , '**')) or
               (ISNULL(@old_BIL_NO     , '**') != ISNULL(@new_BIL_NO      , '**')) or
               (ISNULL(@old_ROWNO      ,   0 ) != ISNULL(@new_ROWNO       ,   0 )) or
               (ISNULL(@old_SLP_ACT_CD , '**') != ISNULL(@new_SLP_ACT_CD  , '**')) or
               (ISNULL(@old_COST_UNT   , '**') != ISNULL(@new_COST_UNT    , '**')) or
               (ISNULL(@old_ACCT_CD    , '**') != ISNULL(@new_ACCT_CD     , '**')) or
               (ISNULL(@old_HOSPI      , '**') != ISNULL(@new_HOSPI       , '**')) or
               (ISNULL(@old_D_MONY     ,   0)  != ISNULL(@new_D_MONY      ,    0)) or     -- 차변금액비교 추가함.
               (ISNULL(@old_C_MONY     ,   0)  != ISNULL(@new_C_MONY      ,    0)) BEGIN  -- 대변금액비교

                EXEC @iRET_STATUS = GCBGAGRT_IN_PROC @g_state      ,
                                                     @new_SLP_CD   ,
                                                     @new_FIS_DTE  ,
                                                     @new_BIL_NO   ,
                                                     @new_ROWNO    ,
                                                     @old_FIS_DTE  ,
                                                     @old_BIL_NO   ,
                                                     @old_ROWNO    ,
                                                     @new_D_MONY   ,
                                                     @old_D_MONY   ,
                                                     @new_C_MONY   ,
                                                     @old_C_MONY   ,
                                                     @new_UPDTPS   ,
                                                     @new_TITLE    ,
                                                     @new_VENDOR   ,
                                                     @new_COST_UNT ,
                                                     @old_COST_UNT ,
                                                     @new_ACCT_CD  ,
                                                     @old_ACCT_CD  ,
                                                     @new_SLP_ACT_CD ,
                                                     @old_SLP_ACT_CD ,
                                                     @new_HOSPI    ,
                                                     @old_HOSPI    ,
                                                     @oRETMSG out
                /* 프로시져 에러 체크 */
                IF @iRET_STATUS <> 0 BEGIN
                    SELECT @iERROR = 30000 + @iRET_STATUS
                    ROLLBACK TRIGGER WITH RAISERROR @iERROR @oRETMSG
                END
            END

        END


        /*  입력이면 입력테이블서 내용조회..    */
        IF (@g_state = 'INSERT') BEGIN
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
        /* 삭제이면 삭제테이블서 내용조회..    */
        ELSE IF (@g_state = 'DELETE') BEGIN
            fetch sel_cur into
                    @old_REGDTE       ,
                    @old_SLP_CD       ,
                    @old_SEQNO        ,
                    @old_ROWNO        ,
                    @old_FIS_DTE      ,
                    @old_HOSPI        ,
                    @old_VALID        ,
                    @old_OCC_DTE      ,
                    @old_REG_USR      ,
                    @old_UPDT_DTE     ,
                    @old_UPDTPS       ,
                    @old_DEPT_CD      ,
                    @old_COST_UNT     ,
                    @old_FUNDS_KND_CD ,
                    @old_ACCT_CD      ,
                    @old_D_MONY       ,
                    @old_C_MONY       ,
                    @old_FUNDS_CD     ,
                    @old_BUD_AGRE_NO  ,
                    @old_DET_REQ_NO   ,
                    @old_RPLC_SLPNO   ,
                    @old_SLP_ACT_CD   ,
                    @old_TITLE        ,
                    @old_VENDOR       ,
                    @old_BNK_CD       ,
                    @old_ACCNO        ,
                    @old_MGTNO        ,
                    @old_BIL_CD       ,
                    @old_BIL_NO       ,
                    @old_CUR_CD       ,
                    @old_EXC_RAT      ,
                    @old_SDTE         ,
                    @old_EDTE         ,
                    @old_COMMENTS     ,
                    @old_SVG_TRS_CD   ,
                    @old_MGTITEM1     ,
                    @old_MGTITEM2     ,
                    @old_MGTITEM3     ,
                    @old_EXCG_DTE     ,
                    @old_CHECK_NO     ,
                    @old_BUD_SEQNO
        END
        /* 수정이면 입력삭제테이블서 내용조회..    */
        ELSE IF (@g_state = 'UPDATE') BEGIN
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
                    @new_BUD_SEQNO    ,
                    @old_REGDTE       ,
                    @old_SLP_CD       ,
                    @old_SEQNO        ,
                    @old_ROWNO        ,
                    @old_FIS_DTE      ,
                    @old_HOSPI        ,
                    @old_VALID        ,
                    @old_OCC_DTE      ,
                    @old_REG_USR      ,
                    @old_UPDT_DTE     ,
                    @old_UPDTPS       ,
                    @old_DEPT_CD      ,
                    @old_COST_UNT     ,
                    @old_FUNDS_KND_CD ,
                    @old_ACCT_CD      ,
                    @old_D_MONY       ,
                    @old_C_MONY       ,
                    @old_FUNDS_CD     ,
                    @old_BUD_AGRE_NO  ,
                    @old_DET_REQ_NO   ,
                    @old_RPLC_SLPNO   ,
                    @old_SLP_ACT_CD   ,
                    @old_TITLE        ,
                    @old_VENDOR       ,
                    @old_BNK_CD       ,
                    @old_ACCNO        ,
                    @old_MGTNO        ,
                    @old_BIL_CD       ,
                    @old_BIL_NO       ,
                    @old_CUR_CD       ,
                    @old_EXC_RAT      ,
                    @old_SDTE         ,
                    @old_EDTE         ,
                    @old_COMMENTS     ,
                    @old_SVG_TRS_CD   ,
                    @old_MGTITEM1     ,
                    @old_MGTITEM2     ,
                    @old_MGTITEM3     ,
                    @old_EXCG_DTE     ,
                    @old_CHECK_NO     ,
                    @old_BUD_SEQNO
        END
    END

    /* Cursor Close */
    close sel_cur

    /* Cusor Deallocate */
    deallocate cursor sel_cur

/* 2007-06-07 자동수입일 때 전표삭제 */
   IF (@g_state = 'DELETE') AND (@old_SLP_CD = '4') BEGIN
	IF EXISTS
	  ( select 1
	     from mis..GCOCSSLP
	    where WORKYN = 'Y'
	      and RCPDATE = @old_REGDTE)
	BEGIN

	     update mis..GCOCSSLP
	         set WORKYN = 'N'
	       where WORKYN = 'Y'
	         and RCPDATE = @old_REGDTE
	END
   END



    RETURN
GO
