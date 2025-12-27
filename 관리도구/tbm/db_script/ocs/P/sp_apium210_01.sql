/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_apium210_01                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Apr 18 2006  5:41PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_apium210_01                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_apium210_01')
begin
    DROP procedure sp_apium210_01
end
gocreate procedure sp_apium210_01(
  @fromdate varchar(10),
  @todate varchar(10),
  @patno varchar(8)
)
as
begin
    /* 외래 PROOF DATA LIST */

    SELECT
           @fromdate || ' ~ ' || @todate as searchrange,
           a.patno patno,
      convert(char(10),a.orddate,111) orddate,
           a.meddept,
           f.deptname deptname,
           g.pattypnm pattypnm,
           d.patname  patname,
           ( d.citizen1 || '-' || d.citizen2) citizen,
           a.sugacode sugacode,
           b.krname   krname,
           a.qty      qty,
           a.count1   count1,
           a.instype,
           h.codename,
       case when b.jumsuyn = 'Y' and a.statcd not in ('01','02') then
           round((unitpri * c.up_per_point) / 10,0) * 10
               else unitpri end danga,
           a.addamt - (a.dqty * a.useday * a.baddamt) hospgasan,
           a.spcprice,
           case (a.baddqty - 1) when 0 then 0
           else case when b.jumsuyn = 'Y' and a.statcd not in ('01','02') then
                round(unitpri * (a.baddqty - 1) * 100 / 100 * c.up_per_point * 100 / 100,0)
                else round(unitpri * (a.baddqty - 1) * 100 / 100,0)
                end
           end gasan,
           (a.addamt + a.spcprice)  totamt
      FROM acoecalt a, acsugamt b, appatbat d, cousermt e, codeptmt f,
           catypemt g, cocodemt h, cahpoint c
     WHERE a.patno = @patno
       AND a.orddate >=  @fromdate || ' 00:00:00'
       AND a.orddate <=  @todate   || ' 23:59:59'
       AND b.sugacode = a.sugacode
       AND d.patno = a.patno
       AND b.fromdate <= a.orddate
       AND b.todate >= a.orddate
       AND left(a.patno,3) <> '009'
       AND a.rcpid = e.userid
       AND isnull(a.rejtyn, 'N') = 'N'
       AND a.meddept = f.meddept
       AND a.pattype = g.pattype
       AND a.instype = h.commcode
       AND h.codegubn = '015'
       AND c.fromdate <= a.orddate
       AND c.todate   >= a.orddate
     ORDER BY orddate, meddept
 
end

