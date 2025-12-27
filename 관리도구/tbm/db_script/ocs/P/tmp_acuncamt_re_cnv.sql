/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : tmp_acuncamt_re_cnv                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun 19 2006  9:56AM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : tmp_acuncamt_re_cnv                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'tmp_acuncamt_re_cnv')
begin
    DROP procedure tmp_acuncamt_re_cnv
end
goCREATE PROCEDURE    tmp_acuncamt_re_cnv AS
 
/*
-- =========================================================================================
-- 프로그램명    : tmp_acuncamt_re_cnv.sql
-- 형태          : procedure
-- 작성자        : 이희진
-- 작성일       : 2006.06.06
-- 내용          : acuncamt(미수입금)자료를 컨버젼 생성한다.
-- Source Table  : misuipm (미수회입)
-- Target Table  : acuncamt(미수입금)
-- Parameters    : 없음
-- 컴파일방법    : WinSql상에서 프로시져 삭제 후 create procedure 문장 copy 실행.
-- 실행방법      : WinSql상에서 exec tmp_acuncamt_re_cnv
-- 프로시져 삭제 : WinSql상에서 drop procedure tmp_acuncamt_re_cnv
-- 생성DATA삭제  : delete from acuncamt_temp where substring(convert(char(50),rcpdate,109),22,3) = '060'
--==========================================================================================
*/
 
BEGIN
 
declare     @mimidt             datetime    ,
            @mijrno             varchar(8)  ,
            @miipdt             datetime    ,
            @miipji             numeric(9)  ,
            @miipki             numeric(9)  ,
            @misycd             varchar(6)  ,
            @mihgam             numeric(9)  ,
            @micdam             numeric(9)  ,
            @miseqn             numeric(4)  ,
            @midpcd             varchar(3)  ,
 
            @new_mgrseqno       varchar(8)  ,
            @new_seqno          numeric(4)  ,
            @meddate            datetime    ,
 
            @cnt_str            varchar(9)  ,
         @cnt                numeric(9)  ,
            @check_no           numeric(9)
 
 
 
BEGIN TRANSACTION
 
select      @cnt     = 0
select      @cnt_str = ''
 
declare sel_cur cursor for
 
    /* 컨버젼 대상건 가져오기 */
    select  mimidt,                   /* 발생일자        */
            mijrno,                     /* 환자번호        */
            miipdt,                     /* 회입일자        */
            miipji,                     /* 회입지정        */
            miipki,                /* 회입일반        */
            misycd,                     /* 작업자          */
            mihgam,                     /* 현금수납금액    */
            micdam,                     /* 카드수납금액    */
            miseqn,             /* 관리번호        */
            midpcd                      /* 진료과          */
    from    acc.dbo.misuipm
 
    /* 2006년 일괄작업
    where   miipdt >= '2006-01-01 00:00'
    and     miipdt <= '2006-03-17 23:59'
    */
    /* 연도별 작업 (03, 04, 05, 06 년도 작업 할 것) */
 
    where substring(convert(char(8),miipdt,112),3,2) = '03'
 
    /* 테스트용
    and      mijrno = '00188313'
    */
    order by mijrno, mimidt
 
open sel_cur
 
 
fetch sel_cur into
 
       @mimidt, @mijrno, @miipdt, @miipji, @miipki, @misycd, @mihgam, @micdam, @miseqn, @midpcd
 
 
            /* 데이터 체크용 번호를 Insert시 rcpdate에 넣어두고 년도별 삭제시 활용토록 한다. */
 
            if substring(convert(char(8),@miipdt,112),3,2) = '97'
                begin
                    select @check_no  = 970
                end
            else if    substring(convert(char(8),@miipdt,112),3,2) = '98'
                begin
                    select @check_no  = 980
                end
            else if    substring(convert(char(8),@miipdt,112),3,2) = '99'
                begin
                    select @check_no  = 990
                end
            else if    substring(convert(char(8),@miipdt,112),3,2) ='00'
                begin
                    select @check_no  = 900
                end
            else if    substring(convert(char(8),@miipdt,112),3,2) = '01'
                begin
                    select @check_no  = 010
                end
            else if    substring(convert(char(8),@miipdt,112),3,2) = '02'
                begin
                    select @check_no  = 020
                end
            else if    substring(convert(char(8),@miipdt,112),3,2) = '03'
    begin
                    select @check_no  = 030
                end
            else if    substring(convert(char(8),@miipdt,112),3,2) = '04'
                begin
                    select @check_no  = 040
                end
            else if    substring(convert(char(8),@miipdt,112),3,2) = '05'
                begin
                    select @check_no  = 050
                end
            else if    substring(convert(char(8),@miipdt,112),3,2) = '06'
                begin
             select @check_no  = 060
                end
            else
                begin
                    select @check_no  = 800
                end
 
WHILE @@sqlstatus = 0
 
    begin
 
            select  @cnt = @cnt + 1
 
            select  @midpcd = rtrim(@midpcd)
 
            /* 접수일시, 환자번호 이용 관리번호 가져오기 */
            select  @new_mgrseqno = mgrseqno,
                    @meddate      = meddate
            from    acuncmst
  where   patno   = @mijrno
            and     convert(char(8),meddate,112)                  = convert(char(8),@mimidt,112)
 
 
            /* 접수일시, 환자번호 중복시 부서까지 비교 관리번호 가져오기*/
            if @@rowcount > 1
               begin
                   select  @new_mgrseqno = mgrseqno,
                           @meddate      = meddate
                   from    acuncmst
                   where   patno   = @mijrno
                   and     convert(char(8),meddate,112)            = convert(char(8),@mimidt,112)
                   and     substring(convert(char(30),meddate,109),19,2) = @midpcd
 
                   /* 접수일시, 환자번호, 부서까지 중복시 금액까지 비교하여 관리번호 가져오기 */
                   if @@rowcount > 1
                       begin
                           select  @new_mgrseqno = mgrseqno,
                                   @meddate      = meddate
                           from    acuncmst
                           where   patno   = @mijrno
                           and     convert(char(8),meddate,112)                  = convert(char(8),@mimidt,112)
                           and     substring(convert(char(30),meddate,109),19,2) = @midpcd
                           and     misuamt+ isnull(spcmisuamt, 0) = convert(numeric(9),@miipji + @miipki)
 
                           if @@rowcount > 1
                               begin
                                   SET ROWCOUNT 1
 
                                   select  @new_mgrseqno = mgrseqno,
                                           @meddate      = meddate
                                   from    acuncmst
                                   where   patno   =@mijrno
                                   and     convert(char(8),meddate,112)                  = convert(char(8),@mimidt,112)
                                   and     substring(convert(char(30),meddate,109),19,2) = @midpcd
          and     misuamt = convert(numeric(9),@miipji + @miipki)
                                   and     mgrseqno not in    (select   mgrseqno
                                                                from    acuncamt_temp
                                             where   patno   = @mijrno
                                                                and     convert(char(8),meddate,112)                  = convert(char(8),@mimidt,112)
                               and     substring(convert(char(30),meddate,109),19,2) = @midpcd
                                                                and     rcpamt = convert(numeric(9),@miipji + @miipki)
                        )
 
                                   SET ROWCOUNT 0
 
                   end
                           else if @@rowcount = 0
                               begin
 
 
                                   select  @new_mgrseqno = mgrseqno,
                                     @meddate      = meddate
                                   from    acuncmst
                                   where   patno   = @mijrno
                                   and     convert(char(8),meddate,112)    = convert(char(8),@mimidt,112)
                                   and     misuamt + isnull(spcmisuamt, 0) = convert(numeric(9),@miipji + @miipki)
 
 
                                   if @@rowcount = 0
                                      begin
 
                                          SET ROWCOUNT 1
 
                                          select  @new_mgrseqno = mgrseqno,
                                                  @meddate      = meddate
                                          from    acuncmst
                                          where   patno   = @mijrno
               and     convert(char(8),meddate,112)    = convert(char(8),@mimidt,112)
                                          and     misuamt > 0
                                          and     mgrseqno not in    (select  mgrseqno
                                                     from    acuncamt_temp
                                                                      where   patno   = @mijrno
                                                                      and     convert(char(8),meddate,112) = convert(char(8),@mimidt,112)
                                                                     )
 
                                          SET ROWCOUNT 0
 
                                   end
 
                               end
                       end
 
                   else if @@rowcount = 0
                       begin
 
             SET ROWCOUNT 1
 
                           select  @new_mgrseqno = mgrseqno,
                                   @meddate      = meddate
                           from    acuncmst
                           where   patno   = @mijrno
                           and     convert(char(8),meddate,112)    = convert(char(8),@mimidt,112)
                           and     misuamt + isnull(spcmisuamt, 0) = convert(numeric(9),@miipji + @miipki)
   and     mgrseqno not in    (select   mgrseqno
                                                       from    acuncamt_temp
                                                       where   patno   = @mijrno
          and     convert(char(8),meddate,112) = convert(char(8),@mimidt,112)
                                                       and     rcpamt = convert(numeric(9),@miipji + @miipki)
                                                      )
 
                           SET ROWCOUNT 0
                       end
               end
 
            /* 관리번호로 처리  */
            if @new_mgrseqno is not null
 
                begin
 
                    insert into acuncamt_temp (mgrseqno, rcpdate, seqno,
                                               rcpamt, rcpid, inputtyp, rcptype,
     cardamt1, cardamt2,
                                               patno, meddate)
                                 values       (@new_mgrseqno, dateadd(ms,@check_no,@miipdt), @miseqn,
                                               @miipji + @miipki, @misycd, null, '1',
                                               @micdam, 0,
                                               @mijrno, @meddate)
                end
 
 
 
        fetch sel_cur into
            @mimidt, @mijrno, @miipdt, @miipji, @miipki, @misycd, @mihgam, @micdam, @miseqn, @midpcd
 
    end
 
close sel_cur
 
deallocate cursor sel_cur
 
commit transaction
 
print 'Conversion end!!!'
 
END

