/*****************************************************************************/
/*  PROJECT 명   :   사용부서   입고 명세                                   */
/*  DB 명        :                                                           */
/*  Procedure ID :                                                           */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  개 발 자     :                                                           */
/*****************************************************************************/
if exists (select 1 from sysobjects where name = 'GEUSDIDT_Change')
   drop trigger GEUSDIDT_Change
go

Create Trigger GEUSDIDT_Change
    On GEUSDIDT
    For insert, update, delete
As


declare @RET_STATUS Int
       ,@sMsg       varchar(300)
       ,@JOB_TYPE   varchar(10)
       ,@DEL_YN     varchar(1)

declare  @PUTIN_CLS        VarChar(01)
        ,@DEPT_CD          Varchar(5)
        ,@YR               Varchar(4)
        ,@SEQ              numeric(05)
        ,@PUTIN_DTE        Varchar(10)
        ,@LINE_NO          numeric(05)
        ,@ASSET_CLS        Varchar(1)
        ,@MTR_CD           Varchar(7)
        ,@MTR_SUBCD        Varchar(3)
        ,@OLD_QTY          numeric(12,2)
        ,@NEW_QTY          numeric(12,2)
        ,@PUTIN_QTY        numeric(12,2)
        ,@BACK_POUT_QTY    numeric(12,2)
        ,@MGT_DEPT         Varchar(5)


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
           ,@PUTIN_CLS         = null
           ,@DEPT_CD           = null
           ,@YR                = null
           ,@SEQ               = 0
           ,@PUTIN_DTE         = null
           ,@LINE_NO           = 0
           ,@ASSET_CLS         = null
           ,@MTR_CD            = null
           ,@MTR_SUBCD         = null
           ,@OLD_QTY           = 0
           ,@NEW_QTY           = 0
           ,@PUTIN_QTY         = 0
           ,@BACK_POUT_QTY     = 0
           ,@MGT_DEPT          = null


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
       declare curGEUSDIDT cursor for
          SELECT  A.PUTIN_CLS                 -- 입고구분
                 ,A.DEPT_CD                   -- 부서코드
                 ,A.YR                        -- 년도
                 ,A.SEQ                       -- 일련번호
                 ,A.LINE_NO                   -- Line
                 ,A.ASSET_CLS                 -- 자산구분
                 ,A.MTR_CD                    -- 물품코드
                 ,A.MTR_SUBCD                 -- 물품부코드
                 ,0                           -- old입고수량(12,2)
                 ,IsNull(A.QTY,0)             -- new입고수량(12,2)
            FROM inserted A
    end
    else if @JOB_TYPE = 'DELETE'
    begin

       declare curGEUSDIDT cursor for
          SELECT  A.PUTIN_CLS                 -- 입고구분
                 ,A.DEPT_CD                   -- 부서코드
                 ,A.YR                        -- 년도
                 ,A.SEQ                       -- 일련번호
                 ,A.LINE_NO                   -- Line
                 ,A.ASSET_CLS                 -- 자산구분
                 ,A.MTR_CD                    -- 물품코드
                 ,A.MTR_SUBCD                 -- 물품부코드
                 ,IsNull(A.QTY,0)             -- old입고수량(12,2)
                 ,0                           -- new입고수량(12,2)
            FROM deleted A

       select @DEL_YN = 'Y'
    end
    else
    begin
       declare curGEUSDIDT cursor for
          SELECT  A.PUTIN_CLS                 -- 입고구분
                 ,A.DEPT_CD                   -- 부서코드
                 ,A.YR                        -- 년도
                 ,A.SEQ                       -- 일련번호
                 ,A.LINE_NO                   -- Line
                 ,A.ASSET_CLS                 -- 자산구분
                 ,A.MTR_CD                    -- 물품코드
                 ,A.MTR_SUBCD                 -- 물품부코드
                 ,IsNull(B.QTY,0) *-1         -- old입고수량(12,2)
                 ,IsNull(A.QTY,0)             -- new입고수량(12,2)
            FROM inserted A, deleted B
           WHERE A.PUTIN_CLS  = B.PUTIN_CLS
             AND A.DEPT_CD    = B.DEPT_CD
             AND A.YR         = B.YR
             AND A.SEQ        = B.SEQ
             AND A.LINE_NO    = B.LINE_NO

    end

   open curGEUSDIDT
   fetch curGEUSDIDT into  @PUTIN_CLS
                          ,@DEPT_CD
                          ,@YR
                          ,@SEQ
                          ,@LINE_NO
                          ,@ASSET_CLS
                          ,@MTR_CD
                          ,@MTR_SUBCD
                          ,@OLD_QTY
                          ,@NEW_QTY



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

       If @@ERROR <> 0
       Begin

           select @sMsg = '물품정보 관리부서 조회 오류  발생.[' ||convert(varchar, @@ERROR)||']'
           ROLLBACK TRIGGER WITH RAISERROR 20010 @sMsg
       End




      --사용부서 재고원장 존재할경우-start
      If exists (Select 1
                      From GEUSDSTT
                     Where USE_DEPT_CD  = @DEPT_CD
                   --  And MANA_DEPT_CD = @MGT_DEPT
                       And ASSET_CLS    =  @ASSET_CLS
                       And MTR_CD       = @MTR_CD
                       And MTR_SUBCD    = @MTR_SUBCD )
      Begin
         -- 2005-01-08 입고공통에 존재하지 않을경우 error리턴
         select @PUTIN_DTE = PUTIN_DTE
           From GEUSDICT
          Where PUTIN_CLS= @PUTIN_CLS
            And DEPT_CD  = @DEPT_CD
            And YR       = @YR
            And SEQ      = @SEQ


         If @@ERROR <> 0
         Begin

             select @sMsg = '입고공통 조회 오류  발생.[' ||convert(varchar, @@ERROR)||']'
             ROLLBACK TRIGGER WITH RAISERROR 20010 @sMsg
         End



         if rtrim(@PUTIN_DTE) is null
         begin
            ROLLBACK TRIGGER WITH RAISERROR 20010 '입고공통(GEUSDICT)정보가 없습니다.'
         end


         select @PUTIN_QTY      = ( case when @PUTIN_CLS='C' then 0 else Isnull(@OLD_QTY,0) + Isnull(@NEW_QTY,0) end)
               ,@BACK_POUT_QTY  = ( case when @PUTIN_CLS='C' then Isnull(@OLD_QTY,0) + Isnull(@NEW_QTY,0) else 0 end)


         --------------------------------------------------------------------
         --  품목별 일통계테이블 수정 프로시져 호출
         --  입고일부터 다음 재고조정일까지 현재고량 
         --------------------------------------------------------------------

         Exec @RET_STATUS = SETGEUSDLDT   @DEPT_CD                /* 사용부서        */                               
                                         ,@MGT_DEPT               /* 관리부서        */                               
                                         ,@ASSET_CLS              /* 자산구분        */                               
                                         ,@MTR_CD                 /* 물품코드        */                               
                                         ,@MTR_SUBCD              /* 물품부코드      */                               
                                         ,@PUTIN_DTE              /* 일자            */                               
                                         ,@PUTIN_QTY              /* 입고수량        */                               
                                         ,0                       /* 불출수량        */                               
                                         ,0                       /* 반납입고수량    */                               
                                         ,@BACK_POUT_QTY          /* 반납불출수량    */                               
                                         ,0                       /* 재고조정수량    */                               
                                         ,0                       /* 불량수량        */                               
                                         ,0                       /* OCS사용량       */                               
                                         ,@DEL_YN                 /* 삭제여부        */                               
                                         ,@sMsg output            /* MSG처리         */                               
         If @RET_STATUS <> 0
         Begin

            ROLLBACK TRIGGER WITH RAISERROR 20200 @sMsg
         End
      end
      --사용부서 재고원장 존재할경우-end




      fetch curGEUSDIDT into  @PUTIN_CLS
                             ,@DEPT_CD
                             ,@YR
                             ,@SEQ
                             ,@LINE_NO
                             ,@ASSET_CLS
                             ,@MTR_CD
                             ,@MTR_SUBCD
                             ,@OLD_QTY
                             ,@NEW_QTY



   end  /*end-while @@sqlstatus = 0 */

   /* Cursor Close */
   close curGEUSDIDT

   /* Cusor Deallocate */
   deallocate cursor curGEUSDIDT



   Return
Go
----------------------------------------------------------------------------------------

----------------------------------------------------------------------------------------

