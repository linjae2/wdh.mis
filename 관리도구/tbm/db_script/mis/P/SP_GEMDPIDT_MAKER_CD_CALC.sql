/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : SP_GEMDPIDT_MAKER_CD_CALC                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Apr 13 2006  6:08PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : SP_GEMDPIDT_MAKER_CD_CALC                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'SP_GEMDPIDT_MAKER_CD_CALC')
begin
    DROP procedure SP_GEMDPIDT_MAKER_CD_CALC
end
go
create procedure SP_GEMDPIDT_MAKER_CD_CALC(@v_dept varchar(05),@v_item varchar(10))
as
begin
    declare @PUTIN_DTE      varchar(08),
            @PUTIN_CLS      varchar(01),
            @CALC_MAKER     varchar(08),
            @DEPT_CD        varchar(05),
            @MTR_CD         varchar(10),
            @MTR_SUBCD      varchar(02),
            @YR             varchar(04),
            @SEQ            Int,
            @ASSET_CLS      varchar(01)

    /*  1. 우선 해당테이블에 있는 트리거정보를 우선 disibled 한다.
        우선 해당일자에 해당하는 자료를 모두 삭제한다.
        BEGIN TRANSACTION
        exec  SP_GEMDPIDT_MAKER_CD_CALC '14AA','FRVS15'
--        ROLLBACK TRANSACTION


select PUTIN_DTE,b.*
  from mis..GEMDPICT a, mis..GEMDPIDT b
  where a.PUTIN_DTE > '2005-09'
    and a.PUTIN_CLS = b.PUTIN_CLS
    and a.DEPT_CD = b.DEPT_CD
    and a.YR = b.YR
    and a.SEQ = b.SEQ
    and rtrim(b.MAKER_CD) is null
    and a.DEPT_CD = '14AA'

SELECT * FROM GEMDPIDT
WHERE MTR_CD = :MTR_CD


select * FROM GEMDPIDT
where 1 = 1
AND LEN(MAKER_CD) < 4

UPDATE GEMDPIDT SET
 MAKER_CD = replicate('0', 4 - char_length(ltrim(rtrim(MAKER_CD))))+ltrim(rtrim(MAKER_CD))
where 1 = 1
AND LEN(MAKER_CD) < 4


          select   *  from GEMTRCLT
          WHERE  MGT_DEPT = '14AA'
          AND MTR_CD = :MTR_CD
          AND MTR_SUBCD = '01'
          AND ASSET_CLS = '1'
--          AND CONVERT(CHAR(8),CHA_DTETM,112) < '20050601'
          AND RTRIM(MAKER_CD) IS NOT NULL

  select PUTIN_DTE,B.* from GEMDPICT A,GEMDPIDT B
      WHERE PUTIN_DTE > '2006-04-01'
      AND A.PUTIN_CLS = B.PUTIN_CLS
      AND A.DEPT_CD = B.DEPT_CD
      AND A.YR = B.YR
--      AND PUTIN_DTE = '2005-12-16'
--    AND RTRIM(MAKER_CD) IS  NULL
      AND A.SEQ = B.SEQ
      and A.DEPT_CD = '14AA'
--      AND B.MTR_CD = 'STILLEN'

    */


--     alter table GEMDPIDT disable trigger GEMDPIDT_Change

     declare cur_GEMTPIDT cursor for
        SELECT DISTINCT SUBSTRING(PUTIN_DTE,1,4)+SUBSTRING(PUTIN_DTE,6,2)+SUBSTRING(PUTIN_DTE,9,2) PUTIN_DTE,
              B.DEPT_CD, B.PUTIN_CLS,B.MTR_CD,B.MTR_SUBCD,B.ASSET_CLS,B.YR,B.SEQ  FROM mis..GEMDPICT A,mis..GEMDPIDT B
        WHERE 1 = 1
          AND  A.PUTIN_CLS = B.PUTIN_CLS
          AND  A.DEPT_CD   = B.DEPT_CD
          AND  A.YR        = B.YR
          AND  A.SEQ       = B.SEQ
          AND  RTRIM(B.MAKER_CD) IS NULL
          AND  PUTIN_DTE > '2005-01'
          AND  MTR_CD      = isnull(rtrim(@v_item),MTR_CD)
          ANDA.DEPT_CD   = @v_dept


    open  cur_GEMTPIDT

    fetch cur_GEMTPIDT into
           @PUTIN_DTE,
           @DEPT_CD,
           @PUTIN_CLS,
           @MTR_CD,
           @MTR_SUBCD,
           @ASSET_CLS,
           @YR,
           @SEQ

    while @@sqlstatus = 0
    begin
          select   @CALC_MAKER = MAKER_CD  from GEMTRCLT
          WHERE  MGT_DEPT = @DEPT_CD
          AND MTR_CD = @MTR_CD
          AND MTR_SUBCD = @MTR_SUBCD
          AND ASSET_CLS = @ASSET_CLS
          AND CONVERT(CHAR(8),CHA_DTETM,112) < @PUTIN_DTE
          AND RTRIM(MAKER_CD) IS NOT NULL
          GROUP BY MTR_CD
          HAVING CHA_DTETM = MAX(CHA_DTETM)

          Print 'CALC_MAKER = %1!,PUTIN_CLS = %2!,DEPT_CD = %3!,YR = %4!,SEQ = %5!,MTR_CD= %6!',
                 @CALC_MAKER,@PUTIN_CLS,@DEPT_CD,@YR,@SEQ,@MTR_CD

          If  exists (select 1 from GEMDPIDT
                       where PUTIN_CLS   = @PUTIN_CLS
                         And DEPT_CD     = @DEPT_CD
  And YR          = @YR
                         And SEQ         = @SEQ
                         and MTR_CD      = @MTR_CD
                         AND MTR_SUBCD   = @MTR_SUBCD
                         AND ASSET_CLS   = @ASSET_CLS)
          begin

               UPDATE GEMDPIDT SET
                  MAKER_CD = @CALC_MAKER
               where PUTIN_CLS   = @PUTIN_CLS
                 And DEPT_CD     = @DEPT_CD
                 And YR          = @YR
                 And SEQ         = @SEQ
              and MTR_CD      = @MTR_CD
                 AND MTR_SUBCD   = @MTR_SUBCD
                 AND ASSET_CLS   = @ASSET_CLS

              Print 'OK  CALC_MAKER = %1!,PUTIN_CLS = %2!,DEPT_CD = %3!,YR = %4!,SEQ = %5!,MTR_CD = %6!',
          @CALC_MAKER,@PUTIN_CLS,@DEPT_CD,@YR,@SEQ,@MTR_CD
          end

    fetch cur_GEMTPIDT into
           @PUTIN_DTE,
           @DEPT_CD,
           @PUTIN_CLS,
           @MTR_CD,
           @MTR_SUBCD,
           @ASSET_CLS,
 @YR,
           @SEQ
    end -- while
--    alter table GEMDPIDT Enable trigger GEMDPIDT_Change
    close cur_GEMTPIDT
    deallocate cursor cur_GEMTPIDT
end




