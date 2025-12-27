/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : GCBGEXTT_RECALC_PROC                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Sep 28 2006  4:38PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : GCBGEXTT_RECALC_PROC                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'GCBGEXTT_RECALC_PROC')
begin
    DROP procedure GCBGEXTT_RECALC_PROC
end
go
CREATE PROCEDURE GCBGEXTT_RECALC_PROC( @A_BUD_DTE VARCHAR(8), @A_BUD_CD VARCHAR(8), @A_ACCT_CD VARCHAR(8) )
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
        @new_HOSPI    VARCHAR(1),
        @new_ESTI_MONY            NUMERIC(16, 2),
        @new_USED_MONY            NUMERIC(16, 2)

    SET   @new_FISYR        = ''
    SET   @new_COST_UNT     = ''
    SET   @new_BUD_CD       = ''
    SET   @new_ACCT_CD      = ''
    SET   @new_BUD_SEQNO    = 0
    SET   @new_FIS_MONTH    = ''
    SET   @new_HOSPI        = ''
    SET   @new_ESTI_MONY    = 0
    SET   @new_USED_MONY    = 0




    DELETE
--    SELECT *
    FROM GCBGEXTT
    WHERE NOT EXISTS (
      SELECT 1
       FROM GCBGAGRT M
      WHERE M.BUD_DTE LIKE @A_BUD_DTE
        AND M.ACCT_CD LIKE @A_ACCT_CD
        AND M.BUD_CD LIKE @A_BUD_CD
        AND SUBSTRING(M.BUD_DTE,1,4) = GCBGEXTT.FIS_YR
        AND M.COST_UNT  = GCBGEXTT.COST_UNT
 AND M.BUD_CD  = GCBGEXTT.BUD_CD
        AND M.ACCT_CD  = GCBGEXTT.ACCT_CD
        AND M.BUD_SEQNO  = GCBGEXTT.BUD_SEQNO
        AND (CASE DATEPART(QUARTER, CONVERT(DATE, SUBSTRING(M.BUD_DTE,1,6) + '01') ) WHEN 1 THEN '01' WHEN 2 THEN '04' WHEN 3 THEN'07' WHEN 4 THEN '10' ELSE '' END) = GCBGEXTT.FIS_MONTH
        AND ISNULL(M.HOSPI,'1')  = GCBGEXTT.HOSPI
        )
        AND FIS_YR = SUBSTRING(@A_BUD_DTE,1,4)
        AND ACCT_CD LIKE @A_ACCT_CD
        AND BUD_CD LIKE @A_BUD_CD
        AND ESTI_MONY <> 0


    DELETE
--    SELECT *
    FROM GCBGEXTT
    WHERE EXISTS (
      SELECT 1
       FROM GCBGAGRT M
      WHERE M.BUD_DTE LIKE @A_BUD_DTE
        AND M.ACCT_CD LIKE @A_ACCT_CD
        AND M.AGRE_STEP ='4'
        AND M.BUD_CD LIKE @A_BUD_CD
        AND SUBSTRING(M.BUD_DTE,1,4) = GCBGEXTT.FIS_YR
        AND M.COST_UNT  = GCBGEXTT.COST_UNT
        AND M.BUD_CD  = GCBGEXTT.BUD_CD
        AND M.ACCT_CD  = GCBGEXTT.ACCT_CD
        AND M.BUD_SEQNO  = GCBGEXTT.BUD_SEQNO
        AND (CASE DATEPART(QUARTER, CONVERT(DATE, SUBSTRING(M.BUD_DTE,1,6) + '01') ) WHEN 1 THEN '01' WHEN 2 THEN '04' WHEN 3 THEN '07' WHEN 4 THEN '10' ELSE '' END) = GCBGEXTT.FIS_MONTH
        AND ISNULL(M.HOSPI,'1')  = GCBGEXTT.HOSPI
        )
        AND FIS_YR = SUBSTRING(@A_BUD_DTE,1,4)
        AND ACCT_CD LIKE @A_ACCT_CD
        AND BUD_CD LIKE @A_BUD_CD
        AND ESTI_MONY <> 0


--RETURN

   DECLARE GCBGAGRT_CURSOR  CURSOR for
      SELECT
            SUBSTRING(BUD_DTE,1,4) AS FIS_YR,
       COST_UNT AS COST_UNT,
            BUD_CD AS BUD_CD,
            ACCT_CD AS ACCT_CD,
            BUD_SEQNO AS BUD_SEQNO,
            (CASE DATEPART(QUARTER, CONVERT(DATE, SUBSTRING(BUD_DTE,1,6) + '01') ) WHEN 1 THEN '01' WHEN 2 THEN '04' WHEN 3THEN '07' WHEN 4 THEN '10' ELSE '' END) AS FIS_MONTH,
            ISNULL(HOSPI,'1') AS HOSPI,
            SUM(ESTI_MONY) AS ESTI_MONY,
            SUM(USED_MONY) AS USED_MONY
       FROM GCBGAGRT
      WHERE BUD_DTE LIKE @A_BUD_DTE
        AND ACCT_CD LIKE @A_ACCT_CD
        AND AGRE_STEP ='3'
        AND BUD_CD LIKE @A_BUD_CD
      GROUP BY SUBSTRING(BUD_DTE,1,4),
            CASE DATEPART(QUARTER, CONVERT(DATE, SUBSTRING(BUD_DTE,1,6) + '01') ) WHEN 1 THEN '01' WHEN 2 THEN '04' WHEN 3 THEN '07' WHEN 4 THEN '10' ELSE '' END,
            COST_UNT, BUD_CD, ACCT_CD, BUD_SEQNO, HOSPI

   OPEN GCBGAGRT_CURSOR

   FETCH GCBGAGRT_CURSOR INTO
         @new_FISYR,
         @new_COST_UNT,
         @new_BUD_CD,
         @new_ACCT_CD,
         @new_BUD_SEQNO,
         @new_FIS_MONTH,
         @new_HOSPI,
         @new_ESTI_MONY,
         @new_USED_MONY

   SET @iD_STATUS  =  @@sqlstatus

   /* 입력된 건수만큼 처리한다 */
   WHILE @iD_STATUS = 0 BEGIN

              if exists ( SELECT 1
                            FROM GCBGEXTT
                           WHERE FIS_YR     = @new_FISYR
                             AND COST_UNT   = CASE @new_ACCT_CD WHEN '12350' THEN '21CA' ELSE @new_COST_UNT END
                             AND BUD_CD    = @new_BUD_CD
                             AND ACCT_CD    = @new_ACCT_CD
                             AND BUD_SEQNO  = @new_BUD_SEQNO
                             AND HOSPI      = @new_HOSPI
                             AND FIS_MONTH  = @new_FIS_MONTH )
              BEGIN
                 ------------------------------------------------------
                  UPDATE GCBGEXTT
                     SET ESTI_MONY = ISNULL(@new_ESTI_MONY,0)
                        ,USED_MONY = ISNULL(@new_USED_MONY,0)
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
                 INSERT INTO GCBGEXTT( FIS_YR
                                     ,COST_UNT
                                     ,BUD_CD
                                     ,ACCT_CD
                                     ,BUD_SEQNO
                                     ,FIS_MONTH
                                     ,ESTI_MONY
                                     ,USED_MONY
                                     ,HOSPI   )
                            VALUES ( @new_FISYR
                               ,CASE @new_ACCT_CD WHEN '12350' THEN '21CA' ELSE @new_COST_UNT END
                                    ,@new_BUD_CD
                                    ,@new_ACCT_CD
                                    ,@new_BUD_SEQNO
                                  ,@new_FIS_MONTH
                                    ,ISNULL(@new_ESTI_MONY,0)
                                    ,ISNULL(@new_USED_MONY,0)
                                    ,@new_HOSPI )
             END



        FETCH GCBGAGRT_CURSOR INTO
                 @new_FISYR,
                 @new_COST_UNT,
                 @new_BUD_CD,
                 @new_ACCT_CD,
                 @new_BUD_SEQNO,
                 @new_FIS_MONTH,
                 @new_HOSPI,
                 @new_ESTI_MONY,
                 @new_USED_MONY

         SELECT @iD_STATUS  =  @@sqlstatus

      END   /*end-while D_ACCT_CURSOR*/

      CLOSE GCBGAGRT_CURSOR    /* Cursor Close */
      DEALLOCATE CURSOR GCBGAGRT_CURSOR  /* Cusor Deallocate */

END

