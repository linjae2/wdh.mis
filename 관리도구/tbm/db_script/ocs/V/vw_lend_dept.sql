/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : vw_lend_dept                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Feb  9 2006 10:24AM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : vw_lend_dept                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'vw_lend_dept')
begin
    DROP procedure vw_lend_dept
end
gocreate view vw_lend_dept as
select meddept, deptname from codeptmt
union all
select wardno, codename from cawardmt
-- 병동코드중에 수술실/소수술실만 포함
where wardno in ('OPR', 'OPS', '70W')
union all
select 'WO', '원무과'

