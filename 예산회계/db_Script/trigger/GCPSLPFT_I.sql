/*****************************************************************************/
/*  TRIGGER 명   :   가전표입력 트리거                                       */
/*  DB 명        :   mis                                                     */
/*  Procedure ID :   GCPSLPFT_I                                              */
/*  내    용     :   사용부서나 경리과에서 가전표입력시 예산이나 전표처리    */
/*  개발일자     :   2004.06                                                 */
/*  개 발 자     :                                                           */
/*****************************************************************************/

/* 이미 존재하는 트리거이면 삭제한다. */
IF EXISTS
  ( select 1
     from sysobjects
    where type = 'TR'
      and name = 'GCPSLPFT_I')
BEGIN
    DROP TRIGGER GCPSLPFT_I
END
GO

CREATE TRIGGER GCPSLPFT_I ON GCPSLPFT FOR INSERT
AS
    DECLARE
        @iBIL_SEQ       NUMERIC(03),    /* 전표번호             */
        @iRET_STATUS    int,            /* 프로시져호출상태값   */
        @iERROR         int,            /* SQL ErrorCode        */
        @iKEY           VARCHAR(50),    /* 프린트키값           */
        @oRETMSG        VARCHAR(300)    /* 예산처리메세지       */

    /* 입력된값 변수 */
    DECLARE
        @new_FIS_DTE    VARCHAR(10)    ,
        @new_SLP_CD     VARCHAR(02)    ,
        @new_BUD_SLP_CD VARCHAR(01)    ,
        @new_SEQNO      VARCHAR(03)    ,
        @new_ROWNO      NUMERIC(3,0)   ,
        @new_HOSPI      VARCHAR(01)    ,
        @new_VALID      VARCHAR(01)    ,
        @new_OCC_DTE        VARCHAR(10)    ,
        @new_REGDTE     VARCHAR(10)    ,
        @new_REG_USR        VARCHAR(05)    ,
        @new_UPDT_DTE       VARCHAR(10)    ,
        @new_UPDTPS     VARCHAR(05)    ,
        @new_DEPT_CD        VARCHAR(05)    ,
        @new_COST_UNT       VARCHAR(05)    ,
        @new_FUNDS_KND_CD   VARCHAR(02)    ,
        @new_ACCT_CD        VARCHAR(09)    ,
        @new_D_MONY     NUMERIC(16,2)  ,
        @new_C_MONY     NUMERIC(16,2)  ,
        @new_MONY       NUMERIC(16,2)  ,
        @new_FUNDS_CD       VARCHAR(09)    ,
        @new_BUD_AGRE_NO    VARCHAR(12)    ,
        @new_DET_REQ_NO     VARCHAR(25)    ,
        @new_RPLC_SLPNO     VARCHAR(13)    ,
        @new_SLP_ACT_CD     VARCHAR(02)    ,
        @new_TITLE      VARCHAR(70)    ,
        @new_VENDOR     VARCHAR(20)    ,
        @new_BNK_CD     VARCHAR(02)    ,
        @new_ACCNO      VARCHAR(22)    ,
        @new_MGTNO      VARCHAR(20)    ,
        @new_BIL_CD     VARCHAR(01)    ,
        @new_BIL_NO     VARCHAR(20)    ,
        @new_CUR_CD     VARCHAR(02)    ,
        @new_EXC_RAT        NUMERIC(9,4)   ,
        @new_SDTE       VARCHAR(10)    ,
        @new_EDTE       VARCHAR(10)    ,
        @new_COMMENTS       VARCHAR(200)   ,
        @new_SVG_TRS_CD     VARCHAR(02)    ,
        @new_MGTITEM1       VARCHAR(22)    ,
        @new_MGTITEM2       VARCHAR(22)    ,
        @new_MGTITEM3       VARCHAR(22)    ,
        @new_CHECK_NO       VARCHAR(08)    ,
        @new_EXCG_DTE       VARCHAR(08)    ,
        @new_EXENM      VARCHAR(03)    ,
        @new_BUD_SEQNO      NUMERIC(5,0)   ,
        @new_GUBUN      VARCHAR(20)    ,
        @new_GUBUN1     VARCHAR(20)

    /* Variable Initialize */
    SELECT @iBIL_SEQ        = 0
    SELECT @iRET_STATUS     = 0
    SELECT @iERROR          = 0
    SELECT @iKEY            = ''
    SELECT @oRETMSG         = ''

    SELECT @new_FIS_DTE     = ''
    SELECT @new_SLP_CD      = ''
    SELECT @new_BUD_SLP_CD  = ''
    SELECT @new_SEQNO       = ''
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


    /* 입력된 건수가 없으면 처리하지 않는다.. (0426.JJY) */
    if @@ROWCOUNT = 0 return


    /* 델파이에서 메세지 처리를 하기 위하여 빈쿼리 하나를 select한다..  */
    SELECT @iKEY = ACCT_CD
      FROM GCCACCTT
     WHERE ACCT_CD = '00000'

    /* 입력된 건수만큼 처리하기 위하여 커서를 설정한다. */
    declare ins_cur cursor for

    /* 입력된 가전표값을 조회온다. */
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
           TITLE        ,
           VENDOR       ,
           BNK_CD       ,
           ACCNO        ,
           MGTNO        ,
           BIL_CD       ,
           BIL_NO       ,
           CUR_CD       ,
           EXC_RAT      ,
           SDTE     ,
           EDTE     ,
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

    open ins_cur

    /* 입력된 가전표값을 가져온다. */
    fetch ins_cur into
        @new_FIS_DTE      ,
        @new_SLP_CD   ,
        @new_BUD_SLP_CD   ,
        @new_SEQNO    ,
        @new_ROWNO    ,
        @new_HOSPI    ,
        @new_VALID    ,
        @new_OCC_DTE      ,
        @new_REGDTE   ,
        @new_REG_USR      ,
        @new_UPDT_DTE     ,
        @new_UPDTPS   ,
        @new_DEPT_CD      ,
        @new_COST_UNT     ,
        @new_FUNDS_KND_CD ,
        @new_ACCT_CD      ,
        @new_D_MONY   ,
        @new_C_MONY   ,
        @new_FUNDS_CD     ,
        @new_BUD_AGRE_NO  ,
        @new_DET_REQ_NO   ,
        @new_RPLC_SLPNO   ,
        @new_SLP_ACT_CD   ,
        @new_TITLE    ,
        @new_VENDOR   ,
        @new_BNK_CD   ,
        @new_ACCNO    ,
        @new_MGTNO    ,
        @new_BIL_CD   ,
        @new_BIL_NO   ,
        @new_CUR_CD   ,
        @new_EXC_RAT      ,
        @new_SDTE     ,
        @new_EDTE     ,
        @new_COMMENTS     ,
        @new_SVG_TRS_CD   ,
        @new_MGTITEM1     ,
        @new_MGTITEM2     ,
        @new_MGTITEM3     ,
        @new_CHECK_NO     ,
        @new_EXCG_DTE     ,
        @new_EXENM    ,
        @new_BUD_SEQNO    ,
        @new_GUBUN    ,
        @new_GUBUN1

    /* 입력된 건수만큼 처리한다 */
    WHILE @@sqlstatus = 0 BEGIN
        /* 예산합의부분으로 넘어가는것은 사용부서 등록한 내용일 때만 */

        -- // 비용계정이 수입전표로 발생되면 어떻게 되는가
        -- // 여기서 new_SLP_CD = 2 (지출전표)조건을 빼면
        -- // 여기에서 수입전표도 처리될것인데..
        -- // 가전표 회계처리시 처리하는 수이계정에대한 처리와 중복될거 같음..
        -- // 업무적인 예외사항으로 예산/회계 차이분석을 통해서 월말에 예산쪽에서 직접입력으로
        -- // 조정작업을 하기로 함.(2005-04-06 : 김재경)

        -- // 수입, 지출등 전표구분에 관계없이 부서회계프로그램에 의한 변경인경우 예산합의루틴거치도록.
        -- // 직원의료비 감면을 GC1에서 대체로 바로 입력할 경우 예산관련 처리하도록.

        -- DEBUG
        -- insert into debug values(@new_EXENM,@new_FIS_DTE,@new_SLP_CD,@new_BUD_SLP_CD,@new_SEQNO,@new_ROWNO,@new_REG_USR,@new_TITLE,@new_VENDOR,@new_MONY,'',@new_COST_UNT,'',@new_ACCT_CD,'',@new_SLP_ACT_CD,'',@new_BUD_AGRE_NO,'',@new_HOSPI,@oRETMSG)

        IF (@new_EXENM = 'GC2') OR (@new_EXENM = 'GC1' AND @new_ACCT_CD = '513111') BEGIN --//and (@new_SLP_CD = '2') BEGIN
            -- // 재무회계에서 바로 입력되었을경우. 예산합의 번호를 생성한후 작업을 진행한다.
            IF (@new_EXENM = 'GC1' AND @new_SLP_ACT_CD >= '3')
            BEGIN
                SELECT @new_BUD_AGRE_NO = @new_FIS_DTE + RIGHT('000'+CONVERT(VARCHAR(4),ISNULL(MAX(AGRENO),0)+1),4)
                  FROM GCBGAGRT
                 WHERE BUD_DTE  = @new_FIS_DTE
            END

            /* GC2 : 현업부서모듈에서 지출전표로 등록된경우 */
            /* 금액 = 차변금액 - 대변금액 */
            -- //SELECT @new_MONY=ISNULL(@new_D_MONY,0)-ISNULL(@new_C_MONY,0)
            -- //대변잔액계정(C)이면 대변 - 차변   차변잔액계정(D)이면 차변 - 대변
            SELECT @new_MONY= (CASE WHEN CD_YN = 'D' OR BUD_CD = '4' THEN
                                    ISNULL(@new_D_MONY,0)-ISNULL(@new_C_MONY,0)
                               ELSE
                                    ISNULL(@new_C_MONY,0)-ISNULL(@new_D_MONY,0)
                               END)
              FROM GCCACCTT
             WHERE ACCT_CD = @new_ACCT_CD


            /* 예산합의 프로시져 호출 */
            EXEC @iRET_STATUS = GCBGAGRT_PROC 'INSERT',
                                                @new_FIS_DTE,
                                                @new_SLP_CD,
                                                @new_BUD_SLP_CD,
                                                @new_SEQNO,
                                                @new_ROWNO,
                                                @new_REG_USR,
                                                @new_TITLE,
                                                @new_VENDOR,
                                                @new_MONY,
                                                '',
                                                @new_COST_UNT,
                                                '',
                                                @new_ACCT_CD,
                                                '',
                                                @new_SLP_ACT_CD,
                                                '',
                                                @new_BUD_AGRE_NO,
                                                '',
                                                @new_HOSPI,
                                                @oRETMSG out
            /* 프로시져 에러 체크 */
            IF @iRET_STATUS <> 0 BEGIN
                SELECT @iERROR = 30000 + @iRET_STATUS
                ROLLBACK TRIGGER WITH RAISERROR @iERROR @oRETMSG
            END
        END

        /* 경리과의 입력(회계처리이상)인 경우 */
        IF (@new_SLP_ACT_CD >= '7') BEGIN
             /* 같은 전표번호로 입력된 내역이 있는지 확인한다. */
         select @iBIL_SEQ=CONVERT(NUMERIC,ISNULL(MAX(BIL_NO),'0'))
              from  GCSLIPFT
             where  FIS_DTE = @new_FIS_DTE
               and  REGDTE  = @new_REGDTE
               and  SLP_CD  = @new_SLP_CD
               and  SEQNO   = @new_SEQNO

            /* 같은 전표번호로 입력된 내역이 없으면 신규전표 번호를 딴다. */
            IF @iBIL_SEQ = 0 BEGIN
                
                select @iBIL_SEQ=CONVERT(NUMERIC,ISNULL(MAX(BIL_NO),'0'))+1
                  from GCSLIPFT
                 where FIS_DTE = @new_FIS_DTE
                   and SLP_CD  = @new_SLP_CD
            END

        /* 키값 프린트 */
        SELECT @iKEY = 'GCPSLPFT_I : 전표번호-' + @new_FIS_DTE + @new_SLP_CD + @new_SEQNO + CONVERT(VARCHAR(2), @new_ROWNO)

        /* 전표입력 */
            insert into GCSLIPFT
            (
                 FIS_DTE,
                 SLP_CD,
                 SEQNO,
                 ROWNO,
                 REGDTE,
                 HOSPI,
                 VALID,
                 OCC_DTE,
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
                 RTRIM(@new_REGDTE),
                 RTRIM(@new_HOSPI),
                 RTRIM(@new_VALID),
                 RTRIM(@new_OCC_DTE),
                 RTRIM(@new_REG_USR),
                 RTRIM(@new_UPDT_DTE),
                 RTRIM(@new_UPDTPS),
                 RTRIM(@new_DEPT_CD),
                 RTRIM(@new_COST_UNT),
                 RTRIM(@new_FUNDS_KND_CD),
                 RTRIM(@new_ACCT_CD),
                 @new_D_MONY,
                 @new_C_MONY,
                 RTRIM(@new_FUNDS_CD),
                 RTRIM(@new_BUD_AGRE_NO),
                 RTRIM(@new_DET_REQ_NO),     /* REGDTE||@new_SLP_CD||@new_SEQNO, */
                 RTRIM(@new_RPLC_SLPNO),
                 RTRIM(@new_SLP_ACT_CD),
                 RTRIM(@new_TITLE),
                 RTRIM(@new_VENDOR),
                 RTRIM(@new_BNK_CD),
                 RTRIM(@new_ACCNO),
                 RTRIM(@new_MGTNO),
                 RTRIM(@new_BIL_CD),
-- //               REPLICATE('0',3-LEN(CONVERT(VARCHAR(3), @iBIL_SEQ)))+CONVERT(VARCHAR(3), @iBIL_SEQ),
                 RIGHT('000' + CONVERT(VARCHAR(3),@iBIL_SEQ), 3),
                 RTRIM(@new_CUR_CD),
                 @new_EXC_RAT,
                 RTRIM(@new_SDTE),
                 RTRIM(@new_EDTE),
                 RTRIM(@new_COMMENTS),
                 RTRIM(@new_SVG_TRS_CD),
                 RTRIM(@new_MGTITEM1),
                 RTRIM(@new_MGTITEM2),
                 RTRIM(@new_MGTITEM3),
                 RTRIM(@new_CHECK_NO),
                 RTRIM(@new_EXCG_DTE)
            )

            IF @@ERROR <> 0 BEGIN
                SELECT @iERROR = 50000 + @@ERROR
                ROLLBACK TRIGGER WITH RAISERROR @iERROR "GCPSLPFT_I : 전표입력시 에러 발생..."
            END
        END

        /* 입력된 가전표값을 가져온다. */
        fetch   ins_cur into
            @new_FIS_DTE      ,
            @new_SLP_CD   ,
            @new_BUD_SLP_CD   ,
            @new_SEQNO    ,
            @new_ROWNO    ,
            @new_HOSPI    ,
            @new_VALID    ,
            @new_OCC_DTE      ,
            @new_REGDTE   ,
            @new_REG_USR      ,
            @new_UPDT_DTE     ,
            @new_UPDTPS   ,
            @new_DEPT_CD      ,
            @new_COST_UNT     ,
            @new_FUNDS_KND_CD ,
            @new_ACCT_CD      ,
            @new_D_MONY   ,
            @new_C_MONY   ,
            @new_FUNDS_CD     ,
            @new_BUD_AGRE_NO  ,
            @new_DET_REQ_NO   ,
            @new_RPLC_SLPNO   ,
            @new_SLP_ACT_CD   ,
            @new_TITLE    ,
            @new_VENDOR   ,
            @new_BNK_CD   ,
            @new_ACCNO    ,
            @new_MGTNO    ,
            @new_BIL_CD   ,
            @new_BIL_NO   ,
            @new_CUR_CD   ,
            @new_EXC_RAT      ,
            @new_SDTE     ,
            @new_EDTE     ,
            @new_COMMENTS     ,
            @new_SVG_TRS_CD   ,
            @new_MGTITEM1     ,
            @new_MGTITEM2     ,
            @new_MGTITEM3     ,
            @new_CHECK_NO     ,
            @new_EXCG_DTE     ,
            @new_EXENM    ,
            @new_BUD_SEQNO    ,
            @new_GUBUN    ,
            @new_GUBUN1
    END /* while */

    /* Cursor Close */
    close ins_cur

    /* Cusor Deallocate */
    deallocate cursor ins_cur
GO
