/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_aorum800_03                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Oct 10 2006  9:17AM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_aorum800_03                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_aorum800_03')
begin
    DROP procedure sp_aorum800_03
end
go
CREATE PROCEDURE sp_aorum800_03(
  @work_date varchar(8)
)
AS
BEGIN

/*
SELECT *--DISTINCT BIL_CD, BIL_NO
from mis..GCSLIPFT
WHERE REGDTE LIKE '20060904%'
AND SEQNO = '003'
AND SLP_CD ='1'


SELECT *
from mis..GCPSLPFT
WHERE REGDTE LIKE'20060904%'
AND SEQNO = '003'
AND SLP_CD ='1'
*/
    /* 변수선언 */
    DECLARE
        @iD_STATUS         INT,

        @iSEQNO            INT,
        @SEQNO             VARCHAR(3),

        @iBIL_NO           INT,
        @BIL_NO VARCHAR(3),

        @OUTIN             VARCHAR(1),
        @COMMENTS          VARCHAR(200),
        @RCPDATE           VARCHAR(8),
        @ACCT_CD           VARCHAR(9),
        @TITLE             VARCHAR(100),
        @BNK_CD            VARCHAR(2),
        @ACCNO             VARCHAR(22),
        @MGTNO             VARCHAR(15),
        @FUNDS_KND_CD      VARCHAR(2),
        @D_MONY            NUMERIC(16, 2),
        @C_MONY            NUMERIC(16, 2)

    SET   @OUTIN           = ''
    SET   @COMMENTS        = ''
    SET   @RCPDATE         = ''
    SET   @ACCT_CD         = ''
    SET   @TITLE           = ''
    SET   @BNK_CD          = ''
    SET   @ACCNO           = ''
    SET   @MGTNO           = ''
    SET   @FUNDS_KND_CD    = ''
    SET   @D_MONY          = 0
    SET   @C_MONY          = 0


    DECLARE GCOCSSLP_CUR  CURSOR for
        select a.OUTIN as OUTIN,
               convert(varchar(20), a.SEQNO) as COMMENTS,
               a.RCPDATE as RCPDATE,
c.ACCT_CD as ACCT_CD,
               c.REMARK as TITLE,
               a.BNK_CD as BNK_CD,
               a.ACCNO as ACCNO,
               a.MGTNO as MGTNO,
               a.FUNDS_KND_CD as FUNDS_KND_CD,
               sum(case when (c.CDYN = 'D' and sign(a.MONEY) > 0) or (c.CDYN = 'C' and sign(a.MONEY) < 0) then abs(a.MONEY) else 0 end) as D_MONY,
               sum(case when (c.CDYN = 'D' and sign(a.MONEY) < 0) or (c.CDYN = 'C' and sign(a.MONEY) > 0) then abs(a.MONEY) else 0 end) as C_MONY
     from mis..GCOCSSLP a, mis..GCOCSTXT c
         where a.SEQNO = c.SEQNO
           and a.OUTIN = c.OUTIN
           and a.WORKYN = 'N'
           and RCPDATE = @work_date
         group by a.OUTIN, a.SEQNO, a.RCPDATE, c.ACCT_CD, c.REMARK, a.BNK_CD, a.ACCNO, a.MGTNO, a.FUNDS_KND_CD
        having sum(a.MONEY) <> 0
         order by a.SEQNO



   OPEN GCOCSSLP_CUR

   FETCH GCOCSSLP_CUR INTO
          @OUTIN
         ,@COMMENTS
         ,@RCPDATE
         ,@ACCT_CD
         ,@TITLE
       ,@BNK_CD
         ,@ACCNO
         ,@MGTNO
         ,@FUNDS_KND_CD
         ,@D_MONY
         ,@C_MONY


   SET @iD_STATUS  =  @@sqlstatus

   SELECT @iSEQNO = CONVERT(INT, ISNULL(MAX(SEQNO),'0')) + 1
     FROM mis..GCSLIPFT S
    WHERE S.REGDTE = @RCPDATE
      AND S.SLP_CD = '4'

   SET @SEQNO = RIGHT('000' + CONVERT(VARCHAR(3), @iSEQNO), 3)


   SELECT @iBIL_NO = CONVERT(INT, ISNULL(MAX(BIL_NO),'0')) + 1
     FROM mis..GCSLIPFT S
    WHERE S.FIS_DTE = @RCPDATE
      AND S.SLP_CD = '4'

   SET @BIL_NO = RIGHT('000' + CONVERT(VARCHAR(3), @iBIL_NO), 3)


   /* 입력된 건수만큼 처리한다 */
   WHILE @iD_STATUS = 0 BEGIN



/*
REGDTE     SLP_CD SEQNO ROWNO HOSPI  OCC_DTE    REG_USR DEPT_CD COST_UNT FUNDS_KND_CD ACCT_CD  D_MONY             C_MONY             FUNDS_CD  BUD_AGRE_NO  SLP_ACT_CD TITLE        VENDOR               BIL_CD BIL_NO                MGTITEM1               EXENM BUD_SEQNO FIS_DTE  BUD_SLP_CD---------- ------ ----- ----- -----  ---------- ------- --
----- -------- ------------ --------- ------------------ ------------------ --------- ------------ ---------- ------------ -------------------- ------ --------------------  ---------------------- ----- --------- -------- ----------20060904   1      003  1     1      20060904   D0023   22BB    22BB     1            41210     0.00               1363780.00         41210     NULL         7          외래일반수익 22BB                 2      002                   22BB                   GC1   0         2006083
0 0


*/

--DELETE from mis..GCSLIPFT WHERE REGDTE = '20060928' AND SLP_CD ='4' AND SEQNO = '001'
--SELECT *  from mis..GCSLIPFT WHERE REGDTE = '20060928' AND SLP_CD ='4' AND SEQNO = '001'


                 INSERT INTO GCSLIPFT(REGDTE, SLP_CD, SEQNO, ROWNO, HOSPI,
                                      OCC_DTE, REG_USR, DEPT_CD, COST_UNT,
                                      FUNDS_KND_CD, ACCT_CD, D_MONY, C_MONY, FUNDS_CD,
                                      BUD_AGRE_NO, SLP_ACT_CD, TITLE,VENDOR, BNK_CD,
                                      ACCNO, MGTNO, BIL_CD, BIL_NO, EXC_RAT,
                                      SVG_TRS_CD, MGTITEM1, MGTITEM2, MGTITEM3,
                                      FIS_DTE, RPLC_NO)
                 SELECT @RCPDATE, '4', @SEQNO, ISNULL(MAX(ROWNO),0) + 1, '1',
                        @RCPDATE, 'AUTO', '22BB', '22BB',
                        @FUNDS_KND_CD, @ACCT_CD, @D_MONY, @C_MONY, '1',
                        '', '3', @TITLE, '22BB', @BNK_CD,
                 @ACCNO, @MGTNO, '2', @BIL_NO, 0,
                        '0', '22BB', @BNK_CD, @ACCNO,
                        @RCPDATE, @RCPDATE + '-' + @OUTIN + '-' + RIGHT('000' + @COMMENTS, 3)
                   FROM GCSLIPFT
                  WHERE REGDTE = @RCPDATE
                    AND SLP_CD = '4'
                    AND SEQNO = @SEQNO



--SELECT * FROM mis..GCOCSSLP



           FETCH GCOCSSLP_CUR INTO
                  @OUTIN
                 ,@COMMENTS
                 ,@RCPDATE
                 ,@ACCT_CD
                 ,@TITLE
                 ,@BNK_CD
                 ,@ACCNO
                 ,@MGTNO
                 ,@FUNDS_KND_CD
                 ,@D_MONY
                 ,@C_MONY


         SELECT @iD_STATUS  =  @@sqlstatus

      END   /*end-while GCOCSSLP_CUR*/

      CLOSE GCOCSSLP_CUR    /* Cursor Close */
      DEALLOCATE CURSOR GCOCSSLP_CUR    /* Cusor Deallocate */


/* GCOCSSLP WORKYN 을 Y로 업데이트 */
    update mis..GCOCSSLP
       set WORKYN = 'Y'
     where WORKYN = 'N'
       and RCPDATE = @work_date

/*

GCOCSSLP WORKYN 을 Y로 업데이트할것.

자동결의서 삭제루틴 만들것.

자동결의후 예산에 반영할것.

예산반영후 GCBGAGRT와 GCSLIPFT 테이블에 관련 번호들 업데이트 할것.




*/


END

