/*****************************************************************************/
/*  PROJECT 명   :   실재고량 조정                                           */
/*  DB 명        :                                                           */
/*  Procedure ID :                                                           */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  개 발 자     :                                                           */
/*****************************************************************************/
If exists (select 1 from sysobjects where name = 'SETCALCGEUSDODT')
   Drop procedure SETCALCGEUSDODT
GO


CREATE PROCEDURE SETCALCGEUSDODT @Tout_Cls   VarChar(01)                /* 불출구분   */         
                                ,@Dept_Cd    VarChar(05)                /* 부서       */          
                                ,@Yr         VarChar(04)                /* 년도       */               
                                ,@Asset_Cls  VarChar(01)                /* 자산구분   */        
                                ,@Mtr_Cd     VarChar(07)                /* 물품코드   */           
                                ,@Mtr_Subcd  VarChar(02)                /* 물품부코드 */        
                                ,@Tout_Dte   VarChar(10)                /* 일자       */         
                                ,@Qty        float                      /* 수량       */              
                                ,@DelYN      VarChar(01)                /* 삭제여부   */            
                                ,@OutMsg     Varchar(300) output        /* MSG처리    */           
AS
--------------------------------------------------------------------------------------------------------------------------
 Declare @OldTOUT_CLS VarChar(01),           
         @OldDEPT_CD VarChar(05),            
         @OldYR  VarChar(04),                
         @OldSEQ Int,                        
         @onePM Int,                         
         @fQty Float,                        
         @OldASSET_CLS VarChar(01),          
         @OldMTR_CD VarChar(07),             
         @OldMTR_SUBCD VarChar(02)           
                                             
Begin
    Set nocount on
    Select @onePM = 1,@OldTOUT_CLS = '',@OldDEPT_CD = '',@OldYR = '',@OldSEQ = 0,@OldASSET_CLS = '',@OldMTR_CD = '',
           @OldMTR_SUBCD = '',@fQty = 0
    --------------------------------------------------------------------------------------------------------------------------
    If @DelYN = 'Y' Set @onePM = -1
    --------------------------------------------------------------------------------------------------------------------------
    Select @fQty = @Qty * @onePM
    
    --------------------------------------------------------------------------------------------------------------------------
    -- 불출일자 이후 불출년도의 불출내역자료 조회
    --------------------------------------------------------------------------------------------------------------------------
    Declare cur_GEUSDODT cursor     -- cursor 선언
    For
       Select @OldTOUT_CLS       = A.TOUT_CLS,
              @OldDEPT_CD        = A.DEPT_CD,
              @OldYR             = A.YR,
              @OldSEQ            = A.SEQ,
              @OldASSET_CLS      = A.ASSET_CLS,
              @OldMTR_CD         = A.MTR_CD,
              @OldMTR_SUBCD      = A.MTR_SUBCD
       From GEUSDODT A,GEUSDOCT B
       Where A.TOUT_CLS  = B.TOUT_CLS
         And A.DEPT_CD   = B.DEPT_CD
         And A.YR        = B.YR
         And A.SEQ       = B.SEQ
         And B.TOUT_CLS  = @Tout_Cls
         And B.DEPT_CD   = @Dept_Cd
         And B.YR        = @Yr
         And A.ASSET_CLS = @Asset_Cls
         And A.MTR_CD    = @Mtr_Cd
         And A.MTR_SUBCD = @Mtr_Subcd
         And B.TOUT_DTE >= @Tout_Dte
       Order By A.TOUT_CLS,A.DEPT_CD,A.YR,A.SEQ,A.ASSET_CLS,A.MTR_CD,A.MTR_SUBCD

   Open cur_GEUSDODT
   
   Fetch cur_GEUSDODT 
     Into @OldTOUT_CLS
        , @OldDEPT_CD
        , @OldYR,@OldSEQ
        , @OldASSET_CLS
        , @OldMTR_CD
        , @OldMTR_SUBCD
        
        
   While @@Sqlstatus != 2
   Begin
        If @@Sqlstatus = 1
        Begin
           --Print 'cursor GEUSDODT Error 발생.'
           Close cur_GEUSDODT
           deallocate cursor cur_GEUSDODT
           --raiserror 99999 'cursor GEUSDODT Error 발생.'
           select @OutMsg = 'SETCALCGEUSDODT프로시져) cursor GEUSDODT Error 발생.'
           return -1
        End
        --------------------------------------------------------------------------------------------------------------------------
        --- 불출 실사수량만큼 GEUSDODT
        --------------------------------------------------------------------------------------------------------------------------
        Update GEUSDODT Set
           QTY = IsNull(QTY,0) - @fQty,
           REAL_CALC_YN = 'Y'
        Where TOUT_CLS  = @OldTOUT_CLS
          And DEPT_CD   = @OldDEPT_CD
          And YR        = @OldYR
          And SEQ       = @OldSEQ
          And ASSET_CLS = @OldASSET_CLS
          And MTR_CD    = @OldMTR_CD
          And MTR_SUBCD = @OldMTR_SUBCD
        If @@ERROR <> 0
        Begin
           --Print 'Update GEUSDODT 실사수량만큼 Error 발생.'
           Close cur_GEUSDODT
           deallocate cursor cur_GEUSDODT
           --raiserror 99999 'Update GEUSDODT 실사수량만큼 Error 발생.'
           select @OutMsg = 'SETCALCGEUSDODT프로시져) Update GEUSDODT 실사수량만큼 Error 발생.'
           return @@ERROR
        End
        --------------------------------------------------------------------------------------------------------------------------
        Update GEUSDODT Set
           REAL_CALC_YN = Null
        Where TOUT_CLS  = @OldTOUT_CLS
          And DEPT_CD   = @OldDEPT_CD
          And YR        = @OldYR
          And SEQ       = @OldSEQ
          And ASSET_CLS = @OldASSET_CLS
          And MTR_CD    = @OldMTR_CD
          And MTR_SUBCD = @OldMTR_SUBCD
        --------------------------------------------------------------------------------------------------------------------------
        If @@ERROR <> 0
        Begin
           --Print 'Update GEUSDODT 실사수량만큼 Error 발생.'
           Close cur_GEUSDODT
           deallocate cursor cur_GEUSDODT
           --raiserror 99999 'Update GEUSDODT 실사수량만큼 Error 발생.'
           select @OutMsg = 'SETCALCGEUSDODT프로시져) Update GEUSDODT 실사수량만큼 Error '
           return @@ERROR
        End
        
        Fetch cur_GEUSDODT 
         Into @OldTOUT_CLS
            , @OldDEPT_CD
            , @OldYR,@OldSEQ
            , @OldASSET_CLS
            , @OldMTR_CD
            , @OldMTR_SUBCD
        
   End  -- while
   Close cur_GEUSDODT
   deallocate cursor cur_GEUSDODT
End
Go