/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : SETGEMTSTDT_AVEPRC                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Apr 10 2006  4:21PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : SETGEMTSTDT_AVEPRC                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'SETGEMTSTDT_AVEPRC')
begin
    DROP procedure SETGEMTSTDT_AVEPRC
end
go

CREATE PROCEDURE SETGEMTSTDT_AVEPRC @Asset_Cls           VarChar(01),                  /* 자산구분        */
                                    @Mtr_Cd              VarChar(07),                  /* 물품코드        */
     @Mtr_Subcd           VarChar(02),                  /* 물품부코드      */
                                    @Dte                 VarChar(10),                  /* From            */
                                    @OutMsg              Varchar(300) output           /* MSG처리         */
AS
   declare @MTR_NO                   varchar(20),
           @currDTE                  varchar(10),
           @prevB_M_STCK_QTY         Float,           /*전일재고수량    */
           @prevB_M_STCK_MONY        Float,           /*전일재고금액    */
           @currAVE_PRC              Float,           /*이동평균단가    */
           @currPUTIN_SUM_QTY        Float,
           @currBACK_POUT_SUM_QTY    Float,
           @currTOUT_SUM_QTY         Float,
           @currBACK_PUTIN_SUM_QTY   Float,
           @currADJ_SUM_QTY          Float,
           @currPUTIN_SUM_MONY       Float,
           @currTOUT_SUM_MONY        Float,
           @currBACK_PUTIN_SUM_MONY  Float,
           @currBACK_POUT_SUM_MONY   Float,
           @currADJ_SUM_MONY         Float,
           @currB_M_STCK_QTY         Float,
           @currB_M_STCK_MONY        Float,
           @RET_STATUS int




   declare curMTSTDT cursor for
          select DTE
     ,B_M_STCK_QTY
                ,PUTIN_SUM_QTY
                ,BACK_POUT_SUM_QTY
                ,TOUT_SUM_QTY
                ,BACK_PUTIN_SUM_QTY
                ,ADJ_SUM_QTY
                ,PUTIN_SUM_MONY
           from GEMTSTDT
where ASSET_CLS =  @Asset_Cls
            and MTR_CD    =  @Mtr_Cd
            and MTR_SUBCD =  @Mtr_Subcd
            and DTE     >= @Dte


BEGIN

   select   @MTR_NO                   = @Asset_Cls + '-' + @Mtr_Cd + '-' + @Mtr_Subcd
          ,@currDTE                  = null
          , @prevB_M_STCK_QTY           = 0
          , @prevB_M_STCK_MONY          = 0
          , @currAVE_PRC                = 0
          , @currPUTIN_SUM_QTY          = 0
          , @currBACK_POUT_SUM_QTY      = 0
          , @currTOUT_SUM_QTY           = 0
          , @currBACK_PUTIN_SUM_QTY     = 0
          , @currADJ_SUM_QTY            = 0
          , @currPUTIN_SUM_MONY         = 0
          , @currTOUT_SUM_MONY          = 0
          , @currBACK_PUTIN_SUM_MONY    = 0
          , @currBACK_POUT_SUM_MONY     = 0
          , @currADJ_SUM_MONY           = 0
          , @currB_M_STCK_QTY           = 0
          , @currB_M_STCK_MONY          = 0
          , @RET_STATUS                 = 0


   open curMTSTDT

   fetch curMTSTDT into @currDTE
                       ,@currB_M_STCK_QTY
                       ,@currPUTIN_SUM_QTY
                       ,@currBACK_POUT_SUM_QTY
                       ,@currTOUT_SUM_QTY
                       ,@currBACK_PUTIN_SUM_QTY
                       ,@currADJ_SUM_QTY
                       ,@currPUTIN_SUM_MONY



   while @@sqlstatus = 0
   begin
      set @prevB_M_STCK_MONY = 0
      set @prevB_M_STCK_QTY  = 0
      set @currAVE_PRC       = 0


        /*이동평균단가 조회*/
        select @currAVE_PRC  = AVE_PRC
          from GEMAVPRT
         where ASSET_CLS = @Asset_Cls
           and MTR_CD    = @Mtr_Cd
           and MTR_SUBCD = @Mtr_Subcd
           and OCC_DTE   < @currDTE
      group by ASSET_CLS, MTR_CD, MTR_SUBCD
        having OCC_DTE = MAX(OCC_DTE)

        /*전일재고량, 재고액 조회*/
        select @prevB_M_STCK_QTY  = B_M_STCK_QTY
              ,@prevB_M_STCK_MONY = B_M_STCK_MONY
          from GEMTSTDT
         where ASSET_CLS = @Asset_Cls
           and MTR_CD    = @Mtr_Cd
           and MTR_SUBCD = @Mtr_Subcd
           and DTE      < @currDTE
      group by ASSET_CLS, MTR_CD, MTR_SUBCD
        having DTE = MAX(DTE)


       /*당일 입고가 있을경우 이동평균단가 재계산한다. */
       if @currPUTIN_SUM_QTY <> 0
       begin
          --이동평균단가(소수다섯자리이하절사) = (전일재고금액+입고금액)/(전일재고량+입고량)
          if (@prevB_M_STCK_QTY + @currPUTIN_SUM_QTY) > 0
             select @currAVE_PRC= convert(numeric(19,5), (@prevB_M_STCK_MONY + @currPUTIN_SUM_MONY) / (@prevB_M_STCK_QTY + @currPUTIN_SUM_QTY) )
          else
             set @currAVE_PRC = 0
       end

       set @currBACK_POUT_SUM_MONY   = round(@currBACK_POUT_SUM_QTY    * @currAVE_PRC, 0)
       set @currTOUT_SUM_MONY        = round(@currTOUT_SUM_QTY         * @currAVE_PRC, 0)
       set @currBACK_PUTIN_SUM_MONY  = round(@currBACK_PUTIN_SUM_QTY   * @currAVE_PRC, 0)
       set @currADJ_SUM_MONY         = round(@currADJ_SUM_QTY          * @currAVE_PRC, 0)




       set @currB_M_STCK_MONY   = @prevB_M_STCK_MONY
                                + @currPUTIN_SUM_MONY
                                - @currBACK_POUT_SUM_MONY
                                - @currTOUT_SUM_MONY
                                + @currBACK_PUTIN_SUM_MONY
                                - @currADJ_SUM_MONY

       if (@currB_M_STCK_QTY = 0) and (@currB_M_STCK_MONY <> 0)
       begin
          --현재고수량이 0일경우 현재고금액을 0으로 바꿔주고..출고금액에 남은 현재고금액을 더해주다.

          if @currTOUT_SUM_MONY > 0
          begin
             set @currTOUT_SUM_MONY = @currTOUT_SUM_MONY + @currB_M_STCK_MONY

          end
          else if @currBACK_PUTIN_SUM_MONY > 0
    begin
             set @currBACK_PUTIN_SUM_MONY = @currBACK_PUTIN_SUM_MONY + @currB_M_STCK_MONY
          end
          else if @currADJ_SUM_MONY > 0
          begin
             set @currADJ_SUM_MONY  =  @currADJ_SUM_MONY + @currB_M_STCK_MONY
         end

          set @currB_M_STCK_MONY = 0

       end

       /*일통계 금액 수정*/
       update GEMTSTDT
          set TOUT_SUM_MONY         = @currTOUT_SUM_MONY
            , BACK_PUTIN_SUM_MONY   = @currBACK_PUTIN_SUM_MONY
  , BACK_POUT_SUM_MONY    = @currBACK_POUT_SUM_MONY
            , ADJ_SUM_MONY          = @currADJ_SUM_MONY
            , B_M_STCK_MONY         = @currB_M_STCK_MONY
        where ASSET_CLS =  @Asset_Cls
          and MTR_CD    =  @Mtr_Cd
          and MTR_SUBCD =  @Mtr_Subcd
          and DTE       =  @currDTE

       if @@ERROR <> 0
       Begin

          select @OutMsg = 'SETGEMTSTDT_AVEPRC프로시져) ['+@MTR_NO +']'+ @currDTE + ' 일자 일통계 금액 수정시 오류발생'
          return @@ERROR
     End




      /*---------------------------------------------------
         이동평균단가 적용
        --------------------------------------------------*/
      if exists (select 1
                   from GEMAVPRT
                  where ASSET_CLS =  @Asset_Cls
                    and MTR_CD    =  @Mtr_Cd
                    and MTR_SUBCD =  @Mtr_Subcd
                    and OCC_DTE   =  @currDTE    )
      begin

          update GEMAVPRT
             set PRC_CLS           = (case when @currPUTIN_SUM_QTY <> 0 then 'A' else null end)
               , T_STCK            = @currB_M_STCK_QTY
               , T_STCK_MONY       = ABS(@currB_M_STCK_MONY)
               , AVE_PRC           = ABS(@currAVE_PRC)
           where ASSET_CLS =  @Asset_Cls
             and MTR_CD    =  @Mtr_Cd
             and MTR_SUBCD =  @Mtr_Subcd
             and OCC_DTE   =  @currDTE

          if @@ERROR <> 0
          Begin
             select @OutMsg = 'SETGEMTSTDT_AVEPRC프로시져) ['+@MTR_NO +']'+ @currDTE + ' 일자 이동평균단가 수정시 오류발생'
             return @@ERROR
          End

      end
      else
      begin
         insert into GEMAVPRT ( ASSET_CLS
                               ,MTR_CD
                               ,MTR_SUBCD
                               ,OCC_DTE
                               ,PRC_CLS
                               ,T_STCK
                               ,T_STCK_MONY
                               ,AVE_PRC         )
                      values (@Asset_Cls
                              ,@Mtr_Cd
                              ,@Mtr_Subcd
                              ,@currDTE
                              ,(case when @currPUTIN_SUM_QTY <> 0 then 'A' else null end)
  ,@currB_M_STCK_QTY
                              ,@currB_M_STCK_MONY
                              ,@currAVE_PRC        )

          if @@ERROR <> 0
          Begin
             select @OutMsg = 'SETGEMTSTDT_AVEPRC프로시져) ['+@MTR_NO +']'+ @currDTE + ' 일자 이동평균단가 등록시 오류발생'
             return @@ERROR
          End

      end





      fetch curMTSTDT into @currDTE
                          ,@currB_M_STCK_QTY
                          ,@currPUTIN_SUM_QTY
           ,@currBACK_POUT_SUM_QTY
                          ,@currTOUT_SUM_QTY
                          ,@currBACK_PUTIN_SUM_QTY
                          ,@currADJ_SUM_QTY
                          ,@currPUTIN_SUM_MONY
   end
END

