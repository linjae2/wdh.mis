/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : TR_GCFXASTT_CHANGES                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Dec 14 2006  1:31PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : TR_GCFXASTT_CHANGES                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'TR'
               and name = 'TR_GCFXASTT_CHANGES')
begin
    DROP procedure TR_GCFXASTT_CHANGES
end
go

CREATE TRIGGER TR_GCFXASTT_CHANGES ON GCFXASTT FOR UPDATE, DELETE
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
        @iKEY        VARCHAR(100)   ,    /* 프린트키값           */
        @oRETMSG            VARCHAR(300)        /* 예산처리메세지       */

    /* 변수선언 */
    DECLARE
       @old_MGTNO                varchar(9) ,
       @old_ACQ_DTE              varchar(10),
       @old_REGDTE               varchar(10),
       @old_REG_USR              varchar(5),
       @old_UPDT_DTE             varchar(10),
       @old_UPDTPS               varchar(5),
       @old_MODEL_NM             varchar(60),
       @old_SZ                 varchar(30),
       @old_UNT                  varchar(4),
       @old_ACCT_CD              varchar(9),
       @old_ENDUYR               numeric(2, 0),
       @old_DPRC_CNT             numeric(3, 0),
       @old_ENDUYR_SEQNO         varchar(1),
       @old_ASSET_OPER_DEPT      varchar(5),
       @old_ASSET_USE_DEPT       varchar(5),
       @old_BLDG                 varchar(4),
       @old_FLOOR                varchar(4),
       @old_PART                 varchar(1),
       @old_ROOM                 varchar(5),
       @old_POS                  varchar(10),
       @old_POS_CD               varchar(10),
       @old_ACQ_PRC              numeric(16, 2),
       @old_REMAINDER            numeric(16, 2),
       @old_INS_MGTNO     varchar(4),
       @old_INS_VALID            varchar(1),
       @old_LEASE_YN             varchar(1),
       @old_ASSET_FRCT_CD        varchar(6),
       @old_DUTYFREE_EDTE        varchar(10),
       @old_FLOAN_NO             varchar(7),
 @old_IMP_NO               varchar(20),
       @old_INS_BANK             varchar(2),
       @old_INS_MONY             numeric(16, 2),
       @old_INS_FROM             varchar(10),
       @old_INS_TO               varchar(10),
       @old_HOSPI         varchar(1),
       @old_ETC_IP               varchar(20),
       @old_ASSET_KBN            varchar(1),
       @old_NCC_REGDT            varchar(10),
       @old_ASSET_SENTA_DEPT     varchar(5)

    /* Variable Initialize */
    SELECT @g_state           = ''
    SELECT @g_oldsvg_trs_cd   = ''
    SELECT @g_newsvg_trs_cd   = ''
    SELECT @g_old_cnt         = 0
    SELECT @g_new_cnt         = 0

    SELECT @iRET_STATUS       = 0
    SELECT @iERROR            = 0
    SELECT @iKEY          = ''
    SELECT @oRETMSG           = ''


   SELECT  @old_MGTNO            = ''
   SELECT  @old_ACQ_DTE          = ''
   SELECT  @old_REGDTE           = ''
   SELECT  @old_REG_USR          = ''
   SELECT  @old_UPDT_DTE         = ''
   SELECT  @old_UPDTPS           = ''
   SELECT  @old_MODEL_NM         = ''
   SELECT  @old_SZ               = ''
   SELECT  @old_UNT              = ''
   SELECT  @old_ACCT_CD          = ''
   SELECT  @old_ENDUYR           = 0
   SELECT  @old_DPRC_CNT       = 0
   SELECT  @old_ENDUYR_SEQNO     = ''
   SELECT  @old_ASSET_OPER_DEPT  = ''
   SELECT  @old_ASSET_USE_DEPT   = ''
   SELECT  @old_BLDG             = ''
   SELECT  @old_FLOOR            = ''
   SELECT  @old_PART             = ''
   SELECT  @old_ROOM             = ''
   SELECT  @old_POS              = ''
   SELECT  @old_POS_CD           = ''
   SELECT  @old_ACQ_PRC          = 0
   SELECT  @old_REMAINDER        = 0
   SELECT  @old_INS_MGTNO        = ''
   SELECT  @old_INS_VALID = ''
   SELECT  @old_LEASE_YN         = ''
   SELECT  @old_ASSET_FRCT_CD    = ''
   SELECT  @old_DUTYFREE_EDTE    = ''
   SELECT  @old_FLOAN_NO         = ''
   SELECT  @old_IMP_NO           = ''
   SELECT  @old_INS_BANK         = ''
   SELECT  @old_INS_MONY         = 0
   SELECT  @old_INS_FROM         = ''
   SELECT  @old_INS_TO           = ''
   SELECT  @old_HOSPI            = ''
   SELECT  @old_ETC_IP           = ''
   SELECT  @old_ASSET_KBN        = ''
   SELECT  @old_NCC_REGDT        = ''
   SELECT  @old_ASSET_SENTA_DEPT = ''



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
              MGTNO           ,
              ACQ_DTE         ,
              REGDTE          ,
              REG_USR       ,
              UPDT_DTE        ,
              UPDTPS          ,
              MODEL_NM        ,
              SZ              ,
              UNT             ,
              ACCT_CD         ,
              ENDUYR          ,
DPRC_CNT        ,
              ENDUYR_SEQNO    ,
              ASSET_OPER_DEPT ,
              ASSET_USE_DEPT  ,
              BLDG            ,
              FLOOR           ,
              PART            ,
              ROOM            ,
         POS             ,
              POS_CD          ,
              ACQ_PRC         ,
              REMAINDER       ,
              INS_MGTNO       ,
              INS_VALID       ,
              LEASE_YN        ,
              ASSET_FRCT_CD ,
              DUTYFREE_EDTE   ,
              FLOAN_NO        ,
              IMP_NO          ,
              INS_BANK        ,
              INS_MONY        ,
              INS_FROM        ,
              INS_TO          ,
              HOSPI          ,
              ETC_IP          ,
              ASSET_KBN       ,
              NCC_REGDT       ,
              ASSET_SENTA_DEPT
        FROM deleted


      print 'GCFXASTT_CHANGES : Select UPDATE/DELETE....'

    END
    /* Open Cursor */
    open sel_cur
    IF (@g_state = 'UPDATE')  or  (@g_state = 'DELETE') BEGIN
        fetch sel_cur into
              @old_MGTNO            ,
              @old_ACQ_DTE          ,
              @old_REGDTE           ,
              @old_REG_USR          ,
              @old_UPDT_DTE         ,
              @old_UPDTPS           ,
              @old_MODEL_NM         ,
              @old_SZ               ,
              @old_UNT              ,
              @old_ACCT_CD          ,
           @old_ENDUYR           ,
              @old_DPRC_CNT         ,
              @old_ENDUYR_SEQNO     ,
              @old_ASSET_OPER_DEPT  ,
              @old_ASSET_USE_DEPT   ,
              @old_BLDG             ,
              @old_FLOOR            ,
              @old_PART             ,
              @old_ROOM             ,
              @old_POS              ,
              @old_POS_CD           ,
              @old_ACQ_PRC          ,
              @old_REMAINDER        ,
        @old_INS_MGTNO        ,
              @old_INS_VALID        ,
              @old_LEASE_YN         ,
              @old_ASSET_FRCT_CD    ,
              @old_DUTYFREE_EDTE    ,
              @old_FLOAN_NO         ,
              @old_IMP_NO         ,
              @old_INS_BANK         ,
              @old_INS_MONY         ,
              @old_INS_FROM         ,
              @old_INS_TO           ,
              @old_HOSPI            ,
              @old_ETC_IP           ,
     @old_ASSET_KBN        ,
              @old_NCC_REGDT        ,
              @old_ASSET_SENTA_DEPT

    END
    WHILE @@sqlstatus = 0 BEGIN
        IF (@g_state = 'UPDATE')  or  (@g_state = 'DELETE') BEGIN
           INSERT INTO GCFXACHT
                   ( MGTNO
                        , UPDT_DTETM
                        , ACQ_DTE
                        , REGDTE
                        , REG_USR
                        , UPDT_DTE
                        , UPDTPS
         , MODEL_NM
                        , SZ
                        , UNT
                        , ACCT_CD
                        , ENDUYR
                        , DPRC_CNT
                        , ENDUYR_SEQNO
                        , ASSET_OPER_DEPT
                        , ASSET_USE_DEPT
                        , BLDG
                        , FLOOR
                        , POS
                        , ACQ_PRC
                        , REMAINDER
                        , INS_MGTNO
                        , INS_VALID
                        , LEASE_YN
                        , ASSET_FRCT_CD
                        , DUTYFREE_EDTE
                        , FLOAN_NO
                        , IMP_NO )
                 VALUES(  @old_MGTNO
                        , GETDATE()
                        , @old_ACQ_DTE
                        , @old_REGDTE
                        , @old_REG_USR
                        , @old_UPDT_DTE
                        , @old_UPDTPS
                      , @old_MODEL_NM
                        , @old_SZ
                        , @old_UNT
                        , @old_ACCT_CD
                        , CONVERT(VARCHAR(10), @old_ENDUYR)
                        , @old_DPRC_CNT
                     , @old_ENDUYR_SEQNO
                        , @old_ASSET_OPER_DEPT
                        , @old_ASSET_USE_DEPT
                        , @old_BLDG
                        , @old_FLOOR
                        , @old_POS
                 , @old_ACQ_PRC
                        , @old_REMAINDER
                        , @old_INS_MGTNO
                        , @old_INS_VALID
                        , @old_LEASE_YN
                        , @old_ASSET_FRCT_CD
               , @old_DUTYFREE_EDTE
                        , @old_FLOAN_NO
                        , @old_IMP_NO )
        END
        fetch sel_cur into
              @old_MGTNO            ,
              @old_ACQ_DTE          ,
              @old_REGDTE           ,
              @old_REG_USR          ,
              @old_UPDT_DTE         ,
              @old_UPDTPS           ,
              @old_MODEL_NM         ,
              @old_SZ               ,
              @old_UNT              ,
              @old_ACCT_CD          ,
              @old_ENDUYR           ,
              @old_DPRC_CNT         ,
              @old_ENDUYR_SEQNO     ,
              @old_ASSET_OPER_DEPT  ,
              @old_ASSET_USE_DEPT   ,
              @old_BLDG             ,
              @old_FLOOR            ,
              @old_PART             ,
              @old_ROOM             ,
              @old_POS              ,
              @old_POS_CD           ,
              @old_ACQ_PRC          ,
            @old_REMAINDER        ,
              @old_INS_MGTNO        ,
              @old_INS_VALID        ,
              @old_LEASE_YN         ,
              @old_ASSET_FRCT_CD    ,
              @old_DUTYFREE_EDTE    ,
              @old_FLOAN_NO         ,
              @old_IMP_NO           ,
              @old_INS_BANK         ,
              @old_INS_MONY         ,
              @old_INS_FROM         ,
              @old_INS_TO           ,
              @old_HOSPI            ,
         @old_ETC_IP           ,
              @old_ASSET_KBN        ,
              @old_NCC_REGDT        ,
              @old_ASSET_SENTA_DEPT

    END
    /* Cursor Close */
    close sel_cur

    /* Cusor Deallocate */
    deallocate cursorsel_cur

    RETURN

