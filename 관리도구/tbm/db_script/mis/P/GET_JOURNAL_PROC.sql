/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : GET_JOURNAL_PROC                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Nov  3 2005  5:02PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : GET_JOURNAL_PROC                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'GET_JOURNAL_PROC')
begin
    DROP procedure GET_JOURNAL_PROC
end
go

CREATE PROCEDURE GET_JOURNAL_PROC ( @F_FIS_DTE VARCHAR(8), @T_FIS_DTE VARCHAR(8), @I_HOSPI VARCHAR(1))
AS

   DECLARE @iD_CNT        INT          ,  /* 차변계정 건수        */
           @iC_CNT        INT          ,  /* 대변계정 건수        */
          @iLOOP         INT          ,  /* 내부 LOOP변수        */
           @iERROR        INT          ,   /* SQL ErrorCode        */
           @sSQLSTATUS    VARCHAR(100) ,
           @iSLP_STATUS   INT          ,
           @iD_STATUS     INT        ,
           @iC_STATUS     INT



   /*커서 패치용 변수 선언*/
   DECLARE @sFIS_DTE      VARCHAR(08)  ,  /* 회계일자    */
           @sSLP_CD       VARCHAR(02)  ,  /* 전표구분    */
           @sBIL_NO       VARCHAR(20)  ,  /* 전표번호  */
           @sSLPNO        VARCHAR(30)  ,  /* 전표번호    */
           @sTOT_SUM      NUMERIC(16,2),  /* 전표총금액  */
           @sTITLE        VARCHAR(100) ,  /* 전표타이틀  */
           @sVENDOR_NM    VARCHAR(100) ,  /* 거래처명    */
      @sD_ACCT_CD    VARCHAR(09)  ,  /* 차변계정    */
           @sD_MONY       NUMERIC(16,2),  /* 차변금액    */
           @sC_ACCT_CD    VARCHAR(09)  ,  /* 대변계정    */
           @sC_MONY       NUMERIC(16,2)   /* 대변금액    */



   /*  차변과 대변 계정분개 내역저장위해 임시 테이블 생성  */
   CREATE TABLE #TMP_JOURNAL ( FIS_DTE VARCHAR(8), SLPNO VARCHAR(40), SEQ NUMERIC(3),
                               TOT_SUM NUMERIC(16,2), TITLE  VARCHAR(100) , VENDOR_NM    VARCHAR(100) ,
                     D_ACCT_CD VARCHAR(9), D_MONY  NUMERIC(16,2), C_ACCT_CD VARCHAR(9), C_MONY  NUMERIC(16,2) )

/*
   print  @T_FIS_DTE
   print  @F_FIS_DTE
   print  @I_HOSPI
*/

  /*전표 FIS_DTE+SLP_CD+BIL_NO에 대한 전표 정보 temp테이블 생성*/
   SELECT FIS_DTE,
          SLP_CD,
          BIL_NO,
          COUNT(DISTINCT VENDOR) VEN_CNT,
          COUNT(DISTINCT TITLE)  CNT,
          SUM(D_MONY)  TOT_SUM,
          MIN(ROWNO) ROWNO
    INTO #GRP_GCSLIPFT
    FROM GCSLIPFT
   WHERE FIS_DTE between @F_FIS_DTE and @T_FIS_DTE
     AND HOSPI LIKE isnull(rtrim( @I_HOSPI) , '%') + '%'
   GROUP BY FIS_DTE, SLP_CD, BIL_NO


  /*전표 temp 테이블 생성*/
   SELECT AA.FIS_DTE                           FIS_DTE,
          AA.SLP_CD                   SLP_CD ,
          AA.BIL_NO                            BIL_NO ,
          CC.TOT_SUM                           TOT_SUM,
         (case when isnull(AA.TITLE,'') = '' then ''
               else (case  when CC.CNT = 1 then AA.TITLE
                           else AA.TITLE + ' 외' + CONVERT(VARCHAR(5),CC.CNT-1) + ' 건'
                      end)
          end )                                TITLE,
         ( case when CC.VEN_CNT = 1 then (case AA.BIL_CD when '1' then E.VENDOR_NM
                                                        when '2' then F.DEPT_NM
                                                        when '4' then G.CODNAME
                                                        else AA.VENDOR
                      end)
               else  (case AA.BIL_CD when '1' then E.VENDOR_NM
                                     when '2' then F.DEPT_NM
                                     when '4' then G.CODNAME
                                     else  AA.VENDOR
                       end ) + ' 외' + CONVERT(VARCHAR(5),CC.VEN_CNT-1) + ' 건'
          end )                                 VENDOR_NM
     INTO #TMP_GCSLIPFT
     FROM GCSLIPFT  AA,
          #GRP_GCSLIPFT  CC,
          ( SELECT BIZSNO, VENDOR_NM
              FROM GEVNDIFT
             WHERE ISNULL(VALID, 'Y') <> 'N'
          )  E,
            CCDEPART  F ,
         ( SELECT CCD, CODNAME  FROM CCCODEST  WHERE CODEGUBN = '107' ) G
    WHERE AA.FIS_DTE =  CC.FIS_DTE
      AND AA.SLP_CD  =  CC.SLP_CD
      AND AA.BIL_NO  =  CC.BIL_NO
      AND AA.ROWNO   =  CC.ROWNO
      AND AA.FIS_DTE  between @F_FIS_DTE and @T_FIS_DTE
      AND AA.HOSPI LIKE isnull(rtrim( @I_HOSPI) , '%') + '%'
      AND E.BIZSNO   =* AA.VENDOR
  AND F.DEPT_CD  =* AA.VENDOR
      AND G.CCD      =* AA.VENDOR


   /*일자의 전표정보 커서*/
   DECLARE GCSLIPFT_CURSOR  CURSOR for
     SELECT AA.FIS_DTE, AA.SLP_CD, AA.BIL_NO, AA.TOT_SUM, AA.TITLE, AA.VENDOR_NM
        FROM #TMP_GCSLIPFT  AA

   OPEN GCSLIPFT_CURSOR

   FETCH GCSLIPFT_CURSOR INTO
                             @sFIS_DTE      ,  /* 회계일자    */
                             @sSLP_CD       ,  /* 전표구분    */
                             @sBIL_NO       ,  /* 전표번호    */
                             @sTOT_SUM      ,  /* 전표총금액  */
                             @sTITLE        ,  /* 전표타이틀  */
                             @sVENDOR_NM       /* 거래처명    */



   SELECT @iSLP_STATUS  =  @@sqlstatus

   SELECT @sSQLSTATUS = '일자의 전표정보 커서 선언 sqlstatus=' || convert(varchar,@iSLP_STATUS)
/*   print @sSQLSTATUS */


   /* 입력된 건수만큼 처리한다 */
   WHILE @iSLP_STATUS = 0 BEGIN

      DECLARE D_ACCT_CURSOR  CURSOR FOR
                     SELECT  ACCT_CD            D_ACCT_CD,
                             isnull(D_MONY,0)   D_MONY
                       FROM  GCSLIPFT
                      WHERE FIS_DTE = @sFIS_DTE
                        AND SLP_CD  = @sSLP_CD
                        AND BIL_NO  = @sBIL_NO
                        AND HOSPI   LIKE isnull(rtrim( @I_HOSPI) , '%')
                        AND D_MONY > 0


      DECLARE C_ACCT_CURSOR  CURSOR FOR
                     SELECT  ACCT_CD            C_ACCT_CD,
             isnull(C_MONY,0)   C_MONY
                       FROM  GCSLIPFT
                      WHERE FIS_DTE = @sFIS_DTE
                        AND SLP_CD  = @sSLP_CD
                        AND BIL_NO  = @sBIL_NO
                        AND HOSPI   LIKE isnull(rtrim( @I_HOSPI) , '%')
                        AND C_MONY > 0




      /*변수 초기화*/
      SELECT @iD_CNT = 0,
             @iC_CNT = 0,
             @iLOOP  = 0

      OPEN D_ACCT_CURSOR

      FETCH D_ACCT_CURSOR INTO @sD_ACCT_CD ,
                               @sD_MONY


      SELECT @iD_STATUS  =  @@sqlstatus
      SELECT @sSQLSTATUS = '차변계정 커서 선언 sqlstatus=' || convert(varchar,@iD_STATUS)
/*      print @sSQLSTATUS   */

      /* 입력된 건수만큼 처리한다 */
      WHILE @iD_STATUS = 0 BEGIN

         SET @iD_CNT = @iD_CNT +1

         INSERT INTO #TMP_JOURNAL ( FIS_DTE  ,
                                    SLPNO    ,
                                    SEQ      ,
      TOT_SUM  ,
                                    TITLE    ,
                                    VENDOR_NM,
                                    D_ACCT_CD,
                                    D_MONY  ,
                                    C_ACCT_CD,
                                    C_MONY )
                          VALUES  ( @sFIS_DTE   ,
                                    @sSLP_CD || '-'|| @sBIL_NO ,
                                    @iD_CNT     ,
                                    @sTOT_SUM   ,
                                    @sTITLE     ,
                                    @sVENDOR_NM ,
                                    @sD_ACCT_CD ,
                                    @sD_MONY    ,
                                    ''         ,
                                    0            )

         FETCH D_ACCT_CURSOR INTO @sD_ACCT_CD ,
                                  @sD_MONY

         SELECT @iD_STATUS  =  @@sqlstatus

      END   /*end-while D_ACCT_CURSOR*/

 CLOSE D_ACCT_CURSOR    /* Cursor Close */
      DEALLOCATE CURSOR D_ACCT_CURSOR    /* Cusor Deallocate */


      OPEN C_ACCT_CURSOR

      FETCH C_ACCT_CURSOR INTO @sC_ACCT_CD ,
                               @sC_MONY

      SELECT @iC_STATUS=  @@sqlstatus
      SELECT @sSQLSTATUS = '대변계정 커서 선언 sqlstatus=' || convert(varchar,@iC_STATUS)
/*      print @sSQLSTATUS  */


      /* 입력된 건수만큼 처리한다 */
      WHILE @iC_STATUS = 0 BEGIN

         SET @iC_CNT = @iC_CNT +1

       IF @iD_CNT >= @iC_CNT BEGIN

            UPDATE #TMP_JOURNAL
               SET C_ACCT_CD = @sC_ACCT_CD ,
                   C_MONY    = @sC_MONY
             WHERE FIS_DTE   = @sFIS_DTE
               AND SLPNO     = @sSLP_CD || '-'|| @sBIL_NO
               AND SEQ       = @iC_CNT



         END
         ELSE
         BEGIN
            INSERT INTO #TMP_JOURNAL( FIS_DTE  ,
                                    SLPNO    ,
                                    SEQ      ,
                      TOT_SUM  ,
                                    TITLE    ,
                                    VENDOR_NM,
                                    D_ACCT_CD,
                                    D_MONY  ,
      C_ACCT_CD,
                                    C_MONY   )
                              SELECT  @sFIS_DTE   ,
                                      @sSLP_CD || '-'|| @sBIL_NO     ,
                                      isnull(max(SEQ),0) +1 ,
                                     @sTOT_SUM   ,
                                      @sTITLE     ,
                                      @sVENDOR_NM ,
                                      ''          ,
                                      0      ,
                                      @sC_ACCT_CD ,
                                      @sC_MONY
                                FROM  #TMP_JOURNAL
                               WHERE  FIS_DTE = @sFIS_DTE
                                 AND  SLPNO   = @sSLP_CD || '-'|| @sBIL_NO
         END

         FETCH C_ACCT_CURSOR INTO
                               @sC_ACCT_CD ,
                               @sC_MONY
         SELECT @iC_STATUS  =  @@sqlstatus


      END   /*end-while C_ACCT_CURSOR */

      CLOSE C_ACCT_CURSOR    /* Cursor Close */
      DEALLOCATE CURSOR C_ACCT_CURSOR    /* Cusor Deallocate */


      FETCH GCSLIPFT_CURSOR INTO  @sFIS_DTE      ,  /* 회계일자    */
                                   @sSLP_CD ,  /* 전표구분    */
                                   @sBIL_NO       ,  /* 전표번호    */
                                   @sTOT_SUM      ,  /* 전표총금액  */
                                   @sTITLE        ,  /* 전표타이틀  */
                   @sVENDOR_NM       /* 거래처명    */
      SELECT @iSLP_STATUS  =  @@sqlstatus



   END /*END-WHILE  GCSLIPFT_CURSOR*/

   CLOSE GCSLIPFT_CURSOR    /* Cursor Close */
   DEALLOCATE CURSOR GCSLIPFT_CURSOR    /* Cusor Deallocate */


 SELECT #TMP_JOURNAL.FIS_DTE, #TMP_JOURNAL.SLPNO, #TMP_JOURNAL.SEQ, #TMP_JOURNAL.TOT_SUM, #TMP_JOURNAL.TITLE, #TMP_JOURNAL.VENDOR_NM, #TMP_JOURNAL.D_ACCT_CD, #TMP_JOURNAL.D_MONY, #TMP_JOURNAL.C_ACCT_CD, #TMP_JOURNAL.C_MONY
   FROM  #TMP_JOURNAL
ORDER BY FIS_DTE, SLPNO,SEQ


