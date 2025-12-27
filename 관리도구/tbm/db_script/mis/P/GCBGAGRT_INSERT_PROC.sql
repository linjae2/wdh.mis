/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : GCBGAGRT_INSERT_PROC                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Sep  8 2005  8:48PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : GCBGAGRT_INSERT_PROC                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'GCBGAGRT_INSERT_PROC')
begin
    DROP procedure GCBGAGRT_INSERT_PROC
end
go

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
WHERE A.SLP_CD > '2' --IN ('1','2')
AND A.FIS_DTE LIKE '2005%'
AND A.ACCT_CD = C.ACCT_CD
AND C.BUD_CD = '1'
AND A.SLP_ACT_CD > '6'
AND ISNULL(A.BUD_AGRE_NO,'') = ''
AND NOT EXISTS (
        SELECT '*' FROM (
    SELECT D.REGDTE, D.SLP_CD, D.SEQNO, D.ROWNO
                FROM GCBGAGRT B, (
                        -- 수입및 지출전표중 수익계정으로 처리된 전표
                        SELECT A.REGDTE, A.SLP_CD, A.SEQNO, A.ROWNO, A.FIS_DTE, A.HOSPI, A.VALID, A.OCC_DTE, A.REG_USR, A.UPDT_DTE, A.UPDTPS, A.DEPT_CD, A.COST_UNT, A.FUNDS_KND_CD, A.ACCT_CD, A.D_MONY, A.C_MONY, A.FUNDS_CD, A.BUD_AGRE_NO, A.DET_REQ_NO, A.RPLC_SLPNO, A.SLP_ACT_CD, A.TITLE, A.VENDOR, A.BNK_CD, A.ACCNO, A.MGTNO, A.BIL_CD, A.BIL_NO, A.CUR_CD,
 A.EXC_RAT, A.SDTE, A.EDTE, A.COMMENTS, A.SVG_TRS_CD, A.MGTITEM1, A.MGTITEM2, A.MGTITEM3, A.EXCG_DTE, A.CHECK_NO, A.BUD_SEQNO, A.RPLC_NO, A.SV_CK, A.SV_DTE
                        FROM GCSLIPFT A, GCCACCTT C
                        WHERE A.SLP_CD > '2' --IN ('1','2')
                        AND A.FIS_DTE LIKE '2005%'
                        AND A.ACCT_CD = C.ACCT_CD
                        AND C.BUD_CD = '1'
                        AND A.SLP_ACT_CD > '6'
                        AND ISNULL(A.BUD_AGRE_NO,'') = ''   ) D
                WHERE B.BUD_DTE LIKE '2005%'
                AND B.ACCT_CD = D.ACCT_CD
                AND B.COST_UNT = D.COST_UNT
                AND B.TITLE = D.TITLE
                AND B.ESTI_MONY = (D.C_MONY + D.D_MONY)
                AND SUBSTRING(B.BUD_DTE,1,6) = SUBSTRING(D.FIS_DTE,1,6)  ) R
        WHERE A.REGDTE = R.REGDTE
        AND A.SLP_CD = R.SLP_CD
        AND A.SEQNO = R.SEQNO
        AND A.ROWNO = R.ROWNO  )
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


    RETURN

