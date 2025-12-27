/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : SETUSER_STOCK01                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Sep  8 2005  8:48PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : SETUSER_STOCK01                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'SETUSER_STOCK01')
begin
    DROP procedure SETUSER_STOCK01
end
go
--    Exec SETUSER_STOCK01 '14AA', '14AA', '2004-09-01', 'ABM1'
--    Exec SETUSER_STOCK01 '13DA', '22BB', '2004-09-01', '2000034'
---------------------------------------------------------------------------------------------
CREATE PROCEDURE SETUSER_S      @UDept_cd    VarChar(05)
                                    , @MDept_cd    VarChar(05)
                                    , @St_Date    VarChar(10) = '2004-09-01'
                                    , @Mtr_Cd    VarChar(07) = NULL
AS
--------  @pUDept_cd    VarChar(5),        @pMDept_cd    VarChar(5)
            , @ASSET_CLS    varchar(1),        @pASSET_CLS    VarChar(1)
            , @MTR_CD        varchar(7),     @pMTR_CD    VarChar(7)
            , @MTR_SUBCD    varchar(2),        @pMT            , @PUTIN_QTY    numeric(12,2)
            , @TOUT_QTY        numeric(12,2)
            , @BPUTIN_QTY    numeric(12,2)
            , @BPOUT_QTY    numeric(12,2)
            , @ADJ_QTY        numeric(12,2)
            , @BAD_QTY        numeCLS            varchar(1)        not null
    , MTR_CD            varchar(7)        not null
    , MTR_SUBCD            varchar(2)        not null
    , DTE                varchar(10)        not null
    , INOUT_CLS            Char(2)            not N12,2)    not null
    , constraint #tmpGEUSDLDT_PK primary key clustered (ASSET_CLS, MTR_CD, MTR_SUBCD, DTE, INOUT_CLS)
)
---------------------------------------------------------------------------------------------
Begin
    Set nocount on
    --SE()
 
-- 입고이력 등록
    INSERT INTO #tmpGEUSDLDT(
                      INOUT_CLS, UDEPT_CD, MDEPT_CD
                    , ASSET_CLS, MTR_CD, MTR_SUBCD
                    , DTE, QTY                                )
    SELECT      '1' + a.PUTIN_PUTIN_DTE, SUM(IsNULL(QTY, 0))
        FROM    GEUSDICT a JOIN GEUSDIDT b
            ON    a.DEPT_CD = @UDept_cd
            AND    a.PUTIN_CLS = b.PUTIN_CLS
            AND    a.DEPT_CD = b.DEPT_CD
            AND    a.YR = b.YR
            AND    MANA_DEPT_CD = IsNull(RTRIM(@MDept_cd), MANA_DEPT_CD)
            AND    b.ASSET_CLS = c.ASSET_CLS
            AND    b.MTR_CD = c.MTR_CD
            AND    b.MTR_SUBCD = c.MTR_SUBCD
        WHERE    b.MTR_CD    = IsNull(RTRIM(@Mtr_Cd), b.MTR_CD)
    GROUP BY    a.PUTIN_CLS, a.DEPT_CD, PUTIN_DTE, b.ASSET_CLS, b.MTR_CD, b.MTR_SUBCD, c.MANA_DEPT_CD
 
    -- 불출이력 등록
    INSERT INTO #tmpGEUSDLDT(
                      INOUT_CLS, UDEPT_CD, MDEPT_CD
                    , ASSET_CLS, MTR_CD, MT      '2' + a.TOUT_CLS, a.DEPT_CD, c.MANA_DEPT_CD
            , b.ASSET_CLS, b.MTR_CD, b.MTR_SUBCD
            , TOUT_DTE, SUM(IsNULL(QTY, 0))
        FROM    GEUSDOCT a JOIN GEUSDODT b
            ON    a.DEPT_CD = @UDept_cd
            AND    a.TOAND    a.YR = b.YR
            AND    a.SEQ = b.SEQ JOIN GEUSDSTT c
            ON    a.DEPT_CD = USE_DEPT_CD
            AND    MANA_DEPT_CD = IsNull(RTRIM(@MDept_cd), MANA_DEPT_CD)
            AND    b.ASSET_CLS = c.ASSET_CLS
            AND    b.MTR_CD    = IsNull(RTRIM(@Mtr_Cd), b.MTR_CD)
            AND    a.TOUT_DTE >= @St_Date
            AND    b.QTY <> 0
    GROUP BY    a.TOUT_CLS, a.DEPT_CD, TOUT_DTE, b.ASSET_CLS, b.MTR_CD, b.MTR_SUBCD, c.MANA_DEPT_CD
 
    Declare cur_USER_STOCK cursorELECT      UDEPT_CD, MDEPT_CD, DTE
                , ASSET_CLS, MTR_CD, MTR_SUBCD
                , SUM(                            -- 입고
                    Case INOUT_CLS When '1A' Then QTY Else 0 End)
                , SUM(    Case INOUT_CLS When '1C' Then QTY Else 0 End)
                , SUM(                            -- 반출
                    Case INOUT_CLS When '00' Then 0 Else 0 End)
                , SUM(                            -- 조정
                    C0' Then 0 Else 0 End)
                , SUM(                            -- 처방
                    Case INOUT_CLS When '2S' Then QTY Else 0 End)
 
            FROM #tmpGEUSDLDT
            GROUP BY UDEPT_CD, MDEPT_CD, DTE, ASSET_CLS, MTR_CD, MTR_SUBCn cur_USER_STOCK
    Fetch cur_USER_STOCK Into @UDept_cd, @MDept_cd, @DTE, @ASSET_CLS, @MTR_CD, @MTR_SUBCD
                            , @PUTIN_QTY, @TOUT_QTY, @BPUTIN_QTY, @BPOUT_QTY, @ADJ_QTY, @BAD_QTY, @OCS_QTY
 
    While @@Sqlstatus != 2
    Begiin
            Rollback transaction
            raiserror 99999 'SETUSER_STOCK프로시져) cursor GEUSDODT Error 발생.'
            Close cur_USER_STOCK
            deallocate cursor cur_USER_STOCK
            return -1
        End
 
        -- 사용부ept_cd AND @MDept_cd = @pMDept_cd)
        BEGIN
            -- PRINT 'DELETE'
            DELETE FROM GEUSDLDT
                WHERE    USE_DEPT_CD = @UDept_cd
                    AND MANA_DEPT_CD = @MDept_cd
                    AND    MTR_CD    =D    DTE >= @St_Date
            -- PRINT      'USE_DEPT_CD %1!, MANA_DEPT_CD %2!, MTR_CD %3!, DTE %4!'
            --         , @UDept_cd, @MDept_cd, @Mtr_Cd, @DTE
        END
 
        IF Not(        @UDept_cd = @pUDept_cd
                AND    @M @MTR_CD = @pMTR_CD
                AND @MTR_SUBCD = @pMTR_SUBCD)
        BEGIN
            SELECT      @pUDept_cd = @UDept_cd, @pMDept_cd = @MDept_cd, @QTY = 0
                    , @pASSET_CLS = @ASSET_CLS, @pMTR_CD = @MTR_CD, @pMTR_SUBCD = @MTR_SUBDEPT_CD = @UDept_cd
                    AND    MANA_DEPT_CD = @MDept_cd
                    AND    ASSET_CLS = @ASSET_CLS
                    AND    MTR_CD = @MTR_CD
                    AND    MTR_SUBCD = @MTR_SUBCD
                    AND    DTE NOTWHERE    USE_DEPT_CD = @UDept_cd
                    AND    MANA_DEPT_CD = @MDept_cd
                    AND    ASSET_CLS = @ASSET_CLS
                    AND    MTR_CD = @MTR_CD
                    AND    MTR_SUBCD = @MTR_SUBCD
                    A                                AND    MANA_DEPT_CD = @MDept_cd
                                    AND    ASSET_CLS = @ASSET_CLS
                                    AND    MTR_CD = @MTR_CD
                                    AND    MTR_SUBCD = @MTR_SUIN_QTY - @TOUT_QTY + @BPUTIN_QTY - @BPOUT_QTY - @ADJ_QTY - @BAD_QTY - @OCS_QTY
        --SELECT @DTE, @QTY, @PUTIN_QTY, @TOUT_QTY, @BPUTIN_QTY, @BPOUT_QTY, @ADJ_QTY, @BAD_QTY, @OCS_QTY
        INSERT INTO GEUSDLDT( USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS,SUBCD, DTE
                            , B_M_STCK_QTY, PUTIN_SUM_QTY, TOUT_SUM_QTY, BACK_PUTIN_SUM_QTY, BACK_POUT_SUM_QTY
                            , ADJ_SUM_QTY, BAD_SUM_QTY, OCS_SUM_QTY)
                VALUES(   @UDept_cd, @MDept_cd, @ASSET_CLS, @OUT_QTY + @OCS_QTY, @BPUTIN_QTY, @BPOUT_QTY, @ADJ_QTY, @BAD_QTY, 0)
/*
        INSERT INTO GEUSDLDT( USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS, MTR_CD, MTR_SUBCD, DTE
                            , B_M_STCK_QTY, PUTIN_SUM_QTY, TOUT_SUM_QTY, BACK_PUTIN_SUM_QT        , ADJ_SUM_QTY, BAD_SUM_QTY, OCS_SUM_QTY)
                VALUES(   @UDept_cd, @MDept_cd, @ASSET_CLS, @MTR_CD, @MTR_SUBCD, @DTE
                        , @QTY, @PUTIN_QTY, @TOUT_QTY, @BPUTIN_QTY, @BPOUT_QTY, @ADJ_QTY, @BAD_QTY, @OCS_QTY)
*/
 @MDept_cd, @DTE, @ASSET_CLS, @MTR_CD, @MTR_SUBCD
                                   , @PUTIN_QTY, @TOUT_QTY, @BPUTIN_QTY, @BPOUT_QTY, @ADJ_QTY, @BAD_QTY, @OCS_QTY
    End  -- while
/*    SELECT * FROM GEUSDLDT
    WHERE    USE_DEPT_CD = @UDept_cd
 TR_CD    = IsNull(RTRIM(@Mtr_Cd), MTR_CD)*/
    --SELECT getdate()
End

