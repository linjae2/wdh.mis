/*****************************************************************************/
/*  PROCEDURE 명 :   수익예산 집행액 데이터를 전표자료에서 추출하여          */
/*                   예산 데이터로 일괄반영하는 프로시져                     */
/*  DB 명        :   mis                                                     */
/*  Procedure ID :   GCBGAGRT_INSERT_PROC                                    */
/*  내    용     :   수입전표입력시 수익예산계정일경우 처리                  */
/*  개발일자     :   2005.02                                                 */
/*  개 발 자     :   정지윤                                                  */
/*  수 정 자     :   정재홍                                                  */
/*****************************************************************************/

/*  수정이력  */
/*  
    1. 대변금액만을 넣어주는것이 아니라 해당 계정으로 차변에 금액이 발생될수도 있으므로
       대변금액 - 차변금액을 해서 넣어주도록 변경함.
*/

/* 이미 존재하는 프로시져이면 삭제한다. */
IF EXISTS 
  ( select 1 
     from sysobjects 
    where type = 'P'
      and name = 'GCBGAGRT_INSERT_PROC')
BEGIN
    DROP PROC GCBGAGRT_INSERT_PROC
END
GO

/* 수익예산 일괄처리 프로시져 */
CREATE PROCEDURE GCBGAGRT_INSERT_PROC
AS
  DECLARE
        @FIS_DTE        VARCHAR(8)     ,
        @REGDTE         VARCHAR(8)     ,
        @SLP_CD         VARCHAR(2)     ,
        @BIL_NO         VARCHAR(20)    ,
        @ROWNO          NUMERIC(3,0)   ,
        @HOSPI          VARCHAR(1)     ,
        @COST_UNT       VARCHAR(5)     ,
        @ACCT_CD        VARCHAR(9)     ,
        @C_MONY         NUMERIC(16, 2) ,
        @TITLE          VARCHAR(100)   ,
        @VENDOR         VARCHAR(20)    ,
        @sBUD_AGRE_NO   VARCHAR(12)    ,
        @retmsg         VARCHAR(300)

    SELECT @REGDTE      = ''
    SELECT @FIS_DTE     = ''
    SELECT @SLP_CD      = ''
    SELECT @BIL_NO      = ''
    SELECT @ROWNO       = 0
    SELECT @HOSPI       = ''
    SELECT @COST_UNT    = ''
    SELECT @ACCT_CD     = ''
    SELECT @C_MONY      = 0
    SELECT @TITLE       = ''
    SELECT @VENDOR      = ''
    SELECT @sBUD_AGRE_NO= ''
    SELECT @retmsg      = ''


    begin transaction


    declare sel_cur cursor for

        /* 2005년도 수입처리전표이면서 수익계정인 자료를 대상으로 Conversion 한다. */
        SELECT A.REGDTE,
               A.FIS_DTE,
               A.ACCT_CD,
               A.SLP_CD,
               A.BIL_NO,
               A.ROWNO,
               A.COST_UNT,
               -- 금액의 차대구분에 따라 
               CASE WHEN C.CD_YN = 'C' THEN 
                    ISNULL(A.C_MONY,0) - ISNULL(A.D_MONY,0) 
               ELSE  
                    ISNULL(A.D_MONY,0) - ISNULL(A.C_MONY,0) 
               END, 
               A.TITLE,
               A.VENDOR,
               A.HOSPI
          FROM GCSLIPFT A, GCCACCTT C
         WHERE A.SLP_CD IN ('1','2')
           AND A.ACCT_CD IN (SELECT D.ACCT_CD FROM GCCACCTT D WHERE D.BUD_CD = '1' AND D.IN_ACCT_YN = 'Y')
           AND A.ACCT_CD = C.ACCT_CD
           AND A.SLP_ACT_CD > '6'
           AND A.FIS_DTE LIKE '2005%'
         ORDER BY A.FIS_DTE, A.ACCT_CD

    open sel_cur

    fetch sel_cur into @REGDTE,
                       @FIS_DTE,
                       @ACCT_CD,
                       @SLP_CD,
                       @BIL_NO,
                       @ROWNO,
                       @COST_UNT,
                       @C_MONY,
                       @TITLE,
                       @VENDOR,
                       @HOSPI

    /* 입력된 건수만큼 처리한다 */
    WHILE @@sqlstatus = 0 BEGIN

        /* 전표에 예산번호 넣기 위함 : ex) 200502180001 */
        SELECT @sBUD_AGRE_NO = @FIS_DTE + REPLICATE('0', 4-LEN(CONVERT(VARCHAR, ISNULL(MAX(AGRENO),0)+1))) + CONVERT(VARCHAR, ISNULL(MAX(AGRENO),0)+1)
          FROM GCBGAGRT
         WHERE BUD_DTE = @FIS_DTE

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
               BUD_REQ_NO,
               HOSPI
        )
        SELECT @FIS_DTE,
               @ACCT_CD,
               ISNULL(MAX(AGRENO), 0) + 1,
               @ROWNO,
               '3',
               3,
               SUBSTRING(@FIS_DTE, 1, 4),
               @COST_UNT,
               '1',
               1,
               SUBSTRING(@FIS_DTE, 5, 2),
               CONVERT(VARCHAR(10), GETDATE(), 112),
               'US001',
               @C_MONY,
               @C_MONY,
               @TITLE,
               @VENDOR,
               @FIS_DTE + @SLP_CD + @BIL_NO,
               @HOSPI
          FROM GCBGAGRT
         WHERE BUD_DTE = @FIS_DTE


        /* 전표에 예산합의번호 넣기 */
        UPDATE GCSLIPFT
           SET BUD_AGRE_NO = @sBUD_AGRE_NO
         WHERE FIS_DTE     = @FIS_DTE
           AND REGDTE      = @REGDTE
           AND SLP_CD      = @SLP_CD
           AND BIL_NO      = @BIL_NO
           AND ROWNO       = @ROWNO


        IF @@ERROR <> 0 BEGIN
            rollback transaction
            SELECT @retmsg = 'GCBGAGRT_IN_PROC : old 계정코드에 대한 예산편성구분정보 조회시 오류발생...'
            RETURN @@ERROR
        END

        fetch sel_cur into @REGDTE,
                           @FIS_DTE,
                           @ACCT_CD,
                           @SLP_CD,
                           @BIL_NO,
                           @ROWNO,
                           @COST_UNT,
                           @C_MONY,
                           @TITLE,
                           @VENDOR,
                           @HOSPI
    END

    /* Cursor Close */
    close sel_cur

    /* Cusor Deallocate */
    deallocate cursor sel_cur

    commit transaction


    SELECT GCBGAGRT.BUD_DTE, GCBGAGRT.ACCT_CD, GCBGAGRT.AGRENO, GCBGAGRT.ROWNO, GCBGAGRT.AGRE_STEP, GCBGAGRT.BUD_SEQ, GCBGAGRT.FIS_YR, GCBGAGRT.COST_UNT, GCBGAGRT.BUD_CD, GCBGAGRT.BUD_SEQNO, GCBGAGRT.FIS_MONTH, GCBGAGRT.REGDTE, GCBGAGRT.REG_USR, GCBGAGRT.UPDT_DTE, GCBGAGRT.UPDTPS, GCBGAGRT.BUY_REQ_NO, GCBGAGRT.LINE_NO, GCBGAGRT.SLPNO, GCBGAGRT.ESTI_MONY, GCBGAGRT.USED_MONY, GCBGAGRT.CANCEL_DTE, GCBGAGRT.CANCEL_STEP, GCBGAGRT.TITLE, GCBGAGRT.VENDOR, GCBGAGRT.BUD_REQ_NO, GCBGAGRT.ACCT_MONY, GCBGAGRT.BUY_CLS, GCBGAGRT.OG_MONY, GCBGAGRT.HOSPI
      FROM GCBGAGRT
     WHERE REGDTE = CONVERT(VARCHAR(10), GETDATE(), 112)
     ORDER BY ACCT_CD


    RETURN