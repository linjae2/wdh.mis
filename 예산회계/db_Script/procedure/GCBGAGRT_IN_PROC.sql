/*****************************************************************************/
/*  PROCEDURE 명 :   수익예산 전표입력시 예산반영 프로시져                   */
/*  DB 명        :   mis                                                     */
/*  Procedure ID :   GCBGAGRT_IN_PROC                                        */
/*  내    용     :   수입전표입력시 수익예산계정일경우 처리                  */
/*  개발일자     :   2005.02                                                 */
/*  개 발 자     :   정지윤                                                  */
/*****************************************************************************/

/* 이미 존재하는 프로시져이면 삭제한다. */
IF EXISTS
  ( select 1
     from sysobjects
    where type = 'P'
      and name = 'GCBGAGRT_IN_PROC')
BEGIN
    DROP PROC GCBGAGRT_IN_PROC
END
GO

/* 수익예산처리 프로시져 */
CREATE PROCEDURE GCBGAGRT_IN_PROC
             ( @AState            VARCHAR(10)           /* 작업구분       */
              ,@ASlp_cd           VARCHAR(02)           /* 전표구분(수입) */
              ,@new_fis_dte       VARCHAR(10)           /* new회계일자    */
              ,@new_bil_no        VARCHAR(20)           /* new전표번호    */
              ,@new_rowno         NUMERIC(3,0)          /* new행번호      */
              ,@old_fis_dte       VARCHAR(10)           /* old회계일자    */
              ,@old_bil_no        VARCHAR(20)           /* old전표번호    */
              ,@old_rowno         NUMERIC(3,0)          /* old행번호      */
              ,@new_D_mony        NUMERIC(16,2)         /* new추산액      */
              ,@old_D_mony        NUMERIC(16,2)         /* old추산액      */
              ,@new_C_mony        NUMERIC(16,2)         /* new추산액      */
              ,@old_C_mony        NUMERIC(16,2)         /* old추산액      */
              ,@AUpdtps           VARCHAR(05)           /* 등록수정자     */
              ,@ATitle            VARCHAR(70)           /* 적요           */
              ,@AVendor           VARCHAR(20)           /* 거래처         */
              ,@new_cost_unt      VARCHAR(05)           /* new부서        */
              ,@old_cost_unt      VARCHAR(05)           /* old부서        */
              ,@new_acct_cd       VARCHAR(09)           /* new계정        */
              ,@old_acct_cd       VARCHAR(09)           /* old계정        */
              ,@new_slp_act_cd    VARCHAR(02)           /* new전표처리단계*/
              ,@old_slp_act_cd    VARCHAR(02)           /* old전표처리단계*/
              ,@new_hospi         VARCHAR(01)           /* new사업장      */
              ,@old_hospi         VARCHAR(01)           /* old사업장      */
              ,@retmsg            VARCHAR(300) OUTPUT)  /* 에러메세지     */
AS
  DECLARE
    @sOld_Bud_cd        VARCHAR(01),    /* old계정에 대한 예산편성 구분 */
    @sNew_Bud_cd        VARCHAR(01),    /* new계정에 대한 예산편성 구분 */
    @sVendor            VARCHAR(50),     /* 거래처(채주)                 */
    @new_mony           NUMERIC(16,2),         /* new추산액      */
    @old_mony           NUMERIC(16,2)         /* old추산액      */

    /* Variable Initialize */
    SELECT @sOld_Bud_cd         = ''
    SELECT @sNew_Bud_cd         = ''
    SELECT @sVendor             = ''
    SELECT @new_mony            = 0
    SELECT @old_mony            = 0

    IF @old_acct_cd IS NOT NULL BEGIN
        /* old계정에 대한 수익예산체크 */
        select @sOld_Bud_cd  = ISNULL(BUD_CD,''),
               @old_mony     =
               (CASE WHEN CD_YN = 'C' THEN
                    ISNULL(@old_C_mony,0) - ISNULL(@old_D_mony,0)
               ELSE
                    ISNULL(@old_D_mony,0) - ISNULL(@old_C_mony,0)
               END)
          from GCCACCTT
         where ACCT_CD = @old_acct_cd
           and BUD_CD IN ('1','2')  -- 수익(1),비용(2),구매(3),자본(4)
           /* OCS관련 수익계정은 임시작업으로 처리해준다. 차후 일일의료수입결의 프로그램이 완료되면 처리될 것임. */
           -- and ACCT_CD > '4' 4부터 수익계정이므로 >= 으로 변경처리함.
           -- 일일 의료수입 처리에서 별도로 추산및 집행액에대한 처리는 필요없을것임.
           -- 일일의료수입처리시에는 가전표만 처리하고 회계처리될때 여기에서 수익쪽 처리도 추산과 집행액 처리하도록...

           -- 2005 05 11 전도금 관련해서 비용예산계정으로 설정된것도 함께 처리되도록 비교조건 주석처리함.
           -- and ACCT_CD >= '4'
           -- BUD_CD에서 (1수익,2비용,3구매,4자본)으로 구분되어있는데  ACCT_CD 의 비교가 필요한가
        /* Sql Error Check */
        IF @@ERROR <> 0 BEGIN
            SELECT @retmsg = 'GCBGAGRT_IN_PROC : old 계정코드에 대한 예산편성구분정보 조회시 오류발생...'
            RETURN @@ERROR
        END
    END

--    IF (ISNULL(@new_acct_cd,'') <> '') BEGIN
    IF @new_acct_cd IS NOT NULL BEGIN
        /* new계정에 대한 수익예산체크 */
        select @sNew_Bud_cd  = ISNULL(BUD_CD,''),
               @new_mony     =
               (CASE WHEN CD_YN = 'C' THEN
                    ISNULL(@new_C_mony,0) - ISNULL(@new_D_mony,0)
               ELSE
                    ISNULL(@new_D_mony,0) - ISNULL(@new_C_mony,0)
               END)
          from GCCACCTT
         where ACCT_CD = @new_acct_cd
           and BUD_CD IN ('1','2')

           /* OCS관련 수익계정은 임시작업으로 처리해준다. 차후 일일의료수입결의 프로그램이 완료되면 처리될 것임. */
--           and ACCT_CD > '5'
--           and ACCT_CD >= '4'

        /* Sql Error Check */
        IF @@ERROR <> 0 BEGIN
            SELECT @retmsg = 'GCBGAGRT_IN_PROC : new 계정코드에 대한 예산편성구분정보 조회시 오류발생...'
            RETURN @@ERROR
        END
    END

    /********************************************************************************/
    /* 1.수익예산계정일 경우만 프로시져 수행                                        */
    /* 2.INSERT - 수입전표이고, 처리단계가 수입처리인것만 수행                      */
    /* 3.DELETE - 회계반려일 경우나 전표삭제인 경우 수행                            */
    /* 4.UPDATE - 수입전표이고. 수익예산계정일경우만 수행                           */
    /********************************************************************************/

    IF UPPER(@AState) = 'INSERT' BEGIN
        -- 수익계정이 수입, 지출, 대체전표로 발생되는 경우가 아니면 처리안함.
/* 2007-06-07 (*)
        IF ( @ASlp_cd not in ('1','2','3') ) or (@sNew_Bud_cd = '') or (@new_slp_act_cd < '7') or (@new_mony = 0) BEGIN
*/
        IF ( @ASlp_cd not in ('1','2','3','4') ) or (@sNew_Bud_cd = '') or (@new_slp_act_cd < '7') or (@new_mony = 0) BEGIN
            RETURN 0
        END

        -- 지출전표이면서 비용계정이면 처리안함.
        -- 수입전표이면서 비용계정인건에대한 예외처리를 위하여..
        -- 전도금인경우에는 수입전표에 대한 처리 절차를 실행하지 않도록 리턴시킨다.
/* 2007-06-07 (*)
        IF (( @ASlp_cd <> '1' )  AND (@sNew_Bud_cd = '2')) or
*/
        IF ((( @ASlp_cd <> '1' ) AND ( @ASlp_cd <> '4' )) AND (@sNew_Bud_cd = '2')) or
           (@new_slp_act_cd < '7') or (@new_mony = 0) BEGIN
            RETURN 0
        END
    END
    ELSE IF UPPER(@AState) = 'DELETE' BEGIN
        -- IF (@sOld_Bud_cd = '') or (@old_slp_act_cd < '7') or (@old_mony = 0)  BEGIN
        IF (@sOld_Bud_cd = '') or (@old_slp_act_cd < '7') or ((@old_D_mony = 0) AND (@old_C_mony = 0))  BEGIN
            RETURN 0
        END

        -- 수입전표이면서 비용계정발생에대한 처리데이터 여부 검사.
        -- 전도금인경우에는 수입전표에 대한 처리 절차를 실행하지 않도록 리턴시킨다.
/* 2007-06-07 (*)
        IF (( @ASlp_cd <> '1' ) AND (@sNew_Bud_cd = '2')) BEGIN
*/
        IF ((( @ASlp_cd <> '1' ) AND ( @ASlp_cd <> '4' )) AND (@sNew_Bud_cd = '2')) BEGIN
            RETURN 0
        END

    END
    ELSE IF UPPER(@AState) = 'UPDATE' BEGIN
        IF ((@sNew_Bud_cd = '') and (@sOld_Bud_cd = '')) BEGIN
            RETURN 0
        END

        -- 수입전표이면서 비용계정발생에대한 처리데이터 여부 검사.
        -- 전도금인경우에는 수입전표에 대한 처리 절차를 실행하지 않도록 리턴시킨다.
        -- 회계반려했던 자료면 처리제외.
/* 2007-06-07 (*)
        IF (( @ASlp_cd <> '1' ) AND (@sNew_Bud_cd = '2')) BEGIN
*/
        IF ((( @ASlp_cd <> '1' ) AND ( @ASlp_cd <> '4' )) AND (@sNew_Bud_cd = '2')) BEGIN
            RETURN 0
        END
    END

    /************************************************************************/
    /* 1. INSERT : 경리계전표 신규입력이거나 수입처리로 회계상태변경시      */
    /************************************************************************/
    IF (@old_slp_act_cd < '7') and (@new_slp_act_cd >= '7') BEGIN
        IF @AVendor IS NOT NULL BEGIN

            /* 채주가 부서일경우는 부서명을 넣어준다 */
            IF EXISTS
                ( select 1
                    from CCDEPART
                   where DEPT_CD = @AVendor
                )
            BEGIN
                select @sVendor = ISNULL(DEPT_NM, '')
                  from CCDEPART
                 where DEPT_CD = @AVendor
            END
            ELSE BEGIN
                SELECT @sVendor = @AVendor
            END

            /* Sql Error Check */
            IF @@ERROR <> 0 BEGIN
                SELECT @retmsg = 'GCBGAGRT_IN_PROC : 채주가 부서인 경우 부서명 조회시 오류발생...'
                RETURN @@ERROR
            END

        END

        /* 수익예산일 경우 */
        -- BUD_CD = 1이 수익예산임...
        -- 위쪽에서 기타 상황에대한 처리가 있긴 했지만
        -- 여기에서 BUD_CD = 1을 명시적으로 처리할 필요가 없는가
--        IF (@sNew_Bud_cd <> '') BEGIN
        IF (@sNew_Bud_cd <> '') AND (@new_acct_cd <> '513111' ) BEGIN


            -- 집행액과 추산액을 동시에 넣어준다.
            -- 회계전표에서 예산합의내용을 자동으로처리해주기때문에..
            insert into GCBGAGRT
                 ( BUD_DTE
                  ,BUD_SEQ
                  ,FIS_YR
                  ,COST_UNT
                  ,BUD_CD
                  ,ACCT_CD
                  ,BUD_SEQNO
                  ,FIS_MONTH
                  ,REGDTE
                  ,REG_USR
                  ,BUD_REQ_NO
                  ,ROWNO
                  ,ESTI_MONY
                  ,USED_MONY
                  ,AGRENO
                  ,TITLE
                  ,VENDOR
                  ,HOSPI
                  ,AGRE_STEP
                  ,WORK_VALUE )
            SELECT @new_fis_dte
                  ,3
                  ,SUBSTRING(@new_fis_dte, 1, 4)
                  ,RTRIM(@new_cost_unt)
                  ,RTRIM(@sNew_Bud_cd)
                  ,@new_acct_cd
                  ,1
                  ,SUBSTRING(@new_fis_dte,5,2)
                  ,CONVERT(VARCHAR(10), GETDATE(), 112)
                  ,RTRIM(@AUpdtps)
                  ,@new_fis_dte+@ASlp_cd+@new_bil_no
                  ,@new_rowno
                  -- 대변금액 - 차변금액을 입력한다.
                  -- 의문사항 -성격의 금액에 대한처리라면 -금액이 입력되므로 * -1하면 다시 +값이되고
                  -- 수익계정이 차변에 발생했다면 -금액이 입력되므로 정상처리될것임.
                  -- ESTI_MONY
                  ,@new_mony
                  -- USED_MONY
                  ,@new_mony
                  ,ISNULL(MAX(AGRENO),0) + 1
                  ,RTRIM(@ATitle)
                  ,RTRIM(@sVendor)
                  ,'1'
                  ,'3'
                  ,'GCBGAGRT_IN_PROC(INSERT):' + CONVERT(VARCHAR(8),GETDATE(),112)
             FROM GCBGAGRT
            WHERE BUD_DTE = @new_fis_dte

            /* Sql Error Check */
            IF @@ERROR <> 0 BEGIN
                SELECT @retmsg = 'GCBGAGRT_IN_PROC : GCBGAGRT Insert Error...'
                RETURN @@ERROR
            END
        END
    END
    /****************************************************************************/
    /* 2. UPDATE : 전표수정이면서, 전표번호는 변경없을 경우                     */
    /*             실제로 계정이나 금액은 회계반려 후 변경되므로 필요없는       */
    /*             로직이나 SQL상으로 계정이나 금액을 강제  수정할 경우를 위함. */
    /****************************************************************************/
    ELSE IF (@new_fis_dte = @old_fis_dte) and (@new_bil_no = @old_bil_no) and (@new_rowno = @old_rowno) BEGIN

        /* 계정코드나 부서코드가 변경된 경우 */
        IF (@new_acct_cd <> @old_acct_cd) or (@new_cost_unt <> @old_cost_unt) BEGIN

            /* old계정의 추산내역 삭제 */
            delete
              from GCBGAGRT
             where BUD_DTE    = @old_fis_dte
               and ACCT_CD    = @old_acct_cd
               and COST_UNT   = @old_cost_unt
               and BUD_CD     = @sOld_Bud_cd
               and ROWNO      = @old_rowno
               and AGRE_STEP  = '3'
               and BUD_SEQ    = 3
               and ESTI_MONY  = @old_mony


            /* Sql Error Check */
            IF @@ERROR <> 0 BEGIN
                SELECT @retmsg = 'GCBGAGRT_IN_PROC : GCBGAGRT Delete Error...'
                RETURN @@ERROR
            END

            /* new계정의 추산내역 입력 */
            insert into GCBGAGRT
                 ( BUD_DTE
                  ,BUD_SEQ
                  ,FIS_YR
                  ,COST_UNT
                  ,BUD_CD
                  ,ACCT_CD
                  ,BUD_SEQNO
                  ,FIS_MONTH
                  ,REGDTE
                  ,REG_USR
                  ,BUD_REQ_NO
                  ,ROWNO
                  ,ESTI_MONY
                  ,USED_MONY
                  ,AGRENO
                  ,TITLE
                  ,VENDOR
                  ,HOSPI
                  ,AGRE_STEP
                  ,WORK_VALUE )
            SELECT @new_fis_dte
                  ,3
                  ,SUBSTRING(@new_fis_dte, 1, 4)
                  ,RTRIM(@new_cost_unt)
                  ,RTRIM(@sNew_Bud_cd)
                  ,@new_acct_cd
                  ,1
                  ,SUBSTRING(@new_fis_dte,5,2)
                  ,CONVERT(VARCHAR(10), GETDATE(), 112)
                  ,RTRIM(@AUpdtps)
                  ,@new_fis_dte+@ASlp_cd+@new_bil_no
                  ,@new_rowno
                  -- 대변금액 - 차변금액을 입력한다.
                  -- ,ISNULL(@new_mony,0)
                  -- ,ISNULL(@new_mony,0)
                  -- ESTI_MONY
                  ,@new_mony
                  -- USED_MONY
                  ,@new_mony
                  ,ISNULL(MAX(AGRENO),0) + 1
                  ,RTRIM(@ATitle)
                  ,RTRIM(@sVendor)
                  ,'1'
                  ,'3'
                  ,'GCBGAGRT_IN_PROC(UPDATE):' + CONVERT(VARCHAR(8),GETDATE(),112)
             FROM GCBGAGRT
            WHERE BUD_DTE = @new_fis_dte

            /* Sql Error Check */
            IF @@ERROR <> 0 BEGIN
                SELECT @retmsg = 'GCBGAGRT_IN_PROC : GCBGAGRT Insert Error...'
                RETURN @@ERROR
            END
        END
    END
    /*******************************************************************************/
    /* 3. DELETE : 경리과전표삭제이거나, 수입처리상태에서 회계반려로 변경될 경우   */
    /*******************************************************************************/
    ELSE IF (@AState = 'DELETE') or ( (@old_slp_act_cd >= '7') and (@new_slp_act_cd < '7') ) BEGIN

        /* 추산지출 테이블 삭제 */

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
              ,ISNULL(WORK_VALUE,'|*|') + '|GCBGAGRT_IN_PROC-' + ISNULL(@AUpdtps,'*') + '|'
          from GCBGAGRT
         where BUD_DTE    = @old_fis_dte
           and ACCT_CD    = @old_acct_cd
           and COST_UNT   = @old_cost_unt
           and BUD_CD     = @sOld_Bud_cd
           and ROWNO      = @old_rowno
           and AGRE_STEP  = '3'
           and BUD_SEQ    = 3
           and ESTI_MONY  = @old_mony

        delete
          from GCBGAGRT
         where BUD_DTE    = @old_fis_dte
           and ACCT_CD    = @old_acct_cd
           and COST_UNT   = @old_cost_unt
           and BUD_CD     = @sOld_Bud_cd
           and ROWNO      = @old_rowno
           and BUD_SEQ    = 3
           and ESTI_MONY  = @old_mony


        /* Sql Error Check */
        IF @@ERROR <> 0 BEGIN
            SELECT @retmsg = 'GCBGAGRT_IN_PROC : GCBGAGRT Delete Error...'
            RETURN @@ERROR
        END
    END

    RETURN 0

GO
