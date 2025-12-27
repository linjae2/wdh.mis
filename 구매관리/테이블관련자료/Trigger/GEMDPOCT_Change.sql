/*****************************************************************************/
/*  PROJECT 명   :   자산관리부  불출 공통                                   */
/*  DB 명        :                                                           */
/*  Procedure ID :                                                           */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  개 발 자     :                                                           */
/*****************************************************************************/
if exists (select 1 from sysobjects where name = 'GEMDPOCT_Change')
   drop trigger GEMDPODT_Change
go

Create Trigger GEMDPOCT_Change
    On GEMDPOCT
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
        ,@BACK_PUTIN_QTY   numeric(12,2)
        ,@ADJ_QTY          numeric(12,2)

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
            


    if UPDATE(TOUT_DTE)
    begin    
       declare curGEMDPOCT cursor for
          SELECT  B.TOUT_CLS                                                              TOUT_CLS             -- 불출구분
                 ,B.TOUT_DTE                                                              OLD_TOUT_DTE         -- OLD 불출일자
                 ,A.TOUT_DTE                                                              NEW_TOUT_DTE         -- NEW 불출일자
                 ,C.ASSET_CLS                                                             ASSET_CLS            -- 자산구분
                 ,C.MTR_CD                                                                MTR_CD               -- 물품코드
                 ,C.MTR_SUBCD                                                             MTR_SUBCD            -- 물품부코드
                 ,(case when B.TOUT_CLS in ('C','D') then 0 else IsNull(C.QTY,0) end)     TOUT_QTY             -- 불출수량                                  
                 ,(case when B.TOUT_CLS = 'C' then IsNull(C.QTY,0) else 0 end)            BACK_PUTIN_QTY       -- 반납입고수량
                 ,(case when B.TOUT_CLS = 'D' then IsNull(C.QTY,0) else 0 end)            ADJ_QTY              -- 조정수량                                  
            FROM inserted A, deleted B, GEMDPODT C
           WHERE A.TOUT_CLS  = B.TOUT_CLS
             AND A.DEPT_CD    = B.DEPT_CD
             AND A.YR         = B.YR
             AND A.SEQ        = B.SEQ             
             AND C.TOUT_CLS  = A.TOUT_CLS
             AND C.DEPT_CD    = A.DEPT_CD
             AND C.YR         = A.YR
             AND C.SEQ        = A.SEQ
             

     

      open curGEMDPOCT
      fetch curGEMDPOCT into  @TOUT_CLS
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
         Exec @RET_STATUS = SETGEMTSTDT   @ASSET_CLS              /* 자산구분        */
                                         ,@MTR_CD                 /* 물품코드        */
                                         ,@MTR_SUBCD              /* 물품부코드      */
                                         ,@OLD_TOUT_DTE           /* 일자            */
                                         ,0                       /* 입고수량        */
                                         ,@TOUT_QTY               /* 불출수량        */
                                         ,@BACK_PUTIN_QTY         /* 반납입고수량    */
                                         ,0                       /* 반납불출수량    */
                                         ,@ADJ_QTY                /* 재고조정수량    */
                                         ,0                       /* 불출금액        */
                                         ,'Y'                     /* 삭제여부        */
                                         ,@sMsg output            /* MSG처리         */
         If @RET_STATUS <> 0
         Begin
         
            ROLLBACK TRIGGER WITH RAISERROR 20200 @sMsg
         End
         
         --NEW불출일자 내역 등록
         Exec @RET_STATUS = SETGEMTSTDT   @ASSET_CLS              /* 자산구분        */
                                         ,@MTR_CD                 /* 물품코드        */
                                         ,@MTR_SUBCD              /* 물품부코드      */
                                         ,@NEW_TOUT_DTE           /* 일자            */
                                         ,0                       /* 입고수량        */
                                         ,@TOUT_QTY               /* 불출수량        */
                                         ,@BACK_PUTIN_QTY         /* 반납입고수량    */
                                         ,0                       /* 반납불출수량    */
                                         ,@ADJ_QTY                /* 재고조정수량    */
                                         ,0                       /* 불출금액        */
                                         ,'N'                     /* 삭제여부        */
                                         ,@sMsg output            /* MSG처리         */
         
         
         If @RET_STATUS <> 0
         Begin
         
            ROLLBACK TRIGGER WITH RAISERROR 20200 @sMsg
         End
               
         
         
      
      
         fetch curGEMDPOCT into @TOUT_CLS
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
      close curGEMDPOCT
      
      /* Cusor Deallocate */
      deallocate cursor curGEMDPOCT

   end

   Return
Go
----------------------------------------------------------------------------------------

----------------------------------------------------------------------------------------

