/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_acsugamt_newsuga_insert                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Mar 15 2006 11:13AM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_acsugamt_newsuga_insert                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_acsugamt_newsuga_insert')
begin
    DROP procedure sp_acsugamt_newsuga_insert
end
goCREATE PROCEDURE sp_acsugamt_newsuga_insert
AS
BEGIN
  DECLARE @sugacode varchar(10),                                         -- 수가코드
          @krname varchar(140),
          @engname varchar(200),                               -- 한글명, 영문명
          @matchcd varchar(10),
          @fromdate datetime,
          @todate datetime,
          @krsuga varchar(100),
          @statcd varchar(2),
          @accucd varchar(2),
          @largcd varchar(2),
          @middcd varchar(3),
       @slargcd varchar(2),
          @smiddcd varchar(2),
          @jlargcd varchar(2),
          @jmiddcd varchar(1),
          @insugije varchar(2),
          @inaigije varchar(1),
          @indugije varchar(1),
          @intrgije varchar(1),
          @ingngije varchar(1),
          @insuinty varchar(1),
          @inaiinty varchar(1),
          @induinty varchar(1),
          @intrinty varchar(1),
          @ingninty varchar(1),
          @recdtype varchar(1),
          @subrecd varchar(1),
          @prestype varchar(1),
          @distill varchar(1),
          @baserat int,
          @nigrat int,
          @holrat int,
          @babyrat int,
          @chirat int,
          @oldrat int,
          @childage int,
  @spcappgn varchar(1),
          @inspcrat float,
          @aispcrat int,
          @duspcrat int,
          @trspcrat int,
          @gnspcrat int,
          @inspcamt float,
          @aispcamt float,
          @duspcamt float,
          @trspcamt float,
          @gnspcamt float,
          @inprice float,
          @aiprice float,
          @duprice float,
          @trprice float,
          @gnprice float,
          @frprice float,
          @crprice float,
          @inincfee float,
          @aiincfee float,
          @duincfee float,
          @trincfee float,
          @gnincfee float,
          @icrmin float,
          @baseqty float,
          @inputtyp varchar(1),
          @roundtyp varchar(1),
          @tranctypvarchar(1),
          @useday float,
          @indispty varchar(1),
          @useunit varchar(20),
          @appdcrat varchar(2),
          @sugagrp varchar(3),
          @limitcdo varchar(3),
          @limitcdi varchar(3),
          @hlimitovarchar(3),
          @hlimiti varchar(3),
          @slimito varchar(3),
          @slimiti varchar(3),
          @jlimito varchar(3),
          @jlimiti varchar(3),
          @dentrtcd varchar(2),
          @dentrscd varchar(5),
          @bdcode varchar(5),
          @relasuga varchar(10),
          @canflag varchar(1),
          @appgubn varchar(1),
          @itemcode varchar(12),
          @slipneed varchar(1),
          @docuapp1 varchar(1),
          @docuapp2 varchar(1),
 @facomcd varchar(20),
          @maprice float,
          @sugagubn varchar(3),
          @calcrat float,
          @injectcd varchar(1),
          @injprice float,
          @meyn varchar(1),
          @wonordyn varchar(1),
          @wonordresvarchar(2),
          @jumsuyn varchar(1),
          @exceptcd varchar(2),
          @sutkflag varchar(1),
          @sutkcust varchar(30),
          @efectcode varchar(3),
          @editid varchar(7),
          @editdate datetime,
          @icount int
 
  DECLARE cursor_history CURSOR FOR
    SELECT substring(a.cbchcd, 1, 10) sugacode,   -- 수가코드
           substring(a.cbhnnm, 1, 140) krname,    -- 한글명
           substring(a.cbennm, 1, 200) engname,   -- 영문명
           substring(a.cbyhcd, 1, 10) matchcd,    -- 표준 코드(matchcd)
           a.cbsidt fromdate,                     -- 시작일자
           a.cbjodt todate,                       -- 종료일자
           a.cbdsnm krsuga,                       -- 한글분류
           /* 통계분류 */
           CASE a.cbhang
             WHEN '01' THEN                          -- 진찰료
               CASE (a.cbmook)
                 WHEN '1' THEN '01'
                 WHEN '2' THEN '02'
                 WHEN '3' THEN '03'
       WHEN '4' THEN '04'
                 ELSE '99'
               END
             WHEN '02' THEN                          -- 입원료
               CASE (a.cbipur)
                 WHEN 'A03' THEN '91'
                 ELSE
                   CASE (a.cbslip)
                     WHEN 'H60' THEN '08'
                     WHEN 'H61' THEN '08'
                     WHEN 'H62' THEN '08'
                     ELSE '99'
                   END
               END
             WHEN '03' THEN                 -- 투약
               CASE (a.cbmook)
                 WHEN '1' THEN '15'
                 WHEN '2' THEN '16'
                 ELSE '99'
               END
             WHEN '04' THEN                          -- 주사
  CASE (a.cbmook)
                 WHEN '1' THEN '21'
                 WHEN '2' THEN '22'
                 WHEN '3' THEN '23'
                 WHEN '4' THEN '24'
                 WHEN '5' THEN '26'
                 WHEN '6' THEN '40'
   ELSE '99'
               END
             WHEN '05' THEN                          -- 마취
               CASE (a.cbcdgu)
                 WHEN '3' THEN '28'
                 ELSE '27'
               END
             WHEN '06' THEN           -- 이학
               CASE (a.cbmook)
                 WHEN '1' THEN '29'
                 ELSE '99'
               END
             WHEN '07' THEN '31'                     -- 정신
             WHEN '08' THEN                          --처치 및 수술
               CASE (a.cbmook)
                 WHEN '1' THEN
                   CASE (a.cbipur)
                     WHEN 'A04' THEN
                       CASE (a.cbcdgu)
                         WHEN '1' THEN '33'
       WHEN '2' THEN '33'
                         WHEN '3' THEN '34'
                         WHEN '4' THEN '34'
                         WHEN '5' THEN '33'
                         ELSE '99'
                       END
                     WHEN 'A29' THEN
                       CASE (a.cbcdgu)
                         WHEN '1' THEN '37'
                         WHEN '2' THEN '37'
                         WHEN '3' THEN '39'
                         WHEN '4' THEN '39'
                         WHEN '5' THEN '37'
                         ELSE '99'
                       END
                     ELSE '99'
                   END
                 WHEN '2' THEN '40'
                 WHEN '3' THEN
                   CASE (a.cbcdgu)
          WHEN '1' THEN '41'
                     WHEN '2' THEN '41'
                     WHEN '3' THEN '42'
                     WHEN '4' THEN '42'
                     WHEN '5' THEN '41'
                   END
                 ELSE ''
    END
             WHEN '09' THEN                        -- 검사
               CASE (a.cbslip)
                 WHEN 'L20' THEN '58'
                 WHEN 'L21' THEN '58'
                 WHEN 'L22' THEN '59'
                 WHEN 'L23' THEN '58'
                 WHEN 'L24' THEN '79'
                 WHEN 'L25' THEN '77'
                 WHEN 'L26' THEN '77'
                 WHEN 'L30' THEN '66'
                 WHEN 'L31' THEN '66'
                 WHEN 'L32' THEN '56'
                 WHEN 'L33' THEN '66'
                 WHEN 'L34' THEN '70'
                 WHEN 'L35' THEN '64'
                 WHEN 'L37' THEN '65'
                 WHEN 'L38' THEN '69'
                 WHEN 'L40' THEN '67'
                 WHEN 'L41' THEN '67'
                WHEN 'L43' THEN '67'
                 WHEN 'L44' THEN '67'
                 WHEN 'L45' THEN '67'
                 WHEN 'L50' THEN '74'
                 WHEN 'L60' THEN '74'
                 WHEN 'L61' THEN '55'
                 WHEN'L62' THEN '56'
                 WHEN 'L70' THEN '60'
                 ELSE '99'
               END
             WHEN '10' THEN
               CASE (a.cburcd)
                 WHEN 'G01' THEN '81'
                 WHEN 'G03' THEN '88'
     WHEN 'G04' THEN '89'
                 WHEN 'G06' THEN '81'
                 WHEN 'G07' THEN '81'
                 WHEN 'G08' THEN '81'
                 WHEN 'G09' THEN '88'
                 WHEN 'G10' THEN '89'
                 WHEN 'G13' THEN'85'
                 WHEN 'G14' THEN '84'
               END
             WHEN '11' THEN '89'
             WHEN '12' THEN '90'
             WHEN '13' THEN '14'
             WHEN '14' THEN '93'
             WHEN '15' THEN '99'
           END statcd,                            -- 통계분류
           /* 누적분류 */
           CASE (a.cburcd)
             WHEN 'A01' THEN '01'
             WHEN 'A02' THEN '03'
             WHEN 'A03' THEN '03'
             WHEN 'A04' THEN '03'
             WHEN 'A05' THEN '29'
             WHEN 'B01' THEN '09'
             WHEN 'B02' THEN '10'
             WHEN 'B03' THEN '12'
             WHEN 'B04' THEN '12'
             WHEN 'B05' THEN '12'
             WHEN 'B06' THEN '13'
             WHEN 'B07' THEN '14'
             WHEN 'C01' THEN '17'
             WHEN 'C02' THEN '17'
             WHEN 'C03' THEN '17'
             WHEN 'C04' THEN '17'
             WHEN 'C05' THEN '17'
             WHEN 'C06' THEN '17'
             WHEN 'C07' THEN '17'
           WHEN 'C08' THEN '17'
             WHEN 'C09' THEN '17'
             WHEN 'C10' THEN '17'
             WHEN 'C11' THEN '17'
             WHEN 'C12' THEN '17'
             WHEN 'C13' THEN '17'
             WHEN 'D01' THEN '19'
 WHEN 'F01' THEN '21'
             WHEN 'F02' THEN '21'
             WHEN 'F03' THEN '22'
             WHEN 'F04' THEN '23'
             WHEN 'F05' THEN '23'
             WHEN 'F06' THEN '23'
             WHEN 'F07' THEN '23'
             WHEN 'F08' THEN '21'
             WHEN 'F09' THEN '22'
             WHEN 'F10' THEN '21'
             WHEN 'F11' THEN '21'
             WHEN 'F12' THEN '21'
             WHEN 'F13' THEN '21'
             WHEN 'F14' THEN '21'
             WHEN 'F15' THEN '21'
             WHEN 'G01' THEN '24'
             WHEN 'G02' THEN '24'
             WHEN 'G03' THEN '24'
             WHEN 'G04' THEN '24'
             WHEN 'G05' THEN '24'
             WHEN 'G06' THEN '24'
             WHEN 'G07' THEN '24'
      WHEN 'G08' THEN '24'
             WHEN 'G09' THEN '24'
             WHEN 'G10' THEN '24'
             WHEN 'G11' THEN '24'
             WHEN 'G12' THEN '24'
             WHEN 'G13' THEN '24'
             WHEN 'G14' THEN '25'
             WHEN 'H01' THEN '31'
             WHEN 'H02' THEN '22'
             WHEN 'I01' THEN '09'
             WHEN 'I02' THEN '10'
             WHEN 'Z01' THEN '99'
             ELSE '99'
           END accucd,                              -- 누적분류
   /* 대분류 */
           CASE (a.cbhang)
             WHEN '01' THEN '01'
             WHEN '02' THEN '02'
             WHEN '03' THEN '03'
             WHEN '04' THEN '04'
             WHEN '05' THEN '05'
             WHEN '06' THEN '06'
       WHEN '07' THEN '07'
             WHEN '08' THEN '08'
             WHEN '09' THEN '09'
             WHEN '10' THEN '10'
             WHEN '11' THEN '11'
             WHEN '12' THEN '12'
             WHEN '13' THEN '13'
             WHEN '14'THEN '14'
             ELSE '99'
           END largcd,                             -- 대분류
           /* 중분류 */
           CASE (a.cbhang)
             WHEN '01' THEN convert(char, a.cbmook)
             WHEN '02' THEN
               CASE (a.cbmook)
                 WHEN '1' THEN '1'
                 WHEN '2' THEN '6'
               END
             WHEN '03' THEN convert(char, a.cbmook)
             WHEN '04' THEN convert(char, a.cbmook)
             WHEN '05' THEN convert(char, a.cbmook)
             WHEN '06' THEN convert(char, a.cbmook)
             WHEN '07' THEN convert(char, a.cbmook)
             WHEN '08' THEN
               CASE (a.cbmook)
                 WHEN '1' THEN '1'
                 WHEN '2' THEN '2'
      WHEN '3' THEN '3'
               END
             WHEN '09' THEN convert(char, a.cbmook)
             WHEN '10' THEN convert(char, a.cbmook)
             WHEN '11' THEN convert(char, a.cbmook)
             WHEN '12' THEN convert(char, a.cbmook)
           END middcd,                             -- 중분류
           /* 산재대분류 */
           CASE (a.cbhang)
             WHEN '01' THEN '01'
             WHEN '02' THEN '02'
             WHEN '03' THEN '03'
             WHEN '04' THEN '04'
             WHEN '05' THEN '05'
             WHEN '06' THEN '06'
             WHEN '07' THEN '07'
             WHEN '08' THEN '08'
             WHEN '09' THEN '09'
             WHEN '10' THEN '10'
             WHEN '11' THEN '11'
             WHEN '12' THEN '12'
             WHEN '13' THEN '13'
             WHEN '14' THEN '14'
             ELSE '99'
           END slargcd,                            -- 산재대분류
           /* 산재중분류 */
           CASE (a.cbhang)
             WHEN '01' THEN convert(char, a.cbmook)
             WHEN '02' THEN
               CASE (a.cbmook)
                 WHEN '1' THEN '1'
                 WHEN '2' THEN '6'
               END
             WHEN '03' THEN convert(char, a.cbmook)
             WHEN '04' THEN convert(char, a.cbmook)
             WHEN '05' THEN convert(char, a.cbmook)
             WHEN '06' THEN convert(char, a.cbmook)
             WHEN '07' THEN convert(char, a.cbmook)
             WHEN '08' THEN
               CASE (a.cbmook)
                 WHEN '1' THEN '1'
                 WHEN '2' THEN '2'
                 WHEN '3' THEN '3'
               END
             WHEN '09' THEN convert(char, a.cbmook)
             WHEN '10' THEN convert(char, a.cbmook)
             WHEN '11' THEN convert(char, a.cbmook)
             WHEN '12' THEN convert(char, a.cbmook)
           END smiddcd,                            -- 산재중분류
           /* 자보대분류 */
           CASE (a.cbhang)
             WHEN '01' THEN '01'
 WHEN '02' THEN
               CASE (a.cbipur)
                 WHEN 'A03' THEN '12'
                 ELSE '02'
               END
             WHEN '03' THEN '03'
             WHEN '04' THEN '04'
             WHEN '05' THEN '05'
             WHEN '06' THEN '06'
             WHEN '07' THEN '07'
             WHEN '08' THEN '08'
             WHEN '09' THEN '09'
             WHEN '10' THEN '10'
             WHEN '11' THEN '10'
             WHEN '12' THEN '11'
             WHEN '13' THEN '99'
             WHEN '14' THEN '99'
             ELSE '99'
           END jlargcd,                            -- 자보대분류
           /* 자보중분류 */
           CASE (a.cbhang)
             WHEN '01' THEN convert(char, a.cbmook)
             WHEN '02' THEN
               CASE (a.cbipur)
                 WHEN 'A03' THEN '1'
                 ELSE
                   CASE (a.cbmook)
                     WHEN '1' THEN '1'
                     WHEN '2' THEN '6'
                   END
 END
             WHEN '03' THEN convert(char, a.cbmook)
             WHEN '04' THEN convert(char, a.cbmook)
             WHEN '05' THEN convert(char, a.cbmook)
             WHEN '06' THEN convert(char, a.cbmook)
             WHEN '07' THEN convert(char, a.cbmook)
             WHEN '08' THEN
               CASE (a.cbmook)
                 WHEN '1' THEN '1'
                 WHEN '2' THEN '2'
                 WHEN '3' THEN '3'
               END
             WHEN '09' THEN '1'
             WHEN '10' THEN convert(char, a.cbmook)
             WHEN '11' THEN '3'
             WHEN '12' THEN
               CASE (a.cbmook)
                 WHEN '1' THEN '1'
                 ELSE '2'
               END
           END jmiddcd,     -- 자보중분류
           case when convert(char, a.cbcdgu) = '1'            then '2'
                when convert(char, a.cbcdgu) in ('2','3','4') then '1'
                when convert(char, a.cbcdgu) = '5'            then '3'
                end insugije,                                          -- 종별가산(보험)
           case when convert(char, a.cbcdgu) = '1'            then '2'
                when convert(char, a.cbcdgu) in ('2','3','4') then '1'
                when convert(char, a.cbcdgu) = '5'            then '3'
                end inaigije,                                          -- 종별가산(보호)
           case when convert(char, a.cbcdgu) = '1'            then '2'
                when convert(char, a.cbcdgu) in ('2','3','4') then '1'
                when convert(char, a.cbcdgu) = '5'            then '3'
                end indugije,                                          -- 종별가산(산재)
           case when convert(char, a.cbcdgu) = '1'            then '2'
            when convert(char, a.cbcdgu) in ('2','3','4') then '1'
                when convert(char, a.cbcdgu) = '5'            then '3'
                end intrgije,                                          -- 종별가산(자보)
           case when convert(char, a.cbcdgu) = '1'            then '2'
                when convert(char, a.cbcdgu) in ('2','3','4') then '1'
                when convert(char, a.cbcdgu) = '5'            then '3'
                end ingngije,             -- 종별가산(일반)
           convert(char, a.cbgbg1) insuinty,   -- 급여구분(보험)
           convert(char, a.cbgbg2) inaiinty,   -- 급여구분(보호)
           convert(char, a.cbgbg3) induinty,   -- 급여구분(산재)
           convert(char,a.cbgbg4) intrinty,   -- 급여구분(자보)
           convert(char, a.cbgbg5) ingninty,   -- 급여구분(일반)
           'S' recdtype,                       -- 묶음구분 /* 구룹수가 작업후 update */
           CASE Upper(a.cbjjgu) WHEN 'M' THEN 'M' ELSE null END subrecd,    -- 수가 sub 구분
           CASE (a.cbgbg1)
             WHEN '3' THEN 'N'
             ELSE
               CASE (a.cbhang)
                 WHEN '03' THEN
                   CASE (a.cbmook)
                     WHEN '1' THEN '1'
                     WHEN '2' THEN '2'
                     ELSE 'N'
                   END
                 WHEN '04' THEN
                   CASE (a.cbmook)
                     WHEN '1' THEN ''
                     WHEN '2' THEN ''
        WHEN '3' THEN ''
                     WHEN '4' THEN ''
                     ELSE 'N'
                   END
                 ELSE 'N'
               END
           END prestype,                     -- 조제료 구분
           '' distill,                  -- 용매구분
           0 baserat,                        -- 기본가산율
           0 nigrat,                         -- 야간가산율
           0 holrat,                         -- 공휴가산율
           0 babyrat, -- 신생아가산
           0 chirat,                         -- 소아가산
           0 oldrat,                         -- 노인가산
           0 childage,                       -- 소아나이
        /*   CASE Upper(a.cbjjgu) WHEN 'Y' THEN '1' WHEN 'M' THEN '2' ELSE '0' END spcappgn,  -- 정액, 정률 구분  20060201 */
           '0' spcappgn,  -- 정액, 정률 구분
           isnull(a.cbjgr1,0) inspcrat,  -- 지정 보험 진료율
           isnull(a.cbjgr2,0) aispcrat,  -- 지정 보호 진료율
           isnull(a.cbjgr3,0) duspcrat,  -- 지정 산재 진료율
           isnull(a.cbjgr4,0) trspcrat,  -- 지정 자보 진료율
           isnull(a.cbjgr5,0) gnspcrat,  -- 지정 일반 진료율
           convert(float, isnull(rtrim(a.cbjgm1),'0')) inspcamt,  -- 지정 보험 진료료
      convert(float, isnull(rtrim(a.cbjgm2),'0')) aispcamt,  -- 지정 보호 진료료
           convert(float, isnull(rtrim(a.cbjgm3),'0')) duspcamt,  -- 지정 산재 진료료
           convert(float, isnull(rtrim(a.cbjgm4),'0')) trspcamt,  -- 지정 자보 진료료
           convert(float, isnull(rtrim(a.cbjgm5),'0')) gnspcamt,  -- 지정 일반 진료료
           /* 기술료일때만 점수 나머지는 금액 */
           CASE a.cbjkgu WHEN 'Y' THEN convert(numeric(13,2),  isnull(a.cbjum1,0)) ELSE isnull(a.cbgm11,0) END inprice, -- 보험점수
           CASE a.cbjkgu WHEN 'Y' THEN convert(numeric(13,2),  isnull(a.cbjum2,0)) ELSE isnull(a.cbgm21,0) END aiprice, -- 보호점수
           CASE a.cbjkgu WHEN 'Y' THEN convert(numeric(13,2),  isnull(a.cbjum3,0)) ELSE isnull(a.cbgm31,0) END duprice, -- 산재점수
           CASE a.cbjkgu WHEN 'Y' THEN convert(numeric(13,2),  isnull(a.cbjum4,0)) ELSE isnull(a.cbgm41,0) END trprice, -- 자보점수
           CASE a.cbjkgu WHEN 'Y' THEN convert(numeric(13,2),  isnull(a.cbgm51,0)/60.7 ) ELSE isnull(a.cbgm51,0) END gnprice,   -- 일반점수  /* 20060201 */
           0 frprice,       -- 국제수가
           0 crprice,       -- 암검사수가
           0 inincfee,      -- 보험 증가금액(마취 확인)
           0 aiincfee,      -- 보호 증가금액(마취 확인)
           0 duincfee,      -- 산재 증가금액(마취 확인)
           0 trincfee,      -- 자보 증가금액(마취 확인)
           0 gnincfee,      -- 일반 증가금액
           0 icrmin,        -- 증가분(마취 확인)
           0 baseqty,       -- 기본수량(마취 확인)
           CASE (a.cbhang)
             WHEN '03' THEN
               CASE (a.cbmook)
                 WHEN '1' THEN '1'
                 WHEN '2' THEN '3'
                 ELSE ''
               END
             WHEN '04' THEN
        CASE (a.cbmook)
                 WHEN '1' THEN '1'
                 WHEN '2' THEN '1'
                 WHEN '3' THEN '1'
                 WHEN '4' THEN '1'
                 ELSE ''
               END
             WHEN '05' THEN '4'
      WHEN '06' THEN '7'
             WHEN '08' THEN '2'
             WHEN '09' THEN '6'
             WHEN '10' THEN '5'
             ELSE ''
           END inputtyp,       -- 입력구분
           '1' roundtyp,       -- 반올림구분(계산방법)
    '2' tranctyp,       -- 단수처리구분
           0 useday,           -- 외용약 기본일수
           '' indisptyp,       -- 필수약제구분
           '' useunit,         -- 사용단위
           '' appdcrat,        -- 감면율 적용구분
           CASE (a.cbpart)
             WHEN 'AA' THEN 'WO1'  -- 원무수가
             WHEN 'BO' THEN 'WO1'  --                                /* 위탁검사 코드는 처리 방안 정리 */
             WHEN 'FO' THEN 'DT1'  -- 식이
             WHEN 'GI' THEN 'WO1'  --                     /* 기공의뢰 data 없음 */
             WHEN 'JG' THEN 'PSY'  -- 정신료
             WHEN 'JO' THEN 'BP1'  -- 구강병리
             WHEN 'JU' THEN 'IJ1'  -- 주사
             WHEN 'KI' THEN 'WO1'  --                               /* 기타 코드는 처리 방안 정리 */
             WHEN 'LB' THEN 'BL1'  -- 임상검사
             WHEN 'MA' THEN 'AN1'  -- 마취
             WHEN 'ML' THEN 'PH1'  -- 이학
             WHEN 'OP' THEN 'OP1'  -- 수술                         /* 처치 및 수술 */
             WHEN 'TU' THEN 'DG1'  -- 투약
             WHEN 'XR' THEN 'BR1'  -- 방사선
             ELSE 'WO1'
           END sugagrp,            -- 수가분류
           '' limitcdo,            -- 제한규정(외래) 보험
           '' limitcdi,  -- 제한규정(입원) 보험
           '' hlimito,             -- 제한규정(외래) 보호
           '' hlimiti,             -- 제한규정(입원) 보호
           '' slimito,             -- 제한규정(외래) 산재
           '' slimiti,             -- 제한규정(입원) 산재
           '' jlimito,             -- 제한규정(외래) 자보
           '' jlimiti,             -- 제한규정(입원) 자보
           '' dentrtcd,            -- 치과처치대분류(사용않음)
           '' dentrscd,            -- 치과처치중분류(사용않음)
         '' bdcode,              -- 촬영부위(방사선만 해당)
           rtrim(a.cbbnnc) relasuga,   -- 본원코드(relasuga)
           '' canflag,   -- 암검사
           '' appgubn,   -- 수입약품
           '' itemcode,  -- 물품분류
           '' slipneed,  -- 처방물품코드
           '' docuapp1,  -- 첨부서류 1(EDI 있는것만)
           '' docuapp2,  -- 첨부서류 2(EDI 있는것만)
           '' facomcd,
           CASE a.cbjkgu WHEN 'Y' THEN convert(numeric(13,2), isnull(a.cbjum1,0)) ELSE isnull(a.cbgm11,0) END maprice,   -- 표준수가
    /*                                                                       */
    /*    2005.10.10 수정                                                    */
    /*       CASE (a.cbykgu)                    */
    /*         WHEN '2' THEN 'A'          -- 청구시 싱글                     */
    /*         ELSE                                                          */
    /*           CASE (a.cbcdgu)        */
    /*             WHEN '1' THEN '1'      -- 수가                            */
    /*             WHEN '2' THEN '1'                                         */
    /*             WHEN '3' THEN '3'      -- 약재                            */
    /*             WHEN '4' THEN '8'      -- 치료재료                        */
    /*             WHEN '5' THEN '1'                                         */
    /*             ELSE ''                                                   */
    /*       END                                                         */
    /*       END sugagubn,              -- 수가구분                          */
        CASE (a.cbcdgu)
              WHEN '1' THEN '1'      -- 수가
              WHEN '2' THEN '1'
              WHEN '3' THEN '3'      -- 약재
              WHEN '4' THEN '8'      -- 치료재료
              WHEN '5' THEN '1'
              ELSE ''
           END sugagubn,              -- 수가구분
           0 calcrat,                 --환산치(EDI 에서 걸리면 변경할 것)
           '0' injectcd,              -- 주사기부과
           0 injprice,                -- 예방접종
           CASE a.cbsagu WHEN 'Y' THEN 'Y' ELSE 'N' END medyn,    -- 진료처방가능여부
           CASE a.cbbugu WHEN '1' THEN 'Y' ELSE 'N' END wonordyn, -- 원외처방가능여부
           '' wonordres,                                          -- 사용하지 않음
           CASE a.cbjkgu WHEN 'Y' THEN 'Y' ELSE 'N' END jumsuyn,  -- 점수적용여부
           '' exceptcd,                                    -- 의약분업예외구분
           CASE (a.cburcd)
             WHEN 'F03' THEN 'Y'
             WHEN 'F09' THEN 'Y'
             WHEN 'G05' THEN 'Y'
             WHEN 'G06' THEN 'Y'
             WHEN 'G07' THEN 'Y'
             WHEN 'G08' THEN 'Y'
             WHEN 'G09' THEN 'Y'
             WHEN 'G10' THEN 'Y'
             WHEN 'G11' THEN 'Y'
             WHEN 'G12' THEN 'Y'
             WHEN 'G13' THEN 'Y'
             ELSE 'N'
           END sutkflag,              -- 수탁구분
           CASE (a.cburcd)
             WHEN 'F03' THEN '1001'
             WHEN 'F09' THEN '1001'
             WHEN 'G05' THEN '1001'
             WHEN 'G06' THEN '1001'
             WHEN 'G07' THEN '1001'
             WHEN 'G08' THEN '1001'
             WHEN 'G09' THEN '1001'
             WHEN 'G10' THEN '1001'
             WHEN 'G11' THEN '1001'
             WHEN 'G12' THEN '1001'
             WHEN 'G13' THEN '1001'
             ELSE ''
           END sutkcust,                -- 수탁기관기호
           '' efectcode,                  -- 약효군코드
           'SYSTEMS',
           getdate()
     FROM history_a a
    WHERE a.cbsuk1 = NULL
 
  OPEN cursor_history
 
  FETCH cursor_history INTO @sugacode, @krname, @engname, @matchcd, @fromdate, @todate, @krsuga, @statcd, @accucd, @largcd,
                            @middcd, @slargcd, @smiddcd, @jlargcd, @jmiddcd, @insugije, @inaigije, @indugije, @intrgije, @ingngije,
                            @insuinty,@inaiinty, @induinty, @intrinty, @ingninty, @recdtype, @subrecd, @prestype, @distill, @baserat,
                            @nigrat, @holrat, @babyrat, @chirat, @oldrat, @childage, @spcappgn, @inspcrat, @aispcrat, @duspcrat,
@trspcrat, @gnspcrat, @inspcamt, @aispcamt, @duspcamt, @trspcamt, @gnspcamt, @inprice, @aiprice, @duprice,
                            @trprice, @gnprice, @frprice, @crprice, @inincfee, @aiincfee, @duincfee, @trincfee, @gnincfee, @icrmin,
              @baseqty, @inputtyp, @roundtyp, @tranctyp, @useday, @indispty, @useunit, @appdcrat, @sugagrp, @limitcdo,
                            @limitcdi, @hlimito, @hlimiti, @slimito, @slimiti, @jlimito, @jlimiti, @dentrtcd, @dentrscd, @bdcode,
                        @relasuga, @canflag, @appgubn, @itemcode, @slipneed, @docuapp1, @docuapp2, @facomcd, @maprice, @sugagubn,                            @calcrat, @injectcd, @injprice, @meyn, @wonordyn, @wonordres, @jumsuyn, @exceptcd, @sutkflag, @sutkcust,
                            @efectcode, @editid, @editdate
 
  SELECT @icount = 0
 
  if @@sqlstatus != 0 begin
    select @icount = 0
    print "print 'Error at %1!'", @sugacode
    print 'go'
    print ''
 
    raiserror 20011 "Item not listed. 1st Error."
    return
  end
 
  WHILE (@@sqlstatus = 0) BEGIN
    INSERT INTO acsugamt_a(
                            sugacode, krname, engname, matchcd, fromdate, todate, krsuga, statcd, accucd, largcd,
                            middcd, slargcd, smiddcd, jlargcd, jmiddcd, insugije, inaigije, indugije, intrgije, ingngije,
                            insuinty, inaiinty, induinty, intrinty, ingninty, recdtype, subrecd, prestype, distill, baserat,
                            nigrat, holrat, babyrat, chirat, oldrat, childage, spcappgn, inspcrat, aispcrat, duspcrat,
                            trspcrat, gnspcrat, inspcamt, aispcamt, duspcamt, trspcamt, gnspcamt, inprice, aiprice, duprice,
                            trprice, gnprice, frprice, crprice, inincfee, aiincfee, duincfee, trincfee, gnincfee, icrmin,
                            baseqty, inputtyp, roundtyp, tranctyp, useday, indispty, useunit, appdcrat, sugagrp, limitcdo,
                            limitcdi, hlimito, hlimiti, slimito, slimiti, jlimito, jlimiti, dentrtcd, dentrscd, bdcode,
                            relasuga, canflag, appgubn, itemcode, slipneed, docuapp1, docuapp2, facomcd, maprice, sugagubn,
                            calcrat, injectcd, injprice, meyn, wonordyn, wonordres, jumsuyn, exceptcd, sutkflag, sutkcust,
                            efectcode, editid, editdate)
    VALUES(@sugacode, @krname, @engname, @matchcd, @fromdate, @todate, @krsuga, @statcd, @accucd, @largcd,
                            @middcd, @slargcd, @smiddcd, @jlargcd, @jmiddcd, @insugije, @inaigije, @indugije, @intrgije, @ingngije,
                            @insuinty, @inaiinty, @induinty, @intrinty, @ingninty, @recdtype, @subrecd, @prestype, @distill, @baserat,
          @nigrat, @holrat, @babyrat, @chirat, @oldrat, @childage, @spcappgn, @inspcrat, @aispcrat, @duspcrat,
                            @trspcrat, @gnspcrat, @inspcamt, @aispcamt, @duspcamt, @trspcamt, @gnspcamt, @inprice, @aiprice, @duprice,
                     @trprice, @gnprice, @frprice, @crprice, @inincfee, @aiincfee, @duincfee, @trincfee, @gnincfee, @icrmin,                            @baseqty, @inputtyp, @roundtyp, @tranctyp, @useday, @indispty, @useunit, @appdcrat, @sugagrp, @limitcdo,
                            @limitcdi, @hlimito, @hlimiti, @slimito, @slimiti, @jlimito, @jlimiti, @dentrtcd, @dentrscd, @bdcode,
                            @relasuga, @canflag, @appgubn, @itemcode, @slipneed, @docuapp1, @docuapp2, @facomcd, @maprice, @sugagubn,
                            @calcrat, @injectcd, @injprice, @meyn, @wonordyn, @wonordres, @jumsuyn, @exceptcd, @sutkflag, @sutkcust,
                            @efectcode, @editid, @editdate)
 
    FETCH cursor_history INTO @sugacode, @krname, @engname, @matchcd, @fromdate, @todate, @krsuga, @statcd, @accucd, @largcd,
                              @middcd, @slargcd, @smiddcd, @jlargcd, @jmiddcd, @insugije, @inaigije, @indugije, @intrgije, @ingngije,
                              @insuinty, @inaiinty, @induinty, @intrinty, @ingninty, @recdtype, @subrecd, @prestype, @distill, @baserat,
                              @nigrat, @holrat, @babyrat, @chirat, @oldrat, @childage, @spcappgn, @inspcrat, @aispcrat, @duspcrat,
          @trspcrat, @gnspcrat, @inspcamt, @aispcamt, @duspcamt, @trspcamt, @gnspcamt, @inprice, @aiprice, @duprice,
                              @trprice, @gnprice, @frprice, @crprice, @inincfee, @aiincfee, @duincfee, @trincfee, @gnincfee, @icrmin,
                            @baseqty, @inputtyp, @roundtyp, @tranctyp, @useday, @indispty, @useunit, @appdcrat, @sugagrp, @limitcdo,                              @limitcdi, @hlimito, @hlimiti, @slimito, @slimiti, @jlimito, @jlimiti, @dentrtcd, @dentrscd, @bdcode,
                              @relasuga, @canflag, @appgubn, @itemcode, @slipneed, @docuapp1, @docuapp2, @facomcd, @maprice, @sugagubn,
                              @calcrat, @injectcd, @injprice, @meyn, @wonordyn, @wonordres, @jumsuyn, @exceptcd, @sutkflag, @sutkcust,
                              @efectcode, @editid, @editdate
 
    SELECT @icount = @icount + 1
  END
 
  CLOSE cursor_history
  DEALLOCATE CURSOR cursor_history
 
  COMMIT
 
/* 수가구분이 group 일경우  수가 subrecd'A' */
/* 정액/정률                                 */
/* 가산1,2,3,4,5 update                      */
/* 일반지정발생가능코드 update               */
/* 종진실감액예외코드 update                 */
/* Facs 코드 update                          */
/* 위탁기관 update - 서울대학교 병원 자료    */
/* 진단서                                    */
/* 누적분류 update                           */
/* 수혈                                      */
/* 캐스트료                                  */
/* 병동간호 처치                             */
/* 1)투약및처방전료.... 1:내복약             */
/*                      2:외용약             */
/* 2)주사료                                  */
/* 3)점적주사                                */
/* 치과병원에서 사용하는처치,수술 코드      */
/* 행위코드(acticd)                          */
 
END

