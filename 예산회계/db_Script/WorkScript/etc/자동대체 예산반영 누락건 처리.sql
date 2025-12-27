
select SUBSTRING(a.PUTIN_NO, 1, 1)  PUTIN_CLS,
SUBSTRING(a.PUTIN_NO, 2, 5)  DEPT_CD,
SUBSTRING(a.PUTIN_NO, 7, 4)  YR,
SUBSTRING(a.PUTIN_NO,11, 5)  SEQ,
a.PUTIN_NO                   PUTIN_NO,
a.COMP_YN                      COMP_YN,
a.RPLC_SLPNO                 FIS_DTE,
a.REGDTE                       REGDTE,
a.SLP_CD                       SLP_CD,
a.SEQNO                        SEQNO,
a.ROWNO                        ROWNO,
a.COST_UNT                   COST_UNT,
a.ACCT_CD                      ACCT_CD,
a.VENDOR_CD                  VENDOR_CD,
a.ID                             ID,
ISNULL(a.MONY,0)                 MONY,
ISNULL(a.DELAY_DAYS,0)       DELAY_DAYS,
ISNULL(a.DELAY_MONY,0)       DELAY_MONY,
a.TEXT                         TEXT,
a.ORDER_DTE                  ORDER_DTE,
a.RPLC_YN                      RPLC_YN,
a.HOSPI                      HOSPI,
b.VENDOR_NM                  VENDOR_NM,
ISNULL(a.GCBGAGRT_NO,'')   GCBGAGRT_NO,
' '                          FLAG
 from GCSLNPYT a, GCCACCTT C,
 ( select a.VENDOR_CD,
 a.VENDOR_NM,
 a.BIZSNO,
 Str_replace(b.CODNAME,'АєЗа','')+' '+a.ACCNO ACCNO,
 a.PRESI,
 a.PHONE1
 from GEVNDIFT a, (SELECT CCD, CODNAME FROM CCCODEST WHERE CODEGUBN = '107') b
 where ISNULL(a.VALID, 'Y') <> 'N'
 and a.BNK_CD *= b.CCD                                                                  ) b
where SUBSTRING(a.PUTIN_NO,2,5) LIKE '%'
and a.OG_DTE IS NULL
and a.RPLC_SLPNO >= '2005040100000000'
and a.ACCT_CD LIKE '%'
and a.MONY <> 0
and a.RPLC_YN = 'Y'
--and a.COMP_YN = 'M'
and a.VENDOR_CD *= b.BIZSNO
and ISNULL(a.GCBGAGRT_NO,'') = ''
AND a.ACCT_CD = C.ACCT_CD
AND C.BUD_CD IN ('1','2','3','4')
order by a.RPLC_SLPNO


