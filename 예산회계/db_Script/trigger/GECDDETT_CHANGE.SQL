/*****************************************************************************/
/*  TRIGGER 명   :   자본계정 예산 합의후 계약건에 대한 집행액 처리 트리거   */
/*  DB 명        :   mis                                                     */
/*  Procedure ID :   GECDDETT_CHANGE                                         */
/*  내    용     :   품의자료중 계약/납품지시 자료로 생성되는 자료에 대해    */
/*                   집행액을 넣어주는 트리거                                */
/*  개발일자     :   2005.04                                                 */
/*  개 발 자     :   정재홍                                                  */
/*****************************************************************************/

/* 이미 존재하는 트리거이면 삭제한다. */
IF EXISTS
  ( select 1
     from sysobjects
    where type = 'TR'
      and name = 'GECDDETT_CHANGE')
BEGIN
    DROP TRIGGER GECDDETT_CHANGE
END
GO

Create Trigger GECDDETT_CHANGE
    On GECDDETT
    For insert, update, delete
As


   declare @EXISTS_CNT         int
         , @iERROR             int
         , @JOB_TYPE           varchar(10)
         , @SELF_BUD_YN        varchar(1)
         , @ROWNO              numeric(4, 0)

         -- 커서패치용 변수
         , @CONT_SEND_CD       varchar(1)
         , @SEQ                numeric(5, 0)
         , @BUD_AGRE_NO        varchar(16)
         , @BUD_DTE            varchar(8)
         , @ACCT_CD            varchar(9)
         , @AGRENO             numeric(5, 0)
         , @COST_UNT           varchar(5)
         , @TITLE              varchar(100)
         , @USED_MONY          numeric(16, 2)
         , @BUD_USE_NO         varchar(30)
         , @OLD_BUD_USE_NO     varchar(30)

         -- 동일합의 번호에대한 정보 조회.
         , @BUY_REQ_NO         varchar(15)
         , @BUD_REQ_NO         varchar(16)
         , @VENDOR             varchar(20)
         , @BUY_CLS            varchar(1)
         , @BUD_SEQNO          numeric(5, 0)


   Declare @sMsg   varchar(300)
    -------------------------------------------------------------------------------------------------------
    -- 델파이에서 트리거 에러 메세지처리오류때문에 빈쿼리 하나를 select한다..                             --
    -------------------------------------------------------------------------------------------------------
    SELECT @sMsg = ACCT_CD
      FROM GCCACCTT
     WHERE ACCT_CD = '00000'


    select @JOB_TYPE = 'UPDATE'

    /*inserted가 없으면 DELETE모드 */
    SELECT @JOB_TYPE = (case when COUNT(1) = 0 then 'DELETE' else 'UPDATE' end)
      FROM inserted

    /*deleted가 없으면 INSERT모드  */
    if @JOB_TYPE <> 'DELETE'
    begin
       SELECT @JOB_TYPE = (case when COUNT(1) = 0 then 'INSERT' else 'UPDATE' end)
         FROM deleted
    end



    if @JOB_TYPE = 'INSERT'
    begin
       declare curGECDDETT  cursor for
                SELECT A.CONT_SEND_CD                                   AS CONT_SEND_CD,
                       A.SEQ                                            AS SEQ,
                       A.BUD_AGRE_NO                                    AS BUD_AGRE_NO,
                       CONVERT(VARCHAR, GETDATE(), 112)                 AS BUD_DTE,
                       A.ACCT_CD                                        AS ACCT_CD,
                       CONVERT(NUMERIC(5),SUBSTRING(A.BUD_AGRE_NO,9,4)) AS AGRENO,
                       --A.DEPT_CD                                        AS COST_UNT,
                       B.MGT_DEPT                                       AS COST_UNT,
                       B.MTR_NM_KOR                                     AS TITLE,
                       A.MONY                                           AS USED_MONY,
                       A.CONT_SEND_CD + A.DEPT_CD + A.YR +
                       RIGHT('0000' + CONVERT(VARCHAR(5),A.SEQ),5) +
                       RIGHT('0000' + CONVERT(VARCHAR(4),A.LINE_NO),4)  AS BUD_USE_NO,
                       ''                                               AS OLD_BUD_USE_NO
                  FROM inserted A, GEMTCDIT B, GCCACCTT C
                 WHERE A.ASSET_CLS = B.ASSET_CLS
                   AND A.MTR_CD = B.MTR_CD
                   AND A.MTR_SUBCD = B.MTR_SUBCD
                   AND A.ACCT_CD = C.ACCT_CD
                   AND C.BUD_CD = '4'


    end
    else if @JOB_TYPE = 'DELETE'
    begin
       declare curGECDDETT  cursor for
                SELECT A.CONT_SEND_CD                                   AS CONT_SEND_CD,
                       A.SEQ                                            AS SEQ,
                       A.BUD_AGRE_NO                                    AS BUD_AGRE_NO,
                       CONVERT(VARCHAR, GETDATE(), 112)                 AS BUD_DTE,
                       A.ACCT_CD                                        AS ACCT_CD,
                       CONVERT(NUMERIC(5),SUBSTRING(A.BUD_AGRE_NO,9,4)) AS AGRENO,
                       --A.DEPT_CD                                        AS COST_UNT,
                       B.MGT_DEPT                                       AS COST_UNT,
                       B.MTR_NM_KOR                                     AS TITLE,
                       A.MONY                                           AS USED_MONY,
                       ''                                               AS BUD_USE_NO,
                       A.CONT_SEND_CD + A.DEPT_CD + A.YR +
                       RIGHT('0000' + CONVERT(VARCHAR(5),A.SEQ),5) +
                       RIGHT('0000' + CONVERT(VARCHAR(4),A.LINE_NO),4)  AS OLD_BUD_USE_NO
                  FROM deleted A, GEMTCDIT B, GCCACCTT C
                 WHERE A.ASSET_CLS = B.ASSET_CLS
                   AND A.MTR_CD = B.MTR_CD
                   AND A.MTR_SUBCD = B.MTR_SUBCD
                   AND A.ACCT_CD = C.ACCT_CD
                   AND C.BUD_CD = '4'

    end
    else
    begin
       declare curGECDDETT  cursor for
                SELECT A.CONT_SEND_CD                                   AS CONT_SEND_CD,
                       A.SEQ                                            AS SEQ,
                       A.BUD_AGRE_NO                                    AS BUD_AGRE_NO,
                       CONVERT(VARCHAR, GETDATE(), 112)                 AS BUD_DTE,
                       A.ACCT_CD                                        AS ACCT_CD,
                       CONVERT(NUMERIC(5),SUBSTRING(A.BUD_AGRE_NO,9,4)) AS AGRENO,
                       --A.DEPT_CD                                        AS COST_UNT,
                       B.MGT_DEPT                                       AS COST_UNT,
                       B.MTR_NM_KOR                                     AS TITLE,
                       A.MONY                                           AS USED_MONY,
                       A.CONT_SEND_CD + A.DEPT_CD + A.YR +
                       RIGHT('0000' + CONVERT(VARCHAR(5),A.SEQ),5) +
                       RIGHT('0000' + CONVERT(VARCHAR(4),A.LINE_NO),4)  AS BUD_USE_NO,
                       D.CONT_SEND_CD + D.DEPT_CD + D.YR +
                       RIGHT('0000' + CONVERT(VARCHAR(5),D.SEQ),5) +
                       RIGHT('0000' + CONVERT(VARCHAR(4),D.LINE_NO),4)  AS OLD_BUD_USE_NO
                  FROM inserted A, deleted D, GEMTCDIT B, GCCACCTT C
                 WHERE A.ASSET_CLS = B.ASSET_CLS
                   AND A.MTR_CD = B.MTR_CD
                   AND A.MTR_SUBCD = B.MTR_SUBCD
                   AND A.ACCT_CD = C.ACCT_CD
                   AND C.BUD_CD = '4'
                   AND A.CONT_SEND_CD = 'N'
                   AND A.DEPT_CD = D.DEPT_CD
                   AND A.YR = D.YR
                   AND A.SEQ = D.SEQ
                   AND A.LINE_NO = D.LINE_NO

   end


   open curGECDDETT


   fetch curGECDDETT into
          @CONT_SEND_CD
        , @SEQ
        , @BUD_AGRE_NO
        , @BUD_DTE
        , @ACCT_CD
        , @AGRENO
        , @COST_UNT
        , @TITLE
        , @USED_MONY
        , @BUD_USE_NO
        , @OLD_BUD_USE_NO




   /* 입력된 건수만큼 처리한다 */
   while @@sqlstatus = 0
   begin

      -- 기존자료를 삭제한다.
      if (@JOB_TYPE = 'DELETE') OR (@JOB_TYPE = 'UPDATE')
      begin
         DELETE GCBGAGRT
          WHERE BUD_USE_NO = @OLD_BUD_USE_NO


         if @@ERROR <> 0
         begin
             SELECT @iERROR = 20000 + @@ERROR
             ROLLBACK TRIGGER WITH RAISERROR @iERROR, '기존 예산 집행내역 삭제중 오류'
         end
      end


      SELECT @ROWNO = 0

      -- 금액이 0이 아닐경우만 처리
      if (@JOB_TYPE != 'DELETE') AND (@USED_MONY != 0)
      begin
            SELECT @BUY_REQ_NO = ISNULL(MAX(F.BUY_REQ_NO),''),
                   @BUD_REQ_NO = ISNULL(MAX(F.BUD_REQ_NO),''),
                   @BUY_CLS    = ISNULL(MAX(F.BUY_CLS),''),
                   @BUD_SEQNO  = ISNULL(MAX(F.BUD_SEQNO),1),
                   @VENDOR     = ISNULL(MAX(F.VENDOR),'')
              FROM GCBGAGRT F
             WHERE F.BUD_DTE   = SUBSTRING(@BUD_AGRE_NO,1,8)
               AND F.ACCT_CD   = @ACCT_CD
               AND F.AGRENO    = @AGRENO
               AND F.TITLE     = @TITLE
               AND F.AGRE_STEP = '3'
               AND F.BUD_SEQ   = 1

            INSERT INTO GCBGAGRT (BUD_DTE,ACCT_CD,AGRENO,ROWNO,AGRE_STEP,BUD_SEQ, FIS_YR, HOSPI, COST_UNT,
                                  BUD_CD, BUD_SEQNO, FIS_MONTH,BUY_REQ_NO, REGDTE, REG_USR, BUD_REQ_NO,
                                  TITLE, VENDOR, BUY_CLS, ESTI_MONY, USED_MONY, BUD_USE_NO, WORK_VALUE)
            SELECT @BUD_DTE                         AS BUD_DTE,
                   @ACCT_CD                         AS ACCT_CD,
                   @AGRENO                          AS AGRENO,
                   ISNULL(MAX(F.ROWNO),0) + 1         AS ROWNO,
                   '3'                              AS AGRE_STEP,
                   1                                AS BUD_SEQ,
                   SUBSTRING(@BUD_AGRE_NO,1,4)      AS FIS_YR,
                   '1'                              AS HOSPI,
                   @COST_UNT                        AS COST_UNT,
                   '4'                              AS BUD_CD,
                   @BUD_SEQNO                       AS BUD_SEQNO,
                   -- 회계월의 용도가 뭔가
                   -- 합의일자에 해당하는 월을 넣어줘야하는가 계약월을 넣어줘야하는가
                   SUBSTRING(@BUD_AGRE_NO,5,2)      AS FIS_MONTH,
                   @BUY_REQ_NO                      AS BUY_REQ_NO,
                   CONVERT(VARCHAR, GETDATE(), 112) AS REG_DTE,
                   'DBADM'                          AS REG_USR,
                   @BUD_REQ_NO                      AS BUD_REQ_NO,
                   @TITLE                           AS TITLE,
                   @VENDOR                          AS VENDOR,
                   @BUY_CLS                         AS BUY_CLS,
                   0                                AS ESTI_MONY,
                   @USED_MONY                       AS USED_MONY,
                   @BUD_USE_NO                      AS BUD_USE_NO,
                   'GECDDETT_CHANGE-' || @JOB_TYPE
              FROM GCBGAGRT F
             WHERE F.BUD_DTE   = @BUD_DTE
               AND F.ACCT_CD   = @ACCT_CD
               AND F.AGRENO    = @AGRENO
               AND F.AGRE_STEP = '3'


        if @@ERROR <> 0
        begin
            SELECT @iERROR = 20000 + @@ERROR
            ROLLBACK TRIGGER WITH RAISERROR @iERROR, '자본계정 계약건 예산 집행액 자료 생성중 오류.'
        end

      end  /*end-if @JOB_TYPE != 'DELETE' */

      fetch curGECDDETT into
              @CONT_SEND_CD
            , @SEQ
            , @BUD_AGRE_NO
            , @BUD_DTE
            , @ACCT_CD
            , @AGRENO
            , @COST_UNT
            , @TITLE
            , @USED_MONY
            , @BUD_USE_NO
            , @OLD_BUD_USE_NO


   end

      /* Cursor Close */
   close curGECDDETT

   /* Cusor Deallocate */
   deallocate cursor curGECDDETT

   RETURN

GO
