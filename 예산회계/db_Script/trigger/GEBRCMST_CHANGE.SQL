/*****************************************************************************/
/*  TRIGGER 명   :   GEBRCMST_CHANGE 트리거                                  */
/*  DB 명        :   mis                                                     */
/*  Procedure ID :   GEBRCMST_CHANGE                                         */
/*  내    용     :   구매요구 자동예산합의및 취소건에대한 처리...            */
/*  개발일자     :   2004.06, 2006.01                                        */
/*  개 발 자     :                                                           */
/*****************************************************************************/

/* 이미 존재하는 트리거이면 삭제한다. */
IF EXISTS
  ( select 1
     from sysobjects
    where type = 'TR'
      and name = 'GEBRCMST_CHANGE')
BEGIN
    DROP TRIGGER GEBRCMST_CHANGE
END
GO

Create Trigger GEBRCMST_CHANGE
    On GEBRCMST
    For insert, update, delete
As


   declare @EXISTS_CNT         int
         , @iERROR             int
         , @JOB_TYPE           varchar(10)
         , @BUY_CLS            varchar(1)
         , @DEPT_CD            varchar(5)
         , @YR                 varchar(4)
         , @SEQ                varchar(5)
         , @HOSPI              varchar(1)
         , @BUD_SEQNO          varchar(5)
         , @ID                 varchar(5)
         , @NEW_BUD_AGRE_NO    varchar(15)
         , @OLD_BUD_AGRE_NO    varchar(15)
         , @SELF_BUD_YN        varchar(1)
         , @V_AGRENO           NUMERIC(3)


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

       declare curGEBRCMST  cursor for
               select BUY_CLS
                     ,DEPT_CD
                     ,YR
                     ,convert(varchar,SEQ)
                     ,HOSPI
                     ,convert(varchar,BUD_SEQNO)
                     ,ID
                     ,rtrim(BUD_AGRE_NO)    NEW_BUD_AGRE_NO
                     ,''                    OLD_BUD_AGRE_NO
                from inserted
    end
    else if @JOB_TYPE = 'DELETE'
    begin
       declare curGEBRCMST  cursor for
        select BUY_CLS
                     ,DEPT_CD
                     ,YR
                     ,convert(varchar,SEQ)
                     ,HOSPI
                     ,convert(varchar,BUD_SEQNO)
                     ,ID
                     ,''                    NEW_BUD_AGRE_NO
                     ,rtrim(BUD_AGRE_NO)    OLD_BUD_AGRE_NO
                from deleted
    end
    else
    begin
       declare curGEBRCMST  cursor for
               select A.BUY_CLS
                     ,A.DEPT_CD
                     ,A.YR
                     ,convert(varchar,A.SEQ)
                     ,A.HOSPI
                     ,convert(varchar,A.BUD_SEQNO)
                     ,A.ID
                     ,A.BUD_AGRE_NO    NEW_BUD_AGRE_NO
               ,B.BUD_AGRE_NO    OLD_BUD_AGRE_NO
                from inserted A, deleted B
               where A.BUY_CLS  = B.BUY_CLS
                 and A.DEPT_CD  = B.DEPT_CD
                 and A.YR       = B.YR
                 and A.SEQ = B.SEQ


   end


   open curGEBRCMST


   fetch curGEBRCMST into
              @BUY_CLS
            , @DEPT_CD
            , @YR
            , @SEQ
            , @HOSPI
            , @BUD_SEQNO
            , @ID
            , @NEW_BUD_AGRE_NO
            , @OLD_BUD_AGRE_NO


   /*-------------------------------------------------------------------------
     GCBGAGRT (예산추산지출내역) TABLE UPDATE
    1) INSERT시
         IF) BUD_AGRE_NO IS NOT NULL --> RAISE ERROR!

     2) UPDATE시
        IF) BUD_AGRE_NO NULL --> NOT NULL (협의시)
            추산지출 INSERT
        else if ) BUD_AGRE_NO NOT NULL --> NULL (협의취소시)
            추산지출 DELETE
        ELSE)
            [RETURN]

     3) DELETE시
        BUD_AGRE_NO IS NOT NULL --> 삭제불가!
     -----------------------------------------------------------------------*/

   /* 입력된 건수만큼 처리한다 */
   while @@sqlstatus = 0
   begin

         /*구매요구부서 자체통제예산 여부
          - 재고자산 일반계약 구매요구명세 물품에 대해  계정과목 예산편성구분(BUD_CD)이 모두 "3 구매" 일경우는 자체통제예산
          - 재고자산이 아닐경우는 자체통제예산이 아님.*/
      SELECT @SELF_BUD_YN = (case when sum(case when A.BUD_CD='3' then 0 else 1 end) = 0 then 'Y' else 'N' end)
        FROM GEBRDEST B,  GEBRCMST D, GEMTCDIT C, GCCACCTT A
       WHERE B.BUY_CLS   = D.BUY_CLS
         AND B.DEPT_CD   = D.DEPT_CD
         AND B.YR        = D.YR
         AND B.SEQ       = D.SEQ
         AND C.ASSET_CLS = B.ASSET_CLS
         AND C.MTR_CD    = B.MTR_CD
         AND C.MTR_SUBCD = B.MTR_SUBCD
         AND A.ACCT_CD   = C.ACCT_CD
         AND D.BUY_CLS   = @BUY_CLS
         AND D.DEPT_CD   = @DEPT_CD
         AND D.YR        = @YR
         AND D.SEQ       = convert(int,@SEQ)
         AND D.BUY_REQ_CLS = '1'           /*일반계약*/



      if @JOB_TYPE = 'INSERT'
      begin

         if rtrim(@NEW_BUD_AGRE_NO) is not null
         begin
             SELECT @sMsg =  '신규등록시 합의번호' || rtrim(@NEW_BUD_AGRE_NO) || ' 입력불가- 구매요구 자산(GEBRCMST) 등록오류입니다.'
             ROLLBACK TRIGGER WITH RAISERROR 20100 @sMsg
         end
      end


      if @JOB_TYPE = 'UPDATE'
      begin
         if (rtrim(@OLD_BUD_AGRE_NO) is null) and
         (rtrim(@NEW_BUD_AGRE_NO) is not null)
         begin
            /*-----------------------------------------------------------------
              협의시 --> 추산지출내역 생성
            -----------------------------------------------------------------*/
            INSERT INTO GCBGAGRT ( BUD_DTE ,
                                   BUD_SEQ ,
                                   FIS_YR,
                                   HOSPI ,
                                   COST_UNT ,
                                   BUD_CD,
                                   ACCT_CD ,
                                   BUD_SEQNO ,
                                   FIS_MONTH,
                                   BUY_REQ_NO,
                                   LINE_NO,
                                   REGDTE ,
                                   REG_USR,
                                   BUD_REQ_NO ,
                                   ROWNO ,
                                   ESTI_MONY,
                                   USED_MONY,
                                   AGRENO ,
                                   TITLE ,
                                   VENDOR,
                                   AGRE_STEP,
                                   BUY_CLS)
                           SELECT substring(@NEW_BUD_AGRE_NO, 1,8) ,
                                  (case when @SELF_BUD_YN = 'Y' then 3 else 1 end) ,  /*2005-01-05 자체통제예산은 3으로 그외는 1*/
                                  substring(@NEW_BUD_AGRE_NO,1,4),
                                  @HOSPI ,
                                  @DEPT_CD ,
                                  C.BUD_CD ,
                                  C.ACCT_CD ,
                                  convert(int,@BUD_SEQNO),
                                  substring(@NEW_BUD_AGRE_NO, 5, 2),
                                  (@BUY_CLS || @DEPT_CD || replicate(' ', 5-LEN(@DEPT_CD)) || @YR || replicate('0',5-LEN(@SEQ)) || @SEQ ),
                                  A.LINE_NO ,
                                  convert(varchar,getDate(),112),  /*YYYYMMDD*/
                                  @ID,
                                  (@BUY_CLS || @DEPT_CD || replicate(' ', 5-LEN(@DEPT_CD)) || @YR || replicate('0',5-LEN(@SEQ)) || @SEQ ),
                                  A.LINE_NO ,
                                  A.MONY,
                                  0,
                                  convert(int,substring(@NEW_BUD_AGRE_NO, 9,4)) ,
                                  substring(B.MTR_NM_KOR, 1, 50) ,
                                  NULL,
                                  '3' /*예산합의단계 */,
                                  '2' /*구매요구 자산*/
                             FROM GEBRDEST A, GEMTCDIT B, (SELECT ACCT_CD , BUD_CD, BUD_ACCT_CD
                                                             FROM GCCACCTT
                                                            WHERE BUD_AGRE_YN = 'Y'
                                                               OR BUD_CD = '3' ) C
                            WHERE A.BUY_CLS    = @BUY_CLS
                              AND A.DEPT_CD    = @DEPT_CD
                              AND A.YR         = @YR
                              AND A.SEQ        = convert(int,@SEQ)
                              AND B.ASSET_CLS  = A.ASSET_CLS
                              AND B.MTR_CD     = A.MTR_CD
                              AND B.MTR_SUBCD  = A.MTR_SUBCD
                              AND B.ACCT_CD    = C.ACCT_CD

            if @@ERROR <> 0
            begin
                SELECT @iERROR = 20000 + @@ERROR
                ROLLBACK TRIGGER WITH RAISERROR @iERROR, '구매요구운영 합의처리시 예산합의테이블(GCBGAGRT) 등록오류입니다.'
            end

         end
         else if  rtrim(@OLD_BUD_AGRE_NO) is not null and
                  rtrim(@NEW_BUD_AGRE_NO) is null
         begin
            /*-----------------------------------------------------------------
              협의취소시 --> 추산지출내역 삭제
            -----------------------------------------------------------------*/
            delete
              from GCBGAGRT
             where BUY_CLS = '2'
               and BUY_REQ_NO = (@BUY_CLS || @DEPT_CD || replicate(' ', 5-LEN(@DEPT_CD))|| @YR || replicate('0',5-LEN(@SEQ)) || @SEQ )

            if @@ERROR <> 0
            begin
                SELECT @iERROR = 20000 + @@ERROR
                ROLLBACK TRIGGER WITH RAISERROR @iERROR, '구매요구운영 합의취소시 예산합의테이블(GCBGAGRT)삭제오류입니다.'
            end
         end

      end  /*end-if @JOB_TYPE = 'UPDATE'*/


      if @JOB_TYPE = 'DELETE'
      begin

         /*2005-01-05
           자체통제예산 삭제일경우는 예산에 미리 반영되어있던 추산지출내역 삭제
     그외일경우는 예산합의된것은 삭제 불가능 */
         if rtrim(@OLD_BUD_AGRE_NO) is not null
         begin
            if exists (select 1
                         from GCBGAGRT
                        where BUY_CLS = '2'
                          and BUY_REQ_NO = (@BUY_CLS || @DEPT_CD || replicate(' ', 5-LEN(@DEPT_CD)) || @YR || replicate('0',5-LEN(@SEQ)) || @SEQ )
                          and BUD_SEQ    = 3  /*구매요구자체통제예산 Interface자료*/ )
            begin
               /*-----------------------------------------------------------------
                 추산지출내역 삭제
               -----------------------------------------------------------------*/
               /*
               delete
                 from GCBGAGRT
                where BUY_CLS = '2'
                  and BUY_REQ_NO = (@BUY_CLS || @DEPT_CD || replicate(' ', 5-LEN(@DEPT_CD)) || @YR || replicate('0',5-LEN(@SEQ)) || @SEQ )
                  and BUD_SEQ    = 3  --구매요구자체통제예산 Interface자료
               */
               /*
               UPDATE GCBGAGRT
                  SET AGRE_STEP = '4'
                where BUY_CLS = '2'
                  and BUY_REQ_NO = (@BUY_CLS || @DEPT_CD || replicate(' ', 5-LEN(@DEPT_CD)) || @YR || replicate('0',5-LEN(@SEQ)) || @SEQ )
                  and BUD_SEQ    = 3  --구매요구자체통제예산 Interface자료
               */

                SELECT @V_AGRENO = ISNULL(MAX(AGRENO),0) + 1
                FROM GCBGAGRT
                WHERE BUD_DTE = convert(varchar,getdate(),112)

                INSERT INTO GCBGAGRT
                    SELECT convert(varchar,getdate(),112) as BUD_DTE,
                           ACCT_CD,@V_AGRENO,ROWNO,AGRE_STEP,BUD_SEQ,FIS_YR,COST_UNT,BUD_CD,BUD_SEQNO,FIS_MONTH,
                           REGDTE,
                           REG_USR,
                           convert(varchar,getdate(),112) as UPDT_DTE,
                           'TGR' as UPDTPS,
                           BUY_REQ_NO,LINE_NO,SLPNO,
                           ESTI_MONY * -1 as ESTI_MONY,
                           USED_MONY * -1 as USED_MONY,
                           CANCEL_DTE,
                           CANCEL_STEP,
                           TITLE + '(EZ전송취소건)' AS TITLE,
                           VENDOR,BUD_REQ_NO,ACCT_MONY,BUY_CLS,
                           OG_MONY,HOSPI,BUD_USE_NO,'Trigger Auto Cancel'
                      from GCBGAGRT
                     Where BUY_CLS = '2'
                       and BUY_REQ_NO = (@BUY_CLS || @DEPT_CD || replicate(' ', 5-LEN(@DEPT_CD)) || @YR || replicate('0',5-LEN(@SEQ)) || @SEQ )
                       and BUD_SEQ = 3

               if @@ERROR <> 0
               begin
                   SELECT @iERROR = 20000 + @@ERROR
                   ROLLBACK TRIGGER WITH RAISERROR @iERROR, '구매요구운영 합의취소시 예산합의테이블(GCBGAGRT) 삭제오류입니다.'
               end
            end
            --//else
            --//begin
            --   // 예산합의번호는 있으나 추산지출내역에 실제건이 없는경우임
            --//   ROLLBACK TRIGGER WITH RAISERROR 20600 '예산협의된 내역이므로 삭제불가- 구매요구 자산(GEBRCMST) 삭제오류입니다.'
            --//end
         end
      end



      fetch curGEBRCMST into
     @BUY_CLS
               , @DEPT_CD
               , @YR
               , @SEQ
               , @HOSPI
               , @BUD_SEQNO
               , @ID
               , @NEW_BUD_AGRE_NO
               , @OLD_BUD_AGRE_NO

   end

      /* Cursor Close */
   close curGEBRCMST

   /* Cusor Deallocate */
   deallocate cursor curGEBRCMST

   RETURN
