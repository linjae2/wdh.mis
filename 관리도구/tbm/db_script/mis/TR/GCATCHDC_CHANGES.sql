/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : GCATCHDC_CHANGES                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jan 10 2007  1:01PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : GCATCHDC_CHANGES                                            */
/*****************************************************************************/
IF OBJECT_ID ('dbo.GCATCHDC_CHANGES') IS NOT NULL
  DROP TRIGGER dbo.GCATCHDC_CHANGES
GO

CREATE TRIGGER GCATCHDC_CHANGES ON GCATCHDC FOR UPDATE AS
BEGIN

    /* 변수선언 */
    DECLARE
        @iERROR            INT,         /* SQL ErrorCode        */
        @OLD_SLP_ACT_CD    VARCHAR(1),
        @NEW_SLP_ACT_CD    VARCHAR(1),

        @DEFAULT_BOOK_NO   NUMERIC(4),

        @BOOK_NO           NUMERIC(4),
        @SEQNO             NUMERIC(3),
        @COST_UNT          VARCHAR(5),
        @QUARTER           VARCHAR(1),

        @HOSPI             VARCHAR(1),
        @REQ_NO            VARCHAR(20),
        @IN_YN             VARCHAR(1),
        @KIND              VARCHAR(1),
        @SEQ               INT,
        @SLIP_NO           VARCHAR(20),
        @MAIN_NO           VARCHAR(13),
        @MAIN_NM           VARCHAR(20),
        @CREDIT_NO         VARCHAR(20),
        @PUB_DTE           VARCHAR(8),
        @REMARK            VARCHAR(500),
        @AMOUNT            NUMERIC(16,2),
        @TAX               NUMERIC(15,2),
        @ACCT_CD     VARCHAR(9),
        @ACCT_NM     VARCHAR(100),
    @ELECTTAX_DIV VARCHAR(1)

    --// 회계처리단계를 저장하는 필드가 업데이트 되었으면...
    IF UPDATE(SLP_ACT_CD)
    BEGIN

        --// 변경전 정보와 변경정보를 커서로 선언한다.
        DECLARE CUR_DATA CURSOR FOR
         SELECT OLD.SLP_ACT_CD,
                NEW.SLP_ACT_CD,
                NEW.HOSPI,
                NEW.REQ_NO,
                NEW.IN_YN,
                NEW.KIND,
                NEW.SEQ,
                NEW.SLIP_NO,
                NEW.MAIN_NO,
                NEW.MAIN_NM,
                NEW.CREDIT_NO,
                NEW.PUB_DTE,
                NEW.REMARK,
                NEW.AMOUNT,
                NEW.TAX,
                NEW.ACCT_CD,
                NEW.ACCT_NM,
        NEW.ELECTTAX_DIV
           FROM inserted NEW, deleted OLD
          WHERE NEW.HOSPI = OLD.HOSPI
            AND NEW.REG_NO = OLD.REG_NO
            AND NEW.KIND = OLD.KIND
            AND NEW.SEQ = OLD.SEQ
            AND NEW.KIND IN ('0','1')
            AND OLD.SLP_ACT_CD < '7'  --// 미처리 단계자료이면서
            AND NEW.SLP_ACT_CD = '7'  --// 처리단계로 바뀌는 자료만.
/*
        HOSPI --// 사업장구분
        FIS_YR --// 회계년도
        QUARTER --// 0이면 계산서 1~4는 분기별 세금계산서
        SEQ --// 자료순번(의미없이 데이터에 계속해서 일련번호 부여)
        BOOK_NO --// 책번호 년도별 분기별로 9501부터 SEQNO 500 단위씩 끊어서 9502, 9503형식으로 1씩증가하며 부여.
        IN_YN, BUY_YN --// 매입(2), 매출(1) 부여.
        SEQNO --// 책번호별 일련번호.

        BOOK_NO 기본값 지정규칙
        세금계산서
            매출 := 9001;
            매입 := 9501;

        계산서
            매출 := 9951;
            매입 := 9901;

        수입결의서 1
        지출결의서 2
        대체결의서 3
        자동대체결의서 6
*/

        --// 증빙영수증 정보 커서를 오픈한다.
        OPEN CUR_DATA

        --// 증빙영수증 정보를 읽어온다.
        FETCH CUR_DATA INTO
              @OLD_SLP_ACT_CD,
              @NEW_SLP_ACT_CD,
              @HOSPI,
              @REQ_NO,
              @IN_YN,
              @KIND,
              @SEQ,
              @SLIP_NO,
              @MAIN_NO,
              @MAIN_NM,
              @CREDIT_NO,
              @PUB_DTE,
              @REMARK,
              @AMOUNT,
              @TAX,
              @ACCT_CD,
              @ACCT_NM,
        @ELECTTAX_DIV

        WHILE (@@sqlstatus = 0)
        BEGIN

            --// 회계처리단계 이전상태에서 회계처리단계로 바뀔때.
            IF ((@OLD_SLP_ACT_CD <= '6') AND (@NEW_SLP_ACT_CD >= '7'))
            BEGIN
                --// 1 : 매출  2: 매입
                IF (@IN_YN = '1') AND (@KIND = '0')
                BEGIN
                   --// 세금계산서이면 매출세금계산서
                   SET @DEFAULT_BOOK_NO = 9001
                END
                ELSE IF (@IN_YN = '2') AND (@KIND = '0')
                BEGIN
                   --// 세금계산서이면 매입세금계산서
                   SET @DEFAULT_BOOK_NO = 9501
                END
                ELSE IF (@IN_YN = '1') AND (@KIND = '1')
                BEGIN
                   --// 계산서이면 매출계산서
                   SET @DEFAULT_BOOK_NO = 9951
                END
                ELSE IF (@IN_YN = '2') AND (@KIND = '1')
                BEGIN
                   --// 계산서이면 매입계산서
                   SET @DEFAULT_BOOK_NO = 9901
                END
                
                PRINT "== %1!", @PUB_DTE
                
                --// SET @QUARTER = (CASE WHEN @KIND = '0' THEN CONVERT(VARCHAR(1),DATEPART(QUARTER,CONVERT(DATE,SUBSTRING(@REQ_NO,1,8)))) ELSE '0' END)
                SET @QUARTER = (CASE WHEN @KIND = '0' THEN CONVERT(VARCHAR(1),DATEPART(QUARTER,CONVERT(DATE,@PUB_DTE))) ELSE '0' END)
        
                IF SUBSTRING(CONVERT(VARCHAR, @DEFAULT_BOOK_NO), 1, 2) = '99'
                BEGIN
                    --// 계산서(9951, 9901)는 기본 책번호가 3자리까지 구분을 해야하므로...
                    SELECT @BOOK_NO = BOOK_NO,
                           @SEQNO = ISNULL(MAX(SEQNO), 0) + 1
                      FROM GCTAXBLT
                     WHERE HOSPI   = @HOSPI
                       AND FIS_YR  = SUBSTRING(@PUB_DTE,1,4)
                       AND QUARTER = @QUARTER
                       AND BOOK_NO = (SELECT MAX(BOOK_NO)
                                        FROM GCTAXBLT
                                       WHERE HOSPI = @HOSPI
                                         AND FIS_YR  = SUBSTRING(@PUB_DTE,1,4)
                                         AND QUARTER = @QUARTER
                                         AND SUBSTRING(CONVERT(VARCHAR, BOOK_NO), 1, 3) = SUBSTRING(CONVERT(VARCHAR, @DEFAULT_BOOK_NO), 1, 3))
                     GROUP BY BOOK_NO
                END
                ELSE
                BEGIN
                    --// 책번호중 가장큰번호와 해당번호중 가장큰 일련번호를 구한다.
                    SELECT @BOOK_NO = BOOK_NO,
                           @SEQNO = ISNULL(MAX(SEQNO), 0) + 1
                      FROM GCTAXBLT
                     WHERE HOSPI   = @HOSPI
                       AND FIS_YR  = SUBSTRING(@PUB_DTE,1,4)
                       AND QUARTER = @QUARTER
                       AND BOOK_NO = (SELECT MAX(BOOK_NO)
                                        FROM GCTAXBLT
                                       WHERE HOSPI = @HOSPI
                                         AND FIS_YR  = SUBSTRING(@PUB_DTE,1,4)
                                         AND QUARTER = @QUARTER
                                         AND SUBSTRING(CONVERT(VARCHAR, BOOK_NO), 1, 2) = SUBSTRING(CONVERT(VARCHAR, @DEFAULT_BOOK_NO), 1, 2))
                     GROUP BY BOOK_NO
                END

                --// 원가부서 정보를 조회한다.
                SELECT @COST_UNT = MAX(COST_UNT)
                  FROM GCSLIPFT
                 WHERE FIS_DTE = SUBSTRING(@SLIP_NO,1,8)
                   AND SLP_CD = SUBSTRING(@SLIP_NO,10,1)
                   AND BIL_NO = SUBSTRING(@SLIP_NO,12,3)


                IF @BOOK_NO IS NULL
                BEGIN
                    SET @BOOK_NO = @DEFAULT_BOOK_NO
                    SET @SEQNO = 1
                END
                ELSE
                BEGIN
                    --// 일련번호가 500번 이상인경우
                    --// 책번호를 증가시키고 일련번호는 1부터 다시 시작한다.
                    IF (@SEQNO > 500)
                    BEGIN
                        SET @BOOK_NO = @BOOK_NO + 1
                        SET @SEQNO = 1
                    END
                END

                INSERT INTO GCTAXBLT (
                       HOSPI,
                       FIS_YR,
                       QUARTER,
                       SEQ,
                       BOOK_NO,
                       ISSUE_DTE,
                       REGDTE,
                       REG_USR,
                       VALID,
                       BOOK_NO2,
                       SEQNO,
                       MTR_CLS_CD,
                       TAXBIL_CD,
                       BUY_YN,
                       VENDOR_CD,
                       SUP_MONY,
                       TAX,
                       SLPNO,
                       --//ROWNO,
                       MONY,
                       TEXT,
                       COST_UNT,
                       --//PUTIN_NO,
                       --//BIL_GUBUN,
                       --//MAGAM_YN,
                       PSLPFT_NO,
                       SLIPFT_NO,
                       ACCT_CD,
                       ACCT_NM,
             ELECTTAX_DIV )
                SELECT
                       @HOSPI AS HOSPI,
                       SUBSTRING(@PUB_DTE,1,4) AS FIS_YR,
                       @QUARTER AS QUARTER,
                       ISNULL(MAX(M.SEQ),0) + 1 AS SEQ,
                       @BOOK_NO AS BOOK_NO,
                       ISNULL(@PUB_DTE, CONVERT(VARCHAR(8),GETDATE(),112)) AS ISSUE_DTE,
                       SUBSTRING(ISNULL(@REQ_NO, CONVERT(VARCHAR(8),GETDATE(),112)) ,1,8) AS REG_DTE,
                       -- // CONVERT(VARCHAR(8),GETDATE(),112) AS REG_DTE,
                       'TGR' AS REG_USR,
                       'Y' AS VALID,
                       @BOOK_NO AS BOOK_NO2,
                       @SEQNO,
                       (CASE WHEN @KIND = '0' AND @IN_YN = '2' THEN '4' ELSE '1' END) AS MTR_CLS_CD, --// 자료구분코드(불공제)
                       (CASE WHEN @KIND = '0' AND @IN_YN = '2' THEN '4' ELSE '1' END) AS TAXBIL_CD, --// 세금계산서코드
                       @IN_YN AS BUY_YN, --// 매출(1) 매입(2)
                       @MAIN_NO AS VENDOR_CD,
                       @AMOUNT AS SUP_MONY,
                       @TAX AS TAX,
                       @SLIP_NO AS SLPNO,
                        --// 0 AS ROWNO,
                       @AMOUNT + @TAX AS MONY,
                       CONVERT(VARCHAR(70),@REMARK) AS TEXT,
                       @COST_UNT AS COST_UNT,
                       --//'' AS PUTIN_NO,
                       --//'' AS BIL_GUBUN,
                       --//'' AS MAGAM_YN,
                       @REQ_NO AS SLIPFT_NO,
                       @SLIP_NO AS PSLPFT_NO,
                       @ACCT_CD AS ACCT_CD,
                       @ACCT_NM AS ACCT_NM,
             @ELECTTAX_DIV AS ELECTTAX_DIV
                  FROM GCTAXBLT M
                 WHERE M.HOSPI = @HOSPI
                   AND M.FIS_YR = SUBSTRING(@PUB_DTE,1,4)
                   AND M.QUARTER = @QUARTER
                   AND M.BOOK_NO = @BOOK_NO
                   AND M.BUY_YN = @IN_YN

                IF (@@ERROR <> 0)
                BEGIN
                    SELECT @iERROR = 50000 + @@ERROR
                    ROLLBACK TRIGGER WITH RAISERROR @iERROR "GCATCHDC_CHANGES : GCTAXBLT Insert Error"
                END

            END --// IF ((@OLD_SLP_ACT_CD <= '6') AND (@NEW_SLP_ACT_CD >= '7'))

            --// 다음 증빙영수증 정보를 읽는다.
            FETCH CUR_DATA INTO
                  @OLD_SLP_ACT_CD,
                  @NEW_SLP_ACT_CD,
                  @HOSPI,
                  @REQ_NO,
                  @IN_YN,
                  @KIND,
                  @SEQ,
                  @SLIP_NO,
                  @MAIN_NO,
                  @MAIN_NM,
                  @CREDIT_NO,
                  @PUB_DTE,
                  @REMARK,
                  @AMOUNT,
                  @TAX,
                  @ACCT_CD,
                  @ACCT_NM,
          @ELECTTAX_DIV


        END --// WHILE

        /* Cursor Close */
        close CUR_DATA

        /* Cusor Deallocate */
        deallocate cursor CUR_DATA

    END --// IF UPDATE

    RETURN
END


GO

