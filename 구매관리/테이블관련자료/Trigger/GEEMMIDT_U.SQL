/*****************************************************************************/
/*  PROJECT 명   :   비상약품입고                                            */
/*  DB 명        :                                                           */
/*  Procedure ID :                                                           */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  개 발 자     :                                                           */
/*****************************************************************************/
if exists (select 1 from sysobjects where name = 'GEEMMIDT_U')
   drop trigger GEEMMIDT_U
go

Create Trigger GEEMMIDT_U
    On GEEMMIDT
    For Update
As
-------------------------------------------------------------------------------------------------------------
 Declare @Old_Qty Float,
         @New_Qty Float

 Declare @PUTIN_CLS  varchar(01),
         @DEPT_CD varchar(05),
         @YR  varchar(04),
         @SEQ Int,
         @LINE_NO Int,
         @ASSET_CLS varchar(01),
         @MTR_CD  varchar(07),
         @MTR_SUBCD varchar(02),
         @QTY Float,
         @DMD_QTY Float,
         @RET_STATUS Int

 Declare @REQ_DEPT_CD  varchar(05),
         @SUB_DOC_NO varchar(15),
         @TOUT_DTE  varchar(10),
         @MTR_CNT   Int,
         @ID    varchar(05),
         @PUTIN_DTE varchar(10),
         @USER_DATE varchar(10),
         @DMD_CLS varchar(01),
         @DMD_CLS_DEPT_CD varchar(05),
         @DMD_CLS_YR varchar(04),
         @DMD_CLS_SEQ int
         
 Declare @sMsg   varchar(300)
    -------------------------------------------------------------------------------------------------------
    -- 델파이에서 트리거 에러 메세지처리오류때문에 빈쿼리 하나를 select한다..                            --
    -------------------------------------------------------------------------------------------------------        
    SELECT @sMsg = ACCT_CD
      FROM GCCACCTT
     WHERE ACCT_CD = '00000'
         
         

----------------------------------------------------------------------------------------------------------
   Select @Old_Qty = 0,@New_Qty = 0
   Select @PUTIN_CLS = '',@DEPT_CD = '',@YR = '',@SEQ = 0,@LINE_NO = 0 ,@ASSET_CLS = '',@MTR_CD = '',@MTR_SUBCD = '',
          @QTY = 0,@DMD_QTY = 0,@RET_STATUS = 0
   Select @REQ_DEPT_CD = '',@SUB_DOC_NO = '',@TOUT_DTE = '',@MTR_CNT  = 0,@PUTIN_DTE = '',
          @ID    = '',@USER_DATE = '',@DMD_CLS = '',@DMD_CLS_DEPT_CD = '',@DMD_CLS_YR = '',@DMD_CLS_SEQ = 0
   ----------------------------------------------------------------------------------------------------------
   ------- 비상약품입고명세(GEEMMIDT)
   ----------------------------------------------------------------------------------------------------------
   declare curGEEMMIDT cursor for
      SELECT  A.PUTIN_CLS,             -- 입고구분('A')
              A.DEPT_CD,               -- 부서코드
              A.YR,                    -- 년도
              A.SEQ,                   -- SQL
              A.LINE_NO,               -- Line
              A.ASSET_CLS,             --자산구분
              A.MTR_CD,                --물품코드
              A.MTR_SUBCD,             --물품부코드
              IsNull(A.QTY,0)*-1,      -- 수량
              IsNull(A.DMD_QTY,0)*-1,  -- 청구수량
              IsNull(B.QTY,0)
        FROM deleted  A , inserted B
       WHERE A.PUTIN_CLS = B.PUTIN_CLS
         AND A.DEPT_CD   = B.DEPT_CD  
         AND A.YR        = B.YR       
         AND A.SEQ       = B.SEQ      
         AND A.LINE_NO   = B.LINE_NO  
      
   open curGEEMMIDT
   fetch curGEEMMIDT into @PUTIN_CLS ,
                          @DEPT_CD   ,
                          @YR        ,
                          @SEQ       ,
                          @LINE_NO   ,
                          @ASSET_CLS ,
                          @MTR_CD    ,
                          @MTR_SUBCD ,
                          @Old_Qty   ,
                          @DMD_QTY   ,
                          @New_Qty    
                          
   while @@sqlstatus = 0 
   begin      
      ----------------------------------------------------------------------------------------------------------
      -------  비상약품입고공통(GEEMMICT)
      ----------------------------------------------------------------------------------------------------------
      Select @REQ_DEPT_CD = REQ_DEPT_CD,           --부서코드(병동)
             @DMD_CLS     = Left(SUB_DOC_NO,1),    --불출구분
             @DMD_CLS_DEPT_CD= str_replace(Substring(SUB_DOC_NO,2,5),'-',''), --불출부서
             @DMD_CLS_YR  = Substring(SUB_DOC_NO,7,4), --불출년도
             @DMD_CLS_SEQ = Convert(int,IsNull(Substring(SUB_DOC_NO,11,5),'')),-- 불출일련번호
             @PUTIN_DTE   = PUTIN_DTE,   --입고일자
             @MTR_CNT     = MTR_CNT,     --물품건수
             @ID          = ID,
             @USER_DATE   = USER_DATE From GEEMMICT
      Where PUTIN_CLS= @PUTIN_CLS
        And DEPT_CD  = @DEPT_CD
        And YR       = @YR
        And SEQ      = @SEQ
      ----------------------------------------------------------------------------------------------------------
      Select @QTY =  Isnull(@Old_Qty,0) + Isnull(@New_Qty,0)
      ----------------------------------------------------------------------------------------------------------
      --비상약품 재고 GEEMMSTT
      ----------------------------------------------------------------------------------------------------------
      If Not exists(Select 1 From GEEMMSTT
                    Where USE_DEPT_CD = @DEPT_CD
                      And WARD_CD     = @REQ_DEPT_CD And ASSET_CLS =  @ASSET_CLS
                      And MTR_CD = @MTR_CD And MTR_SUBCD = @MTR_SUBCD )
      Begin
      
         ROLLBACK TRIGGER WITH RAISERROR 20100 '사용부서 비상약품 재고테이블(GEEMMSTT)에 자료가 없습니다.' 
      End Else
      Begin
         Update GEEMMSTT set
           CURR_STCK_QTY = CURR_STCK_QTY + ((case when (@PUTIN_CLS='C') then -1 else 1 end) * @QTY )
         Where USE_DEPT_CD = @DEPT_CD
           And WARD_CD     = @REQ_DEPT_CD
           And ASSET_CLS   = @ASSET_CLS
           And MTR_CD      = @MTR_CD
           And MTR_SUBCD   = @MTR_SUBCD
         If @@ERROR <> 0
         Begin
            ROLLBACK TRIGGER WITH RAISERROR 20200 'Update GEUSDSTT Error 발생' 
         End
      End
      ----------------------------------------------------------------------------------------------------------
      --  비상약품품목별월통계   (입고량,불출량,반납입고량,반납출고량,입력구분)
      ----------------------------------------------------------------------------------------------------------
      if @PUTIN_CLS = 'C'
      begin
         Exec @RET_STATUS = SETGEEMMLDT   @DEPT_CD           /*비품관리부서*/
                                        , @REQ_DEPT_CD       /*비품사용부서*/
                                        , @ASSET_CLS         /*자산 구분   */
                                        , @MTR_CD            /*물품 코드   */
                                        , @MTR_SUBCD         /*물품부코드  */
                                        , @PUTIN_DTE         /*일자        */
                                        , 0                  /*입고수량    */
                                        , 0                  /*불출수량    */
                                        , 0                  /*반입수량    */
                                        , @QTY               /*반출수량    */
                                        , 'N'                /*삭제구분    */
                                        , @sMsg output         
      end
      else
      begin
         Exec @RET_STATUS = SETGEEMMLDT   @DEPT_CD           /*비품관리부서*/
                                        , @REQ_DEPT_CD       /*비품사용부서*/
                                        , @ASSET_CLS         /*자산 구분   */
                                        , @MTR_CD            /*물품 코드   */
                                        , @MTR_SUBCD         /*물품부코드  */
                                        , @PUTIN_DTE         /*일자        */
                                        , @QTY               /*입고수량    */
                                        , 0                  /*불출수량    */
                                        , 0                  /*반입수량    */
                                        , 0                  /*반출수량    */
                                        , 'N'                /*삭제구분    */
                                        , @sMsg output
      end
      if @RET_STATUS <> 0
      Begin
      
         ROLLBACK TRIGGER WITH RAISERROR 20300 @sMsg
         
      End
      
      fetch curGEEMMIDT into @PUTIN_CLS ,
                             @DEPT_CD   ,
                             @YR        ,
                             @SEQ       ,
                             @LINE_NO   ,
                             @ASSET_CLS ,
                             @MTR_CD    ,
                             @MTR_SUBCD ,
                             @Old_Qty   ,
                             @DMD_QTY   ,
                             @New_Qty        
      
      
      
   end  /*end-while @@sqlstatus = 0 */

   /* Cursor Close */
   close curGEEMMIDT

   /* Cusor Deallocate */
   deallocate cursor curGEEMMIDT        
      
      
      
      
Return
Go
----------------------------------------------------------------------------------------

----------------------------------------------------------------------------------------

