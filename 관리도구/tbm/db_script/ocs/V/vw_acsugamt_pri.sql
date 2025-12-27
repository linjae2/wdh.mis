/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : vw_acsugamt_pri                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Apr 27 2006  9:09PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : vw_acsugamt_pri                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'vw_acsugamt_pri')
begin
    DROP procedure vw_acsugamt_pri
end
goCREATE VIEW dbo.vw_acsugamt_pri
AS
select a.sugacode,                             --수가코드
       a.krname,                               --한글 수가명
       a.engname,                              --처치수술 영문명
       a.statcd,            --통계분류
       a.accucd,                               --누적분류
       a.largcd,                               --ICD-0 대분류
       a.middcd,                               --중분류
       a.sutkflag,                             --수탁검사여부(Y/N)
       a.sutkcust,                             --수탁검사 의뢰처
       convert(char(10),a.fromdate,111) fdate, --적용시작일
       convert(char(10),a.todate,111) tdate,   --적용종료일
       convert(char(10),a.editdate,111) eddate,--수정일자
      a.matchcd,                              --표준코드(EDI)
       a.subrecd,                              --"M" code구분...
       a.recdtype,                             --수가구분 G/S (그룹/싱글)
       a.sugacheck,                            --수가계산구분
       a.jumsuyn,                              --점수여부
       case a.jumsuyn when 'Y' then round( (a.inprice*b.up_per_point), -1 )
       else a.inprice
       end  inp,                               --(보험수가)
       insuinty,                --급여 구분 (보험) (1:급여, 2:보험 100 %, 3:비급여, 4:원외(급여), 5:원외(비급여), 6:원외(보험 100%), 7:무료)
       insugije,                               --보험행위구분(1:재료대, 2:기술료, 3:가산없는 기술료)
       inspcrat,                  --지정 진료율 (보험)
       case a.jumsuyn when 'Y' then round( (a.aiprice*b.up_per_point), -1 )
       else a.aiprice
       end  aip,                               -- (보호수가)
       inaiinty,                               --급여 구분 (보호) (1:급여, 2:보험 100 %, 3:비급여, 4:원외(급여), 5:원외(비급여), 6:원외(보험 100%), 7:무료)
       inaigije,                               --보호행위 구분
       aispcrat,                               --지정 진료율 (보호)
       case a.jumsuyn when 'Y' then round( (a.duprice*b.up_per_point), -1 )
       else a.duprice
       end  dup,                               -- (산재수가)
       induinty,                               --급여 구분 (산재) (1:급여, 2:보험 100 %, 3:비급여, 4:원외(급여), 5:원외(비급여), 6:원외(보험 100%), 7:무료)
       indugije,                               --산재행위 구분
       duspcrat,                               --지정 진료율 (산재)
       case a.jumsuyn when 'Y' then round( (a.trprice*b.up_per_point), -1 )
       else a.trprice
       end  trp,                               -- (자보수가)
       intrinty,                               --급여 구분 (자보) (1:급여, 2:보험 100 %, 3:비급여, 4:원외(급여), 5:원외(비급여), 6:원외(보험 100%), 7:무료)
       intrgije,                  --자보행위 구분
       trspcrat,                               --지정 진료율 (자보)
       case a.jumsuyn when 'Y' then round( (a.gnprice*b.up_per_point), -1 )
       else a.gnprice
       end  gnp,                               -- (일반수가)
       ingninty,                               --급여 구분 (일반) (1:급여, 2:보험 100 %, 3:비급여, 4:원외(급여), 5:원외(비급여), 6:원외(보험 100%), 7:무료)
       ingngije,                               --일반행위 구분
       gnspcrat,                 --지정 진료율 (일반)
       case a.jumsuyn when 'Y' then round( (a.frprice*b.up_per_point), -1 )
       else a.frprice
       end  frp,                               -- (국제수가)
       case a.jumsuyn when 'Y' then round( (a.crprice*b.up_per_point), -1 )
       else a.crprice
       end  crp,                               -- (암검사수가)
       isnull(a.meyn,'N') meyn,                --진료처방 가능여부
       isnull(a.wonordyn,'N') wonordyn,        --원무처방 가능여부
       isnull(a.wonordres,'N') wonordres       --진지처방 가능여부
from acsugamt a, cahpoint b
where a.todate = '2999-12-31'
  and b.todate = '2999-12-31'

