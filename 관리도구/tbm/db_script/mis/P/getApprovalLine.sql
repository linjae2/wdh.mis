/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : getApprovalLine                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Sep  8 2005  8:48PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : getApprovalLine                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'getApprovalLine')
begin
    DROP procedure getApprovalLine
end
go
CREATE PROCEDURE getApprovalLine      @DEPT_CD    VarChar(05)
                            , @SYS_ID        VarChar(10)
                            , @PRO_ID        VarChar(10)
                            , @PRO_SN    dec
                            ,--------------
Begin
 
    SET ROWCOUNT 1
 
    SELECT approval.DEPT, approval.SYS_ID, approval.US_ID, approval.PRO_ID, approval.PRO_SN, approval.PRO_NM, approval.LN1, approval.LN2, approval.LN3, approval.LN4, approval.LN5, approval.LN6              FRroval
    WHERE isNull(rtrim(DEPT), @DEPT_CD) = @DEPT_CD
    AND        SYS_ID = @SYS_ID
    AND        isNull(RTrim(US_ID), @US_ID) = @US_ID
    AND        isNull(RTrim(PRO_ID), @PRO_ID) = @PRO_ID
    ORDER BY DEPT DESC, SYS_ID DESC, PRO_ID DESC, US
