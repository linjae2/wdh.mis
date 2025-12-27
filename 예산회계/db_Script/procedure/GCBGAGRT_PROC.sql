/*****************************************************************************/
/*  PROCEDURE 명 :   예산합의 프로시져                                       */
/*  DB 명        :   mis                                                     */
/*  Procedure ID :   GCBGAGRT_PROC                                           */
/*  내    용     :   사용부서나 경리과에서 가전표입력시 예산계정일경우 처리  */
/*  개발일자     :   2004.06                                                 */
/*  개 발 자     :                                                           */
/*****************************************************************************/


/* 이미 존재하는 프로시져이면 삭제한다. */
IF EXISTS
  ( select 1
     from sysobjects
    where type = 'P'
      and name = 'GCBGAGRT_PROC')
BEGIN
    DROP PROC GCBGAGRT_PROC
END
GO

/* 예산합의 프로시져 */
CREATE PROCEDURE GCBGAGRT_PROC
             ( @AState            VARCHAR(10)       /* 작업구분     */
              ,@AFis_dte          VARCHAR(10)       /* 회계일자     */
              ,@ASlp_cd           VARCHAR(02)       /* 전표구분     */
              ,@ABud_Slp_cd       VARCHAR(01)       /* 예산합의용 전표구분     */
              ,@ASeqno            VARCHAR(03)       /* 전표번호     */
              ,@ARowno            NUMERIC(3,0)      /* 행번호       */
              ,@AUpdtps           VARCHAR(05)       /* 사용자       */
              ,@ATitle            VARCHAR(70)       /* 적요         */
              ,@AVendor           VARCHAR(20)       /* 거래처       */
              ,@AEsti_mony        NUMERIC(16,2)     /* 추산액       */
              ,@old_cost_unt      VARCHAR(05)       /* old부서      */
              ,@new_cost_unt      VARCHAR(05)       /* new부서      */
              ,@old_acct_cd       VARCHAR(09)       /* old계정      */
              ,@new_acct_cd       VARCHAR(09)       /* new계정      */
              ,@old_slp_act_cd    VARCHAR(02)       /* old단계      */
              ,@new_slp_act_cd    VARCHAR(02)       /* new단계      */
              ,@old_bud_agre_no   VARCHAR(12)       /* old합의번호  */
              ,@new_bud_agre_no   VARCHAR(12)       /* new합의번호  */
              ,@old_hospi         VARCHAR(01)       /* old 사업장   */
              ,@new_hospi         VARCHAR(01)       /* new 사업장   */
              ,@retmsg            VARCHAR(300) OUTPUT) /* 에러메세지   */
AS
  DECLARE
    @sOld_Bud_agre_yn   VARCHAR(01),    /* old계정에 대한 예산합의 여부 */
    @sOld_Bud_cd        VARCHAR(01),    /* old계정에 대한 예산편성 구분 */
    @sNew_Bud_agre_yn   VARCHAR(01),    /* new계정에 대한 예산합의 여부 */
    @sNew_Bud_cd        VARCHAR(01),    /* new계정에 대한 예산편성 구분 */
    @sVendor            VARCHAR(50)     /* 거래처(채주)                 */

    /* Variable Initialize */
    SELECT @sOld_Bud_agre_yn    = 'N'
    SELECT @sOld_Bud_cd         = ''
    SELECT @sNew_Bud_agre_yn    = 'N'
    SELECT @sNew_Bud_cd         = ''
    SELECT @sVendor             = ''

    -- DEBUG
    -- insert into debug values(@AState,@AFis_dte,@ASlp_cd,@ABud_Slp_cd,@ASeqno,@ARowno,@AUpdtps,@ATitle,@AVendor,@AEsti_mony,@old_cost_unt,@new_cost_unt,@old_acct_cd,@new_acct_cd,@old_slp_act_cd,@new_slp_act_cd,@old_bud_agre_no,@new_bud_agre_no,@old_hospi,@new_hospi,@retmsg)


    IF (ISNULL(@old_acct_cd,'') <> '') BEGIN

        /* old계정에 대한 예산합의여부, 예산편성구분 */
        select @sOld_Bud_agre_yn = ISNULL(BUD_AGRE_YN,'N'),
               @sOld_Bud_cd      = ISNULL(BUD_CD,'')
          from GCCACCTT
         where ACCT_CD = @old_acct_cd
           /* 비용,구매,자본계정도 포함시켜야 한다. (05-01-26) */
           /* 수익, 비용, 구매, 자본 */
           /* 수익인 경우는 GCBGAGRT_IN_PROC에서 처리함. */
           and BUD_CD  IN ('2', '3', '4')

        /* Sql Error Check */
        IF @@ERROR <> 0 BEGIN
            SELECT @retmsg = 'GCBGAGRT_PROC : old 계정코드에 대한 예산합의여부,예산편성구분정보 조회시 오류발생...'
-- DEBUG
        --             insert into debug values(@AState,@AFis_dte,@ASlp_cd,@ABud_Slp_cd,@ASeqno,@ARowno,@AUpdtps,@ATitle,@AVendor,@AEsti_mony,@old_cost_unt,@new_cost_unt,@old_acct_cd,@new_acct_cd,@old_slp_act_cd,@new_slp_act_cd,@old_bud_agre_no,@new_bud_agre_no,@old_hospi,@new_hospi,@retmsg)
            RETURN @@ERROR
        END

    END

    IF (ISNULL(@new_acct_cd,'') <> '') BEGIN
        /* new계정에 대한 예산합의여부, 예산편성구분 */
        select @sNew_Bud_agre_yn = ISNULL(BUD_AGRE_YN,'N'),
               @sNew_Bud_cd      = ISNULL(BUD_CD,'')
          from GCCACCTT
         where ACCT_CD = @new_acct_cd
           /* 비용,구매,자본계정도 포함시켜야 한다. (05-01-26) */
           --('12191','12431','21821','21831','21832')
           -- 지출결의서 상에서 처리되는 자본관련계정(BUD_CD = 4)인 자료의 처리를 위해서..
           and BUD_CD  IN ('2', '3', '4')

        /* Sql Error Check */
        IF @@ERROR <> 0 BEGIN
            SELECT @retmsg = 'GCBGAGRT_PROC : new 계정코드에 대한 예산합의여부,예산편성구분정보 조회시 오류발생...'
-- DEBUG             insert into debug values(@AState,@AFis_dte,@ASlp_cd,@ABud_Slp_cd,@ASeqno,@ARowno,@AUpdtps,@ATitle,@AVendor,@AEsti_mony,@old_cost_unt,@new_cost_unt,@old_acct_cd,@new_acct_cd,@old_slp_act_cd,@new_slp_act_cd,@old_bud_agre_no,@new_bud_agre_no,@old_hospi,@new_hospi,@retmsg)
            RETURN @@ERROR
        END
    END

    --// 513111 "직원의료비 감면"계정이 대체결의서로 발생했는지 검사.
    if (@ASlp_cd = '3') AND (@new_acct_cd <> '513111' )
    begin
    --// 전도금정산 결의요청서가 대체로 발생했는지 검사.
        if (@ASlp_cd = '3') AND (@ABud_Slp_cd <> '9')
        begin
            --// 전도금 정산 대체결의서가 아닌경우 대체결의서는 처리하지 않고 빠져나간다.
-- DEBUG             insert into debug values(@AState,@AFis_dte,@ASlp_cd,@ABud_Slp_cd,@ASeqno,@ARowno,@AUpdtps,@ATitle,@AVendor,@AEsti_mony,@old_cost_unt,@new_cost_unt,@old_acct_cd,@new_acct_cd,@old_slp_act_cd,@new_slp_act_cd,@old_bud_agre_no,@new_bud_agre_no,@old_hospi,@new_hospi,@retmsg)
            RETURN 0
        end
    end

    /*
       비용계정이 수입전표로 발생할때는 예산관련처리가 없는가
       비용계정에대한 집행이취소되고
       비용계정으로 현금 XXX / 단순일반직인건비 XXX 라고
       분개가이루어질때 처리는...어떻게 처리되는가 확인해야함.
    */

    /********************************************************************************/
    /* 1.예산합의계정만 프로시져 수행                                               */
    /* 2.INSERT - 일반지출전표이고, 처리단계가 예산합의인것만 수행                  */
    /* 3.DELETE - 합의이후 단계인것만 수행                                          */
    /* 4.UPDATE - 지출/자동지출전표이고. 예산합의계정일경우만 것만 수행             */
    /********************************************************************************/

    IF UPPER(@AState) = 'INSERT' BEGIN
        --// 예산합의계정이 아니거나
        --// 예산합의(3) 처리(7) 가 아니거나
        --// 금액이 0인경우
        --// 지출(2)전표가 아닌경우는 처리제외
        --// 예산합의계정여부를검사할때 Y가 아닌것으로 체크해야하지 않나 가령 'N'이입력되어있을경우는
        --// IF (@sNew_Bud_agre_yn = '') or (@new_slp_act_cd not in ('3','7')) or (@AEsti_mony = 0) or (@ASlp_cd <> '2') BEGIN
        --// IF (@sNew_Bud_agre_yn = 'N') or (@new_slp_act_cd not in ('3','7')) or (@AEsti_mony = 0) or (@ASlp_cd NOT IN ('1','2')) BEGIN
        --// 전도금 정산서가 대체결의서로 작성될경우를 위해 대체(3)도 처리하도록...
        IF (@sNew_Bud_agre_yn = 'N') or (@new_slp_act_cd not in ('3','7')) or (@AEsti_mony = 0) or (@ASlp_cd NOT IN ('1','2','3'))  BEGIN
-- DEBUG               insert into debug values(@AState,@AFis_dte,@ASlp_cd,@ABud_Slp_cd,@ASeqno,@ARowno,@AUpdtps,@ATitle,@AVendor,@AEsti_mony,@old_cost_unt,@new_cost_unt,@old_acct_cd,@new_acct_cd,@old_slp_act_cd,@new_slp_act_cd,@old_bud_agre_no,@new_bud_agre_no,@old_hospi,@new_hospi,@retmsg)
            RETURN 0
        END

        --// 수입전표이면서 비용예산으로 설정된 계정이 아니면 처리안함.
        --// 수익예산(수입전표)는 GCBGAGRT_IN_PORC프로시져에서 처리한다.
        IF ( @ASlp_cd = '1') AND ( @sNew_Bud_cd <> '2') BEGIN
-- DEBUG               insert into debug values(@AState,@AFis_dte,@ASlp_cd,@ABud_Slp_cd,@ASeqno,@ARowno,@AUpdtps,@ATitle,@AVendor,@AEsti_mony,@old_cost_unt,@new_cost_unt,@old_acct_cd,@new_acct_cd,@old_slp_act_cd,@new_slp_act_cd,@old_bud_agre_no,@new_bud_agre_no,@old_hospi,@new_hospi,@retmsg)
            RETURN 0
        END
    END
    ELSE IF UPPER(@AState) = 'DELETE' BEGIN
        --// 예산합의게정이 아닐경우
        --// 처리단계가 예산합의(3) 이하일경우 (1:부서결재, 2:예산반려)
        --// 금액이 0인경우.
        IF (@sOld_Bud_agre_yn = 'N') or (@old_slp_act_cd < '3') or (@AEsti_mony = 0)  BEGIN
-- DEBUG               insert into debug values(@AState,@AFis_dte,@ASlp_cd,@ABud_Slp_cd,@ASeqno,@ARowno,@AUpdtps,@ATitle,@AVendor,@AEsti_mony,@old_cost_unt,@new_cost_unt,@old_acct_cd,@new_acct_cd,@old_slp_act_cd,@new_slp_act_cd,@old_bud_agre_no,@new_bud_agre_no,@old_hospi,@new_hospi,@retmsg)
            RETURN 0
        END

        --// 수입전표이면서 비용예산으로 설정된 계정이 아니면 처리안함.
        --// 수익예산(수입전표)는 GCBGAGRT_IN_PORC프로시져에서 처리한다.
        IF ( @ASlp_cd = '1') AND ( @sNew_Bud_cd <> '2') BEGIN
-- DEBUG               insert into debug values(@AState,@AFis_dte,@ASlp_cd,@ABud_Slp_cd,@ASeqno,@ARowno,@AUpdtps,@ATitle,@AVendor,@AEsti_mony,@old_cost_unt,@new_cost_unt,@old_acct_cd,@new_acct_cd,@old_slp_act_cd,@new_slp_act_cd,@old_bud_agre_no,@new_bud_agre_no,@old_hospi,@new_hospi,@retmsg)
            RETURN 0
        END
    END
    /* 미지급비용계정으로 수정할 경우 예산정보 삭제하는것을 막기 위하여 조건추가함. (05-01-24) */
    ELSE IF UPPER(@AState) = 'UPDATE' BEGIN
        --// 처리단계가 예산반려(2) 감사합의(5)가 아니경우
        --// 예산합의계정이 아닌경우
        --// 미지급비용으로 계정이 변경되는 경우
        --// IF ( @ASlp_cd NOT IN ('1', '2', '3', '5') ) or ((@sNew_Bud_agre_yn = 'N') and (@sOld_Bud_agre_yn = 'N')) or ( @new_acct_cd in ('21690', '21630')) BEGIN
        --// 전도금 정산서가 대체결의서로 발생됐을때 처리하기 위해서.
        IF ( @ASlp_cd NOT IN ('1', '2', '3', '5') ) or ((@sNew_Bud_agre_yn = 'N') and (@sOld_Bud_agre_yn = 'N')) BEGIN
-- DEBUG               insert into debug values(@AState,@AFis_dte,@ASlp_cd,@ABud_Slp_cd,@ASeqno,@ARowno,@AUpdtps,@ATitle,@AVendor,@AEsti_mony,@old_cost_unt,@new_cost_unt,@old_acct_cd,@new_acct_cd,@old_slp_act_cd,@new_slp_act_cd,@old_bud_agre_no,@new_bud_agre_no,@old_hospi,@new_hospi,@retmsg)
            RETURN 0
        END

        -- // ( @new_acct_cd in ('21690', '21630')
        -- // 재무회계에서 계정과목 수정시 예산합의 자료에 영향을 미치지 않도록 리턴하기위해서..
        IF  (@sNew_Bud_agre_yn = 'N') OR -- 변경된 계정과목이 예산합의계정이 아닌경우
            (EXISTS (SELECT 1 FROM GCCACCTT WHERE ACCMODIFY = 'Y' AND ACCT_CD = @old_acct_cd) AND
             @old_acct_cd <> @new_acct_cd) BEGIN  -- 계정과목이 변경되었는지 확인하기위해서...
            -- 계정과목 관리에서 재무회계프로그램에서 계정을 수정하도록 허용된 계정이 수정되는 경우...
-- DEBUG               insert into debug values(@AState,@AFis_dte,@ASlp_cd,@ABud_Slp_cd,@ASeqno,@ARowno,@AUpdtps,@ATitle,@AVendor,@AEsti_mony,@old_cost_unt,@new_cost_unt,@old_acct_cd,@new_acct_cd,@old_slp_act_cd,@new_slp_act_cd,@old_bud_agre_no,@new_bud_agre_no,@old_hospi,@new_hospi,@retmsg)
            RETURN 0
        END

        --// 수입전표이면서 비용예산으로 설정된 계정이 아니면 처리안함.
        --// 수익예산(수입전표)는 GCBGAGRT_IN_PORC프로시져에서 처리한다.
        IF ( @ASlp_cd = '1') AND ( @sNew_Bud_cd <> '2') BEGIN
-- DEBUG               insert into debug values(@AState,@AFis_dte,@ASlp_cd,@ABud_Slp_cd,@ASeqno,@ARowno,@AUpdtps,@ATitle,@AVendor,@AEsti_mony,@old_cost_unt,@new_cost_unt,@old_acct_cd,@new_acct_cd,@old_slp_act_cd,@new_slp_act_cd,@old_bud_agre_no,@new_bud_agre_no,@old_hospi,@new_hospi,@retmsg)
            RETURN 0
        END
    END

    /* 예산합의번호 신규설정시  */
    IF (ISNULL(@old_bud_agre_no,'') = '') and (ISNULL(@new_bud_agre_no,'') <> '') BEGIN
        IF (ISNULL(@AVendor,'') <> '') BEGIN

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
                SELECT @retmsg = 'GCBGAGRT_PROC : 채주가 부서인 경우 부서명 조회시 오류발생...'
-- DEBUG                   insert into debug values(@AState,@AFis_dte,@ASlp_cd,@ABud_Slp_cd,@ASeqno,@ARowno,@AUpdtps,@ATitle,@AVendor,@AEsti_mony,@old_cost_unt,@new_cost_unt,@old_acct_cd,@new_acct_cd,@old_slp_act_cd,@new_slp_act_cd,@old_bud_agre_no,@new_bud_agre_no,@old_hospi,@new_hospi,@retmsg)
                RETURN @@ERROR
            END

        END

        /* 예산합의여부값이 있을때 */
        --// 예산추산지출내역 테이블에 인서트한다.
        --// IF (@sNew_Bud_agre_yn <> '') BEGIN
        IF (@sNew_Bud_agre_yn = 'Y') BEGIN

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
                  ,AGRE_STEP )
            values( SUBSTRING(@new_bud_agre_no,1,8)
                  ,1        /* interface 정보 */
                  ,SUBSTRING(@new_bud_agre_no, 1, 4)
                  ,RTRIM(@new_cost_unt)
                  ,RTRIM(@sNew_Bud_cd)
                  ,@new_acct_cd
                  ,1      /* 예산 항목번호 */ --// 예산형태 : 현재 항상 '1' 다른값은
                  ,SUBSTRING(@new_bud_agre_no,5,2)
                  ,CONVERT(VARCHAR(10), GETDATE(), 112)
                  ,RTRIM(@AUpdtps)
                  ,@AFis_dte+@ASlp_cd+@ASeqno
                  ,@ARowno
                  ,ISNULL(@AEsti_mony,0)
                  ,ISNULL(@AEsti_mony,0)        /* 예산합의시 집행액도 같이 넣어줌. (05-01-24) */
                  ,CONVERT(NUMERIC(4,0), SUBSTRING(@new_bud_agre_no,9,4)) --// 합의번호
                  ,RTRIM(@ATitle)
                  ,RTRIM(@sVendor)
                  ,'1'   /* 무조건 본원으로 넣음. (05-01-13) */
                  ,'3' ) /* 합의단계 합의-3 (@new_slp_act_cd)*/

            /* Sql Error Check */
            IF @@ERROR <> 0 BEGIN
                SELECT @retmsg = 'GCBGAGRT_PROC : GCBGAGRT Insert Error...'
-- DEBUG                   insert into debug values(@AState,@AFis_dte,@ASlp_cd,@ABud_Slp_cd,@ASeqno,@ARowno,@AUpdtps,@ATitle,@AVendor,@AEsti_mony,@old_cost_unt,@new_cost_unt,@old_acct_cd,@new_acct_cd,@old_slp_act_cd,@new_slp_act_cd,@old_bud_agre_no,@new_bud_agre_no,@old_hospi,@new_hospi,@retmsg)
                RETURN @@ERROR
            END
        END  --// IF (@sNew_Bud_agre_yn = 'Y') BEGIN

    END --// /* 예산합의번호 신규설정시  */

    /* 예산합의이후에서 (예산반려(2) or 합의취소(4) or 회계반려(6) 로 변경 */
    ELSE IF (@old_slp_act_cd >= '3') and (@new_slp_act_cd in ('2', '4', '6') ) BEGIN

            --// 현재 여기에서 문제발생중
            --// 예산부서에서 이미 합의된 건이 회계처리에서 회계반려후 재처리하는 과정에서
            --// 예산합의 정보가 없어짐.


        /* 예산반려 */
        IF ( (@new_slp_act_cd = '2') and (@sOld_Bud_agre_yn = 'Y') ) BEGIN

            /* 추산지출 테이블 삭제 */
            delete
              from GCBGAGRT
             where BUD_DTE    = SUBSTRING(@old_bud_agre_no, 1, 8)
               and ACCT_CD    = @old_acct_cd
               and AGRENO     = CONVERT(NUMERIC, SUBSTRING(@old_bud_agre_no,9,4))
               and ROWNO      = @ARowno
               and BUD_SEQ    = 1
               and BUD_CD     = @sOld_Bud_cd
               and COST_UNT   = @old_cost_unt
               and AGRE_STEP  = '3'

            /* Sql Error Check */
            IF @@ERROR <> 0 BEGIN
                SELECT @retmsg = 'GCBGAGRT_PROC : GCBGAGRT Delete Error...'
-- DEBUG                   insert into debug values(@AState,@AFis_dte,@ASlp_cd,@ABud_Slp_cd,@ASeqno,@ARowno,@AUpdtps,@ATitle,@AVendor,@AEsti_mony,@old_cost_unt,@new_cost_unt,@old_acct_cd,@new_acct_cd,@old_slp_act_cd,@new_slp_act_cd,@old_bud_agre_no,@new_bud_agre_no,@old_hospi,@new_hospi,@retmsg)
                RETURN @@ERROR
            END
        END
        /* 합의취소 */
        --// 회계반려인경우도 동일한 처리...
        --// 회계반려인경우의 처리를 별도로 분리해야될거 같음.
        --// 예산반려나 합의취소인경우만 실행되도록 조건변경함.
        ELSE IF (@sOld_Bud_agre_yn = 'Y') BEGIN
            /* 이미 회계반려했던 건일 경우 다시 회계반려시 키중복 에러가 나므로 기존자료는 삭제한다. (04-12-20) */
            --// 검사후 삭제할 필요가있는가
            --// 존재하면 무조건 삭제해야한다면 검사조건으로 그대로 삭제하면될거 같음...
            IF EXISTS ( SELECT 1
                          FROM GCBGAGRT
                         where BUD_DTE    = SUBSTRING(@old_bud_agre_no,1,8)
                           and ACCT_CD    = @old_acct_cd
                           and AGRENO     = CONVERT(NUMERIC, SUBSTRING(@old_bud_agre_no,9,4))
                           and ROWNO      = @ARowno
                           and BUD_SEQ    = 1
                           and BUD_CD     = @sOld_Bud_cd
                           and COST_UNT   = (CASE @old_acct_cd WHEN '12350' THEN '21CA' else @old_cost_unt END)
                           --// 의료장비이면 의공실 부서코드로 대체한다.
                           and AGRE_STEP  = @new_slp_act_cd
                       ) BEGIN

                delete GCBGAGRT
                 where BUD_DTE    = SUBSTRING(@old_bud_agre_no,1,8)
                   and ACCT_CD    = @old_acct_cd
                   and AGRENO     = CONVERT(NUMERIC, SUBSTRING(@old_bud_agre_no,9,4))
                   and ROWNO      = @ARowno
                   and BUD_SEQ    = 1
                   and BUD_CD     = @sOld_Bud_cd
                   and COST_UNT   = (CASE @old_acct_cd WHEN '12350' THEN '21CA' else @old_cost_unt END)
                   and AGRE_STEP  = @new_slp_act_cd

                IF @@ERROR <> 0 BEGIN
                    SELECT @retmsg = 'GCBGAGRT_PROC : 합의취소시 GCBGAGRT Delete Error...'
-- DEBUG                       insert into debug values(@AState,@AFis_dte,@ASlp_cd,@ABud_Slp_cd,@ASeqno,@ARowno,@AUpdtps,@ATitle,@AVendor,@AEsti_mony,@old_cost_unt,@new_cost_unt,@old_acct_cd,@new_acct_cd,@old_slp_act_cd,@new_slp_act_cd,@old_bud_agre_no,@new_bud_agre_no,@old_hospi,@new_hospi,@retmsg)
                    RETURN @@ERROR
                END
            END

            --// 예산합의(3)상태의 자료를 취소일자와 수정자, 처리단계및 집행금액을 수정한다.
            update GCBGAGRT
               set CANCEL_DTE = CONVERT(VARCHAR(10), GETDATE(), 112)
                  ,UPDTPS     = @AUpdtps
                              --// 합의자료를 회계반려 상태로 변경하지 못하도록...
                  ,AGRE_STEP  = (CASE WHEN @new_slp_act_cd = '6' THEN '3' ELSE @new_slp_act_cd END)
                              --// 회계반려일 경우는 금액변동을 막는다.
                  ,USED_MONY  = (CASE WHEN @new_slp_act_cd = '6' THEN USED_MONY ELSE 0 END)
             where BUD_DTE    = SUBSTRING(@old_bud_agre_no,1,8)
               and ACCT_CD    = @old_acct_cd
               and AGRENO     = CONVERT(NUMERIC, SUBSTRING(@old_bud_agre_no,9,4))
               and ROWNO      = @ARowno
               and BUD_SEQ    = 1
               and BUD_CD     = @sOld_Bud_cd
               and COST_UNT   = (CASE @old_acct_cd WHEN '12350' THEN '21CA' else @old_cost_unt END)
               and AGRE_STEP  = '3'

            /* Sql Error Check */
            IF @@ERROR <> 0 BEGIN
                SELECT @retmsg = 'GCBGAGRT_PROC : 합의취소시 GCBGAGRT Update Error...'
-- DEBUG                   insert into debug values(@AState,@AFis_dte,@ASlp_cd,@ABud_Slp_cd,@ASeqno,@ARowno,@AUpdtps,@ATitle,@AVendor,@AEsti_mony,@old_cost_unt,@new_cost_unt,@old_acct_cd,@new_acct_cd,@old_slp_act_cd,@new_slp_act_cd,@old_bud_agre_no,@new_bud_agre_no,@old_hospi,@new_hospi,@retmsg)
                RETURN @@ERROR
            END
        END
    END

    /* 지출완료시 */
    ELSE IF (@old_slp_act_cd <> '8') and (@new_slp_act_cd  = '8') BEGIN

        /* 추산지출 테이블에 집행액 설정 */
        update GCBGAGRT
           set USED_MONY = ISNULL(@AEsti_mony, 0)
         where BUD_DTE   = SUBSTRING(@old_bud_agre_no, 1, 8)
           and ACCT_CD   = @new_acct_cd
           and AGRENO    = CONVERT(NUMERIC, SUBSTRING(@old_bud_agre_no,9,4))
           and ROWNO     = @ARowno
           and AGRE_STEP = '3'
           and BUD_SEQ   = 1        /* interface 정보 */
           and BUD_CD    = @sNew_Bud_cd
           and COST_UNT  = @new_cost_unt

        /* Sql Error Check */
        IF @@ERROR <> 0 BEGIN
            SELECT @retmsg = 'GCBGAGRT_PROC : 지출완료시 GCBGAGRT Update Error...'
-- DEBUG               insert into debug values(@AState,@AFis_dte,@ASlp_cd,@ABud_Slp_cd,@ASeqno,@ARowno,@AUpdtps,@ATitle,@AVendor,@AEsti_mony,@old_cost_unt,@new_cost_unt,@old_acct_cd,@new_acct_cd,@old_slp_act_cd,@new_slp_act_cd,@old_bud_agre_no,@new_bud_agre_no,@old_hospi,@new_hospi,@retmsg)
            RETURN @@ERROR
        END
    END

    /* 지출완료취소시 */
    ELSE IF (@old_slp_act_cd  = '8') and (@new_slp_act_cd <> '8') BEGIN

        /* 추산지출 테이블에 집행액 0 설정 */
        update GCBGAGRT
           set USED_MONY = 0
         where BUD_DTE   = SUBSTRING(@old_bud_agre_no, 1, 8)
           and ACCT_CD   = @old_acct_cd
           and AGRENO    = CONVERT(NUMERIC(4,0), SUBSTRING(@old_bud_agre_no,9,4))
           and ROWNO     = @ARowno
           and AGRE_STEP = '3'
           and BUD_SEQ   = 1        /* interface 정보 */
           and BUD_CD    = @sOld_Bud_cd
           and COST_UNT  = @old_cost_unt

        /* Sql Error Check */
        IF @@ERROR <> 0 BEGIN
            SELECT @retmsg = 'GCBGAGRT_PROC : 지출완료취소시 GCBGAGRT Update Error...'
-- DEBUG               insert into debug values(@AState,@AFis_dte,@ASlp_cd,@ABud_Slp_cd,@ASeqno,@ARowno,@AUpdtps,@ATitle,@AVendor,@AEsti_mony,@old_cost_unt,@new_cost_unt,@old_acct_cd,@new_acct_cd,@old_slp_act_cd,@new_slp_act_cd,@old_bud_agre_no,@new_bud_agre_no,@old_hospi,@new_hospi,@retmsg)
            RETURN @@ERROR
        END
    END

    /* 예산합의된 상태에서 계정이나 부서코드는 그대로.. */
    ELSE IF (@old_slp_act_cd = @new_slp_act_cd) and (@old_slp_act_cd = '3') BEGIN

        -- // 바뀌기 전후가 모두 예산 합의 계정일 경우만.
        IF (@sOld_Bud_agre_yn = 'Y') AND (@sNew_Bud_agre_yn = 'N') BEGIN

            /* 지출처리금액이나 지출처리일자가 바뀔 경우 전표번호도 같이 수정해줘야 함....(05-02-03) */
            IF (@old_cost_unt = @new_cost_unt) and (@old_acct_cd = @new_acct_cd) BEGIN
                update GCBGAGRT
                   set ESTI_MONY  = ISNULL(@AEsti_mony,0),
                       USED_MONY  = ISNULL(@AEsti_mony,0),
                       BUD_REQ_NO = @AFis_dte+@ASlp_cd+@ASeqno --// 예산합의전표번호 or 구매요구서 번호
                 where BUD_DTE    = SUBSTRING(@old_bud_agre_no, 1, 8)
                   and ACCT_CD    = @old_acct_cd
                   and AGRENO     = CONVERT(NUMERIC(4,0), SUBSTRING(@old_bud_agre_no,9,4))
                   and ROWNO      = @ARowno
                   and BUD_SEQ    = 1        /* interface 정보 */
                   and BUD_CD     = @sNew_Bud_cd
                   and COST_UNT   = @old_cost_unt

                /* Sql Error Check */
                IF @@ERROR <> 0 BEGIN
                    SELECT @retmsg = 'GCBGAGRT_PROC : 추산지출테이블에 추산액수정 GCBGAGRT Update Error...'
-- DEBUG                       insert into debug values(@AState,@AFis_dte,@ASlp_cd,@ABud_Slp_cd,@ASeqno,@ARowno,@AUpdtps,@ATitle,@AVendor,@AEsti_mony,@old_cost_unt,@new_cost_unt,@old_acct_cd,@new_acct_cd,@old_slp_act_cd,@new_slp_act_cd,@old_bud_agre_no,@new_bud_agre_no,@old_hospi,@new_hospi,@retmsg)
                    RETURN @@ERROR
                END
            END
            ELSE BEGIN
                /* 추산지출 테이블에 변경된 정보로 신규등록 */
                IF (@sNew_Bud_agre_yn = 'Y') BEGIN

                    /* 합의전표일때 계정이나 부서를 변경시엔 기존정보는 삭제하고 새로운 계정이나 부서에 해당하는 정보를 추가입력한다. */
                    --// 삭제라는 의미가 기존자료를 합의취소(4)로 변경을 뜻하는 건지
                    --// 합의취소로 변경후에 신규 예산합의(3)자료로 INSERT를 의미하는건지
                    update GCBGAGRT
                       set CANCEL_DTE = CONVERT(VARCHAR(10), GETDATE(), 112)
                          ,UPDTPS     = @AUpdtps
                          ,AGRE_STEP  = '4'
                          ,WORK_VALUE = 'GCBGAGRT_PROC -> ' + CONVERT(VARCHAR,GETDATE())
                     where BUD_DTE    = SUBSTRING(@old_bud_agre_no, 1, 8)
                       and ACCT_CD    = @old_acct_cd
                       and AGRENO     = CONVERT(NUMERIC(4,0), SUBSTRING(@old_bud_agre_no,9,4))
                       and ROWNO      = @ARowno
                       and BUD_SEQ    = 1
                       and BUD_CD     = @sOld_Bud_cd
                       and COST_UNT = (CASE @old_acct_cd WHEN '12350' THEN '21CA' ELSE @old_cost_unt END)

                    /* Sql Error Check */
                    IF @@ERROR <> 0 BEGIN
                        SELECT @retmsg = 'GCBGAGRT_PROC : 합의전표일때 계정이나 부서변경시 GCBGAGRT Update Error...'
-- DEBUG                           insert into debug values(@AState,@AFis_dte,@ASlp_cd,@ABud_Slp_cd,@ASeqno,@ARowno,@AUpdtps,@ATitle,@AVendor,@AEsti_mony,@old_cost_unt,@new_cost_unt,@old_acct_cd,@new_acct_cd,@old_slp_act_cd,@new_slp_act_cd,@old_bud_agre_no,@new_bud_agre_no,@old_hospi,@new_hospi,@retmsg)
                        RETURN @@ERROR
                    END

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
                             ,AGRE_STEP)
                     values(  SUBSTRING(@new_bud_agre_no, 1, 8)
                             ,1     /* interface 정보 */
                             ,SUBSTRING(SUBSTRING(@new_bud_agre_no, 1, 8), 1, 4)
                             ,RTRIM(@new_cost_unt)
                             ,RTRIM(@sNew_Bud_cd)
                             ,@new_acct_cd
                             ,1     /*예산항목번호*/
                             ,SUBSTRING(SUBSTRING(@new_bud_agre_no, 1,8), 5, 2)
                             ,CONVERT(VARCHAR(10), GETDATE(), 112)
                             ,RTRIM(@AUpdtps)
                             ,@AFis_dte+@ASlp_cd+@ASeqno
                             ,@ARowno
                             ,ISNULL(@AEsti_mony,0)
                             ,ISNULL(@AEsti_mony,0)
                             ,CONVERT(NUMERIC(4,0), SUBSTRING(@new_bud_agre_no,9,4))
                             ,RTRIM(@ATitle)
                             ,RTRIM(@AVendor)
                             ,'1'   /* 무조건 본원으로 넣음. (05-01-13) */
                             ,'3')  /* 합의단계 -3 */
        
                    /* Sql Error Check */
                    IF @@ERROR <> 0 BEGIN
                        SELECT @retmsg = 'GCBGAGRT_PROC : GCBGAGRT Insert Error...'
-- DEBUG                           insert into debug values(@AState,@AFis_dte,@ASlp_cd,@ABud_Slp_cd,@ASeqno,@ARowno,@AUpdtps,@ATitle,@AVendor,@AEsti_mony,@old_cost_unt,@new_cost_unt,@old_acct_cd,@new_acct_cd,@old_slp_act_cd,@new_slp_act_cd,@old_bud_agre_no,@new_bud_agre_no,@old_hospi,@new_hospi,@retmsg)
                        RETURN @@ERROR
                    END
                END
            END
        END            
    END

    RETURN 0
GO


