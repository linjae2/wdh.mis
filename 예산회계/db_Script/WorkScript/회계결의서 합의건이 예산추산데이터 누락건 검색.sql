/* 이미 존재하는 프로시져이면 삭제한다. */
IF EXISTS
  ( select 1
     from sysobjects
    where type = 'P'
      and name = 'GCBGAGRT_REGEN_PROC')
BEGIN
    DROP PROCEDURE GCBGAGRT_REGEN_PROC
END
GO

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
              WHERE GG.REGDTE LIKE '2006%'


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

                 INSERT INTO GCBGAGRT(BUD_DTE                                     ,ACCT_CD                                     ,AGRENO                                     ,ROWNO
                                     ,AGRE_STEP                                   ,BUD_SEQ                                     ,FIS_YR                                     ,COST_UNT
                                     ,BUD_CD                                      ,BUD_SEQNO
                                     ,FIS_MONTH
                                     ,REGDTE
                                     ,REG_USR                                     ,UPDT_DTE                                    ,UPDTPS                                     ,BUY_REQ_NO
                                     ,LINE_NO                                     ,SLPNO                                       ,ESTI_MONY                                  ,USED_MONY
                                     ,CANCEL_DTE                                  ,CANCEL_STEP                                 ,TITLE                                      ,VENDOR
                                     ,BUD_REQ_NO                                  ,ACCT_MONY                                   ,BUY_CLS                                    ,OG_MONY
                                     ,HOSPI                                       ,BUD_USE_NO                                  ,WORK_VALUE )

                          SELECT      A.FIS_DTE,                                     A.ACCT_CD,                                     @AGRENO,                                        @ROWNO,
                                      '3',                                         3,                                           SUBSTRING(A.FIS_DTE,1,4),                         A.COST_UNT,
                                      C.BUD_CD,                                    1,
                                      (CASE DATEPART(QUARTER, CONVERT(DATE, SUBSTRING(A.FIS_DTE,1,6) + '01') ) WHEN 1 THEN '01' WHEN 2 THEN '04' WHEN 3 THEN '07' WHEN 4 THEN '10' ELSE '' END),
                                      A.REGDTE,
                                      A.REG_USR,                                     CONVERT(VARCHAR(8),GETDATE(),112),           'REPARE',                                       A.BUY_REQ_NO,
                                      '',                                          '',                                          @MONEY ,                                        @MONEY ,
                                      '',                                          '',                                          A.TITLE,                                          A.VENDOR,
                                      A.FIS_DTE||A.SLPCD||A.SEQNO,                       @MONEY,                                      '',                                            @MONEY,
                                      A.HOSPI,                                       FIS_DTE||SLPCD||BILNO,                       '|GCBGAGRT_REGEN_PROC|'
                           FROM GCPSLPFT A, GCCACCTT C
                           WHERE A.ACCT_CD = C.ACCT_CD
                           AND A.REGDTE = @REGDTE
                           AND A.SLP_CD = @SLP_CD
                           AND A.SEQNO = @SEQNO


                UPDATE GCPSLPFT
                    SET BUD_AGRE_NO = @FIS_DTE || RIGHT('0000' + CONVERT(VARCHAR(4), @AGRENO) , 4)
                      WHERE REGDTE = @REGDTE
                       AND SLP_CD = @SLP_CD
                       AND SEQNO = @SEQNO



           FETCH CUR_GCPSLPFT INTO  @REGDTE, @SLP_CD, @SEQNO, @ROWNO, @FIS_DTE, @MONEY

         SELECT @iD_STATUS  =  @@sqlstatus

      END


      CLOSE CUR_GCPSLPFT
      DEALLOCATE CURSOR CUR_GCPSLPFT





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



END
go




GCBGAGRT_REGEN_PROC '2006'
