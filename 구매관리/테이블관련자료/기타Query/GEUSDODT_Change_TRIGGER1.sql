DROP TRIGGER GEUSDODT_Change
GO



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
        ,@TOUT_QTY    numeric(12,2)
        ,@BACK_PUTIN_QTY   numeric(12,2)
        ,@ADJ_QTY          numeric(12,2)
        ,@BAD_SUM_QTY      numeric(12,2)
        ,@OCS_SUM_QTY      numeric(12,2)
        ,@MGT_DEPT         varchar(5)
        ,@REAL_CALC_YN     Varchar(1)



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

    /*inserted가없으면 DELETE모드 */
    SELECT @JOB_TYPE = (case when COUNT(1) = 0 then 'DELETE' else 'UPDATE' end)
      FROM inserted

    /*deleted가 없으면 INSERT모드  */
    if @JOB_TYPE <> 'DELETE'
    begin
       SELECT @JOB_TYPE = (case when COUNT(1) = 0 then 'INSERT' else 'UPDATE' end)
         FROM deleted
    end

    if @JOB_TYPE= 'INSERT'
    begin
          SELECT  @DEPT_CD = A.DEPT_CD                   -- 부서코드
                 ,@MTR_CD  = A.MTR_CD         -- 물품코드
            FROM inserted A
    end
    else if @JOB_TYPE = 'DELETE'
    begin
          SELECT  @DEPT_CD = A.DEPT_CD                   -- 부서코드
                 ,@MTR_CD  = A.MTR_CD         -- 물품코드
            FROM deleted A
    end
    else
    begin
          SELECT  @DEPT_CD = A.DEPT_CD                   -- 부서코드
                 ,@MTR_CD  = A.MTR_CD         -- 물품코드
       -- new실재고수량
            FROM inserted A, deleted B
           WHERE A.TOUT_CLS= B.TOUT_CLS
             AND A.DEPT_CD    = B.DEPT_CD
             AND A.YR         = B.YR
             AND A.SEQ        = B.SEQ
             AND A.LINE_NO    = B.LINE_NO
    end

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


         Exec @RET_STATUS = PROC_STOCK_GEUSDLDT  @DEPT_CD
                                               , @TOUT_DTE
                                               , ''
                                               , @MTR_CD
         If @RET_STATUS <> 0
         Begin
            ROLLBACK TRIGGER WITH RAISERROR 20200 @sMsg
         End
      end

   Return


