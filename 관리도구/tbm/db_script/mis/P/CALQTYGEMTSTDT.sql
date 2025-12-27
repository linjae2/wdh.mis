/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : CALQTYGEMTSTDT                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Sep  8 2005  8:48PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : CALQTYGEMTSTDT                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'CALQTYGEMTSTDT')
begin
    DROP procedure CALQTYGEMTSTDT
end
go

--
--CREATE PROCEDURES
--
--drop procedure CALQTYGEMTSTDT
 
-----------------------
---물품재고현황월통계 (자산구분,물품코드,물품부코드,입고일자,재고금액,입고수량,출고수량,반입수량,반출수량,조정수량,입고금액,구분)
--------------------------------------------------------------------------------------------------------------------------
CREATE PROCEDURE CALQTYGEMTSTDT @Asset_Cls VarChar(01),@Mtr_Cd VarChar(07),@Mtr_Subcd VarChar(02),@Ip_Date VarChar(10),@BmStck_Mony float,@Putin_SumQty float,
         @Tout_SumQty float,@Back_Putin_SumQty float,@Back_Pout_SumQty float,@Adj_SumQty float,@Putin_Summony float,@DelYn VarChar(01), @OutMsg Varchar(300) output
AS
--------------------------------------------------------------------------------------------------------------------------
 Declare @NewStck_Qty Float,
         @BmStck_Qty  Float,
         @OnePm  Int
 
Begin
    Set nocount on
 
    Select @NewStck_Qty = 0,@BmStck_Qty  = 0,@OnePm = 1
 
    --------------------------------------------------------------------------------------------------------------------------
    If @DelYn = 'Y'  Set @OnePm = -1
    Set @NewStck_Qty= (@Putin_SumQty - @Tout_SumQty + @Back_Putin_SumQty - @Back_Pout_SumQty - @Adj_SumQty) * @OnePm
    --------------------------------------------------------------------------------------------------------------------------
    ------ 물품재고현황월통계(GEMTSTDT)
    --------------------------------------------------------------------------------------------------------------------------
    If Not exists(Select 1 From GEMTSTDT
                  Where ASSET_CLS = @Asset_Cls  And MTR_CD = @Mtr_Cd
                  And MTR_SUBCD = @Mtr_Subcd And DTE = @Ip_Date)
    Begin    -- 입력(gem_sel_GEMTSTDT15)
 ----------------------------------------------
      Select @BmStck_Qty = IsNull(A.B_M_STCK_QTY,0) -- 전일재고수량
      From GEMTSTDT A
      Where A.ASSET_CLS= @Asset_Cls
        And A.MTR_CD   = @Mtr_Cd
        And A.MTR_SUBCD= @Mtr_Subcd
  And A.DTE      =(Select Max(B.DTE) From GEMTSTDT B
                         Where B.ASSET_CLS = A.ASSET_CLS And B.MTR_CD = A.MTR_CD
                         And B.MTR_SUBCD = A.MTR_SUBCD And B.DTE  <= @Ip_Date)
 
      If @BmStck_Qty = 0 Set @BmStck_Qty = @NewStck_Qty
      Else Set @BmStck_Qty = @BmStck_Qty + @NewStck_Qty
      ---------------------------------------------------------------(gem_ins_GEMTSTDT10)
      Insert Into GEMTSTDT(ASSET_CLS,MTR_CD,MTR_SUBCD,DTE,B_M_STCK_QTY,B_M_STCK_MONY,
                           PUTIN_SUM_QTY,TOUT_SUM_QTY,BACK_PUTIN_SUM_QTY,BACK_POUT_SUM_QTY,ADJ_SUM_QTY,PUTIN_SUM_MONY)
                   Values(@Asset_Cls,@Mtr_Cd,@Mtr_Subcd,@Ip_Date,IsNull(@BmStck_Qty,0),IsNull(@BmStck_Mony*(@OnePm),0),
             IsNull(@Putin_SumQty*(@OnePm),0),IsNull(@Tout_SumQty*(@OnePm),0),IsNull(@Back_Putin_SumQty*(@OnePm),0),
                           IsNull(@Back_Pout_SumQty*(@OnePm),0),IsNull(@Adj_SumQty*(@OnePm),0),IsNull(@Putin_Summony*(@OnePm),0))
 
 
      If @@ERROR <> 0
      Begin
         --Print 'trigger(iud) 물품재고현황월통계 Error 발생.'
         --raiserror 99999 'trigger(iud) 물품재고현황월통계 Error 발생.'
         select @OutMsg = 'CALQTYGEMTSTDT 프로시져) 물품재고현황월통계(GEMTSTDT) 등록오류.'
         return @@ERROR
      End
    End Else
    Begin -- update(gem_upd_GEMTSTDT11)
       Update GEMTSTDT Set
          B_M_STCK_QTY        = IsNull(B_M_STCK_QTY,0)      + IsNull(@NewStck_Qty,0),               --이월재고수량
          B_M_STCK_MONY       = IsNull(B_M_STCK_MONY,0)     + IsNull((@BmStck_Mony * @OnePm),0),     --이월재고금액
          PUTIN_SUM_QTY       = IsNull(PUTIN_SUM_QTY,0)     + IsNull((@Putin_SumQty* @OnePm),0),  --입고누계수량
          TOUT_SUM_QTY        = IsNull(TOUT_SUM_QTY,0)      + IsNull((@Tout_SumQty * @OnePm),0),     --출고누계수량
          BACK_PUTIN_SUM_QTY  = IsNull(BACK_PUTIN_SUM_QTY,0)+ IsNull((@Back_Putin_SumQty* @OnePm),0),--반입누계수량
       BACK_POUT_SUM_QTY   = IsNull(BACK_POUT_SUM_QTY,0) + IsNull((@Back_Pout_SumQty * @OnePm),0),--반출누계수량
          ADJ_SUM_QTY         = IsNull(ADJ_SUM_QTY,0)       + IsNull((@Adj_SumQty   * @OnePm),0),     --조정누계수량
          PUTIN_SUM_MONY      = IsNull(PUTIN_SUM_MONY,0)    + IsNull((@Putin_Summony* @OnePm),0)      --입고누계금액
       Where ASSET_CLS  = @Asset_Cls
          And MTR_CD    = @Mtr_Cd
          And MTR_SUBCD = @Mtr_Subcd
          And DTE       = @Ip_Date
       If @@ERROR <> 0
       Begin
         --Print 'trigger(iud) GEMTSTDT Error 발생.'
         --raiserror 99999 'trigger(iud) GEMTSTDT Error 발생.'
         select @OutMsg = 'CALQTYGEMTSTDT 프로시져) 물품재고현황월통계 수정오류.'
         return @@ERROR
   End
    End
    --------------------------------------------------------------------------------------------------------------------------
    --- 현재 날짜보다  이후 자료가 있는지
    --------------------------------------------------------------------------------------------------------------------------
    If Not exists(Select 1 From GEMTSTDT
                  Where ASSET_CLS = @Asset_Cls  And MTR_CD = @Mtr_Cd
                  And MTR_SUBCD = @Mtr_Subcd And DTE > @Ip_Date)
    Begin
  Update GEMTSTDT Set
           B_M_STCK_QTY= IsNull(B_M_STCK_QTY,0) + Isnull(@NewStck_Qty,0)
       Where ASSET_CLS = @Asset_Cls
         And MTR_CD    = @Mtr_Cd
         And MTR_SUBCD = @Mtr_Subcd
         And DTE       > @Ip_Date
       If @@ERROR <> 0
       Begin
         --Print 'trigger(iud) 소급시 Error 발생.'
         --raiserror 99999 'trigger(iud) 소급시 Error 발생.'
         select @OutMsg = 'CALQTYGEMTSTDT 프로시져) 물품재고현황월통계 현재일이후 소급 수정오류'
         return @@ERROR
       End
    End
 
    /*SELECT * FROM GEMTSTDT
       Where ASSET_CLS  = @Asset_Cls
          And MTR_CD    = @Mtr_Cd
          And MTR_SUBCD = @Mtr_Subcd
          And DTE       = @Ip_Date*/
End

