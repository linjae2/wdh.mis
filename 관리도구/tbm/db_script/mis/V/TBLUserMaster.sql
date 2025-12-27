/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : TBLUserMaster                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Oct 27 2005 12:39PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : TBLUserMaster                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'TBLUserMaster')
begin
    DROP procedure TBLUserMaster
end
go--drop view TBLUserMaster

create view TBLUserMaster as
select
      ID                        as UserID
    , NM                        as UserNM
    , PWD                       as LogPass
    , ID                        as Emp_no
    , SSN                 as Res_no
    , CASE WHEN ISNULL(RTRIM(RET_DTE),  CONVERT(varchar(10), getdate(), 112)) >= CONVERT(varchar(10), getdate(), 112) THEN  '1' ELSE '2' END
                                as UserGB
    , ID                        as MaillD              -- isNull(EMAIL_ADDR, '')   as MaillD
    , case  len(DEPT_CD)    when 1 then '000000'    + DEPT_CD
                            when 2 then '00000'     + DEPT_CD
                            when 3 then '0000'      + DEPT_CD
               when 4 then '000'       + DEPT_CD
                            when 5 then '00'        + DEPT_CD
                            when 6 then '0'         + DEPT_CD
                            else                      DEPT_CD   end as DeptID
    , isNull((SELECT DEPT_NM FROM CCDEPART WHERE CCDEPART.DEPT_CD = a.DEPT_CD), '')
                                as DeptNm
    , isNull(INTEL, '')         as OfficePhone
    , isNull(HOUSE_TEL, '')     as HomePhone
    , isNull(HPHONE_NO, '')     as mobile    , case  when RTRIM(a.DUTY_CD1) is Not Null AND ISNULL(RTRIM(POS_EDTE1), CONVERT(varchar(10), getdate(), 112)) >= CONVERT(varchar(10), getdate(), 112) AND EXISTS(select 1 from CCCODEST_GW WHERE CODEGUBN = '008' AND CCD = a.DUTY_CD1  AND ETC =
 a.DEPT_CD)
                                                                then (select    CODNM2 from CCCODEST_GW WHERE CODEGUBN = '008' AND CCD = a.DUTY_CD1 AND ETC = a.DEPT_CD)
            when RTRIM(a.DUTY_CD2) is Not Null AND ISNULL(RTRIM(POS_EDTE2), CONVERT(varchar(10), getdate(), 112)) >= CONVERT(varchar(10), getdate(), 112) AND EXISTS(select 1 from CCCODEST_GW WHERE CODEGUBN = '008' AND CCD = a.DUTY_CD2  AND ETC = a.DEPT_CD)                                                                then
(select    CODNM2 from CCCODEST_GW WHERE CODEGUBN = '008' AND CCD = a.DUTY_CD2 AND ETC = a.DEPT_CD)            when RTRIM(a.DUTY_CD3) is Not Null AND ISNULL(RTRIM(POS_EDTE3), CONVERT(varchar(10), getdate(), 112)) >= CONVERT(varchar(10), getdate(), 112)AND EXISTS(select 1 from CCCODEST_GW WHERE CODEGUBN = '008' AND CCD = a.DUTY_CD3  AND ETC = a.DEPT_CD)                                                                then (select    CODNM2 from CCCODEST_GW WHERE CODEGUBN = '008' AND CCD = a.DUTY_CD3 AND
 ETC = a.DEPT_CD)            when RTRIM(a.DUTY_CD4) is Not Null AND ISNULL(RTRIM(POS_EDTE4), CONVERT(varchar(10), getdate(), 112)) >= CONVERT(varchar(10), getdate(), 112) AND EXISTS(select 1 from CCCODEST_GW WHERE CODEGUBN = '008' AND CCD = a.DUTY_CD4AND ETC = a.DEPT_CD)
                                                                then (select    CODNM2 from CCCODEST_GW WHERE CODEGUBN = '008' AND CCD = a.DUTY_CD4 AND ETC = a.DEPT_CD)
            when RTRIM(a.DUTY_CD5) is Not Null AND ISNULL(RTRIM(POS_EDTE5), CONVERT(varchar(10), getdate(), 112)) >= CONVERT(varchar(10), getdate(), 112) AND EXISTS(select 1 from CCCODEST_GW WHERE CODEGUBN = '008' AND CCD = a.DUTY_CD5  AND ETC = a.DEPT_CD)
    then (select    CODNM2 from CCCODEST_GW WHERE CODEGUBN = '008' AND CCD = a.DUTY_CD5 AND ETC = a.DEPT_CD)
            else    '' end
            as TitleNm
    , ''            as TitleSort
    , JOBTYPE_CD            as DegreeNm
    , EDIT_DTE  as up_date
from GAINSAMT a
where ID <> 'US001'
and RET_DTE is null

