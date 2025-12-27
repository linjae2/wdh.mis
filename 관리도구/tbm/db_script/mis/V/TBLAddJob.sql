/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : TBLAddJob                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Oct 13 2005  4:05PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : TBLAddJob                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'TBLAddJob')
begin
    DROP procedure TBLAddJob
end
go-- drop view TBLAddJob

create view dbo.TBLAddJob as
SELECT        a.ID                                                          as UserID
            , a.NM                                                          as UserNM
            , case len(RTRIM(b.ETC))    when 1 then '000000'        + RTRIM(b.ETC)
                                        when 2 then '00000'         + RTRIM(b.ETC)
                                        when 3 then '0000'          + RTRIM(b.ETC)
            when 4 then '000'           + RTRIM(b.ETC)
                                        when 5 then '00'            + RTRIM(b.ETC)
                                        when 6 then '0'             + RTRIM(b.ETC)
                             else      RTRIM(b.ETC) end as DeptID
            , isNull((SELECT DEPT_NM FROM CCDEPART WHERE CCDEPART.DEPT_CD = a.DEPT_CD), '')     as DeptNm
--          , ''                                                            as DeptNm
            , '' as UseFlag -- CASE WHEN RTRIM(a.POS_EDTE1) is Null THEN '1' ELSE '2' END   as UseFlag
            , ''                                                            as ADFlag
            , '1'                  as InterFlag
            , isNull(RTRIM(a.POS_EDTE1), a.POS_DTE1)                        as UpdateDT
            , b.CCD                                                         as TitleCD
            , CODNM2                              as TitleNm
            , CODNAME                                                   as TitleName
            , '1'   as TitleSort
FROM GAINSAMT a                 JOIN CCCODEST_GW b
    ON  b.CODEGUBN = '008'      AND RTRIM(b.ETC) is not null
    AND a.DUTY_CD1  = b.CCD
    AND a.DEPT_CD   <> isNull(b.ETC, '')
WHERE ISNULL(RTRIM(POS_EDTE1), CONVERT(varchar(10), getdate(), 112)) >= CONVERT(varchar(10), getdate(), 112)
and RET_DTE is null
UNION
SELECT        a.ID                                                   as UserID
            , a.NM                                                          as UserNM
            , case len(RTRIM(b.ETC))    when 1 then '000000'        + RTRIM(b.ETC)
                  when 2 then '00000'         + RTRIM(b.ETC)
                                        when 3 then '0000'          + RTRIM(b.ETC)
                                        when 4 then '000'           + RTRIM(b.ETC)
               when 5 then '00'            + RTRIM(b.ETC)
                                        when 6 then '0'             + RTRIM(b.ETC)
                                                            else      RTRIM(b.ETC) end as DeptID
            ,isNull((SELECT DEPT_NM FROM CCDEPART WHERE CCDEPART.DEPT_CD = a.DEPT_CD), '')     as DeptNm
--          , ''                                                            as DeptNm
            , '' as UseFlag -- CASE WHEN RTRIM(a.POS_EDTE1) is Null THEN '1' ELSE '2' END   as UseFlag
            , ''                                                            as ADFlag
            , '1'                                                           as InterFlag
            , isNull(RTRIM(a.POS_EDTE2), a.POS_DTE1)                        as UpdateDT
            , b.CCD                                                         as TitleCD
            , CODNM2                                                        as TitleNm
            , CODNAME                                 as TitleName
            , '1'   as TitleSort
FROM GAINSAMT a                 JOIN CCCODEST_GW b
    ON  b.CODEGUBN = '008'      AND RTRIM(b.ETC) is not null
    AND a.DUTY_CD2  = b.CCD
    AND a.DEPT_CD   <> isNull(b.ETC, '')
WHERE ISNULL(RTRIM(POS_EDTE2), CONVERT(varchar(10), getdate(), 112)) >= CONVERT(varchar(10), getdate(), 112)
and RET_DTE is null
UNION
SELECT        a.ID                                                          as UserID
            , a.NM                                                         as UserNM
            , case len(RTRIM(b.ETC))    when 1 then '000000'        + RTRIM(b.ETC)
                                        when 2 then '00000'         + RTRIM(b.ETC)
                     when 3 then '0000'          + RTRIM(b.ETC)
                                        when 4 then '000'           + RTRIM(b.ETC)
                                        when 5 then '00'            + RTRIM(b.ETC)
                  when 6 then '0'             + RTRIM(b.ETC)
                                                            else      RTRIM(b.ETC) end as DeptID
            , isNull((SELECT DEPT_NM FROM CCDEPART WHERE CCDEPART.DEPT_CD = a.DEPT_CD), '') as DeptNm
--          , ''                                                            as DeptNm
            , '' as UseFlag -- CASE WHEN RTRIM(a.POS_EDTE1) is Null THEN '1' ELSE '2' END   as UseFlag
            , ''                        as ADFlag
            , '1'                                                           as InterFlag
            , isNull(RTRIM(a.POS_EDTE3), a.POS_DTE1)                        as UpdateDT
            , b.CCD                                   as TitleCD
            , CODNM2                                                        as TitleNm
            , CODNAME                                                   as TitleName
            , '1'   as TitleSort
FROM GAINSAMT a                 JOIN CCCODEST_GW b
    ON  b.CODEGUBN = '008'      AND RTRIM(b.ETC) is not null
    AND a.DUTY_CD3  = b.CCD
    AND a.DEPT_CD   <> isNull(b.ETC, '')
WHERE ISNULL(RTRIM(POS_EDTE3), CONVERT(varchar(10), getdate(), 112)) >= CONVERT(varchar(10), getdate(), 112)
and RET_DTE is null
UNION
SELECT        a.ID                                                          as UserID
            , a.NM                                                          as UserNM
            , case len(RTRIM(b.ETC))    when 1 then '000000'        + RTRIM(b.ETC)
                                        when 2 then '00000'         + RTRIM(b.ETC)
                                        when 3 then '0000'          + RTRIM(b.ETC)
                        when 4 then '000'           + RTRIM(b.ETC)
                                        when 5 then '00'            + RTRIM(b.ETC)
                                        when 6 then '0'             + RTRIM(b.ETC)
                                         else      RTRIM(b.ETC) end as DeptID
            , isNull((SELECT DEPT_NM FROM CCDEPART WHERE CCDEPART.DEPT_CD = a.DEPT_CD), '')     as DeptNm
--          , ''       as DeptNm
            , '' as UseFlag -- CASE WHEN RTRIM(a.POS_EDTE1) is Null THEN '1' ELSE '2' END   as UseFlag
            , ''                                                            as ADFlag
            , '1'                              as InterFlag
            , isNull(RTRIM(a.POS_EDTE4), a.POS_DTE1)                        as UpdateDT
            , b.CCD                                                         as TitleCD
            , CODNM2                                          as TitleNm
            , CODNAME                                                   as TitleName
            , '1'   as TitleSort
FROM GAINSAMT a                 JOIN CCCODEST_GW b
    ON  b.CODEGUBN = '008'   AND RTRIM(b.ETC) is not null
    AND a.DUTY_CD4  = b.CCD
    AND a.DEPT_CD   <> isNull(b.ETC, '')
WHERE ISNULL(RTRIM(POS_EDTE4), CONVERT(varchar(10), getdate(), 112)) >= CONVERT(varchar(10), getdate(), 112)
and RET_DTE is null
UNION
SELECT a.ID                                                          as UserID
            , a.NM                                                          as UserNM
            , case len(RTRIM(b.ETC))    when 1 then '000000'        + RTRIM(b.ETC)
                              when 2 then '00000'         + RTRIM(b.ETC)
                                        when 3 then '0000'          + RTRIM(b.ETC)
                                        when 4 then '000'           + RTRIM(b.ETC)
                           when 5 then '00'            + RTRIM(b.ETC)
                                        when 6 then '0'             + RTRIM(b.ETC)
                                                            else      RTRIM(b.ETC) end as DeptID
          , isNull((SELECT DEPT_NM FROM CCDEPART WHERE CCDEPART.DEPT_CD = a.DEPT_CD), '')     as DeptNm
--          , ''                                                            as DeptNm
            , '' as UseFlag -- CASE WHEN RTRIM(a.POS_EDTE1) isNull THEN '1' ELSE '2' END   as UseFlag
            , ''                                                            as ADFlag
            , '1'                                                           as InterFlag
            , isNull(RTRIM(a.POS_EDTE5), a.POS_DTE1)                        as UpdateDT
            , b.CCD                                                         as TitleCD
            , CODNM2                                                        as TitleNm
            , CODNAME                                             as TitleName
            , '1'   as TitleSort
FROM GAINSAMT a                 JOIN CCCODEST_GW b
    ON  b.CODEGUBN = '008'      AND RTRIM(b.ETC) is not null
    AND a.DUTY_CD5  = b.CCD
    AND a.DEPT_CD <> isNull(b.ETC, '')
WHERE ISNULL(RTRIM(POS_EDTE5), CONVERT(varchar(10), getdate(), 112)) >= CONVERT(varchar(10), getdate(), 112)
and RET_DTE is null

