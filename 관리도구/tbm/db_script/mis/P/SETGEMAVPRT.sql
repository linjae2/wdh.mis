/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : SETGEMAVPRT                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Sep  8 2005  8:48PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : SETGEMAVPRT                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'SETGEMAVPRT')
begin
    DROP procedure SETGEMAVPRT
end
go
--- A+ : 입고추가, AA: 입고수정 ,AB: (입고삭제,불출추가,불출수정), B- : 불출삭제
---  이동평균단가(자산구분,물품코드,부코드,일자,구분,수량,금액,구분,청구수량,구분,구분)
--------------------------------------------------------------------------------------------------------------------------
CREATE PROCEDURE SETGEMAVPRT @Asset_Cls VarChar(01),@Mtr_Cd VarChar(07),@Mtr_Subcd VarChar(02),@Ip_Date VarChar(10),
                @Prc_Cls VarChar(01),@Qty Float,@Mony Float,@Iop_Cls Char(02),@Dmd_Qty Float,@Cal  VarChar(01),@InOut VarChar(01), @OutMsg Varchar(300) output
AS
--------------------------------------------------------------------------------------------------------------------------
 Declare @OldOcc_Date VarChar(10),
         @OldStck Float,
        @OldStck_Mony Float,
         @OldAve_Prc  Float,
         @OldPrc_Cls VarChar(01),
         @fMony Float,
         @fQty Float,
         @CalQty Float,
         @CalMony Float,
         @OnePm Integer,
         @Ave_Prc Float
 
 Declare@CURR_STCK_QTY Float,
         @STCK_QTY Float,
         @STCK_MONY Float,
         @AVAIL_STCK Float,
         @FST_PUTIN_DTE VarChar(10)
Begin
 
    Set nocount on
    Select @CalQty = 0.00,@CalMony = 0.00,@OnePm = 0,@fMony = 0.00,@fQty = 0.00
   Select @OldStck = 0.00,@OldStck_Mony = 0.00, @OldAve_Prc = 0.00000,@Ave_Prc = 0.00000
    Select @OldPrc_Cls = '',@OldOcc_Date = ''
 
    Select @CURR_STCK_QTY = 0, @STCK_QTY = 0, @STCK_MONY = 0,@AVAIL_STCK = 0,@FST_PUTIN_DTE = ''
    --------------------------------------------------------------------------------------------------------------------------
    If @Iop_Cls = 'AB'
    Begin
        Select @CalQty = IsNull(@Qty,0) * (-1)
        Select @CalMony= IsNull(@Mony,0)* (-1)
    End Else
    Begin
       Select @CalQty  = IsNull(@Qty,0)
       Select @CalMony = IsNull(@Mony,0)
    End
 
    --------------------------------------------------------------------------------------------------------------------------
    -- 재고 원장Check
    --------------------------------------------------------------------------------------------------------------------------
    If not exists (select 1 from GEMDPSRT
               where ASSET_CLS = @Asset_Cls
                 And MTR_CD    = @Mtr_Cd
                 And MTR_SUBCD = @Mtr_Subcd)
    Begin
       --print 'SETGEMAVPRT trigger(iud) 물품재고현황월통계 Error 발생.'
       --raiserror 99999 'SETGEMAVPRT trigger(iud) 물품재고현황월통계 Error 발생.'
       select @OutMsg = 'SETGEMAVPRT프로시져) 자산관리부재고원장에 '|| @Mtr_Cd ||'-'||@Mtr_Subcd ||'가 없습니다.'
       return -1
    End
    --------------------------------------------------------------------------------------------------------------------------
    ------ 전일 단가테이블의 수량, 금액, 날짜을 구한다
    --------------------------------------------------------------------------------------------------------------------------
    Select @OldOcc_Date = OCC_DTE,               --발생일자
           @OldStck     = IsNull(T_STCK,0),      --총재고수량
           @OldStck_Mony= IsNull(T_STCK_MONY,0), --총재고금액
           @OldAve_Prc  = IsNull(AVE_PRC,0)      --이동평균단가
    From GEMAVPRT
    Where ASSET_CLS = @Asset_Cls And MTR_CD = @Mtr_Cd And MTR_SUBCD = @Mtr_Subcd
       And OCC_DTE  = (Select Max(OCC_DTE) From GEMAVPRT
                       Where ASSET_CLS = @Asset_Cls And MTR_CD = @Mtr_Cd And MTR_SUBCD = @Mtr_Subcd
                         And OCC_DTE <= @Ip_Date)
    --------------------------------------------------------------------------------------------------------------------------
    -- 입고
    --------------------------------------------------------------------------------------------------------------------------
    Select @fQty   = IsNull(@CalQty  + @OldStck,0)
    Select @fMony  = IsNull(@CalMony + @OldStck_Mony,0)
 
    Print '돈 : %1!, %2!', @CalMony, @fMony
 
    If @Prc_Cls = 'A'
    begin
        if @fMony <> 0 And @fQty <> 0
        Begin
          Select @Ave_Prc = IsNullMony / @fQty,0)
          If @Ave_Prc < 0 Select @Ave_Prc = IsNull((-1) * @Ave_Prc,0)
          Select @Ave_Prc = IsNull(Floor(@Ave_Prc*100000)/100000,0) --소수점5자리수이후절사
        End
    End Else Select @Ave_Prc = @OldAve_Prc
 
    --------------------------------------------------------------------------------------------------------------------------
    -- 이동평균단가
    --------------------------------------------------------------------------------------------------------------------------
    If Not exists(Select 1 From GEMAVPRT
                  Where ASSET_CLS = @Asset_Cls And MTR_CD = @Mtr_Cd
                    And MTR_SUBCD = @Mtr_Subcd And OCC_DTE = @Ip_Date)
    Begin
       --------------------------------------------------------------------------------------------------------------------------
       Insert Into GEMAVPRT(ASSET_CLS,MTR_CD,MTR_SUBCD,OCC_DTE,PRC_CLS,T_STCK,T_STCK_MONY,AVE_PRC)
               Values(@Asset_Cls,@Mtr_Cd,@Mtr_Subcd,@Ip_Date,@Prc_Cls,@fQty,@fMony,@Ave_Prc)
       --------------------------------------------------------------------------------------------------------------------------
       If @@ERROR <> 0
       Begin
          --Print ' SETGEMAVPRT trigger Insert GEMAVPRT Error 발생.'
          --raiserror 99999 ' SETGEMAVPRT trigger Insert GEMAVPRT Error 발생.'
          select @OutMsg = 'SETGEMAVPRT프로시져) Insert GEMAVPRT Error 발생'
          return @@ERROR
       End
    End Else -- 소급생성 인지 확인- 이후날짜와 DTE 비교
    Begin
        Update GEMAVPRT Set
             T_STCK      = IsNull(@fQty,0),
             T_STCK_MONY = IsNull(@fMony,0),
             AVE_PRC     = IsNull(@Ave_Prc,0)
        Where ASSET_CLS = @Asset_Cls
          And MTR_CD    = @Mtr_Cd
        And MTR_SUBCD = @Mtr_Subcd
          And OCC_DTE   = @Ip_Date
        If @@ERROR <> 0
        Begin
           --Print 'SETGEMAVPRT trigger Update GEMAVPRT Error 발생.'
           --raiserror 99999 'SETGEMAVPRT trigger Update GEMAVPRT Error 발생.'
           select @OutMsg = 'SETGEMAVPRT프로시져) Update GEMAVPRT Error 발생'
           return @@ERROR
        End
    End
    --------------------------------------------------------------------------------------------------------------------------
    --- 현재 날짜보다  이후 자료가 있는지 gem_sel_GEMAVPRT09
    --------------------------------------------------------------------------------------------------------------------------
    Declare cur_GEMAVPRT cursor     -- cursor 선언
    For
      Select @OldOcc_Date = OCC_DTE,     --발생일자
             @OldStck     = IsNull(T_STCK,0),      --총재고수량
             @OldStck_Mony= IsNull(T_STCK_MONY,0), --총재고금액
             @OldAve_Prc  = IsNull(AVE_PRC,0)      --이동평균단가
     From GEMAVPRT
      Where ASSET_CLS= @Asset_Cls
        And MTR_CD   = @Mtr_Cd
        And MTR_SUBCD= @Mtr_Subcd
        And OCC_DTE  > @Ip_Date
      Order By OCC_DTE
 
   Open cur_GEMAVPRT
   Fetch cur_GEMAVPRT Into @OldOcc_Date, @OldStck,@OldStck_Mony,@OldAve_Prc
 
   While @@Sqlstatus != 2
   Begin
        If @@Sqlstatus = 1
        Begin
           Close cur_GEMAVPRT
           deallocate cursor cur_GEMAVPRT
           --Print 'SETGEMAVPRT trigger cursor GEMAVPRT Error 발생.'
       --raiserror 99999 'SETGEMAVPRT trigger cursor GEMAVPRT Error 발생.'
           select @OutMsg = 'SETGEMAVPRT프로시져) cursor GEMAVPRT Error 발생'
           return -1
        End
 
        if @OldStck <> 0 And @OldStck_Mony <> 0
        Begin
          Select @fQty  = IsNull(@CalQty  + @OldStck,0)
          Select @fMony = IsNull(@CalMony + @OldStck_Mony,0)
 
          if @fQty <> 0
             Select @Ave_Prc = IsNull(@fMony / @fQty,0)
          else
             Select @Ave_Prc = @OldAve_Prc
          If (@Ave_Prc < 0) Set @Ave_Prc = IsNull((-1) * @Ave_Prc,0)
          Select @Ave_Prc = IsNull(Floor(@Ave_Prc*100000)/100000,0) --소수점5자리수이후절사
        End
        --------------------------------------------------------------------------------------------------------------------------
        Update GEMAVPRT Set
             T_STCK     = IsNull(@fQty,0),
             T_STCK_MONY= Isnull(@fMony,0),
             AVE_PRC    = Isnull(@Ave_Prc,0)
        Where ASSET_CLS =@Asset_Cls
          And MTR_CD    = @Mtr_Cd
          And MTR_SUBCD = @Mtr_Subcd
          And OCC_DTE   = @OldOcc_Date
        If @@ERROR <> 0
        Begin
           --Print 'SETGEMAVPRT trigger cursor Update GEMAVPRT 단가재계산 Error 발생.'
         --raiserror 99999 'SETGEMAVPRT trigger cursor Update GEMAVPRT 단가재계산 Error 발생.'
           select @OutMsg = 'SETGEMAVPRT프로시져) cursor update GEMAVPRT 단가재계산 Error 발생'
           return @@ERROR
        End
        Fetch cur_GEMAVPRT Into @OldOcc_Date, @OldStck,@OldStck_Mony,@OldAve_Prc
   End  -- while
   Close cur_GEMAVPRT
   deallocate cursor cur_GEMAVPRT
 
   ----------------------------------------------------------------------------------------------------------
   --재고 원장의 단가, 수량, 금액, 가용재고 수정
   ----------------------------------------------------------------------------------------------------------
    If Rtrim(@Cal) = '+'
        Select @Qty = IsNull(@Qty,0)
    Else
        Select @Qty = IsNull(@Qty,0) * (-1)
    --------------------------------------------------------------------------------------------------------------------------
    Select @CURR_STCK_QTY = IsNull(CURR_STCK_QTY,0), -- 현재고량
           @AVAIL_STCK    = IsNull(AVAIL_STCK,0),    -- 가용재고량
           @FST_PUTIN_DTE = IsNull(FST_PUTIN_DTE,'')
    From GEMDPSRT
    Where ASSET_CLS = @Asset_Cls
      And MTR_CD    = @Mtr_Cd
      And MTR_SUBCD = @Mtr_Subcd
    --------------------------------------------------------------------------------------------------------------------------
    Select @STCK_QTY = IsNull(@CURR_STCK_QTY,0) + IsNull(@Qty ,0)
    Select @STCK_MONY= @STCK_QTY * IsNull(@Ave_Prc,0)
    --------------------------------------------------------------------------------------------------------------------------
    Update GEMDPSRT Set
        CURR_STCK_QTY  = @STCK_QTY,          -- 현재고량
        PRC            = IsNull(@Ave_Prc,0), -- 재고단가
        CURR_STCK_MONY = @STCK_MONY,         -- 현재고금액
        AVAIL_STCK     = (Case When @InOut = 'A' Then @AVAIL_STCK Else @AVAIL_STCK - IsNull(@Dmd_Qty,0) End),
        FST_PUTIN_DTE  = (Case When @FST_PUTIN_DTE = '' Then @Ip_Date Else @FST_PUTIN_DTE End),
        LST_PUTIN_DTE  = @Ip_Date
    Where ASSET_CLS   = @Asset_Cls
      And MTR_CD      = @Mtr_Cd
      And MTR_SUBCD   = @Mtr_Subcd
    If @@ERROR <> 0
    Begin
       --Print 'SETGEMAVPRT trigger Update GEMDPSRT 단가재계산'
       --raiserror 99999 'SETGEMAVPRT trigger Update GEMDPSRT 단가재계산'
       select @OutMsg = 'SETGEMAVPRT프로시져) update GEMAVPRT 단가재계산 Error 발생'
       return @@ERROR
    End
End

