/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : vw_acoecalt_sum_012                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jan 13 2006 10:06AM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : vw_acoecalt_sum_012                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'vw_acoecalt_sum_012')
begin
    DROP procedure vw_acoecalt_sum_012
end
gocreate view vw_acoecalt_sum_012 as
 
select rcpdate,
 
           isnull(rtrim(incomdr), meddr) incomdr,
 
           case when (pattype='31' or pattype='32' or pattype='33') then
 
              case when typecd='01' then '11규폐산재'
 
       when typecd='02' then '12정밀건진'
 
                   else                  '10일반산재'
 
              end
 
              when (pattype='11' or pattype='12' or
 
                    pattype='13' or pattype='14' or
 
                    pattype='15' or pattype='51') then  '20건강보험'
 
              when (pattype='21' or pattype='23' or
 
                    pattype='52') then                  '30의료급여'
 
              when (pattype='54') then                  '40일    반'
 
        when (pattype='41' or pattype='53') then  '50자동차보험'
 
           end pattype,
 
           sum(case
 
                   when (statcd = '01') or (statcd = '02') or
 
                        (statcd = '03')
 
                        then(isnull(addamt,0) + isnull(spcprice,0))
 
                   else 0
 
               end) amt1,
 
           sum(case
 
                   when (statcd = '05') or (statcd = '06') or
 
                        (statcd = '07') or (statcd = '08') or
 
                       (statcd = '09') or (statcd = '10') or
 
                        (statcd = '11') or (statcd = '12') or
 
                        (statcd = '13')
 
                        then (isnull(addamt,0) + isnull(spcprice,0))
 
        else 0
 
               end) amt2,
 
           sum(case
 
                   when (statcd = '15') or (statcd = '16') or
 
                        (statcd = '17') or (statcd = '25') or
 
                        (statcd = '26') or (statcd = '28') or
 
                        (statcd = '36')
 
                        then (isnull(addamt,0) + isnull(spcprice,0))
 
                   else 0
 
               end) amt3,
 
           sum(case
 
                   when (statcd = '83') or (statcd = '85')
 
                        then (isnull(addamt,0) + isnull(spcprice,0))
 
                   else 0
 
               end) amt4,
 
           sum(case
 
                   when (statcd = '34') or (statcd = '39') or
 
(statcd = '42') or (statcd = '46')
 
                        then (isnull(addamt,0) + isnull(spcprice,0))
 
                   else 0
 
               end) amt5,
 
           sum(case
 
                   when (statcd = '18') or (statcd = '19')
 
                      then (isnull(addamt,0) + isnull(spcprice,0))
 
                   else 0
 
               end) amt6,
 
           sum(case
 
                   when (statcd = '21') or (statcd = '22') or
 
                        (statcd = '23') or (statcd = '24')
 
                        then (isnull(addamt,0) + isnull(spcprice,0))
 
                   else 0
 
               end) amt7,
 
           sum(case
 
                   when (statcd = '27')
 
                        then (isnull(addamt,0) + isnull(spcprice,0))
 
                   else 0
 
               end) amt8,
 
           sum(case
 
                   when (statcd = '29') or (statcd = '30')
 
                        then (isnull(addamt,0) + isnull(spcprice,0))
 
               else 0
 
               end) amt9,
 
           sum(case
 
                   when (statcd = '53') or (statcd = '54')
 
                        then (isnull(addamt,0) + isnull(spcprice,0))
 
                   else 0
 
end) amt10,
 
           sum(case
 
                   when (statcd = '31') or (statcd = '32')
 
                        then (isnull(addamt,0) + isnull(spcprice,0))
 
                   else 0
 
               end) amt11,
 
           sum(case
 
                  when (statcd = '33') or (statcd = '35')
 
                        then (isnull(addamt,0) + isnull(spcprice,0))
 
                   else 0
 
               end) amt12,
 
           sum(case
 
                   when (statcd = '37')or (statcd = '38')
 
                        then (isnull(addamt,0) + isnull(spcprice,0))
 
                   else 0
 
               end) amt13,
 
           sum(case
 
                   when (statcd = '41')
 
                        then (isnull(addamt,0) + isnull(spcprice,0))
 
                   else 0
 
               end) amt14,
 
           sum(case
 
                   when (statcd = '45') or (statcd = '47') or
 
                        (statcd = '48') or (statcd = '49') or
 
                 (statcd = '50') or (statcd = '51') or
 
                        (statcd = '52') or (statcd = '55') or
 
                        (statcd = '56') or (statcd = '57') or
 
                        (statcd = '58') or (statcd = '59') or
 
                      (statcd = '60') or (statcd = '61') or
 
                        (statcd = '62') or (statcd = '63') or
 
                        (statcd = '64') or (statcd = '65') or
 
                        (statcd = '66') or (statcd = '67') or
 
                        (statcd = '68') or (statcd = '69') or
 
                        (statcd = '70') or (statcd = '71') or
 
                        (statcd = '72') or (statcd = '73') or
 
                        (statcd = '74') or (statcd = '75') or
 
                        (statcd = '76') or (statcd = '77') or
 
                        (statcd = '78') or (statcd = '79') or
 
                        (statcd = '86')
 
                        then (isnull(addamt,0) + isnull(spcprice,0))
 
                 else 0
 
               end) amt15,
 
           sum(case
 
                   when (statcd = '00')
 
                        then (isnull(addamt,0) + isnull(spcprice,0))
 
                   else 0
 
               end) amt16,
 
          sum(case
 
                   when (statcd = '81') or (statcd = '84')
 
                        then (isnull(addamt,0) + isnull(spcprice,0))
 
                   else 0
 
               end) amt17,
 
           sum(case
 
  when (statcd = '82')
 
                        then (isnull(addamt,0) + isnull(spcprice,0))
 
                   else 0
 
               end) amt18,
 
           sum(case
 
                   when (statcd = '88')
 
                        then (isnull(addamt,0) + isnull(spcprice,0))
 
                   else 0
 
               end) amt19,
 
           sum(case
 
                   when (statcd = '89')
 
                        then (isnull(addamt,0) + isnull(spcprice,0))
 
 else 0
 
               end) amt20,
 
           sum(case
 
                   when (statcd = 'A1')
 
                        then (isnull(addamt,0) + isnull(spcprice,0))
 
                   else 0
 
               end) amt21,
 
           sum(case
 
                   when (statcd = '90')
 
                        then (isnull(addamt,0) + isnull(spcprice,0))
 
                   else 0
 
               end) amt22,
 
           sum(case
 
                   when (statcd = '40')
 
               then (isnull(addamt,0) + isnull(spcprice,0))
 
                   else 0
 
               end) amt23,
 
           sum(case
 
                   when (statcd = '44')
 
                        then (isnull(addamt,0) + isnull(spcprice,0))
 
                   else 0
 
               end) amt24,
 
           sum(case
 
                   when (statcd = '43')
 
                        then (isnull(addamt,0) + isnull(spcprice,0))
 
                   else 0
 
               end) amt25,
 
           sum(case
 
                   when (statcd = '91')
 
                        then (isnull(addamt,0) + isnull(spcprice,0))
 
                   else 0
 
               end) amt26,
 
           sum(case
 
                   when (statcd = '93')
 
                        then (isnull(addamt,0) + isnull(spcprice,0))
 
                   else 0
 
               end) amt27,
 
           sum(case
 
                   when (statcd = '14')
 
                        then (isnull(addamt,0) + isnull(spcprice,0))
 
                   else 0
 
               end) amt28,
 
           sum(case
 
                   when (statcd = '92') or (statcd = '94') or
 
                        (statcd = '95') or (statcd = '96') or
 
         (statcd = '97') or (statcd = '98') or
 
                        (statcd = '99')
 
                        then (isnull(addamt,0) + isnull(spcprice,0))
 
                   else 0
 
               end) amt29,
 
           0        dcamt,
 
          sum(case
 
                   when (statcd = '20')
 
                        then (isnull(addamt,0) + isnull(spcprice,0))
 
                   else 0
 
               end) amt30,
 
           sum(case
 
                   when (statcd = '04')
 
                        then (isnull(addamt,0) + isnull(spcprice,0))
 
                   else 0
 
               end) amt31
 
    from   acoecalt
 
    group by rcpdate, isnull(rtrim(incomdr), meddr),
 
             case when (pattype='31' or pattype='32' or pattype='33') then
 
               case when typecd='01' then '11규폐산재'
 
                    when typecd='02' then '12정밀건진'
 
                    else                  '10일반산재'
 
               end
 
               when(pattype='11' or pattype='12' or
 
                     pattype='13' or pattype='14' or
 
                     pattype='15' or pattype='51') then  '20건강보험'
 
               when (pattype='21' or pattype='23' or
 
                     pattype='52') then                  '30의료급여'
 
               when (pattype='54') then                  '40일    반'
 
               when (pattype='41' or pattype='53') then  '50자동차보험'
 
             end

