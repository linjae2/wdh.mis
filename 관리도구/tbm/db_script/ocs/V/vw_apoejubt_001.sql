/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : vw_apoejubt_001                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jan 13 2006 10:06AM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : vw_apoejubt_001                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'vw_apoejubt_001')
begin
    DROP procedure vw_apoejubt_001
end
gocreate view vw_apoejubt_001 as
select     a.patno,
              b.patname,
        a.meddate,
           a.meddept,
              a.pattype,
           a.typecd,
           a.jubtgubn,
           a.rejtyn,
              sum(case c.largcd when '01,
              sum(case c.largcd when '02' then c.addamt else 0 end) sum02,
              sum(case c.largcd when '03' then c.addamt else 0 end) sum03,
        sum(case c.largcd when '04' then c.addamt else 0 end) sum04,
              sum(case c.largc.addamt else 0 end) sum05,
              sum(case c.largcd when '06' then c.addamt else 0 end) sum06,
        sum(case c.largcd when '07' then c.addamt else 0 end) sum07,
              sum(case c.largcd when '08' then c.addamt else 0 end) sum08,
  c.largcd when '09' then c.addamt else 0 end) sum09,
        sum(case c.largcd when '10' then c.addamt else 0 end) sum10,
              sum(case c.largcd when '11' then c.addamt else 0 end) sum11,
              sum(case c.largcd when '12' then c.addamt sum12,
        sum(case c.largcd when '99' then c.addamt else 0 end) sum99
   from apoejubt a,appatbat b,acoecalt c
  where isnull(a.rejtyn, 'N') = 'N'
    and a.jubtgubn in ('1', '2')
    and a.medyn = 'Y'
    and b.patno = a.patno
    and c.patno = a.patno
    and c.meddate = a.meddate
    and isnull(c.rejtyn, 'N') = 'N'
  group by a.patno, b.patname, a.meddate, a.meddept, a.pattype,
           a.typecd, a.jubtgubn, a.rejtyn

