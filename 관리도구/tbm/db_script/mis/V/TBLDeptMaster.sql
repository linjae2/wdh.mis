/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : TBLDeptMaster                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Sep  8 2005  8:48PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : TBLDeptMaster                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'TBLDeptMaster')
begin
    DROP procedure TBLDeptMaster
end
go
create view TBLDeptMaster as
select
              case len(DEPT_CD)    when 1 then '000000'    + DEPT_CD
                                                    when 2 then '00000'        + DEPT_CD
  '00'            + DEPT_CD
                                                    when 6 then '0'                + DEPT_CD
                                                                        else                    DEPT_CD end    as DeptID
 , DEPT_LEVEL    as DeptLevel
            , case len(SUP_DEPT_CD)        when 1 then '000000'    + SUP_DEPT_CD
                                                    when 2 then '00000'                    + SUP_DEPT_CD
                                 when 5 then '00'                        + SUP_DEPT_CD
                                                    when 6 then '0'                            + SUP_DEPT_CD
 
