/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : SETMANAGE_STOCK02                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Sep  8 2005  8:48PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : SETMANAGE_STOCK02                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'SETMANAGE_STOCK02')
begin
    DROP procedure SETMANAGE_STOCK02
end
go
--- Exec SETMANAGE_STOCK02 '14AA', '2005-05-01', 'ACT100M'
--- Exec SETMANAGE_STOCK02 '14AA', '2005-05-01', 'OFLXE'
--- Exec SETMANAGE_STOCK02 '22BB', '2005-05-01', '3000008'
---------------------------------------------------------------------------------------------
CREATE PROCEDURE SETMANAGE_STOCK02      @Dept_Cd VarChar(05)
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
            AND    a.SEQ = b.N_DTE >= @St_Date
 
    -- 불출 이력 등록
    INSERT INTO #tmpGEMTSTDT(
                      INOUT_CLS, MDEPT_CD
                    , ASSET_CLS, MTR_CD, MTR_SUBCD
                    , DTE, QTY                )
    SELECT      '2' + a.TOUT_CLS, a.
        FROM    GEMDPOCT a    JOIN GEMDPODT b
            ON    a.DEPT_CD = @Dept_Cd
            AND    a.TOUT_CLS = b.TOUT_CLS
            AND    a.DEPT_CD = b.DEPT_CD
            AND    a.YR = b.YR
            AND    a.SEQ = b.SEQ
        WHERElare cur_SETMANAGE_STOCK cursor     -- cursor 선언
    For
        SELECT      DTE
                , ASSET_CLS, MTR_CD, MTR_SUBCD
                , SUM(                            -- 입고
                    Case INOUT_CLS When '1A' Then QTY Else 0 E Else 0 End)
                , SUM(                            -- 반입
                    Case INOUT_CLS When '1C' Then QTY Else 0 End)
                , SUM(                            -- 반출
                    Case INOUT_CLS When '00' Then 0 Else(                            -- 불량
                    Case INOUT_CLS When '00' Then 0 Else 0 End)
                , SUM(                            -- 처방
                    Case INOUT_CLS When '2S' Then QTY Else 0 End)
                , SUM(OUP BY ASSET_CLS, MTR_CD, MTR_SUBCD, DTE
            ORDER BY ASSET_CLS, MTR_CD, MTR_SUBCD, DTE
 
    Open cur_SETMANAGE_STOCK
    Fetch cur_SETMANAGE_STOCK Into @DTE, @ASSET_CLS, @MTR_CD, @MTR_SUBCD
                                 , @PUTIN_QTY, @TOUY, @BAD_QTY, @OCS_QTY
                                 , @IN_MONY
    While @@Sqlstatus != 2
    Begin
        -- 물품코드가 변경되었을때.
        IF Not(        @ASSET_CLS = @pASSET_CLS
                AND @MTR_CD = @pMTR_CD
                AND @M= 0, @AVE_PRC = 0, @STCK_MONY = 0
                    , @pASSET_CLS = @ASSET_CLS, @pMTR_CD = @MTR_CD, @pMTR_SUBCD = @MTR_SUBCD
 
            -- 자산관리부 품목별 일통계, 이동평균단가 데이터를 삭제한다.
            DELETE FROM GEMTSTDT WHERE ASSET_CLS =AND MTR_SUBCD = @MTR_SUBCD AND DTE Not Like '%-00' AND DTE>= @St_Date
            DELETE FROM GEMAVPRT WHERE ASSET_CLS = @ASSET_CLS AND MTR_CD = @MTR_CD AND MTR_SUBCD = @MTR_SUBCD AND OCC_DTE Not Like '%-00' AND OCC_DTE >= @St_Date
 
            SELECT                , @AVE_PRC = AVE_PRC
                    , @STCK_MONY = T_STCK_MONY
                FROM GEMAVPRT
                WHERE    ASSET_CLS = @ASSET_CLS
                    AND    MTR_CD = @MTR_CD
                    AND    MTR_SUBCD = @MSET_CLS = @ASSET_CLS
                                    AND    MTR_CD = @MTR_CD
                                    AND    MTR_SUBCD = @MTR_SUBCD
                                    AND    OCC_DTE < @St_Date
                            GROUP BY ASSET「?계산한다.
            SELECT @QTY = @QTY + @PUTIN_QTY
            SELECT @STCK_MONY = @STCK_MONY + @IN_MONY
            IF(@QTY <> 0)
                SELECT @AVE_PRC = Convert(numeric(19, 5), ROUND(@STCK_MONY / @QTY, 5)) -- * 100000) / 100000)
 _QTY + @BPUTIN_QTY - @BPOUT_QTY - @ADJ_QTY - @BAD_QTY - @OCS_QTY
 
 
        IF (@DTE < '2005-02-01')
        BEGIN
            -- 개별 반올림하고 합산한다.
            SELECT      @TOUT_MONY    =
                            SUM( 0) Else 0 End)
                    , @BPUTIN_MONY    =
                            SUM(                            -- 반입금액
                            Case INOUT_CLS When '00' Then Round(QTY * @AVE_PRC, 0) Else 0 End)
                    , @BPOUTRC, 0) Else 0 End)
                    , @ADJ_MONY        =
                            SUM(                            -- 조정금액
                            Case INOUT_CLS When '2D' Then Round(QTY *@AVE_PRC, 0) Else 0 End)
            FROM #tmpGEMTCD
                AND    DTE = @DTE
            GROUP BY ASSET_CLS, MTR_CD, MTR_SUBCD, DTE
 
        END ELSE
        BEGIN
            -- 반올림 합산한다.
            SELECT      @TOUT_MONY    = Round(
                            SUM(            , @BPUTIN_MONY    = Round(
                            SUM(                            -- 반입금액
                            Case INOUT_CLS When '00' Then (QTY * @AVE_PRC) Else 0 End), 0)
                    , @BPOUT_MONY     = Round(
 ), 0)
                    , @ADJ_MONY        = Round(
                            SUM(                            -- 조정금액
                            Case INOUT_CLS When '2D' Then (QTY *@AVE_PRC) Else 0 End), 0)
            FROM #tmpGEMTSTDT
 ND    DTE            = @DTE
            GROUP BY ASSET_CLS, MTR_CD, MTR_SUBCD, DTE
        END
 
         IF (@QTY = 0)
        BEGIN
            -- 재고는 없는데 재고자산을 가질 수 있으므로 이를 조건으로 처리한다.
            IF (@TOUT_QTY <> 0)
 _MONY - @ADJ_MONY
            ELSE IF(@BPUTIN_QTY <> 0)
                SELECT @BPUTIN_MONY = @STCK_MONY - @BPOUT_MONY - @ADJ_MONY
            ELSE IF (@BPOUT_QTY <> 0)
                SELECT @BPOUT_MONY = @STCK_MONY - @ADJ_MONY
            ELSE IF (
 
            SELECT    @STCK_MONY = 0
        END ELSE
        BEGIN
            SELECT @STCK_MONY = @STCK_MONY - @TOUT_MONY + @BPUTIN_MONY - @BPOUT_MONY - @ADJ_MONY
        END
 
        INSERT INTO GEMTSTDT( ASSET_CLS, MTR_CD, MTR_SUBCD, DTE, B_QTY, TOUT_SUM_QTY, BACK_PUTIN_SUM_QTY, BACK_POUT_SUM_QTY, ADJ_SUM_QTY
                        , PUTIN_SUM_MONY, TOUT_SUM_MONY, BACK_PUTIN_SUM_MONY, BACK_POUT_SUM_MONY, ADJ_SUM_MONY)
            VALUES(   @ASSET_CLS, @MTR_CD, @MTR_SUBCD, @DTE, @QTY, @STC@TOUT_QTY, @BPUTIN_QTY, @BPOUT_QTY, @ADJ_QTY
                    , @IN_MONY, @TOUT_MONY, @BPUTIN_MONY, @BPOUT_MONY, @ADJ_MONY)
 
        INSERT INTO GEMAVPRT(ASSET_CLS, MTR_CD, MTR_SUBCD, OCC_DTE, PRC_CLS, T_STCK, T_STCK_MONY, AVE_PRC)
            VALUUBCD, @DTE, CASE @PUTIN_QTY WHEN 0 THEN ' ' ELSE 'A' END, @QTY, @STCK_MONY, @AVE_PRC)
 
        --PRINT     '일자 %4! 물품코드 %5!==> 재고 수량 : %1!, 단가 : %2!, 재고자산 : %3!'
        --        ,@QTY, @AVE_PRC, @STCK_MONY, @DTE, @MTR_CD
 
        Feo @DTE, @ASSET_CLS, @MTR_CD, @MTR_SUBCD
                                     , @PUTIN_QTY, @TOUT_QTY, @BPUTIN_QTY, @BPOUT_QTY, @ADJ_QTY, @BAD_QTY, @OCS_QTY
                                     , @IN_MONY
    End  -- while
End

