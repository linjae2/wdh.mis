/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : GCBGAGRT_CHG_BUD_DTE_PROC                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Sep  8 2005  8:48PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : GCBGAGRT_CHG_BUD_DTE_PROC                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'GCBGAGRT_CHG_BUD_DTE_PROC')
begin
    DROP procedure GCBGAGRT_CHG_BUD_DTE_PROC
end
go

CREATE PROCEDURE GCBGAGRT_CHG_BUD_DTE_PROC
AS
  DECLARE
    @BUD_DTE               VARCHAR(8)     ,
    @ACCT_CD               VARCHAR(9)     ,
    @ROWNO                 INT            ,
    @BUD_SEQ               INT            ,
    @FIS_YR      VARCHAR(4)     ,
    @COST_UNT              VARCHAR(5)     ,
    @BUD_CD                VARCHAR(1)     ,
    @BUD_SEQNO             INT            ,
    @FIS_MONTH             VARCHAR(2)     ,
    @ESTI_MONY             NUMERIC(16,2)  ,
    @USED_MONY             NUMERIC(16,2)  ,
    @TITLE                 VARCHAR(100)   ,
    @VENDOR                VARCHAR(20)    ,
    @BUD_REQ_NO            VARCHAR(16)

    SELECT @BUD_DTE    = ''
    SELECT @ACCT_CD    = ''
    SELECT @ROWNO      = 0
    SELECT @BUD_SEQ    = 0
    SELECT @FIS_YR     = ''
    SELECT @COST_UNT   = ''
    SELECT @BUD_CD     = ''
    SELECT @BUD_SEQNO  = 0
    SELECT @FIS_MONTH  = ''
    SELECT @ESTI_MONY  = 0
    SELECT @USED_MONY  = 0
    SELECT @TITLE      = ''
    SELECT @VENDOR    = ''
    SELECT @BUD_REQ_NO = ''


      declare sel_cur cursor for


    select BUD_DTE,
           ACCT_CD,
           ROWNO,
           BUD_SEQ,
           FIS_YR,
           COST_UNT,
           BUD_CD,
           BUD_SEQNO,
           FIS_MONTH,
        ESTI_MONY,
           USED_MONY,
           TITLE,
           VENDOR,
           BUD_REQ_NO
      from GCBGAGRT_0224

     open sel_cur

    fetch sel_cur into @BUD_DTE      ,
                       @ACCT_CD      ,
                       @ROWNO  ,
                       @BUD_SEQ      ,
                       @FIS_YR       ,
                       @COST_UNT     ,
                       @BUD_CD       ,
                       @BUD_SEQNO    ,
                       @FIS_MONTH    ,
      @ESTI_MONY    ,
                       @USED_MONY    ,
                       @TITLE        ,
                       @VENDOR       ,
                       @BUD_REQ_NO


    /* 입력된 건수만큼 처리한다 */
    WHILE @@sqlstatus = 0 BEGIN

        insto GCBGAGRT
                 (  BUD_DTE      ,
                    ACCT_CD      ,
                    AGRENO       ,
                    ROWNO        ,
                    AGRE_STEP    ,
                    BUD_SEQ      ,
                    FIS_YR,
                    COST_UNT     ,
                    BUD_CD       ,
                    BUD_SEQNO    ,
                    FIS_MONTH    ,
                    UPDT_DTE     ,
                    UPDTPS       ,
                    ESTI_MONY    ,
            USED_MONY    ,
                    TITLE        ,
                    VENDOR       ,
                    BUD_REQ_NO
                 )
             SELECT '20041231'    ,
                    @ACCT_CD      ,
                    ISNULL(MAX(AGRENO), 0) + 1,
                    @ROWNO        ,
                    '3'           ,
                    @BUD_SEQ      ,
                    '2004'        ,
                    @COST_UNT     ,
                    @BUD_CD       ,
                    @BUD_SEQNO    ,
                    '12'          ,
                    CONVERT(VARCHAR(10), GETDATE(), 112),
                    'US001'       ,
                    @ESTI_MONY    ,
                    @USED_MONY    ,
                    @TITLE        ,
            @VENDOR       ,
                    @BUD_REQ_NO
               FROM GCBGAGRT
              WHERE BUD_DTE = '20041231'


        fetch sel_cur into @BUD_DTE      ,
                           @ACCT_CD      ,
                           @ROWNO    ,
                           @BUD_SEQ      ,
                           @FIS_YR       ,
                           @COST_UNT     ,
                           @BUD_CD       ,
                           @BUD_SEQNO    ,
                           @FIS_MONTH    ,
                           @ESTI_MONY    ,
                           @USED_MONY    ,
                           @TITLE        ,
                           @VENDOR       ,
                           @BUD_REQ_NO
   END

    /* Cursor Close */
 sel_cur

    /* Cusor Deallocate */
    deallocate cursor sel_cur

    DELETE FROM GCBGAGRT
      WHERE BUD_DTE + ACCT_CD + CONVERT(VARCHAR, AGRENO) + CONVERT(VARCHAR, ROWNO) + CONVERT(VARCHAR, AGRE_STEP) IN
          ( SELECT BUD_DTE + ACCT_CD + CONVERT(R, AGRENO) + CONVERT(VARCHAR, ROWNO) + CONVERT(VARCHAR, AGRE_STEP)
              FROM GCBGAGRT_0224
          )

    SELECT GCBGAGRT.BUD_DTE, GCBGAGRT.ACCT_CD, GCBGAGRT.AGRENO, GCBGAGRT.ROWNO, GCBGAGRT.AGRE_STEP, GCBGAGRT.BUD_SEQ, GCBGAGRT.FIS_YR, GCBGAGRT.COST_UNT, GCBGAGRT.BUD_CD, GCBGAGRT.BUD_SEQNO, GCBGAGRT.FIS_MONTH, GCBGAGRT.REGDTE, GCBGAGRT.REG_USR, GCBGAGRT.UPDT_DTE, GCBGAGRT.UPDTPS, GCBGAGRT.BUY_REQ_NO, GCBGAGRT.LINE_NO, GCBGAGRT.SLPNO, GCBGAGRT.ESTI_MONY, GCBGAGRT.USED_MONY, GCBGAGRT.CANCEL_DTE,
 GCBGAGRT.CANCEL_STEP, GCBGAGRT.TITLE, GCBGAGRT.VENDOR, GCBGAGRT.BUD_REQ_NO, GCBGAGRT.ACCT_MONY, GCBGAGRT.BUY_CLS, GCBGAGRT.OG_MONY, GCBGAGRT.HOSPI
      FROM GCBGAGRT
     WHERE BUD_DTE = '20041231'
       AND ACCT_CD IN (SELECT ACCT_CD FROM GCBGAGRT_0224)

    RETURN

