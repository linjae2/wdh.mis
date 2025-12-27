/*****************************************************************************/
/*  TRIGGER 명   :   예금기본정보 트리거                                     */
/*  DB 명        :   mis                                                     */
/*  Procedure ID :   GCMSVMBT_CHANGES                                        */
/*  내    용     :   예금기본정보등록시 예금정보이력등록                     */
/*  개발일자     :   2004.06                                                 */
/*  개 발 자     :                                                           */
/*****************************************************************************/

/* 이미 존재하는 트리거이면 삭제한다. */
IF EXISTS 
  ( select 1 
     from sysobjects 
    where type = 'TR'
      and name = 'GCMSVMBT_CHANGES')
BEGIN
    DROP TRIGGER GCMSVMBT_CHANGES
END
GO

/* 예금기본정보 트리거 */
CREATE TRIGGER GCMSVMBT_CHANGES ON GCMSVMBT FOR UPDATE, DELETE
AS
    /* 변수선언 */
    DECLARE
        @iERROR                int,
        @iKEY                  VARCHAR(10)    /* 프린트키값           */
        
    DECLARE                    
        @old_FUNDS_KND_CD      VARCHAR(2)     ,
        @old_SVG_CD            VARCHAR(2)     , 
        @old_BNK_CD            VARCHAR(2)     ,
        @old_SEQNO             VARCHAR(5)     , 
        @old_ACCNO             VARCHAR(22)    ,
        @old_ACCT_CD           VARCHAR(9)     , 
        @old_UPDTPS            VARCHAR(5)     ,
        @old_CONT_DTE          VARCHAR(10)    , 
        @old_EDTE              VARCHAR(10)    ,
        @old_CLOSE_DTE         VARCHAR(10)    ,
        @old_IJA_CLS_CD        VARCHAR(2)     ,
        @old_YR_RAT            NUMERIC(4, 2)  ,
        @old_COTAX_RAT         NUMERIC(4, 2)  ,
        @old_CONT_MONY         NUMERIC(16, 2) ,
        @old_PY_DTE            VARCHAR(10)    ,  
        @old_MONTH_PY          NUMERIC(16, 2) ,
        @old_IJA_ACQ_DTE       VARCHAR(10)    ,  
        @old_TERM_CLS_CD       VARCHAR(4)     ,
        @old_T_PY_CNT          NUMERIC(3, 0)  ,
        @old_COMMENTS          VARCHAR(200)   ,
        @old_HOSPI             VARCHAR(1)    
         

    /* 변수초기화 */
    SELECT @old_FUNDS_KND_CD  = '' 
    SELECT @old_SVG_CD        = ''
    SELECT @old_BNK_CD        = ''
    SELECT @old_SEQNO         = ''
    SELECT @old_ACCNO         = ''
    SELECT @old_ACCT_CD       = ''
    SELECT @old_UPDTPS        = ''
    SELECT @old_CONT_DTE      = ''
    SELECT @old_EDTE          = ''
    SELECT @old_CLOSE_DTE     = ''
    SELECT @old_IJA_CLS_CD    = ''
    SELECT @old_YR_RAT        = 0
    SELECT @old_COTAX_RAT     = 0
    SELECT @old_CONT_MONY     = 0
    SELECT @old_PY_DTE        = ''
    SELECT @old_MONTH_PY      = 0
    SELECT @old_IJA_ACQ_DTE   = ''
    SELECT @old_TERM_CLS_CD   = ''
    SELECT @old_T_PY_CNT      = 0
    SELECT @old_COMMENTS      = ''
    SELECT @old_HOSPI         = ''
    
    /* 델파이에서 메세지 처리를 하기 위하여 빈쿼리 하나를 select한다.. */
    SELECT @iKEY = ACCT_CD
      FROM GCCACCTT
     WHERE ACCT_CD = '00000'

    /* 수정이나 삭제된 내역 조회 */        
    SELECT @old_FUNDS_KND_CD = FUNDS_KND_CD   ,
           @old_SVG_CD       = SVG_CD         ,
           @old_BNK_CD       = BNK_CD         ,
           @old_SEQNO        = SEQNO          ,
           @old_ACCNO        = ACCNO          ,
           @old_ACCT_CD      = ACCT_CD        ,
           @old_UPDTPS       = UPDTPS         ,
           @old_CONT_DTE     = CONT_DTE       ,
           @old_EDTE         = EDTE           ,
           @old_CLOSE_DTE    = CLOSE_DTE      ,
           @old_IJA_CLS_CD   = IJA_CLS_CD     ,
           @old_YR_RAT       = YR_RAT         ,
           @old_COTAX_RAT    = COTAX_RAT      ,
           @old_CONT_MONY    = CONT_MONY      ,
           @old_PY_DTE       = PY_DTE         ,
           @old_MONTH_PY     = MONTH_PY       ,
           @old_IJA_ACQ_DTE  = IJA_ACQ_DTE    ,
           @old_TERM_CLS_CD  = TERM_CLS_CD    ,
           @old_T_PY_CNT     = T_PY_CNT       ,
           @old_COMMENTS     = COMMENTS       ,
           @old_HOSPI        = HOSPI 
      FROM deleted
           
    /* 예금정보이력등록 */
    INSERT INTO GCMSVCHT ( FUNDS_KND_CD    ,
                           SVG_CD         ,
                           BNK_CD         ,
                           SEQNO          ,
                           UPDT_DTETM     ,
                           ACCNO          ,
                           ACCT_CD        ,
                           UPDTPS         ,
                           CONT_DTE       ,
                           EDTE           ,
                           CLOSE_DTE      ,
                           IJA_CLS_CD     ,
                           YR_RAT         ,
                           COTAX_RAT      ,
                           CONT_MONY      ,
                           PY_DTE         ,
                           MONTH_PY       ,
                           IJA_ACQ_DTE    ,
                           TERM_CLS_CD    ,
                           T_PY_CNT       ,
                           COMMENTS       ,
                           HOSPI       )
               VALUES( @old_FUNDS_KND_CD  ,
                       @old_SVG_CD        ,
                       @old_BNK_CD        ,
                       @old_SEQNO         ,
                       GETDATE()          ,
                       @old_ACCNO         ,
                       @old_ACCT_CD       ,
                       @old_UPDTPS        ,
                       @old_CONT_DTE      ,
                       @old_EDTE          ,
                       @old_CLOSE_DTE     ,
                       @old_IJA_CLS_CD    ,
                       @old_YR_RAT        ,
                       @old_COTAX_RAT     ,
                       @old_CONT_MONY     ,
                       @old_PY_DTE        ,
                       @old_MONTH_PY      ,
                       @old_IJA_ACQ_DTE   ,
                       @old_TERM_CLS_CD   ,
                       @old_T_PY_CNT      ,
                       @old_COMMENTS      ,
                       @old_HOSPI         )

    /* Sql Error Check */
    IF @@ERROR <> 0 BEGIN
        SELECT @iERROR = 50000 + @@ERROR
        ROLLBACK TRIGGER WITH RAISERROR @iERROR "GCMSVMBT_CHANGES : GCMSVCHT Insert Error..."
    END

	RETURN
GO