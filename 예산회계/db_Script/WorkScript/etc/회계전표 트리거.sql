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
        -- 생략...  

    /* 입력값 변수 */        
    DECLARE
        @old_REGDTE         VARCHAR(10)    ,  
        -- 생략...
        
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
    -- 생략
    /* Delete Value */
    SELECT @old_REGDTE        = ''  
    -- 생략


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
        /* 입력된 값 가져오기 */    
    	declare sel_cur cursor for
        SELECT REGDTE--....생략..
          FROM inserted
    
    END
    ELSE IF (@g_state = 'DELETE') BEGIN
    	/* 입력된 건수만큼 처리하기 위하여 커서를 설정한다...일괄적으로 전표삭제를 할수도 있으므로 커서설정함...(04.23) */
        /* 삭제된 값 가져오기 */    
    	declare sel_cur cursor for
        SELECT REGDTE -- ....생략...
          FROM deleted

    END
    ELSE IF (@g_state = 'UPDATE') BEGIN
    	/* 입력된 건수만큼 처리하기 위하여 커서를 설정한다...일괄적으로 전표삭제를 할수도 있으므로 커서설정함...(04.23) */
        /* 수정시 수정전 값과 수정 후값 가져오기 */    
    	declare sel_cur cursor for
        SELECT a.REGDTE--...생략
               b.REGDTE--...생략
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
                @new_REGDTE--....생략...
    END
    /* 삭제이면 삭제테이블서 내용조회..    */
    ELSE IF (@g_state = 'DELETE') BEGIN
        fetch sel_cur into
                @old_REGDTE--....생략...
    END         
    /* 수정이면 입력삭제테이블서 내용조회..    */
    ELSE IF (@g_state = 'UPDATE') BEGIN
        fetch sel_cur into
                @new_REGDTE--....생략...
    END
    
	/* 입력된 건수만큼 처리한다 */
	WHILE @@sqlstatus = 0 BEGIN
        IF (@g_state = 'UPDATE') or (@g_state = 'DELETE') BEGIN
            /* update, delete 시 history 테이블 insert */
            insert into GCSLIPHT
                    (   FIS_DTE......        )
                 values 
                    (  @old_FIS_DTE...       )   
    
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
            EXEC @iRET_STATUS = GCSSSMNT_PROC  @g_state ..... @oRETMSG  out 
    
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
            IF ISNULL(@old_SVG_TRS_CD, '') = ''BEGIN
                IF @old_SLP_CD = '1' 
                    SELECT @g_oldsvg_trs_cd = '0'
                ELSE IF @old_SLP_CD in ('2','5') 
                    SELECT @g_oldsvg_trs_cd = '1'
            END        
            ELSE 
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
            EXEC @iRET_STATUS = GCSLIPFT_PROC @g_state ....... @oRETMSG out        
   
            /* 프로시져 에러 체크 */
            IF @iRET_STATUS <> 0 BEGIN
                SELECT @iERROR = 30000 + @iRET_STATUS
                ROLLBACK TRIGGER WITH RAISERROR @iERROR @oRETMSG                
            END
        END
    
        /* 자금수지일보 */ 
        IF (ISNULL(@old_FIS_DTE  , '**') != ISNULL(@new_FIS_DTE  , '**')) or
           (ISNULL(@old_FUNDS_CD , '**') != ISNULL(@new_FUNDS_CD , '**')) or
           (ISNULL(@old_D_MONY   ,   0 ) != ISNULL(@new_D_MONY   ,   0 )) or
           (ISNULL(@old_C_MONY   ,   0 ) != ISNULL(@new_C_MONY   ,   0 )) BEGIN
            
            EXEC @iRET_STATUS = GCMNDABT_PROC .......... @oRETMSG out        
            /* 프로시져 에러 체크 */
            IF @iRET_STATUS <> 0 BEGIN
                SELECT @iERROR = 30000 + @iRET_STATUS
                ROLLBACK TRIGGER WITH RAISERROR @iERROR @oRETMSG                
            END
        END


        /* 수입전표인 경우 수익계정을 예산에 반영하기 위함 (2005-02-17) */
        IF (ISNULL(@old_FIS_DTE    , '**') != ISNULL(@new_FIS_DTE     , '**')) or
           (ISNULL(@old_SLP_CD     , '**') != ISNULL(@new_SLP_CD      , '**')) or
           (ISNULL(@old_BIL_NO     , '**') != ISNULL(@new_BIL_NO      , '**')) or
           (ISNULL(@old_ROWNO      ,   0 ) != ISNULL(@new_ROWNO       ,   0 )) or
           (ISNULL(@old_SLP_ACT_CD , '**') != ISNULL(@new_SLP_ACT_CD  , '**')) or
           (ISNULL(@old_COST_UNT   , '**') != ISNULL(@new_COST_UNT    , '**')) or
           (ISNULL(@old_ACCT_CD    , '**') != ISNULL(@new_ACCT_CD     , '**')) or
           (ISNULL(@old_HOSPI      , '**') != ISNULL(@new_HOSPI       , '**')) or
           (ISNULL(@old_C_MONY     ,   0)  != ISNULL(@new_C_MONY      ,    0)) BEGIN
            
            EXEC @iRET_STATUS = GCBGAGRT_IN_PROC @g_state  ,,, @oRETMSG out        
            /* 프로시져 에러 체크 */
            IF @iRET_STATUS <> 0 BEGIN
                SELECT @iERROR = 30000 + @iRET_STATUS
                ROLLBACK TRIGGER WITH RAISERROR @iERROR @oRETMSG                
            END
        END       


        /*  입력이면 입력테이블서 내용조회..    */
        IF (@g_state = 'INSERT') BEGIN
            fetch sel_cur into @new_REGDTE ,,,,,, @new_BUD_SEQNO   
        END
        /* 삭제이면 삭제테이블서 내용조회..    */
        ELSE IF (@g_state = 'DELETE') BEGIN
            fetch sel_cur into @old_REGDTE ,,,,, @old_BUD_SEQNO    
        END         
        /* 수정이면 입력삭제테이블서 내용조회..    */
        ELSE IF (@g_state = 'UPDATE') BEGIN
            fetch sel_cur into @new_REGDTE ,,,,, @new_BUD_SEQNO, @old_REGDTE,,,, @old_BUD_SEQNO    
        END
    END    

	/* Cursor Close */
	close sel_cur
	
	/* Cusor Deallocate */
	deallocate cursor sel_cur

    RETURN
GO    