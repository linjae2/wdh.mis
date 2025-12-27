/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : CALQTYGEMTSTDT01                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Sep  8 2005  8:48PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : CALQTYGEMTSTDT01                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'CALQTYGEMTSTDT01')
begin
    DROP procedure CALQTYGEMTSTDT01
end
go
-- CALQTYGEMTSTDT01 '1A', '1', '4000026', '01', '2004-11-24', 10, 21000
-- CALQTYGEMTSTDT01 '1A', '1', '4000026', '01', '2004-11-24', -10, -21000
-- CALQTYGEMTSTDT01 '1A', '1', '4000026', '01', '2004-10-25', 10, 21000
-------------------------------------------------------------------------------
CREATE PROCEDURE CALQTYGEMTSTDT01
              @INOUT_CLS    VarChar(02)
            , @ASSET_CLS    VarChar(01)
            , @MTR_CD        VarChar(07)
            , @MTR_SUBCD    VarChar(02)
 , @Mony            numeric(16, 2) = 0
AS
-------------------------------------------------------------------------------
Declare          @DTE            VarChar(10)
            , @PUTIN_QTY    numeric(12,2)
            , @TOUT_QTY        numeric(12,    numeric(12,2)
            , @ADJ_QTY        numeric(12,2)
            , @IN_MONY        numeric(16, 2)        -- 입고누계금액
            , @TOUT_MONY    numeric(16, 2)        -- 불출누계금액
            , @BPUTIN_MONY    numeric(16, 2)        --ONY        numeric(16, 2)        -- 조정누계금액
 
Declare          @QTY            numeric(12,2)        -- 이월재고수량
            , @STCK_MONY    numeric(16, 2)        -- 이월재고금액
            , @AVE_PRC        numeric(19, 5)        -- 이동평균단CK_MONY = 0
    SELECT      @QTY            = T_STCK
            , @AVE_PRC        = AVE_PRC
            , @STCK_MONY    = T_STCK_MONY
        FROM GEMAVPRT
        WHERE    ASSET_CLS = @ASSET_CLS
            AND    MTR_CD = @MTR_CD
            AND_CD, MTR_SUBCD
        HAVING OCC_DTE = MAX(OCC_DTE)
 
    SELECT
              @PUTIN_QTY    = Case @INOUT_CLS When '1A' Then @Qty Else 0 End    -- 입고
            , @TOUT_QTY        = Case @INOUT_CLS When '2B' Then @Qty Else 0 End    -- 출고
 en @Qty Else 0 End    -- 반입
            , @BPOUT_QTY    = Case @INOUT_CLS When '2C' Then @Qty Else 0 End    -- 반출
            , @ADJ_QTY        = Case @INOUT_CLS When '2D' Then @Qty Else 0 End    -- 조정
            , @IN_MONY        = Case @INOUT_    SELECT
              @PUTIN_QTY    = @PUTIN_QTY    + PUTIN_SUM_QTY                        -- 입고
            , @TOUT_QTY        = @TOUT_QTY        + TOUT_SUM_QTY                        -- 출고
            , @BPUTIN_QTY    = @BPUTIN_QTY    + BACK_P, @ADJ_QTY        = @ADJ_QTY        + ADJ_SUM_QTY                        -- 조정
            , @IN_MONY        = @IN_MONY        + PUTIN_SUM_MONY                    -- 입고금액
        FROM GEMTSTDT
        WHERE    ASSET_CLS = @ASSET_CLS
        ANDUT_CLS :%1! , PUTIN_QTY : %2!',@INOUT_CLS, @PUTIN_QTY
 
    IF(@PUTIN_QTY <> 0)
    BEGIN
    -- 입고 수량/금액이 있을 경우 이동평균 단가를 계산한다.
        --PRINT 'STCK_MONY : %1!, IN_MONY : %2!', @STCK_MONY, @IN_MONY
        SELECT      @QTY = @QSTCK_MONY = isNull(@STCK_MONY, 0) + @IN_MONY
        --PRINT 'STCK_MONY : %1!, IN_MONY : %2!', @STCK_MONY, @IN_MONY
        IF(@QTY <> 0)
            SELECT @AVE_PRC = Convert(numeric(19, 5), Floor(@STCK_MONY / @QTY * 100000) / 100000)
    END
 
 OUT_QTY + @BPUTIN_QTY - @BPOUT_QTY - @ADJ_QTY
            , @TOUT_MONY    = Round(@TOUT_QTY * @AVE_PRC, 0)
            , @BPUTIN_MONY    = Round(@BPUTIN_QTY * @AVE_PRC, 0)
            , @BPOUT_MONY    = Round(@BPOUT_QTY * @AVE_PRC, 0)
            , @A-- 재고량이 0이면수 재고 자산금액이 있을 수 없다.
    -- 개발당시에는 이러한 로직이 처리되지 않아 어떻게 변경을 해야 할지 고민중이다.
    ---------------------------------------------------------------------------
    IF (@QTY = 0)
    BEGIN
 怜資迷遠?가질 수 있으므로 이를 조건으로 처리한다.
        IF (@TOUT_QTY <> 0)
            SELECT @TOUT_MONY = @STCK_MONY + @BPUTIN_MONY - @BPOUT_MONY - @ADJ_MONY
        ELSE IF(@BPUTIN_QTY <> 0)
            SELECT @BPUTIN_MONY = @STCK_MONY - @BPOUT_BPOUT_QTY <> 0)
            SELECT @BPOUT_MONY = @STCK_MONY - @ADJ_MONY
        ELSE IF (@ADJ_QTY <> 0)
            SELECT @BPOUT_MONY = @STCK_MONY
 
        SELECT    @STCK_MONY = 0
    END ELSE
    BEGIN
        SELECT @STCK_MONY = @STCK_MONY - @_MONY
    END
 
    -- 이동 평균 데이터, 일통계 데이터 삭제/ 입력
    --------------------------------------------------------------------------------
    DELETE    FROM GEMAVPRT
        WHERE    ASSET_CLS = @ASSET_CLS
            AND    MTR_CD = @M
            AND OCC_DTE >= @Ip_Date
 
    DELETE    FROM GEMTSTDT
        WHERE    ASSET_CLS = @ASSET_CLS
            AND    MTR_CD = @MTR_CD
            AND    MTR_SUBCD = @MTR_SUBCD
            AND DTE = @Ip_Date
 
 
    IF Not(@PUTIN_QTY = 0 ANADJ_QTY = 0)
    Begin
        INSERT INTO GEMAVPRT(ASSET_CLS, MTR_CD, MTR_SUBCD, OCC_DTE, PRC_CLS, T_STCK, T_STCK_MONY, AVE_PRC)
            VALUES(@ASSET_CLS, @MTR_CD, @MTR_SUBCD, @Ip_Date, CASE @PUTIN_QTY WHEN 0 THEN ' ' ELSE 'A' END, @QTY, @STCK_MO    INSERT INTO GEMTSTDT( ASSET_CLS, MTR_CD, MTR_SUBCD, DTE, B_M_STCK_QTY, B_M_STCK_MONY
                        , PUTIN_SUM_QTY, TOUT_SUM_QTY, BACK_PUTIN_SUM_QTY, BACK_POUT_SUM_QTY, ADJ_SUM_QTY
                        , PUTIN_SUM_MONY, TOUT_SUM_MONY, B ADJ_SUM_MONY)
            VALUES(   @ASSET_CLS, @MTR_CD, @MTR_SUBCD, @Ip_Date, @QTY, @STCK_MONY
                    , @PUTIN_QTY, @TOUT_QTY, @BPUTIN_QTY, @BPOUT_QTY, @ADJ_QTY
                    , @IN_MONY, @TOUT_MONY, @BPUTIN_MONY, @BPOUT_MONY, @ADJ_TDT01 cursor     -- cursor 선언
    For
        SELECT      @DTE            = DTE
                , @PUTIN_QTY    = PUTIN_SUM_QTY                        -- 입고
                , @TOUT_QTY        = TOUT_SUM_QTY                        -- 출고
 반출
                , @ADJ_QTY        = ADJ_SUM_QTY                        -- 조정
                , @IN_MONY        = PUTIN_SUM_MONY                    -- 입고금액
            FROM GEMTSTDT
            WHERE    ASSET_CLS = @ASSET_CLS
 STDT01
    Fetch cur_CALQTYGEMTSTDT01 Into @DTE, @PUTIN_QTY, @TOUT_QTY, @BPUTIN_QTY, @BPOUT_QTY, @ADJ_QTY, @IN_MONY
 
    While @@Sqlstatus != 2
    Begin
        IF(@PUTIN_QTY <> 0)
        BEGIN
        -- 입고 수량/금액이 있을 경우 이동평균 단가퇤Y = @QTY + @PUTIN_QTY
                    , @STCK_MONY = @STCK_MONY + @IN_MONY
            IF(@QTY <> 0)
                SELECT @AVE_PRC = Convert(numeric(19, 5), Floor(@STCK_MONY / @QTY * 100000) / 100000)
        END
 
        SELECT      @QTY_QTY
                , @TOUT_MONY    = Round(@TOUT_QTY * @AVE_PRC, 0)
                , @BPUTIN_MONY    = Round(@BPUTIN_QTY * @AVE_PRC, 0)
                , @BPOUT_MONY    = Round(@BPOUT_QTY * @AVE_PRC, 0)
                , @ADJ_MONY        = Round(@A있을 수 없다.
        -- 개발당시에는 이러한 로직이 처리되지 않아 어떻게 변경을 해야 할지 고민중이다.
        --------------------------------------------------------------------------------
        IF (@QTY = 0)
        BEGIN
            -- 재고는 ?이를 조건으로 처리한다.
            IF (@TOUT_QTY <> 0)
                SELECT @TOUT_MONY = @STCK_MONY + @BPUTIN_MONY - @BPOUT_MONY - @ADJ_MONY
            ELSE IF(@BPUTIN_QTY <> 0)
                SELECT @BPUTIN_MONY = @STCK_MONY - @BPOUT_MONY - @ADSELECT @BPOUT_MONY = @STCK_MONY - @ADJ_MONY
            ELSE IF (@ADJ_QTY <> 0)
                SELECT @BPOUT_MONY = @STCK_MONY
 
            SELECT    @STCK_MONY = 0
        END ELSE
        BEGIN
            SELECT @STCK_MONY = @STCK_MONY - @TOUT_
        -- 이동평균 데이터 입력
        INSERT INTO GEMAVPRT(ASSET_CLS, MTR_CD, MTR_SUBCD, OCC_DTE, PRC_CLS, T_STCK, T_STCK_MONY, AVE_PRC)
            VALUES(@ASSET_CLS, @MTR_CD, @MTR_SUBCD, @DTE, CASE @PUTIN_QTY WHEN 0 THEN ' ' ELSE 'A' END, @QTY, @S
        -- 일통계 데이터 수정
        UPDATE GEMTSTDT
            SET      B_M_STCK_QTY            = @QTY
                , B_M_STCK_MONY            = @STCK_MONY
                , PUTIN_SUM_QTY            = @PUTIN_QTY
                , TOUT_SUM_QTYUT_QTY
                , ADJ_SUM_QTY            = @ADJ_QTY
                , PUTIN_SUM_MONY        = @IN_MONY
                , TOUT_SUM_MONY            = @TOUT_MONY
                , BACK_PUTIN_SUM_MONY    = @BPUTIN_MONY
                , BACK_POUT_LS
                AND    MTR_CD        = @MTR_CD
                AND MTR_SUBCD    = @MTR_SUBCD
                AND DTE            = @DTE
 
        Fetch cur_CALQTYGEMTSTDT01 Into @DTE, @PUTIN_QTY, @TOUT_QTY, @BPUTIN_QTY, @BPOUT_QTY, @ADJ_QTY, @IN_MONCALQTYGEMTSTDT01
End

