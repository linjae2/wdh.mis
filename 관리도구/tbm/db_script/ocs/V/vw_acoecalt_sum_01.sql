/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : vw_acoecalt_sum_01                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jan 13 2006 10:06AM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : vw_acoecalt_sum_01                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'vw_acoecalt_sum_01')
begin
    DROP procedure vw_acoecalt_sum_01
end
gocreate view vw_acoecalt_sum_01 (rcpdate,
                                rcpmonth,
                                incomdr,
                                cnt1,
                                cnt2,
                                cnt3,
                     cnt4,
                                cnt5,
                                cnt6,
                                cnt7,
                                cnt8,
                                cnt9,
cnt10,
                                cnt11,
                                cnt12,
                                cnt13,
                                cnt14,
                                cnt15,
                                cnt16,
                         cnt17,
                                cnt18,
                                cnt19,
                                cnt20,
                                cnt21,
                                cnt22,
          cnt23,
                                cnt24,
                                cnt25,
                                cnt26,
                                cnt27) as
                         select a.rcpdate,
  convert(char(10), a.rcpdate,111) rcpmonth,
                                isnull(rtrim(a.incomdr),meddr) incomdr,
                                 sum(case when (a.statcd= '18' or
                                                a.statcd= '19') thencase when a.gijecode='2' then count1
                                                                          else 0
                                                                     end
                                          else 0
                          end) cnt1,
                                 sum(case when (a.statcd= '21' or
                                                a.statcd= '22' or
                                                a.statcd= '23' or
                                a.statcd= '24') then case when a.gijecode='2' then count1
                                                                          else 0
                                                                     end
                                  else 0
                                     end) cnt2,
                                 sum(case when (a.statcd='27' or
                                                a.statcd='28') then case when a.gijecode='2' thencount1
                                                                         else 0
                                                                    end
                                          else 0
                                     end) cnt3,
                                 sum(case when (a.statcd='31') then case when a.gijecode='2' then count1
                                                                         else 0
      end
                                          else 0
                                     end) cnt4,
                                 sum(case when (a.statcd='33' or
                                                a.statcd='35' or
                                   a.statcd='38') then case when a.gijecode='2' then count1
                                                                         else 0
                                                                    end
                                  else 0
                                     end) cnt5,
                                 sum(case when (a.statcd='04') then case when a.gijecode='2' then count1
               when a.gijecode='3' then count1
                                                                         else 0
                                                                    end
                                          else 0
                                  end) cnt6,
                                 sum(case when (a.statcd='37') then case when a.gijecode='2' then count1
                                                                         else 0
                                              end
                                          else 0
                                     end) cnt7,
                                 sum(case when (a.statcd='A1') then case when a.gijecode='2' then count1
                                                                         else 0
                                                                    end
                                          else 0
                                     end) cnt8,
                                sum(case when (a.statcd='40') then case when a.gijecode='2' then count1
                                                                         else 0
                                                                    end
                                          else 0
                                     end) cnt9,
                                 sum(case when (a.statcd='41') then case when a.gijecode='2' then count1
                           else 0
                                                                    end
                                          else 0
                                     end) cnt10,
                                 sum(case when(a.statcd='43') then case when a.gijecode='3' then count1
                                                                         else 0
                                                                    end
else 0
                                     end) cnt11,
                                 sum(case when (a.statcd='82') then count1
                                          else 0
                                     end) cnt12,
            sum(case when (a.statcd='91') then case when ((a.sugacode<>'WE1002' ) and
                                                                               (a.sugacode<>'WE1003' ) and
                   (a.addamt <> 0)) then count1
                                                                         else 0
                                                                    end
                                          else 0
                                   end) cnt13,
                                 sum(case when (a.statcd='93') then count1
                                          else 0
                                     end) cnt14,
  sum(case when (a.statcd='92') then count1
                                          else 0
                                     end) cnt15,
                                 sum(case when (a.statcd='55' or
    a.statcd='56' or
                                                a.statcd='57' or
                                                a.statcd='58' or
                                                a.statcd='59' or
             a.statcd='60' or
                                                a.statcd='61' or
                                                a.statcd='62' or
                                                a.statcd='63' or
                      a.statcd='64' or
                                                a.statcd='65' or
                                                a.statcd='66' or
                                                a.statcd='67' or
                               a.statcd='68' or
                                                a.statcd='69' or
                                                a.statcd='70' or
                                                a.statcd='71' or
                                        a.statcd='72' or
                                                a.statcd='73' or
                                                a.statcd='74' or
                                                a.statcd='75' or
                                                a.statcd='76' or
                                                a.statcd='77' or
                                                a.statcd='78') then case when a.gijecode='2' then count1
                                                         else 0
                                                                    end
                                          else 0
                                     end) cnt16,
                sum(case when (a.statcd='45' or
                                                a.statcd='46' or
                                                a.statcd='47' or
                                                a.statcd='79' or
                                        a.statcd='49' or
                                                a.statcd='50' or
                                                a.statcd='51' or
                                                a.statcd='52') then case when a.gijecode='2' then count1
                                                                         else 0
                                                                    end
                                           else 0
                            end) cnt17,
                                 sum(case when (a.statcd='53' or
                                                a.statcd='54') then case when a.gijecode='2' then count1
                               else 0
                                                                    end
                                          else 0
                                     end) cnt18,
                                 sum(case when (a.statcd='48') then case when a.gijecode='2' then count1
                                                                         else 0
                                                                    end
    else 0
                                     end) cnt19,
                                 sum(case when (a.statcd='81') then case when a.gijecode='2' then count1
                                                                         else 0
                                                              end
                                          else 0
                                 end) cnt20,
                                 sum(case when (a.statcd='88') then case when a.gijecode='2' then count1
                                                                         when a.gijecode='3' then count1
                                                                         else 0
              end
                                          else 0
                                     end) cnt21,
                                 sum(case when (a.statcd='89') then case when a.recdtype='G' then case when a.gijecode='2' then count1
                                                                                                       else 0
                                                                                                  end
                                else 0
                                                                    end
                                          else 0
                                     end) cnt22,
                                 sum(casewhen (a.statcd='90') then case when a.recdtype='S' then case when a.gijecode='2' then count1
                                                                                                       when a.gijecode='3' then count1
                                                                              else 0
                                                                                                  end
       else 0
                                                                    end
                                          else 0
                                     end) cnt23,
                                 sum(case when (a.statcd='29') then case when a.gijecode='2' then floor(count1*qty*useday)
                                                                         else 0
                                                                    end
                                          else 0
                                     end) cnt24,
                                 sum(case when (a.statcd='30') then case when a.gijecode='2' then count1
                                                                         else 0
                                                        end
                                          else 0
                                     end) cnt25,
                                 sum(case when (a.statcd='86' or
                    a.statcd='94' or
                                                a.statcd='95' or
                                                a.statcd='96' or
                                                a.statcd='97' or
                             a.statcd='98' or
                                                a.statcd='99' or
                                                a.statcd='14') then case when a.gijecode='1' then count1
                                     when a.gijecode='2' then count1
                                                                         when a.gijecode='3' then count1
                                                                         else 0
                                                                    end
                                          else 0
                                     end) cnt26,
                                 sum(case when (a.statcd='20') then case when a.gijecode='2' then count1
                                                                         else 0
                                                                    end
                                          else 0
            end) cnt27
                                 from acoecalt a
                                 group by a.rcpdate,
                                          convert(char(10),a.rcpdate,111),
                                          isnull(rtrim(a.incomdr),meddr)
