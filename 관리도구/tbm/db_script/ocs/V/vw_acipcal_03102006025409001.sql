/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : vw_acipcal_03102006025409001                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Mar 10 2006 11:56AM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : vw_acipcal_03102006025409001                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'vw_acipcal_03102006025409001')
begin
    DROP procedure vw_acipcal_03102006025409001
end
gocreate VIEW vw_acipcal_03102006025409001 (patno,admdate,execdate,rejtyn,pattype,typecd,accucd,appdcrat,instype,addamt,dcamt,insuinty,dcyn,spcprice) AS
select a.patno,   a.admdate,  a.execdate, a.rejtyn,
       a.pattype, a.typecd,   a.accucd,   a.appdcrat,
       a.instype, a.addamt,   a.dcamt,    b.insuinty,
       case
         when convert(char(10),a.execdate,111) < '2000/02/15' then 'Y'
         else case
                when ((isnull(c.dccode,'*')='01')or(isnull(c.dccode,'*')='02')) then 'Y'
                when b.statcd='04' then case
                                          when b.accucd='07' then 'N'
                                          else 'Y'
                                        end
                when (  (b.statcd='18')or(b.statcd='19')or(b.statcd='20')
                      or(b.statcd='21')or(b.statcd='22')or(b.statcd='23')
                      or(b.statcd='24')) then 'N'
                else case
                       when b.sugagubn = '3' then 'N'
                       else 'Y'
                     end
              end
       end,
         a.spcprice
  from acipcalt a, acsugamt b, apiplist c
 where b.sugacode = a.sugacode
   and b.fromdate <= convert(char(10),a.execdate,111)
   an b.todate   >= convert(char(10),a.execdate,111)
   and isnull(c.rejtyn,'N')='N'
   and c.patno = a.patno
   and c.admdate = a.admdate
