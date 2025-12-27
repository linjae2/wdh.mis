/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : SETGEMTSTDT                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Apr 27 2006  8:35PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : SETGEMTSTDT                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'SETGEMTSTDT')
begin
    DROP procedure SETGEMTSTDT
end
go
-----------------------------------------------------------------------------------------------
CREATE PROCEDURE SETGEMTSTDT
                             @Asset_Cls           VarChar(01),                  /* 자산구분        */
      @Mtr_Cd              VarChar(07),                  /* 물품코드        */
                             @Mtr_Subcd           VarChar(02),                  /* 물품부코드      */
                             @Ip_Date             VarChar(10),        /* 일자            */
                             @Putin_Sum_Qty       Float,                        /* 입고수량        */
                             @Tout_Sum_Qty        Float,                        /* 불출수량        */
           @Back_Putin_Sum_Qty  Float,                        /* 반납입고수량    */
                             @Back_Pout_Sum_Qty   Float,                        /* 반납불출수량    */
                             @Adj_Sum_Qty         Float,             /* 재고조정수량    */
                             @Putin_Sum_Mony      Float,                        /* 입고금액        */
                             @DelYN               VarChar(01),                  /* 삭제여부        */
                @OutMsg              Varchar(300) output           /* MSG처리         */
AS
----------------------------------------------------------------------------------------------
 Declare @onePM Int,
         @prevB_M_STCK_QTY   Float,   /*전일재고수량    */
         @newB_M_STCK_QTY    Float,
         @RET_STATUS int ,
         @NextADJ_DTE  varchar(10),            /*이후재고조정 등록일*/
         @Temp_01      varchar(01)            /*이후재고조정 등록일*/
Begin
    Set nocount on

    Select @onePM             = 1,
           @prevB_M_STCK_QTY  = 0,
           @newB_M_STCK_QTY   = 0,
           @RET_STATUS        = 0,
           @NextADJ_DTE       = null,
           @Temp_01           = null


    ------------------------------------------------------------------------------------------
    If @DelYN = 'Y' Set @onePM = -1
    Select @newB_M_STCK_QTY = (isnull(@Putin_Sum_Qty     ,0) -
                               isnull(@Tout_Sum_Qty      ,0) +
              isnull(@Back_Putin_Sum_Qty,0) -
                               isnull(@Back_Pout_Sum_Qty ,0) -
                               isnull(@Adj_Sum_Qty       ,0)
                              )
                              * @onePM

    ifrtrim(@Ip_Date) is null
    begin
       select @OutMsg = 'SETGEMTSTDT프로시져)일통계일자 오류입니다.'
       return -1
    end



    ------------------------------------------------------------------------------
    -- 해당일자 이전 일통계의 현재고량 조회
    ------------------------------------------------------------------------------
    Select @prevB_M_STCK_QTY  = IsNull(A.B_M_STCK_QTY,0)
      From GEMTSTDT A
     Where A.ASSET_CLS    = @Asset_Cls
       And A.MTR_CD       = @Mtr_Cd
       And A.MTR_SUBCD    = @Mtr_Subcd
       And A.DTE          = (Select Max(B.DTE)
                               From GEMTSTDT B
                              Where B.ASSET_CLS     =  A.ASSET_CLS
                                And B.MTR_CD =  A.MTR_CD
                                And B.MTR_SUBCD     =  A.MTR_SUBCD
                                And B.DTE          <  @Ip_Date   )
    If @@ERROR <> 0
    Begin
        --Print 'Update GEMTSTDT Error 발생.'
        select @OutMsg = 'SETGEMTSTDT프로시져) 해당일자 이전 일통계의 현재고량 조회 오류  발생.[' ||convert(varchar, @@ERROR)||']'
        return @@ERROR
    End


--     select  @Temp_01 = '0'
--    insert into aa (a1, a2) values ( @Temp_01, null)
    -------------------------------------------------------------------------------
    -- 해당일자 일통계정보가 존재여부
    -------------------------------------------------------------------------------
    If exists (select 1
                 from GEMTSTDT
  where ASSET_CLS     = @Asset_Cls
                  And MTR_CD        = @Mtr_Cd
                  And MTR_SUBCD     = @Mtr_Subcd
                  And DTE           = @Ip_Date)
    Begin
       -----------------------------------------------------------------------
       -- 자체누적수량필드 변경
       -----------------------------------------------------------------------
--       select @Temp_01 = 'U'
--       insert into aa (a1, a2) values ( @Temp_01, null)

       Update GEMTSTDT
   Set PUTIN_SUM_QTY       = IsNull(PUTIN_SUM_QTY,0)     + IsNull(@Putin_Sum_Qty      * @onePM,  0),
              TOUT_SUM_QTY        = IsNull(TOUT_SUM_QTY,0)      + IsNull(@Tout_Sum_Qty       * @onePM,  0),
              BACK_PUTIN_SUM_QTY  = IsNull(BACK_PUTIN_SUM_QTY,0)+ IsNull(@Back_Putin_Sum_Qty * @onePM,  0),
              BACK_POUT_SUM_QTY   = IsNull(BACK_POUT_SUM_QTY,0) + IsNull(@Back_Pout_Sum_Qty  * @onePM,  0),
              ADJ_SUM_QTY         = IsNull(ADJ_SUM_QTY,0)       + IsNull(@Adj_Sum_Qty        * @onePM,  0),
              PUTIN_SUM_MONY      = IsNull(PUTIN_SUM_MONY,0)    + IsNull(@Putin_Sum_Mony     * @onePM,  0)
        Where ASSET_CLS   = @Asset_Cls
          And MTR_CD      = @Mtr_Cd
          And MTR_SUBCD   = @Mtr_Subcd
        And DTE         = @Ip_Date
       If @@ERROR <> 0
       Begin
          --Print 'Update GEMTSTDT Error 발생.'
          select @OutMsg = 'SETGEMTSTDT프로시져) Update GEMTSTDT Error 발생.'
          return @@ERROR
       End
    end
    else
    Begin

       -----------------------------------------------------------
       ---일통계 정보 생성
       -- 일단 신규등록시는 이전재고로 등록후 아래에서 재수정할것이다.
       -----------------------------------------------------------
--       select @Temp_01 = 'I'
--       insert into aa (a1, a2) values ( @Temp_01, null)


       Insert into GEMTSTDT(ASSET_CLS
                           ,MTR_CD
                           ,MTR_SUBCD
                           ,DTE
            ,B_M_STCK_QTY
                           ,PUTIN_SUM_QTY
                           ,TOUT_SUM_QTY
                           ,BACK_PUTIN_SUM_QTY
                           ,BACK_POUT_SUM_QTY
                           ,ADJ_SUM_QTY
                    ,PUTIN_SUM_MONY)
                   values( @Asset_Cls
                          ,@Mtr_Cd
                          ,@Mtr_Subcd
                          ,@Ip_Date
                          ,(case when isnull(@Adj_Sum_Qty,0) = 0 then @prevB_M_STCK_QTY
                                 else @prevB_M_STCK_QTY + @newB_M_STCK_QTY
                            end)
                          ,case when (IsNull(@Putin_Sum_Qty      * @onePM,0)) < 0 then 0 else IsNull(@Putin_Sum_Qty      * @onePM,0) end
                          ,case when (IsNull(@Tout_Sum_Qty       * @onePM,0)) < 0 then 0 else IsNull(@Tout_Sum_Qty       * @onePM,0) end
                          ,case when (IsNull(@Back_Putin_Sum_Qty * @onePM,0)) < 0 then 0 else IsNull(@Back_Putin_Sum_Qty * @onePM,0) end
                          ,case when (IsNull(@Back_Pout_Sum_Qty  * @onePM,0)) < 0 then 0 else IsNull(@Back_Pout_Sum_Qty  * @onePM,0) end
                          ,case when (IsNull(@Adj_Sum_Qty        * @onePM,0)) <0 then 0 else IsNull(@Adj_Sum_Qty        * @onePM,0) end
                          ,case when (IsNull(@Putin_Sum_Mony     * @onePM,0)) < 0 then 0 else IsNull(@Putin_Sum_Mony     * @onePM,0) end
                          )
       If @@ERROR <> 0
 Begin
         -- Print 'Insert GEMTSTDT Error 발생.'
          select @OutMsg = 'SETGEMTSTDT프로시져) insert GEMTSTDT Error 발생.'
          return @@ERROR
       End
    End


    --------------------------------------------------------------------------------------
    -- 해당일자 재고조정 불출정보 존재여부
    --------------------------------------------------------------------------------------
    if exists (select 1
                 from GEMDPODT  A, GEMDPOCT B
                Where B.TOUT_CLS     = 'D'
                  And B.TOUT_DTE     = @Ip_Date
                  And A.TOUT_CLS     = B.TOUT_CLS
                  And A.DEPT_CD      = B.DEPT_CD
                  And A.YR           = B.YR
                  And A.SEQ          =B.SEQ
                  And A.ASSET_CLS    = @Asset_Cls
                  And A.MTR_CD       = @Mtr_Cd
                  And A.MTR_SUBCD    = @Mtr_Subcd
                )  or ( IsNull(@Adj_Sum_Qty ,0) <> 0)
    begin


       -----------------------------------------------------------------------
       -- 재고조정누계수량을 재계산하여 재고조정누계수량을 변경한다.
       -- 재고조정불출정보를 변경한다.
       -----------------------------------------------------------------------
       Exec @RET_STATUS = SETGEMTSTDT_ADJ   @Asset_Cls             /* 자산구분        */
                                           ,@Mtr_Cd                /* 물품코드        */
                                           ,@Mtr_Subcd             /* 물품부코드      */
                                           ,@Ip_Date               /* 일자            */
                                           ,@OutMsg output         /* MSG처리         */

       If @RET_STATUS <> 0
       Begin
          return @RET_STATUS
       End


       --당일재고조정등록일경우는 이후재고량에 영향을 끼쳐야 한다.
       if IsNull(@Adj_Sum_Qty ,0) = 0  return 0
    end
    else
    begin
       -----------------------------------------------------------------------
       -- 당일 현재고량 변경
       -----------------------------------------------------------------------
       Update GEMTSTDT
          Set B_M_STCK_QTY   = IsNull(B_M_STCK_QTY,0)      + IsNull(@newB_M_STCK_QTY,0)
        Where ASSET_CLS      = @Asset_Cls
          And MTR_CD         = @Mtr_Cd
          And MTR_SUBCD      = @Mtr_Subcd
          And DTE            = @Ip_Date
       If @@ERROR <> 0
       Begin
          --Print 'Update GEMTSTDT Error 발생.'
          select @OutMsg = 'SETGEMTSTDT프로시져) Update GEMTSTDT Error 발생.'
          return @@ERROR
       End
    end

    ----------------------------------------------------------
    --해당일자 이후 최초 재고조정 불출일조회
    ----------------------------------------------------------
    select @NextADJ_DTE =  min(B.TOUT_DTE)
      from GEMDPODT  A, GEMDPOCT B
     Where B.TOUT_CLS     = 'D'
       And B.TOUT_DTE     > @Ip_Date
       And A.TOUT_CLS     = B.TOUT_CLS
       And A.DEPT_CD      = B.DEPT_CD
       And A.YR    = B.YR
       And A.SEQ          = B.SEQ
       And A.ASSET_CLS    = @Asset_Cls
       And A.MTR_CD       = @Mtr_Cd
       And A.MTR_SUBCD    = @Mtr_Subcd

    If @@ERROR <> 0
    Begin
        --Print 'Update GEMTSTDT Error 발생.'
        select @OutMsg = 'SETGEMTSTDT프로시져) 해당일자 이후 최초 재고조정 불출일조회 오류  발생.[' ||convert(varchar, @@ERROR)||']'
        return @@ERROR
    End



    ----------------------------------------------------------
    --- 일자이후 최근 조정일 전일까지 현재고량을 수정한다.
    ----------------------------------------------------------
    Update GEMTSTDT set
           B_M_STCK_QTY = IsNull(B_M_STCK_QTY,0) +  @newB_M_STCK_QTY
     Where ASSET_CLS    = @Asset_Cls
       And MTR_CD       =@Mtr_Cd
       And MTR_SUBCD    = @Mtr_Subcd
       And DTE          > @Ip_Date
       And DTE          < isnull(@NextADJ_DTE ,'9999-99-99')

    if @@ERROR <> 0
    Begin
      select @OutMsg = 'SETGEMTSTDT프로시져) 일자이후 최근 조정일 전일까지 현재고량을 수정 오류 발생.'
      return @@ERROR
    End

    if @NextADJ_DTE is not null
    begin

       -----------------------------------------------------------------------
       -- 이후재고조정 등록일에 일통계와 조정정보 수정
       -- 재고조정누계수량을 재계산하여 재고조정누계수량을 변경한다.
       -- 재고조정불출정보를 변경한다.
       -----------------------------------------------------------------------
       Exec @RET_STATUS = SETGEMTSTDT_ADJ   @Asset_Cls             /* 자산구분        */
                                           ,@Mtr_Cd                /* 물품코드        */
                                           ,@Mtr_Subcd             /* 물품부코드      */
                                           ,@NextADJ_DTE     /* 일자            */
                                           ,@OutMsg output         /* MSG처리         */

       If @RET_STATUS <> 0
       Begin
          return @RET_STATUS
       End
    end

    -----------------------------------------------------------------------
    -- 이동평균단가와 일통계금액 수정
    -----------------------------------------------------------------------
    Exec @RET_STATUS = SETGEMTSTDT_AVEPRC @Asset_Cls             /* 자산구분        */
                           ,@Mtr_Cd                /* 물품코드        */
                                         ,@Mtr_Subcd             /* 물품부코드      */
                                         ,@Ip_Date               /* 일자            */
                                    ,@OutMsg output         /* MSG처리         */

    If @RET_STATUS <> 0
    Begin
       return @RET_STATUS
    End


   /*재고원장의 현재고, 단가, 재고금액 수정*/
    update GEMDPSRT
       set CURR_STCK_QTY = (select B_M_STCK_QTY
                                from GEMTSTDT
                               where GEMTSTDT.ASSET_CLS =  GEMDPSRT.ASSET_CLS
                                 and GEMTSTDT.MTR_CD    =  GEMDPSRT.MTR_CD
     and GEMTSTDT.MTR_SUBCD =  GEMDPSRT.MTR_SUBCD
                              group by ASSET_CLS, MTR_CD, MTR_SUBCD
                                having DTE = max(DTE)     )
          ,CURR_STCK_MONY  = (select B_M_STCK_MONY
          from GEMTSTDT
                               where GEMTSTDT.ASSET_CLS =  GEMDPSRT.ASSET_CLS
                                 and GEMTSTDT.MTR_CD    =  GEMDPSRT.MTR_CD
                                 and GEMTSTDT.MTR_SUBCD =  GEMDPSRT.MTR_SUBCD
                              group by ASSET_CLS, MTR_CD, MTR_SUBCD
                                having DTE = max(DTE)     )
          ,PRC             = (select AVE_PRC
                                from GEMAVPRT
   where GEMAVPRT.ASSET_CLS =  GEMDPSRT.ASSET_CLS
                                 and GEMAVPRT.MTR_CD    =  GEMDPSRT.MTR_CD
                                 and GEMAVPRT.MTR_SUBCD =  GEMDPSRT.MTR_SUBCD
                              group by ASSET_CLS, MTR_CD, MTR_SUBCD
                                having OCC_DTE = max(OCC_DTE)     )
  where ASSET_CLS =  @Asset_Cls
    and MTR_CD    =  @Mtr_Cd
    and MTR_SUBCD =  @Mtr_Subcd
    If @@ERROR <> 0
    Begin
        --Print 'Update GEMTSTDT Error 발생.'
        select @OutMsg = 'SETGEMTSTDT프로시져) 재고원장의 현재고, 단가, 재고금액 수정 오류  발생.[' ||convert(varchar, @@ERROR)||']'
        return @@ERROR
    End



End

