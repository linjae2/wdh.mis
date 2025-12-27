/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : vw_olddoctor                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Mar 18 2006  9:07AM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : vw_olddoctor                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'vw_olddoctor')
begin
    DROP procedure vw_olddoctor
end
gocreate view vw_olddoctor as
select dodtcd, dodtnm, dodpcd
          from  bas.dbo.doctcdm
          group by dodtnm, dodpcd
         having max(dotedt) = dotedt

