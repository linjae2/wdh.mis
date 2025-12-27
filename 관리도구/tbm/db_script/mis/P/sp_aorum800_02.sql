/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_aorum800_02                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Oct 10 2006  8:56AM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_aorum800_02                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_aorum800_02')
begin
    DROP procedure sp_aorum800_02
end
go

create procedure sp_aorum800_02(
  @outin varchar(1),
  @rcpdate varchar(8),
  @seqno int,
  @money numeric(16,2) = 0
)
as
begin

    declare @tmpMoney numeric(16,2)

    if exists (select 1
                 from mis..GCOCSSLP
     where OUTIN = @outin
                  and RCPDATE = @rcpdate
                  and SEQNO = @seqno)
    begin
        update mis..GCOCSSLP
           set MONEY   = isnull(@money,0)
         where OUTIN   = @outin
           and RCPDATE = @rcpdate
           and SEQNO   = @seqno
    end else
    begin
        insert into mis..GCOCSSLP (OUTIN, RCPDATE, SEQNO, MONEY)
        select @outin, @rcpdate, @seqno, isnull(@money,0)
    end


    if (@seqno between 233 and 236)
    begin
  select @tmpMoney = sum(MONEY)
          from mis..GCOCSSLP
         where RCPDATE = @rcpdate
           and SEQNO between 1 and 232

        select @tmpMoney = isnull(@tmpMoney,0) - sum(MONEY)
          from mis..GCOCSSLP
         where RCPDATE = @rcpdate
           and SEQNO in (233,236)

        select @tmpMoney = isnull(@tmpMoney,0) + sum(MONEY)
          from mis..GCOCSSLP
         where RCPDATE = @rcpdate
           and SEQNO in (234,235)


        if exists (select 1
        from mis..GCOCSSLP
                    where OUTIN = 'O'
                      and RCPDATE = @rcpdate
                      and SEQNO = 237)
        begin
            update mis..GCOCSSLP
               set MONEY   = isnull(@tmpMoney,0)
          where OUTIN   = 'O'
               and RCPDATE = @rcpdate
               and SEQNO   = 237
        end else
        begin
            insert into mis..GCOCSSLP (OUTIN, RCPDATE, SEQNO, MONEY, BNK_CD, ACCNO, MGTNO, FUNDS_KND_CD)
select 'O', @rcpdate, 237, isnull(@tmpMoney,0), 'A', '367-01-214550', '1', '1'
        end

    end

    if (@seqno between 238 and 241)
    begin
        select @tmpMoney = sum(MONEY)
          from mis..GCOCSSLP
         where RCPDATE = @rcpdate
           and SEQNO in (238,239)

        select @tmpMoney = isnull(@tmpMoney,0) - sum(MONEY)
          from mis..GCOCSSLP
         where RCPDATE = @rcpdate
           and SEQNO in (240,241)


        if exists (select 1
from mis..GCOCSSLP
                    where OUTIN = 'O'
                      and RCPDATE = @rcpdate
                      and SEQNO = 242)
        begin
            update mis..GCOCSSLP
               set MONEY   = isnull(@tmpMoney,0)
  where OUTIN   = 'O'
               and RCPDATE = @rcpdate
               and SEQNO   = 242
        end else
        begin
            insert into mis..GCOCSSLP (OUTIN, RCPDATE, SEQNO, MONEY, BNK_CD, ACCNO, MGTNO, FUNDS_KND_CD)
            select 'O', @rcpdate, 242, isnull(@tmpMoney,0), 'A', '367-01-214586', '4', '1'
        end

    end



/*
REGDTE     SLP_CD SEQNO ROWNO FIS_DTE  HOSPI VALID OCC_DTE    REG_USR UPDT_DTE   UPDTPS DEPT_CD COST_UNT FUNDS_KND_CD ACCT_CD   D_MONY             C_MONY             FUNDS_CD  BUD_AGRE_NO  DET_REQ_NO                RPLC_SLPNO       SLP_ACT_CD TITLE                                                                                                VENDOR               BNK_CD ACCNO                  MGTNO
       BIL_CD BIL_NO               CUR_CD EXC_RAT     SDTE       EDTE       COMMENTS                      SVG_TRS_CD MGTITEM1               MGTITEM2               MGTITEM3               EXCG_DTE CHECK_NO BUD_SEQNO RPLC_NO          SV_CK SV_DTE---------- ------ ----- ----- -------- ----- ----- ---------- ------- ---------- ------ ------
- -------- ------------ --------- ------------------ ------------------ --------- ------------ ------------------------- ---------------- ---------- ---------------------------------------------------------------------------------------------------- -----
--------------- ------ ---------------------- --------------- ------ -------------------- ------ ----------- ---------- ---------- ----------------------------------------------------------------------------------------------------------------------------
---------------------------------------------------------------------------- ---------- ---------------------- ---------------------- ---------------------- -------- -------- --------- ---------------- ----- --------20060904   1      003   52    20060830 1     NULL  20060904   D0023   NULL       NULL   22BB    22BB     1            11113     103021924.00       0.00               11113     NULL         NULL                      NULL             7          입원/외래 신용카드 미수금 회입
                                                    22BB                 A      367-01-214586          4               2      002                  NULL   0.0000      NULL       NULL       NULL                                                                                                                                      0          22BB                   A                      367-01-214586          NULL     NULL     NULL      NULL
    NULL  NULL

1 Row(s) affected


*/

end

