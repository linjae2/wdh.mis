/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : SETGEMDPSRT                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Sep  8 2005  8:48PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : SETGEMDPSRT                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'SETGEMDPSRT')
begin
    DROP procedure SETGEMDPSRT
end
go
--drop procedure SETGEMDPSRT

--재고 원장의 단가, 수량, 금액, 가용재고 수정
 
--   Exec SETGEMDPSRT '1','232000','01','2004-04-13',100.00000,20.00,0.00, '+', 'A'
--       float DMD_QTY,
--       char  *Cal,
--       char  *InOut)
-- select * from GEMDPSRT
--------------------------------------------------------------------------------------------------------------------------
CREATE PROCEDURE SETGEMDPSRT @Asset_Cls VarChar(01),@Mtr_Cd VarChar(07),@Mtr_Subcd VarChar(02),@Ip_Date VarChar(10),
                @Ave_Prc Float,@Qty Float,@Dmd_Qty Float,@Cal VarChar(01),@InOut VarChar(01), @OutMsg Varchar(300) output
AS
--------------------------------------------------------------------------------------------------------------------------
 Declare @CURR_STCK_QTY Float,
         @STCK_QTY Float,
         @STCK_MONY Float,
         @AVAIL_STCK Float

Begin
    Set nocount on
    Select @CURR_STCK_QTY = 0, @STCK_QTY = 0, @STCK_MONY = 0,@AVAIL_STCK = 0
    --------------------------------------------------------------------------------------------------------------------------
    If @Cal = '+'
        Select @Qty = IsNull(@Qty,0)
    Else
        Select @Qty = IsNull(@Qty,0) * -1
    --------------------------------------------------------------------------------------------------------------------------
    Select @CURR_STCK_QTY = IsNull(CURR_STCK_QTY,0), -- 현재고량?
           @AVAIL_STCK    = IsNull(AVAIL_STCK,0)     -- 가용재고량?
    From GEMDPSRT
    Where ASSET_CLS = @Asset_Cls
      And MTR_CD    = @Mtr_Cd
      And MTR_SUBCD = @Mtr_Subcd
    --------------------------------------------------------------------------------------------------------------------------
    Select @STCK_QTY = IsNull(@CURR_STCK_QTY,0) + IsNull(@Qty ,0)
    Select @STCK_MONY= @STCK_QTY * IsNull(@Ave_Prc,0)
    --------------------------------------------------------------------------------------------------------------------------
    If exists (select 1 from GEMDPSRT
               where ASSET_CLS = @Asset_Cls
                 And MTR_CD    = @Mtr_Cd
                 And MTR_SUBCD = @Mtr_Subcd)
    --------------------------------------------------------------------------------------------------------------------------
    Begin
       Rollback transaction
       --raiserror 99999 'GEMDPSRT Tabel Date 없슴.'
       select @OutMsg = 'SETGEMDPSRT프로시져) 자산관리부재고원장에 물품코드가 없습니다.'
       return -1
  End
    If @InOut = 'A'
    Begin
       --------------------------------------------------------------------------------------------------------------------------
       --gem_upd_GEMDPSRT09
       --------------------------------------------------------------------------------------------------------------------------
       Update GEMDPSRT Set
            CURR_STCK_QTY  = @STCK_QTY,          -- 현재고량?
            PRC            = IsNull(@Ave_Prc,0), -- 재고단가
            CURR_STCK_MONY = @STCK_MONY,        -- 현재고금액
            FST_PUTIN_DTE  = @Ip_Date
       Where ASSET_CLS   = @Asset_Cls
         And MTR_CD      = @Mtr_Cd
         And MTR_SUBCD   = @Mtr_Subcd
         And FST_PUTIN_DTE is Null
       If @@ERROR <> 0
       Begin
 --------------------------------------------------------------------------------------------------------------------------
          --gem_upd_GEMDPSRT10
          --------------------------------------------------------------------------------------------------------------------------
          Update GEMDPSRT Set
               CURR_STCK_QTY  = @STCK_QTY,          -- 현재고량?
               PRC            = IsNull(@Ave_Prc,0), -- 재고단가
               CURR_STCK_MONY = @STCK_MONY,        -- 현재고금액
               LST_PUTIN_DTE  = @Ip_Date
          Where ASSET_CLS   = @Asset_Cls
            And MTR_CD      = @Mtr_Cd
            And MTR_SUBCD   = @Mtr_Subcd
       End
    End Else
    Begin
       --------------------------------------------------------------------------------------------------------------------------
       --gem_upd_GEMDPSRT04
       --------------------------------------------------------------------------------------------------------------------------
       Update GEMDPSRT Set
            CURR_STCK_QTY  = @STCK_QTY,          -- 현재고량?
            PRC            = IsNull(@Ave_Prc,0), -- 재고단가
            CURR_STCK_MONY = @STCK_MONY,         -- 현재고금액
            AVAIL_STCK     = @AVAIL_STCK - IsNull(@Dmd_Qty,0),  --가용재고
            FST_PUTIN_DTE  = @Ip_Date
       Where ASSET_CLS   = @Asset_Cls
         And MTR_CD      = @Mtr_Cd
         And MTR_SUBCD   = @Mtr_Subcd
         And FST_PUTIN_DTE is Null
       If @@ERROR <> 0
       Begin
          --------------------------------------------------------------------------------------------------------------------------
          --gem_upd_GEMDPSRT11
          --------------------------------------------------------------------------------------------------------------------------
          Update GEMDPSRT Set
               CURR_STCK_QTY  = @STCK_QTY,          -- 현재고량?
               PRC            = IsNull(@Ave_Prc,0), -- 재고단가
               CURR_STCK_MONY = @STCK_MONY,         -- 현재고금액
 AVAIL_STCK     = @AVAIL_STCK - IsNull(@Dmd_Qty,0),  -- 가용재고
               LST_TOUT_DTE   = @Ip_Date
          Where ASSET_CLS   = @Asset_Cls
            And MTR_CD      = @Mtr_Cd
            And MTR_SUBCD   = @Mtr_Subcd
       End
    End
End

