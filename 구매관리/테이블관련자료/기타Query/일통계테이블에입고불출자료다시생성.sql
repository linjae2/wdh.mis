DROP PROCEDURE SP_GEMTSTDT_PI_CALC_MONTH
GO

create procedure SP_GEMTSTDT_PI_CALC_MONTH(@v_date1 varchar(10), @v_date2 varchar(10),@v_item varchar(10))
as
begin
    declare @PUTIN_CLS      varchar(01),
            @DEPT_CD        varchar(05),
            @YR             varchar(04),
            @SEQ            int


    declare @olduserid       varchar(10),
            @oldkind         int,
            @stmt            varchar(3000),
            @rowno           int

    /*  1. 우선 해당테이블에 있는 트리거 정보를 우선 disibled 한다.
        우선 해당일자에 해당하는 자료를 모두 삭제한다.
        BEGIN TRANSACTION
        exec  SP_GEMTSTDT_PI_CALC_MONTH '2005-12-01','2005-12-31',''
        ROLLBACK TRANSACTION

      SELECT *  from GEMDPIDT
      where YR = '2005'
      AND SEQ IN (
      select DISTINCT A.SEQ from GEMDPICT A,GEMDPIDT B
      WHERE (PUTIN_DTE > '2005-12-01' and PUTIN_DTE <= '2005-12-31')
      AND A.PUTIN_CLS = B.PUTIN_CLS
      AND A.DEPT_CD = B.DEPT_CD
      AND A.YR = B.YR
      AND PUTIN_DTE = '2005-12-16'
      AND A.SEQ = B.SEQ)
      AND MTR_CD = '4000082'

      SELECT *  from GEMTSTDT
      WHERE ( DTE > '2005-12-01' and DTE <= '2005-12-21')
      AND MTR_CD IN (SELECT MTR_CD FROM GEMTCDIT WHERE MGT_DEPT = '22BB')
      AND MTR_CD = '4000082'


      SELECT *  from GEMDPODT
      where YR = '2005'
      AND SEQ IN (
      select DISTINCT A.SEQ from GEMDPOCT A,GEMDPODT B
      WHERE (TOUT_DTE > '2005-12-01' and TOUT_DTE <= '2005-12-31')
      AND A.TOUT_CLS = B.TOUT_CLS
      AND A.DEPT_CD = B.DEPT_CD
      AND A.YR = B.YR
      AND TOUT_DTE = '2005-12-16'
      AND A.SEQ = B.SEQ)
      AND MTR_CD = '4000082'

      SELECT *  from GEMDPICT
      WHERE (PUTIN_DTE > '2005-12-01' and PUTIN_DTE <= '2005-12-31')
      and DEPT_CD = '22BB'


      DELETE  from GEMDPICT
      WHERE (PUTIN_DTE > '2005-12-01' and PUTIN_DTE <= '2005-12-31')
      and DEPT_CD = '22BB'

      DELETE  from GEMDPIDT
      where YR = '2005'
      AND SEQ IN (
      select DISTINCT A.SEQ from GEMDPOCT A,GEMDPODT B
      WHERE (PUTIN_DTE > '2005-12-01' and PUTIN_DTE <= '2005-12-31')
      AND A.TOUT_CLS = B.TOUT_CLS
      AND A.DEPT_CD = B.DEPT_CD
      AND A.YR = B.YR
      AND A.SEQ = B.SEQ)
      anD DEPT_CD = '22BB'



      select *  from GEMTSTDT
      WHERE (DTE > '2005-12-01' and DTE <= '2005-12-31')
      AND MTR_CD IN (SELECT MTR_CD FROM GEMTCDIT WHERE MGT_DEPT = '22BB')


    */


     alter table GEMDPIDT disable trigger GEMDPIDT_Change

      DELETE  from GEMDPIDT
      where YR = '2005'
      AND SEQ IN (
      select DISTINCT A.SEQ from GEMDPICT A,GEMDPIDT B
      WHERE (PUTIN_DTE > @v_date1 and PUTIN_DTE <= @v_date2)
      AND A.PUTIN_CLS = B.PUTIN_CLS
      AND A.DEPT_CD = B.DEPT_CD
      AND A.DEPT_CD = '22BB'
      AND A.YR = B.YR
      AND A.SEQ = B.SEQ)
      AND DEPT_CD = '22BB'

      DELETE  from GEMDPICT
      WHERE (PUTIN_DTE > @v_date1 and PUTIN_DTE <= @v_date2)
      AND DEPT_CD = '22BB'


      DELETE  from GEMTSTDT
      WHERE ( DTE > @v_date1 and DTE <= @v_date2)
      AND MTR_CD IN (SELECT DISTINCT MTR_CD FROM GEMTCDIT WHERE MGT_DEPT = '22BB')


     alter table GEMDPIDT Enable trigger GEMDPIDT_Change

     declare cur_GEMTPICT cursor for
        SELECT DISTINCT A.PUTIN_CLS,A.DEPT_CD,A.YR,A.SEQ  FROM mis..GEMDPICT_20060410 A,mis..GEMDPIDT_20060410 B
        WHERE 1 = 1
          AND (PUTIN_DTE > @v_date1 AND PUTIN_DTE <= @v_date2)
          AND  A.PUTIN_CLS = B.PUTIN_CLS
          AND  A.DEPT_CD   = B.DEPT_CD
          AND  A.YR        = B.YR
          AND  A.SEQ       = B.SEQ
          AND  A.DEPT_CD = '22BB'

    open  cur_GEMTPICT

    fetch cur_GEMTPICT into
           @PUTIN_CLS,
           @DEPT_CD,
           @YR,
           @SEQ

    while @@sqlstatus = 0
    begin
        INSERT INTO GEMDPICT
        SELECT * FROM GEMDPICT_20060410
        WHERE  PUTIN_CLS = @PUTIN_CLS
          AND  DEPT_CD   = @DEPT_CD
          AND  YR        = @YR
          AND  SEQ       = @SEQ

        INSERT INTO GEMDPIDT
        SELECT * FROM GEMDPIDT_20060410
        WHERE  PUTIN_CLS = @PUTIN_CLS
          AND  DEPT_CD   = @DEPT_CD
          AND  YR        = @YR
          AND  SEQ       = @SEQ

        fetch cur_GEMTPICT into
              @PUTIN_CLS,
              @DEPT_CD,
              @YR,
              @SEQ
    end -- while

    close cur_GEMTPICT
    deallocate cursor cur_GEMTPICT

end



