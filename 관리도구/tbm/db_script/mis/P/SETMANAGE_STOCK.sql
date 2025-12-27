/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : SETMANAGE_STOCK                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Sep  8 2005  8:48PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : SETMANAGE_STOCK                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'SETMANAGE_STOCK')
begin
    DROP procedure SETMANAGE_STOCK
end
go
--- Exec SETCALCGEUSDODT(TOUT_CLS, DEPT_CD, YR,ASSET_CLS,MTR_CD,MTR_SUBCD,TOUT_DTE,fQty);
--
--------------------------------------------------------------------------------------------------------------------------
CREATE PROCEDURE SETMANAGE_STOCK @St_Date VarChar(10),@Ed_Date VarChar(10),@Dept_Cd VarChar(05),@Mtr_Cd VarChar(07)
AS
--------------------------------------------------------------------------------------------------------------------------
 Declare @NewASSET_CLS VarChar(01),
 @NewMTR_CD    VarChar(07),
         @NewMTR_SUBCD VarChar(02),
         @RET_STATUS int
 
 
 Declare @sMsg Varchar(100)
 
--------------------------------------------------------------------------------------------------------------------------
Begin
 
    -------------------------------------------------------------------------------------------------------
    -- 델파이에서 트리거 에러 메세지처리오류때문에 빈쿼리 하나를 select한다..                             --
    -------------------------------------------------------------------------------------------------------
    SELECT @sMsg = ACCT_CD
      FROM GCCACCTT
     WHERE ACCT_CD = '00000'
 
 
 
    Set nocount on
    Select @NewASSET_CLS = '',@NewMTR_CD = '',@NewMTR_SUBCD = '',@RET_STATUS = 0
 
 
    if rtrim(@Mtr_Cd) is null   /*전체 물품코드일경우는 전체 품목별 일통계 삭제*/
    begin
       ----------------------------------------------------------------------------
       -- 자산관리부서에서 관리하는 모든 물품에 대해 품목별 일통계 삭제 -
       ----------------------------------------------------------------------------
       Delete From GEMTSTDT
       Where DTE BetWeen @St_Date And @Ed_Date
         And DTE Not like '%00'
         AND DTE > '2004-09-00'    /*개원일이 2004-09-01이라서 이전재고를 09-00로 설정해놓은 상태임.*/
         And exists (select 'Y'
                       from GEMTCDIT  B
                      where B.ASSET_CLS = GEMTSTDT.ASSET_CLS
                        and B.MTR_CD    = GEMTSTDT.MTR_CD
                        and B.MTR_SUBCD = GEMTSTDT.MTR_SUBCD
                        and B.MGT_DEPT  = @Dept_Cd  )
 
 
 
       If @@ERROR <> 0
       Begin
          Rollback transaction
          raiserror 99999  'SETMANAGE_MTRCD프로시져) Delete GEMTSTDT Error 발생.'
          Drop Table #Imsi
          return @@ERROR
       End
 
 
       ----------------------------------------------------------------------------
       -- 품목별 평균단가
       ----------------------------------------------------------------------------
       Delete From GEMAVPRT
       Where OCC_DTE BetWeen @St_Date And @Ed_Date
         And OCC_DTE Not like '%00'
         AND OCC_DTE> '2004-09-00'    /*개원일이 2004-09-01이라서 이전재고를 09-00로 설정해놓은 상태임.*/
         And exists (select 'Y'
                       from GEMTCDIT  B
                      where B.ASSET_CLS = GEMAVPRT.ASSET_CLS
                        and B.MTR_CD    = GEMAVPRT.MTR_CD
                        and B.MTR_SUBCD = GEMAVPRT.MTR_SUBCD
                        and B.MGT_DEPT  = @Dept_Cd  )
 
       If @@ERROR <> 0
       Begin
          Rollback transaction
          raiserror 99999  'SETMANAGE_MTRCD프로시져) Delete GEMAVPRT Error 발생.'
          Drop Table #Imsi
          return @@ERROR
       End
    end
 
 
 
 
 
 
    ----------------------------------------------------------------------------
    --입고/불출 입력된 물품 코드
    ----------------------------------------------------------------------------
    Declare cur_SETMANAGE_STOCK cursor     -- cursor 선언
    For
 
       Select distinct B.ASSET_CLS,B.MTR_CD,B.MTR_SUBCD
       From GEMDPICT A,GEMDPIDT B
       Where A.PUTIN_DTE BetWeen @St_Date and @Ed_Date
         And A.DEPT_CD  = @Dept_Cd
         And B.MTR_CD   = IsNull(rtrim(@Mtr_Cd),B.MTR_CD)
         And B.PUTIN_CLS= A.PUTIN_CLS
         And B.DEPT_CD  = A.DEPT_CD
         And B.YR       = A.YR
         And B.SEQ      = A.SEQ
       union
       Select distinct B.ASSET_CLS,B.MTR_CD,B.MTR_SUBCD
       From GEMDPOCT A,GEMDPODT B
       Where A.TOUT_DTE BetWeen @St_Date and @Ed_Date
         And A.DEPT_CD  = @Dept_Cd
         And B.MTR_CD   = IsNull(rtrim(@Mtr_Cd),B.MTR_CD)
         And B.TOUT_CLS = A.TOUT_CLS
         And B.DEPT_CD  = A.DEPT_CD
         And B.YR       = A.YR
         And B.SEQ      = A.SEQ
       order by ASSET_CLS,MTR_CD,MTR_SUBCD
 
 
    Open cur_SETMANAGE_STOCK
    Fetch cur_SETMANAGE_STOCK Into @NewASSET_CLS, @NewMTR_CD,@NewMTR_SUBCD
 
 
    While @@Sqlstatus != 2
    Begin
        If @@Sqlstatus = 1
        Begin
           Rollback transaction
        raiserror 99999 'SETMANAGE_STOCK프로시져) cursor GEUSDODT Error 발생.'
           Close cur_SETMANAGE_STOCK
           deallocate cursor cur_SETMANAGE_STOCK
           --Drop Table #Imsi
           return -1
        End
        -------------------------------------------------------------------------------------
        Exec @RET_STATUS = SETMANAGE_MTRCD @St_Date,@Ed_Date,@Dept_Cd,@NewASSET_CLS,@NewMTR_CD,@NewMTR_SUBCD
        If @RET_STATUS <> 0
        Begin
           Rollback transaction
           raiserror 99999 'SETMANAGE_STOCK프로시져) SETMANAGE_MTRCD Error '
           Close cur_SETMANAGE_STOCK
           deallocate cursor cur_SETMANAGE_STOCK
           --Drop Table #Imsi
           Return @RET_STATUS
        End
Fetch cur_SETMANAGE_STOCK Into @NewASSET_CLS, @NewMTR_CD,@NewMTR_SUBCD
   End  -- while
   Close cur_SETMANAGE_STOCK
   deallocate cursor cur_SETMANAGE_STOCK
End

