/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_apium801_01                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun 26 2006  1:24PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_apium801_01                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_apium801_01')
begin
    DROP procedure sp_apium801_01
end
gocreate procedure sp_apium801_01(
  @fromdate varchar(10),
  @todate varchar(10),
  @patno varchar(8)
)
as
begin
    /* 입원 PROOF DATA LIST */
 
    select
           @fromdate || ' ~ ' || @todate as searchrange,
           a.patno,
           a.ordcode,
           b.patname,
           convert(char(10),a.orddate,111) orddate,
           c.deptname,
           d.pattypnm,
           a.sugacode,
           e.krname,
           ( b.citizen1 || '-' || b.citizen2) citizen,
           a.qty,
           a.count1,
           a.instype,
           f.codename,
 case g.jumsuyn when 'Y' then
                round((unitpri * h.up_per_point) / 10,0) * 10
           else unitpri end danga,
           a.addamt - (a.dqty * a.useday * a.baddamt) hospgasan,
           a.spcprice,
          case (a.baddqty - 1) when 0 then 0
           else case g.jumsuyn when 'Y'
                then round(unitpri * (a.baddqty - 1) * 100 / 100 * h.up_per_point * 100 / 100,0)
                else round(unitpri * (a.baddqty - 1) * 100 / 100,0) end
           end gasan,
           (a.addamt + a.spcprice)  totamt
     from acipcalt a, appatbat b, codeptmt c, catypemt d,
          acsugamt e, cocodemt f, acsugamt g, cahpoint h
    where a.orddate >= @fromdate || ' 00:00:00'
      and a.orddate <= @todate   || ' 23:59:59'
      and a.patno = @patno
      and a.patno = b.patno
      and a.meddept =  c.meddept
      and a.pattype = d.pattype
      and e.sugacode = a.sugacode
      and isnull(a.rejtyn, 'N') = 'N'
      and e.fromdate <= a.orddate
      and e.todate >= a.orddate
      and f.codegubn = '015'
      and left(a.patno,3) <> '009'
      and a.instype = f.commcode
      and g.sugacode = a.sugacode
      and g.fromdate <= a.orddate
      and g.todate   >= a.orddate
      and h.fromdate <= a.orddate
      and h.todate  >= a.orddate
    order by a.orddate, a.ordcode, g.recdtype

end

