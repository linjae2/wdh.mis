/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : vw_aiinomft_old_qry01                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : May 10 2006  2:38PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : vw_aiinomft_old_qry01                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'vw_aiinomft_old_qry01')
begin
    DROP procedure vw_aiinomft_old_qry01
end
gocreate view vw_aiinomft_old_qry01( patno, reqno, reqseq, icdtcode, icdtkrnm, teeuplt, teeuprt, teedwlt,
  teedwrt, seqno, meddr, orddate)
as
select a.w1jrno patno,
       substring(convert(char(8), dateadd(mm, -1, a.w1chdt), 112), 1, 6) + '1800' reqno,
       a.w1jrno reqseq,
       a.w1bycd icdtcode,
       a.w1bynm icdtkrnm,
       str_replace(substring(isnull(rtrim(a.w1dntu),'0000000000000000'), 9, 8), '.', '0') teeuplt,
       str_replace(substring(isnull(rtrim(a.w1dntu),'0000000000000000'),1, 8), '.', '0') teeuprt,
       str_replace(substring(isnull(rtrim(a.w1dntl),'0000000000000000'), 9, 8), '.', '0') teedwlt,
       str_replace(substring(isnull(rtrim(a.w1dntl),'0000000000000000'), 1, 8), '.', '0') teedwrt,
       a.w1seno seqno,
   '' meddr,
       null orddate
  from dem..w1byunw a
union all
select a.i1jrno patno,
       substring(convert(char(8), dateadd(mm, -1, a.i1chdt), 112), 1, 6) + '2600' reqno,
       a.i1jrno reqseq,
       a.i1bycd icdtcode,
       a.i1bynm icdtkrnm,
       case when substring(substring(stuff('0000000000000000',
             1,
             char_length(str_replace(str_replace(isnull(a.i1dntu,'0000000000000000'), ' ', '0'), 'O', '1')),
             str_replace(str_replace(isnull(a.i1dntu,'0000000000000000'), ' ', '0'), 'O', '1')), 9, 8), 1, 1) = '1' then '1'
            else '0' end +
       case when substring(substring(stuff('0000000000000000',
             1,
             char_length(str_replace(str_replace(isnull(a.i1dntu,'0000000000000000'), ' ', '0'), 'O', '1')),
             str_replace(str_replace(isnull(a.i1dntu,'0000000000000000'), ' ', '0'), 'O', '1')), 9, 8), 2, 1) = '1' then '2'
            else '0' end +
       case when substring(substring(stuff('0000000000000000',
         1,
             char_length(str_replace(str_replace(isnull(a.i1dntu,'0000000000000000'), ' ', '0'), 'O', '1')),
             str_replace(str_replace(isnull(a.i1dntu,'0000000000000000'), ' ', '0'), 'O', '1')), 9, 8), 3, 1) = '1' then '3'
      else '0' end +
       case when substring(substring(stuff('0000000000000000',
             1,
             char_length(str_replace(str_replace(isnull(a.i1dntu,'0000000000000000'), ' ', '0'), 'O', '1')),
             str_replace(str_replace(isnull(a.i1dntu,'0000000000000000'), ' ', '0'), 'O', '1')), 9, 8), 4, 1) = '1' then '4'
            else '0' end +
       case when substring(substring(stuff('0000000000000000',
             1,
             char_length(str_replace(str_replace(isnull(a.i1dntu,'0000000000000000'), ' ', '0'), 'O', '1')),
             str_replace(str_replace(isnull(a.i1dntu,'0000000000000000'), ' ', '0'), 'O', '1')), 9, 8), 5, 1) = '1' then '5'
            else '0' end +
       case when substring(substring(stuff('0000000000000000',
             1,
             char_length(str_replace(str_replace(isnull(a.i1dntu,'0000000000000000'), ' ', '0'), 'O', '1')),
             str_replace(str_replace(isnull(a.i1dntu,'0000000000000000'), ' ', '0'), 'O', '1')), 9, 8), 6, 1) = '1' then '6'
            else '0' end +
       case when substring(substring(stuff('0000000000000000',
             1,
             char_length(str_replace(str_replace(isnull(a.i1dntu,'0000000000000000'), ' ', '0'), 'O', '1')),
             str_replace(str_replace(isnull(a.i1dntu,'0000000000000000'), ' ', '0'), 'O', '1')), 9, 8), 7, 1) = '1' then '7'
            else '0' end +
       case when substring(substring(stuff('0000000000000000',
             1,
             char_length(str_replace(str_replace(isnull(a.i1dntu,'0000000000000000'), ' ', '0'), 'O', '1')),
             str_replace(str_replace(isnull(a.i1dntu,'0000000000000000'), ' ', '0'), 'O', '1')), 9, 8), 8, 1) = '1' then '8'
            else '0' end teeuplt,
       case when substring(substring(stuff('0000000000000000',
             1,
             char_length(str_replace(str_replace(isnull(a.i1dntu,'0000000000000000'), ' ', '0'), 'O', '1')),
             str_replace(str_replace(isnull(a.i1dntu,'0000000000000000'), ' ', '0'), 'O', '1')), 1, 8), 2, 1) = '1' then '8'
            else '0' end +
       case when substring(substring(stuff('0000000000000000',
             1,
             char_length(str_replace(str_replace(isnull(a.i1dntu,'0000000000000000'), ' ', '0'), 'O', '1')),
        str_replace(str_replace(isnull(a.i1dntu,'0000000000000000'), ' ', '0'), 'O', '1')), 1, 8), 3, 1) = '1' then '7'
            else '0' end +
       case when substring(substring(stuff('0000000000000000',
             1,
             char_length(str_replace(str_replace(isnull(a.i1dntu,'0000000000000000'), ' ', '0'), 'O', '1')),
             str_replace(str_replace(isnull(a.i1dntu,'0000000000000000'), ' ', '0'), 'O', '1')), 1, 8), 4, 1) = '1' then '6'
            else '0' end +
       case when substring(substring(stuff('0000000000000000',
             1,
             char_length(str_replace(str_replace(isnull(a.i1dntu,'0000000000000000'), ' ', '0'), 'O', '1')),
             str_replace(str_replace(isnull(a.i1dntu,'0000000000000000'), ' ', '0'), 'O', '1')), 1, 8), 5, 1) = '1' then '5'
            else '0' end +
       case when substring(substring(stuff('0000000000000000',
             1,
             char_length(str_replace(str_replace(isnull(a.i1dntu,'0000000000000000'), ' ', '0'), 'O', '1')),
             str_replace(str_replace(isnull(a.i1dntu,'0000000000000000'), ' ', '0'), 'O', '1')), 1, 8), 6, 1) = '1' then '4'
            else '0' end +
       case when substring(substring(stuff('0000000000000000',
             1,
   char_length(str_replace(str_replace(isnull(a.i1dntu,'0000000000000000'), ' ', '0'), 'O', '1')),
             str_replace(str_replace(isnull(a.i1dntu,'0000000000000000'), ' ', '0'), 'O', '1')), 1, 8), 7, 1) = '1' then '3'
            else '0' end +
      case when substring(substring(stuff('0000000000000000',
             1,
             char_length(str_replace(str_replace(isnull(a.i1dntu,'0000000000000000'), ' ', '0'), 'O', '1')),
             str_replace(str_replace(isnull(a.i1dntu,'0000000000000000'), ' ', '0'), 'O', '1')), 1, 8), 1, 1) = '1' then '2'
            else '0' end +
       case when substring(substring(stuff('0000000000000000',
             1,
             char_length(str_replace(str_replace(isnull(a.i1dntu,'0000000000000000'), ' ', '0'), 'O', '1')),
             str_replace(str_replace(isnull(a.i1dntu,'0000000000000000'), ' ', '0'), 'O', '1')), 1, 8), 8, 1) = '1' then '1'
            else '0' end teeuprt,
       case when substring(substring(stuff('0000000000000000',
        1,
             char_length(str_replace(str_replace(isnull(a.i1dntl,'0000000000000000'), ' ', '0'), 'O', '1')),
             str_replace(str_replace(isnull(a.i1dntl,'0000000000000000'), ' ', '0'), 'O', '1')), 9, 8), 1, 1) = '1' then '1'
     else '0' end +
       case when substring(substring(stuff('0000000000000000',
             1,
             char_length(str_replace(str_replace(isnull(a.i1dntl,'0000000000000000'), ' ', '0'), 'O', '1')),
             str_replace(str_replace(isnull(a.i1dntl,'0000000000000000'), ' ', '0'), 'O', '1')), 9, 8), 2, 1) = '1' then '2'
            else '0' end +
       case when substring(substring(stuff('0000000000000000',
             1,
             char_length(str_replace(str_replace(isnull(a.i1dntl,'0000000000000000'), ' ', '0'), 'O', '1')),
             str_replace(str_replace(isnull(a.i1dntl,'0000000000000000'), ' ', '0'), 'O', '1')), 9, 8), 3, 1) = '1' then '3'
            else '0' end +
       case when substring(substring(stuff('0000000000000000',
             1,
             char_length(str_replace(str_replace(isnull(a.i1dntl,'0000000000000000'), ' ', '0'), 'O', '1')),
             str_replace(str_replace(isnull(a.i1dntl,'0000000000000000'), ' ', '0'), 'O', '1')), 9, 8), 4, 1) = '1' then '4'
            else '0' end +
       case when substring(substring(stuff('0000000000000000',
             1,
             char_length(str_replace(str_replace(isnull(a.i1dntl,'0000000000000000'), ' ', '0'), 'O', '1')),
             str_replace(str_replace(isnull(a.i1dntl,'0000000000000000'), ' ', '0'), 'O', '1')), 9, 8), 5, 1) = '1' then '5'
            else '0' end +
       case when substring(substring(stuff('0000000000000000',
             1,
             char_length(str_replace(str_replace(isnull(a.i1dntl,'0000000000000000'), ' ', '0'), 'O', '1')),
             str_replace(str_replace(isnull(a.i1dntl,'0000000000000000'), ' ', '0'), 'O', '1')), 9, 8), 6, 1) = '1' then '6'
            else '0' end +
       case when substring(substring(stuff('0000000000000000',
             1,
             char_length(str_replace(str_replace(isnull(a.i1dntl,'0000000000000000'), ' ', '0'), 'O', '1')),
             str_replace(str_replace(isnull(a.i1dntl,'0000000000000000'), ' ', '0'), 'O', '1')), 9, 8), 7, 1) = '1' then '7'
            else '0' end +
       case when substring(substring(stuff('0000000000000000',
             1,
             char_length(str_replace(str_replace(isnull(a.i1dntl,'0000000000000000'), ' ', '0'), 'O', '1')),
str_replace(str_replace(isnull(a.i1dntl,'0000000000000000'), ' ', '0'), 'O', '1')), 9, 8), 8, 1) = '1' then '8'
            else '0' end teedwlt,
       case when substring(substring(stuff('0000000000000000',
             1,
             char_length(str_replace(str_replace(isnull(a.i1dntl,'0000000000000000'), ' ', '0'), 'O', '1')),
             str_replace(str_replace(isnull(a.i1dntl,'0000000000000000'), ' ', '0'), 'O', '1')), 1, 8), 1, 1) = '1' then '8'
            else '0' end +
       case whensubstring(substring(stuff('0000000000000000',
             1,
             char_length(str_replace(str_replace(isnull(a.i1dntl,'0000000000000000'), ' ', '0'), 'O', '1')),
             str_replace(str_replace(isnull(a.i1dntl,'0000000000000000'), ' ', '0'), 'O', '1')), 1, 8), 2, 1) = '1' then '7'
            else '0' end +
       case when substring(substring(stuff('0000000000000000',
             1,
             char_length(str_replace(str_replace(isnull(a.i1dntl,'0000000000000000'), ' ', '0'), 'O', '1')),
             str_replace(str_replace(isnull(a.i1dntl,'0000000000000000'), ' ', '0'), 'O', '1')), 1, 8), 3, 1) = '1' then '6'
            else '0' end +
       case when substring(substring(stuff('0000000000000000',
             1,
  char_length(str_replace(str_replace(isnull(a.i1dntl,'0000000000000000'), ' ', '0'), 'O', '1')),
             str_replace(str_replace(isnull(a.i1dntl,'0000000000000000'), ' ', '0'), 'O', '1')), 1, 8), 4, 1) = '1' then '5'
            else '0' end +
     case when substring(substring(stuff('0000000000000000',
             1,
             char_length(str_replace(str_replace(isnull(a.i1dntl,'0000000000000000'), ' ', '0'), 'O', '1')),
             str_replace(str_replace(isnull(a.i1dntl,'0000000000000000'), ' ', '0'), 'O', '1')), 1, 8), 5, 1) = '1' then '4'
            else '0' end +
       case when substring(substring(stuff('0000000000000000',
             1,
             char_length(str_replace(str_replace(isnull(a.i1dntl,'0000000000000000'),' ', '0'), 'O', '1')),
             str_replace(str_replace(isnull(a.i1dntl,'0000000000000000'), ' ', '0'), 'O', '1')), 1, 8), 6, 1) = '1' then '3'
            else '0' end +
       case when substring(substring(stuff('0000000000000000',
1,
             char_length(str_replace(str_replace(isnull(a.i1dntl,'0000000000000000'), ' ', '0'), 'O', '1')),
             str_replace(str_replace(isnull(a.i1dntl,'0000000000000000'), ' ', '0'), 'O', '1')), 1, 8), 7, 1) = '1' then '2'
            else '0' end +
       case when substring(substring(stuff('0000000000000000',
             1,
             char_length(str_replace(str_replace(isnull(a.i1dntl,'0000000000000000'), ' ', '0'), 'O', '1')),
             str_replace(str_replace(isnull(a.i1dntl,'0000000000000000'), ' ', '0'), 'O', '1')), 1, 8), 8, 1) = '1' then '1'
            else '0' end teedwrt,
       a.i1seno seqno,
       '' meddr,
       null orddate
  from dem..i1byunw a

