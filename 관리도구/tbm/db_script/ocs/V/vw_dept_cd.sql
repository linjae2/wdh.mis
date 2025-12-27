/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : vw_dept_cd                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Feb  7 2006  5:44PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : vw_dept_cd                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'vw_dept_cd')
begin
    DROP procedure vw_dept_cd
end
gocreate view vw_dept_cd as
select meddept, deptname from codeptmt
union
select wardno, codename from cawardmt
union
select 'WO', '원무과'

