--선택진료비
--sum(a.spcamt) spcamt,  <-- 요게 선택진료비
--일반수입금
--sum(case left(a.pattype,1) when ''5'' then               ' +
--  (a.inownamt + a.uniamt - a.dcamt - a.misuamt - a.spcmmisuamt - a.warranty - a.midamt - a.oadjust) else 0  ' +
--  end) rcpamt1,

-- 개인 미수..
--set rowcount 0
 select a.mgrseqno          MGRSEQNO,
        a.patno             PATNO,
        b.patname           PATNAME,
        a.owflag            OWFLAG,
        e.pattypnm          pattypnm,
        convert(char(10),a.meddate, 111) +' ' +  convert(char(8), a.meddate, 108) MEDDATE,
        a.pattype           PATTYPE,
        a.typecd            TYPECD,
        isnull(a.misuamt,0) MISUAMT,
        a.misucd            MISUCD,
        convert(char(10), a.rsvdate, 111) RSVDATE,
        isnull(a.rcpamt,0) RCPAMT,
        a.repaycd           REPAYCD,
        a.jubtgubn          JUBTGUBN,
        a.remark            REMARK,
        a.cardamt1          CARDAMT1,
        b.citizen1+'-'+b.citizen2      CITIZEN,
        b.telno             TELNO,
        b.telno2            TELNO2,
        b.zipcode           ZIPCODE,
        b.sido+' '+b.gugun+' '+b.dong+' '+b.ri ADDRESS,
        b.address           ADDRESS1,
        t.meddept           MEDDEPT,
        isnull(a.spcmisuamt,0) SPCMISUAMT,
        isnull(a.spcmmisuamt,0) SPCMMISUAMT
   from acungmst a, -- acuncmst a,
    appatbat b, apoejubt t, catypemt e
  where a.patno    = b.patno
    and a.patno    = t.patno
    and a.meddate  = t.meddate
    and a.patno    = '00354822'
    and a.misuamt > a.rcpamt
    and a.pattype = e.pattype
    and t.rejtyn is null
 order by a.misucd, a.mgrseqno

--select * from acuncmst where patno = '00354822'

--select * from acoepayt where patno = '00354822'


