/*****************************************************************************/
/*  Procedure ID    GEBRCMOT_CHANGE                                          */
/*  내    용        구매요구운영 예산합의/예산반려처리시 예산추산정보 반영   */
/*  개발일자                                                                 */
/*  개 발 자                                                                 */
/*  MIS관련테이블   GEBRCMOT 구매요구공통(운영), GCBGAGRT 예산추산정보       */
/*****************************************************************************/
if exists (select 1 from sysobjects where name = 'GEBRCMOT_CHANGE ')
   drop trigger GEBRCMOT_CHANGE 
go

Create Trigger GEBRCMOT_CHANGE 
    On GEBRCMOT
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
       declare curGEBRCMOT  cursor for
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
       declare curGEBRCMOT  cursor for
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
       declare curGEBRCMOT  cursor for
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
                 and A.SEQ      = B.SEQ    
   end          
    

   open curGEBRCMOT

   fetch curGEBRCMOT into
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
      if @JOB_TYPE = 'INSERT'
      begin
         if rtrim(@NEW_BUD_AGRE_NO) is not null
         begin
             SELECT @sMsg =  '신규등록시 합의번호' || rtrim(@NEW_BUD_AGRE_NO) || ' 입력불가- 구매요구 운영자산(GEBRCMOT) 등록오류입니다.'
             ROLLBACK TRIGGER WITH RAISERROR 20100 @sMsg
         end
      end


      if @JOB_TYPE = 'UPDATE'
      begin
         if rtrim(@OLD_BUD_AGRE_NO) is null and
            rtrim(@NEW_BUD_AGRE_NO) is not null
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
                                   BUY_REQ_NO ,
                                   REGDTE ,
                                   REG_USR,
                                   BUD_REQ_NO ,
                                   ROWNO ,
                                   ESTI_MONY,
                                   AGRENO ,
                                   TITLE ,
                                   VENDOR,
                                   AGRE_STEP,
                                   BUY_CLS )
                           SELECT substring(@NEW_BUD_AGRE_NO, 1,8) ,
                                  1,
                                  substring(@NEW_BUD_AGRE_NO,1,4),
                                  @HOSPI ,
                                  @DEPT_CD ,
                                  C.BUD_CD ,
                                  C.ACCT_CD ,
                                  convert(int,@BUD_SEQNO),
                                  substring(@NEW_BUD_AGRE_NO, 5, 2),
                                  (@BUY_CLS || @DEPT_CD || replicate(' ', 5-LEN(@DEPT_CD)) || @YR || replicate('0',5-LEN(@SEQ)) || @SEQ ),
                                  convert(varchar,getDate(),112),  /*YYYYMMDD*/
                                  @ID,
                                  (@BUY_CLS || @DEPT_CD || replicate(' ', 5-LEN(@DEPT_CD)) || @YR || replicate('0',5-LEN(@SEQ)) || @SEQ ),
                                  A.LINE_NO ,
                                  A.BUY_REQ_MONY,
                                  convert(int,substring(@NEW_BUD_AGRE_NO, 9,5)) ,
                                  substring(B.MTR_NM_KOR, 1, 50) ,
                                  NULL,
                                  '3' /*예산합의단계 */,
                                  '1' /*구매요구 운영*/
                             FROM GEBRDEOT A, GEMTCDIT B, (SELECT ACCT_CD , BUD_CD, BUD_ACCT_CD
                                                             FROM GCCACCTT
                                                            WHERE BUD_AGRE_YN = 'Y') C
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
             where BUY_CLS = '1'
               and BUY_REQ_NO = (@BUY_CLS || @DEPT_CD || replicate(' ', 5-LEN(@DEPT_CD)) || @YR || replicate('0',5-LEN(@SEQ)) || @SEQ )

            if @@ERROR <> 0
            begin
                SELECT @iERROR = 20000 + @@ERROR
                ROLLBACK TRIGGER WITH RAISERROR @iERROR, '구매요구운영 합의취소시 예산합의테이블(GCBGAGRT) 삭제오류입니다.'
            end
         end

      end  /*end-if @JOB_TYPE = 'UPDATE'*/


      if @JOB_TYPE = 'DELETE'
      begin
         if rtrim(@OLD_BUD_AGRE_NO) is not null
         begin
            ROLLBACK TRIGGER WITH RAISERROR 20600 '예산협의된 내역이므로 삭제불가- 구매요구 운영(GEBRCMOT) 삭제오류입니다.'
         end
      end



      fetch curGEBRCMOT into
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
   close curGEBRCMOT

   /* Cusor Deallocate */
   deallocate cursor curGEBRCMOT

   RETURN

Go