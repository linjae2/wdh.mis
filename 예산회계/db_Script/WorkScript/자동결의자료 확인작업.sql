
SELECT *
--DELETE
from mis..GCSLIPFT
WHERE REGDTE LIKE '200609%'
AND SEQNO >= '001'
AND ROWNO >= 1
AND SLP_CD ='4'
ORDER BY CONVERT(INT, ISNULL(RTRIM(COMMENTS),'0'))


        select *
          from mis..GCOCSSLP
          order by SEQNO

SELECT ABS(-100) * SIGN(100)


    update mis..GCOCSSLP
       set WORKYN = 'N'
     where WORKYN = 'Y'
       and RCPDATE = '20060921'


        select a.OUTIN as OUTIN,
               convert(varchar(20), a.SEQNO) as COMMENTS,
               a.RCPDATE as RCPDATE,
               c.ACCT_CD as ACCT_CD,
               c.REMARK as TITLE,
               a.BNK_CD as BNK_CD,
               a.ACCNO as ACCNO,
               a.MGTNO as MGTNO,
               a.FUNDS_KND_CD as FUNDS_KND_CD,
               sum(case when (c.CDYN = 'D' and sign(a.MONEY) > 0) or (c.CDYN = 'C' and sign(a.MONEY) < 0) then a.MONEY else 0 end) as D_MONY,
               sum(case when (c.CDYN = 'D' and sign(a.MONEY) < 0) or (c.CDYN = 'C' and sign(a.MONEY) > 0) then a.MONEY else 0 end) as C_MONY
          from mis..GCOCSSLP a, mis..GCOCSTXT c
         where a.SEQNO = c.SEQNO
           and a.OUTIN = c.OUTIN
           and a.WORKYN = 'N'
           and RCPDATE = '20060921'
         group by a.OUTIN, a.SEQNO, a.RCPDATE, c.ACCT_CD, c.REMARK, a.BNK_CD, a.ACCNO, a.MGTNO, a.FUNDS_KND_CD
        having sum(a.MONEY) <> 0
         order by a.SEQNO, 1


367-01-214550  367-01-214550


367-01-214586  367-01-214586
