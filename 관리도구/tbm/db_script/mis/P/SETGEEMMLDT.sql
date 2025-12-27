/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : SETGEEMMLDT                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Sep  8 2005  8:48PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : SETGEEMMLDT                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'SETGEEMMLDT')
begin
    DROP procedure SETGEEMMLDT
end
go
--drop procedure SETGEEMMLDT

--비상약품 월통계
---------------------------------------------------------------------------------------------------------------------------
CREATE PROCEDURE SETGEEMMLDT @Dept_cd VarChar(05),@Ward_Dept_cd VarChar(05),@Asset_Cls VarChar(01),@Mtr_Cd VarChar(07), @Mtr_Subcd VarChar(02),@Ip_Date VarChar(10),
     @Putin_Sum_Qty Float,@Tout_Sum_Qty Float,@Back_Putin_Sum_Qty Float,@Back_Pout_Sum_Qty Float,@DelYN VarChar(01), @OutMsg Varchar(300) output
AS
--------------------------------------------------------------------------------------------------------------------------
 Declare @onePM Int,
         @B_M_STCK_QTY Float,
         @NewB_M_STCK_QTY Float,
         @CalB_M_STCK_QTY Float
Begin
    Set nocount on
    Select @onePM = 1,@B_M_STCK_QTY = 0,@NewB_M_STCK_QTY = 0, @CalB_M_STCK_QTY = 0
    --------------------------------------------------------------------------------------------------------------------------
    If @DelYN = 'Y' Set @onePM = -1
    Select @NewB_M_STCK_QTY = IsNull((@Putin_Sum_Qty - @Tout_Sum_Qty + @Back_Putin_Sum_Qty - @Back_Pout_Sum_Qty) * @onePM,0)
    --------------------------------------------------------------------------------------------------------------------------
    ---
    --------------------------------------------------------------------------------------------------------------------------
    If exists (select 1 from GEEMMLDT
               where USE_DEPT_CD = @Dept_cd   And WARD_CD = @Ward_Dept_cd
                 And ASSET_CLS   =@Asset_Cls And MTR_CD  = @Mtr_Cd
                 And MTR_SUBCD   = @Mtr_Subcd And DTE     = @Ip_Date)
    --------------------------------------------------------------------------------------------------------------------------
    Begin
       --------------------------------------------------------------------------------------------------------------------------
       ---GEEMMLDT
       --------------------------------------------------------------------------------------------------------------------------
       Update GEEMMLDT Set
          B_M_STCK_QTY      = IsNull(B_M_STCK_QTY,0)  + IsNull(@NewB_M_STCK_QTY,0),
          PUTIN_SUM_QTY     = IsNull(PUTIN_SUM_QTY,0) + IsNull(@Putin_Sum_Qty * @onePM,0),
          TOUT_SUM_QTY      = IsNull(TOUT_SUM_QTY,0)  + IsNull(@Tout_Sum_Qty * @onePM,0),
          BACK_PUTIN_SUM_QTY= IsNull(BACK_PUTIN_SUM_QTY,0)+ IsNull(@Back_Putin_Sum_Qty * @onePM,0),
          BACK_POUT_SUM_QTY = IsNull(BACK_POUT_SUM_QTY,0) + IsNull(@Back_Pout_Sum_Qty * @onePM,0)
       Where USE_DEPT_CD = @Dept_cd
         And WARD_CD     = @Ward_Dept_cd
         And ASSET_CLS   = @Asset_Cls
         And MTR_CD      = @Mtr_Cd
         And MTR_SUBCD   = @Mtr_Subcd
         And DTE         = @Ip_Date
       If @@ERROR <> 0
       Begin
    --Print 'Update GEEMMLDT Error 발생.'
          --raiserror 99999 'Update GEEMMLDT Error 발생.'
          select @OutMsg = 'SETGEEMMLDT프로시져) Update GEEMMLDT Error 발생.'
          return @@ERROR
       End
    End Else
    Begin
       --------------------------------------------------------------------------------------------------------------------------
       ---GEEMMLDT
       --------------------------------------------------------------------------------------------------------------------------
       Select @B_M_STCK_QTY = IsNull(A.B_M_STCK_QTY,0)
       From GEEMMLDT A
       Where A.USE_DEPT_CD = @Dept_cd
         And A.WARD_CD     = @Ward_Dept_cd
         And A.ASSET_CLS   = @Asset_Cls
         And A.MTR_CD      = @Mtr_Cd
         AndA.MTR_SUBCD   = @Mtr_Subcd
         And A.DTE         = (Select Max(B.DTE) From GEEMMLDT B
                              Where B.USE_DEPT_CD= A.USE_DEPT_CD And B.WARD_CD = A.WARD_CD
                                And B.ASSET_CLS  = A.ASSET_CLS And B.MTR_CD = A.MTR_CD
                                And B.MTR_SUBCD  = A.MTR_SUBCD And A.DTE <= @Ip_Date)
       If @B_M_STCK_QTY = 0
           Set @CalB_M_STCK_QTY = @NewB_M_STCK_QTY
       Else
           Set @CalB_M_STCK_QTY = @B_M_STCK_QTY + @NewB_M_STCK_QTY
       --------------------------------------------------------------------------------------------------------------------------
       ---GEEMMLDT
       --------------------------------------------------------------------------------------------------------------------------
       Insert into GEEMMLDT(USE_DEPT_CD,WARD_CD,ASSET_CLS,MTR_CD,MTR_SUBCD,DTE,B_M_STCK_QTY,PUTIN_SUM_QTY,
                                 TOUT_SUM_QTY,BACK_PUTIN_SUM_QTY,BACK_POUT_SUM_QTY)
              values(@Dept_cd,@Ward_Dept_cd,@Asset_Cls,@Mtr_Cd,@Mtr_Subcd,@Ip_Date,@CalB_M_STCK_QTY,IsNull(@Putin_Sum_Qty * @onePM,0),
                     IsNull(@Tout_Sum_Qty * @onePM,0),IsNull(@Back_Putin_Sum_Qty * @onePM,0),IsNull(@Back_Pout_Sum_Qty * @onePM,0))
       If @@ERROR <> 0
     Begin
          --Print 'Insert GEEMMLDT Error 발생.'
          --raiserror 99999 'Insert GEEMMLDT Error 발생.'
          select @OutMsg = 'SETGEEMMLDT프로시져) Insert GEEMMLDT Error 발생.'
          return @@ERROR
       End
    End
    --------------------------------------------------------------------------------------------------------------------------
    ---그날 이후 수정 (소급시) GEEMMLDT
    --------------------------------------------------------------------------------------------------------------------------
    Update GEEMMLDT set
        B_M_STCK_QTY = IsNull(B_M_STCK_QTY,0) +  @NewB_M_STCK_QTY
    Where USE_DEPT_CD = @Dept_cd
      And WARD_CD     = @Ward_Dept_cd
      And ASSET_CLS   = @Asset_Cls
      And MTR_CD      = @Mtr_Cd
  And MTR_SUBCD   = @Mtr_Subcd
      And DTE         > @Ip_Date
    If @@ERROR <> 0
    Begin
       --Print 'Update GEEMMLDT Error 발생.'
       --raiserror 99999 'Update GEEMMLDT Error 발생.'
       select @OutMsg = 'SETGEEMMLDT프로시져) 소급적용 GEEMMLDT Error 발생.'
       return @@ERROR
    End
End

