/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : vw_aiinombt_old_qry01                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : May 10 2006  2:29PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : vw_aiinombt_old_qry01                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'vw_aiinombt_old_qry01')
begin
    DROP procedure vw_aiinombt_old_qry01
end
gocreate view vw_aiinombt_old_qry01(patno, reqno, reqseq, reqyymm, medyymm, fromdate, todate, pattype, outyn, status,
  reqgubn, medday)
as
select a.w1jrno patno,
       substring(convert(char(8), dateadd(mm, -1, a.w1chdt), 112), 1, 6) + '1800' reqno,
       a.w1jrno reqseq,
       substring(convert(char(8), a.w1chdt, 112), 1, 6) reqyymm,
       substring(convert(char(8), dateadd(mm, -1, a.w1chdt), 112), 1, 6) medyymm,
       a.w1sidt fromdate,
       dateadd(dd, -1, convert(datetime, convert(char(6), dateadd(mm, 1, a.w1sidt), 112) + '01')) todate,
       case a.w1bogu
         when '11' then '11'
         when '12' then '11'
         when '13' then '11'
         when '14' then '13'
         when '21' then '21'
         when '22' then '23'
         when '31' then '31'
         when '41' then '41'
         when '42' then '41'
       end pattype,
       'Y' outyn,
       case w1ilno when 0 then 'D' else null end status,
       a.w1chgu reqgubn,
       a.w1toil medday
  from dem..w1infow a
union all
select a.i1jrno patno,
       substring(convert(char(8), dateadd(mm, -1, a.i1chdt), 112), 1, 6) + '2600' reqno,
       a.i1jrno reqseq,
       substring(convert(char(8), a.i1chdt, 112), 1, 6) reqyymm,
       substring(convert(char(8), dateadd(mm, -1, a.i1chdt), 112), 1, 6) medyymm,
       a.i1csdt fromdate,
       a.i1cjdt todate,
       case a.i1bogu
         when '11' then '11'
         when '12' then '11'
         when '13' then '11'
         when '14' then '13'
         when '21' then '21'
         when '22' then '23'
         when '31' then '31'
         when '41' then '41'
         when '42' then '41'
       end pattype,
       'N' outyn,
       case i1seqn when 0 then 'D' else null end status,
       a.i1chgu reqgubn,
       a.i1toil medday
  from dem..i1infow a

