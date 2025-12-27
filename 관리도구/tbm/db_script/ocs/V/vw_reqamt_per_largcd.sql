/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : vw_reqamt_per_largcd                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jan 13 2006 10:06AM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : vw_reqamt_per_largcd                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'vw_reqamt_per_largcd')
begin
    DROP procedure vw_reqamt_per_largcd
end
gocreate view vw_reqamt_per_largcd(reqno, listno, patno, patname, admdate, dschdate, meddr, meddept, status, largcd01, largcd02,
             largcd03, largcd04, largcd05, largcd06, largcd07, largcd08, largcd09, largcd10, largcd11, largcd12, largcd99)
as
  select a.reqno, a.listno, a.patno, a.patname, a.admdate, a.dschdate, a.meddr, a.meddept, a.status,
         b.largcd01, b.largcd02, b.largcd03, b.largcd04, b.largcd05, b.largcd06, b.largcd07, b.largcd08, b.largcd09, b.largcd10,
         b.largcd11, b.largcd12, b.largcd99
    from aiinombt a, (
                      select reqno, reqseq,
                             sum(case largcd when '01' then addamt else 0 end) largcd01,
                             sum(case largcd when '02' then addamt else 0 end) largcd02,
                             sum(case largcd when '03' then addamt else 0 end) largcd03,
                             sum(case largcd when '04' then addamt else 0 end) largcd04,
                             sum(case largcd when '05' then addamt else 0 end) largcd05,
                             sum(case largcd when '06' then addamt else 0 end) largcd06,
                             sum(case largcd when '07' then addamt else 0 end) largcd07,
                             sum(case largcd when '08' then addamt else 0 end) largcd08,
                             sum(case largcd when '09' then addamt else 0 end) largcd09,
                             sum(case largcd when '10' then addamt else 0 end) largcd10,
 sum(case largcd when '11' then addamt else 0 end) largcd11,
                             sum(case largcd when '12' then addamt else 0 end) largcd12,
                             sum(case largcd when '99' then addamt else 0 end) largcd99
          from aiinomtt
                        group by reqno, reqseq) b
    where a.reqno = b.reqno
      and a.reqseq = b.reqseq

