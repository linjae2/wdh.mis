/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : u_slxblwkt                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : May 13 2006  4:20PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : u_slxblwkt                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'TR'
               and name = 'u_slxblwkt')
begin
    DROP procedure u_slxblwkt
end
goCREATE TRIGGER dbo.u_slxblwkt ON dbo.slxblwkt
 For UPDATE AS

   IF UPDATE (rslt1)

      BEGIN

        DECLARE @str_sugacode    VARCHAR(20)

        declare @str_spcid       varchar(20)

        declare @str_jinstat     varchar(4)

        declare @str_patno       varchar(10)
        declare @str_examcode    varchar(20)

        select @str_sugacode  = sugacode,@str_spcid=spcid,@str_jinstat=jinstat,@str_patno=patno,@str_examcode=examcode from deleted

        if ((@str_sugacode="L201200") or (@str_sugacode="L201300G") or

           (@str_sugacode="L201700G") or (@str_sugacode="L201800G") ) and (@str_jinstat="C") and (@str_examcode="L201204")

        begin

           update slxblwkt set jinstat="D" where patno=@str_patno and spcid=@str_spcid and examcode="L201201"
           update slxblwkt set jinstat="D" where patno=@str_patno and spcid=@str_spcid and examcode="L201202"
           update slxblwkt set jinstat="D" where patno=@str_patno and spcid=@str_spcid and examcode="L201203"
           update slxblwkt set jinstat="D" where patno=@str_patno and spcid=@str_spcid and examcode="L201209"
           update slxblwkt set jinstat="D" where patno=@str_patno and spcid=@str_spcid and examcode="L201210"
           update slxblwkt set jinstat="D" where patno=@str_patno and spcid=@str_spcid and examcode="L201211"
           update slxpastt set jinstat="D" where patno=@str_patno and spcid=@str_spcid and examcode="L201201"
           update slxpastt set jinstat="D" where patno=@str_patno and spcid=@str_spcid andexamcode="L201202"
           update slxpastt set jinstat="D" where patno=@str_patno and spcid=@str_spcid and examcode="L201203"
           update slxpastt set jinstat="D" where patno=@str_patno and spcid=@str_spcid and examcode="L201209"
           update slxpastt set jinstat="D" where patno=@str_patno and spcid=@str_spcid and examcode="L201210"
           update slxpastt set jinstat="D" where patno=@str_patno and spcid=@str_spcid and examcode="L201211"
 
 
 

    end
 
       end


