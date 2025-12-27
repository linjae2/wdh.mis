/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : GCBGEXTT_RECALC_PROC2                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Oct  2 2006  5:27PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : GCBGEXTT_RECALC_PROC2                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'GCBGEXTT_RECALC_PROC2')
begin
    DROP procedure GCBGEXTT_RECALC_PROC2
end
go
CREATE PROCEDURE GCBGEXTT_RECALC_PROC2( @A_BUD_DTE VARCHAR(8), @A_BUD_CD VARCHAR(8), @A_ACCT_CD VARCHAR(8) )
AS
BEGIN
    /* 변수선언 */
    DECLARE
        @iD_STATUS                INT,
        @new_FISYR                VARCHAR(8),
        @new_COST_UNT             VARCHAR(5),
        @new_BUD_CD               VARCHAR(1),
        @new_ACCT_CD              VARCHAR(6),
        @new_BUD_SEQNO            NUMERIC(5, 0),
        @new_FIS_MONTH            VARCHAR(2),
        @new_HOSPI     VARCHAR(1),
        @new_CTRL_MONY            NUMERIC(16, 2)

    SET   @new_FISYR        = ''
    SET   @new_COST_UNT     = ''
    SET   @new_BUD_CD       = ''
    SET   @new_ACCT_CD      = ''
    SET   @new_BUD_SEQNO    = 0
    SET   @new_FIS_MONTH    = ''
    SET   @new_HOSPI        = ''
    SET   @new_CTRL_MONY    = 0



   DECLARE GCBGAGRT_CURSOR  CURSOR for
      select FIS_YR, COST_UNT, BUD_CD, ACCT_CD, BUD_SEQNO, FIS_MONTH, HOSPI, CTRL_MONY
      from GCBGADTT
      WHERE FIS_YR = '2006'
      AND FIS_MONTH = '10'


   OPEN GCBGAGRT_CURSOR

   FETCH GCBGAGRT_CURSOR INTO
         @new_FISYR,
         @new_COST_UNT,
         @new_BUD_CD,
         @new_ACCT_CD,
         @new_BUD_SEQNO,
         @new_FIS_MONTH,
    @new_HOSPI,
         @new_CTRL_MONY

   SET @iD_STATUS  =  @@sqlstatus

   /* 입력된 건수만큼 처리한다 */
   WHILE @iD_STATUS = 0 BEGIN

              if exists ( SELECT 1
                            FROM GCBGEXTT
WHERE FIS_YR     = @new_FISYR
                             AND COST_UNT   = CASE @new_ACCT_CD WHEN '12350' THEN '21CA' ELSE @new_COST_UNT END
                             AND BUD_CD     = @new_BUD_CD
                             AND ACCT_CD    = @new_ACCT_CD
                             AND BUD_SEQNO  = @new_BUD_SEQNO
                             AND HOSPI      = @new_HOSPI
                             AND FIS_MONTH  = @new_FIS_MONTH )
              BEGIN
                 ------------------------------------------------------

                  UPDATE GCBGEXTT
                     SET ADD_BUD = ISNULL(@new_CTRL_MONY,0)
                  WHERE FIS_YR     = @new_FISYR
                    AND COST_UNT   = CASE @new_ACCT_CD WHEN '12350' THEN '21CA' ELSE @new_COST_UNT END
                    AND BUD_CD     = @new_BUD_CD
                    AND ACCT_CD    = @new_ACCT_CD
                    AND BUD_SEQNO  = @new_BUD_SEQNO
                    AND HOSPI      = @new_HOSPI
                    AND FIS_MONTH  = @new_FIS_MONTH
             END
             ELSE BEGIN
                 ------------------------------------------------------
                INSERT INTO GCBGEXTT(FIS_YR, COST_UNT, BUD_CD, ACCT_CD, BUD_SEQNO, FIS_MONTH, HOSPI, ADD_BUD)
                VALUES(@new_FISYR, @new_COST_UNT, @new_BUD_CD, @new_ACCT_CD, @new_BUD_SEQNO, @new_FIS_MONTH, @new_HOSPI, @new_CTRL_MONY)

             END



           FETCH GCBGAGRT_CURSOR INTO
                 @new_FISYR,
                 @new_COST_UNT,
                 @new_BUD_CD,
                 @new_ACCT_CD,
                 @new_BUD_SEQNO,
                 @new_FIS_MONTH,
                 @new_HOSPI,
                 @new_CTRL_MONY

         SELECT @iD_STATUS  =  @@sqlstatus

    END   /*end-while D_ACCT_CURSOR*/

      CLOSE GCBGAGRT_CURSOR    /* Cursor Close */
      DEALLOCATE CURSOR GCBGAGRT_CURSOR    /* Cusor Deallocate */

END

