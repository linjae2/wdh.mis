/*****************************************************************************/
/*  TRIGGER 명   :   가전표삭제 트리거                                       */
/*  DB 명        :   mis                                                     */
/*  Procedure ID :   GCPSLPFT_D                                              */
/*  내    용     :   사용부서나 경리과에서 가전표삭제시 예산이나 전표처리    */
/*  개발일자     :   2004.06                                                 */
/*  개 발 자     :                                                           */
/*****************************************************************************/

/* 이미 존재하는 트리거이면 삭제한다. */
IF EXISTS 
  ( select 1 
     from sysobjects 
    where type = 'TR'
      and name = 'GCPSLPFT_D')
BEGIN
    DROP TRIGGER GCPSLPFT_D
END
GO

CREATE TRIGGER GCPSLPFT_D ON GCPSLPFT FOR DELETE
AS
    DECLARE @iRET_STATUS    INT,            /* 프로시져호출상태값   */  
            @iERROR         INT,            /* SQL ErrorCode        */
            @iKEY           VARCHAR(10),    /* 프린트키값           */
            @oRETMSG        VARCHAR(300)    /* 예산처리메세지       */

    /* 삭제된값 변수 */     
    DECLARE @old_FIS_DTE    VARCHAR(10)    ,            
        @old_SLP_CD         VARCHAR(2)     ,
        @old_BUD_SLP_CD     VARCHAR(1)     ,
        @old_SEQNO          VARCHAR(3)     ,
        @old_ROWNO          NUMERIC(3)     ,       
        @old_REGDTE         VARCHAR(10)    ,    
        @old_UPDTPS         VARCHAR(5)     ,     
        @old_TITLE          VARCHAR(70)    ,    
        @old_VENDOR         VARCHAR(20)    ,     
        @old_D_MONY         NUMERIC(16,2)  ,  
        @old_C_MONY         NUMERIC(16,2)  ,  
        @old_MONY           NUMERIC(16,2)  ,  
        @old_COST_UNT       VARCHAR(5)     ,  
        @old_ACCT_CD        VARCHAR(9)     ,
        @old_BUD_AGRE_NO    VARCHAR(12)    ,   
        @old_SLP_ACT_CD     VARCHAR(2)     , 
        @old_EXENM          VARCHAR(3)     ,
        @old_HOSPI          VARCHAR(1)

    /* Vairable Initialize */
    /* Variable Initialize */       
    SELECT @iRET_STATUS     = 0
    SELECT @iERROR          = 0
    SELECT @oRETMSG         = ''

    SELECT @old_FIS_DTE     = ''
    SELECT @old_SLP_CD      = ''
    SELECT @old_BUD_SLP_CD  = ''
    SELECT @old_SEQNO       = ''
    SELECT @old_ROWNO       = 0
    SELECT @old_REGDTE      = ''
    SELECT @old_UPDTPS      = ''
    SELECT @old_TITLE       = ''
    SELECT @old_VENDOR      = ''
    SELECT @old_D_MONY      = 0
    SELECT @old_C_MONY      = 0
    SELECT @old_MONY        = 0
    SELECT @old_COST_UNT    = ''
    SELECT @old_ACCT_CD     = ''
    SELECT @old_BUD_AGRE_NO = ''
    SELECT @old_SLP_ACT_CD  = ''
    SELECT @old_EXENM       = ''
    SELECT @old_HOSPI       = ''


    /* 삭제된 건수가 없으면 처리하지 않는다.. (0426.JJY) */
    if @@ROWCOUNT = 0 return


    /* 델파이에서 메세지 처리를 하기 위하여 빈쿼리 하나를 select한다.. */
    SELECT @iKEY = ACCT_CD
      FROM GCCACCTT
     WHERE ACCT_CD = '00000'


    /* 삭제된 건수만큼 처리하기 위하여 커서를 설정한다. */
    declare del_cur cursor for

    /* 삭제된 가전표값을 조회온다. */
    SELECT  FIS_DTE       ,
            SLP_CD        ,
            BUD_SLP_CD    , 
            SEQNO         , 
            ROWNO         ,
            REGDTE        ,
            UPDTPS        ,
            TITLE         ,
            VENDOR        ,
            D_MONY        ,
            C_MONY        ,  
            COST_UNT      , 
            ACCT_CD       , 
            BUD_AGRE_NO   , 
            SLP_ACT_CD    , 
            EXENM         ,
            HOSPI  
       FROM deleted

    /* Open Cursor */
    open del_cur
    
    /* 삭제된 가전표값을 가져온다. */
    fetch   del_cur into
            @old_FIS_DTE    ,       
            @old_SLP_CD     ,
            @old_BUD_SLP_CD ,
            @old_SEQNO      ,
            @old_ROWNO      ,
            @old_REGDTE     ,
            @old_UPDTPS     ,
            @old_TITLE      ,
            @old_VENDOR     ,
            @old_D_MONY     ,
            @old_C_MONY     ,
            @old_COST_UNT   ,
            @old_ACCT_CD    ,
            @old_BUD_AGRE_NO,
            @old_SLP_ACT_CD ,
            @old_EXENM      ,
            @old_HOSPI


    /* 삭제된 건수만큼 처리한다 */
    WHILE @@sqlstatus = 0 BEGIN
        /* 예산합의부분으로 넘어가는것은 사용부서 등록한 내용일 때만 */
        -- //  수입, 지출등 전표구분에 관계없이 부서회계프로그램에 의한 변경인경우 예산합의루틴거치도록.
        IF (@old_EXENM = 'GC2') BEGIN -- // and (@old_SLP_CD = '2') BEGIN
            /* 금액 = 차변금액 - 대변금액*/
            -- // BUD_CD = '4'  자본예산일경우는 금액처리를 차변 - 대변으로 계산한다.
            SELECT @old_MONY= (CASE WHEN CD_YN = 'D' OR BUD_CD = '4' THEN
                                    ISNULL(@old_D_MONY,0)-ISNULL(@old_C_MONY,0)
                               ELSE
                                    ISNULL(@old_C_MONY,0)-ISNULL(@old_D_MONY,0)
                               END)
              FROM GCCACCTT
             WHERE ACCT_CD = @old_ACCT_CD


            /* 예산합의 프로시져 호출 */
            EXEC @iRET_STATUS = GCBGAGRT_PROC 'DELETE'
                                                ,@old_FIS_DTE 
                                                ,@old_SLP_CD
                                                ,@old_BUD_SLP_CD
                                                ,@old_SEQNO
                                                ,@old_ROWNO   
                                                ,@old_UPDTPS  
                                                ,@old_TITLE   
                                                ,@old_VENDOR  
                                                ,@old_MONY
                                                ,@old_COST_UNT
                                                ,''
                                                ,@old_ACCT_CD 
                                                ,''
                                                ,@old_SLP_ACT_CD  
                                                ,'4' -- //  합의취소(4)             
                                                ,@old_BUD_AGRE_NO 
                                                ,''
                                                ,@old_HOSPI
                                                ,''
                                                ,@oRETMSG out
                                                
            /* 프로시져 에러 체크 */
            IF @iRET_STATUS <> 0 BEGIN
                SELECT @iERROR = 30000 + @iRET_STATUS
                ROLLBACK TRIGGER WITH RAISERROR @iERROR @oRETMSG 
            END
            
        END

        /* 회계처리된 가전표를 삭제시 전표도 삭제한다 */
        -- //  가전표가 처리및 지출완료 단계의 가전표라면 회계전표도 같이 삭제한다.
        IF (@old_SLP_ACT_CD = '7') or (@old_SLP_ACT_CD = '8') BEGIN
            /* 전표에서의 삭제 */
            delete from GCSLIPFT
             where REGDTE  = @old_REGDTE
               and SLP_CD  = @old_SLP_CD
               and SEQNO   = @old_SEQNO
               and ROWNO   = @old_ROWNO

            /* Sql Error Check */
            IF @@ERROR <> 0 BEGIN
                SELECT @iERROR = 50000 + @@ERROR
                ROLLBACK TRIGGER WITH RAISERROR @iERROR, "GCPSLPFT_D : 회계처리된 전표 삭제시 오류발생..."
            END
        END

        /* 수입전표이고 회계처리단계가 미처리인 경우에는 수입금미확인내역의 확인일자,확인부서,전표번호를 ''로 처리한다. */
        IF  (@old_SLP_CD = '1') and (@old_SLP_ACT_CD < '7') BEGIN
            update GCSLNFIT
               set CONF_DTE  = null,
                   CONF_DEPT = null,
                   SLP_NO    = null
             where SLP_NO    = @old_REGDTE || '1' || @old_SEQNO

            /* Sql Error Check */
            IF @@ERROR <> 0 BEGIN
                SELECT @iERROR = 50000 + @@ERROR
                ROLLBACK TRIGGER WITH RAISERROR @iERROR, "GCPSLPFT_D : 수입금미확인내역 수정시 오류발생..."
            END
        END

        /* 삭제된 가전표값을 가져온다. */
        fetch   del_cur into
                @old_FIS_DTE      ,     
                @old_SLP_CD       ,
                @old_BUD_SLP_CD       ,
                @old_SEQNO        ,
                @old_ROWNO        ,
                @old_REGDTE       ,
                @old_UPDTPS       ,
                @old_TITLE        ,
                @old_VENDOR       ,
                @old_D_MONY       ,
                @old_C_MONY       ,
                @old_COST_UNT     ,
                @old_ACCT_CD      ,
                @old_BUD_AGRE_NO  ,
                @old_SLP_ACT_CD   ,
                @old_EXENM        ,
                @old_HOSPI
                 
    END /* while */
    
    /* Cursor Close */
    close del_cur
    
    /* Cusor Deallocate */
    deallocate cursor del_cur
    
    RETURN
GO