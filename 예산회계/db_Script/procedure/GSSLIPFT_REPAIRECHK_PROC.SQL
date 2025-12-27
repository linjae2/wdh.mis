/* 이미 존재하는 프로시져이면 삭제한다. */
IF EXISTS
  ( select 1
     from sysobjects
    where type = 'P'
      and name = 'GSSLIPFT_REPAIRECHK_PROC')
BEGIN
    DROP PROC GSSLIPFT_REPAIRECHK_PROC
END
GO

CREATE PROCEDURE GSSLIPFT_REPAIRECHK_PROC
               (  @workYYYYMM       VARCHAR(6) )
AS
BEGIN
-------------------------------------------------------------------------------
-------------------------------------------------------------------------------
-- 신규생성건과 상호 금액이 틀린건 검색.
 SELECT 'DAY', M.FIS_DTE, M.FUNDS_CD, M.DAY_SUM, M.TOT_SUM, D.DAY_SUM, D.TOT_SUM
 FROM GCMNDABT_REPAIRE_BAK M, GCMNDABT D
 WHERE M.FIS_DTE = D.FIS_DTE
 AND M.FUNDS_CD = D.FUNDS_CD
 AND M.DAY_SUM <> D.DAY_SUM
 UNION ALL
 SELECT 'TOT', M.FIS_DTE, M.FUNDS_CD, M.DAY_SUM, M.TOT_SUM, D.DAY_SUM, D.TOT_SUM
 FROM GCMNDABT_REPAIRE_BAK M, GCMNDABT D
 WHERE M.FIS_DTE = D.FIS_DTE
 AND M.FUNDS_CD = D.FUNDS_CD
 AND M.TOT_SUM <> D.TOT_SUM
 ORDER BY 1, 3, 2

-- 새로생성된 건과 기존에 있던 건의 건수비교.
 SELECT M.*
   FROM GCMNDABT_REPAIRE_BAK M
  WHERE NOT EXISTS ( SELECT 1 FROM GCMNDABT D
                  WHERE M.FIS_DTE = D.FIS_DTE
                    AND M.FUNDS_CD = D.FUNDS_CD
                    AND D.FIS_DTE LIKE @workYYYYMM + '%' )

-------------------------------------------------------------------------------
-------------------------------------------------------------------------------

-- 신규생성건과 상호 금액이 틀린건 검색.
 SELECT C.ACCT_CD, C.ACCT_NM, C.IN_ACCT_YN, M.*, D.*
 FROM GCSSSDYT_REPAIRE_BAK M, GCSSSDYT D, GCCACCTT C
 WHERE M.FIS_DTE = D.FIS_DTE
 AND  M.ACCT_CD = D.ACCT_CD
 AND M.HOSPI = D.HOSPI
 AND ISNULL(M.MGTITEM1,'*') = ISNULL(D.MGTITEM1,'*')
 AND ISNULL(M.MGTITEM2,'*') = ISNULL(D.MGTITEM2,'*')
 AND ISNULL(M.MGTITEM3,'*') = ISNULL(D.MGTITEM3,'*')
 AND (M.DD_SUM <> D.DD_SUM OR M.DC_SUM <> D.DC_SUM)
 AND M.ACCT_CD = C.ACCT_CD

-- 새로생성된 건과 기존에 있던 건의 건수비교.
 SELECT C.ACCT_CD, C.ACCT_NM, C.IN_ACCT_YN, M.*
   FROM GCSSSDYT_REPAIRE_BAK M, GCCACCTT C
  WHERE NOT EXISTS ( SELECT 1 FROM GCSSSDYT D
                  WHERE M.FIS_DTE = D.FIS_DTE
                    AND M.ACCT_CD = D.ACCT_CD
                    AND M.HOSPI = D.HOSPI
                    AND ISNULL(M.MGTITEM1,'*') = ISNULL(D.MGTITEM1,'*')
                    AND ISNULL(M.MGTITEM2,'*') = ISNULL(D.MGTITEM2,'*')
                    AND ISNULL(M.MGTITEM3,'*') = ISNULL(D.MGTITEM3,'*')
                    AND D.FIS_DTE LIKE @workYYYYMM + '%' )
 AND M.ACCT_CD = C.ACCT_CD

-------------------------------------------------------------------------------
-------------------------------------------------------------------------------

-- 신규생성건과 상호 금액이 틀린건 검색.
 SELECT C.ACCT_CD, C.ACCT_NM, C.IN_ACCT_YN, M.*, D.*
 FROM GCSSSMNT_REPAIRE_BAK M, GCSSSMNT D, GCCACCTT C
 WHERE M.FIS_YR = D.FIS_YR
 AND  M.FIS_MONTH = D.FIS_MONTH
 AND  M.ACCT_CD = D.ACCT_CD
 AND M.HOSPI = D.HOSPI
 AND ISNULL(M.MGTITEM1,'*') = ISNULL(D.MGTITEM1,'*')
 AND ISNULL(M.MGTITEM2,'*') = ISNULL(D.MGTITEM2,'*')
 AND ISNULL(M.MGTITEM3,'*') = ISNULL(D.MGTITEM3,'*')
 AND (M.MD_SUM <> D.MD_SUM OR M.MC_SUM <> D.MC_SUM)
 AND M.ACCT_CD = C.ACCT_CD

-- 새로생성된 건과 기존에 있던 건의 건수비교.
 SELECT C.ACCT_CD, C.ACCT_NM, C.IN_ACCT_YN, M.*
   FROM GCSSSMNT_REPAIRE_BAK M, GCCACCTT C
  WHERE NOT EXISTS ( SELECT 1 FROM GCSSSMNT D
                  WHERE M.FIS_YR = D.FIS_YR
                    AND M.FIS_MONTH = D.FIS_MONTH
                    AND M.ACCT_CD = D.ACCT_CD
                    AND M.HOSPI = D.HOSPI
                    AND ISNULL(M.MGTITEM1,'*') = ISNULL(D.MGTITEM1,'*')
                    AND ISNULL(M.MGTITEM2,'*') = ISNULL(D.MGTITEM2,'*')
                    AND ISNULL(M.MGTITEM3,'*') = ISNULL(D.MGTITEM3,'*')
                    AND D.FIS_YR = SUBSTRING(@workYYYYMM,1,4)
                    AND D.FIS_MONTH = SUBSTRING(@workYYYYMM,5,2) )
 AND M.ACCT_CD = C.ACCT_CD

END
GO


