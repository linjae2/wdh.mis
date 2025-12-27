/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_getGCCACCTT                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Sep 15 2005  4:34PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_getGCCACCTT                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_getGCCACCTT')
begin
    DROP procedure sp_getGCCACCTT
end
gocreate proc sp_getGCCACCTT
@acct_cd varchar(9)
AS
BEGIN
SELECT CASE WHEN ISNULL(CD_YN,'N') = 'Y' THEN (CASE WHEN SUBSTRING(ACCT_CD,1,2) LIKE '1%' THEN '차' ELSE 'CHA' END) ELSE '대' END AS CD_YN_NM,
COUNT(*) CNT ,
MAX(ACCT_NM) MAXVALUE
FROM (
SELECT MM.ACCT_CD, MM.ACCT_BLN, MM.ACCT1, MM.ACCT2, MM.ACCT3, MM.ACCT4, MM.ACCT5, MM.ACCT_NM, MM.VALID, MM.REGDTE, MM.REG_USR, MM.UPDT_DTE, MM.UPDTPS, MM.OLD_CD, MM.CD_YN, MM.LEVL, MM.D_MONY_CD, MM.C_MONY_CD, MM.BIL_CD, MM.SUP_ACCT_CD, MM.IN_ACCT_YN, MM.BS_YN
, MM.PL_YN, MM.CFLOW_YN, MM.TB_YN, MM.BUD_CD, MM.BUD_AGRE_YN, MM.VENDOR_YN, MM.BNK_YN, MM.ACCNO_YN, MM.MGTNO_YN, MM.EXC_RAT_YN, MM.NOFX_ACCT_YN, MM.SDTE_YN, MM.EDTE_YN, MM.MGTITEM1_NM, MM.MGTITEM2_NM, MM.MGTITEM3_NM, MM.D_ACCT_CD, MM.C_ACCT_CD, MM.DPRC_YN
, MM.BUD_CALC, MM.MSTER_CD, MM.PASS_YN, MM.LEASE_YN, MM.RENT_YN, MM.BUD_YN, MM.BUD_ACCT_CD, MM.ACCMODIFY, MM.CNT                                                                                                                                FROM
(
SELECT M.ACCT_CD, M.ACCT_BLN, M.ACCT1, M.ACCT2, M.ACCT3, M.ACCT4, M.ACCT5, M.ACCT_NM, M.VALID, M.REGDTE, M.REG_USR, M.UPDT_DTE, M.UPDTPS, M.OLD_CD, M.CD_YN, M.LEVL, M.D_MONY_CD, M.C_MONY_CD, M.BIL_CD, M.SUP_ACCT_CD, M.IN_ACCT_YN, M.BS_YN, M.PL_YN, M.CFLOW_YN, M
.TB_YN, M.BUD_CD, M.BUD_AGRE_YN, M.VENDOR_YN, M.BNK_YN, M.ACCNO_YN, M.MGTNO_YN, M.EXC_RAT_YN, M.NOFX_ACCT_YN, M.SDTE_YN, M.EDTE_YN, M.MGTITEM1_NM, M.MGTITEM2_NM, M.MGTITEM3_NM, M.D_ACCT_CD, M.C_ACCT_CD, M.DPRC_YN, M.BUD_CALC, M.MSTER_CD, M.PASS_YN, M.LEAS
E_YN, M.RENT_YN, M.BUD_YN, M.BUD_ACCT_CD, M.ACCMODIFY                                                                                                                                                                          , COUNT(*) CNT FROM GCCACCTT Mwhere ACCT_CD LIKE @acct_cd + '%'
GROUP BY CD_YN
UNION
SELECT M.ACCT_CD, M.ACCT_BLN, M.ACCT1, M.ACCT2, M.ACCT3, M.ACCT4, M.ACCT5, M.ACCT_NM, M.VALID, M.REGDTE, M.REG_USR, M.UPDT_DTE, M.UPDTPS, M.OLD_CD, M.CD_YN, M.LEVL, M.D_MONY_CD, M.C_MONY_CD, M.BIL_CD, M.SUP_ACCT_CD, M.IN_ACCT_YN, M.BS_YN, M.PL_YN, M.CFLOW_YN, M.TB_YN, M.BUD_CD, M.BUD_AGRE_YN, M.VENDOR_YN, M.BNK_YN, M.ACCNO_YN, M.MGTNO_YN, M.EXC_RAT_YN, M.NOFX_ACCT_YN, M.SDTE_YN, M.EDTE_YN, M.MGTITEM1_NM, M.MGTITEM2_NM, M.MGTITEM3_NM, M.D_ACCT_CD, M
.C_ACCT_CD, M.DPRC_YN, M.BUD_CALC, M.MSTER_CD, M.PASS_YN, M.LEASE_YN, M.RENT_YN, M.BUD_YN, M.BUD_ACCT_CD, M.ACCMODIFY                                                                   , COUNT(*) FROM GCCACCTT M
where ACCT_CD NOT LIKE @acct_cd + '%'
GROUP BY CD_YN
) MM) DD
WHERE DD.ACCT_CD LIKE '%'
GROUP BY ACCT_CD
END

