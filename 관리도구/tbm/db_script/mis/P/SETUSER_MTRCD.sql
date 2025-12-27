/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : SETUSER_MTRCD                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Sep  8 2005  8:48PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : SETUSER_MTRCD                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'SETUSER_MTRCD')
begin
    DROP procedure SETUSER_MTRCD
end
go
--- Exec SETCALCGEUSDODT(TOUT_CLS, DEPT_CD, YR,ASSET_CLS,MTR_CD,MTR_SUBCD,TOUT_DTE,fQty);
--
--------------------------------------------------------------------------------------------------------------------------
CREATE PROCEDURE SETUSER_MTRCD @St_Date VarChar(10),@Ed_Date VarChar(10),@Dept_cd VarChar(05),@Mana_Dept_cd VarChar(05),
                 @Asset_Cls VarChar(01),@Mtr_Cd VarChar(07),@Mtr_SubCd VarChar(02)
AS
--------------------------------------------------------------------------------------------------------------------------
 Declare @STCK_QTY Float,
         @GUBUN  VarChar(01),
         @DTE    VarChar(10),
         @DEPT_CD VarChar(05),
         @MANA_DEPT_CD VarChar(05),
         @ASSET_CLS VarChar(01),
         @MTR_CD VarChar(07),
         @MTR_SUBCD VarChar(02),
         @REAL_CALC_YN VarChar(01),
         @YR VarChar(04),
         @SEQ Int,
         @LINE_NO Int,
         @PUTIN_CLS VarChar(01),
         @QTY Float,
         @REAL_STCK Float,
         @B_M_STCK_QTY Float,
         @RET_STATUS int
 
 Declare @OutMsg Varchar(300)
 
 
--------------------------------------------------------------------------------------------------------------------------
 Create table #Imsi
   (GUBUN        Varchar(01),   --+ 구분
    DTE          Varchar(10),
    DEPT_CD      Varchar(05),
    MANA_DEPT_CD Varchar(05),
    PUTIN_CLS    Varchar(01),
    ASSET_CLS    Varchar(01),
    MTR_CD       Varchar(07),
    MTR_SUBCD    Varchar(02),
  YR           Varchar(04),
    SEQ          Int,
    LINE_NO      Int,
    QTY          Float,        --+ 입고수량
    REAL_STCK    Float,
    REAL_CALC_YN Varchar(01))        --+ 실재고
--------------------------------------------------------------------------------------------------------------------------
Begin
    Set nocount on
    Select @STCK_QTY = 0,@GUBUN = '',@DTE = '',@DEPT_CD = '',@MANA_DEPT_CD = '',@ASSET_CLS = '',@MTR_CD = '',@MTR_SUBCD = '',
           @YR = '',@SEQ = 0,@LINE_NO= 0,@PUTIN_CLS = '',@QTY = 0,@REAL_STCK = 0,@REAL_CALC_YN  = '',@B_M_STCK_QTY = 0,@RET_STATUS = 0
    ----------------------------------------------------------------------------
    -- 사용부서 일재고
    ----------------------------------------------------------------------------
    Delete  from GEUSDLDT
    where USE_DEPT_CD = @Dept_cd
      And MANA_DEPT_CD= @Mana_Dept_cd
      And ASSET_CLS   = @Asset_Cls
      And MTR_CD      = @Mtr_Cd
      And MTR_SUBCD   = @Mtr_SubCd
      And DTE BetWeen @St_Date And @Ed_Date
      And DTE Not like '%00'
      AND DTE > '2004-09-00'    /*개원일이 2004-09-01이라서 이전재고를 09-00로 설정해놓은 상태임.*/
 
    If @@ERROR <> 0
    Begin
       Rollback transaction
       raiserror 99999 'SETUSER_MTRCD 프로시져) Delete GEUSDLDT Error 발생.'
       return @@ERROR
    End
 
    /*2004-09-24 사용부서 재고관리 물품으로 등록된것들만 대상에 포함하고 그렇치 않으면return*/
    if not exists (select 1
                   from GEUSDSTT
           Where USE_DEPT_CD = @Dept_cd
                    And MANA_DEPT_CD= @Mana_Dept_cd
                    And ASSET_CLS   = @Asset_Cls
                    And MTR_CD      = @Mtr_Cd
                    And MTR_SUBCD   = @Mtr_SubCd)
    begin
 
       return 0
    end
 
 
 
 
    ----------------------------------------------------------------------------
    --         불출내역 출고수량/일통계 재고수량 조정작업
    ----------------------------------------------------------------------------
    Insert Into #Imsi
    Select GUBUN =  '1',       -- 입고
           DTE         = A.PUTIN_DTE,
           DEPT_CD     = A.DEPT_CD,
           MANA_DEPT_CD= A.SEND_DEPT_CD,
           PUTIN_CLS   = A.PUTIN_CLS,
  ASSET_CLS   = B.ASSET_CLS,
           MTR_CD      = B.MTR_CD,
           MTR_SUBCD   = B.MTR_SUBCD,
           YR          = B.YR,
           SEQ         = B.SEQ,
           LINE_NO     = B.LINE_NO,
           QTY         = IsNULL(B.QTY,0),
      REAL_STCK   = 0,
           REAL_CALC_YN= ''
      From GEUSDICT A,GEUSDIDT B
      where A.PUTIN_DTE Between @St_Date and @Ed_Date               --+ 작업일자
        And A.DEPT_CD   = @Dept_cd
        And B.ASSET_CLS = @Asset_Cls
        AndB.MTR_CD    = @Mtr_Cd
        And B.MTR_SUBCD = @Mtr_SubCd
        And B.PUTIN_CLS = A.PUTIN_CLS
        And B.DEPT_CD   = A.DEPT_CD
        And B.YR        = A.YR
        And B.SEQ       = A.SEQ
    If @@ERROR <> 0
    Begin
       Rollback transaction
       raiserror 99999 'SETUSER_MTRCD 프로시져) Insert Imsi Error 발생.'
       return @@ERROR
    End
    ----------------------------------------------------------------------------
    Insert Into #Imsi
    Select GUBUN =  '2',       --+ 출고
           DTE         = A.TOUT_DTE,
           DEPT_CD     = A.DEPT_CD,
           MANA_DEPT_CD= A.RECE_DEPT_CD,
           PUTIN_CLS   = A.TOUT_CLS,
           ASSET_CLS   = B.ASSET_CLS,
           MTR_CD      = B.MTR_CD,
           MTR_SUBCD   = B.MTR_SUBCD,
           YR          = B.YR,
           SEQ         = B.SEQ,
           LINE_NO     = B.LINE_NO,
           QTY         = B.QTY,
           REAL_STCK   = IsNull(B.REAL_STCK,0),
           REAL_CALC_YN= B.REAL_CALC_YN
      fromGEUSDOCT A,GEUSDODT B
      where A.TOUT_DTE Between @St_Date and @Ed_Date              --+ 작업일자
        and A.DEPT_CD   = @Dept_cd
        and B.ASSET_CLS = @Asset_Cls
        and B.MTR_CD    = @Mtr_Cd
        and B.MTR_SUBCD = @Mtr_SubCd
   and B.TOUT_CLS  = A.TOUT_CLS
        and B.DEPT_CD   = A.DEPT_CD
        and B.YR        = A.YR
        and B.SEQ       = A.SEQ
    If @@ERROR <> 0
    Begin
       Rollback transaction
       raiserror 99999 'SETUSER_MTRCD 프로시져) Insert Imsi Error 발생.'
       return @@ERROR
    End
 
 
   -------------------------------------------------------------------------------------
    Declare cur_SETUSER_MTRCD cursor     -- cursor 선언
    For
       Select #Imsi.GUBUN, #Imsi.DTE, #Imsi.DEPT_CD, #Imsi.MANA_DEPT_CD, #Imsi.PUTIN_CLS, #Imsi.ASSET_CLS, #Imsi.MTR_CD, #Imsi.MTR_SUBCD, #Imsi.YR, #Imsi.SEQ, #Imsi.LINE_NO, #Imsi.QTY, #Imsi.REAL_STCK, #Imsi.REAL_CALC_YN                                                                              From
#Imsi
       Order By GUBUN,DEPT_CD,MANA_DEPT_CD,ASSET_CLS,MTR_CD,MTR_SUBCD,YR,SEQ,LINE_NO
   -------------------------------------------------------------------------------------
   Open cur_SETUSER_MTRCD
 
   Fetch cur_SETUSER_MTRCD Into @GUBUN,@DTE,@DEPT_CD,@MANA_DEPT_CD,@PUTIN_CLS,@ASSET_CLS,@MTR_CD,@MTR_SUBCD,@YR,@SEQ,@LINE_NO,@QTY,@REAL_STCK,@REAL_CALC_YN
   While @@Sqlstatus != 2
   Begin
        If @@Sqlstatus = 1
        Begin
           Rollback transaction
           raiserror 99999 'SETUSER_MTRCD 프로시져) cursor SETUSER_MTRCD Error 발생.'
           Close cur_SETUSER_MTRCD
           deallocate cursor cur_SETUSER_MTRCD
           Drop Table #Imsi
           return -1
        End
        -------------------------------------------------------------------------
        -- 입고
        -------------------------------------------------------------------------
        If @GUBUN = '1'
        Begin
           Exec @RET_STATUS = SETGEUSDLDT @DEPT_CD,@MANA_DEPT_CD,@ASSET_CLS,@MTR_CD,@MTR_SUBCD,@DTE,@QTY,0,0,0,0,0,0,'N', @OutMsg output
           If @RET_STATUS <> 0
           Begin
              Rollback transaction
              raiserror 99999  @OutMsg
              Close cur_SETUSER_MTRCD
              deallocate cursorcur_SETUSER_MTRCD
              Drop Table #Imsi
              Return @RET_STATUS
           End
        End
        -------------------------------------------------------------------------
        -- 출고
        -------------------------------------------------------------------------
        If @GUBUN = '2'
        Begin
            If @REAL_CALC_YN = 'O'  --조정량
            Begin
               Exec @RET_STATUS = SETGEUSDLDT @DEPT_CD,@MANA_DEPT_CD,@ASSET_CLS,@MTR_CD,@MTR_SUBCD,@DTE,0,0,0,0,@QTY,0,0,'Y', @OutMsg output
               If @RET_STATUS <> 0
               Begin
                  Rollback transaction
                  raiserror 99999  @OutMsg
                  Close cur_SETUSER_MTRCD
                  deallocate cursorcur_SETUSER_MTRCD
                  Drop Table #Imsi
                  Return @RET_STATUS
               End
            End Else
            Begin
                If @REAL_CALC_YN = 'Y'  --이후제고조정
                Begin
                    Exec @RET_STATUS = SETCALCGEUSDODT @PUTIN_CLS,@MANA_DEPT_CD,@YR,@ASSET_CLS,@MTR_CD,@MTR_SUBCD,@DTE,@QTY,'Y', @OutMsg output
                    If @RET_STATUS <> 0
                    Begin
                       Rollback transaction
    raiserror 99999  @OutMsg
                       Close cur_SETUSER_MTRCD
                       deallocate cursor cur_SETUSER_MTRCD
                       Drop Table #Imsi
                       Return @RET_STATUS
                    End
        End Else   -- 불출
                Begin
                    Exec @RET_STATUS = SETGEUSDLDT @DEPT_CD,@MANA_DEPT_CD,@ASSET_CLS,@MTR_CD,@MTR_SUBCD,@DTE,0,@QTY,0,0,0,0,0,'Y', @OutMsg output
                    If @RET_STATUS <> 0
    Begin
                       Rollback transaction
                       raiserror 99999  @OutMsg
                       Close cur_SETUSER_MTRCD
                       deallocate cursor cur_SETUSER_MTRCD
                       Drop Table #Imsi
                      Return @RET_STATUS
                      End
                End
            End
        End
 
        Fetch cur_SETUSER_MTRCD Into @GUBUN,@DTE,@DEPT_CD,@MANA_DEPT_CD,@PUTIN_CLS,@ASSET_CLS,@MTR_CD,@MTR_SUBCD,@YR,@SEQ,@LINE_NO,@QTY,@REAL_STCK,@REAL_CALC_YN
   End  -- while
   Close cur_SETUSER_MTRCD
   deallocate cursor cur_SETUSER_MTRCD
   Drop Table #Imsi
   ----------------------------------------------------------------------------------------------------------
   -- 최종 재고 Move
   ----------------------------------------------------------------------------------------------------------
   If Not exists(Select 1 From GEUSDLDT
                 Where USE_DEPT_CD = @Dept_cd
                   And MANA_DEPT_CD= @Mana_Dept_cd
                   And ASSET_CLS   = @Asset_Cls
                   And MTR_CD      = @Mtr_Cd
                   And MTR_SUBCD   = @Mtr_SubCd
                   And DTE         = (Select Max(DTE)
                                        From GEUSDLDT
                                      Where USE_DEPT_CD = @Dept_cd
                                        And MANA_DEPT_CD= @Mana_Dept_cd
                                        And ASSET_CLS   = @Asset_Cls
         And MTR_CD      = @Mtr_Cd
                                        And MTR_SUBCD   = @Mtr_SubCd))
   Begin
      Rollback transaction
      raiserror 99999 'SETUSER_MTRCD 프로시져) Select GEUSDLDT Error 발생.'
      return -1
   End Else
 Begin
      Select @B_M_STCK_QTY = IsNull(B_M_STCK_QTY,0) From GEUSDLDT
      Where USE_DEPT_CD = @Dept_cd
        And MANA_DEPT_CD= @Mana_Dept_cd
        And ASSET_CLS   = @Asset_Cls
        And MTR_CD      = @Mtr_Cd
        And MTR_SUBCD   = @Mtr_SubCd
        And DTE         = (Select Max(DTE) From GEUSDLDT
                           Where USE_DEPT_CD = @Dept_cd
                             And MANA_DEPT_CD= @Mana_Dept_cd
                             And ASSET_CLS   = @Asset_Cls
                  And MTR_CD      = @Mtr_Cd
                             And MTR_SUBCD   = @Mtr_SubCd)
   End
   ----------------------------------------------------------------------------------------------------------
   -- 재고 원장 Move
   ----------------------------------------------------------------------------------------------------------
   Update GEUSDSTT Set
        CURR_STCK_QTY = IsNull(@B_M_STCK_QTY,0)
   Where USE_DEPT_CD = @Dept_cd
     And MANA_DEPT_CD= @Mana_Dept_cd
     And ASSET_CLS   = @Asset_Cls
     And MTR_CD      = @Mtr_Cd
     And MTR_SUBCD   = @Mtr_SubCd
   If @@ERROR <> 0
   Begin
      Rollback transaction
      raiserror 99999 'SETUSER_MTRCD 프로시져) Update GEUSDSTT Error 발생.'
      return @@ERROR
   End
End

