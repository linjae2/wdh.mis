/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : GCBGAGRT_REGEN_PROC                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Aug 30 2006  5:30PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : GCBGAGRT_REGEN_PROC                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'GCBGAGRT_REGEN_PROC')
begin
    DROP procedure GCBGAGRT_REGEN_PROC
end
go
CREATE PROCEDURE GCBGAGRT_REGEN_PROC( @AREGDTE VARCHAR(8) )
AS
BEGIN
    /* 변수선언 */
    DECLARE
        @iD_STATUS int,
        @REGDTE   varchar(10),
        @FIS_DTE  varchar(8),
        @SLP_CD   varchar(2),
        @SEQNO    varchar(3),
        @ROWNO    numeric(3),
        @ROWNO2    numeric(3),
        @AGRENO    numeric(3),
        @MONEY    numeric(16,2)


           SELECT ACCT_CD, COST_UNT, REGDTE, BUD_REQ_NO, ESTI_MONY, TITLE
             INTO #GCBGAGRT
               FROM GCBGAGRT GG
              WHERE GG.REGDTE LIKE @AREGDTE||'%'



   DECLARE CUR_GCPSLPFT  CURSOR for
          SELECT A.REGDTE, A.SLP_CD, A.SEQNO, A.ROWNO, A.FIS_DTE, CASE WHEN B.CD_YN = 'D' THEN D_MONY - C_MONY ELSE C_MONY - D_MONY END MONY
        FROM GCPSLPFT A, GCCACCTT B
           WHERE A.REGDTE LIKE @AREGDTE||'%'
             AND B.ACCT_CD     = CASE WHEN A.ACCT_CD IN ('21630','21690') THEN A.FUNDS_CD ELSE A.ACCT_CD END
             AND B.BUD_AGRE_YN = 'Y'
             AND B.BUD_CD     IN ('1','2','3','4')
             AND A.EXENM       = 'GC2'
             AND A.SLP_CD     IN ('1','2','3')
             AND A.SLP_ACT_CD BETWEEN '3' AND '8'
             AND A.ACCT_CD NOT IN ('21630','21690')

/*
             AND A.REGDTE LIKE '20060608%'
             AND A.ACCT_CD = '514411'
             AND A.SEQNO = '007'
*/

             AND NOT EXISTS (SELECT 1 FROM  #GCBGAGRT G
                               WHERE G.ACCT_CD = CASE WHEN A.ACCT_CD IN ('21630','21690') THEN A.FUNDS_CD ELSE A.ACCT_CD END
                                 AND G.COST_UNT = A.COST_UNT
                                 AND SUBSTRING(G.BUD_REQ_NO,1,4) = SUBSTRING(A.FIS_DTE,1,4)
                                 AND (G.TITLE = SUBSTRING(A.TITLE,1,len(G.TITLE))
                                 or  SUBSTRING(G.TITLE,1,len(A.TITLE)) =A.TITLE
                                 OR (SUBSTRING(G.BUD_REQ_NO,1,6) = SUBSTRING(A.FIS_DTE,1,6) AND SUBSTRING(G.BUD_REQ_NO,10,3) = A.SEQNO)
 )
                                 AND SUBSTRING(G.BUD_REQ_NO,9,1) = A.SLP_CD
                                 --AND SUBSTRING(G.BUD_REQ_NO,10,3) = A.SEQNO
                                 AND ABS(G.ESTI_MONY) = ABS(A.C_MONY + A.D_MONY))

   ORDER BY A.ACCT_CD


   OPEN CUR_GCPSLPFT

   FETCH CUR_GCPSLPFT INTO  @REGDTE, @SLP_CD, @SEQNO, @ROWNO, @FIS_DTE, @MONEY

   SET @iD_STATUS  =  @@sqlstatus

   WHILE @iD_STATUS = 0 BEGIN


            SELECT @AGRENO = ISNULL(MAX(AGRENO),0) + 1 FROM GCBGAGRT
            WHERE BUD_DTE = @FIS_DTE

            SELECT @ROWNO2 = ISNULL(MAX(ROWNO),0) + 1 FROM GCBGAGRT
            WHERE BUD_DTE = @FIS_DTE
              AND AGRENO = @AGRENO


            -- 임시테이블 생성.
            SELECT A.FIS_DTE,                                   A.ACCT_CD,                                     @AGRENO AS AGRENO,                                      @ROWNO2 AS ROWNO,                   '3' AS AGRE_STEP,                            3 AS BUD_SEQ,
                           SUBSTRING(A.FIS_DTE,1,4) AS FIS_YR,                     A.COST_UNT,
                   C.BUD_CD,                                    1 AS BUD_SEQNO,
                   (CASE DATEPART(QUARTER, CONVERT(DATE, SUBSTRING(A.FIS_DTE,1,6) + '01') ) WHEN 1 THEN '01' WHEN 2 THEN '04' WHEN 3 THEN '07' WHEN 4 THEN '10' ELSE '' END) AS FIS_MONTH,
                   A.REGDTE,
                   A.REG_USR,                                   CONVERT(VARCHAR(8),GETDATE(),112) AS UPDT_DTE, 'REPARE' AS UPDTPS,                                     '' AS BUY_REQ_NO,                   0 AS LINE_NO,                                '' AS SLPNO,                                   @MONEY AS ESTI_MONY,                                    @MONEY AS USED_MO
NY,
                   '' AS CANCEL_DTE,                            '' AS CANCEL_STEP,                             A.TITLE,                                                A.VENDOR,
                   A.FIS_DTE||A.SLP_CD||A.SEQNO AS BUD_REQ_NO,  0 AS ACCT_MONY,                                '' AS BUY_CLS,                                          0 AS OG_MONY,                   A.HOSPI,                                     A.FIS_DTE||A.SLP_CD||A.BIL_NO BUD_USE_NO,      '|GCBGAGRT_REGEN_PROC-'||CONVERT(V
ARCHAR(20),GETDATE(),111)||' '||CONVERT(VARCHAR(20),GETDATE(),108)||'|' AS WORK_VALUE
              INTO #GCBGAGRT_REPARE
              FROM GCPSLPFT A, GCCACCTT C
             WHERE 1=2

            -- 예산관리부에 새로이 입력하고자 하는 데이터가
           -- 계정과목, 원가부서, 예산구분코드, 추산금액, 벤더가 동일한 자료가 이미 존재하는지 검사.
            IF EXISTS (SELECT 1
                             FROM GCBGAGRT M
                            WHERE EXISTS ( SELECT 1
                        FROM GCPSLPFT A, GCCACCTT C
                                            WHERE A.ACCT_CD = C.ACCT_CD
                                              AND A.REGDTE = @REGDTE
                                              AND A.SLP_CD= @SLP_CD
                                              AND A.SEQNO = @SEQNO
                                              AND A.ROWNO = @ROWNO
                                              AND M.ACCT_CD = A.ACCT_CD
           AND M.COST_UNT = A.COST_UNT
                                              AND M.BUD_CD = C.BUD_CD
                                              AND M.ESTI_MONY = @MONEY
                                              AND M.VENDOR = A.VENDOR
                                           )
                    )
            BEGIN
                 INSERT INTO #GCBGAGRT_REPARE

                         SELECT A.FIS_DTE,                                   A.ACCT_CD,      @AGRENO AS AGRENO,                                      @ROWNO2 AS ROWNO,                                '3' AS AGRE_STEP,                            3 AS BUD_SEQ,                                  SUBSTRING(A.FIS_DTE,1,4) AS FIS_YR,
      A.COST_UNT,
                                C.BUD_CD,                                    1 AS BUD_SEQNO,
                                (CASE DATEPART(QUARTER, CONVERT(DATE, SUBSTRING(A.FIS_DTE,1,6) + '01') ) WHEN 1 THEN '01' WHEN 2 THEN '04' WHEN 3 THEN '07' WHEN 4 THEN '10' ELSE '' END) AS FIS_MONTH,
                                A.REGDTE,
                                A.REG_USR,                                   CONVERT(VARCHAR(8),GETDATE(),112) AS UPDT_DTE, 'REPARE' AS UPDTPS,                           '' AS BUY_REQ_NO,
                                0 AS LINE_NO,                                '' AS SLPNO,                                   @MONEY AS ESTI_MONY,                                    @MONEY AS USED_MONY,
                         '' AS CANCEL_DTE,                            '' AS CANCEL_STEP,                             A.TITLE,                                                A.VENDOR,                                A.FIS_DTE||A.SLP_CD||A.SEQNO AS BUD_REQ_NO,  0 AS ACCT_MONY,                                '' AS BUY_CLS,                                          0 AS OG_MONY,                                A.HOSPI,                                     A.FIS_DTE||A.SLP_CD||A.BIL_NO BUD_USE_NO,      '|GCBGA
GRT_REGEN_PROC-'||CONVERT(VARCHAR(20),GETDATE(),111)||' '||CONVERT(VARCHAR(20),GETDATE(),108)||'|' AS WORK_VALUE
                           FROM GCPSLPFT A, GCCACCTT C
                          WHERE A.ACCT_CD = C.ACCT_CD
                            AND A.REGDTE = @REGDTE
                            AND A.SLP_CD = @SLP_CD
                            AND A.SEQNO = @SEQNO
                            AND ROWNO = @ROWNO

            END ELSE BEGIN


                 INSERT INTO GCBGAGRT(BUD_DTE                                 ,ACCT_CD                                     ,AGRENO                                     ,ROWNO                                     ,AGRE_STEP                                   ,BUD_SEQ
  ,FIS_YR                                     ,COST_UNT
                                     ,BUD_CD                                      ,BUD_SEQNO
                                     ,FIS_MONTH
                                     ,REGDTE
                            ,REG_USR                                     ,UPDT_DTE                                    ,UPDTPS                                     ,BUY_REQ_NO                                     ,LINE_NO  ,SLPNO                                       ,ESTI_MONY                                  ,USED_MONY                                     ,CANCEL_DTE                                  ,CANCEL_STEP                                 ,TITLE
                   ,VENDOR
                                     ,BUD_REQ_NO                                  ,ACCT_MONY                                   ,BUY_CLS                                    ,OG_MONY
                                     ,HOSPI                                    ,BUD_USE_NO                                  ,WORK_VALUE )

                         SELECT      A.FIS_DTE,                                   A.ACCT_CD,                                  @AGRENO,               @ROWNO2,
                                      '3',                                         3,                                          SUBSTRING(A.FIS_DTE,1,4),                         A.COST_UNT,
                                      C.BUD_CD,                                    1,
                                      (CASE DATEPART(QUARTER, CONVERT(DATE, SUBSTRING(A.FIS_DTE,1,6) + '01') ) WHEN 1 THEN '01' WHEN 2 THEN '04' WHEN 3 THEN '07' WHEN 4 THEN '10' ELSE '' END),
                        A.REGDTE,
                                      A.REG_USR,                                    CONVERT(VARCHAR(8),GETDATE(),112),           'REPARE',                                       '',
0,                                          '',                                          @MONEY ,                                        @MONEY ,                                      '',                                          '',                    A.TITLE,                                          A.VENDOR,                                      A.FIS_DTE||A.SLP_CD||A.SEQNO,                   0,                                         '',
  0,
                                      A.HOSPI,                                       A.FIS_DTE||A.SLP_CD||A.BIL_NO,       '|GCBGAGRT_REGEN_PROC-'||CONVERT(VARCHAR(20),GETDATE(),111)||' '||CONVERT(VARCHAR(20),GETDATE(),108)||'|'
       FROM GCPSLPFT A, GCCACCTT C
                           WHERE A.ACCT_CD = C.ACCT_CD
                           AND A.REGDTE = @REGDTE
                           AND A.SLP_CD = @SLP_CD
                           AND A.SEQNO = @SEQNO
               AND ROWNO = @ROWNO


                UPDATE GCPSLPFT
                    SET BUD_AGRE_NO = @FIS_DTE || RIGHT('0000' + CONVERT(VARCHAR(4), @AGRENO) , 4)
                      WHERE REGDTE = @REGDTE
                       AND SLP_CD = @SLP_CD
                       AND SEQNO = @SEQNO
                       AND ROWNO = @ROWNO

           END


           FETCH CUR_GCPSLPFT INTO  @REGDTE, @SLP_CD, @SEQNO, @ROWNO, @FIS_DTE, @MONEY

         SELECT @iD_STATUS  =  @@sqlstatus

   END


      CLOSE CUR_GCPSLPFT
      DEALLOCATE CURSOR CUR_GCPSLPFT


    SELECT #GCBGAGRT_REPARE.FIS_DTE, #GCBGAGRT_REPARE.ACCT_CD, #GCBGAGRT_REPARE.AGRENO, #GCBGAGRT_REPARE.ROWNO, #GCBGAGRT_REPARE.AGRE_STEP, #GCBGAGRT_REPARE.BUD_SEQ, #GCBGAGRT_REPARE.FIS_YR, #GCBGAGRT_REPARE.COST_UNT, #GCBGAGRT_REPARE.BUD_CD, #GCBGAGRT_REPARE.BUD_SEQNO, #GCBGAGRT_REPARE.FIS_MONTH, #GCBGAGRT_REPARE.REGDTE, #GCBGAGRT_REPARE.REG_USR, #GCBGAGRT_REPARE.UPDT_DTE, #GCBGAGRT_REPARE.UPDTPS, #GCBGAGRT_REPARE.BUY_REQ_NO,
 #GCBGAGRT_REPARE.LINE_NO, #GCBGAGRT_REPARE.SLPNO, #GCBGAGRT_REPARE.ESTI_MONY, #GCBGAGRT_REPARE.USED_MONY, #GCBGAGRT_REPARE.CANCEL_DTE, #GCBGAGRT_REPARE.CANCEL_STEP, #GCBGAGRT_REPARE.TITLE, #GCBGAGRT_REPARE.VENDOR, #GCBGAGRT_REPARE.BUD_REQ_NO, #GCBGAGRT_R
EPARE.ACCT_MONY, #GCBGAGRT_REPARE.BUY_CLS, #GCBGAGRT_REPARE.OG_MONY, #GCBGAGRT_REPARE.HOSPI, #GCBGAGRT_REPARE.BUD_USE_NO, #GCBGAGRT_REPARE.WORK_VALUE FROM #GCBGAGRT_REPARE


END

