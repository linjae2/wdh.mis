/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : GCPSLPFT_U                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Oct 25 2005  8:41PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : GCPSLPFT_U                                            */
/*****************************************************************************/
IF OBJECT_ID ('dbo.GCPSLPFT_U') IS NOT NULL
	DROP TRIGGER dbo.GCPSLPFT_U
GO

CREATE TRIGGER GCPSLPFT_U ON GCPSLPFT FOR UPDATE
AS
    DECLARE @iBIL_SEQ       NUMERIC(3),     /* 전표번호             */
            @iRET_STATUS    INT,            /* 프로시져호출상태값   */
            @iERROR         INT,            /* SQL Erro rCode        */
            @iKEY           VARCHAR(10),    /* 프린트키값           */
            @oRETMSG        VARCHAR(300)    /* 예산처리메세지       */

    /* 수정후값 변수 */
    DECLARE
        @new_FIS_DTE        VARCHAR(10)    ,
        @new_SLP_CD         VARCHAR(2)     ,
        @new_BUD_SLP_CD     VARCHAR(1)     ,
        @new_SEQNO          VARCHAR(3)     ,
        @new_ROWNO          NUMERIC(3)     ,
        @new_HOSPI          VARCHAR(1)     ,
        @new_VALID          VARCHAR(1)     ,
        @new_OCC_DTE        VARCHAR(10)    ,
        @new_REGDTE         VARCHAR(10)    ,
        @new_REG_USR        VARCHAR(7)     ,
        @new_UPDT_DTE       VARCHAR(10)    ,
        @new_UPDTPS         VARCHAR(7)     ,
        @new_DEPT_CD        VARCHAR(5)     ,
        @new_COST_UNT       VARCHAR(5)     ,
        @new_FUNDS_KND_CD   VARCHAR(2)     ,
        @new_ACCT_CD        VARCHAR(9)     ,
        @new_D_MONY         NUMERIC(16,2)  ,
        @new_C_MONY         NUMERIC(16,2)  ,
        @new_MONY           NUMERIC(16,2)  ,
        @new_FUNDS_CD       VARCHAR(9)     ,
        @new_BUD_AGRE_NO    VARCHAR(12)    ,
        @new_DET_REQ_NO     VARCHAR(25)    ,
        @new_RPLC_SLPNO     VARCHAR(13)    ,
        @new_SLP_ACT_CD     VARCHAR(2)     ,
        @new_TITLE          VARCHAR(70)    ,
        @new_VENDOR         VARCHAR(20)    ,
        @new_BNK_CD         VARCHAR(2)     ,
        @new_ACCNO          VARCHAR(22)    ,
        @new_MGTNO          VARCHAR(20)    ,
        @new_BIL_CD         VARCHAR(1)  ,
        @new_BIL_NO         VARCHAR(20)    ,
        @new_CUR_CD         VARCHAR(2)     ,
        @new_EXC_RAT        NUMERIC(6,2)   ,
        @new_SDTE           VARCHAR(10)    ,
        @new_EDTE           VARCHAR(10)    ,
        @new_COMMENTS       VARCHAR(200)   ,
        @new_SVG_TRS_CD     VARCHAR(2)     ,
        @new_MGTITEM1       VARCHAR(22)    ,
        @new_MGTITEM2       VARCHAR(22)    ,
        @new_MGTITEM3       VARCHAR(22)    ,
        @new_CHECK_NO       VARCHAR(8)     ,
        @new_EXCG_DTE       VARCHAR(8)     ,
        @new_EXENM          VARCHAR(3)     ,
        @new_BUD_SEQNO      NUMERIC(5)     ,
        @new_GUBUN          VARCHAR(2)     ,
        @new_GUBUN1         VARCHAR(20)

    /* 수정전값 변수 */
  DECLARE
        @old_SLP_CD         VARCHAR(2)     ,
        @old_BUD_SLP_CD     VARCHAR(1)     ,
        @old_SEQNO          VARCHAR(3)     ,
        @old_ROWNO          NUMERIC(3)     ,
        @old_REGDTE         VARCHAR(10)    ,
        @old_COST_UNT       VARCHAR(5)     ,
        @old_ACCT_CD        VARCHAR(9)     ,
        @old_BUD_AGRE_NO    VARCHAR(12)    ,
        @old_SLP_ACT_CD     VARCHAR(2)     ,
        @old_EXENM          VARCHAR(3)     ,
        @old_HOSPI          VARCHAR(1)

    /* Variable Initialize */
    SELECT @iBIL_SEQ        = 0
    SELECT @iRET_STATUS     = 0
    SELECT @iERROR          = 0
    SELECT @iKEY            = ''
    SELECT @oRETMSG         = ''

    SELECT @new_FIS_DTE     = ''
    SELECT @new_SLP_CD      = ''
    SELECT @new_BUD_SLP_CD  = ''
    SELECT @new_SEQNO       =''
    SELECT @new_ROWNO       = 0
    SELECT @new_HOSPI       = ''
    SELECT @new_VALID       = ''
    SELECT @new_OCC_DTE     = ''
    SELECT @new_REGDTE      = ''
    SELECT @new_REG_USR     = ''
    SELECT @new_UPDT_DTE    = ''
    SELECT @new_UPDTPS      = ''
    SELECT @new_DEPT_CD     = ''
    SELECT @new_COST_UNT    = ''
    SELECT @new_FUNDS_KND_CD= ''
    SELECT @new_ACCT_CD     = ''
    SELECT @new_D_MONY      = 0
    SELECT @new_C_MONY      = 0
    SELECT @new_MONY        = 0
    SELECT @new_MONY        = 0
    SELECT @new_FUNDS_CD    = ''
    SELECT @new_BUD_AGRE_NO = ''
    SELECT @new_DET_REQ_NO  = ''
    SELECT @new_RPLC_SLPNO  = ''
    SELECT @new_SLP_ACT_CD  = ''
    SELECT @new_TITLE       = ''
    SELECT @new_VENDOR      = ''
    SELECT @new_BNK_CD      = ''
    SELECT @new_ACCNO       = ''
    SELECT @new_MGTNO       = ''
    SELECT @new_BIL_CD      = ''
    SELECT @new_BIL_NO      = ''
    SELECT @new_CUR_CD      = ''
    SELECT @new_EXC_RAT     = 0
    SELECT @new_SDTE        = ''
    SELECT @new_EDTE        = ''
    SELECT @new_COMMENTS    = ''
    SELECT @new_SVG_TRS_CD  = ''
    SELECT @new_MGTITEM1    = ''
    SELECT @new_MGTITEM2    = ''
    SELECT @new_MGTITEM3    = ''
    SELECT @new_CHECK_NO    = ''
    SELECT @new_EXCG_DTE    = ''
    SELECT @new_EXENM       = ''
    SELECT @new_BUD_SEQNO   = 0
    SELECT @new_GUBUN       = ''
    SELECT @new_GUBUN1      = ''

    SELECT @old_SLP_CD      = ''
    SELECT @old_BUD_SLP_CD  = ''
    SELECT @old_SEQNO       = ''
    SELECT @old_ROWNO       = 0
    SELECT @old_REGDTE      = ''
    SELECT @old_COST_UNT    = ''
    SELECT @old_ACCT_CD     = ''
    SELECT @old_BUD_AGRE_NO = ''
    SELECT @old_SLP_ACT_CD  = ''
    SELECT @old_EXENM       = ''
    SELECT @old_HOSPI       = ''

    /* 수정된 건수가 없으면 처리하지 않는다.. (0426.JJY) */
    if @@ROWCOUNT = 0 return


    /* 델파이에서 메세지 처리를 하기 위하여 빈쿼리 하나를 select한다.. */
    SELECT @iKEY = ACCT_CD
      FROM GCCACCTT
     WHERE ACCT_CD= '00000'


    /* 수정된 건수만큼 처리하기 위하여 커서를 설정한다. */
    DECLARE upd_cur CURSOR FOR

    /* 수정된 가전표값을 조회온다. */
    SELECT FIS_DTE      ,
           SLP_CD       ,
           BUD_SLP_CD   ,
           SEQNO        ,
           ROWNO        ,
           HOSPI        ,
           VALID        ,
           OCC_DTE      ,
           REGDTE       ,
           REG_USR      ,
           UPDT_DTE     ,
           UPDTPS       ,
           DEPT_CD      ,
           COST_UNT     ,
           FUNDS_KND_CD ,
           ACCT_CD      ,
           D_MONY       ,
           C_MONY       ,
           FUNDS_CD     ,
           BUD_AGRE_NO  ,
           DET_REQ_NO   ,
           RPLC_SLPNO   ,
           SLP_ACT_CD   ,
           TITLE ,
           VENDOR       ,
           BNK_CD       ,
           ACCNO        ,
           MGTNO        ,
           BIL_CD       ,
           BIL_NO       ,
           CUR_CD       ,
           EXC_RAT      ,
           SDTE         ,
           EDTE         ,
           COMMENTS     ,
           SVG_TRS_CD   ,
           MGTITEM1     ,
           MGTITEM2     ,
           MGTITEM3     ,
           CHECK_NO     ,
           EXCG_DTE     ,
           EXENM        ,
           BUD_SEQNO    ,
           GUBUN        ,
           GUBUN1
      FROM inserted

    OPEN upd_cur

    /* 수정된 가전표값을 가져온다. */
    FETCH upd_cur INTO 
        @new_FIS_DTE      ,
        @new_SLP_CD       ,
        @new_BUD_SLP_CD   ,
        @new_SEQNO        ,
        @new_ROWNO        ,
        @new_HOSPI        ,
        @new_VALID        ,
        @new_OCC_DTE      ,
        @new_REGDTE       ,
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
        @new_RPLC_SLPNO  ,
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
        @new_CHECK_NO     ,
        @new_EXCG_DTE     ,
        @new_EXENM        ,
        @new_BUD_SEQNO    ,
        @new_GUBUN        ,
        @new_GUBUN1


    /* 수정된 건수만큼 처리한다 */
    WHILE @@sqlstatus = 0 BEGIN
        SELECT @iRET_STATUS    = 0

        /* deleted table에서 수정전값을 가져온다. */
        SELECT  @old_REGDTE     = REGDTE,
                @old_SLP_CD     = SLP_CD,
                @old_BUD_SLP_CD = BUD_SLP_CD,
                @old_SEQNO      = SEQNO,
                @old_ROWNO      = ROWNO,
                @old_EXENM      = EXENM,
                @old_COST_UNT   = COST_UNT,
                @old_ACCT_CD    = ACCT_CD,
                @old_SLP_ACT_CD = SLP_ACT_CD,
                @old_BUD_AGRE_NO= BUD_AGRE_NO,
                @old_HOSPI      = HOSPI
           FROM deleted
          WHERE REGDTE = @new_REGDTE
            AND SLP_CD = @new_SLP_CD
            AND SEQNO  = @new_SEQNO
            AND ROWNO  = @new_ROWNO

        /* 예산합의부분으로 넘어가는것은 사용부서 등록한 내용일 때만 */
        -- //  지출전표인경우(SLP_CD = '2')
        -- //  회계반려시에는 예산합의프로시져 실행안하는것이 확실한가
/*
        IF (@old_EXENM = 'GC2') or (@new_EXENM = 'GC2') BEGIN
           IF ( (@new_SLP_CD = '2') or (@old_SLP_CD = '2') ) BEGIN

                -- //  금액 =차변금액 - 대변금액
                -- //  비용계정이 대변에 발생하면 -금액이 등록되는것이 확실한가
                SELECT @new_MONY=ISNULL(@new_D_MONY,0)-ISNULL(@new_C_MONY,0)
*/

        -- //  수입, 지출등 전표구분에 관계없이 부서회계프로그램에 의한 변경인경우 예산합의루틴거치도록.
        IF (@old_EXENM = 'GC2') or (@new_EXENM = 'GC2') BEGIN
            /* GC2 : 현업부서모듈에서 지출전표로 등록된경우 */
            /* 금액 = 차변금액 - 대변금액 */
            -- //  SELECT @new_MONY=ISNULL(@new_D_MONY,0)-ISNULL(@new_C_MONY,0)
            -- //  대변잔액계정(C)이면 대변 - 차변   차변잔액계정(D)이면 차변 - 대변
            -- // BUD_CD = '4'  자본예산일경우는 금액처리를 차변 - 대변으로 계산한다.
            SELECT @new_MONY= (CASE WHEN CD_YN = 'D' OR BUD_CD = '4' THEN
                                    ISNULL(@new_D_MONY,0)-ISNULL(@new_C_MONY,0)
                               ELSE
                                    ISNULL(@new_C_MONY,0)-ISNULL(@new_D_MONY,0)
                               END)
              FROM GCCACCTT
             WHERE ACCT_CD = @new_ACCT_CD

                EXEC @iRET_STATUS = GCBGAGRT_PROC 'UPDATE'
                                                    ,@new_FIS_DTE
                                                    ,@new_SLP_CD
                                                    ,@new_BUD_SLP_CD
                                                    ,@new_SEQNO
                                                    ,@new_ROWNO
                                                    ,@new_UPDTPS
                                                    ,@new_TITLE
                                                    ,@new_VENDOR
                                                    ,@new_MONY
                                                    ,@old_COST_UNT
                                                    ,@new_COST_UNT
                                                    ,@old_ACCT_CD
                                                    ,@new_ACCT_CD
                                                    ,@old_SLP_ACT_CD
                                                    ,@new_SLP_ACT_CD
                                                    ,@old_BUD_AGRE_NO
                                                    ,@new_BUD_AGRE_NO
                                                    ,@old_HOSPI
                                                    ,@new_HOSPI
                                                    ,@oRETMSG out

                /* 프로시져 에러 체크 */
                IF @iRET_STATUS <> 0 BEGIN
                    SELECT @iERROR = 30000 + @iRET_STATUS
                    ROLLBACK TRIGGER WITH RAISERROR @iERROR @oRETMSG
               	END

        END


        /* 지출전표이면서 전표처리코드,수표번호,교환일자중 수정된경우 */
        -- //  지출전표 회계반려시 실행됨.
        IF ( (UPDATE(SLP_ACT_CD)) or (UPDATE(CHECK_NO)) or (UPDATE(EXCG_DTE)) ) and (@old_SLP_CD = '2') BEGIN

            IF (@old_SLP_ACT_CD >= '7') and (@new_SLP_ACT_CD >= '7') BEGIN

                /* 이미 전표에 들어가 있는 지출전표는 전표처리코드, 수표번호, 교환일자만 수정한다 */
                -- //  검사조건이 PK인데 굳이 존재여부 확인후 UPDATE실행할 필요 없어보임.
                -- //  바로 UPDATE 처리하는게 더 효율적이고 맞는거 같음.
                IF EXISTS ( SELECT 1
                              from GCSLIPFT
                             where FIS_DTE = @new_FIS_DTE
                    AND REGDTE  = @new_REGDTE
                               and SLP_CD  = @new_SLP_CD
                               and SEQNO   = @new_SEQNO
                               and ROWNO   = @new_ROWNO ) BEGIN

                    UPDATE GCSLIPFT
                       SET SLP_ACT_CD = @new_SLP_ACT_CD,
                           CHECK_NO   = @new_CHECK_NO,
                           EXCG_DTE   = @new_EXCG_DTE

                     where FIS_DTE    = @new_FIS_DTE
                       and REGDTE     = @new_REGDTE
                       and SLP_CD     = @new_SLP_CD
                       and SEQNO      = @new_SEQNO
                       and ROWNO      = @new_ROWNO

                    /* Sql Error Check */
                    IF @@ERROR <> 0 BEGIN
                        SELECT @iERROR = 50000 + @@ERROR
                        ROLLBACK TRIGGER WITH RAISERROR @iERROR "GCPSLPFT_U : 전표수정시 오류발생...(전표처리코드,수표번호,교환일자)"
                    END
                END
            END
        END

        /* 전표처리코드 수정시 */
        -- //  전표 처리 단계가 수정될때  (처리후 회계반려등...)
        IF (@old_SLP_ACT_CD <> @new_SLP_ACT_CD) BEGIN
        	PRINT "== %1! == SLP_ACT_CD : (%2!, %3!)"
        			, "IF (@old_SLP_ACT_CD ==> @new_SLP_ACT_CD)"
        			, @old_SLP_ACT_CD, @new_SLP_ACT_CD
            /* 회계반려에서 회계전표가 처리된 경우 */
            -- //  회계반려또는 기타 미처리 상태의 전표가 회계처리된 경우
            IF (@old_SLP_ACT_CD <= '6') and (@new_SLP_ACT_CD >= '7') BEGIN

                /* 같은 전표번호로 입력된 내역이 있는지 확인한다.*/
                 SELECT @iBIL_SEQ=CONVERT(NUMERIC, ISNULL(MAX(BIL_NO),'0'))
                   FROM  GCSLIPFT -- //  회계전표
                  WHERE  FIS_DTE = @new_FIS_DTE
                    AND  REGDTE  = @new_REGDTE
                    AND  SLP_CD  = @new_SLP_CD
                    AND  SEQNO   = @new_SEQNO

                /* 같은 전표번호로 입력된 내역이 없으면 신규전표 번호를 딴다. */
                IF @iBIL_SEQ = 0 BEGIN
                    SELECT @iBIL_SEQ = CONVERT(NUMERIC, ISNULL(MAX(BIL_NO),'0'))+1
                      FROM GCSLIPFT -- //  회계전표
                     WHERE FIS_DTE = @new_FIS_DTE
                       AND SLP_CD  = @new_SLP_CD
                END

                /* 회계처리로 단계가 변경이 될 때 */
                PRINT "INSERT INTO--"
                INSERT INTO GCSLIPFT(
                	FIS_DTE, SLP_CD, SEQNO, ROWNO
                  , HOSPI
                  , VALID,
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
                    MGTITEM3,
                    CHECK_NO,
                    EXCG_DTE
                )
                values
                (
                    @new_FIS_DTE,
                    @new_SLP_CD,
                    @new_SEQNO,
                    @new_ROWNO,
                    @new_HOSPI,
                    @new_VALID,
                    @new_OCC_DTE,
                    @new_REGDTE,
                    @new_REG_USR,
                    @new_UPDT_DTE,
                    @new_UPDTPS,
                    @new_DEPT_CD,
                    @new_COST_UNT,
                    @new_FUNDS_KND_CD,
                    @new_ACCT_CD,
                    @new_D_MONY,
                    @new_C_MONY,
                    @new_FUNDS_CD,
                    @new_BUD_AGRE_NO,
                    @new_DET_REQ_NO,   /* REGDTE||@new_SLP_CD||@new_SEQNO, */
                    @new_RPLC_SLPNO,
                    @new_SLP_ACT_CD,
                    @new_TITLE,
                    @new_VENDOR,
                    @new_BNK_CD,
                    @new_ACCNO,
                    @new_MGTNO,
                    @new_BIL_CD,
-- //   REPLICATE('0',3-LEN(CONVERT(VARCHAR(3), @iBIL_SEQ)))+CONVERT(VARCHAR(3), @iBIL_SEQ), /* '001' */
                    RIGHT('000' + CONVERT(VARCHAR(3),@iBIL_SEQ), 3),
                    @new_CUR_CD,
                    @new_EXC_RAT,
                    @new_SDTE,
                    @new_EDTE,
                    @new_COMMENTS,
                    @new_SVG_TRS_CD,
                    @new_MGTITEM1,
                    @new_MGTITEM2,
                    @new_MGTITEM3,
                    @new_CHECK_NO,
                    @new_EXCG_DTE
                )

                /* Sql Error Check */
                IF @@ERROR <> 0 BEGIN
                    SELECT @iERROR = 50000 + @@ERROR
                    ROLLBACK TRIGGER WITH RAISERROR @iERROR "GCPSLPFT_U : 가전표 회계처리단계 변경시 전표입력 오류발생..."
                END
            END

            /* 회계처리를 취소할 시 전표삭제 */
            -- //  처리단계나 치출완료단계에서 회계반려 이하 상태로 변경될때
            IF ( (@old_SLP_ACT_CD = '7') or (@old_SLP_ACT_CD = '8') ) and (@new_SLP_ACT_CD <= '6')  BEGIN
                delete from GCSLIPFT -- //  회계전표
                 where REGDTE   = @old_REGDTE
                   and SLP_CD   = @old_SLP_CD
                   and SEQNO    = @old_SEQNO
                   and ROWNO    = @old_ROWNO

                /* Sql Error Check */
                IF @@ERROR <> 0 BEGIN
                    SELECT @iERROR = 50000 + @@ERROR
                    ROLLBACK TRIGGER WITH RAISERROR @iERROR "GCPSLPFT_U : 회계처리취소시 전표삭제 중 오류발생..."
                END
            END
        END

        /* 수정된 가전표값을 가져온다. */
        fetch   upd_cur into
            @new_FIS_DTE      ,
            @new_SLP_CD       ,
            @new_BUD_SLP_CD   ,
            @new_SEQNO        ,
            @new_ROWNO        ,
            @new_HOSPI        ,
            @new_VALID        ,
            @new_OCC_DTE      ,
            @new_REGDTE       ,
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
            @new_CHECK_NO     ,
            @new_EXCG_DTE     ,
            @new_EXENM    ,
            @new_BUD_SEQNO    ,
            @new_GUBUN        ,
            @new_GUBUN1

    END /* while */

    /* Cursor Close */
    close upd_cur

    /* Cusor Deallocate */
    deallocate cursor upd_cur

    RETURN


GO

