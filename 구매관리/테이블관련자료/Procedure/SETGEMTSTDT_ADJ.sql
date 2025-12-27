/*****************************************************************************/
/*  PROJECT 명   :   관리부서품목별 일통계                                   */
/*  DB 명        :                                                           */
/*  Procedure ID :                                                           */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  개 발 자     :                                                           */
/*****************************************************************************/
If exists (select 1 from sysobjects where name = 'SETGEMTSTDT_ADJ')
   Drop procedure SETGEMTSTDT_ADJ
GO


---------------------------------------------------------------------------------------------------------------------------
CREATE PROCEDURE SETGEMTSTDT_ADJ @Asset_Cls           VarChar(01),                  /* 자산구분        */
                                 @Mtr_Cd              VarChar(07),                  /* 물품코드        */
                                 @Mtr_Subcd           VarChar(02),                  /* 물품부코드      */
                                 @Dte                 VarChar(10),                  /* 일자            */
                                 @OutMsg              Varchar(300) output           /* MSG처리         */
AS
----------------------------------------------------------------------------------------------
 Declare  @PRE_B_M_STCK_QTY Float,           /*전일재고수량   */                       
          @CalADJ_SUM_QTY   Float              /*변경재고조정수량*/
Begin
    Set nocount on

    Select  @PRE_B_M_STCK_QTY = 0,                          
            @CalADJ_SUM_QTY   = 0
           
    ------------------------------------------------------------------------------------------
    
    if rtrim(@Dte) is null 
    begin
       select @OutMsg = 'SETGEMTSTDT_ADJ프로시져)일통계일자 오류입니다.'
       return -1        
    end
    
    
    --------------------------------------------------------------------------
    -- 해당일자 이전 일통계의 현재고량 조회
    --------------------------------------------------------------------------
    Select @PRE_B_M_STCK_QTY = IsNull(A.B_M_STCK_QTY,0)
      From GEMTSTDT A
     Where A.ASSET_CLS    = @Asset_Cls
       And A.MTR_CD       = @Mtr_Cd
       And A.MTR_SUBCD    = @Mtr_Subcd
       And A.DTE          = (Select Max(B.DTE) 
                               From GEMTSTDT B
                              Where B.ASSET_CLS     =  A.ASSET_CLS 
                                And B.MTR_CD        =  A.MTR_CD
                                And B.MTR_SUBCD     =  A.MTR_SUBCD 
                                And B.DTE          <  @Dte   )    
    
    -----------------------------------------------------------------------    
    -- 재고조정누계수량을 재계산하여 재고조정누계수량을 변경한다.
    -- 재고조정불출정보를 변경한다.
    -----------------------------------------------------------------------          
    --재계산재고조정수량 = (전일재고 + 당일입고 - 당일불출 + 당일반입 - 당일불출) - 당일재고
        
    select @CalADJ_SUM_QTY = @PRE_B_M_STCK_QTY    +
                              PUTIN_SUM_QTY       - 
                              TOUT_SUM_QTY        + 
                              BACK_PUTIN_SUM_QTY  - 
                              BACK_POUT_SUM_QTY   -                              
                              B_M_STCK_QTY           
      from GEMTSTDT
     Where ASSET_CLS   = @Asset_Cls
       And MTR_CD      = @Mtr_Cd
       And MTR_SUBCD   = @Mtr_Subcd
       And DTE         = @Dte          
       
    --당일 일통계의 재고조정누계수량 변경   
    update GEMTSTDT
       set ADJ_SUM_QTY = @CalADJ_SUM_QTY
     Where ASSET_CLS   = @Asset_Cls
       And MTR_CD      = @Mtr_Cd
       And MTR_SUBCD   = @Mtr_Subcd
       And DTE         = @Dte          
       
    If @@ERROR <> 0
    Begin
       --Print 'Update GEMTSTDT Error 발생.'          
       select @OutMsg = 'SETGEMTSTDT_ADJ프로시져) 일통계의 재고조정누계수량 변경 Error 발생.'
       return @@ERROR
    End         
       
    
    --당일 재고조정 불출명세 수량 변경
    --불출 트리거 내에서 호출시에는  불출트리거를 재귀호출한다.
    update GEMDPODT
       set QTY          = @CalADJ_SUM_QTY
     where exists (select 1
                     from GEMDPOCT A
                    where A.TOUT_DTE = @Dte
                      and A.TOUT_CLS = 'D'
                      and GEMDPODT.TOUT_CLS = A.TOUT_CLS
                      and GEMDPODT.DEPT_CD  = A.DEPT_CD
                      and GEMDPODT.YR       = A.YR
                      and GEMDPODT.SEQ      = A.SEQ )
       And ASSET_CLS   = @Asset_Cls
       And MTR_CD      = @Mtr_Cd
       And MTR_SUBCD   = @Mtr_Subcd
       
       
    If @@ERROR <> 0
    Begin
       --Print 'Update GEMTSTDT Error 발생.'          
       select @OutMsg = 'SETGEMTSTDT_ADJ프로시져)재고조정 불출명세 수량 변경 Error 발생.'
       return @@ERROR
    End                
    
    
End
Go

