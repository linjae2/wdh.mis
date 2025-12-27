/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : vw_acipcalt_dcamt_back                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jan 13 2006 10:06AM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : vw_acipcalt_dcamt_back                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'vw_acipcalt_dcamt_back')
begin
    DROP procedure vw_acipcalt_dcamt_back
end
gocreate VIEW vw_acipcalt_dcamt_back (patno,admdate,execdate,pattype,typecd,accucd,dcmdrat,dcmdrat2,dcmdrat3,dcsporat,dcsporat2,dcsporat3,dcspmrat,dcjrat,dcjrat2,dcjrat3,dcjrat3cts,dcjrat3mri,addamt,spcprice,spcmamt) AS select patno,
       admdate,
  execdate,
       pattype,
       typecd,
       accucd,
       isnull(case instype when '1' then case accucd when '01' then addamt
                                              when '02' then addamt
                                              else 0 end
       else 0 end, 0) 'DCMDRAT',
       isnull(case instype when '2' then case accucd when '01' then addamt
                                              when '02' then addamt
                                              else 0 end
       else 0 end, 0) 'DCMDRAT2',
       isnull(case instype when '3' then case accucd when '01' then addamt
                                              when '02' then addamt
                                              else 0 end
       else 0 end, 0) 'DCMDRAT3',
       isnull(case instype when '1' then spcprice else 0 end, 0) 'DCSPORAT',
       isnull(case instype when '2' then spcprice else 0 end, 0) 'DCSPORAT2',
       isnull(case instype when '3' then spcprice else 0 end, 0) 'DCSPORAT3',
       isnull(spcmdcamt, 0) 'DCSPMRAT',
       isnull(case instype when '1' then case accucd when '01' then 0
                                              when '02' then 0
                                              else addamt end
       end, 0) 'DCJRAT',
       isnull(case instype when '2' then case accucd when '01' then 0
                                              when '02' then 0
                                              else addamt end
       end, 0) 'DCJRAT1',
       isnull(case instype when '3' then case sugacode when 'H506211' then addamt
                                                when 'H506212' then addamt
                                                when 'H506214' then addamt
                                                when 'H506215' then addamt
                                                when 'H506216' then addamt
                                                when 'H507531' then addamt
                                                when 'H507532' then addamt
                                                else 0 end
       end, 0) 'DCJRAT3',
       isnull(case instype when '3' then case accucd when '88' then addamt
                                              when '89' then addamt
                       else 0 end
       end, 0) 'DCJRAT3CTS',
       isnull(case instype when '4' then case accucd when '90' then addamt
                                              else 0 end
                             else case SubString(sugacode, 1, 4) when 'AB03' then addamt else 0 end
       end, 0) 'DCJRAT3MRI',
       addamt,
       spcprice,
       spcmamt
from acipcalt
where isnull(rejtyn, 'N') = 'N'
  and gijecode <> '1'

