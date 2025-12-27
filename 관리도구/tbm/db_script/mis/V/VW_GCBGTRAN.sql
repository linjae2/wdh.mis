/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : VW_GCBGTRAN                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Oct 30 2006  1:39PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : VW_GCBGTRAN                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'VW_GCBGTRAN')
begin
    DROP procedure VW_GCBGTRAN
end
go
CREATE VIEW VW_GCBGTRAN AS
SELECT FIS_YR,
       FIS_MONTH,
       COST_UNT,
       BUD_CD,
       ACCT_CD,
       BUD_SEQNO,
       MAX(HOSPI)AS HOSPI,
       MAX(REGDTE)AS REGDTE,
       MAX(REG_USR)AS REG_USR,
       TRANS_DTE,
       MAX(TRANS_SEQNO)AS TRANS_SEQNO,
       SUM(TRANS_MONY) AS TRANS_MONY,
       MAX(TRANS_RSN)AS TRANS_RSN,
       MAX(GUBUN)AS GUBUN
 FROM ( SELECT F.FIS_YR,
               F.FIS_MONTH,
               F.COST_UNT,
               F.BUD_CD,
F.ACCT_CD,
               F.BUD_SEQNO,
               F.HOSPI,
               F.REGDTE,
               F.REG_USR,
               F.TRANS_DTE,
               F.TRANS_SEQNO,
               F.TRANS_MONY * -1 AS TRANS_MONY,
               F.TRANS_RSN,
               F.GUBUN
            FROM GCBGTRDT F
         UNION ALL
        SELECT T.FIS_YR,
               T.FIS_MONTH,
               T.TO_COST_UNT,
               T.TO_BUD_CD,
               T.TO_ACCT_CD,
               CONVERT(INT,T.TO_BUD_SEQNO),
               T.HOSPI,
               T.REGDTE,
               T.REG_USR,
               T.TRANS_DTE,
               T.TRANS_SEQNO,
               T.TRANS_MONY,
               T.TRANS_RSN,
               T.GUBUN
            FROM GCBGTRDT T ) MM
GROUP BY FIS_YR, FIS_MONTH, COST_UNT, BUD_CD, ACCT_CD, BUD_SEQNO, TRANS_DTE

