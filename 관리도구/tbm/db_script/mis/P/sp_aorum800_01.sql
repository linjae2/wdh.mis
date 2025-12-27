/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_aorum800_01                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Oct  9 2006  5:39PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_aorum800_01                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_aorum800_01')
begin
    DROP procedure sp_aorum800_01
end
go

create procedure sp_aorum800_01(
  @fromdate varchar(10),
  @todate varchar(10),
  @rptkind varchar(1) = '1'
)
as
begin

--    select *  from mis..GCOCSSLP WHERE RCPDATE between str_replace(@fromdate, '/', null) and str_replace(@todate, '/', null) ORDER BY SEQNO

    declare @idx int,
            @isExists bit,
            @rcpdate varchar(8)

    set @idx = 0
    set @isExists = 1

    while @idx < 242
    begin
        set @idx = @idx + 1

        if @isExists = 1
        begin
            if not exists (select 1 from mis..GCOCSSLP where RCPDATE = str_replace(@todate,'/',null) and SEQNO = @idx)
            begin
                --print "idx value is %1! ", @idx
                set @isExists = 0

                delete
                from mis..GCOCSSLP
                 where RCPDATE between str_replace(@fromdate, '/', null) and str_replace(@todate, '/', null)
                   and WORKYN = 'N'

                exec ocs..sp_aorum700_01 @fromdate, @todate, 'Y'
            exec ocs..sp_apium161_01 @fromdate, @todate, 'Y'

                set @rcpdate = str_replace(@todate, '/', null)

                exec mis..sp_aorum800_02 'O', @rcpdate, 233, 0
                exec mis..sp_aorum800_02 'O', @rcpdate, 234,0
                exec mis..sp_aorum800_02 'O', @rcpdate, 235, 0
                exec mis..sp_aorum800_02 'O', @rcpdate, 236, 0

                exec mis..sp_aorum800_02 'I', @rcpdate, 238, 0
                exec mis..sp_aorum800_02 'O', @rcpdate, 239, 0
                exec mis..sp_aorum800_02 'I', @rcpdate, 240, 0
                exec mis..sp_aorum800_02 'O', @rcpdate, 241, 0

                break
            end
        end

    end

/*
    if @isExists = 0
    begin
        --print'false'
        select * from mis..GCOCSSLP where RCPDATE = str_replace(@todate,'/',null) and SEQNO >= @idx - 1 order by SEQNO
    end
*/

    if  @rptkind = '1'
    begin
        SELECT
              a.SEQNO as [일련번호],
              a.RCPDATE as [날짜],
              c.ACCT_CD as [계정과목],
              t.ACCT_NM as [계정과목명],
              c.REMARK as [적요],
              sum(case when (c.CDYN = 'D' and sign(a.MONEY) > 0) or (c.CDYN = 'C' and sign(a.MONEY) < 0) then a.MONEY else 0 end) as [차변금액], --D_MONY
              sum(case when (c.CDYN = 'D' and sign(a.MONEY) < 0) or (c.CDYN = 'C' and sign(a.MONEY) > 0) then a.MONEY else 0 end) as [대변금액]  --C_MONY
          from mis..GCOCSSLP a, mis..GCOCSTXT c, mis..GCCACCTT t
       where a.SEQNO = c.SEQNO
            and a.OUTIN = c.OUTIN
            and c.ACCT_CD = t.ACCT_CD
            and RCPDATE between str_replace(@fromdate, '/', null) and str_replace(@todate, '/', null)
          group by a.SEQNO, a.RCPDATE, c.ACCT_CD, t.ACCT_NM, c.REMARK
          order by 1

    end else
    begin

        SELECT
              a.RCPDATE as [날짜],
              c.GRPCD as [대분류],
              c.GRPNM as [대분류명],
              c.MIDCD as [중분류],
              c.MIDNM as [중분류명],
              c.ITMCD as [소분류],
              c.ITMNM as [소분류명],
              sum(case when (a.OUTIN = 'O') and ((c.CDYN = 'D' and sign(a.MONEY) > 0) or (c.CDYN = 'C' and sign(a.MONEY) < 0)) then a.MONEY else 0 end) as [외래 차변], -- O_D_MONY,
              sum(case when (a.OUTIN = 'I') and ((c.CDYN = 'D' and sign(a.MONEY) > 0) or (c.CDYN = 'C' and sign(a.MONEY) < 0)) then a.MONEY else 0 end) as [입원 차변], -- I_D_MONY,
              sum(case when (a.OUTIN = 'I') and ((c.CDYN = 'D' and sign(a.MONEY) < 0) or (c.CDYN = 'C' and sign(a.MONEY) > 0)) then a.MONEY else 0 end) as [입원 대변], -- I_C_MONY,              sum(case when (a.OUTIN = 'O') and ((c.CDYN = 'D' and sign(a.MONEY) < 0) or (c.CDYN = 'C' and sign(a.MONEY) > 0
)) then a.MONEY else 0 end) as [외래 대변] -- O_C_MONY
          from mis..GCOCSSLP a, mis..GCOCSTXT c
          where a.SEQNO = c.SEQNO
            and a.OUTIN = c.OUTIN
            and RCPDATE between str_replace(@fromdate, '/', null) and str_replace(@todate, '/', null)
          group by a.RCPDATE, c.GRPCD, c.GRPNM, c.MIDCD, c.MIDNM, c.ITMCD, c.ITMNM

    end

end

