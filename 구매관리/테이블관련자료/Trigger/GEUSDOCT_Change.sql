/*****************************************************************************/
/*  PROJECT 명   :   사용부서    불출 공통                                   */
/*  DB 명        :                                                           */
/*  Procedure ID :                                                           */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  개 발 자     :                                                           */
/*****************************************************************************/
if exists (select 1 from sysobjects where name = 'GEUSDOCT_Change')
   drop trigger GEUSDODT_Change
go

Create Trigger GEUSDOCT_Change
    On GEUSDOCT
    For update
As


declare @RET_STATUS Int
       ,@sMsg       varchar(300)
      

declare  @TOUT_CLS         Varchar(1)
        ,@OLD_TOUT_DTE     Varchar(10)
        ,@NEW_TOUT_DTE     Varchar(10)
        ,@ASSET_CLS        Varchar(1)
        ,@MTR_CD           Varchar(7)
        ,@MTR_SUBCD        Varchar(3)
        ,@TOUT_QTY         numeric(12,2)
        ,@BACK_PUTIN_QTY    numeric(12,2)
        ,@ADJ_QTY          numeric(12,2)
        ,@BAD_SUM_QTY      numeric(12,2)
        ,@OCS_SUM_QTY      numeric(12,2)
        ,@DEPT_CD          Varchar(5)
        ,@MGT_DEPT         varchar(5)        

    -------------------------------------------------------------------------------------------------------
    -- 델파이에서 트리거 에러 메세지처리오류때문에 빈쿼리 하나를 select한다..                            --
    -------------------------------------------------------------------------------------------------------
    SELECT @sMsg = ACCT_CD
      FROM GCCACCTT
     WHERE ACCT_CD = '00000'

    SELECT  @RET_STATUS        = 0
           ,@sMsg              = null  
           ,@TOUT_CLS          = null         
           ,@OLD_TOUT_DTE      = null
           ,@NEW_TOUT_DTE      = null
           ,@ASSET_CLS         = null
           ,@MTR_CD            = null
           ,@MTR_SUBCD         = null
           ,@TOUT_QTY          = 0
           ,@BACK_PUTIN_QTY    = 0
           ,@ADJ_QTY           = 0
           ,@BAD_SUM_QTY       = 0
           ,@OCS_SUM_QTY       = 0
           ,@DEPT_CD           = null
           ,@MGT_DEPT          = null
           
            


    if UPDATE(TOUT_DTE)
    begin    
       declare curGEUSDOCT cursor for
          SELECT  B.TOUT_CLS                                                              TOUT_CLS             -- 불출구분
                 ,B.DEPT_CD                                                               DEPT_CD              -- 부서
                 ,B.TOUT_DTE                                                              OLD_TOUT_DTE         -- OLD 불출일자
                 ,A.TOUT_DTE                                                              NEW_TOUT_DTE         -- NEW 불출일자
                 ,C.ASSET_CLS                                                             ASSET_CLS            -- 자산구분
                 ,C.MTR_CD                                                                MTR_CD               -- 물품코드
                 ,C.MTR_SUBCD                                                             MTR_SUBCD            -- 물품부코드
                 ,(case when (B.TOUT_CLS = 'C') or (B.REAL_CALC_YN = 'Y' ) then 0 
                        else IsNull(C.QTY,0) end)                                         TOUT_QTY             -- 불출수량                                  
                 ,(case when B.TOUT_CLS = 'C' then IsNull(C.QTY,0) else 0 end)            BACK_PUTIN_QTY        -- 반납입고수량
                 ,(case when B.REAL_CALC_YN = 'Y' then IsNull(C.QTY,0) else 0 end)        ADJ_QTY              -- 조정수량                                                   ,
            FROM inserted A, deleted B, GEUSDODT C
           WHERE A.TOUT_CLS  = B.TOUT_CLS
             AND A.DEPT_CD    = B.DEPT_CD
             AND A.YR         = B.YR
             AND A.SEQ        = B.SEQ             
             AND C.TOUT_CLS  = A.TOUT_CLS
             AND C.DEPT_CD    = A.DEPT_CD
             AND C.YR         = A.YR
             AND C.SEQ        = A.SEQ
             

     

      open curGEUSDOCT
      fetch curGEUSDOCT into  @TOUT_CLS
                             ,@OLD_TOUT_DTE
                             ,@NEW_TOUT_DTE
                             ,@ASSET_CLS    
                             ,@MTR_CD       
                             ,@MTR_SUBCD    
                             ,@TOUT_QTY                       
                             ,@BACK_PUTIN_QTY                 
                             ,@ADJ_QTY                        
                                             
      
      while @@sqlstatus = 0
      begin
         
         --OLD불출일자 내역 삭제
         Exec @RET_STATUS = SETGEUSDLDT @DEPT_CD               /* 사용부서        */
                                       ,@MGT_DEPT              /* 관리부서        */
                                       ,@ASSET_CLS             /* 자산구분        */
                                       ,@MTR_CD                /* 물품코드        */
                                       ,@MTR_SUBCD             /* 물품부코드      */
                                       ,@OLD_TOUT_DTE          /* 일자            */
                                       ,0                      /* 입고수량        */
                                       ,@TOUT_QTY              /* 불출수량        */
                                       ,@BACK_PUTIN_QTY        /* 반납입고수량    */
                                       ,0                      /* 반납불출수량    */
                                       ,@ADJ_QTY               /* 재고조정수량    */
                                       ,0                      /* 불량수량        */
                                       ,0                      /* OCS사용량       */
                                       ,'Y'                    /* 삭제여부        */
                                       ,@sMsg output           /* MSG처리         */
         If @RET_STATUS <> 0
         Begin
         
            ROLLBACK TRIGGER WITH RAISERROR 20200 @sMsg
         End
         
         --NEW불출일자 내역 등록
         Exec @RET_STATUS = SETGEUSDLDT @DEPT_CD               /* 사용부서        */
                                       ,@MGT_DEPT              /* 관리부서        */
                                       ,@ASSET_CLS             /* 자산구분        */
                                       ,@MTR_CD                /* 물품코드        */
                                       ,@MTR_SUBCD             /* 물품부코드      */
                                       ,@NEW_TOUT_DTE          /* 일자            */
                                       ,0                      /* 입고수량        */
                                       ,@TOUT_QTY              /* 불출수량        */
                                       ,@BACK_PUTIN_QTY        /* 반납입고수량    */
                                       ,0                      /* 반납불출수량    */
                                       ,@ADJ_QTY               /* 재고조정수량    */
                                       ,0                      /* 불량수량        */
                                       ,0                      /* OCS사용량       */
                                       ,'N'                    /* 삭제여부        */
                                       ,@sMsg output           /* MSG처리         */
         
         
         If @RET_STATUS <> 0
         Begin
         
            ROLLBACK TRIGGER WITH RAISERROR 20200 @sMsg
         End
               
         
         
      
      
         fetch curGEUSDOCT into @TOUT_CLS
                                ,@OLD_TOUT_DTE
                                ,@NEW_TOUT_DTE
                                ,@ASSET_CLS    
                                ,@MTR_CD       
                                ,@MTR_SUBCD    
                                ,@TOUT_QTY                       
                                ,@BACK_PUTIN_QTY                 
                                ,@ADJ_QTY  
         
         
      end  /*end-while @@sqlstatus = 0 */

      /* Cursor Close */
      close curGEUSDOCT
      
      /* Cusor Deallocate */
      deallocate cursor curGEUSDOCT

   end

   Return
Go
----------------------------------------------------------------------------------------

----------------------------------------------------------------------------------------

