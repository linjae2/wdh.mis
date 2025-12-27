/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : SETGEUSDLDT01                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Sep  8 2005  8:48PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : SETGEUSDLDT01                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'SETGEUSDLDT01')
begin
    DROP procedure SETGEUSDLDT01
end
go
--
--   Exec SETGEUSDLDT01 @RECE_DEPT_CD,@DEPT_CD,@ASSET_CLS,@MTR_CD,@MTR_SUBCD,@TOUT_DTE,@fQty,0,0,0,0,0,0,'N'
--  사용부서품목별 월통계 입고 생성   (입고량,불출량,반납입고량,반납출고량,조정량,불량,OCS량,입력구분)
--
---------------------------------------------------------------------------------------------------------------------------
CREATE PROCEDURE SETGEUSDLDT01      @INOUT_CLS    Char(2)
                                , @UDept_cd        VarChar(05)
                                , @MDepASSET_CLS    VarChar(01)
                                , @MTR_CD        VarChar(07)
                                , @MTR_SUBCD    VarChar(02)
                                , @QTY            numeric(12,2)
                                , @OutMsg--------------------------------
Declare          @PUTIN_QTY    numeric(12,2)
            , @TOUT_QTY        numeric(12,2)
            , @BPUTIN_QTY    numeric(12,2)
            , @BPOUT_QTY    numeric(12,2)
            , @ADJ_QTY        numeric(12,2Begin
    Set nocount on
 
    SELECT      @PUTIN_QTY    = Case @INOUT_CLS When '1A' Then @QTY Else 0 End    -- 입고
            , @TOUT_QTY        = Case @INOUT_CLS When '2B' Then @QTY Else 0 End    -- 출고
            , @BPUTIN_QTY    = Case @INOUT_        , @BPOUT_QTY    = Case @INOUT_CLS When '--' Then @QTY Else 0 End    -- 반출
            , @ADJ_QTY        = Case @INOUT_CLS When '2D' Then @QTY Else 0 End    -- 조정
            , @BAD_QTY        = Case @INOUT_CLS When '--' Then @QTY Else 0 Endn '2S' Then @QTY Else 0 End    -- OCS
 
    UPDATE GEUSDLDT
        SET B_M_STCK_QTY = B_M_STCK_QTY + @PUTIN_QTY - @TOUT_QTY + @BPUTIN_QTY - @BPOUT_QTY - @ADJ_QTY - @BAD_QTY - @OCS_QTY
    WHERE    USE_DEPT_CD = @UDept_cd
        AND    MANA_DEPT_CD =@MTR_CD
        AND    MTR_SUBCD = @MTR_SUBCD
        AND    DTE >= @DTE
 
    IF Exists(
            SELECT 1 FROM GEUSDLDT
            WHERE    USE_DEPT_CD = @UDept_cd
                AND    MANA_DEPT_CD = @MDept_cd
                AND    MTR_CD        UPDATE GEUSDLDT
            SET      PUTIN_SUM_QTY = PUTIN_SUM_QTY + @PUTIN_QTY
                , TOUT_SUM_QTY = TOUT_SUM_QTY + @TOUT_QTY
                , BACK_PUTIN_SUM_QTY = BACK_PUTIN_SUM_QTY + @BPUTIN_QTY
                , BACK_POUT_SUM_Q = ADJ_SUM_QTY + @ADJ_QTY
                , BAD_SUM_QTY = BAD_SUM_QTY + @BAD_QTY
                , OCS_SUM_QTY = OCS_SUM_QTY + @OCS_QTY
        WHERE    USE_DEPT_CD = @UDept_cd
            AND    MANA_DEPT_CD = @MDept_cd
            AND    MTR_CD = @
    END ELSE
    BEGIN
        SELECT @QTY = B_M_STCK_QTY + @PUTIN_QTY - @TOUT_QTY + @BPUTIN_QTY - @BPOUT_QTY - @ADJ_QTY - @BAD_QTY - @OCS_QTY
        FROM GEUSDLDT
        WHERE    USE_DEPT_CD = @UDept_cd
            AND    MANA_DEPT_CD = @MDept_cdUBCD = @MTR_SUBCD
            AND    DTE = (
                SELECT MAX(DTE) FROM GEUSDLDT
                WHERE    USE_DEPT_CD = @UDept_cd
                    AND    MANA_DEPT_CD = @MDept_cd
                    AND    MTR_CD = @MTR_CD
 PT_CD, MANA_DEPT_CD, ASSET_CLS, MTR_CD, MTR_SUBCD, DTE
                                    , B_M_STCK_QTY, PUTIN_SUM_QTY, TOUT_SUM_QTY, BACK_PUTIN_SUM_QTY, BACK_POUT_SUM_QTY
                                    , ADJ_SUM_QTY, BAD_SUM_QTY, OCS_SUM_QTY)
  @MTR_SUBCD, @DTE
                    , @QTY, @PUTIN_QTY, @TOUT_QTY, @BPUTIN_QTY, @BPOUT_QTY, @ADJ_QTY, @BAD_QTY, @OCS_QTY)
    END
        DELETE FROM GEUSDLDT
        WHERE    USE_DEPT_CD = @UDept_cd
            AND    MANA_DEPT_CD = @MDept_cd
 _SUBCD
            AND    DTE = @DTE
            AND    PUTIN_SUM_QTY = 0
            AND TOUT_SUM_QTY = 0
            AND BACK_PUTIN_SUM_QTY = 0
            AND BACK_POUT_SUM_QTY = 0
            AND ADJ_SUM_QTY = 0
            AND BAD_SUM_QTY = 0
