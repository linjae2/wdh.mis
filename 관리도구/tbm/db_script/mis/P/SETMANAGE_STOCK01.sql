/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : SETMANAGE_STOCK01                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Sep  8 2005  8:48PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : SETMANAGE_STOCK01                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'SETMANAGE_STOCK01')
begin
    DROP procedure SETMANAGE_STOCK01
end
go
--- Exec SETMANAGE_STOCK01 '14AA', '2004-09-01', 'ACT100M'
--- Exec SETMANAGE_STOCK01 '14AA', '2004-09-01', 'OFLXE'
--- Exec SETMANAGE_STOCK01 '22BB', '2004-09-01', '3000008'
---------------------------------------------------------------------------------------------
CREATE PROCEDURE SETMANAGE_STOCK01      @Dept_Cd VarChar(05)
                                    , @St_Date VarChar(10) = '2004-09-01'
                                    , @Mtr_Cd VarChar(07) = null
AS
------------------------------------
Declare          @pUDept_cd    VarChar(5),        @pMDept_cd    VarChar(5)
            , @ASSET_CLS    varchar(1),        @pASSET_CLS    VarChar(1)
            , @MTR_CD        varchar(7),     @pMTR_CD    VarChar(7)
            , @MTR_SUBCD            numeric(12,2)
            , @PUTIN_QTY    numeric(12,2)
            , @TOUT_QTY        numeric(12,2)
            , @BPUTIN_QTY    numeric(12,2)
            , @BPOUT_QTY    numeric(12,2)
            , @ADJ_QTY        numeric(12,2)
 c(16, 2)        -- 이월재고금액
            , @IN_MONY        numeric(16, 2)        -- 입고누계금액
            , @TOUT_MONY    numeric(16, 2)        -- 불출누계금액
            , @BPUTIN_MONY    numeric(16, 2)        -- 반입누계금액
            , @BP        -- 조정누계금액
            , @AVE_PRC        numeric(19, 5)
 
create table #tmpGEMTSTDT (
      ASSET_CLS            varchar(1)        not null
    , MTR_CD            varchar(7)        not null
    , MTR_SUBCD            varchar(2)        n
    , MDEPT_CD            varchar(5)        not null
    , MONY                numeric(16,2)    null
    , QTY                numeric(12,2)    not null
)
-----------------------------------------------------------------------------------------------
    -- 입고 이력 등록
    INSERT INTO #tmpGEMTSTDT(
                      INOUT_CLS, MDEPT_CD
                    , ASSET_CLS, MTR_CD, MTR_SUBCD
                    , DTE, MONY, QTY                )
    SELECT      '1' + a.PUTIN_CLS, a.DEPT_CD
 , 0), IsNULL(QTY, 0)
        FROM    GEMDPICT a JOIN GEMDPIDT b
            ON    a.DEPT_CD = @Dept_Cd
            AND    a.PUTIN_CLS = b.PUTIN_CLS
            AND    a.DEPT_CD = b.DEPT_CD
            AND    a.YR = b.YR
            AND    a.SEQ = b.이력 등록
    INSERT INTO #tmpGEMTSTDT(
                      INOUT_CLS, MDEPT_CD
                    , ASSET_CLS, MTR_CD, MTR_SUBCD
                    , DTE, QTY                )
    SELECT      '2' + a.TOUT_CLS, a.DEPT_CD
            , b.ASSET_CLDT b
            ON    a.DEPT_CD = @Dept_Cd
            AND    a.TOUT_CLS = b.TOUT_CLS
            AND    a.DEPT_CD = b.DEPT_CD
            AND    a.YR = b.YR
            AND    a.SEQ = b.SEQ
        WHERE    b.MTR_CD = IsNull(RTRIM(@Mtr_Cd), b.MTR_r
        SELECT      DTE
                , ASSET_CLS, MTR_CD, MTR_SUBCD
                , SUM(                            -- 입고
                    Case INOUT_CLS When '1A' Then QTY Else 0 End)
                , SUM(                            --S When '1C' Then QTY Else 0 End)
                , SUM(                            -- 반출
                    Case INOUT_CLS When '00' Then 0 Else 0 End)
                , SUM(                            -- 조정
                    Case INOUT_CLS Whe 0 End)
                , SUM(                            -- 처방
                    Case INOUT_CLS When '2S' Then QTY Else 0 End)
                , SUM(                            -- 입고금액
                    Case INOUT_CLS When '1A' Then MONY ElT_CLS, MTR_CD, MTR_SUBCD, DTE
 
    Open cur_SETMANAGE_STOCK
    Fetch cur_SETMANAGE_STOCK Into @DTE, @ASSET_CLS, @MTR_CD, @MTR_SUBCD
                                 , @PUTIN_QTY, @TOUT_QTY, @BPUTIN_QTY, @BPOUT_QTY, @ADJ_QTY, @BAD_QTY, @OCS_QTY
 atus != 2
    Begin
        -- 물품코드가 변경되었을때.
        IF Not(        @ASSET_CLS = @pASSET_CLS
                AND @MTR_CD = @pMTR_CD
                AND @MTR_SUBCD = @pMTR_SUBCD)
        BEGIN
            -- Print @MTR_CD
            SELSSET_CLS, @pMTR_CD = @MTR_CD, @pMTR_SUBCD = @MTR_SUBCD
 
            -- 자산관리부 품목별 일통계, 이동평균단가 데이터를 삭제한다.
            DELETE FROM GEMTSTDT WHERE ASSET_CLS = @ASSET_CLS AND MTR_CD = @MTR_CD AND MTR_SUBCD = @MTR_SUBCD AND DTE Not L >= @St_Date
            DELETE FROM GEMAVPRT WHERE ASSET_CLS = @ASSET_CLS AND MTR_CD = @MTR_CD AND MTR_SUBCD = @MTR_SUBCD AND OCC_DTE Not Like '%-00' AND OCC_DTE >= @St_Date
 
            SELECT      @QTY = T_STCK
                    , @AVE_PRC = AVE_
                FROM GEMAVPRT
                WHERE    ASSET_CLS = @ASSET_CLS
                    AND    MTR_CD = @MTR_CD
                    AND    MTR_SUBCD = @MTR_SUBCD
                    AND OCC_DTE = (
                            SELECT MAX(O        AND    MTR_SUBCD = @MTR_SUBCD
                                    AND    OCC_DTE < @St_Date
                            GROUP BY ASSET_CLS, MTR_CD, MTR_SUBCD)
        END
 
        IF(@PUTIN_QTY <> 0)
        BEGIN
        -- 입고 수량/금액?@STCK_MONY = @STCK_MONY + @IN_MONY
            IF(@QTY <> 0)
                SELECT @AVE_PRC = Convert(numeric(19, 5), Floor(@STCK_MONY / @QTY * 100000) / 100000)
        END
 
        SELECT      @QTY            = @QTY - @TOUT_QTY + @BPUTIN_QTY - @B        -- 개별 반올림하고 합산한다.
        SELECT      @TOUT_MONY    =
                        SUM(                            -- 불출금액
                        Case INOUT_CLS When '2B' Then Round(QTY * @AVE_PRC, 0) Else 0 End)
                , @QTY * @AVE_PRC, 0) Else 0 End)
                , @BPOUT_MONY     =
                        SUM(                            -- 반출금액
                        Case INOUT_CLS When '00' Then Round(QTY * @AVE_PRC, 0) Else 0 End)
                , @ADJ_MO @AVE_PRC, 0) Else 0 End)
        FROM #tmpGEMTSTDT
        WHERE    ASSET_CLS = @ASSET_CLS
            AND    MTR_CD = @MTR_CD
            AND    MTR_SUBCD = @MTR_SUBCD
            AND    DTE = @DTE
        GROUP BY ASSET_CLS, MTR_CD, MTR_SUBCD, DT자산을 가질 수 있으므로 이를 조건으로 처리한다.
            IF (@TOUT_QTY <> 0)
                SELECT @TOUT_MONY = @STCK_MONY + @BPUTIN_MONY - @BPOUT_MONY - @ADJ_MONY
            ELSE IF(@BPUTIN_QTY <> 0)
                SELECT @BPUTIN_MONY = @STCK_M(@BPOUT_QTY <> 0)
                SELECT @BPOUT_MONY = @STCK_MONY - @ADJ_MONY
            ELSE IF (@ADJ_QTY <> 0)
                SELECT @BPOUT_MONY = @STCK_MONY
 
            SELECT    @STCK_MONY = 0
        END ELSE
        BEGIN
            SELENY - @ADJ_MONY
        END
 
        INSERT INTO GEMTSTDT( ASSET_CLS, MTR_CD, MTR_SUBCD, DTE, B_M_STCK_QTY, B_M_STCK_MONY
                        , PUTIN_SUM_QTY, TOUT_SUM_QTY, BACK_PUTIN_SUM_QTY, BACK_POUT_SUM_QTY, ADJ_SUM_QTY
 UM_MONY, BACK_POUT_SUM_MONY, ADJ_SUM_MONY)
            VALUES(   @ASSET_CLS, @MTR_CD, @MTR_SUBCD, @DTE, @QTY, @STCK_MONY
                    , @PUTIN_QTY, @TOUT_QTY, @BPUTIN_QTY, @BPOUT_QTY, @ADJ_QTY
                    , @IN_MONY, @TOUT_MONY, @BPUTIN_RT INTO GEMAVPRT(ASSET_CLS, MTR_CD, MTR_SUBCD, OCC_DTE, PRC_CLS, T_STCK, T_STCK_MONY, AVE_PRC)
            VALUES(@ASSET_CLS, @MTR_CD, @MTR_SUBCD, @DTE, CASE @PUTIN_QTY WHEN 0 THEN ' ' ELSE 'A' END, @QTY, @STCK_MONY, @AVE_PRC)
 
        --PRINT     '일?==> 재고 수량 : %1!, 단가 : %2!, 재고자산 : %3!'
        --        ,@QTY, @AVE_PRC, @STCK_MONY, @DTE, @MTR_CD
 
        Fetch cur_SETMANAGE_STOCK Into @DTE, @ASSET_CLS, @MTR_CD, @MTR_SUBCD
                                     , @PUTIN_QTY, @TOUT_QTY,@OCS_QTY
                                     , @IN_MONY
    End  -- while
End

