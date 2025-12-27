/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : MIS_CT_CANCEL_CHANGE                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Sep  8 2005 10:24PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : MIS_CT_CANCEL_CHANGE                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'TR'
               and name = 'MIS_CT_CANCEL_CHANGE')
begin
    DROP procedure MIS_CT_CANCEL_CHANGE
end
go

Create Trigger MIS_CT_CANCEL_CHANGE
    On MIS_CT_CANCEL
    For Insert
As

   declare @EXISTS_CNT        int
         , @iERROR            int


   declare @BUY_CLS           varchar(1 ),
           @DEPT_CD           varchar(5 ),
           @YR         varchar(4 ),
           @SEQ               varchar(5 ),
           @EZ_DEL_REASON     varchar(200),
           @EZ_DEL_DATE       varchar(10)


   Declare @sMsg   varchar(300)
    -------------------------------------------------------------------------------------------------------
    -- 델파이에서 트리거 에러 메세지처리오류때문에 빈쿼리 하나를 select한다..                             --
    -------------------------------------------------------------------------------------------------------
    SELECT @sMsg = ACCT_CD
      FROM GCCACCTT
     WHERE ACCT_CD = '00000'



   declare curEZ_CT_CANCEL cursor for
      select substring(CT_HOSDOCNO,1,1)                             BUY_CLS
            ,rtrim(Str_replace(substring(CT_HOSDOCNO,2,5),'-',''))  DEPT_CD
            ,substring(CT_HOSDOCNO,7,4)                             YR
            ,substring(CT_HOSDOCNO,11,4)                            SEQ
            ,DEL_REASON                                             EZ_DEL_REASON
            ,Str_Replace(convert(varchar,getdate(),111),'/','-')    EZ_DEL_DATE
        from inserted

   open  curEZ_CT_CANCEL

   fetch  curEZ_CT_CANCEL into
           @BUY_CLS
          ,@DEPT_CD
          ,@YR
          ,@SEQ
          ,@EZ_DEL_REASON
          ,@EZ_DEL_DATE



   /* 입력된 건수만큼 처리한다 */
   while @@sqlstatus = 0
   begin


      /*구매요구 공통자산 구매요구반려정보 수정*/
      update GEBRCMST
         set EZ_DEL_REASON = @EZ_DEL_REASON
            ,EZ_DEL_DATE   = @EZ_DEL_DATE
       where BUY_CLS       = @BUY_CLS
         and DEPT_CD       = @DEPT_CD
         and YR            = @YR
         and SEQ           = convert(int, @SEQ)

      if @@ERROR <> 0
      begin
         SELECT @iERROR = 20000 + @@ERROR
         ROLLBACK TRIGGER WITH RAISERROR @iERROR '구매요구 공통자산(GEBRCMST) MDVAN구매요구반려정보 수정오류'
      end


      /*2005-01-05 자체통제예산으로 예산합의 정보 써준 구매요구가 구매요구 반려되었을경우 예산합의정보 삭제 */
      if exists (select 1
                   from GCBGAGRT
                  where BUY_CLS = '2'
                    and BUY_REQ_NO = (@BUY_CLS || @DEPT_CD || replicate(' ', 5-LEN(@DEPT_CD)) || @YR || replicate('0',5-LEN(@SEQ)) || @SEQ )
                    and BUD_SEQ    = 3  ) /*구매요구자체통제예산 Interface자료*/
      begin
         /*-----------------------------------------------------------------
           추산지출내역 삭제
         -----------------------------------------------------------------*/
         delete
           from GCBGAGRT
          where BUY_CLS = '2'
            and BUY_REQ_NO = (@BUY_CLS || @DEPT_CD || replicate(' ', 5-LEN(@DEPT_CD)) || @YR || replicate('0',5-LEN(@SEQ)) || @SEQ )

         if @@ERROR <> 0
         begin
             SELECT @iERROR = 20000 + @@ERROR
             ROLLBACK TRIGGER WITH RAISERROR @iERROR, 'MDVAN 구매요구반려시 예산합의테이블(GCBGAGRT) 삭제오류입니다.'
         end
      end



      fetch  curEZ_CT_CANCEL into
              @BUY_CLS
             ,@DEPT_CD
             ,@YR
             ,@SEQ
  ,@EZ_DEL_REASON
             ,@EZ_DEL_DATE

   end  /*end-while @@sqlstatus = 0 */

   /* Cursor Close */
   close curEZ_CT_CANCEL

   /* Cusor Deallocate */
   deallocate cursor curEZ_CT_CANCEL

   RETURN

