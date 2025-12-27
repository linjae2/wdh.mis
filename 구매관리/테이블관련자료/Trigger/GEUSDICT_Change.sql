/*****************************************************************************/
/*  PROJECT 명   :   사용부서    입고 공통                                   */
/*  DB 명        :                                                           */
/*  Procedure ID :                                                           */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  개 발 자     :                                                           */
/*****************************************************************************/
if exists (select 1 from sysobjects where name = 'GEUSDICT_Change')
   drop trigger GEUSDIDT_Change
go

Create Trigger GEUSDICT_Change
    On GEUSDICT
    For update
As


declare @RET_STATUS Int
       ,@sMsg       varchar(300)
      

declare  @PUTIN_CLS        Varchar(1)
        ,@OLD_PUTIN_DTE    Varchar(10)
        ,@NEW_PUTIN_DTE    Varchar(10)
        ,@ASSET_CLS        Varchar(1)
        ,@MTR_CD           Varchar(7)
        ,@MTR_SUBCD        Varchar(3)
        ,@PUTIN_QTY        numeric(12,2)        
        ,@BACK_POUT_QTY    numeric(12,2)
        ,@DEPT_CD          Varchar(5)
        ,@MGT_DEPT         Varchar(5)
        
        

    -------------------------------------------------------------------------------------------------------
    -- 델파이에서 트리거 에러 메세지처리오류때문에 빈쿼리 하나를 select한다..                            --
    -------------------------------------------------------------------------------------------------------
    SELECT @sMsg = ACCT_CD
      FROM GCCACCTT
     WHERE ACCT_CD = '00000'

    SELECT  @RET_STATUS        = 0
           ,@sMsg              = null  
           ,@PUTIN_CLS         = null         
           ,@OLD_PUTIN_DTE     = null
           ,@NEW_PUTIN_DTE     = null
           ,@ASSET_CLS         = null
           ,@MTR_CD            = null
           ,@MTR_SUBCD         = null
           ,@PUTIN_QTY         = 0           
           ,@BACK_POUT_QTY     = 0
           ,@DEPT_CD           = null
           ,@MGT_DEPT          = null


    if UPDATE(PUTIN_DTE)
    begin    
       declare curGEUSDICT cursor for
          SELECT  B.PUTIN_CLS                                                             PUTIN_CLS            -- 입고구분
                 ,B.DEPT_CD                                                               DEPT_CD              -- 부서
                 ,B.PUTIN_DTE                                                             OLD_PUTIN_DTE        -- OLD 입고일자
                 ,A.PUTIN_DTE                                                             NEW_PUTIN_DTE        -- NEW 입고일자
                 ,C.ASSET_CLS                                                             ASSET_CLS            -- 자산구분
                 ,C.MTR_CD                                                                MTR_CD               -- 물품코드
                 ,C.MTR_SUBCD                                                             MTR_SUBCD            -- 물품부코드
                 ,(case when B.PUTIN_CLS = 'C' then 0 else IsNull(C.QTY,0) end)           PUTIN_QTY            -- 입고수량                                  
                 ,(case when B.PUTIN_CLS = 'C' then IsNull(C.QTY,0) else 0 end)           BACK_POUT_QTY        -- 반납불출수량
            FROM inserted A, deleted B, GEUSDIDT C
           WHERE A.PUTIN_CLS  = B.PUTIN_CLS
             AND A.DEPT_CD    = B.DEPT_CD
             AND A.YR         = B.YR
             AND A.SEQ        = B.SEQ             
             AND C.PUTIN_CLS  = A.PUTIN_CLS
             AND C.DEPT_CD    = A.DEPT_CD
             AND C.YR         = A.YR
             AND C.SEQ        = A.SEQ
             

     

      open curGEUSDICT
      fetch curGEUSDICT into  @PUTIN_CLS
                             ,@DEPT_CD
                             ,@OLD_PUTIN_DTE
                             ,@NEW_PUTIN_DTE
                             ,@ASSET_CLS    
                             ,@MTR_CD       
                             ,@MTR_SUBCD    
                             ,@PUTIN_QTY                                  
                             ,@BACK_POUT_QTY 
                             
      
      while @@sqlstatus = 0
      begin
         ----------------------------------------------------                                                       
         -- 물품정보 GEMTCDIT                                                                                       
         ----------------------------------------------------                                                       
         Select @MGT_DEPT = MGT_DEPT  --관리부서
           From GEMTCDIT
          Where ASSET_CLS = @ASSET_CLS
            And MTR_CD    = @MTR_CD
            And MTR_SUBCD = @MTR_SUBCD         
         
         
         
         --OLD입고일자 내역 삭제
         Exec @RET_STATUS = SETGEUSDLDT   @DEPT_CD                /* 사용부서        */
                                         ,@MGT_DEPT               /* 관리부서        */                                  
                                         ,@ASSET_CLS              /* 자산구분        */
                                         ,@MTR_CD                 /* 물품코드        */
                                         ,@MTR_SUBCD              /* 물품부코드      */
                                         ,@OLD_PUTIN_DTE          /* 일자            */
                                         ,@PUTIN_QTY              /* 입고수량        */
                                         ,0                       /* 불출수량        */
                                         ,0                       /* 반납입고수량    */
                                         ,@BACK_POUT_QTY          /* 반납불출수량    */
                                         ,0                       /* 재고조정수량    */    
                                         ,0                       /* 불량수량        */
                                         ,0                       /* OCS사용량       */
                                         ,'Y'                     /* 삭제여부        */
                                         ,@sMsg output            /* MSG처리         */
 
         
         If @RET_STATUS <> 0
         Begin
         
            ROLLBACK TRIGGER WITH RAISERROR 20200 @sMsg
         End
         
         --NEW입고일자 내역 등록
         Exec @RET_STATUS = SETGEUSDLDT   @DEPT_CD                /* 사용부서        */
                                         ,@MGT_DEPT               /* 관리부서        */                                  
                                         ,@ASSET_CLS              /* 자산구분        */
                                         ,@MTR_CD                 /* 물품코드        */
                                         ,@MTR_SUBCD              /* 물품부코드      */
                                         ,@NEW_PUTIN_DTE          /* 일자            */
                                         ,@PUTIN_QTY              /* 입고수량        */
                                         ,0                       /* 불출수량        */
                                         ,0                       /* 반납입고수량    */
                                         ,@BACK_POUT_QTY          /* 반납불출수량    */
                                         ,0                       /* 재고조정수량    */    
                                         ,0                       /* 불량수량        */
                                         ,0                       /* OCS사용량       */
                                         ,'N'                     /* 삭제여부        */
                                         ,@sMsg output            /* MSG처리         */
         
     
         
         If @RET_STATUS <> 0
         Begin
         
            ROLLBACK TRIGGER WITH RAISERROR 20200 @sMsg
         End
               
         
         
      
      
         fetch curGEUSDICT into  @PUTIN_CLS
                                ,@OLD_PUTIN_DTE
                                ,@NEW_PUTIN_DTE
                                ,@ASSET_CLS    
                                ,@MTR_CD       
                                ,@MTR_SUBCD    
                                ,@PUTIN_QTY                                     
                                ,@BACK_POUT_QTY 

                                
      
      
      end  /*end-while @@sqlstatus = 0 */

      /* Cursor Close */
      close curGEUSDICT
      
      /* Cusor Deallocate */
      deallocate cursor curGEUSDICT

   end

   Return
Go
----------------------------------------------------------------------------------------

----------------------------------------------------------------------------------------

