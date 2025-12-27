/* 고정자산 변경이력 테이블을 갱신다. */
/* 이미 존재하는 트리거이면 삭제한다. */
IF EXISTS
  ( select 1
     from sysobjects
    where type = 'TR'
      and name = 'TR_GCFXASDT_CHANGES')
BEGIN
    DROP TRIGGER TR_GCFXASDT_CHANGES
END
GO


CREATE TRIGGER TR_GCFXASDT_CHANGES ON GCFXASDT FOR UPDATE, DELETE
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

    /* 변수선언 */
    DECLARE
       @old_MGTNO                varchar(9)   ,
       @old_SEQNO                numeric(3, 0),
       @old_REGDTE               varchar(10),
       @old_REG_USR              varchar(5),
       @old_UPDT_DTE             varchar(10),
       @old_UPDTPS               varchar(5),
       @old_ACQ_DTE              varchar(10),
       @old_ACQ_SLPNO            varchar(16),
       @old_BUD_AGRE_NO          varchar(12),
       @old_ACCT_CD              varchar(6),
       @old_ASSET_ACQ_CD         varchar(2),
       @old_MODEL_NM             varchar(60),
       @old_SZ                   varchar(30),
       @old_UNT                  varchar(4),
       @old_MAKER_CD             varchar(5),
       @old_SERIAL_NO            varchar(20),
       @old_VENDOR_CD            varchar(5),
       @old_ACQ_PRC              numeric(16, 2),
       @old_EXC_RAT              numeric(9, 4),
       @old_CUR_CD               varchar(2),
       @old_FX_ACQ_PRC           numeric(16, 2),
       @old_REMAINDER            numeric(16, 2),
       @old_DEAL_RQ_DTE          varchar(10),
       @old_DEAL_YN              varchar(1),
       @old_DEAL_DTE             varchar(10),
       @old_DEAL_MONY            numeric(16, 2),
       @old_DEAL_CTNT_CD         varchar(2),
       @old_DEAL_SLPNO           varchar(16),
       @old_DEAL_PRE             varchar(1),
       @old_DEAL_YN1             varchar(1),
       @old_DEAL_YN2             varchar(1),
       @old_DEAL_YN3             varchar(1),
       @old_CONT_NO              varchar(19),
       @old_MTR_CD               varchar(7),
       @old_MTR_SUBCD            varchar(2),
       @old_USE_DTE              varchar(10)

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


    SELECT  @old_MGTNO       = ''
    SELECT  @old_SEQNO        = 0  
    SELECT  @old_REGDTE       = '' 
    SELECT  @old_REG_USR      = '' 
    SELECT  @old_UPDT_DTE     = '' 
    SELECT  @old_UPDTPS       = '' 
    SELECT  @old_ACQ_DTE      = '' 
    SELECT  @old_ACQ_SLPNO    = '' 
    SELECT  @old_BUD_AGRE_NO  = '' 
    SELECT  @old_ACCT_CD      = '' 
    SELECT  @old_ASSET_ACQ_CD = '' 
    SELECT  @old_MODEL_NM     = '' 
    SELECT  @old_SZ           = '' 
    SELECT  @old_UNT          = '' 
    SELECT  @old_MAKER_CD     = '' 
    SELECT  @old_SERIAL_NO    = '' 
    SELECT  @old_VENDOR_CD    = '' 
    SELECT  @old_ACQ_PRC      = 0  
    SELECT  @old_EXC_RAT      = 0  
    SELECT  @old_CUR_CD       = '' 
    SELECT  @old_FX_ACQ_PRC   = 0  
    SELECT  @old_REMAINDER    = 0  
    SELECT  @old_DEAL_RQ_DTE  = '' 
    SELECT  @old_DEAL_YN      = '' 
    SELECT  @old_DEAL_DTE     = '' 
    SELECT  @old_DEAL_MONY    = 0  
    SELECT  @old_DEAL_CTNT_CD = '' 
    SELECT  @old_DEAL_SLPNO   = '' 
    SELECT  @old_DEAL_PRE     = '' 
    SELECT  @old_DEAL_YN1     = '' 
    SELECT  @old_DEAL_YN2     = '' 
    SELECT  @old_DEAL_YN3     = '' 
    SELECT  @old_CONT_NO      = '' 
    SELECT  @old_MTR_CD       = '' 
    SELECT  @old_MTR_SUBCD    = '' 
    SELECT  @old_USE_DTE      = '' 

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

    IF (@g_state = 'UPDATE')  or  (@g_state = 'DELETE') BEGIN
       declare sel_cur cursor for
       SELECT
              MGTNO        ,
              SEQNO        ,
              REGDTE       ,
              REG_USR      ,
              UPDT_DTE     ,
              UPDTPS       ,
              ACQ_DTE      ,
              ACQ_SLPNO    ,
              BUD_AGRE_NO  ,
              ACCT_CD      ,
              ASSET_ACQ_CD ,
              MODEL_NM     ,
              SZ           ,
              UNT          ,
              MAKER_CD     ,
              SERIAL_NO    ,
              VENDOR_CD    ,
              ACQ_PRC      ,
              EXC_RAT      ,
              CUR_CD       ,
              FX_ACQ_PRC   ,
              REMAINDER    ,
              DEAL_RQ_DTE  ,
              DEAL_YN      ,
              DEAL_DTE     ,
              DEAL_MONY    ,
              DEAL_CTNT_CD ,
              DEAL_SLPNO   ,
              DEAL_PRE     ,
              DEAL_YN1     ,
              DEAL_YN2     ,
              DEAL_YN3     ,
              CONT_NO      ,
              MTR_CD       ,
              MTR_SUBCD    ,
              USE_DTE      
        FROM deleted


      print 'GCFXASDT_CHANGES : Select UPDATE/DELETE....'
    
    END
    /* Open Cursor */
    open sel_cur
    IF (@g_state = 'UPDATE')  or  (@g_state = 'DELETE') BEGIN
        fetch sel_cur into
              @old_MGTNO       ,
              @old_SEQNO       ,
              @old_REGDTE      ,
              @old_REG_USR     ,
              @old_UPDT_DTE    ,
              @old_UPDTPS      ,
              @old_ACQ_DTE     ,
              @old_ACQ_SLPNO   ,
              @old_BUD_AGRE_NO ,
              @old_ACCT_CD     ,
              @old_ASSET_ACQ_CD,
              @old_MODEL_NM    ,
              @old_SZ          ,
              @old_UNT         ,
              @old_MAKER_CD    ,
              @old_SERIAL_NO   ,
              @old_VENDOR_CD   ,
              @old_ACQ_PRC     ,
              @old_EXC_RAT     ,
              @old_CUR_CD      ,
              @old_FX_ACQ_PRC  ,
              @old_REMAINDER   ,
              @old_DEAL_RQ_DTE ,
              @old_DEAL_YN     ,
              @old_DEAL_DTE    ,
              @old_DEAL_MONY   ,
              @old_DEAL_CTNT_CD,
              @old_DEAL_SLPNO  ,
              @old_DEAL_PRE    ,
              @old_DEAL_YN1    ,
              @old_DEAL_YN2    ,
              @old_DEAL_YN3    ,
              @old_CONT_NO     ,
              @old_MTR_CD      ,
              @old_MTR_SUBCD   ,
              @old_USE_DTE     
    END
    WHILE @@sqlstatus = 0 BEGIN
        IF (@g_state = 'UPDATE')  or  (@g_state = 'DELETE') BEGIN
            INSERT INTO GCFADCHT
                         (  MGTNO         
                          , SEQNO 
                          , UPDT_DTETM                         
                          , REGDTE                         
                          , REG_USR                        
                          , UPDT_DTE                       
                          , UPDTPS                         
                          , ACQ_DTE                        
                          , ACQ_SLPNO                      
                          , BUD_AGRE_NO                    
                          , ACCT_CD                        
                          , ASSET_ACQ_CD                   
                          , MODEL_NM                       
                          , SZ                             
                          , UNT                            
                          , MAKER_CD                       
                          , SERIAL_NO                      
                          , VENDOR_CD                      
                          , ACQ_PRC                        
                          , EXC_RAT                        
                          , CUR_CD                         
                          , FX_ACQ_PRC                     
                          , REMAINDER                      
                          , DEAL_RQ_DTE                    
                          , DEAL_YN                        
                          , DEAL_DTE                       
                          , DEAL_MONY                      
                          , DEAL_CTNT_CD                   
                          , DEAL_SLPNO  )                 
                  VALUES(    @old_MGTNO                         
                           , @old_SEQNO 
                           , GETDATE()                        
                           , @old_REGDTE                        
                           , @old_REG_USR                       
                           , @old_UPDT_DTE                      
                           , @old_UPDTPS                        
                           , @old_ACQ_DTE                       
                           , @old_ACQ_SLPNO                     
                           , @old_BUD_AGRE_NO                   
                           , @old_ACCT_CD                       
                           , @old_ASSET_ACQ_CD                  
                           , @old_MODEL_NM                      
                           , @old_SZ                            
                           , @old_UNT                           
                           , @old_MAKER_CD                      
                           , @old_SERIAL_NO                     
                           , @old_VENDOR_CD                     
                           , @old_ACQ_PRC                       
                           , @old_EXC_RAT                       
                           , @old_CUR_CD                        
                           , @old_FX_ACQ_PRC                    
                           , @old_REMAINDER                     
                           , @old_DEAL_RQ_DTE                   
                           , @old_DEAL_YN                       
                           , @old_DEAL_DTE                      
                           , @old_DEAL_MONY                     
                           , @old_DEAL_CTNT_CD                  
                           , @old_DEAL_SLPNO  ) 
          
        END
        fetch sel_cur into
              @old_MGTNO       ,
              @old_SEQNO       ,
              @old_REGDTE      ,
              @old_REG_USR     ,
              @old_UPDT_DTE    ,
              @old_UPDTPS      ,
              @old_ACQ_DTE     ,
              @old_ACQ_SLPNO   ,
              @old_BUD_AGRE_NO ,
              @old_ACCT_CD     ,
              @old_ASSET_ACQ_CD,
              @old_MODEL_NM    ,
              @old_SZ          ,
              @old_UNT         ,
              @old_MAKER_CD    ,
              @old_SERIAL_NO   ,
              @old_VENDOR_CD   ,
              @old_ACQ_PRC     ,
              @old_EXC_RAT     ,
              @old_CUR_CD      ,
              @old_FX_ACQ_PRC  ,
              @old_REMAINDER   ,
              @old_DEAL_RQ_DTE ,
              @old_DEAL_YN     ,
              @old_DEAL_DTE    ,
              @old_DEAL_MONY   ,
              @old_DEAL_CTNT_CD,
              @old_DEAL_SLPNO  ,
              @old_DEAL_PRE    ,
              @old_DEAL_YN1    ,
              @old_DEAL_YN2    ,
              @old_DEAL_YN3    ,
              @old_CONT_NO     ,
              @old_MTR_CD      ,
              @old_MTR_SUBCD   ,
              @old_USE_DTE     
          
    END
    /* Cursor Close */
    close sel_cur

    /* Cusor Deallocate */
    deallocate cursor sel_cur

    RETURN
GO

