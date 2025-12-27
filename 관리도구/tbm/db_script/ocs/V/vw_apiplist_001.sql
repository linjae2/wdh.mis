/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : vw_apiplist_001                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Mar 21 2006  3:13PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : vw_apiplist_001                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'vw_apiplist_001')
begin
    DROP procedure vw_apiplist_001
end
gocreate VIEW vw_apiplist_001 (patno,admdate,hosptype,subtype,pattype,typecd,pattypnm,patname,meddept,deptname,wardno,roomno,ownamt,wardseqno) AS
select b.patno,
       b.admdate,
       a.hosptype,
       b.subtype,
       b.pattype,
       b.typecd,
       c.pattypnm,
       min(e.patname) patname,
       min(a.meddept) meddept,
       min(d.deptname) deptname,
       min(a.wardno) wardno,
       min(a.roomno) +'-'+ min(a.bedno) roomno,
       floor(sum(b.ownamt)) ownamt,
  max(a.wardseqno) wardseqno
from apiplist a,acipitmt b,catypemt c,codeptmt d,appatbat e
where a.dschdate = convert(datetime,'2999-12-31',111)
and isnull(a.rejtyn, 'N') = 'N'
and b.patno = a.patno
and b.admdate = a.admdate
and isnull(b.rejtyn, 'N') = 'N'
and c.pattype = b.pattype
and d.meddept = a.meddept
and d.hosptype = 'S0'
and d.useyn = 'Y'
and e.patno = a.patno
group by b.patno, b.admdate, a.hosptype, b.subtype, b.pattype, b.typecd, c.pattypnm


