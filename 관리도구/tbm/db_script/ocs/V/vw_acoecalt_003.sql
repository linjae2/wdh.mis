/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : vw_acoecalt_003                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Apr  4 2006  2:28PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : vw_acoecalt_003                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'vw_acoecalt_003')
begin
    DROP procedure vw_acoecalt_003
end
go
create view vw_acoecalt_003 as
select a.meddate,
       a.rcpdate,
       a.meddept,
       a.patno,
       a.pattype,
       case left(a.pattype,1) when '5' then 1 else 0 end pattype1, --일반
       case left(a.pattype,1) when '1' then 1 else 0end pattype2, --보험
       case left(a.pattype,1) when '2' then 1 else 0 end pattype3, --보호
       case left(a.pattype,1) when '4' then 1 else 0 end pattype4, --자보
       b.deptname,
       a.meddr,
       a.incomdr,
       c.workdept,

  a.sugacode,
       a.qty,
       a.unitpri,
       a.addamt,
       a.spcprice,
       a.spcyn,
       a.accucd,
       case a.accucd when '01' then a.spcprice else 0 end spcprice1, --선택진찰료
       case when a.accucd <> '01' then a.spcpriceelse 0 end spcprice2, --선택
       case a.accucd when '01' then a.addamt+spcprice else 0 end spcprice3, --진찰료

       case when (a.statcd ='01' or a.statcd = '02' or
                  a.statcd ='03' or a.statcd = '04')
       then
        (a.addamt )
       else 0
       end  addamt1,   --진찰료
       case when (a.statcd ='15' or a.statcd = '16' or a.statcd ='17' or
                  a.statcd ='19' or a.statcd = '20' or a.statcd ='25' or
                  a.statcd ='26' or a.statcd = '28'or a.statcd ='36' or
                  a.statcd = '18')
       then
         (a.addamt )
       else 0
       end addamt2,  --투약
       case when (a.statcd ='21' or a.statcd = '22' or
                  a.statcd ='23' or a.statcd = '24' )

    then
         (a.addamt )
       else 0
       end addamt3,   --주사
       case when (a.statcd ='29' or a.statcd = '30' or a.statcd = '33' or
                  a.statcd ='34' or a.statcd = '35' or a.statcd = '37' or
                  a.statcd ='38'or a.statcd = '39' or a.statcd = '40' or
                  a.statcd ='41' or a.statcd = '42' or a.statcd = '43' or
                  a.statcd ='44' or a.statcd = '31' or a.statcd='32')
       then
         (a.addamt )
       else 0
       end addamt4, --처치
       case when (a.statcd ='27')
       then
         (a.addamt )
       else 0
       end addamt5,  --마취
       case when (a.statcd ='93')
       then
         (a.addamt )
       else 0
       end addamt6, --증명
       case
when (a.statcd = '45' or a.statcd = '46' or a.statcd = '47' or
                  a.statcd = '48' or a.statcd = '49' or a.statcd = '50' or
                  a.statcd = '51' or a.statcd = '52' or a.statcd = '53' or
                  a.statcd = '54' or a.statcd = '55' or a.statcd = '56' or
                  a.statcd = '57' or a.statcd = '58' or a.statcd = '59' or
                  a.statcd = '60' or a.statcd = '61' or a.statcd = '62' or
                  a.statcd = '63' or a.statcd = '64' or a.statcd = '65' or
                  a.statcd = '66' or a.statcd = '67' or a.statcd = '68' or
                  a.statcd = '69' or a.statcd = '67' or a.statcd = '68' or
                  a.statcd = '69' or a.statcd = '67' or a.statcd = '68' or
                  a.statcd = '69' or a.statcd = '70' or a.statcd = '71' or a.statcd = '72' or a.statcd = '73')
       then
         (a.addamt )
       else 0
       end addamt7, -- 검사
       case when (a.statcd ='74' or a.statcd ='75' or a.statcd ='76' or
      a.statcd ='77' or a.statcd ='78' or a.statcd ='79' )
       then
         (a.addamt )
       else 0
       end addamt8,  --병리
       case when (a.statcd='81' or a.statcd='82' or a.statcd='83' or
                  a.statcd='84' or a.statcd='85' or a.statcd='86' or
                  a.statcd='87' or a.statcd='88' or a.statcd='89' or
                  a.statcd='90')
       then
         (a.addamt )
       else 0
       end addamt9,   --방사선
       case when (a.statcd='14' or a.statcd='91' or a.statcd='92' or
                  a.statcd='94' or a.statcd='95' or a.statcd='96' or
                  a.statcd='97' or a.statcd='98' or a.statcd='99' or
                  a.statcd='A1')
       then
         (a.addamt )

       else 0
   end addamt10,          --기타
       case when (a.statcd ='01' or a.statcd = '02' or
                  a.statcd ='03' or a.statcd = '04')
       then
        (a.spcprice )
       else 0
       end  addamt11,   --진찰료

  case when (a.statcd ='15' or a.statcd = '16' or a.statcd ='17' or
                  a.statcd ='19' or a.statcd = '20' or a.statcd ='25' or
                  a.statcd ='26' or a.statcd = '28' or a.statcd ='36' or
                  a.statcd = '18')

     then
         ( a.spcprice)
       else 0
       end addamt12,  --투약
       case when (a.statcd ='21' or a.statcd = '22' or
                  a.statcd ='23' or a.statcd = '24' )
       then
         ( a.spcprice)
       else 0
       end addamt13,   --주사
  case when (a.statcd ='29' or a.statcd = '30' or a.statcd = '33' or
                  a.statcd ='34' or a.statcd = '35' or a.statcd = '37' or
                  a.statcd ='38' or a.statcd = '39' or a.statcd = '40' or

       a.statcd ='41' or a.statcd = '42' or a.statcd = '43' or
                  a.statcd ='44' or a.statcd = '31' or a.statcd='32')
       then
         ( a.spcprice)
       else 0
       end addamt14, --처치
       case when (a.statcd ='27')

   then
         ( a.spcprice)
     else 0
       end addamt15,  --마취
       case when (a.statcd ='93')
       then
         ( a.spcprice)
       else 0
       end addamt16, --증명
       case when (a.statcd = '45' or a.statcd = '46' or a.statcd = '47' or
                  a.statcd = '48' or a.statcd = '49' or a.statcd = '50' or
                  a.statcd = '51' or a.statcd = '52' or a.statcd = '53' or
                  a.statcd = '54' or a.statcd = '55' or a.statcd = '56' or

      a.statcd = '57' or a.statcd = '58' or a.statcd = '59' or
                  a.statcd = '60' or a.statcd = '61' or a.statcd = '62' or
                  a.statcd = '63' or a.statcd = '64' or a.statcd = '65' or
                  a.statcd = '66' or a.statcd = '67' or a.statcd = '68' or
          a.statcd = '69' or a.statcd = '67' or a.statcd = '68' or
                  a.statcd = '69' or a.statcd = '67' or a.statcd = '68' or
                  a.statcd = '69' or a.statcd = '70' or a.statcd = '71' or
                  a.statcd = '72' or a.statcd = '73')
       then
         ( a.spcprice)
       else 0
       end addamt17, -- 검사
       case when (a.statcd ='74' or a.statcd ='75' or a.statcd ='76' or
                  a.statcd ='77' or a.statcd ='78' or a.statcd ='79' )
       then
         ( a.spcprice)
       else 0
       end addamt18,  --병리
       case when (a.statcd='81' or a.statcd='82' or a.statcd='83' or
                  a.statcd='84' or a.statcd='85' or a.statcd='86' or
                  a.statcd='87' or a.statcd='88' or a.statcd='89' or
                  a.statcd='90')
       then
         ( a.spcprice)
       else 0
       end addamt19,   --방사선
       case when (a.statcd='14' or a.statcd='91' or a.statcd='92' or
                  a.statcd='94' or a.statcd='95' or a.statcd='96' or
                  a.statcd='97' or a.statcd='98' or a.statcd='99' or
                  a.statcd='A1')
       then
         ( a.spcprice)
       else 0
       end addamt20
        --기타
  from acoecalt a,  codeptmtb, cousermt c
 where a.meddept *= b.meddept
   and a.meddr *= c.userid
   and a.rcpdate >= convert(datetime, '2006-04-03')
   and a.rcpdate < dateadd(day, 1, convert(datetime, '2006-04-03'))

