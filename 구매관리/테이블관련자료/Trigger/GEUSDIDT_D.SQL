/*****************************************************************************/
/*  PROJECT 명   :   사용부서입고                                            */
/*  DB 명        :                                                           */
/*  Procedure ID :                                                           */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  개 발 자     :                                                           */
/*****************************************************************************/
if exists (select 1 from sysobjects where name = 'GEUSDIDT_D')
   drop trigger GEUSDIDT_D
go

Create Trigger GEUSDIDT_D
    On GEUSDIDT
    For delete
As
-------------------------------------------------------------------------------------------------------------
 Declare @MGT_DEPT  varchar(05)

 Declare @PUTIN_CLS  varchar(01),
         @DEPT_CD varchar(05),
         @YR  varchar(04),
         @SEQ Int,
         @LINE_NO Int,
         @SEND_DEPT_CD varchar(05),
         @ASSET_CLS varchar(01),
         @MTR_CD  varchar(07),
         @MTR_SUBCD varchar(02),
         @QTY Float,
         @DMD_QTY Float,
         @RET_STATUS Int

 Declare @RECE_DEPT_CD  varchar(05),
         @SUB_DOC_NO varchar(15),
         @SUBJECT_NO varchar(12),
         @MTR_CNT   Int,
         @TOUT_CLS_CD   varchar(01),
         @EQUIP_MGTNO   varchar(10),
         @ID    varchar(05),
         @PUTIN_DTE varchar(10),
         @USER_DATE varchar(10),
         @DMD_CLS varchar(01),
         @DMD_CLS_DEPT_CD varchar(05),
         @DMD_CLS_YR varchar(04),
         @DMD_CLS_SEQ Int

 Declare @sMsg   varchar(300)
    -------------------------------------------------------------------------------------------------------
    -- 델파이에서 트리거 에러 메세지처리오류때문에 빈쿼리 하나를 select한다..                             --
    -------------------------------------------------------------------------------------------------------        
    SELECT @sMsg = ACCT_CD
      FROM GCCACCTT
     WHERE ACCT_CD = '00000'


----------------------------------------------------------------------------------------------------------
   Select @MGT_DEPT = '',@RET_STATUS = 0
   Select @PUTIN_CLS = '',@DEPT_CD = '',@YR = '',@SEQ = 0,@LINE_NO = 0 ,@ASSET_CLS = '',@MTR_CD = '',@MTR_SUBCD = '',
          @QTY = 0,@DMD_QTY = 0,@SEND_DEPT_CD = ''
   Select @RECE_DEPT_CD = '',@SUB_DOC_NO = '',@MTR_CNT  = 0,@PUTIN_DTE = '',@SUBJECT_NO = '',
          @TOUT_CLS_CD  = '',@EQUIP_MGTNO   = '',@ID    = '',@USER_DATE = '',@DMD_CLS = '',@DMD_CLS_DEPT_CD = '',@DMD_CLS_YR = '',@DMD_CLS_SEQ = 0
   ----------------------------------------------------------------------------------------------------------
   ------- 사용부서입고명세(GEUSDIDT)
   ----------------------------------------------------------------------------------------------------------
   declare curGEUSDIDT cursor for
      SELECT  PUTIN_CLS,          -- 입고구분('A')
              DEPT_CD,            -- 부서코드
              YR,                 -- 년도
              SEQ,                -- SQL
              LINE_NO,            -- Line
              ASSET_CLS,          --자산구분
              MTR_CD,             --물품코드
              MTR_SUBCD,          --물품부코드
              IsNull(QTY,0),      -- 수량
              IsNull(DMD_QTY,0)   -- 청구수량
        FROM deleted   

   open curGEUSDIDT
   fetch curGEUSDIDT into  @PUTIN_CLS ,
                           @DEPT_CD   ,
                           @YR        ,
                           @SEQ       ,
                           @LINE_NO   ,
                           @ASSET_CLS ,
                           @MTR_CD    ,
                           @MTR_SUBCD ,
                           @QTY       ,
                           @DMD_QTY    
                           
                           
   while @@sqlstatus = 0
   begin
        
      -- 2005-01-08 사용부서 입고공통에 존재하지 않을경우 error리턴     
      if not exists ( Select  1
                       From GEUSDICT
                      Where PUTIN_CLS= @PUTIN_CLS
                        And DEPT_CD  = @DEPT_CD
                        And YR       = @YR
                        And SEQ      = @SEQ )
      begin
         ROLLBACK TRIGGER WITH RAISERROR 20010 '사용부서 입고공통(GEUSDICT)정보가 없습니다.' 
      end           
        
        
        
      ----------------------------------------------------------------------------------------------------------
      ------- 사용부서 입고공통(GEUSDICT)
      ----------------------------------------------------------------------------------------------------------
      Select @SEND_DEPT_CD      = SEND_DEPT_CD,                                        --발신부서코드
             @DMD_CLS           = Left(SUB_DOC_NO,1),                                  --청구구분
             @DMD_CLS_DEPT_CD   = str_replace(Substring(SUB_DOC_NO,2,5),'-',''),       --청구부서
             @DMD_CLS_YR        = Substring(SUB_DOC_NO,7,4),                           --청구년도
             @DMD_CLS_SEQ       = Convert(int,IsNull(Substring(SUB_DOC_NO,11,5),'')),  -- 청구일련번호
             @PUTIN_DTE         = PUTIN_DTE,                                           --입고일자
             @MTR_CNT           = MTR_CNT,                                             --물품건수
             @SUBJECT_NO        = SUBJECT_NO,                                          --과제번호
             @TOUT_CLS_CD       = TOUT_CLS_CD,                                         --불출구분코드
             @ID                = ID,
             @USER_DATE         = USER_DATE 
        From GEUSDICT
       Where PUTIN_CLS= @PUTIN_CLS
         And DEPT_CD  = @DEPT_CD
         And YR       = @YR
         And SEQ      = @SEQ
         
      ----------------------------------------------------------------------------------------------------------
      -- 물품정보 GEMTCDIT
      ----------------------------------------------------------------------------------------------------------
      Select @MGT_DEPT = MGT_DEPT  --관리부서
        From GEMTCDIT
       Where ASSET_CLS = @ASSET_CLS
         And MTR_CD    = @MTR_CD
         And MTR_SUBCD = @MTR_SUBCD
      ----------------------------------------------------------------------------------------------------------
      -- 사용부서 재고원장에 현재고량에서 입고수량을 뺀다.     
      ----------------------------------------------------------------------------------------------------------
      Update GEUSDSTT 
         Set
             CURR_STCK_QTY = IsNull(CURR_STCK_QTY,0) - @QTY
      Where USE_DEPT_CD    = @DEPT_CD
        --And MANA_DEPT_CD   = @MGT_DEPT
        And ASSET_CLS      = @ASSET_CLS
        And MTR_CD         = @MTR_CD
        And MTR_SUBCD      = @MTR_SUBCD
      If @@ERROR <> 0
      Begin
      
         ROLLBACK TRIGGER WITH RAISERROR 20100 'Update GEUSDSTT Error 발생' 
      End
      
      ----------------------------------------------------------------------------------------------------------  
      --  사용부서품목별 일통계테이블 수정 프로시져 호출                                                          
      --  입고수량만큼 일통계의 현재고량 감소, 입고수량누계 감소   
      --  입고일 이후에 일통계테이블에 현재고량 감소                                               
      ----------------------------------------------------------------------------------------------------------  
      Exec @RET_STATUS = SETGEUSDLDT @DEPT_CD                /* 사용부서        */ 
                                    ,@MGT_DEPT               /* 관리부서        */ 
                                    ,@ASSET_CLS              /* 자산구분        */ 
                                    ,@MTR_CD                 /* 물품코드        */ 
                                    ,@MTR_SUBCD              /* 물품부코드      */ 
                                    ,@PUTIN_DTE              /* 일자            */ 
                                    ,@QTY                    /* 입고수량        */ 
                                    ,0                       /* 불출수량        */ 
                                    ,0                       /* 반납입고수량    */ 
                                    ,0                       /* 반납불출수량    */ 
                                    ,0                       /* 재고조정수량    */ 
                                    ,0                       /* 불량수량        */ 
                                    ,0                       /* OCS사용량       */ 
                                    ,'Y'                     /* 삭제여부        */ 
                                    ,@sMsg output            /* MSG처리         */ 
      If @RET_STATUS <> 0
      Begin
         ROLLBACK TRIGGER WITH RAISERROR 20200 @sMsg
      End
      
      fetch curGEUSDIDT into  @PUTIN_CLS ,
                              @DEPT_CD   ,
                              @YR        ,
                              @SEQ       ,
                              @LINE_NO   ,
                              @ASSET_CLS ,
                              @MTR_CD    ,
                              @MTR_SUBCD ,
                              @QTY       ,
                              @DMD_QTY          
      
   end  /*end-while @@sqlstatus = 0 */

   /* Cursor Close */
   close curGEUSDIDT

   /* Cusor Deallocate */
   deallocate cursor curGEUSDIDT      
      
Return
Go

