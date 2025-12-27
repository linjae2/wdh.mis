/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : vw_mdiptdtt                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jan 13 2006 10:06AM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : vw_mdiptdtt                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'vw_mdiptdtt')
begin
    DROP procedure vw_mdiptdtt
end
gocreate VIEW vw_mdiptdtt (patno,admdate,fromdate,dietcode1,dietname1,bodiet1,dietcode2,dietname2,bodiet2,dietcode3,dietname3,bodiet3) AS select
a.patno,
a.admdate,
a.fromdate,
(select a1.dietcode
   from mdiptdtt a1
  where a1.patno = a.patno
    and a1.admdate = a.admdate
    and a1.fromdate = a.fromdate
    and a1.fromtime = '1') ,
(select a4.dietname
   from mdiptdtt a3, mdxdiemt a4
  where a3.patno = a.patno
    and a3.admdate = a.admdate
    and a3.fromdate = a.fromdate
    and a3.fromtime = '1'
    and a3.catcode = a4.catcode
    and a3.dietcode = a4.dietcode) ,
(select isnull(a2.bodite, 'N')
   from mdiptdtt a2
  where a2.patno = a.patno
    and a2.admdate = a.admdate
    and a2.fromdate = a.fromdate
    and a2.fromtime = '1') ,
(select b1.dietcode
   from mdiptdtt b1
  where b1.patno = a.patno
    and b1.admdate = a.admdate
    and b1.fromdate = a.fromdate
    and b1.fromtime = '2') ,
(select b4.dietname
   from mdiptdtt b3, mdxdiemt b4
  where b3.patno = a.patno
  and b3.admdate = a.admdate
    and b3.fromdate = a.fromdate
    and b3.fromtime = '2'
    and b3.catcode = b4.catcode
    and b3.dietcode = b4.dietcode) ,
(select isnull(b2.bodite, 'N')
   from mdiptdtt b2
  where b2.patno = a.patno
    and b2.admdate = a.admdate
    and b2.fromdate = a.fromdate
    and b2.fromtime = '2') ,
(select c1.dietcode
   from mdiptdtt c1
  where c1.patno = a.patno
    and c1.admdate = a.admdate
    and c1.fromdate = a.fromdate
    and c1.fromtime = '3') ,
(select c4.dietname
   from mdiptdtt c3, mdxdiemt c4
  where c3.patno = a.patno
    and c3.admdate = a.admdate
    and c3.fromdate = a.fromdate
    and c3.fromtime = '3'
    and c3.catcode = c4.catcode
    and c3.dietcode = c4.dietcode) ,
(select isnull(c2.bodite, 'N')
   from mdiptdtt c2
  where c2.patno = a.patno
    and c2.admdate = a.admdate
    and c2.fromdate = a.fromdate
    and c2.fromtime = '3') bodite3
from mdiptdtt a
where a.fromtime = '1'

