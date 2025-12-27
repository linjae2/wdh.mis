/*****************************************************************************/
/*  PROJECT 명   :   사용부서    불출                                        */
/*  DB 명        :                                                           */
/*  Procedure ID :                                                           */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  개 발 자     :                                                           */
/*****************************************************************************/
if exists (select 1 from sysobjects where name = 'GEUSDODT_Change')
   drop trigger GEUSDODT_Change
go

Create Trigger GEUSDODT_Change
    On GEUSDODT
    For insert, update, delete
As


declare @RET_STATUS Int
       ,@sMsg       varchar(300)
       ,@JOB_TYPE   varchar(10)
       ,@DEL_YN     varchar(1)

declare  @TOUT_CLS         VarChar(01)
        ,@DEPT_CD          Varchar(5)
        ,@YR               Varchar(4)
        ,@SEQ              numeric(05)
        ,@TOUT_DTE         Varchar(10)
        ,@LINE_NO          numeric(05)
        ,@ASSET_CLS        Varchar(1)
        ,@MTR_CD           Varchar(7)
        ,@MTR_SUBCD        Varchar(3)
        ,@OLD_QTY          numeric(12,2)
        ,@OLD_REAL_STCK    numeric(12,2)
        ,@NEW_QTY          numeric(12,2)
        ,@NEW_REAL_STCK    numeric(12,2)
        ,@TOUT_QTY         numeric(12,2)
        ,@BACK_PUTIN_QTY   numeric(12,2)
        ,@ADJ_QTY          numeric(12,2)
        ,@BAD_SUM_QTY      numeric(12,2)
        ,@OCS_SUM_QTY      numeric(12,2)
        ,@MGT_DEPT         varchar(5)
        ,@REAL_CALC_YN     Varchar(1)

    -------------------------------------------------------------------------------------------------------
    -- 델파이에서 트리거 에러 메세지처리오류때문에 빈쿼리 하나를 select한다..                            --
    -------------------------------------------------------------------------------------------------------
    SELECT @sMsg = ACCT_CD
      FROM GCCACCTT
     WHERE ACCT_CD = '00000'

    SELECT  @RET_STATUS        = 0
           ,@sMsg              = null
           ,@JOB_TYPE          = 'UPDATE'
           ,@DEL_YN            = 'N'
           ,@TOUT_CLS          = null
           ,@DEPT_CD           = null
           ,@YR                = null
           ,@SEQ               = 0
           ,@TOUT_DTE          = null
           ,@LINE_NO           = 0
           ,@ASSET_CLS         = null
           ,@MTR_CD            = null
           ,@MTR_SUBCD         = null
           ,@OLD_QTY           = 0
           ,@OLD_REAL_STCK     = 0
           ,@NEW_QTY           = 0
           ,@NEW_REAL_STCK     = 0
           ,@TOUT_QTY          = 0
           ,@BACK_PUTIN_QTY    = 0
           ,@ADJ_QTY           = 0
           ,@BAD_SUM_QTY       = 0
           ,@OCS_SUM_QTY       = 0
           ,@MGT_DEPT          = null
           ,@REAL_CALC_YN      = 'N'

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
       declare curGEUSDODT cursor for
          SELECT  A.TOUT_CLS                 -- 불출구분
                 ,A.DEPT_CD                   -- 부서코드
                 ,A.YR                        -- 년도
                 ,A.SEQ                       -- 일련번호
                 ,A.LINE_NO                   -- Line
                 ,A.ASSET_CLS                 -- 자산구분
                 ,A.MTR_CD                    -- 물품코드
                 ,A.MTR_SUBCD                 -- 물품부코드
                 ,0                           -- old불출수량(12,2)
                 ,0                           -- old실재고수량
                 ,IsNull(A.QTY,0)             -- new불출수량(12,2)
                 ,IsNull(A.REAL_STCK,0)       -- new실재고수량
            FROM inserted A
    end
    else if @JOB_TYPE = 'DELETE'
    begin

       declare curGEUSDODT cursor for
          SELECT  A.TOUT_CLS                 -- 불출구분
                 ,A.DEPT_CD                   -- 부서코드
                 ,A.YR                        -- 년도
                 ,A.SEQ                       -- 일련번호
                 ,A.LINE_NO                   -- Line
                 ,A.ASSET_CLS                 -- 자산구분
                 ,A.MTR_CD                    -- 물품코드
                 ,A.MTR_SUBCD                 -- 물품부코드
                 ,IsNull(A.QTY,0)             -- old불출수량(12,2)
                 ,IsNull(A.REAL_STCK,0)       -- old실재고수량
                 ,0                           -- new불출수량(12,2)
                 ,0                           -- new실재고수량

            FROM deleted A

       select @DEL_YN = 'Y'
    end
    else
    begin
       declare curGEUSDODT cursor for
          SELECT  A.TOUT_CLS                 -- 불출구분
                 ,A.DEPT_CD                   -- 부서코드
                 ,A.YR                        -- 년도
                 ,A.SEQ                       -- 일련번호
                 ,A.LINE_NO                   -- Line
                 ,A.ASSET_CLS                 -- 자산구분
                 ,A.MTR_CD                    -- 물품코드
                 ,A.MTR_SUBCD                 -- 물품부코드
                 ,IsNull(B.QTY,0) *-1         -- old불출수량(12,2)
                 ,IsNull(B.REAL_STCK,0)       -- old실재고수량
                 ,IsNull(A.QTY,0)             -- new불출수량(12,2)
                 ,IsNull(A.REAL_STCK,0)       -- new실재고수량
            FROM inserted A, deleted B
           WHERE A.TOUT_CLS  = B.TOUT_CLS
             AND A.DEPT_CD    = B.DEPT_CD
             AND A.YR         = B.YR
             AND A.SEQ        = B.SEQ
             AND A.LINE_NO    = B.LINE_NO

    end

   open curGEUSDODT
   fetch curGEUSDODT into  @TOUT_CLS
                          ,@DEPT_CD
                          ,@YR
                          ,@SEQ
                          ,@LINE_NO
                          ,@ASSET_CLS
                          ,@MTR_CD
                          ,@MTR_SUBCD
                          ,@OLD_QTY
                          ,@OLD_REAL_STCK
                          ,@NEW_QTY
                          ,@NEW_REAL_STCK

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
   
      --사용부서 재고원장 존재할경우-start
      If exists (Select 1 
                      From GEUSDSTT
                     Where USE_DEPT_CD  = @DEPT_CD
                   --  And MANA_DEPT_CD = @MGT_DEPT  
                       And ASSET_CLS    =  @ASSET_CLS
                       And MTR_CD       = @MTR_CD 
                       And MTR_SUBCD    = @MTR_SUBCD )
      Begin  
   
         -- 2005-01-08 불출공통에 존재하지 않을경우 error리턴
         select @TOUT_DTE = TOUT_DTE
               ,@REAL_CALC_YN = REAL_CALC_YN
           From GEUSDOCT
          Where TOUT_CLS= @TOUT_CLS
            And DEPT_CD  = @DEPT_CD
            And YR       = @YR
            And SEQ      = @SEQ
   
         if rtrim(@TOUT_DTE) is null
         begin
            ROLLBACK TRIGGER WITH RAISERROR 20010 '불출공통(GEUSDICT)정보가 없습니다.'
         end
   
   
         if @REAL_CALC_YN = 'Y'
         begin
            set @ADJ_QTY = Isnull(@OLD_QTY,0) + Isnull(@NEW_QTY,0)
         end
         else
         begin
            select @TOUT_QTY        = ( case when @TOUT_CLS='C' then 0 else Isnull(@OLD_QTY,0) + Isnull(@NEW_QTY,0) end)
                  ,@BACK_PUTIN_QTY  = ( case when @TOUT_CLS='C' then Isnull(@OLD_QTY,0) + Isnull(@NEW_QTY,0) else 0 end)
         end
   
   
   
         if @REAL_CALC_YN = 'Y'   --실재고조정
         Begin
   
             --SETGEUSDLDT 프로시져내에서 당일 재고조정 불출명세 수량 변경
             --불출 트리거 내에서 호출시에는  불출트리거를 재귀호출한다.
             --따라서 재귀호출에 의한 트리거 구동일경우는 처리되지 않도록 한다.
   
             if (@OLD_REAL_STCK <> @NEW_REAL_STCK)
             begin
                -----------------------------------------------------------------------
                -- 일자의 일통계 정보에 재고수량을 실재고수량으로 수정
                -----------------------------------------------------------------------
                Update GEUSDLDT
                   Set B_M_STCK_QTY   = (case when @JOB_TYPE = 'DELETE' then @OLD_REAL_STCK + @OLD_QTY
                                              else @NEW_REAL_STCK
                                          end )
                 Where USE_DEPT_CD    = @DEPT_CD
                   AND ASSET_CLS      = @ASSET_CLS
                   And MTR_CD         = @MTR_CD
                   And MTR_SUBCD      = @MTR_SUBCD
                   And DTE            = @TOUT_DTE
                If @@ERROR <> 0
                Begin
                   ROLLBACK TRIGGER WITH RAISERROR 20900 'Update GEUSDLDT Error 발생.'
                End
             end
             else
             begin
                return
             end
         end
   
   
   
         Exec @RET_STATUS = SETGEUSDLDT @DEPT_CD               /* 사용부서        */
                                       ,@MGT_DEPT              /* 관리부서        */
                                       ,@ASSET_CLS             /* 자산구분        */
                                       ,@MTR_CD                /* 물품코드        */
                                       ,@MTR_SUBCD             /* 물품부코드      */
                                       ,@TOUT_DTE              /* 일자            */
                                       ,0                      /* 입고수량        */
                                       ,@TOUT_QTY              /* 불출수량        */
                                       ,@BACK_PUTIN_QTY        /* 반납입고수량    */
                                       ,0                      /* 반납불출수량    */
                                       ,@ADJ_QTY               /* 재고조정수량    */
                                       ,0                       /* 불량수량        */
                                       ,0                       /* OCS사용량       */
                                       ,@DEL_YN                /* 삭제여부        */
                                       ,@sMsg output           /* MSG처리         */
         If @RET_STATUS <> 0                              
         Begin                                         
                                                       
            ROLLBACK TRIGGER WITH RAISERROR 20200 @sMsg   
         End                                              
   
   
      end   
      --사용부서 재고원장 존재할경우-end
      
      fetch curGEUSDODT into  @TOUT_CLS
                             ,@DEPT_CD
                             ,@YR
                             ,@SEQ
                             ,@LINE_NO
                             ,@ASSET_CLS
                             ,@MTR_CD
                             ,@MTR_SUBCD
                             ,@OLD_QTY
                             ,@OLD_REAL_STCK
                             ,@NEW_QTY
                             ,@NEW_REAL_STCK


   end  /*end-while @@sqlstatus = 0 */

   /* Cursor Close */
   close curGEUSDODT

   /* Cusor Deallocate */
   deallocate cursor curGEUSDODT



   Return
Go
----------------------------------------------------------------------------------------

----------------------------------------------------------------------------------------

