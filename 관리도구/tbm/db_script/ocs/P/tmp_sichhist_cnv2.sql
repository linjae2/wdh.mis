/*****************************************************************************/
/*  PROCEDURE ¸í :                                                           */
/*  DB ¸í        :                                                           */
/*  Procedure ID : tmp_sichhist_cnv2                                            */
/*  ³»    ¿ë     :                                                           */
/*  °³¹ßÀÏÀÚ     :                                                           */
/*  »ý¼ºÀÏÀÚ     : Mar 19 2006  6:20PM                                           */
/*  °³ ¹ß ÀÚ     :                                                           */
/*  ¿¹    Á¦     : tmp_sichhist_cnv2                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'tmp_sichhist_cnv2')
begin
    DROP procedure tmp_sichhist_cnv2
end
go
CREATE PROCEDURE    tmp_sichhist_cnv2

AS

BEGIN

declare     @meddate            datetime,
            @patno              varchar(8),
            @meddept            varchar(3),
            @reqid              varchar(7),
            @rtnwdate           datetime,
            @outdate            datetime,
            @rtndate            datetime,
            @rtnid              varchar(7),
            @reqdate            datetime,
            @wardno             varchar(3),
@fstmedty           varchar(1),
            @telno              varchar(15),
            @rejttype           varchar(1),
            @opflag             varchar(1),
            @rejtdate           datetime,
            @ip_addr            varchar(15),
            @prnt_sht           varchar(1),
            @to_day             varchar(1),
            @idong              varchar(1),
            @prnt_c             varchar(1),
            @new_meddate     datetime,
            @a               varchar(100),
            @cnt             numeric(6),
            @chjrno          varchar(10),
            @chdpcd          varchar(3),
--            @chotdt          datetime,
            @chotcd          varchar(15),
            @chopcd          varchar(7),
            @new_userid      varchar(7),
            @dodpcd          varchar(3)

BEGIN TRANSACTION

select      @cnt = 0

declare sel_cur cursor for

  select    convert(datetime,convert(char(8),chotdt,112) + " " + substring(convert(char(40),chsydt,109),12,15)),  --  Á¢¼öÀÏ½Ã/Áø·áÀÏ½Ã  meddate pk
            chjrno,         --  È¯ÀÚ¹øÈ£                patno
            chdpcd,         --  Áø·á°ú                  meddept
            chopcd,
            chotcd
  from      acc.dbo.chtdclm
  where     chotdt >= '1997-01-01'
  and       chotdt <= '1997-12-31 23:59:59'

-- exec tmp_sichhist_cnv2

open sel_cur

fetch sel_cur into
            @meddate, @chjrno, @chdpcd, @chopcd, @chotcd

WHILE @@sqlstatus = 0
    begin

         select  @cnt        = @cnt + 1
            select  @new_userid = null

            select  @new_userid = max(userid)
            from    cousermt
            where   hname       = isnull(@chotcd,'*')
            and     workdept    = isnull(@dodpcd,'*')

           if  isnull(@new_userid,'*') = '*'
               begin
                    select  @new_userid = max(userid)
                    from    cousermt
                    where   hname       = isnull(@chotcd,'*')
  end

--          select  @a = str(@cnt) -- + '  ' + '  <' + @chotcd + '> <' + @new_userid + '>'
--          print   @a

            if isnull(@new_userid,'*') <> '*'
                begin
                    update  sichhist
set     reqid   = @new_userid
                    where   meddate = @meddate
                    and     patno   = @chjrno
                    and     meddept = @chdpcd
                    and     telno   = 'x'
                end


        fetch  sel_cur into
                @meddate, @chjrno, @chdpcd, @chopcd, @chotcd

    end

close sel_cur
deallocate cursor sel_cur
commit transaction

print 'Conversion end!!!'
print 'Conversion end!!!'
print 'Conversion end!!!'
print 'Conversion end!!!'
print 'Conversion end!!!'
print 'Conversion end!!!'


END


/*

            select  @new_userid = max(dodtcd)
            from    bas.dbo.doctcdm
            where   isnull(dodtnm,'*') = @chotcd
            and     isnull(dodpcd,'*') = @dodpcd

           if  isnull(@new_userid,'*') = '*' -- < '00'
               begin
                    select  @new_userid = max(dodtcd)
                    from    bas.dbo.doctcdm
                    where   isnull(dodtnm,'*') = @chotcd
         end

            select  @a = str(@cnt) + '  ' + '  <' + @chotcd + '> <' + @new_userid + '>'

            print   @a

            if isnull(@new_userid,'*') <> '*'
                begin
                    update  sichhist
      set     reqid   = @new_userid
                    where   meddate = @meddate
                    and     patno   = @chjrno
                    and     meddept = @chdpcd
                    and     telno   = 'x'
                end




  2293    <ÀÏ¹Ý> <Z0055>
      2294    <±èÅÂÀÏ> <P0054>
      2295    <±èÅÂÀÏ> <P0054>
      2296    <ÀÌ¿øºÀ> <>
      2297    <È²°æÈñ> <>
      2298    <È²°æÈñ> <>
      2299    <È²°æÈñ> <>
      2300    <È²°æÈñ> <>
      2301    <±èÀº°æ> <>
   2302    <±èÀº°æ> <>
      2303    <±èÀº°æ> <>
      2304    <±èÀº°æ> <>
      2305    <±èÀº°æ> <>
      2306    <±èÀº°æ> <>
      2307    <±èÀº°æ> <>
      2308    <±èÀº°æ> <>
      2309    <±èÀº°æ> <>
      2310    <È²°æÈñ> <>
      2311    <È²°æÈñ> <>
      2312    <È²°æÈñ> <>
      2313    <È²°æÈñ> <>
      2314    <È²°æÈñ> <>
      2315    <È²°æÈñ> <>
      2316    <È²°æÈñ> <>
      2317    <È²°æÈñ> <>
      2318    <È²°æÈñ> <>
      2319    <È²°æÈñ> <>
      2320    <È²°æÈñ> <>
      2321    < > <>


            select  @cnt        = @cnt + 1
            select  @new_userid = 'xxx'
            print   @new_userid
            select  @new_userid = max(userid)
            from    cousermt
            where   hname       =@chotcd
            and     isnull(workdept,'*') = @chdpcd

            print   @new_userid
            print   @chotcd

            if  @new_userid = 'xxx'
                begin
                    select  @new_userid = max(userid)
       from    cousermt
                    where   hname       = @chotcd
                end

            select  @a = str(@cnt) + '  ' + '  <' + @chotcd + '> <' + @new_userid + '>'

            print   @a

            if @new_userid <> 'xxx'
              begin
                    update  sichhist
                    set     reqid   = @new_userid
                    where   meddate = @meddate
                    and     patno   = @chjrno
                    and     meddept = @chdpcd
                 and     telno   = 'x'
                end


select * from cousermt
where hname = 'ÀÌÃá¿ø'

        sp_help sichhist

            select  *
            from    bas.dbo.doctcdm
            where   dodtnm      = '±èÀº°æ'


select  *
                    from    cousermt
                    where   hname       = '¹Ú¼º¼ö'
*/




