/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : vw_acipcalt_sum_011                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jan 13 2006 10:06AM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : vw_acipcalt_sum_011                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'vw_acipcalt_sum_011')
begin
    DROP procedure vw_acipcalt_sum_011
end
gocreate view vw_acipcalt_sum_011 as
select a.caldate,
 
           b.meddept,
 
           sum(case
 
                   when (a.statcd = '01') or (a.statcd = '02') or
 
                        (a.statcd = '03')
 
                        then (a.addamt + a.spcprice)
 
                   else 0
 
               end) amt1,
 
           sum(case
 
                   when (a.statcd = '05') or (a.statcd = '06') or
 
                        (a.statcd = '07') or (a.statcd = '08') or
 
        (a.statcd = '09') or (a.statcd = '10') or
 
                        (a.statcd = '11') or (a.statcd = '12') or
 
                        (a.statcd = '13')
 
                        then (a.addamt + a.spcprice)
 
                   else 0
 
            end) amt2,
 
           sum(case
 
                   when (a.statcd = '15') or (a.statcd = '16') or
 
                        (a.statcd = '17') or (a.statcd = '25') or
 
                        (a.statcd = '26') or (a.statcd = '28') or

                        (a.statcd = '36')
 
                        then (a.addamt + a.spcprice)
 
                   else 0
 
               end) amt3,
 
           sum(case
 
                   when (a.statcd = '83') or (a.statcd = '85')
 
                  then (a.addamt + a.spcprice)
 
                   else 0
 
               end) amt4,
 
           sum(case
 
                   when (a.statcd = '34') or (a.statcd = '39') or
 
                        (a.statcd = '42') or (a.statcd= '46')
 
                        then (a.addamt + a.spcprice)
 
                   else 0
 
               end) amt5,
 
           sum(case
 
                   when (a.statcd = '18') or (a.statcd = '19')
 
                        then (a.addamt +a.spcprice)
 
                   else 0
 
               end) amt6,
 
           sum(case
 
                   when (a.statcd = '21') or (a.statcd = '22') or
 
                        (a.statcd = '23') or (a.statcd = '24')
 
then (a.addamt + a.spcprice)
 
                   else 0
 
               end) amt7,
 
           sum(case
 
                   when (a.statcd = '27')
 
                        then (a.addamt + a.spcprice)
 
                   else 0
 
   end) amt8,
 
           sum(case
 
                   when (a.statcd = '29') or (a.statcd = '30')
 
                        then (a.addamt + a.spcprice)
 
                   else 0
 
               end) amt9,
 
           sum(case
 
       when (a.statcd = '53') or (a.statcd = '54')
 
                        then (a.addamt + a.spcprice)
 
                   else 0
 
               end) amt10,
 
           sum(case
 
                   when (a.statcd = '31') or (a.statcd = '32')
 
                        then (a.addamt + a.spcprice)
 
                   else 0
 
               end) amt11,
 
           sum(case
 
                   when (a.statcd = '33') or (a.statcd = '35')
 
                        then (a.addamt + a.spcprice)
 
                   else 0
 
               end) amt12,
 
           sum(case
 
                   when (a.statcd = '37') or (a.statcd = '38')
 
                        then (a.addamt + a.spcprice)
 
                   else 0
 
 end) amt13,
 
           sum(case
 
                   when (a.statcd = '41')
 
                        then (a.addamt + a.spcprice)
 
                   else 0
 
               end) amt14,
 
           sum(case
 
                   when (a.statcd = '45') or (a.statcd = '47') or
 
                        (a.statcd = '48') or (a.statcd = '49') or
 
                        (a.statcd = '50') or (a.statcd = '51') or
 
                        (a.statcd = '52') or (a.statcd = '55') or
 
            (a.statcd = '56') or (a.statcd = '57') or
 
                        (a.statcd = '58') or (a.statcd = '59') or
 
                        (a.statcd = '60') or (a.statcd = '61') or
 
                        (a.statcd = '62') or (a.statcd = '63') or
 
                        (a.statcd = '64') or (a.statcd = '65') or
 
                        (a.statcd = '66') or (a.statcd = '67') or
 
                        (a.statcd = '68') or (a.statcd = '69') or
 
                        (a.statcd = '70') or (a.statcd = '71') or
 
                        (a.statcd = '72') or (a.statcd = '73') or
 
                        (a.statcd = '74') or (a.statcd = '75') or
 
                        (a.statcd = '76') or (a.statcd = '77') or
 
      (a.statcd = '78') or (a.statcd = '79') or
 
                        (a.statcd = '86')
 
                        then (a.addamt + a.spcprice)
 
                   else 0
 
               end) amt15,
 
           sum(case
 
                   when (a.statcd = '00')
 
                        then (a.addamt + a.spcprice)
 
                   else 0
 
               end) amt16,
 
           sum(case
 
                   when (a.statcd = '81') or (a.statcd = '84')
 
                        then (a.addamt + a.spcprice)
 
                   else 0
 
               end) amt17,
 
           sum(case
 
                   when (a.statcd = '82')
 
                        then (a.addamt + a.spcprice)
 
                   else 0
 
 end) amt18,
 
           sum(case
 
                   when (a.statcd = '88')
 
                        then (a.addamt + a.spcprice)
 
                   else 0
 
               end) amt19,
 
           sum(case
 
                   when (a.statcd = '89')
 
                        then (a.addamt + a.spcprice)
 
                   else 0
 
               end) amt20,
 
           sum(case
 
                   when (a.statcd = 'A1')
 
                        then (a.addamt + a.spcprice)
 
               else 0
 
               end) amt21,
 
           sum(case
 
                   when (a.statcd = '90')
 
                        then (a.addamt + a.spcprice)
 
                   else 0
 
               end) amt22,
 
           sum(case
 
                   when (a.statcd = '40')
 
                        then (a.addamt + a.spcprice)
 
                   else 0
 
               end) amt23,
 
           sum(case
 
                   when (a.statcd = '44')
 
   then (a.addamt + a.spcprice)
 
                   else 0
 
               end) amt24,
 
           sum(case
 
                   when (a.statcd = '43')
 
                        then (a.addamt + a.spcprice)
 
                   else 0
 
       end) amt25,
 
           sum(case
 
                   when (a.statcd = '91')
 
                        then (a.addamt + a.spcprice)
 
                   else 0
 
               end) amt26,
 
           sum(case
 
                   when (a.statcd = '93')
 
                        then (a.addamt + a.spcprice)
 
                   else 0
 
               end) amt27,
 
           sum(case
 
                   when (a.statcd = '14')
 
                        then (a.addamt + a.spcprice)
 
                   else 0
 
               end) amt28,
 
           sum(case
 
                   when (a.statcd = '92') or (a.statcd = '94') or
 
                        (a.statcd = '95') or (a.statcd = '96') or
 
                        (a.statcd = '97') or (a.statcd = '98') or
 
                        (a.statcd = '99')
 
                        then (a.addamt + a.spcprice)
 
                   else 0
 
               end) amt29,
 
           sum(isnull(a.dcamt,0))  dcamt,
 
           'I'     flag,
 
           sum(case
 
                   when (a.statcd = '20')
 
                        then (a.addamt + a.spcprice)
 
                   else 0
 
               end) amt30,
 
           sum(case
 
                   when (a.statcd = '04')
 
                        then (a.addamt + a.spcprice)
 
                   else 0
 
               end) amt31
 
    from   acipcalt a, cousermt b
 
    where    b.userid = isnull(a.incomdr, a.chadr)
 
    group by a.caldate, b.meddept

