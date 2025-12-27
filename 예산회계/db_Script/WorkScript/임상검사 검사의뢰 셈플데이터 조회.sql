 select v.examcode, v.examname, m.patno,
        m.meddate, m.meddept, m.orddate,
        m.ordseqno, m.sugacode, m.spcid1,
       (case when d.jinstat = 'A' then '예약'
             when d.jinstat = 'B' then '졉수'
             when d.jinstat = 'C' then '실시'
             when d.jinstat = 'E' then '판독'
             else isnull(d.jinstat,'') end) as jinstat,
        d.examdate, d.rslt1, d.rslt2, v.rsltunit
   from mdoexamt m, vw_slgsugamt v, slxblwkt d
  where 1 = 1
    and v.roomcode *= d.roomcode
    and v.examcode *= m.sugacode
    and v.examcode *= d.examcode
    and m.patno *= d.patno
    and m.orddate *= d.orddate
    and m.ordseqno *= d.ordseqno
    and m.sugacode *= d.sugacode
    and m.spcid1 *= d.spcid
    and m.patno like 'G%'
    and m.patno like '00538575%'
    and m.meddate = convert(datetime,'2006/03/03 09:30:00.000')




 select v.examcode, v.examname, m.patno,
        m.meddate, m.meddept, m.orddate,
        m.ordseqno, m.sugacode, m.spcid1,
       (case when d.jinstat = 'A' then '예약'
             when d.jinstat = 'B' then '졉수'
             when d.jinstat = 'C' then '실시'
             when d.jinstat = 'E' then '판독'
             else isnull(d.jinstat,'') end) as jinstat,
        d.examdate, d.rslt1, d.rslt2, v.rsltunit
   from mdoexamt m, vw_slgsugamt v, slxblwkt d
  where 1 = 1
    and v.roomcode *= d.roomcode
    and v.examcode *= d.examcode
    and m.patno *= d.patno
    and m.orddate *= d.orddate
    and m.ordseqno *= d.ordseqno
    and m.sugacode *= d.examcode
    and m.spcid1 *= d.spcid
--    and m.patno like 'G%'
    and m.patno like '00%'
    and d.reptyn = 'Y'
    and m.meddate >= convert(datetime,'2006/01/01 09:30:00.000')


