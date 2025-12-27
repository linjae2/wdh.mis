
--  Procedure ID    MIS_CT_CANCEL_CHANGE                                     */
--  내    용        EZ구매요구반려 전송데이터 MIS반영                        */
--  MIS관련테이블   GEBRCMS 구매요구공통                                     */


--   drop trigger MIS_CT_CANCEL_CHANGE


Create Trigger MIS_CT_CANCEL_CHANGE
    On MIS_CT_CANCEL
    For Insert 
As

   declare @EXISTS_CNT        int
         , @iERROR            int
         
   
   declare @BUY_CLS           varchar(1 ),      
           @DEPT_CD           varchar(5 ),      
           @YR                varchar(4 ),      
           @SEQ               numeric(5 ),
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
            ,convert(int, substring(CT_HOSDOCNO,11,4))              SEQ                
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
         and SEQ           = @SEQ    
         
      if @@ERROR <> 0
      begin
         SELECT @iERROR = 20000 + @@ERROR
         ROLLBACK TRIGGER WITH RAISERROR @iERROR '구매요구 공통자산(GEBRCMST) 구매요구반려정보 수정오류'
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
        
            
   
         
         