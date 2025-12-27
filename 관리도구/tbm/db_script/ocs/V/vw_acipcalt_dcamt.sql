/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : vw_acipcalt_dcamt                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Feb  8 2006  7:48PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : vw_acipcalt_dcamt                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'vw_acipcalt_dcamt')
begin
    DROP procedure vw_acipcalt_dcamt
end
gocreate VIEW vw_acipcalt_dcamt (patno,admdate,execdate,pattype,typecd,accucd,
dcmdrat,
dcmdrat2,
dcmdrat3,
dcspirat,
dcsporat,
dcsporat2,
dcsporat3,
dcspmrat,
dcjrat,dcjrat2,dcjrat3,dcjrat3cts,dcjrat3mri,addamt,spcprice,spcmamt,dcamt,spdcbase,spcmdcamt) AS select a.patno,
       a.admdate,
       a.execdate,
       a.pattype,
       a.typecd,
       a.accucd,
       round(((select ipownrat from capattyt where pattype = a.pattype and typecd = a.typecd and fromdate <= a.execdate and todate >= a.execdate) *
       isnull(case a.instype when '1' then case a.accucd when '01' then a.addamt
                                              when '02' then a.addamt
                                              else 0 end
       else 0 end,0))/100,0)  'DCMDRAT',
       isnull(case a.instype when '2' then case a.accucd when '01' then a.addamt
                                              when '02' then a.addamt
                                              else 0 end
       else 0 end, 0) 'DCMDRAT2',
       isnull(case a.instype when '3' then case a.accucd when '01' then a.addamt
                                              when '02' then a.addamt
                                              else 0 end
       else 0 end, 0) 'DCMDRAT3',
       case a.accucd when '01' then isnull(a.spcprice, 0)
                     when '02' then isnull(a.spcprice, 0)
                     else 0 end 'DCSPIRAT',
       case a.accucd when '01' then 0
                     when '02' then 0
                     else isnull(case a.instype when '1' then a.spcprice else 0 end, 0) end 'DCSPORAT',
       case a.accucd when '01' then 0
                     when '02' then 0
                     else isnull(case a.instype when '2' then a.spcprice else 0 end, 0) end 'DCSPORAT2',
       case a.accucd when '01' then 0
                     when '02' then 0
                     else isnull(case a.instype when '3' then a.spcprice else 0 end, 0) end 'DCSPORAT3',
       isnull(a.spcmamt, 0) 'DCSPMRAT',
       isnull(case a.instype when '1' then case a.accucd when '01' then 0
                                              when '02' then 0
                                              when '26' then round((a.addamt*(select opownrat from capattyt where pattype = a.pattype and typecd = a.typecd and fromdate <= a.execdate and todate >= a.execdate))/100,0)                                              when '27' then round((a.addamt*(select opownrat from capattyt where pattype = a.pattype and ty
pecd = a.typecd and fromdate <= a.execdate and todate >= a.execdate))/100,0)                                              else round((a.addamt*(select ipownrat from capattyt where pattype = a.pattype and typecd = a.typecd and fromdate <= a.execdate and todate >= a.execdate))/100,0) end
       end, 0) 'DCJRAT',
       isnull(case a.instype when '2' then case a.accucd when '01' then 0
                                              when '02' then 0
                                              else a.addamt end
       end, 0) 'DCJRAT1',
       isnull(case a.instype when '3' then case a.sugacode when 'H506211' then a.addamt
                                                when 'H506212' then a.addamt
      when 'H506214' then a.addamt
                                                when 'H506215' then a.addamt
                                                when 'H506216' then a.addamt
                                                when 'H507531' then a.addamt
                                                when 'H507532' then a.addamt
                                                else 0 end
       end, 0) 'DCJRAT3',
       isnull(case a.instype when '3' then case a.accucd when '26' then a.addamt
                                              when '28' then a.addamt
                                              else 0 end
       end, 0) 'DCJRAT3CTS',
       isnull(case a.instype when '4' then case a.accucd when '27' then a.addamt
                                              else 0 end
                             else case a.sugacode when 'B11B201' then a.addamt else 0 end
       end, 0) 'DCJRAT3MRI',
       a.addamt,
       a.spcprice,
       a.spcmamt,
       a.dcamt,
       a.spdcbase,
       a.spcmdcamt
from acipcalt a
where isnull(a.rejtyn, 'N') = 'N'
  and a.gijecode <> '1'



