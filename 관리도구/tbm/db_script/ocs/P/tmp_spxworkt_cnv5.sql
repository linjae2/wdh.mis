/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : tmp_spxworkt_cnv5                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Apr  4 2006  6:36PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : tmp_spxworkt_cnv5                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'tmp_spxworkt_cnv5')
begin
    DROP procedure tmp_spxworkt_cnv5
end
go
CREATE PROCEDURE    tmp_spxworkt_cnv5

AS

BEGIN

declare     @pathno             varchar(20),
            @patno              varchar(8),
            @patname            varchar(20),
            @admdate            datetime,
            @wardno             varchar(3),
            @roomno             varchar(4),
            @meddept            varchar(3),
            @orddr              varchar(20),
            @acptdate           datetime,
            @confdate           datetime,
       @grosrslt           varchar(3000),
            @micrrslt           varchar(3000),
            @diagrslt           varchar(3000),
            @spexrslt           varchar(3000),
            @exemrslt           varchar(20),
            @molerslt          varchar(3000),
            @cellrslt           varchar(3000),
            @gyncheck           varchar(20),
            @gyntext            varchar(3000),
            @diagnote           varchar(3000),
            @diagdate           datetime,
            @confdr             varchar(20),
            @freezeyn           varchar(1),
            @acptid             varchar(7),
            @grosmfyn           varchar(1),
            @blocknum           numeric(22),
            @celblkyn        varchar(1),
            @slidenum           numeric(22),
            @photoyn            varchar(1),
            @saveyn             varchar(1),
            @confyn             varchar(1),
            @reptyn             varchar(1),
    @reptdate           varchar(10),
            @reptdr             varchar(7),
            @spexdate           datetime,
            @spexdr             varchar(7),
            @examdate           datetime,
            @examdr             varchar(7),
            @moledate           datetime,
            @moledr             varchar(7),
            @celldate           datetime,
            @celldr             varchar(7),
            @grexdate           datetime,
            @grossdrvarchar(7),
            @diagdr             varchar(7),
            @micdate            datetime,
            @micdr              varchar(7),
            @cytocode           varchar(20),
            @photo              varchar(100),
            @confdr1            varchar(20),
            @ordersrc           varchar(1)

BEGIN TRANSACTION


declare sel_cur cursor for

 select  distinct str_replace(a.jcsmno,'-',null), -- P병리번호          pathno
        a.jcjrno,       -- 환자번호patno
        c.hjname,       -- 환자명             patname
        case when b.jsjbdt <> '' then b.jsjbdt else a.jcjbdt end,     -- 입원일시/접수일시  admdat
        '',             -- 병동코드           wardno
        '',             -- 병실번호       room
        a.jcdpcd,       -- 진료과             medde
        '',             -- 방사선진단지정의   orddr
        b.jsjbdt,       -- (검체)접수일자     acptdate
        b.jsindt,       -- 확인일자           confdate
        convert(varchar(3000),b.jsyajd),   -- GROSS결과    grosrslt
        convert(varchar(3000),b.jsstjd),   -- MICRO결과    micrrslt
        convert(varchar(3000),b.jsdgjd),   -- DIAGNOSE결과    diagrslt
        '',             -- 특수검사결과       spexrslt
        '',           -- 면역조직검사결과   exemrslt
        '',             -- 면역.분자병리검사결과   molerslt
        '',             -- 유세포분석검사결과/EpithallalCell   cellrslt
        '',             -- gyncheck
        '',             -- gyntext
   ' ',            -- DIAGNOSISNOTE(진단후추가결과)   diagnote
        '',             -- 당원진단일자       diagdate
        b.jsincd,       -- 판독확인의사       confdr
        '',             -- 동결여부     freezeyn
        '',             --         acptid
        '',             --              grosmfyn
        0,              --              blocknum
        '',             --              celblkyn
        0,              -- SlideNo.     slidenum
        '',             -- 사진여부  photoyn
        '',             -- 보관여부     saveyn
        '',             -- 확인여부/진료사실통보발송여부   confyn
        case when a.jcyrgu = '1' then 'Y' else 'N' end, --  검사결과보고여부    reptyn
        b.jsindt,       -- 기안(품의)일자/보고일자 reptdate
        '',             -- 퇴원시의사   reptdr
        '',             --              spexdate
        '',             --              spexdr
        '',             -- 검사/촬영일  examdate
        '',             -- 검사지정의 examdr
        '',             --              moledate
        '',             --              moledr
        '',             -- 유세포분석검사일    celldate
        '',             -- 유세포분석검사의사  celldr
        '',             --    grexdate
        '',             --              grossdr
        '',             -- 진단의사     diagdr
        '',             -- MICRODate    micdate
        '',             -- MICRO의사    micdr
        'x' ,           --              cytocode
        '',             -- 사진       photo
        '',             -- confdr1
        ''              -- ordersrc */
from    opy.dbo.jchbamw a,
        opy.dbo.jsogenw b,
        acc.dbo.hjinfow c
where   a.jcjrno *= b.jsjrno
and     a.jcsmno *= b.jssmno
and     a.jcjrno *= c.hjjrno
--and     a.jcsmno not in ('IH05-1','05-1','IH05-159','IH06-1','S05-669','S06-287') -- 동일 병리번호에 여러명의 환자가 있어서 컨버젼 불가한 데이터
and     a.jcjbdt >= '2005-06-01'
and     a.jcjbdt <= '2006-03-28'
AND     a.jcsmno = 'IH06-42'

/*

select * from opy.dbo.jsogenw
where jssmno = 'S06-287' and jcjbdt = '2005-09-20'


select * from opy.dbo.jchbamw
where jcsmno = 'S06-287' and jcjbdt = '2005-09-20'




select * from opy.dbo.mygumsa
wheremymyno = 'IH05-159'


select * from opy.dbo.jchbamw
where jcsmno = 'IH05-1' and jcslip = 'P70'

select * from opy.dbo.mygumsa
where mymyno = 'IH05-1'


select * from opy.dbo.jchbamw
where jcsmno = 'IH06-1' and jcjbdt = '2005-09-20'

select *from opy.dbo.mygumsa
where mymyno = 'IH06-1'



select * from opy.dbo.jchbamw
where jcsmno = 'S05-669' and jcjbdt = '2005-07-01'


select * from opy.dbo.jchbamw
where jcsmno = 'S06-287' and jcjbdt = '2005-07-01'


select * from opa.dbo.worderw
where  wojrno = '00537645'



SELECT *
from    opy.dbo.jchbamw a,
        opy.dbo.jsogenw b,
        acc.dbo.hjinfow c
where   a.jcjrno *= b.jsjrno
and     a.jcsmno *= b.jssmno
and     a.jcjrno *= c.hjjrno
--and     a.jcsmno not in ('IH05-1','05-1','IH05-159','IH06-1','S05-669','S06-287') -- 동일 병리번호에 여러명의 환자가 있어서 컨버젼 불가한 데이터
and     a.jcjbdt >= '2005-06-01'
and     a.jcjbdt <= '2006-03-28'
and     a.jcsmno = 'S06-287'

select * from spxworkt
where pathno = 'S06287'

select * from spxexamt
where pathno = 'S06287'


*/

open sel_cur

print 'open'

fetch sel_cur into
        @pathno,    @patno,     @patname,   @admdate,
        @wardno,    @roomno,    @meddept,   @orddr,
        @acptdate,  @confdate,  @grosrslt,  @micrrslt,
        @diagrslt,  @spexrslt,  @exemrslt,  @molerslt,
        @cellrslt,  @gyncheck,  @gyntext,   @diagnote,
        @diagdate,  @confdr,    @freezeyn,  @acptid,
        @grosmfyn,  @blocknum,  @celblkyn,  @slidenum,
    @photoyn,   @saveyn,    @confyn,    @reptyn,
        @reptdate,  @reptdr,    @spexdate,  @spexdr,
        @examdate,  @examdr,    @moledate,  @moledr,
        @celldate,  @celldr,    @grexdate,  @grossdr,
        @diagdr,    @micdate,   @micdr,  @cytocode,
        @photo,     @confdr1,   @ordersrc

WHILE @@sqlstatus = 0
    begin

        /* 처방의 코드 가져오기  */
            select  @orddr = ''

            select  @orddr = max(jjdtcd)
            from    opy.dbo.jjubsuw
   where   str_replace(jjsmno,'-',null) = @pathno
            and     jjjrno = @patno
            and     jjgcdt = @acptdate
            and     jjdpcd = @meddept
            IF @@ERROR <> 0
               begin
                 select @orddr = ''
               end

            insert into spxworkt
                    (pathno,    patno,     patname,   admdate,
                     wardno,    roomno,    meddept,   orddr,
                     acptdate,  confdate,  grosrslt,  micrrslt,
             diagrslt,  spexrslt,  exemrslt,  molerslt,
                     cellrslt,  gyncheck,  gyntext,   diagnote,
                     diagdate,  confdr,    freezeyn,  acptid,
                     grosmfyn,  blocknum,  celblkyn,  slidenum,
                photoyn,   saveyn,    confyn,    reptyn,
                     reptdate,  reptdr,    spexdate,  spexdr,
                     examdate,  examdr,    moledate,  moledr,
                     celldate,  celldr,    grexdate,  grossdr,
              diagdr,    micdate,   micdr,     cytocode,
                     photo,     confdr1,   ordersrc)
              values(@pathno,    @patno,     @patname,   @admdate,
                     @wardno,    @roomno,    @meddept,   @orddr,
            @acptdate,  @confdate,  @grosrslt,  @micrrslt,
                     @diagrslt,  @spexrslt,  @exemrslt,  @molerslt,
                     @cellrslt,  @gyncheck,  @gyntext,   @diagnote,
                     case when @diagdate = '' then null else @diagdate end,
                     @confdr,    @freezeyn,  @acptid,
                     @grosmfyn,  @blocknum,  @celblkyn,  @slidenum,
                     @photoyn,   @saveyn,    @confyn,    @reptyn,
                     @reptdate,  @reptdr,
                    case when @spexdate = '' then null else @spexdate end,  @spexdr,
                     case when @examdate = '' then null else @examdate end,  @examdr,
                     case when @moledate = '' then null else @moledate end,  @moledr,
                     case when @celldate = '' then null else @celldate end,  @celldr,
                     case when @grexdate = '' then null else @grexdate end,  @grossdr,
                     @diagdr,
                     case when @micdate = '' then null else @micdate end,   @micdr,     @cytocode,
                     @photo,     @confdr1,   @ordersrc)

            IF @@ERROR <> 0
               begin
                 print ' TABLE(spxworkt) insert error! '
                 CLOSE sel_cur
                 deallocate cursor sel_cur
                 ROLLBACK TRANSACTION
                 RETURN
               end

        fetch sel_cur into

                 @pathno,    @patno,     @patname,   @admdate,
                 @wardno,    @roomno,    @meddept,   @orddr,
                 @acptdate,  @confdate,  @grosrslt,  @micrrslt,
                 @diagrslt,  @spexrslt,  @exemrslt,  @molerslt,
                 @cellrslt,  @gyncheck,  @gyntext,   @diagnote,
                 @diagdate, @confdr,    @freezeyn,  @acptid,
                 @grosmfyn,  @blocknum,  @celblkyn,  @slidenum,
                 @photoyn,   @saveyn,    @confyn,    @reptyn,
                 @reptdate,  @reptdr,    @spexdate,  @spexdr,
                 @examdate,@examdr,    @moledate,  @moledr,
                 @celldate,  @celldr,    @grexdate,  @grossdr,
                 @diagdr,    @micdate,   @micdr,     @cytocode,
                 @photo,     @confdr1,   @ordersrc
    end

close sel_cur
deallocate cursor sel_cur
commit transaction

print 'Conversion end!!!'

END


