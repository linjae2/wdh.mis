/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : pro_cjhj_new                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun 27 2006  8:25PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : pro_cjhj_new                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'pro_cjhj_new')
begin
    DROP procedure pro_cjhj_new
end
go-- drop procedure pro_cjhj_new
create Procedure pro_cjhj_new @acfmdt datetime, @actodt datetime
as

Declare @ls_patno Char(8),@ls_cjgu Char(01), @ls_meddept Char(03)
Declare @ldt_meddate datetime ,@ldt_smdt datetime, @ldt_rsvdfir datetime, @li_pcnt Integer, @li_cntz integer
Declare @ll_rcount integer, @ls_month char(2), @ll_term integer


select @ls_month = substring(convert(char(10),@acfmdt, 112),5,2)

Delete  test_db..temp_cjhjcnt_new
where month = @ls_month

IF @@error != 0
Begin
  RollBack
  Return -1000
End

Declare Set_cur_1 cursor for

select patno, meddate, meddept
from apoejubt
where meddate >= @acfmdt
  and meddate < @actodt
  and fstmedty = '0'
  and isnull(rejtyn,'N') = 'N'
--  and meddept = '02'
  and isnull(nochcd,'N') <> '22'          --타과의뢰건...
  and isnull(medyn,'N') = 'Y'
group by patno, meddate, meddept

Open Set_cur_1
Fetch  Set_cur_1 Into @ls_patno, @ldt_meddate, @ls_meddept

while @@sqlstatus != 2
  begin
    if (@@sqlstatus = 1)
    begin
      return -1
    end
    --예약일이 아니 수납처리된 접수일자를 가져온다...
    --여기서 중요한건 과연 수납처리된 예약건만 잡느냐, 수납에 상관없이 무조건 예약일만 대상으로 한건지가 관건??
    select @ldt_rsvdfir = min(meddate), @ll_rcount = count(*)
    from mdoptrvt
    where patno = @ls_patno
      and rsvdate > @ldt_meddate
      and isnull(rejtyn ,'N') = 'N'
      and isnull(convert(char(10),meddate,112),'N') <> 'N' --예약비 수납처리건..

    --if @ll_rcount >= 1
    --begin

    --end
    select @ls_month = substring(convert(char(10),@ldt_meddate, 112),5,2)
    select @ll_term     = isnull(datediff(dy,@ldt_meddate,@ldt_rsvdfir),0)
 
    insert into test_db..temp_cjhjcnt_new
    values (@ls_month,@ls_patno, @ldt_meddate, @ls_meddept, @ll_rcount, @ldt_rsvdfir, @ll_term)

    IF @@error  != 0
    Begin
      RollBack
      Return -2000
    End

    Fetch Set_cur_1 Into @ls_patno, @ldt_meddate, @ls_meddept

  end

Close Set_cur_1

--1. 전체초진환자건수
select dpcd, deptname, count(*)
from test_db.dbo.temp_cjhjcnt_new, codeptmt
where month = @ls_month
  and dpcd = meddept
group by dpcd, deptname

--2. 초진환자중 미예약건수
select dpcd, deptname, count(*)
from test_db.dbo.temp_cjhjcnt_new, codeptmt
where month = @ls_month
  and cnt = 0
  and dpcd = meddept
group by dpcd, deptname

--3. 초진환자중 다음예약이 있는 환자 리스트(기간표시)
select month,jrno,patname,dpcd,cnt,jbdt,rsvdate1,term
from test_db.dbo.temp_cjhjcnt_new, appatbat
where month = @ls_month
  and cnt <> 0
  and jrno = patno
order by dpcd

--4. 초진환자중 다음예약이 있는 환자 과별 평균예약기간
select dpcd,deptname, count(*), sum(term),((sum(term)/count(*)))
from test_db.dbo.temp_cjhjcnt_new, codeptmt
where month = @ls_month
  and cnt <> 0
  and dpcd = meddept
group by dpcd,deptname

--5. 초진내원후 재진예약후 미진료건....
/*
select month,jrno, a.patname, dpcd, cnt, jbdt, rsvdate1,term, isnull(b.medyn,'N')
from test_db.dbo.temp_cjhjcnt_new, appatbat a, apoejubt b
where month = @ls_month
  and cnt <> 0
  and jrno = a.patno
  and jrno = b.patno
  and rsvdate1 = b.meddate
  and isnull(b.rejtyn,'N') = 'N'
order by dpcd
*/

Return

