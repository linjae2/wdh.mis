/* 이미 존재하는 프로시져이면 삭제한다. */
IF EXISTS
  ( select 1
     from sysobjects
    where type = 'P'
      and name = 'GSSLIPFT_REPAIRE_ROLLBACK_PROC')
BEGIN
    DROP PROC GSSLIPFT_REPAIRE_ROLLBACK_PROC
END
GO

CREATE PROCEDURE GSSLIPFT_REPAIRE_ROLLBACK_PROC
               (  @workYYYYMM       VARCHAR(6) )
AS
BEGIN
-------------------------------------------------------------------------------
-------------------------------------------------------------------------------

    DELETE FROM GCMNDABT WHERE FIS_DTE LIKE @workYYYYMM + '%'

    INSERT INTO GCMNDABT
    SELECT * FROM GCMNDABT_REPAIRE_BAK

    DELETE FROM GCMNDABT_REPAIRE_BAK

-------------------------------------------------------------------------------
-------------------------------------------------------------------------------

    DELETE FROM GCSSSDYT
    WHERE FIS_YR = SUBSTRING(@workYYYYMM,1,4)
      AND FIS_MONTH = SUBSTRING(@workYYYYMM,5,2)

    INSERT INTO GCSSSDYT
    SELECT * FROM GCSSSDYT_REPAIRE_BAK

    DELETE FROM GCSSSDYT_REPAIRE_BAK

-------------------------------------------------------------------------------
-------------------------------------------------------------------------------

    DELETE FROM GCSSSMNT
    WHERE FIS_YR = SUBSTRING(@workYYYYMM,1,4)
      AND FIS_MONTH = SUBSTRING(@workYYYYMM,5,2)

    INSERT INTO GCSSSMNT
    SELECT * FROM GCSSSMNT_REPAIRE_BAK

    DELETE FROM GCSSSMNT_REPAIRE_BAK

-------------------------------------------------------------------------------
-------------------------------------------------------------------------------
END
GO


