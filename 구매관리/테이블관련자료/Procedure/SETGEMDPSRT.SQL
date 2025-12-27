/*****************************************************************************/
/*  PROJECT ¸í   :   Àç°í ¿øÀåÀÇ ´Ü°¡, ¼ö·®, ±Ý¾×, °¡¿ëÀç°í ¼öÁ¤             */
/*  DB ¸í        :                                                           */
/*  Procedure ID :                                                           */
/*  ³»    ¿ë     :                                                           */
/*  °³¹ßÀÏÀÚ     :                                                           */
/*  °³ ¹ß ÀÚ     :                                                           */
/*****************************************************************************/
If exists (select 1 from sysobjects where name = 'SETGEMDPSRT')
   Drop procedure SETGEMDPSRT
GO
--   Exec SETGEMDPSRT '1','232000','01','2004-04-13',100.00000,20.00,0.00, '+', 'A'
--       float DMD_QTY,     /* ±âÅ¸ºÒÃâÀº 0 */
--       char  *Cal,        /* ÀÔ°í +, ºÒÃâ - (»èÁ¦´Â ¹Ý´ë·Î)*/
--       char  *InOut)      /* ÀÔ°í A, ±âÅ¸ ÇØ´ç»çÇ×¾øÀ½. */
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
    Select @CURR_STCK_QTY = IsNull(CURR_STCK_QTY,0), -- ÇöÀç°í·®®
           @AVAIL_STCK    = IsNull(AVAIL_STCK,0)     -- °¡¿ëÀç°í·®®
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
       --raiserror 99999 'GEMDPSRT Tabel Date ¾ø½¿.'
       select @OutMsg = 'SETGEMDPSRTÇÁ·Î½ÃÁ®) ÀÚ»ê°ü¸®ºÎÀç°í¿øÀå¿¡ ¹°Ç°ÄÚµå°¡ ¾ø½À´Ï´Ù.'
       return -1
    End
    If @InOut = 'A'
    Begin
       --------------------------------------------------------------------------------------------------------------------------
       --gem_upd_GEMDPSRT09
       --------------------------------------------------------------------------------------------------------------------------
       Update GEMDPSRT Set
            CURR_STCK_QTY  = @STCK_QTY,          -- ÇöÀç°í·®®
            PRC            = IsNull(@Ave_Prc,0), -- Àç°í´Ü°¡
            CURR_STCK_MONY = @STCK_MONY,        -- ÇöÀç°í±Ý¾×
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
               CURR_STCK_QTY  = @STCK_QTY,          -- ÇöÀç°í·®®
               PRC            = IsNull(@Ave_Prc,0), -- Àç°í´Ü°¡
               CURR_STCK_MONY = @STCK_MONY,        -- ÇöÀç°í±Ý¾×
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
            CURR_STCK_QTY  = @STCK_QTY,          -- ÇöÀç°í·®®
            PRC            = IsNull(@Ave_Prc,0), -- Àç°í´Ü°¡
            CURR_STCK_MONY = @STCK_MONY,         -- ÇöÀç°í±Ý¾×
            AVAIL_STCK     = @AVAIL_STCK - IsNull(@Dmd_Qty,0),  -- °¡¿ëÀç°í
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
               CURR_STCK_QTY  = @STCK_QTY,          -- ÇöÀç°í·®®
               PRC            = IsNull(@Ave_Prc,0), -- Àç°í´Ü°¡
               CURR_STCK_MONY = @STCK_MONY,         -- ÇöÀç°í±Ý¾×
               AVAIL_STCK     = @AVAIL_STCK - IsNull(@Dmd_Qty,0),  -- °¡¿ëÀç°í
               LST_TOUT_DTE   = @Ip_Date
          Where ASSET_CLS   = @Asset_Cls
            And MTR_CD      = @Mtr_Cd
            And MTR_SUBCD   = @Mtr_Subcd
       End
    End
End
Go

