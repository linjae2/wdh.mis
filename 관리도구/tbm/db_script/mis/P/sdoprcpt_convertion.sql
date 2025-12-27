/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sdoprcpt_convertion                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Dec 22 2005  5:02PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sdoprcpt_convertion                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sdoprcpt_convertion')
begin
    DROP procedure sdoprcpt_convertion
end
go--exec sdoprcpt_convertion
--drop procedure sdoprcpt_convertion
--select * from   SNUDH_OCS.dbo.sdoprcpt

CREATE PROCEDURE  sdoprcpt_convertion

AS
BEGIN
declare @orddate            datetime,
        @dosno              int,
        @meddate        datetime,
        @patno              varchar(8),
        @hosptype           varchar(2),
        @ordtype            varchar(1),
        @shopcode           varchar(1),
        @confyn             varchar(1),
        @drugstat           varchar(1),
        @injtstat           varchar(1),
        @cmixstat           varchar(20),
        @cooptyn            varchar(1),
        @meddept            varchar(3),
        @userid             varchar(7),
        @rcpyn              varchar(1),
        @predosno           numeric(3,0),
        @rtnyn              varchar(1),
        @workdate           datetime,
        @dgijtype           varchar(1),
        @ordsite            varchar(3),
        @remarkyn           varchar(1),
 @infyn              varchar(1),
        @permdate           datetime,
        @dosdate            datetime,
        @dosid              varchar(6),
        @inoutgn            varchar(1),
        @gyobuno            varchar(13),
        @prtyn1         varchar(1),
        @sql_statue_cnt     int

BEGIN TRANSACTION

declare sel_cur cursor for

  select  ybtudt, -- 처방일자
        case ybslip when 'C30' THEN 1000 + ybseqn
                    when 'D30' THEN 2000 + ybseqn
      else ybseqn end, -- 투약번호
        ybjbdt, -- 접수일자
        ybjrno, -- 환자번호
        'SO',   -- 병원코드
        'N',    -- 처방구분  (정규:N 추가:A 응급:E 퇴원:D PRN:P)
        '',     -- 조제실
        '',     -- 확인여부/진료사실통보발송여부
        '2',    -- 약국STATUS (1:처방，2:접수，3:조제，4:대기，5:투약，9:기타(이상)
        '',     -- 주사STAT
        '',     -- 혼합주사STATUS
        '',     -- 상호작용여부
        ybdpcd, -- 진료과
        'US001', -- 사용자/결재자1/실시자
        'Y',    -- 수납여부
        0, --'',     -- 수정전투약번호
        '',     -- 반납/환불여부
        ybchdt, -- 작업일시
        '',     -- 약/주사구분 (약:1 약/주사:2 주사:3)
        ybdpcd, -- 처방장소,
        '',     -- 특기사항여부
        '',     -- 복약지도여부
        '',     -- 완료일자
        '',     -- 복용일자/투약일자
        '',     -- 투약약사
        '',     -- 지역내/외구분 (내:1，외:2)
        '',     -- 처방전교부번호
        'Y'     -- 1차PRINT여부
  from   pha.dbo.ybosepw
  where   ybjbdt >= '2005-01-01'
  and     ybjbdt <= '2005-01-31'

open sel_cur

print 'open'

fetch sel_cur into
            @orddate,    @dosno,      @meddate,    @patno,
            @hosptype,   @ordtype,    @shopcode,   @confyn,
            @drugstat,   @injtstat,   @cmixstat,   @cooptyn,
            @meddept,    @userid,     @rcpyn,      @predosno,
            @rtnyn,      @workdate,   @dgijtype,   @ordsite,
            @remarkyn,   @infyn,      @permdate,   @dosdate,
            @dosid,      @inoutgn,    @gyobuno,    @prtyn1

WHILE @@sqlstatus = 0
-- while (@@fetch_status <> -1)
    begin
       if not exists(select *
                     from   SNUDH_OCS.dbo.sdoprcpt
                     where  orddate = @orddate
                     and    dosno   = @dosno)
          begin

            insert into SNUDH_OCS.dbo.sdoprcpt
                   (orddate,     dosno,       meddate,     patno,
                    hosptype,    ordtype,     shopcode,    confyn,
                    drugstat,    injtstat,    cmixstat,    cooptyn,
                    meddept,     userid,      rcpyn,       predosno,
                    rtnyn,       workdate,    dgijtype,    ordsite,
                    remarkyn,    infyn,permdate,    dosdate,
                    dosid,       inoutgn,     gyobuno,     prtyn1)
             values(@orddate,    @dosno,      @meddate,    @patno,
                    @hosptype,   @ordtype,    @shopcode,   @confyn,
                    @drugstat,   @injtstat,   @cmixstat,   @cooptyn,
                    @meddept,    @userid,     @rcpyn,      @predosno,
                    @rtnyn,      @workdate,   @dgijtype,   @ordsite,
                    @remarkyn,   @infyn,      @permdate,   @dosdate,
                   @dosid,      @inoutgn,    @gyobuno,    @prtyn1)
             print ' TABLE(sdoprcpt) insert ok! '
            IF @@ERROR <> 0
               begin
                 print ' TABLE(sdoprcpt) insert error! '
                 CLOSE cu_1
--                 deallocate cursor sel_cur
                 ROLLBACK TRANSACTION
                 RETURN
               end
          end

        fetch sel_cur into
            @orddate,    @dosno,      @meddate,    @patno,
            @hosptype,   @ordtype,    @shopcode,   @confyn,
            @drugstat,   @injtstat,   @cmixstat,   @cooptyn,
            @meddept,    @userid,     @rcpyn,      @predosno,
            @rtnyn,      @workdate,   @dgijtype,   @ordsite,
            @remarkyn,@infyn,      @permdate,   @dosdate,
            @dosid,      @inoutgn,    @gyobuno,    @prtyn1

    end

close sel_cur
--deallocate cursor cu_1
commit transaction

print 'insert end!!!'

END







