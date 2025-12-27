/*****************************************************************************/
/*  PROJECT 명   :   사용부서품목별 일통계                                   */
/*  DB 명        :                                                           */
/*  Procedure ID :                                                           */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  개 발 자     :                                                           */
/*****************************************************************************/
If exists (select 1 from sysobjects where name = 'SETGEUSDLDT_ADJ')
   Drop procedure SETGEUSDLDT_ADJ
GO


---------------------------------------------------------------------------------------------------------------------------
CREATE PROCEDURE SETGEUSDLDT_ADJ @Dept_cd             VarChar(05),                  /* 사용부서        */
                                 @Mana_Dept_cd        VarChar(05),                  /* 관리부서        */
                                 @Asset_Cls           VarChar(01),                  /* 자산구분        */
                                 @Mtr_Cd              VarChar(07),                  /* 물품코드        */
                                 @Mtr_Subcd           VarChar(02),                  /* 물품부코드      */
                                 @Dte                 VarChar(10),                  /* 일자            */
                                 @OutMsg              Varchar(300) output           /* MSG처리         */
AS
----------------------------------------------------------------------------------------------
 Declare  @PRE_B_M_STCK_QTY Float,           /*전일재고수량   */                       
         @CalADJ_SUM_QTY  float              /*변경재고조정수량*/
Begin
    Set nocount on

    Select  @PRE_B_M_STCK_QTY = 0,                          
           @CalADJ_SUM_QTY  = 0
           
    ------------------------------------------------------------------------------------------
    
    if rtrim(@Dte) is null 
    begin
       select @OutMsg = 'SETGEUSDLDT_ADJ프로시져)일통계일자 오류입니다.'
       return -1        
    end
    
    
    --------------------------------------------------------------------------
    -- 해당일자 이전 일통계의 현재고량 조회
    --------------------------------------------------------------------------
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
                                And B.MANA_DEPT_CD  =  A.MANA_DEPT_CD
                                And B.ASSET_CLS     =  A.ASSET_CLS 
                                And B.MTR_CD        =  A.MTR_CD
                                And B.MTR_SUBCD     =  A.MTR_SUBCD 
                                And B.DTE          <  @Dte   )    
    
    
    If @@ERROR <> 0
    Begin
        --Print 'Update GEUSDLDT Error 발생.'
        select @OutMsg = 'SETGEUSDLDT프로시져) 해당일자 이전 일통계의 현재고량 조회 오류  발생.[' ||convert(varchar, @@ERROR)||']'
        return @@ERROR
    End    
    
    -----------------------------------------------------------------------    
    -- 재고조정누계수량을 재계산하여 재고조정누계수량을 변경한다.
    -- 재고조정불출정보를 변경한다.
    -----------------------------------------------------------------------          
    --재계산재고조정수량 = (전일재고 + 당일입고 - 당일불출 + 당일반입 - 당일불출-불량수량-OCS사용량) - 당일재고
    select @CalADJ_SUM_QTY = @PRE_B_M_STCK_QTY    +
                              PUTIN_SUM_QTY       - 
                              TOUT_SUM_QTY        + 
                              BACK_PUTIN_SUM_QTY  - 
                              BACK_POUT_SUM_QTY   -
                              BAD_SUM_QTY         -
                              OCS_SUM_QTY         -
                              B_M_STCK_QTY           
      from GEUSDLDT
     Where USE_DEPT_CD = @Dept_cd
       -- And MANA_DEPT_CD= @Mana_Dept_cd
       And ASSET_CLS   = @Asset_Cls
       And MTR_CD      = @Mtr_Cd
       And MTR_SUBCD   = @Mtr_Subcd
       And DTE         = @Dte          
       
    If @@ERROR <> 0
    Begin
        --Print 'Update GEUSDLDT Error 발생.'
        select @OutMsg = 'SETGEUSDLDT프로시져) 재계산재고조정수량 조회 오류  발생.[' ||convert(varchar, @@ERROR)||']'
        return @@ERROR
    End           
       
       
    --당일 일통계의 재고조정누계수량 변경   
    update GEUSDLDT
       set ADJ_SUM_QTY = @CalADJ_SUM_QTY
     Where USE_DEPT_CD = @Dept_cd
       -- And MANA_DEPT_CD= @Mana_Dept_cd
       And ASSET_CLS   = @Asset_Cls
       And MTR_CD      = @Mtr_Cd
       And MTR_SUBCD   = @Mtr_Subcd
       And DTE         = @Dte          
       
    If @@ERROR <> 0
    Begin
       --Print 'Update GEUSDLDT Error 발생.'          
       select @OutMsg = 'SETGEUSDLDT_ADJ프로시져) 일통계의 재고조정누계수량 변경 Error 발생.'
       return @@ERROR
    End         
       
    
    --당일 재고조정 불출명세 수량 변경
    --불출 트리거 내에서 호출시에는  불출트리거를 재귀호출한다.
    update GEUSDODT
       set QTY          = @CalADJ_SUM_QTY
     where exists (select 1
                     from GEUSDOCT A
                    where A.TOUT_DTE = @Dte
                      and A.REAL_CALC_YN = 'Y'
                      and GEUSDODT.TOUT_CLS = A.TOUT_CLS
                      and GEUSDODT.DEPT_CD  = A.DEPT_CD
                      and GEUSDODT.YR       = A.YR
                      and GEUSDODT.SEQ      = A.SEQ )
       And ASSET_CLS   = @Asset_Cls
       And MTR_CD      = @Mtr_Cd
       And MTR_SUBCD   = @Mtr_Subcd
       
       
    If @@ERROR <> 0
    Begin
       --Print 'Update GEUSDLDT Error 발생.'          
       select @OutMsg = 'SETGEUSDLDT_ADJ프로시져)재고조정 불출명세 수량 변경 Error 발생.'
       return @@ERROR
    End                
    
    
End
Go

