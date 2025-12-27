
/*****************************************************************************/
/*  PROJECT 명   :   사용부서품목별 일통계                                   */
/*  DB 명        :                                                           */
/*  Procedure ID :                                                           */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  개 발 자     :                                                           */
/*****************************************************************************/
If exists (select 1 from sysobjects where name = 'SETGEUSDLDT')
   Drop procedure SETGEUSDLDT
GO


-----------------------------------------------------------------------------------------------
CREATE PROCEDURE SETGEUSDLDT @Dept_cd             VarChar(05),                  /* 사용부서        */
                             @Mana_Dept_cd        VarChar(05),                  /* 관리부서        */
                             @Asset_Cls           VarChar(01),                  /* 자산구분        */
                             @Mtr_Cd              VarChar(07),                  /* 물품코드        */
                             @Mtr_Subcd           VarChar(02),                  /* 물품부코드      */
                             @Ip_Date             VarChar(10),                  /* 일자            */
                             @Putin_Sum_Qty       Float,                        /* 입고수량        */
                             @Tout_Sum_Qty        Float,                        /* 불출수량        */
                             @Back_Putin_Sum_Qty  Float,                        /* 반납입고수량    */
                             @Back_Pout_Sum_Qty   Float,                        /* 반납불출수량    */
                             @Adj_Sum_Qty         Float,                        /* 재고조정수량    */
                             @Bad_Sum_Qty         Float,                        /* 불량수량        */
                             @Ocs_Sum_Qty         Float,                        /* OCS사용량       */
                             @DelYN               VarChar(01),                  /* 삭제여부        */
                             @OutMsg              Varchar(300) output           /* MSG처리         */
AS
----------------------------------------------------------------------------------------------
 Declare @onePM Int,
         @PRE_B_M_STCK_QTY Float,           /*전일재고수량   */
         @NewB_M_STCK_QTY Float,
         @RET_STATUS int ,
         @NextADJ_DTE  varchar(10)          /*이후재고조정 등록일*/
Begin
    Set nocount on

    Select @onePM = 1,
           @PRE_B_M_STCK_QTY = 0,
           @NewB_M_STCK_QTY = 0,
           @RET_STATUS = 0,
           @NextADJ_DTE = null


    ------------------------------------------------------------------------------------------
    If @DelYN = 'Y' Set @onePM = -1    
    Select @NewB_M_STCK_QTY = (isnull(@Putin_Sum_Qty     ,0) - 
                               isnull(@Tout_Sum_Qty      ,0) + 
                               isnull(@Back_Putin_Sum_Qty,0) -
                               isnull(@Back_Pout_Sum_Qty ,0) - 
                               isnull(@Adj_Sum_Qty       ,0) -
                               isnull(@Bad_Sum_Qty       ,0) -
                               isnull(@Ocs_Sum_Qty       ,0) 
                              ) 
                              * @onePM


    if rtrim(@Ip_Date) is null
    begin
       select @OutMsg = 'SETGEUSDLDT프로시져)일통계일자 오류입니다.'
       return -1
    end


    --------------------------------------------------------------------------------------------------------------------------
    -- 해당일자 이전 일통계의 현재고량 조회
    --------------------------------------------------------------------------------------------------------------------------
    Select @PRE_B_M_STCK_QTY = IsNull(A.B_M_STCK_QTY,0)
      From GEUSDLDT A
     Where A.USE_DEPT_CD  = @Dept_cd
       -- And A.MANA_DEPT_CD = @Mana_Dept_cd
       And A.ASSET_CLS    = @Asset_Cls
       And A.MTR_CD       = @Mtr_Cd
       And A.MTR_SUBCD    = @Mtr_Subcd
       And A.DTE          = (Select Max(B.DTE)
                               From GEUSDLDT B
                              Where B.USE_DEPT_CD   =  A.USE_DEPT_CD
                                -- And B.MANA_DEPT_CD  =  A.MANA_DEPT_CD
                                And B.ASSET_CLS     =  A.ASSET_CLS
                                And B.MTR_CD        =  A.MTR_CD
                                And B.MTR_SUBCD     =  A.MTR_SUBCD
                                And B.DTE          <  @Ip_Date   )

    If @@ERROR <> 0
    Begin
        --Print 'Update GEUSDLDT Error 발생.'
        select @OutMsg = 'SETGEUSDLDT프로시져) 해당일자 이전 일통계의 현재고량 조회 수정 오류  발생.[' ||convert(varchar, @@ERROR)||']'
        return @@ERROR
    End



    --------------------------------------------------------------------------------------
    -- 해당일자 일통계정보가 존재여부
    --------------------------------------------------------------------------------------
    If exists (select 1
                 from GEUSDLDT
                where USE_DEPT_CD   = @Dept_cd
                  -- And MANA_DEPT_CD  = @Mana_Dept_cd
                  And ASSET_CLS     = @Asset_Cls
                  And MTR_CD        = @Mtr_Cd
                  And MTR_SUBCD     = @Mtr_Subcd
                  And DTE           = @Ip_Date)
    Begin
       -----------------------------------------------------------------------
       -- 자체누적수량필드 변경
       -----------------------------------------------------------------------
       Update GEUSDLDT
          Set PUTIN_SUM_QTY       = IsNull(PUTIN_SUM_QTY,0)     + IsNull(@Putin_Sum_Qty      * @onePM,  0),
              TOUT_SUM_QTY        = IsNull(TOUT_SUM_QTY,0)      + IsNull(@Tout_Sum_Qty       * @onePM,  0),
              BACK_PUTIN_SUM_QTY  = IsNull(BACK_PUTIN_SUM_QTY,0)+ IsNull(@Back_Putin_Sum_Qty * @onePM,  0),
              BACK_POUT_SUM_QTY   = IsNull(BACK_POUT_SUM_QTY,0) + IsNull(@Back_Pout_Sum_Qty  * @onePM,  0),
              ADJ_SUM_QTY         = IsNull(ADJ_SUM_QTY,0)       + IsNull(@Adj_Sum_Qty        * @onePM,  0),
              BAD_SUM_QTY         = IsNull(BAD_SUM_QTY,0)       + IsNull(@Bad_Sum_Qty        * @onePM,  0),
              OCS_SUM_QTY         = IsNull(OCS_SUM_QTY,0)       + IsNull(@Ocs_Sum_Qty        * @onePM,  0)
        Where USE_DEPT_CD = @Dept_cd
          -- And MANA_DEPT_CD= @Mana_Dept_cd
          And ASSET_CLS   = @Asset_Cls
          And MTR_CD      = @Mtr_Cd
          And MTR_SUBCD   = @Mtr_Subcd
          And DTE         = @Ip_Date
       If @@ERROR <> 0
       Begin          
          select @OutMsg = 'SETGEUSDLDT프로시져) 일통계 자체누적수량필드 수정 오류 발생.'
          return @@ERROR
       End
    end
    else
    Begin

       -----------------------------------------------------------
       ---일통계 정보 생성
       -- 일단 신규등록시는 이전재고로 등록후 아래에서 재수정할것이다.
       -----------------------------------------------------------
       Insert into GEUSDLDT(USE_DEPT_CD
                           ,MANA_DEPT_CD
                           ,ASSET_CLS
                           ,MTR_CD
                           ,MTR_SUBCD
                           ,DTE
                           ,B_M_STCK_QTY
                           ,PUTIN_SUM_QTY
                           ,TOUT_SUM_QTY
                           ,BACK_PUTIN_SUM_QTY
                           ,BACK_POUT_SUM_QTY
                           ,ADJ_SUM_QTY
                           ,BAD_SUM_QTY
                           ,OCS_SUM_QTY)
                   values( @Dept_cd
                          ,@Mana_Dept_cd
                          ,@Asset_Cls
                          ,@Mtr_Cd
                          ,@Mtr_Subcd
                          ,@Ip_Date
                          ,(case when isnull(@Adj_Sum_Qty,0) = 0 then @PRE_B_M_STCK_QTY    
                                 else @PRE_B_M_STCK_QTY + @NewB_M_STCK_QTY
                            end)     
                          ,IsNull(@Putin_Sum_Qty      * @onePM,0)
                          ,IsNull(@Tout_Sum_Qty       * @onePM,0)
                          ,IsNull(@Back_Putin_Sum_Qty * @onePM,0)
                          ,IsNull(@Back_Pout_Sum_Qty  * @onePM,0)
                          ,IsNull(@Adj_Sum_Qty        * @onePM,0)
                          ,IsNull(@Bad_Sum_Qty        * @onePM,0)
                          ,IsNull(@Ocs_Sum_Qty        * @onePM,0)
                          )
       If @@ERROR <> 0
       Begin
          
          select @OutMsg = 'SETGEUSDLDT프로시져) i일통계 정보 생성 오류 발생.'
          return @@ERROR
       End
    End


    --------------------------------------------------------------------------------------
    -- 해당일자 재고조정 불출정보 존재여부
    --------------------------------------------------------------------------------------
    if exists (select 1
                 from GEUSDODT  A, GEUSDOCT B
                Where B.DEPT_CD      = @Dept_cd                  
                  And B.REAL_CALC_YN = 'Y'                   
                  And B.TOUT_DTE     = @Ip_Date
                  And A.TOUT_CLS     = B.TOUT_CLS
                  And A.DEPT_CD      = B.DEPT_CD
                  And A.YR           = B.YR
                  And A.SEQ          = B.SEQ
                  And A.ASSET_CLS    = @Asset_Cls
                  And A.MTR_CD       = @Mtr_Cd
                  And A.MTR_SUBCD    = @Mtr_Subcd
                ) or (IsNull(@Adj_Sum_Qty ,0) <> 0 )
    begin
       -----------------------------------------------------------------------
       -- 재고조정누계수량을 재계산하여 재고조정누계수량을 변경한다.
       -- 재고조정불출정보를 변경한다.
       -----------------------------------------------------------------------
       Exec @RET_STATUS = SETGEUSDLDT_ADJ   @Dept_cd               /* 사용부서        */
                                           ,@Mana_Dept_cd          /* 관리부서        */
                                           ,@Asset_Cls             /* 자산구분        */
                                           ,@Mtr_Cd                /* 물품코드        */
                                           ,@Mtr_Subcd             /* 물품부코드      */
                                           ,@Ip_Date               /* 일자            */
                                           ,@OutMsg output         /* MSG처리         */

       If @RET_STATUS <> 0
       Begin
          return @RET_STATUS
       End
       
       --당일재고조정후 입고/불출작업한 경우는 return
       --당일재고조정등록일경우는 이후재고량에 영향을 끼쳐야 한다.
       if IsNull(@Adj_Sum_Qty ,0) = 0  return 0      
    end
    else
    begin
       -----------------------------------------------------------------------      
       -- 당일 현재고량 변경 
       -----------------------------------------------------------------------
       Update GEUSDLDT
          Set B_M_STCK_QTY   = IsNull(B_M_STCK_QTY,0)      + IsNull(@NewB_M_STCK_QTY,0)
        Where USE_DEPT_CD    = @Dept_cd
        -- And MANA_DEPT_CD   = @Mana_Dept_cd
          And ASSET_CLS      = @Asset_Cls
          And MTR_CD         = @Mtr_Cd
          And MTR_SUBCD      = @Mtr_Subcd
          And DTE            = @Ip_Date
       If @@ERROR <> 0
       Begin          
          select @OutMsg = 'SETGEUSDLDT프로시져) 당일 현재고량 변경 오류 발생.'
          return @@ERROR
       End
    end   

    

    ----------------------------------------------------------       
    --해당일자 이후 최초 재고조정 불출일조회
    ----------------------------------------------------------    
    select @NextADJ_DTE =  min(B.TOUT_DTE)  
      from GEUSDODT  A, GEUSDOCT B
     Where B.DEPT_CD      = @Dept_cd                  
       And B.REAL_CALC_YN = 'Y'                   
       And B.TOUT_DTE     > @Ip_Date
       And A.TOUT_CLS     = B.TOUT_CLS
       And A.DEPT_CD      = B.DEPT_CD
       And A.YR           = B.YR
       And A.SEQ          = B.SEQ
       And A.ASSET_CLS    = @Asset_Cls
       And A.MTR_CD       = @Mtr_Cd
       And A.MTR_SUBCD    = @Mtr_Subcd       
       
    If @@ERROR <> 0
    Begin
        --Print 'Update GEUSDLDT Error 발생.'
        select @OutMsg = 'SETGEUSDLDT프로시져) 해당일자 이후 최초 재고조정 불출일조회 수정 오류  발생.[' ||convert(varchar, @@ERROR)||']'
        return @@ERROR
    End


    ----------------------------------------------------------
    --- 일자이후 최근 조정일 전일까지 현재고량을 수정한다.
    ----------------------------------------------------------
    Update GEUSDLDT set
           B_M_STCK_QTY = IsNull(B_M_STCK_QTY,0) +  @NewB_M_STCK_QTY
     Where USE_DEPT_CD  = @Dept_cd
       -- And MANA_DEPT_CD = @Mana_Dept_cd
       And ASSET_CLS    = @Asset_Cls
       And MTR_CD       = @Mtr_Cd
       And MTR_SUBCD    = @Mtr_Subcd
       And DTE          > @Ip_Date
       And DTE          < isnull(@NextADJ_DTE ,'9999-99-99')

    if @@ERROR <> 0
    Begin
        
       select @OutMsg = 'SETGEUSDLDT프로시져) 일자이후 최근 조정일 전일까지 현재고량을 수정 오류발생.'
       return @@ERROR
    End

    if @NextADJ_DTE is not null
    begin

       -----------------------------------------------------------------------
       -- 이후재고조정 등록일에 일통계와 조정정보 수정
       -- 재고조정누계수량을 재계산하여 재고조정누계수량을 변경한다.
       -- 재고조정불출정보를 변경한다.
       -----------------------------------------------------------------------
       Exec @RET_STATUS = SETGEUSDLDT_ADJ   @Dept_cd               /* 사용부서        */
                                           ,@Mana_Dept_cd          /* 관리부서        */
                                           ,@Asset_Cls             /* 자산구분        */
                                           ,@Mtr_Cd                /* 물품코드        */
                                           ,@Mtr_Subcd             /* 물품부코드      */
                                           ,@NextADJ_DTE           /* 일자            */
                                           ,@OutMsg output         /* MSG처리         */

       If @RET_STATUS <> 0
       Begin
          return @RET_STATUS
       End
    end
    
    

   /*재고원장의 현재고수정*/
    update GEUSDSTT
       set CURR_STCK_QTY   = (select B_M_STCK_QTY
                                from GEUSDLDT
                               where GEUSDSTT.USE_DEPT_CD  = GEUSDLDT.USE_DEPT_CD
                                 and GEUSDSTT.MANA_DEPT_CD = GEUSDLDT.MANA_DEPT_CD
                                 and GEUSDSTT.ASSET_CLS    =  GEUSDLDT.ASSET_CLS
                                 and GEUSDSTT.MTR_CD       =  GEUSDLDT.MTR_CD
                                 and GEUSDSTT.MTR_SUBCD    =  GEUSDLDT.MTR_SUBCD
                              group by USE_DEPT_CD, MANA_DEPT_CD,ASSET_CLS, MTR_CD, MTR_SUBCD
                                having DTE = max(DTE)     )
         
    where USE_DEPT_CD   = @Dept_cd
      -- And MANA_DEPT_CD  = @Mana_Dept_cd
      And ASSET_CLS     = @Asset_Cls
      And MTR_CD        = @Mtr_Cd
      And MTR_SUBCD     = @Mtr_Subcd  

    if @@ERROR <> 0
    Begin
       
       select @OutMsg = 'SETGEUSDLDT프로시져) *재고원장의 현재고, 단가, 재고금액 수정 오류 발생.'
       return @@ERROR
    End    
    

End

Go
