/*************************************************************************/
/*  PROJECT 명   :   자산입출고 수불계산                                 */
/*  DB 명        :                                                       */
/*  Procedure ID :                                                       */
/*  내    용     :                                                       */
/*  개발일자     :                                                       */
/*  개 발 자     :                                                       */
/*                                                                    
/* exec SETMANAGE_STOCK_TEST '22BB', '2005-01-01','2005-01-31','','','',''  */

/*************************************************************************/
If exists (select 1 from sysobjects where name = 'SETMANAGE_STOCK_TEST')
   Drop procedure SETMANAGE_STOCK_TEST
GO

--------------------------------------------------------------------------------------------------------------------------
CREATE PROCEDURE SETMANAGE_STOCK_TEST @MGT_DEPT         VarChar(05)
                                     ,@FROM_DTE         VarChar(10)
                                     ,@TO_DTE           VarChar(10)
                                     ,@FROM_ACCT        VarChar(07)
                                     ,@TO_ACCT          VarChar(07)
                                     ,@FROM_MTR         VarChar(07)
                                     ,@TO_MTR           VarChar(07)
AS

  Declare
         @currET_STATUS int
        ,@sMsg Varchar(100)

  Declare @currASSET_CLS                      varchar(1 )
        , @currMTR_CD                         varchar(7 )
        , @currMTR_SUBCD                      varchar(2 )
        , @currDTE                            varchar(10)
        , @currPUTIN_SUM_QTY                  numeric(12,2)
        , @currBACK_POUT_SUM_QTY              numeric(12,2)
        , @currTOUT_SUM_QTY                   numeric(12,2)
        , @currBACK_PUTIN_SUM_QTY             numeric(12,2)
        , @currADJ_SUM_QTY                    numeric(12,2)
        , @currPUTIN_SUM_MONY                 numeric(16,2)
        , @currBACK_POUT_SUM_MONY             numeric(16,2)
        , @prevB_M_STCK_QTY                   numeric(12,2)
        , @prevB_M_STCK_MONY                  numeric(16,2)
        , @prevAVE_PRC                        numeric(19,5)
        , @currB_M_STCK_QTY                   numeric(16,2)
        , @currB_M_STCK_MONY                  numeric(16,2)
        , @currAVE_PRC                        numeric(19,5)
        , @currTOUT_SUM_MONY                  numeric(16,2)
        , @currBACK_PUTIN_SUM_MONY            numeric(16,2)
        , @currADJ_SUM_MONY                   numeric(16,2)


   create table #GEMTINOUT
              ( ASSET_CLS                   varchar(1 )
              , MTR_CD                      varchar(7 )
              , MTR_SUBCD                   varchar(2 )
              , DTE                         varchar(10)
              , PUTIN_SUM_QTY               numeric(12,2) null
              , BACK_POUT_SUM_QTY           numeric(12,2) null
              , TOUT_SUM_QTY                numeric(12,2) null
              , BACK_PUTIN_SUM_QTY          numeric(12,2) null
              , ADJ_SUM_QTY                 numeric(12,2) null
              , PUTIN_SUM_MONY              numeric(16,2) null
              , BACK_POUT_SUM_MONY          numeric(16,2) null )





Begin


   set nocount on

   -------------------------------------------------------------------------------------------------------
   -- 델파이에서 트리거 에러 메세지처리오류때문에 빈쿼리 하나를 select한다..                            --
   -------------------------------------------------------------------------------------------------------
   select @sMsg = ACCT_CD
     from GCCACCTT
    where ACCT_CD = '00000'

   select @currASSET_CLS                      = null
        , @currMTR_CD                         = null
        , @currMTR_SUBCD                      = null
        , @currDTE                            = null
        , @currPUTIN_SUM_QTY                  = 0.0
        , @currBACK_POUT_SUM_QTY              = 0.0
        , @currTOUT_SUM_QTY                   = 0.0
        , @currBACK_PUTIN_SUM_QTY             = 0.0
        , @currADJ_SUM_QTY                    = 0.0
        , @currPUTIN_SUM_MONY                 = 0.0
        , @currBACK_POUT_SUM_MONY             = 0.0
        , @prevB_M_STCK_QTY                   = 0.0
        , @prevB_M_STCK_MONY                  = 0.0
        , @prevAVE_PRC                        = 0.0
        , @currB_M_STCK_QTY                   = 0.0
        , @currB_M_STCK_MONY                  = 0.0
        , @currAVE_PRC                        = 0.0
        , @currTOUT_SUM_MONY                  = 0.0
        , @currBACK_PUTIN_SUM_MONY            = 0.0
        , @currADJ_SUM_MONY                   = 0.0


   select @sMsg = 'before insert #GEMTINOUT ==>' || convert(varchar, getdate(),116)
   print @sMsg

   insert into #GEMTINOUT
        select ASSET_CLS                           ASSET_CLS
              ,MTR_CD                              MTR_CD
              ,MTR_SUBCD                           MTR_SUBCD
              ,DTE                                 DTE
              ,sum(PUTIN_SUM_QTY        )          PUTIN_SUM_QTY
              ,sum(BACK_POUT_SUM_QTY    )          BACK_POUT_SUM_QTY
              ,sum(TOUT_SUM_QTY         )          TOUT_SUM_QTY
              ,sum(BACK_PUTIN_SUM_QTY   )          BACK_PUTIN_SUM_QTY
              ,sum(ADJ_SUM_QTY          )          ADJ_SUM_QTY
              ,sum(PUTIN_SUM_MONY       )          PUTIN_SUM_MONY
              ,sum(BACK_POUT_SUM_MONY   )          BACK_POUT_SUM_MONY
          from (
                 /*일출고내역조회*/
          SELECT   A.PUTIN_DTE                                                           DTE
                  ,B.ASSET_CLS                                                           ASSET_CLS
                  ,B.MTR_CD                                                              MTR_CD
                  ,B.MTR_SUBCD                                                           MTR_SUBCD
                  ,(case when A.PUTIN_CLS = 'A' then B.QTY else 0 end)                   PUTIN_SUM_QTY
                  ,(case when A.PUTIN_CLS = 'C' then B.QTY else 0 end)                   BACK_POUT_SUM_QTY
                  , 0                                                                    TOUT_SUM_QTY
                  , 0                                                                    BACK_PUTIN_SUM_QTY
                  , 0                                                                    ADJ_SUM_QTY
                  ,(case when A.PUTIN_CLS = 'A' then B.PUTIN_MONY else 0 end)            PUTIN_SUM_MONY
                  ,(case when A.PUTIN_CLS = 'C' then B.PUTIN_MONY else 0 end)            BACK_POUT_SUM_MONY
              FROM GEMDPICT A
                  ,GEMDPIDT B
                  ,GEMTCDIT C
                  
             WHERE A.PUTIN_CLS            = B.PUTIN_CLS
               AND A.DEPT_CD              = B.DEPT_CD
               AND A.YR                   = B.YR
               AND A.SEQ                  = B.SEQ

               AND C.ASSET_CLS            = B.ASSET_CLS
               AND C.MTR_CD               = B.MTR_CD
               AND C.MTR_SUBCD            = B.MTR_SUBCD
               
               AND C.ACCT_CD    BETWEEN isnull(rtrim(@FROM_ACCT ), C.ACCT_CD  )
                                    AND isnull(rtrim(@TO_ACCT   ), C.ACCT_CD  )

               AND A.DEPT_CD              = @MGT_DEPT
               AND B.QTY                 <> 0
               AND B.MTR_CD    BETWEEN isnull(rtrim(@FROM_MTR   ), B.MTR_CD    )
                                   AND isnull(rtrim(@TO_MTR     ), B.MTR_CD    )
               AND A.PUTIN_DTE  BETWEEN isnull(rtrim(@FROM_DTE  ), A.PUTIN_DTE )
                                    AND isnull(rtrim(@TO_DTE    ), A.PUTIN_DTE )
         union all
          SELECT    A.TOUT_DTE                                                           DTE
                  ,B.ASSET_CLS                                                           ASSET_CLS
                  ,B.MTR_CD                                                              MTR_CD
                  ,B.MTR_SUBCD                                                           MTR_SUBCD
                  ,0                                                                     PUTIN_SUM_QTY
                  ,0                                                                     BACK_POUT_SUM_QTY
                  ,(case when A.TOUT_CLS not in ('C','D','T') then B.QTY else 0 end)     TOUT_SUM_QTY
                  ,(case when A.TOUT_CLS = 'C' then B.QTY else 0 end)                    BACK_PUTIN_SUM_QTY
                  ,(case when A.TOUT_CLS in ('D','T') then B.QTY else 0 end)             ADJ_SUM_QTY
                  , 0                                                                    PUTIN_SUM_MONY
                  , 0                                                                    BACK_POUT_SUM_MONY
              FROM GEMDPOCT A
                 , GEMDPODT B
                 , GEMTCDIT C
             WHERE A.TOUT_CLS             = B.TOUT_CLS
               AND A.DEPT_CD              = B.DEPT_CD
               AND A.YR                   = B.YR
               AND A.SEQ                  = B.SEQ

               AND C.ASSET_CLS            = B.ASSET_CLS
               AND C.MTR_CD               = B.MTR_CD
               AND C.MTR_SUBCD            = B.MTR_SUBCD
               AND C.ACCT_CD    BETWEEN isnull(rtrim(@FROM_ACCT ), C.ACCT_CD  )
                                    AND isnull(rtrim(@TO_ACCT   ), C.ACCT_CD  )

               AND A.DEPT_CD              = @MGT_DEPT
               AND B.QTY                 <> 0
               AND B.MTR_CD    BETWEEN isnull(rtrim(@FROM_MTR   ), B.MTR_CD    )
                                   AND isnull(rtrim(@TO_MTR     ), B.MTR_CD    )
               AND A.TOUT_DTE  BETWEEN isnull(rtrim(@FROM_DTE   ), A.TOUT_DTE  )
                                   AND isnull(rtrim(@TO_DTE     ), A.TOUT_DTE  )
        )  KK
        group by  ASSET_CLS
                , MTR_CD
                , MTR_SUBCD
                , DTE

   If @@ERROR <> 0
   Begin
      Rollback transaction
      raiserror 99999  'SETMANAGE_MTRCD프로시져) insert  #GEMTINOUT Error 발생.'
      return @@ERROR
   End

   select @sMsg = 'after insert #GEMTINOUT ==>' || convert(varchar, getdate(),116)
   print @sMsg



   delete
     from GEMTSTDT_TEST
    where DTE   between  @FROM_DTE
                    and  @TO_DTE
      and DTE Not like '%00'
      and DTE > '2004-09-00'    /*개원일이 2004-09-01이라서 이전재고를 09-00로 설정해놓은 상태임.*/
      and ASSET_CLS = '1'
      and exists ( select 1
                     from GEMTINIT  A
                    where A.MGT_DEPT  = @MGT_DEPT
                      and A.INIT_YM  between substring(@FROM_DTE,1,7)
                                       and substring(@TO_DTE  ,1,7)
                      and A.MTR_CD   between isnull(rtrim(@FROM_MTR),A.MTR_CD)
                                       and isnull(rtrim(@TO_MTR  ),A.MTR_CD)
                      and A.ASSET_CLS = GEMTSTDT_TEST.ASSET_CLS
                      and A.MTR_CD    = GEMTSTDT_TEST.MTR_CD
                      and A.MTR_SUBCD = GEMTSTDT_TEST.MTR_SUBCD
                          )
      and exists (select 1
                    from GEMTCDIT B
                   where B.ASSET_CLS = GEMTSTDT_TEST.ASSET_CLS
                     and B.MTR_CD    = GEMTSTDT_TEST.MTR_CD
                     and B.MTR_SUBCD = GEMTSTDT_TEST.MTR_SUBCD
                     and B.ACCT_CD   between isnull(rtrim(@FROM_ACCT),B.ACCT_CD)
                                         and isnull(rtrim(@TO_ACCT  ),B.ACCT_CD)     )

   If @@ERROR <> 0
   Begin
      Rollback transaction
      raiserror 99999  'SETMANAGE_MTRCD프로시져) Delete GEMTSTDT Error 발생.'
      return @@ERROR
   End
    select @sMsg = 'after  Delete GEMTSTDT ==>' || convert(varchar, getdate(),116)
    print @sMsg



   delete
     from GEMAVPRT_TEST
    where OCC_DTE   between  @FROM_DTE
                        and  @TO_DTE
      and OCC_DTE Not like '%00'
      and OCC_DTE > '2004-09-00'    /*개원일이 2004-09-01이라서 이전재고를 09-00로 설정해놓은 상태임.*/
      and ASSET_CLS = '1'
     and exists ( select 1
                     from GEMTINIT  A
                    where A.MGT_DEPT  = @MGT_DEPT
                      and A.INIT_YM  between substring(@FROM_DTE,1,7)
                                       and substring(@TO_DTE  ,1,7)
                      and A.MTR_CD   between isnull(rtrim(@FROM_MTR),A.MTR_CD)
                                       and isnull(rtrim(@TO_MTR  ),A.MTR_CD)
                      and A.ASSET_CLS = GEMAVPRT_TEST.ASSET_CLS
                      and A.MTR_CD    = GEMAVPRT_TEST.MTR_CD
                      and A.MTR_SUBCD = GEMAVPRT_TEST.MTR_SUBCD
                          )
      and exists (select 1
                    from GEMTCDIT B
                   where B.ASSET_CLS = GEMAVPRT_TEST.ASSET_CLS
                     and B.MTR_CD    = GEMAVPRT_TEST.MTR_CD
                     and B.MTR_SUBCD = GEMAVPRT_TEST.MTR_SUBCD
                     and B.ACCT_CD   between isnull(rtrim(@FROM_ACCT),B.ACCT_CD)
                                         and isnull(rtrim(@TO_ACCT  ),B.ACCT_CD)     )

   If @@ERROR <> 0
   Begin
      Rollback transaction
      raiserror 99999  'SETMANAGE_MTRCD프로시져) Delete GEMAVPRT Error 발생.'
      return @@ERROR
   End
   select @sMsg = 'after   Delete GEMAVPRT ==>' || convert(varchar, getdate(),116)
   print @sMsg




   declare curGEMTINOUT  cursor for
          select   ASSET_CLS
                 , MTR_CD
                 , MTR_SUBCD
                 , DTE
                 , PUTIN_SUM_QTY
                 , BACK_POUT_SUM_QTY
                 , TOUT_SUM_QTY
                 , BACK_PUTIN_SUM_QTY
                 , ADJ_SUM_QTY
                 , PUTIN_SUM_MONY
                 , BACK_POUT_SUM_MONY
            from #GEMTINOUT


   Open curGEMTINOUT

   Fetch curGEMTINOUT into   @currASSET_CLS
                           , @currMTR_CD
                           , @currMTR_SUBCD
                           , @currDTE
                           , @currPUTIN_SUM_QTY
                           , @currBACK_POUT_SUM_QTY
                           , @currTOUT_SUM_QTY
                           , @currBACK_PUTIN_SUM_QTY
                           , @currADJ_SUM_QTY
                           , @currPUTIN_SUM_MONY
                           , @currBACK_POUT_SUM_MONY


   while @@sqlstatus = 0
   begin


      set @prevB_M_STCK_MONY = 0
      set @prevB_M_STCK_QTY  = 0
      set @prevAVE_PRC       = 0
      set @currAVE_PRC       = 0

      select @prevB_M_STCK_MONY = B_M_STCK_MONY
            ,@prevB_M_STCK_QTY  = B_M_STCK_QTY
        from GEMTSTDT_TEST
       where ASSET_CLS = @currASSET_CLS
         and MTR_CD    = @currMTR_CD
         and MTR_SUBCD = @currMTR_SUBCD
         and DTE      <  @currDTE
    group by ASSET_CLS, MTR_CD, MTR_SUBCD
      having DTE = MAX(DTE)


      select @prevAVE_PRC  = AVE_PRC
            ,@currAVE_PRC = AVE_PRC
        from GEMAVPRT_TEST
       where ASSET_CLS = @currASSET_CLS
         and MTR_CD    = @currMTR_CD
         and MTR_SUBCD = @currMTR_SUBCD
         and OCC_DTE   <  @currDTE
    group by ASSET_CLS, MTR_CD, MTR_SUBCD
      having OCC_DTE = MAX(OCC_DTE)


     --현재고량 = 전일재고량+입고량-반출량-불출량+반입량-조정량
     set @currB_M_STCK_QTY = @prevB_M_STCK_QTY
                           + @currPUTIN_SUM_QTY
                           - @currBACK_POUT_SUM_QTY
                           - @currTOUT_SUM_QTY
                           + @currBACK_PUTIN_SUM_QTY
                           - @currADJ_SUM_QTY

     if @currPUTIN_SUM_QTY <> 0   --입고수량이 존재할경우 이동평균단가 재계산
     begin
        --당일 이동평균단가(소수다섯자리이하절사) = (전일재고금액+입고금액)/(전일재고량+입고량)
        select @currAVE_PRC =convert(numeric(19,5), (@prevB_M_STCK_MONY + @currPUTIN_SUM_MONY) / (@prevB_M_STCK_QTY + @currPUTIN_SUM_QTY) )
     end

     set @currBACK_POUT_SUM_MONY   = round(@currBACK_POUT_SUM_QTY    * @currAVE_PRC, 0)
     set @currTOUT_SUM_MONY        = round(@currTOUT_SUM_QTY         * @currAVE_PRC, 0)
     set @currBACK_PUTIN_SUM_MONY  = round(@currBACK_PUTIN_SUM_QTY   * @currAVE_PRC, 0)
     set @currADJ_SUM_MONY         = round(@currADJ_SUM_QTY          * @currAVE_PRC, 0)




     set @currB_M_STCK_MONY = @prevB_M_STCK_MONY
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



     insert into GEMTSTDT_TEST ( ASSET_CLS
                               , MTR_CD
                               , MTR_SUBCD
                               , DTE
                               , B_M_STCK_QTY
                               , B_M_STCK_MONY
                               , PUTIN_SUM_QTY
                               , TOUT_SUM_QTY
                               , BACK_PUTIN_SUM_QTY
                               , BACK_POUT_SUM_QTY
                               , ADJ_SUM_QTY
                               , PUTIN_SUM_MONY
                               , TOUT_SUM_MONY
                               , BACK_PUTIN_SUM_MONY
                               , BACK_POUT_SUM_MONY
                               , ADJ_SUM_MONY  )
                    values     ( @currASSET_CLS
                               , @currMTR_CD
                               , @currMTR_SUBCD
                               , @currDTE
                               , @currB_M_STCK_QTY
                               , @currB_M_STCK_MONY
                               , @currPUTIN_SUM_QTY
                               , @currTOUT_SUM_QTY
                               , @currBACK_PUTIN_SUM_QTY
                               , @currBACK_POUT_SUM_QTY
                               , @currADJ_SUM_QTY
                               , @currPUTIN_SUM_MONY
                               , @currTOUT_SUM_MONY
                               , @currBACK_PUTIN_SUM_MONY
                               , @currBACK_POUT_SUM_MONY
                               , @currADJ_SUM_MONY  )

      If @@ERROR <> 0
      Begin
         Rollback transaction
         close curGEMTINOUT
         deallocate cursor curGEMTINOUT
         raiserror 99999  'SETMANAGE_MTRCD프로시져) insert GEMTSTDT Error 발생.'
         return @@ERROR
      End
      select @sMsg = 'after  insert GEMTSTDT  ==>' || convert(varchar, getdate(),116)
      print @sMsg

      insert into GEMAVPRT_TEST ( ASSET_CLS
                                 ,MTR_CD
                                 ,MTR_SUBCD
                                 ,OCC_DTE
                                 ,PRC_CLS
                                 ,T_STCK
                                 ,T_STCK_MONY
                                 ,AVE_PRC         )
                         values ( @currASSET_CLS
                                , @currMTR_CD
                                , @currMTR_SUBCD
                                , @currDTE
                                , (case when @currPUTIN_SUM_QTY > 0 then 'A' else null end)
                                , @currB_M_STCK_QTY
                                , @currB_M_STCK_MONY
                                , @currAVE_PRC )

      If @@ERROR <> 0
      Begin
         Rollback transaction
         close curGEMTINOUT
         deallocate cursor curGEMTINOUT
         raiserror 99999  'SETMANAGE_MTRCD프로시져) Delete GEMAVPRT Error 발생.'
         return @@ERROR
      End
      select @sMsg = 'after  insert GEMAVPRT  ==>' || convert(varchar, getdate(),116)
      print @sMsg



      Fetch curGEMTINOUT into   @currASSET_CLS
                              , @currMTR_CD
                              , @currMTR_SUBCD
                              , @currDTE
                              , @currPUTIN_SUM_QTY
                              , @currBACK_POUT_SUM_QTY
                              , @currTOUT_SUM_QTY
                              , @currBACK_PUTIN_SUM_QTY
                              , @currADJ_SUM_QTY
                              , @currPUTIN_SUM_MONY
                              , @currBACK_POUT_SUM_MONY

   end


   set nocount off

   /* Cursor Close */
   close curGEMTINOUT
   deallocate cursor curGEMTINOUT

   return
end