/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : GCBGAGRT_OCS_PROC                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Sep  8 2005  8:48PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : GCBGAGRT_OCS_PROC                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'GCBGAGRT_OCS_PROC')
begin
    DROP procedure GCBGAGRT_OCS_PROC
end
go

CREATE PROCEDURE GCBGAGRT_OCS_PROC
AS
  DECLARE
        @FIS_DTE        VARCHAR(8)     ,
        @FIS_YR         VARCHAR(4)     ,
        @FIS_MONTH      VARCHAR(2)     ,
        @MSTER_CD       VARCHAR(9)     ,
        @ACCT_CD        VARCHAR(9)     ,
        @ACCT_CDNM      VARCHAR(50)    ,
        @LEVL           INT            ,
        @ESTI_MONY      NUMERIC(16,2)  ,
        @retmsg         VARCHAR(300)   ,
        @sCNT           INT

    SELECT @FIS_DTE     = ''
    SELECT @FIS_YR      = ''
SELECT @FIS_MONTH   = ''
    SELECT @MSTER_CD    = ''
    SELECT @ACCT_CD     = ''
    SELECT @ACCT_CDNM   = ''
    SELECT @LEVL        = 0
    SELECT @ESTI_MONY   = 0
    SELECT @sCNT        = 0
    SELECT @retmsg      = ''

/*
    CREATE TABLE TMP_GCBGAGRT
             ( FIS_YR       VARCHAR(4),
               FIS_MONTH    VARCHAR(2),
               MSTER_CD     VARCHAR(9),
               ACCT_CD      VARCHAR(9),
               ACCT_CDNM    VARCHAR(50),
               LEVL         INT,
               ESTI_MONY    NUMERIC(16,2)
             )
*/

      declare sel_cur cursor for

    /* 2005년도 수입처리전표이면서 OCS관련 의료수익계정인 자료를 대상으로 Conversion 한다. */
    SELECT DISTINCT SUBSTRING(FIS_DTE,1,4) FIS_YR,
                    SUBSTRING(FITE,5,2) FIS_MONTH
      FROM GCSLIPFT

     open sel_cur

    fetch sel_cur into @FIS_YR,
                       @FIS_MONTH


    /* 입력된 건수만큼 처리한다 */
    WHILE @@sqlstatus = 0 BEGIN

         declare acct_cur cursor for

             SELECT MST         ACCT_CD,
                    ACCT_CDNM,
                    LEVL,
                    ESTI_MONY
               FROM TMP_GCBGAGRT
              WHERE FIS_YR    = @FIS_YR
                AND FIS_MONTH = @FIS_MONTH
                AND ESTI_MONY <> 0T_CD IN (SELECT ACCT_CD
                                  FROM GCCACCTT
                                 WHERE BUD_CD = '1'
                                   AND IN_ACCT_YN = 'Y')
              ORDER BY ACCT_CD

         open acct_cur

         fetch accCD,
                             @ACCT_CD,
                             @ACCT_CDNM,
                             @LEVL,
                             @ESTI_MONY


        /* 입력된 건수만큼 처리한다 */
        WHILE @@sqlstatus = 0 BEGIN

            /* 해를 구한다. */
            SELECT @FIS_DTE = CONVERT(VARCHAR(10), Dateadd(dd, -1, convert(datetime, DATEADD(MM, 1, CONVERT(DATE, @FIS_YR + @FIS_MONTH + '01')), 112)), 112)

            insert into GCBGAGRT
            (
                   BUD_DTE,
        ACCT_CD,
                   AGRENO,
                   ROWNO,
                   AGRE_STEP,
                   BUD_SEQ,
                   FIS_YR,
                   COST_UNT,
                   BUD_CD,
                   BUD_SEQNO,
     FIS_MONTH,
                   REGDTE,
                   REG_USR,
                   ESTI_MONY,
                   USED_MONY,
                   TITLE,
                   VENDOR,
                   HOSPI
            )
            SELECT @FIS_DTE,
                @ACCT_CD,
                   ISNULL(MAX(AGRENO), 0) + 1,
                   1,
                   '3',
                   3,
                   SUBSTRING(@FIS_DTE, 1, 4),
                   '22BB',
                   '1',
  1,
                   SUBSTRING(@FIS_DTE, 5, 2),
                   CONVERT(VARCHAR(10), GETDATE(), 112),
                   'US001',
                   @ESTI_MONY,
                   @ESTI_MONY,
                   SUBSTRING(@FIS_YR,1,4) + '년' + @FIS_MONTH + '월 ' + @ACCT_CDNM,
                   '22BB',
                   '1'
              FROM GCBGAGRT
             WHERE BUD_DTE = @FIS_DTE

            IF @@ERROR <> 0 BEGIN
                RETURN @@ERROR
            END

             fetch acct_cur i @MSTER_CD,
                                 @ACCT_CD,
                                 @ACCT_CDNM,
                                 @LEVL,
                                 @ESTI_MONY
        END

        /* Cursor Close */
        close acct_cur

 */
        deallocate cursor acct_cur


        fetch sel_cur into @FIS_YR,
                           @FIS_MONTH
    END

    /* Cursor Close */
    close sel_cur

    /* Cusor Deallocate */
    deallocate cursor sel_cur


    SELECT FIS_YR, ACCT_CD, SUM   FROM GCBGAGRT
     WHERE BUD_CD = '1'
     GROUP BY FIS_YR, ACCT_CD

    RETURN

