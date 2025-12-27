/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : STOCK_CHECK                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Sep  8 2005  8:48PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : STOCK_CHECK                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'STOCK_CHECK')
begin
    DROP procedure STOCK_CHECK
end
go
--- Exec STOCK_CHECK '14AA', '2004-09-01', 'ACT100M'
--- Exec STOCK_CHECK '14AA', '2004-09-01', 'OFLXE'
--- Exec STOCK_CHECK '22BB', '2004-09-01', '3000008'
---------------------------------------------------------------------------------------------
CREATE PROCEDURE STOCK_CHECK          @Dept_Cd VarChar(05)
                                    , @St_Date VarChar(10) = '2004-09-01'
                                    , @Mtr_Cd VarChar(07) = null
AS
-------------------------------------------------Dept_cd    VarChar(5),        @pMDept_cd    VarChar(5)
            , @ASSET_CLS    varchar(1),        @pASSET_CLS    VarChar(1)
            , @MTR_CD        varchar(7),     @pMTR_CD    VarChar(7)
            , @MTR_SUBCD    varchar(2),        @pMTR_SUB@PUTIN_QTY    numeric(12,2)
            , @TOUT_QTY        numeric(12,2)
            , @BPUTIN_QTY    numeric(12,2)
            , @BPOUT_QTY    numeric(12,2)
            , @ADJ_QTY        numeric(12,2)
            , @BAD_QTY        numeric(12,2)
 액
            , @IN_MONY        numeric(16, 2)        -- 입고누계금액
            , @TOUT_MONY    numeric(16, 2)        -- 불출누계금액
            , @BPUTIN_MONY    numeric(16, 2)        -- 반입누계금액
            , @BPOUT_MONY    numeric(16, 2) @AVE_PRC        numeric(19, 5)
 
            , @B_M_STCK_QTY numeric(12,2), @B_M_STCK_MONY numeric(16, 2), @B_AVE_PRC numeric(19, 5)
 
create table #tmpGEMTSTDT (
      ASSET_CLS            varchar(1)        not null
    , MTR_CDt null
    , DTE                varchar(10)        not null
    , INOUT_CLS            Char(2)            not Null
    , MDEPT_CD            varchar(5)        not null
    , MONY                numeric(16,2)    null
    , QTY                numeric(1-----------------------------------------------
Begin
    --Set nocount on
 
    -- 입고 이력 등록
    INSERT INTO #tmpGEMTSTDT(
                      INOUT_CLS, MDEPT_CD
                    , ASSET_CLS, MTR_CD, MTR_SUBCD
                    , DTE,D
            , b.ASSET_CLS, b.MTR_CD, b.MTR_SUBCD
            , PUTIN_DTE,IsNull(PUTIN_MONY, 0), IsNULL(QTY, 0)
        FROM    GEMDPICT a JOIN GEMDPIDT b
            ON    a.DEPT_CD = @Dept_Cd
            AND    a.PUTIN_CLS = b.PUTIN_CLS
 EQ = b.SEQ
        WHERE    b.MTR_CD = IsNull(RTRIM(@Mtr_Cd), b.MTR_CD)
            AND    PUTIN_DTE >= @St_Date
 
    -- 불출 이력 등록
    INSERT INTO #tmpGEMTSTDT(
                      INOUT_CLS, MDEPT_CD
                    , ASSET_CLS, MTR_CD,CLS, a.DEPT_CD
            , b.ASSET_CLS, b.MTR_CD, b.MTR_SUBCD
            , TOUT_DTE, QTY
        FROM    GEMDPOCT a    JOIN GEMDPODT b
            ON    a.DEPT_CD = @Dept_Cd
            AND    a.TOUT_CLS = b.TOUT_CLS
            AND    a.DEPT_CDTR_CD = IsNull(RTRIM(@Mtr_Cd), b.MTR_CD)
            AND TOUT_DTE >= @St_Date AND QTY <> 0
            --AND    a.TOUT_CLS <> 'C'
 
 
    select @QTY = count(1) from #tmpGEMTSTDT
    print 'Count %1!', @QTY
    select @QTY = 0
 
    Declare cur_SETM선언
    For
         SELECT      DTE
                , ASSET_CLS, MTR_CD, MTR_SUBCD
                , SUM(                            -- 입고
                    Case INOUT_CLS When '1A' Then QTY    Else    0 End)
                , SUM(Case INOUT_CLS When '1C' Then QTY    Else    0 End)
                , SUM(                            -- 반출
                    Case INOUT_CLS When '00' Then 0        Else    0 End)
                , SUM(                            -- 조정
 0' Then 0        Else    0 End)
                , SUM(                            -- 처방
                    Case INOUT_CLS When '2S' Then QTY    Else    0 End)
                , SUM(                            -- 입고금액
                    Case IN        ORDER BY ASSET_CLS, MTR_CD, MTR_SUBCD, DTE
 
 
    Open cur_SETMANAGE_STOCK
    Fetch cur_SETMANAGE_STOCK Into @DTE, @ASSET_CLS, @MTR_CD, @MTR_SUBCD
                                 , @PUTIN_QTY, @TOUT_QTY, @BPUTIN_QTY, @BPOUT_QTY, @ADJ_QTY, @BY
 
    While @@Sqlstatus != 2
    Begin
        -- 물품코드가 변경되었을때.
        IF Not(        @ASSET_CLS    = @pASSET_CLS
                AND @MTR_CD        = @pMTR_CD
                AND @MTR_SUBCD    = @pMTR_SUBCD)
        BEGIN
  0, @STCK_MONY = 0
                    , @pASSET_CLS = @ASSET_CLS, @pMTR_CD = @MTR_CD, @pMTR_SUBCD = @MTR_SUBCD
 
            SELECT      @QTY = T_STCK
                    , @AVE_PRC = AVE_PRC
                    , @STCK_MONY = T_STCK_MONY
 D = @MTR_CD
                    AND    MTR_SUBCD = @MTR_SUBCD
                    AND OCC_DTE = (
                            SELECT MAX(OCC_DTE) FROM GEMAVPRT
                                WHERE    ASSET_CLS = @ASSET_CLS
     GROUP BY ASSET_CLS, MTR_CD, MTR_SUBCD)
 
        End
 
        IF(@PUTIN_QTY <> 0)
        BEGIN
        -- 입고 수량/금액이 있을 경우 이동평균 단가를 계산한다.
            SELECT    @QTY = @QTY + @PUTIN_QTY
            SELECT    @STCK_MONY = @SAVE_PRC = Convert(numeric(19, 5), ROUND(@STCK_MONY / @QTY, 5)) -- * 100000) / 100000)
 
            --Print @DTE
            --Print '%1!', @AVE_PRC
        END
 
        SELECT      @QTY            = @QTY - @TOUT_QTY + @BPUTIN_QTY - @BPOUT_QTY - @ADJ < '2005-02-01')
        BEGIN
            -- 개별 반올림하고 합산한다.
            SELECT      @TOUT_MONY    =
                            SUM(                            -- 불출금액
                            Case INOUT_CLS When '2B' Then Round(QTse INOUT_CLS When '00' Then Round(QTY * @AVE_PRC, 0) Else 0 End)
                    , @BPOUT_MONY     =
                            SUM(                            -- 반출금액
                            Case INOUT_CLS When '00' Then Round(QTY * @AVE_ase INOUT_CLS When '2D' Then Round(QTY *@AVE_PRC, 0) Else 0 End)
            FROM #tmpGEMTSTDT
            WHERE    ASSET_CLS = @ASSET_CLS
                AND    MTR_CD = @MTR_CD
                AND    MTR_SUBCD = @MTR_SUBCD
                AND    DTLSE
        BEGIN
            -- 반올림 합산한다.
            SELECT      @TOUT_MONY    = Round(
                            SUM(                            -- 불출금액
                            Case INOUT_CLS When '2B' Then (QTY * @AVE_PRC) Else 0 When '00' Then (QTY * @AVE_PRC) Else 0 End), 0)
                    , @BPOUT_MONY     = Round(
                            SUM(                            -- 반출금액
                            Case INOUT_CLS When '00' Then (QTY * @AVE_PRC) Else 0 EnOUT_CLS When '2D' Then (QTY *@AVE_PRC) Else 0 End), 0)
            FROM #tmpGEMTSTDT
            WHERE    ASSET_CLS    = @ASSET_CLS
                AND    MTR_CD        = @MTR_CD
                AND    MTR_SUBCD    = @MTR_SUBCD
                ANDQTY = 0)
        BEGIN
            -- 재고는 없는데 재고자산을 가질 수 있으므로 이를 조건으로 처리한다.
            IF (@TOUT_QTY <> 0)
                SELECT @TOUT_MONY = @STCK_MONY + @BPUTIN_MONY - @BPOUT_MONY - @ADJ_MONY
            ELSE IF(@BPUTIMONY - @BPOUT_MONY - @ADJ_MONY
            ELSE IF (@BPOUT_QTY <> 0)
                SELECT @BPOUT_MONY = @STCK_MONY - @ADJ_MONY
            ELSE IF (@ADJ_QTY <> 0)
                SELECT @BPOUT_MONY = @STCK_MONY
 
            SELECT    @STCK_MONY =ONY - @TOUT_MONY + @BPUTIN_MONY - @BPOUT_MONY - @ADJ_MONY
        END
 
        --IF @DTE <= '2005-07-99' AND NOT(@PUTIN_QTY = 0 and @TOUT_QTY = 0 and @BPUTIN_QTY = 0 and @BPOUT_QTY = 0 and @ADJ_QTY = 0 and @BAD_QTY = 0 and @OCS_QTY = 0)
        --BEGIM_STCK_QTY = 0, @B_M_STCK_MONY = 0, @B_AVE_PRC = 0
 
            SELECT @B_M_STCK_QTY = isNull(B_M_STCK_QTY, 0), @B_M_STCK_MONY = isNull(B_M_STCK_MONY, 0)
            FROM    GEMTSTDT
            WHERE    ASSET_CLS    = @ASSET_CLS
 CD
                AND    DTE            = @DTE
 
            IF @B_M_STCK_QTY <> @QTY OR @B_M_STCK_MONY <> @STCK_MONY
            BEGIN
                Print '통, 일자 %1! 물품 MTRCD = %2!', @DTE, @MTR_CD
                Print '            %1!, %2!'
            END
 
            SELECT @B_M_STCK_QTY = 0, @B_M_STCK_MONY = 0, @B_AVE_PRC = 0
 
            SELECT @B_M_STCK_QTY = T_STCK, @B_M_STCK_MONY = T_STCK_MONY, @B_AVE_PRC = AVE_PRC
            FROM    GEMAVPRT
            WHERE    ASSET_CLSSUBCD    = @MTR_SUBCD
                AND    OCC_DTE        = @DTE
 
            IF @B_M_STCK_QTY <> @QTY OR @B_M_STCK_MONY <> @STCK_MONY OR ROUND(@AVE_PRC, 4) <> ROUND(@B_AVE_PRC, 4)
            BEGIN
                Print '평, 일자 %1! 물품 MTRC_M_STCK_QTY, @B_M_STCK_MONY, @B_AVE_PRC
                Print '            %1!, %2!, %3!', @QTY, @STCK_MONY, @AVE_PRC
            END
        --END
 
        Fetch cur_SETMANAGE_STOCK Into @DTE, @ASSET_CLS, @MTR_CD, @MTR_SUBCD
 QTY, @BAD_QTY, @OCS_QTY
                                     , @IN_MONY
    End
End

