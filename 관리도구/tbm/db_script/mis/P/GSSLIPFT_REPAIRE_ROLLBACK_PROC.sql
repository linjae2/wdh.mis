/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : GSSLIPFT_REPAIRE_ROLLBACK_PROC                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Oct 17 2005  2:36PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : GSSLIPFT_REPAIRE_ROLLBACK_PROC                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'GSSLIPFT_REPAIRE_ROLLBACK_PROC')
begin
    DROP procedure GSSLIPFT_REPAIRE_ROLLBACK_PROC
end
go
CREATE PROCEDURE GSSLIPFT_REPAIRE_ROLLBACK_PROC
               (  @workYYYYMM       VARCHAR(6) )
AS
BEGIN
-------------------------------------------------------------------------------
-------------------------------------------------------------------------------

    DELETE FROM GCMNDABT WHERE FIS_DTE LIKE @workYYYYMM + '%'

    INSERT INTO GCMNDABT
    SELECT GCMNDABT_REPAIRE_BAK.FIS_DTE, GCMNDABT_REPAIRE_BAK.FUNDS_CD, GCMNDABT_REPAIRE_BAK.DAY_SUM, GCMNDABT_REPAIRE_BAK.TOT_SUM FROM GCMNDABT_REPAIRE_BAK

    DELETE FROM GCMNDABT_REPAIRE_BAK

-------------------------------------------------------------------------------
-------------------------------------------------------------------------------

    DELETE FROM GCSSSDYT
    WHERE FIS_YR = SUBSTRING(@workYYYYMM,1,4)
      AND FIS_MONTH = SUBSTRING(@workYYYYMM,5,2)

    INSERT INTO GCSSSDYT
    SELECT GCSSSDYT_REPAIRE_BAK.FIS_YR, GCSSSDYT_REPAIRE_BAK.FIS_MONTH, GCSSSDYT_REPAIRE_BAK.FIS_DTE, GCSSSDYT_REPAIRE_BAK.ACCT_CD, GCSSSDYT_REPAIRE_BAK.MGTITEM1, GCSSSDYT_REPAIRE_BAK.MGTITEM2, GCSSSDYT_REPAIRE_BAK.MGTITEM3, GCSSSDYT_REPAIRE_BAK.DD_SUM, GCSSSDYT_REPAIRE_BAK.DC_SUM, GCSSSDYT_REPAIRE_BAK.HOSPI FROM GCSSSDYT_REPAIRE_BAK

    DELETE FROM GCSSSDYT_REPAIRE_BAK

-------------------------------------------------------------------------------
-------------------------------------------------------------------------------

    DELETE FROM GCSSSMNT
    WHERE FIS_YR = SUBSTRING(@workYYYYMM,1,4)
      AND FIS_MONTH = SUBSTRING(@workYYYYMM,5,2)

    INSERT INTO GCSSSMNT
    SELECT GCSSSMNT_REPAIRE_BAK.FIS_YR, GCSSSMNT_REPAIRE_BAK.FIS_MONTH, GCSSSMNT_REPAIRE_BAK.ACCT_CD, GCSSSMNT_REPAIRE_BAK.MGTITEM1, GCSSSMNT_REPAIRE_BAK.MGTITEM2, GCSSSMNT_REPAIRE_BAK.MGTITEM3, GCSSSMNT_REPAIRE_BAK.MD_SUM, GCSSSMNT_REPAIRE_BAK.MC_SUM, GCSSSMNT_REPAIRE_BAK.D_REMAINDER, GCSSSMNT_REPAIRE_BAK.C_REMAINDER, GCSSSMNT_REPAIRE_BAK.HOSPI FROM GCSSSMNT_REPAIRE_BAK

    DELETE FROM GCSSSMNT_REPAIRE_BAK

-------------------------------------------------------------------------------
-------------------------------------------------------------------------------
END

