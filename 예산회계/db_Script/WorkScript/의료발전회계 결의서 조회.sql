Select  /*+ index_asc(b PK_GCPSLPFT) */
     a.DEPT_CD        DEPT_CD,
     a.SLP_ACT_CD     SLP_ACT_CD,
     a.FIS_DTE        FIS_DTE,
     a.REGDTE         REGDTE,
     a.SLP_CD         SLP_CD,
     c.BIL_NO         BIL_NO,
     a.SEQNO          SEQNO,
     ISNULL(c.FUNDS_KND_CD, '') FUNDS_KND_CD,
     CASE a.COUNTS <= 1 THEN ISNULL(c.TITLE, c.COMMENTS)
                        ELSE ISNULL(c.TITLE, c.COMMENTS) + ' ¿Ü ' +
                             CONVERT(VARCHAR(5), a.COUNTS - 1)+'°Ç' END TITLE,
     a.D_SUM          D_SUM,
     a.C_SUM          C_SUM,
     c.VENDOR         VENDOR,
     a.EXENM          EXENM,
     a.BUD_SEQNO      BUD_SEQNO,
     c.FIS_DTE + '-' + c.SLP_CD + '-' + ISNULL(c.BIL_NO,c.SEQNO) AS REQ_NO
from ( select DEPT_CD,
              MAX(SLP_ACT_CD)        SLP_ACT_CD,
              REGDTE                 REGDTE,
              SLP_CD                 SLP_CD,
              SEQNO                  SEQNO,
              MIN(FIS_DTE)           FIS_DTE,
              COUNT(DISTINCT TITLE)  COUNTS,
              SUM(D_MONY)            D_SUM,
              SUM(C_MONY)            C_SUM,
              'GC1'                  EXENM,
              BUD_SEQNO              BUD_SEQNO
         from GCMDSLIP
        where REGDTE BETWEEN '0' AND '9'
          and SLP_CD LIKE RTRIM('3') + '%'
          and SEQNO BETWEEN  '001' AND '999'
          and FIS_DTE BETWEEN '20060501' AND '20060631'
          and SLP_ACT_CD   >= '3'
          and HOSPI LIKE RTRIM('1') + '%'
          and ((COST_UNT IS NULL) OR (COST_UNT LIKE RTRIM('') + '%'))
          and ((DEPT_CD  IS NULL) OR (DEPT_CD  LIKE RTRIM('22CA')  + '%'))
        group by DEPT_CD,REGDTE,SLP_CD,SEQNO,BUD_SEQNO
   ) a, GCMDSLIP c
where a.REGDTE   = c.REGDTE
  and a.SLP_CD   = c.SLP_CD
  and a.SEQNO    = c.SEQNO
  and c.ROWNO    = ( select MIN(b.ROWNO) from GCMDSLIP b
                     where b.SLP_CD  = c.SLP_CD
                       and b.SEQNO   = c.SEQNO
                       and b.REGDTE  = c.REGDTE )
order by a.FIS_DTE, a.SLP_CD, c.BIL_NO



