/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : tmp00001                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Sep  8 2005  8:48PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : tmp00001                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'tmp00001')
begin
    DROP procedure tmp00001
end
go
--- Exec tmp00001 'AAP3'
--
--------------------------------------------------------------------------------------------------------------------------
CREATE PROCEDURE tmp00001(@Mtr_CD            varchar(07) = null)
AS
-----------------------------------------------------------------------------------------------------------------
 Declare
          @TOUT_CLS        varchar(1)
        , @DEPT_CD        varchar(5)
        , @YR            varchar(4)
        , @SEQ            numeric(6)
        , @ASSET_CLS        varchar(1)
        , @MTR_CD            varchar(7)
        , @MTR_SUBCD        varchar(2)
        , @QTY                numeric(12,2)
        , @REAL_STCK        numeric(12,2) , @PREAL_STCK        numeric(12,2)
 -------------------------------------------------------------------------
Begin
    Set nocount on
 
    Declare cur_tmp00001 cursor     -- cursor 선언
    For
        SELECT a.TOUT_CLS, a.DEPT_CD, a.YR, a.SEQ, ASSET_CLS, MTR_CD, MTR_SUBCD, TOU QTY, REAL_STCK
            FROM GEUSDOCT a                JOIN GEUSDODT b
                ON    a.TOUT_CLS    = b.TOUT_CLS
                AND    a.DEPT_CD    = b.DEPT_CD
                AND    a.YR        = b.YR
                AND    a.SEQull(RTrim(@Mtr_CD), MTR_CD)
        ORDER BY  ASSET_CLS, MTR_CD, TOUT_DTE
 
    Open cur_tmp00001
    Fetch cur_tmp00001 Into @TOUT_CLS, @DEPT_CD, @YR, @SEQ, @ASSET_CLS, @MTR_CD, @MTR_SUBCD, @DTE, @QTY, @REAL_STCK
 
    While @@Sqlstatus != 2
 T    @PREAL_STCK = null
        SELECT    @PREAL_STCK = isNull(B_M_STCK_QTY, 0) - isNull(@REAL_STCK, 0) + isNull(@QTY, 0)
        FROM    GEUSDLDT
        WHERE    DTE            <= @DTE
            AND    ASSET_CLS    = @ASSET_CLS
            ANDT_CLS : %1!, MTR_CD : %2!, MTR_SUBCD : %3!', @ASSET_CLS, @MTR_CD, @MTR_SUBCD
        --print  'DTE: %1!, MTR_CD: %2!, QTY : %4!, REAL_STCK : %3!, PREAL_STCK : %5!', @DTE, @MTR_CD, @REAL_STCK, @QTY, @PREAL_STCK
 
        If isNull(@QTY, 0) <> isNull(@PRE
        Begin
            UPDATE GEUSDODT
                SET QTY = @PREAL_STCK
            WHERE    TOUT_CLS    = @TOUT_CLS
                AND    DEPT_CD        = @DEPT_CD
                AND    YR            = @YR
                AND    SEQint  'DTE: %1!, MTR_CD: %2!, QTY : %4!, REAL_STCK : %3!, PREAL_STCK : %5!', @DTE, @MTR_CD, @REAL_STCK, @QTY, @PREAL_STCK
            Exec SETUSER_STOCK01 '14AA', '14AA', @DTE, @MTR_CD
        END
 
        --------------------------------------------------------------------------------
        Fetch cur_tmp00001 Into @TOUT_CLS, @DEPT_CD, @YR, @SEQ, @ASSET_CLS, @MTR_CD, @MTR_SUBCD, @DTE, @QTY, @REAL_STCK
   End  -- while
   Close cur_tmp00001
   deallocate cursor cur_tmp00001
End

