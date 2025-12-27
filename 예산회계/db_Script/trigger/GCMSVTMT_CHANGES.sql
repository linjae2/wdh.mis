/*****************************************************************************/
/*  TRIGGER 명   :   예금거래내역 트리거                                     */
/*  DB 명        :   mis                                                     */
/*  Procedure ID :   GCMSVTMT_CHANGES                                        */
/*  내    용     :   예금거래내역등록시 예금거래일별등록                     */
/*  개발일자     :   2004.06                                                 */
/*  개 발 자     :                                                           */
/*****************************************************************************/

/* 이미 존재하는 트리거이면 삭제한다. */
IF EXISTS 
  ( select 1 
     from sysobjects 
    where type = 'TR'
      and name = 'GCMSVTMT_CHANGES')
BEGIN
    DROP TRIGGER GCMSVTMT_CHANGES
END
GO

/* 예금거래내역 트리거 */
CREATE TRIGGER GCMSVTMT_CHANGES ON GCMSVTMT FOR INSERT, DELETE
AS
    DECLARE
        @g_state       VARCHAR(10)     , /* 상태 */
        @g_old_cnt     INT             , /* 삭제 */ 
        @g_new_cnt     INT             , /* 입력 */   
        @iERROR        int             ,
        @iKEY          VARCHAR(10)       /* 프린트키값 */
 
    /* 변수선언 */
    DECLARE
        @fcash_yn      VARCHAR(1)      ,  /* 수입지출거래'Y'/대체거래 구분'N'*/
        @fsvg_trs_cd   NUMERIC(2,0)    ,
        @fnew_yn       VARCHAR(1)      ,  /* 신규여부 */
        @ftot_dsum     NUMERIC(16, 2)  ,  
        @ftot_csum     NUMERIC(16, 2) 

    /* Delete Value */
    DECLARE
        @old_FUNDS_KND_CD    VARCHAR(2)     ,             
        @old_SVG_CD          VARCHAR(2)     ,             
        @old_BNK_CD          VARCHAR(2)     ,             
        @old_SEQNO           VARCHAR(5)     ,             
        @old_FIS_DTE         VARCHAR(8)     ,             
        @old_FIS_SEQNO       VARCHAR(10)    ,             
        @old_VALID           VARCHAR(1)     ,             
        @old_REG_USR         VARCHAR(5)     ,             
        @old_REGDTE          VARCHAR(10)    ,             
        @old_OCC_ACCT_CD     VARCHAR(9)     ,             
        @old_D_MONY          NUMERIC(16, 2) ,             
        @old_C_MONY          NUMERIC(16, 2) ,             
        @old_SDTE            VARCHAR(10)    ,             
        @old_EDTE            VARCHAR(10)    ,             
        @old_CHECK_NO        VARCHAR(8)     ,             
        @old_DUAL_IR_YN      VARCHAR(1)     ,             
        @old_DUAL_COTAX_YN   VARCHAR(1)     ,             
        @old_COMMENTS        VARCHAR(200)   ,             
        @old_SVG_TRS_CD      VARCHAR(2)     ,             
        @old_SLPNO           VARCHAR(13)    ,             
        @old_ROWNO           NUMERIC(3, 0)  ,             
        @old_LATEST          VARCHAR(1)                  
                                                            
    /* Insert Value */
    DECLARE
        @new_FUNDS_KND_CD    VARCHAR(2)     ,    
        @new_SVG_CD          VARCHAR(2)     ,    
        @new_BNK_CD          VARCHAR(2)     ,    
        @new_SEQNO           VARCHAR(5)     ,    
        @new_FIS_DTE         VARCHAR(8)     ,    
        @new_FIS_SEQNO       VARCHAR(10)    ,    
        @new_VALID           VARCHAR(1)     ,    
        @new_REG_USR         VARCHAR(5)     ,    
        @new_REGDTE          VARCHAR(10)    ,    
        @new_OCC_ACCT_CD     VARCHAR(9)     ,    
        @new_D_MONY          NUMERIC(16, 2) ,    
        @new_C_MONY          NUMERIC(16, 2) ,    
        @new_SDTE            VARCHAR(10)    ,    
        @new_EDTE            VARCHAR(10)    ,    
        @new_CHECK_NO        VARCHAR(8)     ,    
        @new_DUAL_IR_YN      VARCHAR(1)     ,    
        @new_DUAL_COTAX_YN   VARCHAR(1)     ,    
        @new_COMMENTS        VARCHAR(200)   ,    
        @new_SVG_TRS_CD      VARCHAR(2)     ,    
        @new_SLPNO           VARCHAR(13)    ,    
        @new_ROWNO           NUMERIC(3, 0)  ,    
        @new_LATEST          VARCHAR(1)          
    
    /* 변수초기화 */
    SELECT @fcash_yn            = 'Y'
    SELECT @fsvg_trs_cd         = 0
    SELECT @fnew_yn             = 'N'
    SELECT @ftot_dsum           = 0
    SELECT @ftot_csum           = 0
  
    /* Delete Value */
    SELECT @old_FUNDS_KND_CD    = ''
    SELECT @old_SVG_CD          = ''
    SELECT @old_BNK_CD          = ''
    SELECT @old_SEQNO           = ''
    SELECT @old_FIS_DTE         = ''
    SELECT @old_FIS_SEQNO       = ''
    SELECT @old_VALID           = ''
    SELECT @old_REG_USR         = ''
    SELECT @old_REGDTE          = ''
    SELECT @old_OCC_ACCT_CD     = ''
    SELECT @old_D_MONY          = 0 
    SELECT @old_C_MONY          = 0 
    SELECT @old_SDTE            = ''
    SELECT @old_EDTE            = ''
    SELECT @old_CHECK_NO        = ''
    SELECT @old_DUAL_IR_YN      = ''
    SELECT @old_DUAL_COTAX_YN   = ''
    SELECT @old_COMMENTS        = ''
    SELECT @old_SVG_TRS_CD      = ''
    SELECT @old_SLPNO           = ''
    SELECT @old_ROWNO           = 0 
    SELECT @old_LATEST          = ''

    /* Insert Value */
    SELECT @new_FUNDS_KND_CD    = ''
    SELECT @new_SVG_CD          = ''
    SELECT @new_BNK_CD          = ''
    SELECT @new_SEQNO           = ''
    SELECT @new_FIS_DTE         = ''
    SELECT @new_FIS_SEQNO       = ''
    SELECT @new_VALID           = ''
    SELECT @new_REG_USR         = ''
    SELECT @new_REGDTE          = ''
    SELECT @new_OCC_ACCT_CD     = ''
    SELECT @new_D_MONY          = 0 
    SELECT @new_C_MONY          = 0 
    SELECT @new_SDTE            = ''
    SELECT @new_EDTE            = ''
    SELECT @new_CHECK_NO        = ''
    SELECT @new_DUAL_IR_YN      = ''
    SELECT @new_DUAL_COTAX_YN   = ''
    SELECT @new_COMMENTS        = ''
    SELECT @new_SVG_TRS_CD      = ''
    SELECT @new_SLPNO           = ''
    SELECT @new_ROWNO           = 0 
    SELECT @new_LATEST          = ''
    
    /* 델파이에서 메세지 처리를 하기 위하여 빈쿼리 하나를 select한다.. */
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
    ELSE IF (@g_old_cnt > 0) and (@g_new_cnt = 0)
        SELECT @g_state = 'DELETE'
    ELSE
        RETURN
        

    /* 상태에 따른 정보조회 */
    IF @g_state = 'INSERT' BEGIN
        /* 입력된 건수만큼 처리하기 위하여 커서를 설정한다...일괄적으로 전표삭제를 할수도 있으므로 커서설정함...(04.23) */
        declare sel_cur cursor for

        /* 입력된 값 가져오기 */  
        SELECT FUNDS_KND_CD    ,
               SVG_CD          ,
               BNK_CD          ,
               SEQNO           ,
               FIS_DTE         ,
               FIS_SEQNO       ,
               VALID           ,
               REG_USR         ,
               REGDTE          ,
               OCC_ACCT_CD     ,
               D_MONY          ,
               C_MONY          ,
               SDTE            ,
               EDTE            ,
               CHECK_NO        ,
               DUAL_IR_YN      ,
               DUAL_COTAX_YN   ,
               COMMENTS        ,
               SVG_TRS_CD      ,
               SLPNO           ,
               ROWNO           ,
               LATEST   
          FROM inserted
    END        
    ELSE IF @g_state = 'DELETE' BEGIN
        /* 입력된 건수만큼 처리하기 위하여 커서를 설정한다...일괄적으로 전표삭제를 할수도 있으므로 커서설정함...(04.23) */
        declare sel_cur cursor for
               
        /* 삭제된 값 가져오기 */    
        SELECT FUNDS_KND_CD   , 
               SVG_CD         ,
               BNK_CD         ,
               SEQNO          ,
               FIS_DTE        ,
               FIS_SEQNO      ,
               VALID          ,
               REG_USR        ,
               REGDTE         ,
               OCC_ACCT_CD    ,
               D_MONY         ,
               C_MONY         ,
               SDTE           ,
               EDTE           ,
               CHECK_NO       ,
               DUAL_IR_YN     ,
               DUAL_COTAX_YN  ,
               COMMENTS       ,
               SVG_TRS_CD     ,
               SLPNO          ,
               ROWNO          ,
               LATEST   
          FROM deleted
    END        

    /* Open Cursor */
    open sel_cur
               
    /*  입력이면 입력테이블서 내용조회..    */
    IF (@g_state = 'INSERT') BEGIN
        fetch sel_cur into
                @new_FUNDS_KND_CD   ,                
                @new_SVG_CD         , 
                @new_BNK_CD         , 
                @new_SEQNO          , 
                @new_FIS_DTE        , 
                @new_FIS_SEQNO      , 
                @new_VALID          , 
                @new_REG_USR        , 
                @new_REGDTE         , 
                @new_OCC_ACCT_CD    , 
                @new_D_MONY         , 
                @new_C_MONY         , 
                @new_SDTE           , 
                @new_EDTE           , 
                @new_CHECK_NO       , 
                @new_DUAL_IR_YN     , 
                @new_DUAL_COTAX_YN  , 
                @new_COMMENTS       , 
                @new_SVG_TRS_CD     , 
                @new_SLPNO          , 
                @new_ROWNO          ,
                @new_LATEST
    END         
    ELSE IF (@g_state = 'DELETE') BEGIN
        fetch sel_cur into
                @old_FUNDS_KND_CD   , 
                @old_SVG_CD         , 
                @old_BNK_CD         , 
                @old_SEQNO          , 
                @old_FIS_DTE        , 
                @old_FIS_SEQNO      , 
                @old_VALID          , 
                @old_REG_USR        , 
                @old_REGDTE         , 
                @old_OCC_ACCT_CD    , 
                @old_D_MONY         , 
                @old_C_MONY         , 
                @old_SDTE           , 
                @old_EDTE           , 
                @old_CHECK_NO       , 
                @old_DUAL_IR_YN     , 
                @old_DUAL_COTAX_YN  , 
                @old_COMMENTS       , 
                @old_SVG_TRS_CD     , 
                @old_SLPNO          , 
                @old_ROWNO          , 
                @old_LATEST         
    END         
    
    
    /* 입력된 건수만큼 처리한다 */
    WHILE @@sqlstatus = 0 BEGIN
        /* 수입전표(slp_cd='0') 예금처리구분 =0(불입)
           지출전표(slp_cd='1') 예금처리구분 =1(인출) */
        IF (@g_state = 'INSERT') BEGIN
            /* 예금예치원금은 7월1일 이후거래만 영향을 줌 */
            IF @new_FIS_DTE  < '19990701' RETURN
                    
            
            SELECT @fsvg_trs_cd = CONVERT(NUMERIC, ISNULL(@new_SVG_TRS_CD, '99'))
                    
            IF @fsvg_trs_cd = 99 BEGIN
                IF SUBSTRING(@new_SLPNO,9,1) = '1' SELECT @fsvg_trs_cd = 0
                ELSE IF SUBSTRING(@new_SLPNO,9,1) = '2' SELECT @fsvg_trs_cd = 1
                ELSE IF SUBSTRING(@new_SLPNO,9,1) = '5' SELECT @fsvg_trs_cd = 1
            END
        END
        ELSE BEGIN
            /* 예금예치원금은 7월1일 이후거래만 영향을 줌 */
            IF @old_FIS_DTE < '19990701' RETURN
    
            SELECT @fsvg_trs_cd = CONVERT(NUMERIC, ISNULL(@old_SVG_TRS_CD, '99'))
    
            IF @fsvg_trs_cd = 99 BEGIN
                IF SUBSTRING(@old_SLPNO,9,1) = '1' SELECT @fsvg_trs_cd = 0
                ELSE IF SUBSTRING(@old_SLPNO,9,1) = '2' SELECT @fsvg_trs_cd = 1
                ELSE IF SUBSTRING(@old_SLPNO,9,1) = '5' SELECT @fsvg_trs_cd = 1
            END
        END
    
    
        /************************************************************************************************************/
        /* 누계가산 항목 제한 -예금거래발생액만 포함(예금처리구분- 0,1,2,3,4,11인것만..)                            */
        /*                     0 -불입, 1-인출, 2-예금대체, 3-중도해지, 4-만기해지,5.수입이자(원금산입) 11-자금대체 */
        /************************************************************************************************************/
        IF ( (@fsvg_trs_cd > 5) and (@fsvg_trs_cd <> 11) ) RETURN
    
    
        /*신규입력일경우 */
        IF (@g_state = 'INSERT') BEGIN
            /**************************************************************************************************************/
            /* 누계가산 항목 제한 -예금거래발생액만 포함(예금처리구분- 0,1,2,3,4,11인것만..)                              */
            /*                     0 -불입, 1-인출, 2-예금대체, 3-중도해지, 4-만기해지, 5.수입이자(원금산입), 11-자금대체 */
            /**************************************************************************************************************/
            IF ( (@fsvg_trs_cd <= 5 ) or (@fsvg_trs_cd = 11) ) BEGIN
                /*예금처리구분-예금대체(2)이거나 해지인경우(3,4),자금대체 (11) 대체거래   */
                IF ( (@fsvg_trs_cd  > 1) and (@fsvg_trs_cd <= 4) ) or (@fsvg_trs_cd = 11)
                    SELECT @fcash_yn = 'N'
    
                /* 현재 record입력전 계좌의 거래일별 최종누계액(수입누계, 지출누계)은
                   당일요약분이 존재하면, 
                   현재행 입력전 당일에 대한 수입누계. 지출누계를 구하고 신규여부(fnew_yn) = 'N'
                   당일요약내역이 존재하지 않으면,
                   현재행 입력전 이전 거래일 중 최근일자 수입누계, 지출누계임 */
                IF EXISTS
                    ( SELECT 1
                        from GCMSVDYT
                       where FUNDS_KND_CD = @new_FUNDS_KND_CD
                         and SVG_CD       = @new_SVG_CD
                         and BNK_CD       = @new_BNK_CD
                         and FIS_DTE      = @new_FIS_DTE
                         and SEQNO        = @new_SEQNO )
                BEGIN
                    select @ftot_dsum = ISNULL(TOT_DSUM,0), 
                           @ftot_csum = ISNULL(TOT_CSUM,0), 
                           @fnew_yn   = 'N'
                      from GCMSVDYT
                     where FUNDS_KND_CD = @new_FUNDS_KND_CD
                       and SVG_CD       = @new_SVG_CD
                       and BNK_CD       = @new_BNK_CD
                       and FIS_DTE      = @new_FIS_DTE
                       and SEQNO        = @new_SEQNO
                END
                ELSE BEGIN
                    SELECT @ftot_dsum = 0
                    SELECT @ftot_csum = 0
                    SELECT @fnew_yn   = 'Y'
                    
                    select @ftot_dsum = ISNULL(TOT_DSUM,0), 
                           @ftot_csum = ISNULL(TOT_CSUM,0)
                      from GCMSVDYT
                     where FUNDS_KND_CD = @new_FUNDS_KND_CD
                       and SVG_CD       = @new_SVG_CD
                       and BNK_CD       = @new_BNK_CD
                       and SEQNO        = @new_SEQNO
                       and FIS_DTE      = ( SELECT MAX(FIS_DTE)
                                              FROM GCMSVDYT
                                             WHERE FUNDS_KND_CD = @new_FUNDS_KND_CD
                                               AND SVG_CD       = @new_SVG_CD
                                               AND BNK_CD       = @new_BNK_CD
                                               AND SEQNO        = @new_SEQNO
                                               AND FIS_DTE      < @new_FIS_DTE )
                END
    
    
                /* 현재일자가 존재하지 않으면 신규거래일별요약 생성 */
                IF (@fnew_yn = 'Y') BEGIN
                    INSERT INTO GCMSVDYT(FUNDS_KND_CD,
                                         SVG_CD      ,
                                         BNK_CD      ,
                                         SEQNO       ,
                                         FIS_DTE     ,
                                         CASH_DSUM   ,
                                         CASH_CSUM   ,
                                         TRANS_DSUM  ,
                                         TRANS_CSUM  ,
                                         TOT_DSUM    ,
                                         TOT_CSUM    )
                                values( @new_FUNDS_KND_CD ,
                                        @new_SVG_CD       ,
                                        @new_BNK_CD       ,
                                        @new_SEQNO        ,
                                        @new_FIS_DTE      ,
                                        CASE @fcash_yn WHEN 'N' THEN 0 ELSE ISNULL(@new_D_MONY,0) END ,
                                        CASE @fcash_yn WHEN 'N' THEN 0 ELSE ISNULL(@new_C_MONY,0) END ,
                                        CASE @fcash_yn WHEN 'Y' THEN 0 ELSE ISNULL(@new_D_MONY,0) END ,
                                        CASE @fcash_yn WHEN 'Y' THEN 0 ELSE ISNULL(@new_C_MONY,0) END ,
                                        @ftot_dsum + ISNULL(@new_D_MONY,0),
                                        @ftot_csum + ISNULL(@new_C_MONY,0) )
    
                    IF @@ERROR <> 0 BEGIN
                        SELECT @iERROR = 50000 + @@ERROR
                        ROLLBACK TRIGGER WITH RAISERROR @iERROR "GCMSVTMT_CHANGE : GCMSVDYT Insert Error..."
                    END
                END
    
    
                /************************************************************************************/
                /* 현재일자와 이후 일자에 대하여 현재 발생금액을 반영한다..                         */
                /*  단, 1. 항목계는 현재일자만 반영한다.                                            */
                /*      2, 현재일자 신규생성했을경우(fnew_yn = 'Y')는 항목계, 누계는 반영하지 않음. */
                /*      - decode문안에서 현재일자인지 체크                 =>  decode(fis_dte,      */
                /*                       현재일자일경우는 신규여부체크     =>  decode(fnew_yn       */
                /*                       신규가 아닐경우  일반거래여부체크 => decode(fcash_yn       */
                /************************************************************************************/
                 update GCMSVDYT
                    set CASH_DSUM    = ISNULL(CASH_DSUM, 0) + CASE FIS_DTE WHEN @new_FIS_DTE THEN (CASE @fnew_yn WHEN 'Y' THEN 0 ELSE (CASE @fcash_yn WHEN 'N' THEN 0 ELSE ISNULL(@new_D_MONY, 0) END) END) ELSE 0 END,
                        CASH_CSUM    = ISNULL(CASH_CSUM, 0) + CASE FIS_DTE WHEN @new_FIS_DTE THEN (CASE @fnew_yn WHEN 'Y' THEN 0 ELSE (CASE @fcash_yn WHEN 'N' THEN 0 ELSE ISNULL(@new_C_MONY, 0) END) END) ELSE 0 END,
                        TRANS_DSUM   = ISNULL(TRANS_DSUM,0) + CASE FIS_DTE WHEN @new_FIS_DTE THEN (CASE @fnew_yn WHEN 'Y' THEN 0 ELSE (CASE @fcash_yn WHEN 'Y' THEN 0 ELSE ISNULL(@new_D_MONY, 0) END) END) ELSE 0 END,
                        TRANS_CSUM   = ISNULL(TRANS_CSUM,0) + CASE FIS_DTE WHEN @new_FIS_DTE THEN (CASE @fnew_yn WHEN 'Y' THEN 0 ELSE (CASE @fcash_yn WHEN 'Y' THEN 0 ELSE ISNULL(@new_C_MONY, 0) END) END) ELSE 0 END,
                        TOT_DSUM     = ISNULL(TOT_DSUM,0)   + CASE FIS_DTE WHEN @new_FIS_DTE THEN (CASE @fnew_yn WHEN 'Y' THEN 0 ELSE ISNULL(@new_D_MONY,0) END) ELSE ISNULL(@new_D_MONY,0) END,
                        TOT_CSUM     = ISNULL(TOT_CSUM,0)   + CASE FIS_DTE WHEN @new_FIS_DTE THEN (CASE @fnew_yn WHEN 'Y' THEN 0 ELSE ISNULL(@new_C_MONY,0) END) ELSE ISNULL(@new_C_MONY,0) END
                  where FUNDS_KND_CD = @new_FUNDS_KND_CD
                    and SVG_CD       = @new_SVG_CD
                    and BNK_CD       = @new_BNK_CD
                    and FIS_DTE     >= @new_FIS_DTE
                    and SEQNO        = @new_SEQNO
    
                IF @@ERROR <> 0 BEGIN
                    SELECT @iERROR = 50000 + @@ERROR
                    ROLLBACK TRIGGER WITH RAISERROR @iERROR "GCMSVTMT_CHANGE : GCMSVDYT Update Error..."
                END
            END /* end (누계가산항목체크) */
        END
        ELSE IF (@g_state = 'DELETE') BEGIN          
            /**********************************************************************************************************/
            /* 누계가산 항목 제한 -예금거래발생액만 포함(예금처리구분- 0,1,2,3,4,5, 11인것만..)                       */
            /*                     0 -불입, 1-인출, 2-예금대체, 3-중도해지, 4-만기해지,5.수입이자(원금산입)           */
            /*                     11-자금대체                                                                        */
            /**********************************************************************************************************/
            IF ( (@fsvg_trs_cd <= 5 ) or (@fsvg_trs_cd = 11 )) BEGIN
                /*예금처리구분-예금대체(2)이거나 해지인경우(3,4), 자금대체 (11) 이면 대체거래  */
                if ( (@fsvg_trs_cd  > 1) and (@fsvg_trs_cd <= 4) ) or (@fsvg_trs_cd = 11) 
                    SELECT @fcash_yn = 'N'
    
                /* 현재일 포함하는 이후 거래에 대해 현재 발생내역을 차감해준다.
                   (단, 일계항목은 현재일에만 차감한다.)                         */
                update GCMSVDYT
                   set CASH_DSUM    = ISNULL(CASH_DSUM,  0) - CASE FIS_DTE WHEN @old_FIS_DTE THEN (CASE @fcash_yn WHEN 'N' THEN 0 ELSE ISNULL(@old_D_MONY,0) END) ELSE 0 END , 
                       CASH_CSUM    = ISNULL(CASH_CSUM,  0) - CASE FIS_DTE WHEN @old_FIS_DTE THEN (CASE @fcash_yn WHEN 'N' THEN 0 ELSE ISNULL(@old_C_MONY,0) END) ELSE 0 END , 
                       TRANS_DSUM   = ISNULL(TRANS_DSUM, 0) - CASE FIS_DTE WHEN @old_FIS_DTE THEN (CASE @fcash_yn WHEN 'Y' THEN 0 ELSE ISNULL(@old_D_MONY,0) END) ELSE 0 END , 
                       TRANS_CSUM   = ISNULL(TRANS_CSUM, 0) - CASE FIS_DTE WHEN @old_FIS_DTE THEN (CASE @fcash_yn WHEN 'Y' THEN 0 ELSE ISNULL(@old_C_MONY,0) END) ELSE 0 END , 
                       TOT_DSUM     = ISNULL(TOT_DSUM,   0) - ISNULL(@old_D_MONY,0),
                       TOT_CSUM     = ISNULL(TOT_CSUM,   0) - ISNULL(@old_C_MONY,0)
                 where FUNDS_KND_CD = @old_FUNDS_KND_CD
                   and SVG_CD       = @old_SVG_CD
                   and BNK_CD       = @old_BNK_CD
                   and FIS_DTE     >= @old_FIS_DTE
                   and SEQNO        = @old_SEQNO
                   
                IF @@ERROR <> 0 BEGIN
                    SELECT @iERROR = 50000 + @@ERROR
                    ROLLBACK TRIGGER WITH RAISERROR @iERROR "GCMSVTMT_CHANGE : GCMSVDYT Update Error..."
                END
            END /* end-if (누계가산항목체크)*/
        END /*end-if(작업구분-inserting, deleting)*/


        /*  입력이면 입력테이블서 내용조회..    */
        IF (@g_state = 'INSERT') BEGIN
            fetch sel_cur into
                    @old_FUNDS_KND_CD    ,
                    @old_SVG_CD          ,
                    @old_BNK_CD          ,
                    @old_SEQNO           ,
                    @old_FIS_DTE         ,
                    @old_FIS_SEQNO       ,
                    @old_VALID           ,
                    @old_REG_USR         ,
                    @old_REGDTE          ,
                    @old_OCC_ACCT_CD     ,
                    @old_D_MONY          ,
                    @old_C_MONY          ,
                    @old_SDTE            ,
                    @old_EDTE            ,
                    @old_CHECK_NO        ,
                    @old_DUAL_IR_YN      ,
                    @old_DUAL_COTAX_YN   ,
                    @old_COMMENTS        ,
                    @old_SVG_TRS_CD      ,
                    @old_SLPNO           ,
                    @old_ROWNO           ,
                    @old_LATEST    
        END         
        ELSE IF (@g_state = 'DELETE') BEGIN
            fetch sel_cur into
                    @new_FUNDS_KND_CD    ,               
                    @new_SVG_CD          ,
                    @new_BNK_CD          ,
                    @new_SEQNO           ,
                    @new_FIS_DTE         ,
                    @new_FIS_SEQNO       ,
                    @new_VALID           ,
                    @new_REG_USR         ,
                    @new_REGDTE          ,
                    @new_OCC_ACCT_CD     ,
                    @new_D_MONY          ,
                    @new_C_MONY          ,
                    @new_SDTE            ,
                    @new_EDTE            ,
                    @new_CHECK_NO        ,
                    @new_DUAL_IR_YN      ,
                    @new_DUAL_COTAX_YN   ,
                    @new_COMMENTS        ,
                    @new_SVG_TRS_CD      ,
                    @new_SLPNO           ,
                    @new_ROWNO           ,
                    @new_LATEST
        END         
    END
    
    /* Cursor Close */
    close sel_cur
    
    /* Cusor Deallocate */
    deallocate cursor sel_cur

    RETURN
GO      
