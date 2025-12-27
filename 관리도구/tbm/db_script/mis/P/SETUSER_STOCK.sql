/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : SETUSER_STOCK                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Sep  8 2005  8:48PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : SETUSER_STOCK                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'SETUSER_STOCK')
begin
    DROP procedure SETUSER_STOCK
end
go
--- Exec SETCALCGEUSDODT(TOUT_CLS, DEPT_CD, YR,ASSET_CLS,MTR_CD,MTR_SUBCD,TOUT_DTE,fQty);
--
--------------------------------------------------------------------------------------------------------------------------
CREATE PROCEDURE SETUSER_STOCK @St_Date VarChar(10),@Ed_Date VarChar(10),@Dept_cd VarChar(05),@Mana_Dept_cd VarChar(05),
                               @Mtr_Cd VarChar(07), @Gubun_Cls VarChar(01)
AS
--------------------------------------------------------------------------------------------------------------------------
 Declare @NewDEPT_CD      VarChar(05),
         @NewMGT_DEPT     VarChar(05),
         @NewASSET_CLS    VarChar(01),
         @NewMTR_CD       VarChar(07),
         @NewMTR_SUBCD    VarChar(02),
         @NewDRUG_MGT_CLS VarChar(01),
         @RET_STATUS int
 
 
 Create table #tmpData
   (
    DEPT_CD      VarChar(05),
    ASSET_CLS    VarChar(01),
    MTR_CD       VarChar(07),
    MTR_SUBCD    VarChar(02)  )
 
--------------------------------------------------------------------------------------------------------------------------
Begin
    Set nocount on
    Select @NewDEPT_CD = '', @NewMGT_DEPT = '',@NewASSET_CLS = '',@NewMTR_CD = '',@NewMTR_SUBCD= '', @NewDRUG_MGT_CLS = '',@RET_STATUS = 0
    -------------------------------------------------------------------------------------
    --일반약품  in 1,2,3
    --통계약품  not in 1,2,3
    --일반     null
    -------------------------------------------------------------------------------------
    insert into #tmpData
     Select distinct A.DEPT_CD,A.ASSET_CLS,A.MTR_CD,A.MTR_SUBCD
       From GEUSDODT A,GEUSDOCT B
      Where A.DEPT_CD = @Dept_cd
        And A.MTR_CD like (Case When Rtrim(@Mtr_Cd) = '' Then '%' Else A.MTR_CDEnd)
        And B.TOUT_DTE BetWeen @St_Date And @Ed_Date
        And A.TOUT_CLS = B.TOUT_CLS
        And A.DEPT_CD  = B.DEPT_CD
        And A.YR       = B.YR
        And A.SEQ      = B.SEQ
      union
     Select distinct A.DEPT_CD ,A.ASSET_CLS,A.MTR_CD,A.MTR_SUBCD
       From GEUSDIDT A,GEUSDICT B
      where A.DEPT_CD =  @Dept_cd
        And A.MTR_CD like (Case When Rtrim(@Mtr_Cd) = '' Then '%' Else A.MTR_CD End)
        And B.PUTIN_DTE BetWeen @St_Date And @Ed_Date
        And A.PUTIN_CLS= B.PUTIN_CLS
        And A.DEPT_CD  = B.DEPT_CD
        And A.YR       = B.YR
        And A.SEQ      = B.SEQ
 
 
    Declare cur_USER_STOCK cursor     -- cursor 선언
    For
      Select A.DEPT_CD,
             B.MGT_DEPT,
             A.ASSET_CLS,
             A.MTR_CD,
             A.MTR_SUBCD,
             isnull(B.DRUG_MGT_CLS ,'@')
      From GEMTCDIT B, #tmpData A
      Where B.MGT_DEPT     = @Mana_Dept_cd
        And 'Y' = (Case @Gubun_Cls When '1' Then (Case When B.DRUG_MGT_CLS In ('1','2','3') Then 'Y' Else 'N' End)
                                   When '2' Then (Case When B.DRUG_MGT_CLS Not In ('1','2','3') Then 'Y' Else 'N' End)
                                   When '3' Then (Case When B.DRUG_MGT_CLS In (Null,'') Then 'Y' Else 'N' End)
                                   Else 'N' End)
        And B.ASSET_CLS = A.ASSET_CLS
        And B.MTR_CD    = A.MTR_CD
        And B.MTR_SUBCD = A.MTR_SUBCD
      ORDER BY DEPT_CD,ASSET_CLS,MTR_CD,MTR_SUBCD
 
 
 
 
   Open cur_USER_STOCK
   Fetch cur_USER_STOCK Into @NewDEPT_CD,
                             @NewMGT_DEPT,
                             @NewASSET_CLS,
                             @NewMTR_CD,
                             @NewMTR_SUBCD,
                        @NewDRUG_MGT_CLS
 
 
   While @@Sqlstatus != 2
   Begin
        If @@Sqlstatus = 1
        Begin
           Rollback transaction
           raiserror 99999 'SETUSER_STOCK프로시져) cursor GEUSDODT Error 발생.'
           Close cur_USER_STOCK
           deallocate cursor cur_USER_STOCK
           return -1
        End
        -----------------------------------------------------------------------------------------------------
 
        Exec @RET_STATUS = SETUSER_MTRCD @St_Date,Ed_Date,@NewDEPT_CD,@NewMGT_DEPT,@NewASSET_CLS,@NewMTR_CD,@NewMTR_SUBCD
 
        If @RET_STATUS <> 0
        Begin
           Rollback transaction
           raiserror 99999 'SETUSER_STOCK프로시져) cursor GEUSDODT Error 발생.'
           Close cur_USER_STOCK
           deallocate cursor cur_USER_STOCK
           Return @RET_STATUS
        End
        -----------------------------------------------------------------------------------------------------
        Fetch cur_USER_STOCK Into @NewDEPT_CD,@NewMGT_DEPT,@NewASSET_CLS,@NewMTR_CD,@NewMTR_SUBCD,@NewDRUG_MGT_CLS
 
   End  -- while
   Close cur_USER_STOCK
   deallocate cursor cur_USER_STOCK
End

