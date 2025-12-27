/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : tr_dqordrmt_i                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jun 17 2006  6:10PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : tr_dqordrmt_i                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'TR'
               and name = 'tr_dqordrmt_i')
begin
    DROP procedure tr_dqordrmt_i
end
go/*  insert trigger "tr_dqordrmt_i" for table "dqordrmt"  */
create trigger tr_dqordrmt_i on dqordrmt for insert as
begin
    declare
        @maxcard  int,
        @numrows  int,
        @numnull  int,
        @errno    int,
        @errmsg   varc        VarChar(10),
        @sugacode        VarChar(10),
        @suganame        VarChar(150),
        @ordname        VarChar(150),
        @spc_cd_1        VarChar(4),
        @spc_cd_2        VarChar(4),
        @spc_cha_yn    VarChar(1),
 ed_ord_yn    VarChar(1)
 
 
    select  @numrows = @@rowcount
    if @numrows = 0
        return
 
    declare sel_cur cursor for
        select ordcd, sugacode, suganame, ordname, spc_cd_1, spc_cd_2, spc_cha_yn, ordyn, fee_grp, slip_cd, ped_pen sel_cur
 
     fetch sel_cur into @ordcd, @sugacode, @suganame, @ordname, @spc_cd_1, @spc_cd_2, @spc_cha_yn, @ordyn, @fee_grp, @slip_cd, @ped_ord_yn
 
    while @@sqlstatus <> 2
    begin
        print @ordcd
 
        select @numrowse ordcd = @ordcd
 
        if @numrows = 0
        begin
            insert into dtordrmt(ordcd, sugacode, suganame, ordname, spc_cd_1, spc_cd_2, spc_cha_yn, ordyn, fee_grp, slip_cd, ped_ord_yn)
            values(@ordcd, @sugacode, @suganame,c_cha_yn, @ordyn, @fee_grp, @slip_cd, @ped_ord_yn)
        end
        else if @numrows = 1
        begin
            update    dtordrmt
                set        sugacode = @sugacode
                        , suganame = @suganame
 cd_2
                        , spc_cha_yn = @spc_cha_yn
                        , ordyn = @ordyn
                        , fee_grp = @fee_grp
                        , slip_cd = @slip_cd
                        , ped_ord_yn = @ped_ord_yn
 d_1, @spc_cd_2, @spc_cha_yn, @ordyn, @fee_grp, @slip_cd, @ped_ord_yn
    end
 
    return
 
/*  errors handling  */
error:
    raiserror @errno @errmsg
    rollback  transaction
end

