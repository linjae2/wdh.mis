DROP PROCEDURE SP_GEMTSTDT_PO_CALC_MONTH
GO

create procedure SP_GEMTSTDT_PO_CALC_MONTH(@v_date1 varchar(10), @v_date2 varchar(10),@v_item varchar(10))
as
begin
    declare @TOUT_CLS       varchar(01),
            @DEPT_CD        varchar(05),
            @YR             varchar(04),
            @SEQ            int,
            @LINE_NO        numeric(03)



    declare @olduserid       varchar(10),
            @oldkind         int,
            @stmt            varchar(3000),
            @rowno           int

    /*  1. 우선 해당테이블에 있는 트리거 정보를 우선 disibled 한다.
        우선 해당일자에 해당하는 자료를 모두 삭제한다.
        exec  SP_GEMTSTDT_PO_CALC_MONTH '2005-12-01','2005-12-31',''
        --sp_help GEMDPODT

      SELECT *  from GEMDPODT
      where YR = '2005'
      AND SEQ IN (
      select DISTINCT A.SEQ from GEMDPOCT A,GEMDPODT B
      WHERE (TOUT_DTE > '2005-12-01' and TOUT_DTE <= '2005-12-31')
      AND A.TOUT_CLS = B.TOUT_CLS
      AND A.DEPT_CD = B.DEPT_CD
      AND A.YR = B.YR
      AND A.SEQ = B.SEQ)
      AND DEPT_CD = '22BB'



      SELECT TOUT_CLS,DEPT_CD,YR,SEQ,LINE_NO,COUNT(*)  from GEMDPODT_20060406
      where YR = '2005'
      AND SEQ IN (
      select DISTINCT A.SEQ from GEMDPOCT_20060406 A,GEMDPODT_20060406 B
      WHERE (TOUT_DTE > '2005-12-01' and TOUT_DTE <= '2005-12-31')
      AND A.TOUT_CLS = B.TOUT_CLS
      AND A.DEPT_CD = B.DEPT_CD
      AND A.YR = B.YR
      AND A.SEQ = B.SEQ)
      GROUP BY TOUT_CLS,DEPT_CD,YR,SEQ,LINE_NO

        SELECT B.*  FROM mis..GEMDPOCT_20060410 A,mis..GEMDPODT_20060410 B
        WHERE 1 = 1
          AND (TOUT_DTE > '2005-12-01' and TOUT_DTE <= '2005-12-31')
          AND  A.TOUT_CLS  = B.TOUT_CLS
          AND  A.DEPT_CD   = B.DEPT_CD
          AND  A.YR        = B.YR
          AND B.DEPT_CD = '22BB'
          AND  A.SEQ       = B.SEQ

      SELECT count(*)  from GEMDPODT
      where YR = '2005'
      AND SEQ IN (
      select DISTINCT A.SEQ from GEMDPOCT A,GEMDPODT B
      WHERE (TOUT_DTE > '2005-12-01' and TOUT_DTE <= '2005-12-31')
      AND A.TOUT_CLS = B.TOUT_CLS
      AND A.DEPT_CD = B.DEPT_CD
      AND A.YR = B.YR
      AND A.SEQ = B.SEQ)
      AND DEPT_CD = '22BB'


      SELECT count(*)  from GEMDPODT_20060410
      where YR = '2005'
      AND SEQ IN (
      select DISTINCT A.SEQ from GEMDPOCT_20060410 A,GEMDPODT_20060410 B
      WHERE (TOUT_DTE > '2005-12-01' and TOUT_DTE <= '2005-12-31')
      AND A.TOUT_CLS = B.TOUT_CLS
      AND A.DEPT_CD = B.DEPT_CD
      AND A.YR = B.YR
      AND A.SEQ = B.SEQ)

      SELECT *  from GEMDPODT
      where YR = '2005'
      AND SEQ IN (
      select DISTINCT A.SEQ from GEMDPOCT A,GEMDPODT B
      WHERE (TOUT_DTE > '2005-12-01' and TOUT_DTE <= '2005-12-31')
      AND A.TOUT_CLS = B.TOUT_CLS
      AND A.DEPT_CD = B.DEPT_CD
      AND B.DEPT_CD = '22BB'
      AND A.YR = B.YR
      AND A.SEQ = B.SEQ)
      AND DEPT_CD = '22BB'

      SELECT *  from GEMDPOCT
      WHERE (TOUT_DTE > '2005-12-01' and TOUT_DTE <= '2005-12-31')
      AND DEPT_CD = '22BB'


      select *  from GEMTSTDT
      WHERE (DTE > '2005-12-01' and DTE <= '2005-12-31')
      AND MTR_CD IN (SELECT MTR_CD FROM GEMTCDIT WHERE MGT_DEPT = '22BB')


      DELETE  from GEMTSTDT
      WHERE (DTE > '2005-12-01' and DTE <= '2005-12-31')
      AND MTR_CD IN (SELECT MTR_CD FROM GEMTCDIT WHERE MGT_DEPT = '22BB')


      DELETE  from GEMDPOCT
      WHERE (TOUT_DTE > '2005-12-01' and TOUT_DTE <= '2005-12-31')

      DELETE  from GEMDPODT
      where YR = '2005'
      AND SEQ IN (
      select DISTINCT A.SEQ from GEMDPOCT A,GEMDPODT B
      WHERE (TOUT_DTE > '2005-12-01' and TOUT_DTE <= '2005-12-31')
      AND A.TOUT_CLS = B.TOUT_CLS
      AND A.DEPT_CD = B.DEPT_CD
      AND A.YR = B.YR
      AND A.SEQ = B.SEQ)

    */
     alter table GEMDPODT disable trigger GEMDPODT_Change

      DELETE  from GEMDPODT
      where YR = '2005'
      AND SEQ IN (
      select DISTINCT A.SEQ from GEMDPOCT_20060410 A,GEMDPODT_20060410 B
      WHERE (TOUT_DTE > @v_date1 and TOUT_DTE <= @v_date2)
      AND A.TOUT_CLS = B.TOUT_CLS
      AND A.DEPT_CD = B.DEPT_CD
      AND A.YR = B.YR
      AND A.SEQ = B.SEQ)
      AND DEPT_CD = '22BB'

      DELETE  from GEMDPOCT
      WHERE (TOUT_DTE > @v_date1 and TOUT_DTE <= @v_date2)
      AND DEPT_CD = '22BB'

--      DELETE  from GEMTSTDT
--      WHERE ( DTE > @v_date1 and DTE <= @v_date2)
     alter table GEMDPODT Enable trigger GEMDPODT_Change

     declare cur_GEMDPOCT cursor for
        SELECT DISTINCT A.TOUT_CLS,A.DEPT_CD,A.YR,A.SEQ  FROM mis..GEMDPOCT_20060410 A,mis..GEMDPODT_20060410 B
        WHERE 1 = 1
          AND (TOUT_DTE > @v_date1 AND TOUT_DTE <= @v_date2)
          AND  A.TOUT_CLS  = B.TOUT_CLS
          AND  A.DEPT_CD   = B.DEPT_CD
          AND  A.YR        = B.YR
          AND  A.SEQ       = B.SEQ
          AND  A.DEPT_CD   = '22BB'

    open  cur_GEMDPOCT

    fetch cur_GEMDPOCT into
           @TOUT_CLS,
           @DEPT_CD,
           @YR,
           @SEQ

    while @@sqlstatus = 0
    begin
        If not exists (select 1 from GEMDPOCT
                       where TOUT_CLS    = @TOUT_CLS
                         And DEPT_CD     = @DEPT_CD
                         And YR          = @YR
                         And SEQ         = @SEQ)
        begin
              INSERT INTO GEMDPOCT
              SELECT * FROM GEMDPOCT_20060410
              WHERE  TOUT_CLS  = @TOUT_CLS
                AND  DEPT_CD   = @DEPT_CD
                AND  YR        = @YR
                AND  SEQ       = @SEQ

              INSERT INTO GEMDPODT
              SELECT * FROM GEMDPODT_20060410
              WHERE  TOUT_CLS  = @TOUT_CLS
                AND  DEPT_CD   = @DEPT_CD
                AND  YR        = @YR
                AND  SEQ       = @SEQ

       end
       fetch cur_GEMDPOCT into
              @TOUT_CLS,
              @DEPT_CD,
              @YR,
              @SEQ
    end -- while

    close cur_GEMDPOCT
    deallocate cursor cur_GEMDPOCT
end



