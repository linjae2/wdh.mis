/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : vw_apoejubt_002                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jan 13 2006 10:06AM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : vw_apoejubt_002                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'vw_apoejubt_002')
begin
    DROP procedure vw_apoejubt_002
end
goCREATE VIEW vw_apoejubt_002 AS
select meddept,
 
          case when totamt = 11420 then '2'
 
               when totamt = -11420 then '2'
 
               when totamt = 11640  then '2'
 
               when totamt = -11640 then '2'
 
  when totamt = 14500 then '2'
 
               when totamt = -14500 then '2'
 
               when totamt = 14720 then '2'
 
               when totamt = -14720 then '2'
 
               when totamt = 14700 then '1'
 
               when totamt = -14700 then '1'
 
               when totamt = 15230 then '1'
 
               when totamt = -15230 then '1'
 
               when totamt = 19590 then '1'
 
               when totamt = -19590 then '1'
 
               when totamt = 20120 then '1'
 
              when totamt = -20120 then '1'
 
          end                    fstmedty,
 
          isnull(sum(case when pattype in ('11','12','13','14','15','51') then totamt  else 0 end), 0) amount1,
 
          isnull(sum(case when pattype in ('11','12','13','14','15','51') then rcpamt  else 0 end), 0) rcpamt1,
 
          isnull(sum(case when pattype in ('11','12','13','14','15','51') then dcamt   else 0 end), 0) dcamt1,
 
          isnull(sum(case when pattype in ('11','12','13','14','15','51') then reqamt  else 0 end+
 
                     case when pattype in ('11','12','13','14','15','51') then custamt else 0 end+
 
                     case when pattype in ('11','12','13','14','15','51') then misuamt else 0 end),0) misuamt1,
 
 isnull(sum(case when pattype in ('21','23','52') then totamt  else 0 end), 0)               amount2,
 
          isnull(sum(case when pattype in ('21','23','52') then rcpamt  else 0 end), 0)               rcpamt2,
 
          isnull(sum(case when pattype in ('21','23','52') then dcamt   else 0 end), 0)               dcamt2,
 
          isnull(sum(case when pattype in ('21','23','52') then reqamt  else 0 end+
 
                     case when pattype in ('21','23','52') then custamt else 0 end+
 
                 case when pattype in ('21','23','52') then misuamt else 0 end),0)               misuamt2,
 
          isnull(sum(case when pattype in ('31','32') then totamt  else 0 end), 0)                   amount3,
 
          isnull(sum(case when pattype in ('31','32') then rcpamt  else 0 end), 0)                   rcpamt3,
 
          isnull(sum(case when pattype in ('31','32') then dcamt   else 0 end), 0)                   dcamt3,
 
          isnull(sum(case when pattype in ('31','32') then reqamt  else 0 end+
 
                     case when pattype in ('31','32') then custamt else 0 end+
 
                     case when pattype in ('31','32') then misuamt else 0 end),0)                   misuamt3,
 
          isnull(sum(case when pattype = '54' then totamt  else 0 end), 0)                          amount4,
 
          isnull(sum(case when pattype = '54' then rcpamt  else 0 end), 0)                          rcpamt4,
 
          isnull(sum(case when pattype = '54' then dcamt   else 0 end), 0)                          dcamt4,
 
          isnull(sum(case when pattype = '54' then reqamt  else 0 end+
 
                     case when pattype = '54' then custamt else 0 end+
 
                     case when pattype = '54' then misuamt else 0 end),0)                           misuamt4,
 
          isnull(sum(case when pattype in ('41','53') then totamt  else 0 end), 0)                  amount5,
 
          isnull(sum(case when pattype in ('41','53') then rcpamt  else 0 end), 0)   rcpamt5,
 
          isnull(sum(case when pattype in ('41','53') then dcamt   else 0 end), 0)                  dcamt5,
 
          isnull(sum(case when pattype in ('41','53') then reqamt  else 0 end+
 
                     case when pattype in ('41','53') then custamt else 0 end+
 
                     case when pattype in ('41','53') then misuamt else 0 end),0)                   misuamt5,
 
          rcpdate,
 
          rcpid
 
     from acoepayt
 
    where rcptype = 'J'
 
      and (
       totamt = 11420 or
 
           totamt = -11420 or
 
           totamt = 11640 or
 
           totamt = -11640 or
 
           totamt = 14500 or
 
           totamt = -14500 or
 
           totamt = 14720 or
 
           totamt = -14720 or

           totamt = 14700 or
 
           totamt = -14700 or
 
           totamt = 15230 or
 
           totamt = -15230 or
 
           totamt = 19590 or
 
           totamt = -19590 or
 
           totamt = 20120 or
 
           totamt = -20120)
 
    group by meddept,
 
          case when totamt = 11420 then '2'
 
               when totamt = -11420 then '2'
 
               when totamt = 11640  then '2'
 
               when totamt = -11640 then '2'
 
               when totamt = 14500 then '2'
 
               when totamt = -14500 then '2'
 
               when totamt = 14720 then '2'
 
               when totamt = -14720 then '2'
 
               when totamt = 14700 then '1'
 
               when totamt = -14700 then '1'
 
           when totamt = 15230 then '1'
 
               when totamt = -15230 then '1'
 
               when totamt = 19590 then '1'
 
               when totamt = -19590 then '1'
 
               when totamt = 20120 then '1'
 
               when totamt = -20120 then '1'
 
          end, rcpdate, rcpid

