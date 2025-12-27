/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : SETMANAGE_MTRCD                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Sep  8 2005  8:48PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : SETMANAGE_MTRCD                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'SETMANAGE_MTRCD')
begin
    DROP procedure SETMANAGE_MTRCD
end
go
--------------------------------------------------------------------------------------------------------------------------
CREATE PROCEDURE SETMANAGE_MTRCD @St_Date VarChar(10),@Ed_Date VarChar(10),@Dept_Cd VarChar(05),
                 @Asset_Cls VarChar(01),@Mtr_Cd VarChar(07),@Mtr_SubCd VarChar(02)
AS
--------------------------------------------------------------------------------------------------------------------------
 Declare @GUBUN     VarChar(01),
         @PUTIN_DTE VarChar(10),
  @PUTIN_CLS VarChar(01),
         @YR VarChar(04),
         @SEQ Int,
         @LINE_NO Int,
         @QTY Float,
         @MONY Float,
         @RET_STATUS Int
 
 Declare @TSTCK_QTY Float,
         @TSTCK_MONY Float,
         @AVEPRC   float

 Declare @PRE_STCK_MONY float
 
 Declare @OutMsg Varchar(300)
 
--------------------------------------------------------------------------------------------------------------------------
 Create table #Imsi
   (PUTIN_DTE    Varchar(10),
    GUBUN     Varchar(01),   --구분
    PUTIN_CLS    Varchar(01),   --구분
    YR           Varchar(04),
    SEQ          Numeric(5),
    LINE_NO      Numeric(4),
    QTY          Numeric(12,2),
    MONY         Numeric(16,2))
--------------------------------------------------------------------------------------------------------------------------
Begin
    Set nocount on
    Select @TSTCK_QTY = 0,@TSTCK_MONY = 0,@AVEPRC = 0,@RET_STATUS = 0, @PRE_STCK_MONY = 0
    Select @SEQ = 0,@LINE_NO = 0,@QTY = 0,@MONY = 0,@PUTIN_DTE = '',@GUBUN = '',@YR = ''
    ----------------------------------------------------------------------------
    -- 품목별 일통계 삭제
    ----------------------------------------------------------------------------
    Delete From GEMTSTDT
    Where ASSET_CLS = @Asset_Cls
      And MTR_CD = @Mtr_Cd
      And MTR_SUBCD = @Mtr_SubCd
      And DTE BetWeen @St_Date And @Ed_Date
      And DTE Not like '%00'
      AND DTE > '2004-09-00'    /*개원일이 2004-09-01이라서 이전재고를 09-00로 설정해놓은 상태임.*/
 
 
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
    Where ASSET_CLS = @Asset_Cls
      And MTR_CD = @Mtr_Cd
    And MTR_SUBCD = @Mtr_SubCd
      And OCC_DTE BetWeen @St_Date And @Ed_Date
      And OCC_DTE Not like '%00'
      AND OCC_DTE > '2004-09-00'    /*개원일이 2004-09-01이라서 이전재고를 09-00로 설정해놓은 상태임.*/
 
    If @@ERROR <> 0
    Begin
      Rollback transaction
       raiserror 99999  'SETMANAGE_MTRCD프로시져) Delete GEMAVPRT Error 발생.'
       Drop Table #Imsi
       return @@ERROR
    End
 
 
 
    ----------------------------------------------------------------------------
  -- 자산관리부 입고
    ----------------------------------------------------------------------------
    Insert Into #Imsi
    Select PUTIN_DTE= A.PUTIN_DTE,
           GUBUN    = (Case When A.PUTIN_CLS = 'C' Then '2' Else '1' End),  --입고(A)
      PUTIN_CLS= B.PUTIN_CLS,
           YR       = B.YR,
           SEQ      = B.SEQ,
           LINE_NO  = B.LINE_NO,
           QTY      = B.QTY,
           MONY     = B.PUTIN_MONY
    From GEMDPICT A,GEMDPIDT B
    Where A.PUTIN_DTE between @St_Date and @Ed_Date
      And A.DEPT_CD   = @Dept_Cd
      And B.ASSET_CLS = @Asset_Cls
      And B.MTR_CD    = @Mtr_Cd
      And B.MTR_SUBCD = @Mtr_SubCd
      And A.PUTIN_CLS = B.PUTIN_CLS
      And A.DEPT_CD   = B.DEPT_CD
      And A.YR        =B.YR
      And A.SEQ       = B.SEQ
    If @@ERROR <> 0
    Begin
       Rollback transaction
       raiserror 99999  'SETMANAGE_MTRCD프로시져) Insert Imsi Error 발생.'
       Drop Table #Imsi
       return @@ERROR
    End
    ----------------------------------------------------------------------------
    -- 자산관리부 불출
    ----------------------------------------------------------------------------
    Insert Into #Imsi
    Select PUTIN_DTE = A.TOUT_DTE,
           GUBUN     = (Case A.TOUT_CLS when 'C' Then '4' when 'D' then '5' Else '3' End), --불출(B),반납불출(C),재고조정(D)
           PUTIN_CLS = B.TOUT_CLS,
           YR        = B.YR,
           SEQ       = B.SEQ,
           LINE_NO   = B.LINE_NO,
           QTY       = B.QTY,
           MONY      = 0.00
    From GEMDPOCT A,GEMDPODT B
    Where A.TOUT_DTE between @St_Date and @Ed_Date
      And A.DEPT_CD  = @Dept_Cd
      And B.ASSET_CLS= @Asset_Cls
      And B.MTR_CD   = @Mtr_Cd
      And B.MTR_SUBCD= @Mtr_SubCd
 And A.TOUT_CLS = B.TOUT_CLS
      And A.DEPT_CD  = B.DEPT_CD
      And A.YR       = B.YR
      And A.SEQ      = B.SEQ
    If @@ERROR <> 0
    Begin
       Rollback transaction
       raiserror 99999  'SETMANAGE_MTRCD프로시져) Insert Imsi Error 발생.'
       Drop Table #Imsi
       return @@ERROR
    End
    ----------------------------------------------------------------------------
    -- 전일 단가테이블의 수량, 금액, 날짜을 구한다
    ----------------------------------------------------------------------------
    Select @TSTCK_QTY = IsNull(T_STCK,0),      --총재고수량
           @TSTCK_MONY= IsNull(T_STCK_MONY,0), --총재고금액
           @AVEPRC    = IsNull(AVE_PRC,0)      --이동평균단가
    From GEMAVPRT
    Where ASSET_CLS = @Asset_Cls And MTR_CD = @Mtr_Cd And MTR_SUBCD = @Mtr_SubCd
       And OCC_DTE  = (Select Max(OCC_DTE) From GEMAVPRT
                       Where ASSET_CLS = @Asset_Cls And MTR_CD = @Mtr_Cd And MTR_SUBCD = @Mtr_SubCd
                         And OCC_DTE <= @St_Date)
    ----------------------------------------------------------------------------
    -- 자산수불현황
    ----------------------------------------------------------------------------
    Declare cur_SETMANAGE_MTRCD cursor     -- cursor 선언
  For
       Select #Imsi.PUTIN_DTE, #Imsi.GUBUN, #Imsi.PUTIN_CLS, #Imsi.YR, #Imsi.SEQ, #Imsi.LINE_NO, #Imsi.QTY, #Imsi.MONY From #Imsi
       Order By PUTIN_DTE,GUBUN,YR,SEQ,LINE_NO
 
   Open cur_SETMANAGE_MTRCD
   Fetch cur_SETMANAGE_MTRCD Into @PUTIN_DTE,@GUBUN,@PUTIN_CLS,@YR,@SEQ,@LINE_NO,@QTY,@MONY
 
 
 
   While @@Sqlstatus != 2
   Begin
        If @@Sqlstatus = 1
        Begin
           Rollback transaction
           raiserror 99999  'SETMANAGE_MTRCD프로시져) cursor cur_SETMANAGE_MTRCDError 발생.'
           Close cur_SETMANAGE_MTRCD
           deallocate cursor cur_SETMANAGE_MTRCD
           Drop Table #Imsi
           return -1
        End
        --------------------------------------------------------------------
        --평균단가
        --------------------------------------------------------------------
        Select @AVEPRC = (Select AVE_PRC from GEMAVPRT
                          Where ASSET_CLS = @Asset_Cls
                            And MTR_CD    = @Mtr_Cd And MTR_SUBCD = @Mtr_SubCd
                            And OCC_DTE   = (Select max(OCC_DTE) from GEMAVPRT
                                                Where ASSET_CLS= @Asset_Cls And MTR_CD = @Mtr_Cd
 SUBCD= @Mtr_SubCd And OCC_DTE  <= @PUTIN_DTE))
 
        if @GUBUN <> '1'    /*2004-07-05 입고가 아닐경우 금액을 계산함*/
        begin
           Select @MONY = Round(@AVEPRC * @QTY,0)
        end
 
        --------------------------------------------------------------------
        -- 입고
        --------------------------------------------------------------------
        If @GUBUN = '1'
        Begin
            -------------------------------------------------------------------------------------------
            --물품재고현황월통계
            --(자산구분,물품코드,물품부코드,입고일자,재고금액,입고수량,출고수량,반입수량,반출수량,조정수량,입고금액,구분)
            -------------------------------------------------------------------------------------------
            Exec @RET_STATUS = CALQTYGEMTSTDT  @Asset_Cls,@Mtr_Cd,@Mtr_SubCd,@PUTIN_DTE,0,@QTY,0,0,0,0,@MONY,'N', @OutMsg  output
            If @RET_STATUS <> 0
            Begin
               Rollback transaction
raiserror 99999  @OutMsg
               Close cur_SETMANAGE_MTRCD
               deallocate cursor cur_SETMANAGE_MTRCD
               Drop Table #Imsi
               Return @RET_STATUS
            End
 
 
            ----------------------------------------------------------------------------------------------------------
            -- 이동평균단가,재고 원장의 단가, 수량, 금액, 가용재고 수정
            ----------------------------------------------------------------------------------------------------------
            Exec @RET_STATUS = SETGEMAVPRT @Asset_Cls,@Mtr_Cd,@Mtr_SubCd,@PUTIN_DTE,'A',@QTY,@MONY,'A+',0,'+', 'A', @OutMsg  output
            If @RET_STATUS <> 0
            Begin
 
               Rollback transaction
               raiserror 99999  @OutMsg
               Close cur_SETMANAGE_MTRCD
               deallocate cursor cur_SETMANAGE_MTRCD
               Drop Table #Imsi
               Return @RET_STATUS
            End
        End
        --------------------------------------------------------------------
        -- 입고반납
        --------------------------------------------------------------------
        If @GUBUN = '2'
        Begin
            PRINT '입고반납'
 /* 2005-01-28
            Update GEMDPIDT S           PUTIN_MONY = @MONY,
                PRC        = @AVEPRC
            Where PUTIN_CLS = @PUTIN_CLS
              And DEPT_CD   = @Dept_Cd
              And YR        = @YR
              And SEQ       = @SEQ
              And LINE_NO   = @LINE_NO
            If @@ERROR <> 0
            Begin
               Rollback transaction
               raiserror 99999  'SETMANAGE_MTRCD프로시져) Update GEMDPIDT Error 발생.'
               Close cur_SETMANAGE_MTRCD
               deallocate cursor cur_SETMANAGE_MTRCD
               Drop Table #Imsi
               return @@ERROR
            End
            */
 
            /*2004-07-05 아래 프로시져 호출 추가--start*/
            ----------------------------------------------------------------------------------------------------------
            -- 물품재고현황월통계
            -- 자산구분,물품코드,물품부코드,입고일자,재고금액,입고수량,출고수량,반입수량,반출수량,조정수량,입고금액,구분)
            ----------------------------------------------------------------------------------------------------------
            Exec @RET_STATUS = CALQTYGEMTSTDT @Asset_Cls,@Mtr_Cd,@Mtr_SubCd,@PUTIN_DTE,0,0,0,0,@QTY,0,0,'N', @OutMsg output
            -- Exec @RET_STATUS = CALQTYGEMTSTDT @Asset_Cls,@Mtr_Cd,@Mtr_SubCd,@PUTIN_DTE,0,0,0,0,@QTY,0,0,'N', @OutMsg output
            If @RET_STATUS <> 0
            Begin
               Rollback transaction
               raiserror 99999  @OutMsg
               Close cur_SETMANAGE_MTRCD
               deallocate cursor cur_SETMANAGE_MTRCD
               Drop Table #Imsi
               Return @RET_STATUS
            End
 
            ----------------------------------------------------------------------------------------------------------
 -- 이동평균단가 재고 원장의 단가, 수량, 금액, 가용재고 수정
            ----------------------------------------------------------------------------------------------------------
            Exec @RET_STATUS = SETGEMAVPRT @Asset_Cls,@Mtr_Cd,@Mtr_SubCd,@PUTIN_DTE,'',@QTY,@MONY,'AB',0,'-', '', @OutMsg output
            --Exec @RET_STATUS = SETGEMAVPRT @Asset_Cls,@Mtr_Cd,@Mtr_SubCd,@PUTIN_DTE,'',@QTY,@MONY,'AB',0,'-', '', @OutMsg output
            -- Exec @RET_STATUS = SETGEMAVPRT @Asset_Cls,@Mtr_Cd,@Mtr_SubCd,@PUTIN_DTE,'',@QTY,@MONY,'B-',0,'+','A', @OutMsg output
            If @RET_STATUS <> 0
            Begin
               Rollback transaction
               raiserror 99999  @OutMsg
               Close cur_SETMANAGE_MTRCD
               deallocate cursor cur_SETMANAGE_MTRCD
               Drop Table #Imsi
               Return @RET_STATUS
            End
 
            /*2004-07-05 아래 프로시져 호출 추가--end*/
 
        End
        --------------------------------------------------------------------
        -- 불출,불출반납
        --------------------------------------------------------------------
        If @GUBUN In ('3','4','5')
        Begin
/* 2005-01-28
           Update GEMDPODT Set
               TOUT_MONY   = @MONY,
               AVE_PRC     = @AVEPRC
           Where TOUT_CLS  = @PUTIN_CLS
             And DEPT_CD = @Dept_Cd
             And YR      = @YR
             And SEQ     = @SEQ
             And LINE_NO = @LINE_NO
           If @@ERROR <> 0
      Begin
              Rollback transaction
              raiserror 99999  'SETMANAGE_MTRCD프로시져) Update GEMDPIDT Error 발생.'
              Close cur_SETMANAGE_MTRCD
              deallocate cursor cur_SETMANAGE_MTRCD
              Drop Table#Imsi
              return @@ERROR
           End
*/
 
 
           /*2004-07-05 아래 프로시져 호출 추가--start*/
           ----------------------------------------------------------------------------------------------------------
           -- 물품재고현황월통계
           -- (자산구분,물품코드,물품부코드,입고일자,재고금액,입고수량,출고수량,반입수량,반출수량,조정수량,입고금액,구분)
           ----------------------------------------------------------------------------------------------------------
           if @GUBUN = '3'   /*일반불출*/
           begin
              Exec @RET_STATUS = CALQTYGEMTSTDT @Asset_Cls,@Mtr_Cd,@Mtr_SubCd,@PUTIN_DTE,0,0, @QTY,0,0,0,0,'N',  @OutMsg output
           end
           else if @GUBUN = '4'   /*반납불출*/
           begin
              Exec @RET_STATUS = CALQTYGEMTSTDT @Asset_Cls,@Mtr_Cd,@Mtr_SubCd,@PUTIN_DTE,0,0,0,0,@QTY,0,0,'N', @OutMsg output
           end
           else if @GUBUN = '5'   /*재고조정*/
           begin
              Exec @RET_STATUS = CALQTYGEMTSTDT @Asset_Cls,@Mtr_Cd,@Mtr_SubCd,@PUTIN_DTE,0,0,0,0,0,@QTY,0,'N', @OutMsg output
           end
 
           If @RET_STATUS <> 0
           Begin
 
               Rollback transaction
               raiserror 99999  @OutMsg
          Close cur_SETMANAGE_MTRCD
               deallocate cursor cur_SETMANAGE_MTRCD
               Drop Table #Imsi
               Return @RET_STATUS
           End
 
           ----------------------------------------------------------------------------------------------------------
           -- 이동평균단가,재고 원장의 단가, 수량, 금액, 가용재고 수정
           ----------------------------------------------------------------------------------------------------------
           Exec @RET_STATUS = SETGEMAVPRT @Asset_Cls,@Mtr_Cd,@Mtr_SubCd,@PUTIN_DTE,'',@QTY,@MONY,'AB',0,'-', '', @OutMsg output
           If @RET_STATUS <> 0
           Begin
               Rollback transaction
               raiserror 99999  @OutMsg
               Closecur_SETMANAGE_MTRCD
               deallocate cursor cur_SETMANAGE_MTRCD
               Drop Table #Imsi
               Return @RET_STATUS
           End
           /*2004-07-05 아래 프로시져 호출 추가--end*/
 
        End
 
 
        /*2004-07-05입고가 아닐경우 일통계의 금액 재계산-입고일경우는 CALQTYGEMTSTDT에서 생성해줌.. */
        If @GUBUN <> '1'
        begin
           print '일자 : %1!, 금액 : %2!', @PUTIN_DTE, @MONY
 
           update GEMTSTDT
              set TOUT_SUM_MONY = isnull(TOUT_SUM_MONY       , 0) + (case when @GUBUN = '3' then @MONY else 0 end)
                 ,BACK_PUTIN_SUM_MONY  = isnull(BACK_PUTIN_SUM_MONY , 0) + (case when @GUBUN = '4' then @MONY else 0 end)
                 ,BACK_POUT_SUM_MONY   = isnull(BACK_POUT_SUM_MONY  , 0) + (case when @GUBUN = '2' then @MONY else 0 end)
                 ,ADJ_SUM_MONY         = isnull(ADJ_SUM_MONY        , 0) + (case when @GUBUN = '5' then @MONY else 0 end)
            where DTE        = @PUTIN_DTE
 and ASSET_CLS  = @Asset_Cls
              and MTR_CD     = @Mtr_Cd
              and MTR_SUBCD  = @Mtr_SubCd
 
 
           If @@ERROR <> 0
           Begin
              Rollback transaction
              raiserror 99999  'SETMANAGE_MTRCD프로시져) 입고가 아닐경우 일통계의 금액 재계산  Error 발생.'
              Drop Table #Imsi
              return @@ERROR
           End
 
        end
 
 
        select @PRE_STCK_MONY = B_M_STCK_MONY
          from GEMTSTDT
         where DTE        = (select max(DTE)
                               from GEMTSTDT B
                              where B.ASSET_CLS = GEMTSTDT.ASSET_CLS
                                and B.MTR_CD    = GEMTSTDT.MTR_CD
                                and B.MTR_SUBCD = GEMTSTDT.MTR_SUBCD
                                and DTE        <  @PUTIN_DTE )
           and ASSET_CLS  = @Asset_Cls
           and MTR_CD     = @Mtr_Cd
           and MTR_SUBCD  = @Mtr_SubCd
 
 
 
        /*2004-07-05  일통계의 재고금액 재계산 */
    update GEMTSTDT
           set B_M_STCK_MONY = @PRE_STCK_MONY                  +
                               isnull(PUTIN_SUM_MONY       ,0) -
                               isnull(TOUT_SUM_MONY        ,0) +
                               isnull(BACK_PUTIN_SUM_MONY  ,0) -
                               isnull(BACK_POUT_SUM_MONY   ,0) -
                               isnull(ADJ_SUM_MONY         ,0)
 
         where DTE        = @PUTIN_DTE
           and ASSET_CLS  = @Asset_Cls
           and MTR_CD     = @Mtr_Cd
           and MTR_SUBCD  = @Mtr_SubCd
 
        If @@ERROR <> 0
        Begin
           Rollback transaction
           raiserror 99999  'SETMANAGE_MTRCD프로시져) 입고가 아닐경우 일통계의 금액 재계산  Error 발생.'
 Drop Table #Imsi
           return @@ERROR
        End
 
 
 
        Fetch cur_SETMANAGE_MTRCD Into @PUTIN_DTE,@GUBUN,@PUTIN_CLS,@YR,@SEQ,@LINE_NO,@QTY,@MONY
   End  -- while
   Close cur_SETMANAGE_MTRCD
   deallocate cursor cur_SETMANAGE_MTRCD
 --------------------------------------------------------------------------------------------------------------------------
   Drop Table #Imsi
   ----------------------------------------------------------------------------------------------------------
   -- 최종 재고 Move
   ----------------------------------------------------------------------------------------------------------
   Select @TSTCK_QTY = IsNull(T_STCK,0),      --총재고수량
          @AVEPRC    = IsNull(AVE_PRC,0)      --이동평균단가
   From GEMAVPRT
   Where ASSET_CLS= @Asset_Cls
     And MTR_CD   = @Mtr_Cd And MTR_SUBCD= @Mtr_SubCd
     And OCC_DTE  = (Select Max(OCC_DTE) From GEMAVPRT
                     Where ASSET_CLS= @Asset_Cls
                       And MTR_CD   = @Mtr_Cd And MTR_SUBCD = @Mtr_SubCd)
   ----------------------------------------------------------------------------------------------------------
   -- 재고 원장의 단가, 수량, 금액, 가용재고 수정
   ----------------------------------------------------------------------------------------------------------
   Select @TSTCK_MONY = IsNull(@TSTCK_QTY * @AVEPRC,0)
   --------------------------------------------------------------------------------------------------------------------------
   Update GEMDPSRT Set
        CURR_STCK_QTY  = @TSTCK_QTY,          -- 현재고량
        PRC            = @AVEPRC,             -- 재고단가
        CURR_STCK_MONY = @TSTCK_MONY          -- 현재고금액
    Where ASSET_CLS   = @Asset_Cls
      And MTR_CD      = @Mtr_Cd
  And MTR_SUBCD   = @Mtr_SubCd
    If @@ERROR <> 0
    Begin
       Rollback transaction
       raiserror 99999 'SETMANAGE_MTRCD프로시져) Update GEMDPSRT Error 발생.'
       return @@ERROR
    End
 
End

