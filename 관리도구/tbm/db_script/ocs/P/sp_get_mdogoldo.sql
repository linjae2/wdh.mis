/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_get_mdogoldo                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun 13 2006  5:24PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_get_mdogoldo                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_get_mdogoldo')
begin
    DROP procedure sp_get_mdogoldo
end
go
create procedure sp_get_mdogoldo(
  @a_patno varchar(8),
  @a_meddept varchar(3),
  @a_fromdate varchar(10),
  @a_todate varchar(10),
  @a_gubun varchar(1),
  @a_outyn varchar(4),
  @a_rtnyn varchar(4),
  @a_rcptype varchar(1))
as
begin

 ------------------------------------------------------------------------------------
    -------------------------------- temporary table create ----------------------------
    ------------------------------------------------------------------------------------
    CREATE TABLE #mdogoldo_s (
        trans_yy             varchar(4) NULL,
        trans_seq            numeric(6, 0) NULL,
        trans_type           varchar(1) NULL,
        mtr_cd               varchar(7) NULL,
        trans_date         datetime NULL,
        req_qty              numeric(10, 3) NULL,
        out_qty              numeric(10, 3) NULL,
        use_qty              numeric(10, 3) NULL,
        waste_qty            numeric(10, 3) NULL,
        rtn_qty   numeric(10, 3) NULL,
        pat_ret_qty          numeric(10, 3) NULL,
        unit                 varchar(4) NULL,
        meddr                varchar(7) NULL,
        meddept              varchar(3) NULL,
        patno                varchar(8) NULL,
        ordcode              varchar(10) NULL,
        meddate              datetime NULL,
        serial               numeric(5, 0) NULL,
        out_id               varchar(7) NULL,
        rtn_id               varchar(7) NULL,
        rece_id              varchar(7) NULL,
        req_reason           varchar(50) NULL,
        out_yn               varchar(1) NULL,
        out_cust_cd          varchar(2) NULL,
        out_flag             varchar(1) NULL,
        ret_flag varchar(1) NULL,
        pat_ret_flag         varchar(1) NULL,
        rel_trans_yy         varchar(4) NULL,
        rel_trans_seq        numeric(6, 0) NULL,
        fst_editid           varchar(5) NULL,
        editdate             datetime NULL,
        editid               varchar(7) NULL,
        state                varchar(1) NULL,
        fst_date             datetime NULL,
        rcptype              varchar(1) Null)

    CREATE TABLE #mdogoldo_o (
        trans_yy             varchar(4) NULL,
        trans_seq            numeric(6, 0) NULL,
        trans_type           varchar(1) NULL,
        mtr_cd               varchar(7) NULL,
        trans_date           datetime NULL,
        req_qty              numeric(10, 3) NULL,
     out_qty              numeric(10, 3) NULL,
        use_qty              numeric(10, 3) NULL,
        waste_qty            numeric(10, 3) NULL,
        rtn_qty              numeric(10, 3) NULL,
        pat_ret_qty          numeric(10, 3) NULL,
     unit                 varchar(4) NULL,
        meddr                varchar(7) NULL,
        meddept              varchar(3) NULL,
        patno                varchar(8) NULL,
        ordcode              varchar(10) NULL,
        meddate       datetime NULL,
        serial               numeric(5, 0) NULL,
        out_id               varchar(7) NULL,
        rtn_id               varchar(7) NULL,
        rece_id              varchar(7) NULL,
        req_reason           varchar(50)NULL,
        out_yn               varchar(1) NULL,
        out_cust_cd          varchar(2) NULL,
        out_flag             varchar(1) NULL,
        ret_flag             varchar(1) NULL,
        pat_ret_flag         varchar(1) NULL,
        rel_trans_yy         varchar(4) NULL,
        rel_trans_seq        numeric(6, 0) NULL,
        fst_editid           varchar(5) NULL,
        editdate             datetime NULL,
        editid               varchar(7) NULL,
        state                varchar(1) NULL,
        fst_date             datetime NULL)

    CREATE TABLE #mdogoldo_r (
        trans_yy             varchar(4) NULL,
        trans_seq            numeric(6, 0) NULL,
        trans_type           varchar(1) NULL,
        mtr_cd            varchar(7) NULL,
        trans_date           datetime NULL,
        req_qty              numeric(10, 3) NULL,
        out_qty              numeric(10, 3) NULL,
        use_qty              numeric(10, 3) NULL,
        waste_qty  numeric(10, 3) NULL,
        rtn_qty              numeric(10, 3) NULL,
        pat_ret_qty          numeric(10, 3) NULL,
        unit                 varchar(4) NULL,
        meddr                varchar(7) NULL,
        meddept              varchar(3) NULL,
        patno                varchar(8) NULL,
        ordcode              varchar(10) NULL,
        meddate              datetime NULL,
        serial               numeric(5, 0) NULL,
        out_id               varchar(7) NULL,
  rtn_id               varchar(7) NULL,
        rece_id              varchar(7) NULL,
        req_reason           varchar(50) NULL,
        out_yn               varchar(1) NULL,
        out_cust_cd          varchar(2) NULL,
        out_flag    varchar(1) NULL,
        ret_flag             varchar(1) NULL,
        pat_ret_flag         varchar(1) NULL,
        rel_trans_yy         varchar(4) NULL,
        rel_trans_seq        numeric(6, 0) NULL,
        fst_editid           varchar(5) NULL,
        editdate             datetime NULL,
        editid               varchar(7) NULL,
        state                varchar(1) NULL,
        fst_date             datetime NULL)

    CREATE TABLE #mdogoldo_p (
        trans_yy             varchar(4) NULL,
        trans_seq            numeric(6, 0) NULL,
        trans_type           varchar(1) NULL,
        mtr_cd               varchar(7) NULL,
        trans_date           datetime NULL,
        req_qty              numeric(10, 3) NULL,
        out_qty              numeric(10, 3) NULL,
        use_qty              numeric(10, 3) NULL,
        waste_qty            numeric(10, 3) NULL,
        rtn_qty              numeric(10, 3) NULL,
        pat_ret_qty          numeric(10, 3) NULL,
        unit                 varchar(4) NULL,
        meddr                varchar(7) NULL,
        meddept              varchar(3) NULL,
        patno                varchar(8) NULL,
        ordcode              varchar(10) NULL,
        meddate          datetime NULL,
        serial               numeric(5, 0) NULL,
        out_id               varchar(7) NULL,
        rtn_id               varchar(7) NULL,
        rece_id              varchar(7) NULL,
        req_reason           varchar(50) NULL,
        out_yn               varchar(1) NULL,
        out_cust_cd          varchar(2) NULL,
        out_flag             varchar(1) NULL,
        ret_flag             varchar(1) NULL,
        pat_ret_flag         varchar(1) NULL,
        rel_trans_yy         varchar(4) NULL,
        rel_trans_seq        numeric(6, 0) NULL,
        fst_editid           varchar(5) NULL,
        editdate             datetime NULL,
        editid               varchar(7) NULL,
        statevarchar(1) NULL,
        fst_date             datetime NULL)


        /* 환자 미수여부 */
    CREATE TABLE #mdogold_misu (
        patno              varchar(8) NULL,
        meddate            datetime NULL )

    ------------------------------------------------------------------------------------
    --------------------------------a_gubun = '0'----------------------------------------------------
    ------------------------------------------------------------------------------------
    if @a_gubun = '0'
    begin
        insert into #mdogoldo_s
        select m.trans_yy, m.trans_seq, m.trans_type, m.mtr_cd, m.trans_date, m.req_qty, m.out_qty, m.use_qty, m.waste_qty, m.rtn_qty, m.pat_ret_qty, m.unit, m.meddr, m.meddept, m.patno, m.ordcode, m.meddate, m.serial, m.out_id, m.rtn_id, m.rece_id, m.req_reason, m.out_yn, m.out_cust_cd, m.out_flag, m.ret_flag, m.pat_ret_flag, m.rel_trans_yy, m.rel_trans_seq, m.fst_editid, m.editdate, m.editid, m.state, m.fst_date, ''          from mdogoldo m

         where m.trans_type in ('1', '2')
           and m.state      =  'Y'
           and m.patno      =  isnull(rtrim(@a_patno), m.patno)
           and m.meddept    =  isnull(rtrim(@a_meddept), m.meddept)
           and m.trans_date >= convert(datetime, @a_fromdate)
           and m.trans_date <  dateadd(day, 1,convert(datetime, @a_todate))

        insert into #mdogoldo_o
        select m.trans_yy, m.trans_seq, m.trans_type, m.mtr_cd, m.trans_date, m.req_qty, m.out_qty, m.use_qty, m.waste_qty, m.rtn_qty, m.pat_ret_qty, m.unit, m.meddr, m.meddept, m.patno, m.ordcode, m.meddate, m.serial, m.out_id, m.rtn_id, m.rece_id, m.req_reason, m.out_yn, m.out_cust_cd, m.out_flag, m.ret_flag, m.pat_ret_flag, m.rel_trans_yy, m.rel_trans_seq, m.fst_editid,
m.editdate, m.editid, m.state, m.fst_date
          from mdogoldo m
         where m.trans_type = '3'
           and m.state      = 'Y'
           and m.patno      = isnull(rtrim(@a_patno), m.patno)
           and m.meddept    = isnull(rtrim(@a_meddept), m.meddept)
           and exists (
                        select 1
                          from #mdogoldo_s d
                         where m.rel_trans_yy = d.trans_yy
                           and m.rel_trans_seq = d.trans_seq )

 insert into #mdogoldo_r        select m.trans_yy, m.trans_seq, m.trans_type, m.mtr_cd, m.trans_date, m.req_qty, m.out_qty, m.use_qty, m.waste_qty, m.rtn_qty, m.pat_ret_qty, m.unit, m.meddr, m.meddept, m.patno, m.ordcode, m.meddate, m.serial, m.out_id,m.rtn_id, m.rece_id, m.req_reason, m.out_yn, m.out_cust_cd, m.out_flag, m.ret_flag, m.pat_ret_flag, m.rel_trans_yy, m.rel_trans_seq, m.fst_editid, m.editdate, m.editid, m.state, m.fst_date
          from mdogoldo m
         where m.trans_type = '4'
        and m.state      = 'Y'
           and m.patno      = isnull(rtrim(@a_patno), m.patno)
           and m.meddept    = isnull(rtrim(@a_meddept), m.meddept)
           and exists (
                        select 1
                          from #mdogoldo_o d
                         where m.rel_trans_yy = d.trans_yy
                           and m.rel_trans_seq = d.trans_seq )

        insert into #mdogoldo_p
        select m.trans_yy, m.trans_seq, m.trans_type, m.mtr_cd, m.trans_date, m.req_qty, m.out_qty, m.use_qty, m.waste_qty, m.rtn_qty, m.pat_ret_qty, m.unit, m.meddr, m.meddept, m.patno, m.ordcode, m.meddate, m.serial, m.out_id, m.rtn_id, m.rece_id, m.req_reason, m.out_yn, m.out_cust_cd, m.out_flag, m.ret_flag, m.pat_ret_flag, m.rel_tr
ans_yy, m.rel_trans_seq, m.fst_editid, m.editdate, m.editid, m.state, m.fst_date
          from mdogoldo m
         where m.trans_type = '5'
           and m.state      = 'Y'
           and m.patno      = isnull(rtrim(@a_patno), m.patno)
           and m.meddept    = isnull(rtrim(@a_meddept), m.meddept)
           and exists (
                        select 1
                          from #mdogoldo_r d
                         where m.rel_trans_yy = d.trans_yy
                           and m.rel_trans_seq = d.trans_seq )
    end

    ------------------------------------------------------------------------------------
    --------------------------------a_gubun = '1'----------------------------------------------------
    ------------------------------------------------------------------------------------
    if @a_gubun = '1'
    begin
        insert into #mdogoldo_o  -- 불출
        select m.trans_yy, m.trans_seq, m.trans_type, m.mtr_cd, m.trans_date, m.req_qty, m.out_qty, m.use_qty, m.waste_qty, m.rtn_qty, m.pat_ret_qty, m.unit, m.meddr, m.meddept, m.patno, m.ordcode, m.meddate, m.serial, m.out_id, m.rtn_id, m.rece_id, m.req_reason, m.out_yn, m.out_cust_cd, m.out_flag, m.ret_flag, m.pat_ret_flag, m.rel_trans_yy, m.rel_trans_seq, m.f
st_editid, m.editdate, m.editid, m.state, m.fst_date
          from mdogoldo m
         where m.trans_type = '3'
           and m.state      = 'Y'
           and m.patno      = isnull(rtrim(@a_patno), m.patno)
           and m.meddept    = isnull(rtrim(@a_meddept), m.meddept)
           and trans_date >= convert(datetime, @a_fromdate)
           and trans_date <  dateadd(day, 1,convert(datetime, @a_todate))

        insert into #mdogoldo_s
        select m.trans_yy, m.trans_seq, m.trans_type, m.mtr_cd, m.trans_date, m.req_qty, m.out_qty, m.use_qty, m.waste_qty, m.rtn_qty, m.pat_ret_qty, m.unit, m.meddr, m.meddept, m.patno, m.ordcode, m.meddate, m.serial, m.out_id, m.rtn_id, m.rece_id, m.req_reason, m.out_yn, m.out_cust_cd, m.out_flag, m.ret_flag
, m.pat_ret_flag, m.rel_trans_yy, m.rel_trans_seq, m.fst_editid, m.editdate, m.editid, m.state, m.fst_date, ''
          from mdogoldo m
         where m.trans_type in ('1', '2')
           and m.state      =  'Y'
           and m.patno      =  isnull(rtrim(@a_patno), m.patno)
           and m.meddept    =  isnull(rtrim(@a_meddept), m.meddept)
           and exists (
                        select 1
                          from #mdogoldo_o d
                         where m.trans_yy = d.rel_trans_yy
                           and m.trans_seq = d.rel_trans_seq )

        insert into #mdogoldo_r
        select m.trans_yy, m.trans_seq, m.trans_type, m.mtr_cd, m.trans_date, m.req_qty, m.out_qty, m.use_qty, m.waste_qty, m.rtn_qty, m.pat_ret_qty, m.unit, m.meddr, m.meddept, m.patno, m.ordcode, m.meddate, m.serial, m.out_id, m.rtn_id, m.rece_id, m.req_reason, m.out_yn, m.out_cust_cd, m.out_flag, m.ret_flag, m.pat_ret_flag, m.rel_trans_yy, m.rel_trans_seq, m.fst_editid, m.editdate, m.editid, m.stat
e, m.fst_date
          from mdogoldo m
         where m.trans_type = '4'
           and m.state      = 'Y'
           and m.patno      = isnull(rtrim(@a_patno), m.patno)
           and m.meddept    = isnull(rtrim(@a_meddept), m.meddept)
and exists (
                        select 1
                          from #mdogoldo_o d
                         where m.rel_trans_yy = d.trans_yy
                           and m.rel_trans_seq = d.trans_seq )

        insert into #mdogoldo_p
      select m.trans_yy, m.trans_seq, m.trans_type, m.mtr_cd, m.trans_date, m.req_qty, m.out_qty, m.use_qty, m.waste_qty, m.rtn_qty, m.pat_ret_qty, m.unit, m.meddr, m.meddept, m.patno, m.ordcode, m.meddate, m.serial, m.out_id, m.rtn_id, m.rece_id, m.req_r
eason, m.out_yn, m.out_cust_cd, m.out_flag, m.ret_flag, m.pat_ret_flag, m.rel_trans_yy, m.rel_trans_seq, m.fst_editid, m.editdate, m.editid, m.state, m.fst_date
          from mdogoldo m
         where m.trans_type = '5'
           and m.state      = 'Y'
           and m.patno      = isnull(rtrim(@a_patno), m.patno)
           and m.meddept    = isnull(rtrim(@a_meddept), m.meddept)
           and exists (
                        select 1
                          from #mdogoldo_r d
           where m.rel_trans_yy = d.trans_yy
                           and m.rel_trans_seq = d.trans_seq )
    end

    ------------------------------------------------------------------------------------
    --------------------------------a_gubun= '2'----------------------------------------------------
    ------------------------------------------------------------------------------------
    if @a_gubun = '2'
    begin
        insert into #mdogoldo_r
        select m.trans_yy, m.trans_seq, m.trans_type, m.mtr_cd, m.trans_date, m.req_qty, m.out_qty, m.use_qty, m.waste_qty, m.rtn_qty, m.pat_ret_qty, m.unit, m.meddr, m.meddept, m.patno, m.ordcode, m.meddate, m.serial, m.out_id, m.rtn_id, m.rece_id, m.req_reason, m.out_yn, m.out_cust_cd, m.out
_flag, m.ret_flag, m.pat_ret_flag, m.rel_trans_yy, m.rel_trans_seq, m.fst_editid, m.editdate, m.editid, m.state, m.fst_date
          from mdogoldo m
         where m.trans_type =  '4'
           and m.state      =  'Y'
           and m.patno      =isnull(rtrim(@a_patno), m.patno)
           and m.meddept    =  isnull(rtrim(@a_meddept), m.meddept)
           and trans_date   >= convert(datetime, @a_fromdate)
           and trans_date   <  dateadd(day, 1,convert(datetime, @a_todate))

        insert into #mdogoldo_o        select m.trans_yy, m.trans_seq, m.trans_type, m.mtr_cd, m.trans_date, m.req_qty, m.out_qty, m.use_qty, m.waste_qty, m.rtn_qty, m.pat_ret_qty, m.unit, m.meddr, m.meddept, m.patno, m.ordcode, m.meddate, m.serial, m.out_id, m.r
tn_id, m.rece_id, m.req_reason, m.out_yn, m.out_cust_cd, m.out_flag, m.ret_flag, m.pat_ret_flag, m.rel_trans_yy, m.rel_trans_seq, m.fst_editid, m.editdate, m.editid, m.state, m.fst_date
          from mdogoldo m
         where m.trans_type = '3'
     and m.state      = 'Y'
           and m.patno      = isnull(rtrim(@a_patno), m.patno)
           and m.meddept    = isnull(rtrim(@a_meddept), m.meddept)
           and exists (
                        select 1
                          from #mdogoldo_r d
                         where m.trans_yy = d.rel_trans_yy
                           and m.trans_seq = d.rel_trans_seq )

        insert into #mdogoldo_s
        select m.trans_yy, m.trans_seq, m.trans_type, m.mtr_cd, m.trans_date, m.req_qty, m.out_qty, m.use_qty, m.waste_qty, m.rtn_qty, m.pat_ret_qty, m.unit, m.meddr, m.meddept, m.patno, m.ordcode, m.meddate, m.serial, m.out_id, m.rtn_id, m.rece_id, m.req_reason, m.out_yn, m.out_cust_cd, m.out_flag, m.ret_flag, m.pat_ret_flag, m.rel_trans
_yy, m.rel_trans_seq, m.fst_editid, m.editdate, m.editid, m.state, m.fst_date, ''
          from mdogoldo m
         where m.trans_type in ('1', '2')
           and m.state      =  'Y'
           and m.patno      =  isnull(rtrim(@a_patno), m.patno)
          and m.meddept    =  isnull(rtrim(@a_meddept), m.meddept)
           and exists (
                        select 1
                          from #mdogoldo_o d
                         where m.trans_yy = d.rel_trans_yy
     and m.trans_seq = d.rel_trans_seq )

        insert into #mdogoldo_p
        select m.trans_yy, m.trans_seq, m.trans_type, m.mtr_cd, m.trans_date, m.req_qty, m.out_qty, m.use_qty, m.waste_qty, m.rtn_qty, m.pat_ret_qty, m.unit, m.meddr, m.meddept,m.patno, m.ordcode, m.meddate, m.serial, m.out_id, m.rtn_id, m.rece_id, m.req_reason, m.out_yn, m.out_cust_cd, m.out_flag, m.ret_flag, m.pat_ret_flag, m.rel_trans_yy, m.rel_trans_seq, m.fst_editid, m.editdate, m.editid, m.state, m.fst_date          from
 mdogoldo m
         where m.trans_type = '5'
           and m.state      = 'Y'
           and m.patno      = isnull(rtrim(@a_patno), m.patno)
           and m.meddept    = isnull(rtrim(@a_meddept), m.meddept)
           and trans_date   >= convert(datetime, @a_fromdate)
           and trans_date   <  dateadd(day, 1,convert(datetime, @a_todate))

--------------------------------------------
----------------rpt patret data  ----------------------------
--------------------------------------------
        insert into #mdogoldo_r
        select m.trans_yy, m.trans_seq, m.trans_type, m.mtr_cd, m.trans_date, m.req_qty, m.out_qty, m.use_qty, m.waste_qty, m.rtn_qty, m.pat_ret_qty, m.unit, m.meddr, m.meddept, m.patno, m.ordcode, m.meddate, m.serial, m.out_id, m.rtn_id, m.rece_id, m.req_reason, m.out_yn, m.out_cust_cd, m.out_flag, m.ret_flag, m.pat_ret_flag, m.rel_trans_yy, m.rel_trans_seq, m.fst_editid, m.editdate, m.editid, m.state, m.fst_date
          from mdogoldo m
         where m.trans_type =  '4'
           and m.state      =  'Y'
           and m.patno      =  isnull(rtrim(@a_patno), m.patno)
           and m.meddept    =  isnull(rtrim(@a_meddept), m.meddept)
           and exists (
                        select 1
       from #mdogoldo_p d
                         where m.trans_yy = d.rel_trans_yy
                           and m.trans_seq = d.rel_trans_seq )
           and not exists (
                        select 1
                          from #mdogoldo_r d
                         where m.trans_yy = d.trans_yy
                           and m.trans_seq = d.trans_seq )

        insert into #mdogoldo_o
        select m.trans_yy, m.trans_seq, m.trans_type, m.mtr_cd, m.trans_date, m.req_qty, m.out_qty, m.use_qty, m.waste_qty, m.rtn_qty, m.pat_ret_qty, m.unit, m.meddr, m.meddept, m.patno, m.ordcode, m.meddate, m.serial, m.out_id, m.rtn_id, m.rece_id, m.req_reason, m.out_yn, m.out_cust_cd, m.out_flag, m.ret_flag, m.pat_ret_flag, m.rel_trans_yy, m.rel_tra
ns_seq, m.fst_editid, m.editdate, m.editid, m.state, m.fst_date
          from mdogoldo m
         where m.trans_type =  '3'
           and m.state      =  'Y'
           and m.patno      =  isnull(rtrim(@a_patno), m.patno)
           and m.meddept  =  isnull(rtrim(@a_meddept), m.meddept)
           and exists (
                        select 1
                          from #mdogoldo_r d
                         where m.trans_yy = d.rel_trans_yy
                           and m.trans_seq = d.rel_trans_seq )
           and not exists (
                        select 1
                          from #mdogoldo_o d
                         where m.trans_yy = d.trans_yy
                           and m.trans_seq = d.trans_seq )

        insert into #mdogoldo_s        select m.trans_yy, m.trans_seq, m.trans_type, m.mtr_cd, m.trans_date, m.req_qty, m.out_qty, m.use_qty, m.waste_qty, m.rtn_qty, m.pat_ret_qty, m.unit, m.meddr, m.meddept, m.patno, m.ordcode, m.meddate, m.serial, m.out_id, m.rt
n_id, m.rece_id, m.req_reason, m.out_yn, m.out_cust_cd, m.out_flag, m.ret_flag, m.pat_ret_flag, m.rel_trans_yy, m.rel_trans_seq, m.fst_editid, m.editdate, m.editid, m.state, m.fst_date, ''
          from mdogoldo m
         where m.trans_type in ('1','2')
           and m.state      =  'Y'
           and m.patno      =  isnull(rtrim(@a_patno), m.patno)
           and m.meddept    =  isnull(rtrim(@a_meddept), m.meddept)
           and exists (
                        select 1
    from #mdogoldo_o d
                         where m.trans_yy = d.rel_trans_yy
                           and m.trans_seq = d.rel_trans_seq )
           and not exists (
                        select 1
                          from #mdogoldo_s d
                         where m.trans_yy = d.trans_yy
                           and m.trans_seq = d.trans_seq )

    end

    /* 환자별 수납여부 확인 */
    insert into #mdogold_misu
      select patno, meddate
       From acuncmst
      where patno =  @a_patno
        and meddate >= convert(datetime, @a_fromdate)
        and meddate <  dateadd(day, 1,convert(datetime, @a_todate))
        and isnull(rtrim(rejtyn), 'N') = 'N'
      group by patno, meddate
      having sum(isnull(misuamt,0) + isnull(spcmisuamt,0) + isnull(spcmmisuamt, 0) - isnull(rcpamt, 0) - isnull(cardamt1, 0)) > 0
/*
    select s.patno, s.meddate
      from acuncmst s, (select a.patno, a.meddate, a.mgrseqno,
                                 sum(b.rcpamt) rcpamt
                       from acuncmst a, acuncamt b
                          where a.patno = @a_patno
                            and a.meddate>= convert(datetime, @a_fromdate)
                            and a.meddate < dateadd(day, 1,convert(datetime, @a_todate))
                            and isnull(rtrim(a.rejtyn), 'N') = 'N'
                            and a.mgrseqno *= b.mgrseqno
                          group by a.patno, a.meddate, a.mgrseqno) t
      where s.patno =  @a_patno
        and s.meddate >= convert(datetime, @a_fromdate)
        and s.meddate <  dateadd(day, 1,convert(datetime, @a_todate))
        and s.patno *= t.patno
        and s.meddate *= t.meddate
        and s.mgrseqno *= t.mgrseqno
        and isnull(rtrim(s.rejtyn), 'N') = 'N'
      having sum(isnull(s.misuamt,0) + isnull(s.spcmisuamt,0) + isnull(s.spcmmisuamt, 0) - t.rcpamt) > 0
*/
/*
------------------------------------------------------------------------
--수납이 안된 경우 #mdogoldo_s 테이블에 수납여부 업데이트
-----------------------------------------------------------------------
if exists (select 1
            from #mdogoldo_s
           where trans_date >= '2006/03/18 00:00:00'
             and trans_type <> '2'
             and exists ( select1
                            from mdotrett t
                           where t.patno =#mdogoldo_s.patno
                             and t.meddate = #mdogoldo_s.meddate
                             and t.meddept = #mdogoldo_s.meddept
               and isnull(rtrim(t.rcptype), 'N') = 'N') )
begin
    update #mdogoldo_s
       set rcptype = 'N'
     where trans_date >= '2006/03/18 00:00:00'
       and trans_type <> '2'
       and exists ( select 1
                      from mdotrett t
                     where t.patno =#mdogoldo_s.patno
                       and t.meddate = #mdogoldo_s.meddate
                       and t.meddept = #mdogoldo_s.meddept
                       and isnull(rtrim(t.rcptype), 'N') = 'N')
end

------------------------------------------------------------------------
--수납이 된 경우 #mdogoldo_s 테이블에 수납여부 업데이트
-----------------------------------------------------------------------
if exists (select 1
            from #mdogoldo_s
           where trans_date >= '2006/03/18 00:00:00'
             and trans_type <> '2'
             and exists ( select 1
                            from mdotrett t
                           where t.patno =#mdogoldo_s.patno
      and t.meddate = #mdogoldo_s.meddate
                             and t.meddept = #mdogoldo_s.meddept
                             and isnull(rtrim(t.rcptype), 'N') = 'Y') )
begin
    update #mdogoldo_s
       set rcptype = 'Y'
     where trans_date >= '2006/03/18 00:00:00'
       and trans_type <> '2'
       and exists ( select 1
                      from mdotrett t
                     where t.patno =#mdogoldo_s.patno
                       and t.meddate = #mdogoldo_s.meddate
              and t.meddept = #mdogoldo_s.meddept
                       and isnull(rtrim(t.rcptype), 'N') = 'Y')
end

------------------------------------------------------------------------
------------------- data select -----------------------------------------------------
------------------------------------------------------------------------
if @a_rcptype = 'Y'
begin
delete #mdogoldo_s
where trans_date >= '2006/03/18 00:00:00'
  and trans_type <> '2'
  and exists (select 1
    from acoepayt p
               where p.patno = #mdogoldo_s.patno
                 and p.meddate = #mdogoldo_s.meddate
                 and p.meddept = #mdogoldo_s.meddept
              having sum(isnull(p.misuamt, 0) + isnull(p.spcmisuamt,0) + isnull(p.spcmmisuamt, 0)) > 0
              )
  and not exists ( select 1
                     from #mdogoldo_o s
                    where s.rel_trans_yy = #mdogoldo_s.trans_yy
                      and s.rel_trans_seq = #mdogoldo_s.trans_seq )
end
if @a_rcptype = 'N'
begin
update  #mdogoldo_s set rcptype = 'M'
where trans_date >= '2006/03/18 00:00:00'
  and trans_type <> '2'
  and exists (select 1
                from acoepayt p
               where p.patno = #mdogoldo_s.patno
   and p.meddate = #mdogoldo_s.meddate
                 and p.meddept = #mdogoldo_s.meddept
              having sum(isnull(p.misuamt, 0) + isnull(p.spcmisuamt,0) + isnull(p.spcmmisuamt, 0)) > 0
              )
  and not exists ( select 1
          from #mdogoldo_o s
                    where s.rel_trans_yy = #mdogoldo_s.trans_yy
                      and s.rel_trans_seq = #mdogoldo_s.trans_seq )
end

*/
------------------------------------------------------------------------
--오픈 이전 적용
--미수가 있는 경우는 #mdogoldo_s (rcptype = 'M') 으로 업데이트
------------------------------------------------------------------------

  update #mdogoldo_s
   set rcptype = 'M'
  where trans_date < '2006/03/18 00:00:00'
   and trans_type <> '2'
   and exists ( select 1
                  from #mdogold_misu m
                 where m.patno =  #mdogoldo_s.patno
                   and m.meddate = #mdogoldo_s.meddate  )
   and not exists ( select 1
                     from #mdogoldo_o s
                    where s.rel_trans_yy = #mdogoldo_s.trans_yy
                      and s.rel_trans_seq = #mdogoldo_s.trans_seq )
------------------------------------------------------------------------
--오픈 이전 적용
--미수가 없는 경우는 #mdogoldo_s (rcptype = 'Y') 으로 업데이트
------------------------------------------------------------------------
  update #mdogoldo_s
   set rcptype = 'Y'
  where trans_date < '2006/03/18 00:00:00'
   and trans_type <> '2'
   and not exists ( select1
                  from #mdogold_misu m
                 where m.patno =  #mdogoldo_s.patno
                   and m.meddate = #mdogoldo_s.meddate  )



------------------------------------------------------------------------
--오픈 이후 적용
--수납이 안된 경우 #mdogoldo_s 테이블에 수납여부 업데이트
-----------------------------------------------------------------------
if exists (select 1
            from #mdogoldo_s
           where trans_date >= '2006/03/18 00:00:00'
             and trans_type <> '2'
             and exists ( select 1
                            from mdotrett t
                           where t.patno =#mdogoldo_s.patno
                             and t.meddate = #mdogoldo_s.meddate
                             and t.meddept = #mdogoldo_s.meddept
                             and isnull(rtrim(t.rcptype), 'N') = 'N') )
begin
    update #mdogoldo_s
       set rcptype = 'N'
     where trans_date >= '2006/03/18 00:00:00'
       and trans_type <> '2'
       and exists ( select 1
                      from mdotrett t
                     where t.patno =#mdogoldo_s.patno
                       and t.meddate = #mdogoldo_s.meddate
                       and t.meddept = #mdogoldo_s.meddept
and isnull(rtrim(t.rcptype), 'N') = 'N')
end

------------------------------------------------------------------------
--수납이 된 경우 #mdogoldo_s 테이블에 수납여부 업데이트
-----------------------------------------------------------------------
if exists (select 1
            from #mdogoldo_s
           where trans_date >= '2006/03/18 00:00:00'
             and trans_type <> '2'
             and exists ( select 1
                            from mdotrett t
                           where t.patno =#mdogoldo_s.patno
                             and t.meddate = #mdogoldo_s.meddate
                             and t.meddept = #mdogoldo_s.meddept
                             and isnull(rtrim(t.rcptype), 'N') = 'Y') )
begin
    update #mdogoldo_s
       set rcptype = 'Y'
     where trans_date >= '2006/03/18 00:00:00'
       and trans_type <> '2'
       and exists ( select 1
                      from mdotrett t
                     where t.patno =#mdogoldo_s.patno
   and t.meddate = #mdogoldo_s.meddate
                       and t.meddept = #mdogoldo_s.meddept
                       and isnull(rtrim(t.rcptype), 'N') = 'Y')
end

------------------------------------------------------------------------
------------------- data select -----------------------------------------------------
------------------------------------------------------------------------
if @a_rcptype = 'Y'
begin
/*    delete #mdogoldo_s
    where trans_date >= '2006/03/18 00:00:00'
    and trans_type <> '2'
      and exists (select 1
                    from acoepayt p
                   where p.patno = #mdogoldo_s.patno
                     and p.meddate = #mdogoldo_s.meddate
                     and p.meddept = #mdogoldo_s.meddept
                  having sum(isnull(p.misuamt, 0) + isnull(p.spcmisuamt,0) + isnull(p.spcmmisuamt, 0)) > 0
                  )
      and not exists ( select 1
                         from #mdogoldo_o s
                        where s.rel_trans_yy = #mdogoldo_s.trans_yy
                          and s.rel_trans_seq = #mdogoldo_s.trans_seq )
*/
    delete #mdogoldo_s
    where trans_date >= '2006/03/18 00:00:00'
      and trans_type <> '2'
      and exists (select 1
                    from #mdogold_misu m
                   where m.patno = #mdogoldo_s.patno
                     and m.meddate = #mdogoldo_s.meddate  )
      and not exists ( select 1
                         from #mdogoldo_o s
                        where s.rel_trans_yy = #mdogoldo_s.trans_yy
                          and s.rel_trans_seq = #mdogoldo_s.trans_seq )
end
if @a_rcptype = 'N'
begin
    update  #mdogoldo_s set rcptype = 'M'
    where trans_date >= '2006/03/18 00:00:00'
      and trans_type <> '2'
   and exists (select 1
                    from #mdogold_misu m
                   where m.patno = #mdogoldo_s.patno
                     and m.meddate = #mdogoldo_s.meddate )
      and not exists ( select 1
                         from #mdogoldo_o s
                        where s.rel_trans_yy = #mdogoldo_s.trans_yy
                          and s.rel_trans_seq = #mdogoldo_s.trans_seq )
end
    select v.meddept,
           w.deptname,
           v.meddr,
           x.hname,
           v.patno,
           y.patname,
           v.meddate,
           v.ordcode,
           v.mtr_cd,
           z.mtr_nm,
           v.out_flag,
           v.ret_flag,
           v.pat_ret_flag,
           v.req_qty,
           v.out_qty,
           v.rtn_qty,
           v.use_qty,
           v.waste_qty,
           v.pat_ret_qty,
           v.out_id,
           v.rtn_id,
           v.rece_id,
           zz.hname,
           v.req_reason,
           v.out_yn,
           v.out_cust_cd,
    v.s_trans_type,
           v.s_trans_date,
           v.o_trans_type,
           v.o_trans_date,
           v.r_trans_type,
           v.r_trans_date,
           v.p_trans_type,
           v.p_trans_date,
           v.s_trans_yy  ,
 v.s_trans_seq,
           v.o_trans_yy  ,
           v.o_trans_seq,
           v.r_trans_yy  ,
           v.r_trans_seq,
           v.p_trans_yy  ,
           v.p_trans_seq,
           v.rcptype
      from ( select s.patno, s.meddept, s.meddr, s.ordcode, s.meddate, s.mtr_cd,
                    s.out_flag, s.ret_flag, s.pat_ret_flag,
                    s.req_qty,  s.out_qty,
                    s.rtn_qty,  s.use_qty, s.waste_qty, s.pat_ret_qty,
                    s.out_id, s.rtn_id, s.rece_id,
                    s.req_reason, s.out_yn, s.out_cust_cd,
                    s.s_trans_type, s.s_trans_date,
                    s.o_trans_type, s.o_trans_date,
                    s.r_trans_type, s.r_trans_date,
                    s.p_trans_type, s.p_trans_date,
                    s.s_trans_yy  , s.s_trans_seq,
                    s.o_trans_yy  , s.o_trans_seq,
                    s.r_trans_yy  , s.r_trans_seq,
                    s.p_trans_yy  , s.p_trans_seq,
                    (case when s.s_trans_type = '2' then 'Y'
                          else case when s.out_flag = 'Y' then 'Y'
                               else isnull(s.rcptype, 'N')
                          end
                    end) rcptype
               from ( select a.patno, a.meddept, a.meddr, a.ordcode, a.meddate, a.mtr_cd,
                             isnull(b.out_flag,'N') out_flag ,
                             isnull(c.ret_flag, 'N') ret_flag,
                             isnull(d.pat_ret_flag, 'N') pat_ret_flag,
                             a.req_qty,  b.out_qty,
                             c.rtn_qty,  c.use_qty,  c.waste_qty,d.pat_ret_qty,
                             a.out_id, a.rtn_id, a.rece_id,
                             a.req_reason, a.out_yn, a.out_cust_cd, a.rcptype,
                             a.trans_type s_trans_type, a.trans_date s_trans_date,
                             b.trans_type o_trans_type, b.trans_date o_trans_date,
                             c.trans_type r_trans_type,c.trans_date r_trans_date,
                             d.trans_type p_trans_type, d.trans_date p_trans_date,
                             a.trans_yy   s_trans_yy  , a.trans_seq  s_trans_seq,
                             b.trans_yy   o_trans_yy  , b.trans_seq  o_trans_seq,
                             c.trans_yy   r_trans_yy  , c.trans_seq  r_trans_seq,
                             d.trans_yy   p_trans_yy  , d.trans_seq  p_trans_seq
                        from #mdogoldo_s a, #mdogoldo_o b, #mdogoldo_r c, #mdogoldo_p d
                       where a.trans_yy  *= b.rel_trans_yy
                         and a.trans_seq *= b.rel_trans_seq
                         and b.trans_yy  *= c.rel_trans_yy
                         and b.trans_seq *= c.rel_trans_seq
                         and c.trans_yy  *= d.rel_trans_yy
                         and c.trans_seq *= d.rel_trans_seq
                    ) s
              where (case  @a_outyn when 'OUTY' then isnull(s.out_flag, 'N')
              when 'OUTN' then isnull(s.out_flag, 'N')
                                    else s.out_flag
                     end) = (case  @a_outyn  when 'OUTY' then 'Y'
                                             when 'OUTN' then 'N'
                                 else s.out_flag end)
                and ((case @a_rtnyn when 'RTNY' then isnull(s.ret_flag, 'N')
                                   when 'RTNN' then isnull(s.ret_flag, 'N')
                                   else s.ret_flag
                     end) = (case @a_rtnyn  when 'RTNY' then 'Y'
                                            when 'RTNN' then 'N'
                                            else s.ret_flag end)
                    /* or(case @a_rtnyn when 'RTNY' then isnull(s.pat_ret_flag, 'N')
                                   when 'RTNN' then isnull(s.pat_ret_flag, 'N')
                                   else s.pat_ret_flag
                     end) = (case @a_rtnyn  when 'RTNY' then 'Y'
                            when 'RTNN' then 'N'
                                            else s.pat_ret_flag end)*/
                                            )
           ) v, codeptmt w, cousermt x, appatbat y, mdogoldm z, cousermt zz
     where v.meddept =  w.meddept
       and v.meddr   =  x.userid
       and v.patno   =  y.patno
       and v.mtr_cd  =  z.mtr_cd
       and v.rece_id *= zz.userid
--       and v.rcptype = 'Y'
       and v.rcptype = case when @a_rcptype = 'Y' then  'Y'
                     else v.rcptype
                       end
     order by v.s_trans_date, v.meddept, v.patno
end

