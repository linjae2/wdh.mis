/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : vw_caaccumt                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : May 15 2006  5:56PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : vw_caaccumt                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'vw_caaccumt')
begin
    DROP procedure vw_caaccumt
end
gocreate view vw_caaccumt (accucd, codename, sutkflag, statcd, sugagrp, grpcd, grpnm, todept)
as
    select '01','진찰료',        'N','00','00','01','진찰료','' union all
    select '02','예약진찰료',    'N','00','00','01','진찰료','' union all
    select '03','입원료',        'N','00','00','02','입원료','' union all
    select '04','중환실료',      'N','00','00','02','입원료','' union all
    select '05','신생아관리료',  'N','00','00','02','입원료','' union all
    select '06','기타입원료',    'N','00','00','02','입원료','' union all
    select '07','의학관리료',    'N','00','00','02','입원료','' union all
    select '08','병실차액',      'N','00','00','02','입원료','' union all
    select '09','투약및처방',    'N','00','00','03','투약및처방',''union all
    select '10','주사료',        'N','00','00','04','주사료','' union all
    select '11','예방접종',      'N','00','00','04','주사료','' union all
    select '12','마취료',        'N','00','00','05','마취료','' union all
    select '13','이학요법료',    'N','00','00','99','기타','' union all
    select '14','정신요법료',    'N','00','00','99','기타','' union all
    select '15','수술료',        'N','00','00','08','수술료','' union all
    select '16','분만료',        'N','00','00','08','수술료','' union all
    select '17','처치료',        'N','00','00','10','처치료','' union all
    select '18','수혈료',        'N','00','00','11','수혈료','' union all
    select '19','기브스료',      'N','00','00','12','기브스료','' union all
    select '20','재료대',        'N','34','00','13','처치재료대','' union all
    select '20','재료대',        'N','00','00','14','수술재료대','' union all
    select '21','일반검사료',    'Y','00','00','16','일반검사료','' union all
    select '21','일반검사료',    'N','00','00','16','일반검사료','' union all
    select '21','일반검사료',    'Y','00','BP','16','일반검사료','' union all
    select '21','일반검사료',    'N','00','BP','16','일반검사료','09' union all
    select '22','의과검사료',    'Y','00','00','15','의과검사료','' union all
    select '22','의과검사료',    'N','00','00','15','의과검사료','' union all
    select '22','의과검사료',    'Y','00','BP','15','의과검사료','' union all
    select '22','의과검사료',    'N','00','BP','15','의과검사료','09' union all
    select '23','핵의학검사료',  'N','00','00','17','핵의학검사료','' union all
    select '24','방사선진단',    'Y','00','00','18','방사선진단','' union all
    select '24','방사선진단',    'N','00','00','18','방사선진단','02' union all
    select '25','방사선치료',    'N','00','00','18','방사선치료','' union all
    select '26','CT진단료',      'Y','00','00','19','CT진단료','' union all
    select '26','CT진단료',      'N','00','00','19','CT진단료','02' union all
    select'27','MRI진단료',     'Y','00','00','20','MRI진단료','' union all
    select '27','MRI진단료',     'N','00','00','20','MRI진단료','02' union all
    select '28','초음파진단료',  'Y','00','00','18','방사선진단', '' union all
    select '28','초음파진단료',  'N','00','00','18','방사선진단', '02' union all
    select '29','식대',          'N','00','00','22','식대','' union all
    select '30','보조기',        'N','00','00','99','기타','' union all
    select '31','제증명료',      'N','00','00','24','제증명료','' union all
    select '32','전화료',        'N','00','00','99','기타','' union all
    select '33','이송료',        'N','00','00','99','기타','' union all
    select '34','영안실,안치료', 'N','00','00','99','기타','' union all
    select '35','보철료',        'N','00','00','26','보철료','' union all
    select '36','교정료',        'N','00','00','27','교정료','' union all
    select '99','기타',          'N','00','00','99','기타',''

