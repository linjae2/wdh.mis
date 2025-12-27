/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : vw_acoepayt_sum_001                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Mar 29 2006  2:07PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : vw_acoepayt_sum_001                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'vw_acoepayt_sum_001')
begin
    DROP procedure vw_acoepayt_sum_001
end
go








create view vw_acoepayt_sum_001 as


select a.meddate,
       a.meddept,
       a.rcpid,
       b.deptname,


       a.patno,


       a.pattype,


       a.meddr,


       c.workdept,


       a.totamt,


a.spcamt,


       a.cardamt1,


       a.cashamt,


       a.changecd,


       a.rcpdate,


       a.rcpamt,


       a.misuamt,


       case a.changecd when '4' then


       a.rcpamt else 0


       end  rcpamt1,      --¹I¼oAO±Y





       case when a.changecd <> '4' then


       a.rcpamt else 0


       end  rcpamt2,      --Aø·a¼oAO


--==============================================================================================


       case when a.changecd <> '4' and left(a.pattype,1) = '5' and left(a.patno,1) <> 'S' then


           isnull(a.rcpamt,0) - (isnull(a.spcamt,0) - isnull(a.spcmisuamt,0) - isnull(a.spcmmisuamt,0))  else 0


       end rcpamt3,  --AI¹Y Aø·a¼oAO





      case when a.changecd <> '4' and left(pattype,1) = '1' and left(a.patno,1) <> 'S' then


           isnull(a.rcpamt,0) - (isnull(a.spcamt,0) - isnull(a.spcmisuamt,0) - isnull(a.spcmmisuamt,0))  else 0


       end rcpamt4,  --º¸Ce Aø·a¼oAO





       case when a.changecd <> '4' and left(pattype,1) = '2' and left(a.patno,1) <> 'S' then


           isnull(a.rcpamt,0) - (isnull(a.spcamt,0) - isnull(a.spcmisuamt,0) - isnull(a.spcmmisuamt,0))  else 0


       end rcpamt5,  --º¸E￡ Aø·a¼oAO





       case when a.changecd <> '4' and left(pattype,1) = '4' and left(a.patno,1) <> 'S' then


           isnull(a.rcpamt,0) - (isnull(a.spcamt,0) - isnull(a.spcmisuamt,0) - isnull(a.spcmmisuamt,0))  else 0


       end rcpamt6,  --AUº¸ Aø·a¼oAO





       case when a.changecd <> '4' and left(a.patno,1) = 'S' then


           isnull(a.rcpamt,0) - (isnull(a.spcamt,0) - isnull(a.spcmisuamt,0) - isnull(a.spcmmisuamt,0)) else 0


       end rcpamt7,  --¼oA¹ Aø·a¼oAO





       case when a.changecd <> '4' and left(a.patno,1) <> 'S' then


           isnull(a.spcamt,0) - isnull(a.spcmisuamt,0) else 0


       end rcpamt8,  --¼±AAAø·a ¼oAO





--==============================================================================================





       case when a.changecd = '4' and left(a.pattype,1) = '5' and left(a.patno,1) <> 'S' then


           isnull(a.misuamt,0) * -1  else 0


       end rcpamt9,  --AI¹Y ¹I¼oE¸AO





       case when a.changecd = '4' and left(pattype,1) = '1' and left(a.patno,1) <> 'S' then


            isnull(a.misuamt,0) * -1 else 0


       end rcpamt10,  --º¸Ce ¹I¼oE¸AO





       case when a.changecd = '4' and left(pattype,1) = '2' and left(a.patno,1) <> 'S' then


           isnull(a.misuamt,0) * -1 else 0


       end rcpamt11,  --º¸E￡ ¹I¼oE¸AO





       case when a.changecd = '4' and left(pattype,1) = '4' and left(a.patno,1) <> 'S' then


           isnull(a.misuamt,0) * -1 else 0


       end rcpamt12,  --AUº¸ ¹I¼oE¸AO





       case when a.changecd = '4' and left(a.patno,1) = 'S' then


           isnull(a.misuamt,0) * -1 else 0


       end rcpamt13,  --¼oA¹ ¹I¼oE¸AO





       case when a.changecd = '4' and left(a.patno,1) <> 'S' then


          (isnull(a.spcmisuamt,0) + isnull(a.spcmmisuamt,0)) * -1 else 0


       end rcpamt14,  --¼±AA ¹I¼oE¸AO





--==============================================================================================


       case when left(a.pattype,1) = '5' and left(a.patno,1) <> 'S' then


           a.misuamt else 0


       end rcpamt15,  --AI¹Y ¹I¼o¹ß≫y±Y





       case when left(a.pattype,1) = '1' and left(a.patno,1) <> 'S' then


           a.misuamt else 0


       end rcpamt16,  --º¸Ce ¹I¼o¹ß≫y±Y





       case when left(a.pattype,1) = '2' and left(a.patno,1) <> 'S' then


           a.misuamt else 0


       end rcpamt17,  --º¸E￡ ¹I¼o¹ß≫y±Y





       case when left(a.pattype,1) = '4' and left(a.patno,1) <> 'S' then


           a.misuamt else 0


       end rcpamt18,  --AUº¸ ¹I¼o¹ß≫y±Y





       case when left(a.patno,1) = 'S' then


           a.misuamt else 0


       end rcpamt19,  --¼oA¹ ¹I¼o¹ß≫y±Y





       case when left(a.patno,1) <> 'S' then


           isnull(a.spcmisuamt,0) + isnull(a.spcmmisuamt,0)  else 0


 end rcpamt20,  --¼±AA ¹I¼o¹ß≫y±Y


--==============================================================================================


       case when left(a.pattype,1) = '5' and left(a.patno,1) <> 'S' then


         a.totamt


  else 0


       end  spcamt1,   --AI¹Y AN±Y¾×





       case when left(a.pattype,1)= '5' and left(a.patno,1) <> 'S' then


         a.spcamt


       else 0


       end  spcamt2,   --AI¹Y ¼±AAAø·aºn





       casewhen left(a.pattype,1) = '5' and left(a.patno,1) = 'S' then


         a.totamt


         else 0


       end  spcamt3, --AI¹Y ¼oA¹±Y¾×





       case when left(a.pattype,1)= '5' and left(a.patno,1) <> 'S' then


         a.misuamt


       else 0


       end spcamt4,   --AI¹Y ¹I¼o±Y¾×





       case when left(a.pattype,1)= '1' and left(a.patno,1) <> 'S' then


         a.totamt


       else 0


       end  spcamt5,  --º¸Ce AN±Y¾×





      case when left(a.pattype,1)= '1' and left(a.patno,1) <> 'S' then


         a.spcamt


       else 0


       end  spcamt6,   --º¸Ce ¼±AAAø·aºn





       case when left(a.pattype,1)= '5' and left(a.patno,1) = 'S' then


       a.totamt


       else 0


       end  spcamt7,   --º¸Ce ¼oA¹ A¾ ±Y¾×





       case when left(a.pattype,1)= '2' and left(a.patno,1) <> 'S' then


         a.misuamt


       else 0


       end spcamt8,    --º¸E￡¹I¼o±Y¾×





       case when left(a.pattype,1)= '2' and left(a.patno,1) <> 'S' then


         a.totamt


       else 0


       end  spcamt9,   --º¸E￡ AN±Y¾×





       case when left(a.pattype,1)= '2' and left(a.patno,1) <> 'S' then


         a.spcamt


       else 0


       end  spcamt10,  --º¸E￡ ¼±AAAø·aºn





       case when left(a.pattype,1)= '2' and left(a.patno,1) = 'S' then


         a.totamt


       else 0


       end  spcamt11,   --º¸E￡ ¼oA¹ AN±Y¾×





       case when left(a.pattype,1)= '2' and left(a.patno,1) <> 'S' then


         a.misuamt


       else 0


       end spcamt12,    --º¸E￡ ¹I¼o±Y¾×





       case when left(a.pattype,1)= '4' and left(a.patno,1) <> 'S' then


         a.totamt


       else 0


       end  spcamt13,   --AUº¸ AN±Y¾×





       case when left(a.pattype,1)= '4' and left(a.patno,1) <> 'S' then


         a.spcamt


       else 0


       end  spcamt14,   --AUº¸ ¼±AAAø·aºn





       case when left(a.pattype,1)= '4' and left(a.patno,1) = 'S' then


         a.totamt


       else 0


       end  spcamt15,   --AUº¸ ¼oA¹±Y¾×





       case when left(a.pattype,1)= '4' and left(a.patno,1) <> 'S' then


         a.misuamt


       else 0


       end spcamt16,     --AUº¸ ¹I¼o±Y¾×





       a.reqamt,


       a.jangamt,


       a.requniamt,





       case left(a.pattype,1) when '5'


       then case left(a.patno,1) when 'S' then 0 else


         (isnull(a.reqamt,0)+isnull(a.jangamt,0)) end


       else 0 end insamt1, --AI¹Y ±Þ¿ⓒ AN±Y¾×





       case left(a.pattype,1) when '1'


       then case left(a.patno,1) when 'S' then 0 else


         (isnull(a.reqamt,0)+isnull(a.jangamt,0)) end


       else 0 end insamt2, --º¸Ce ±Þ¿ⓒ AN±Y¾×





       case left(a.pattype,1) when '2'


       then case left(a.patno,1) when 'S' then 0 else


        (isnull(a.reqamt,0)+isnull(a.jangamt,0)) end


        else 0 end insamt3, --º¸E￡ ±Þ¿ⓒ AN±Y¾×





       case left(a.pattype,1) when '4'


       then case left(a.patno,1) when 'S' then 0 else


        (isnull(a.reqamt,0)+isnull(a.jangamt,0)+isnull(a.requniamt,0)) end


       else 0 end insamt4, --AUº¸ ±Þ¿ⓒ AN±Y¾×





       case left(a.patno,1) when 'S'


       then (isnull(a.reqamt,0)+isnull(a.jangamt,0)) else 0 end insamt5, --¼oA¹ AN±Y¾×


       a.dcamt,


       a.spdcamt,


--=========================================================================================


       case left(a.pattype,1) when '5' then


         case left(a.patno,1) when 'S' then


         0 else isnull(a.dcamt,0)


         end


       else 0 end dcamt1, --AI¹Y COAI±Y¾×





       case left(a.pattype,1) when '1' then


         case left(a.patno,1) when 'S' then


          0 else isnull(a.dcamt,0)


         end


       else 0 end dcamt2, --º¸Ce COAI±Y¾×





       case left(a.pattype,1) when '2' then


         case left(a.patno,1) when 'S' then


         0 else isnull(a.dcamt,0)


         end


     else 0 end dcamt3,  --º¸E￡ COAI±Y¾×





       case left(a.pattype,1) when '4' then


         case left(a.patno,1) when 'S' then


         0 else isnull(a.dcamt,0)


         end


       else 0 end dcamt4,   --AUº¸ COAI±Y¾×





       case left(a.patno,1) when 'S' then


         0 else isnull(a.spdcamt,0) + isnull(a.spcmdcamt,0)


       end dcamt6,   --¼±AAAø·a COAI±Y¾×





       case left(a.patno,1) when 'S' then


         (isnull(a.dcamt,0) + isnull(a.spdcamt,0) + isnull(a.spcmdcamt,0)) else 0 end dcamt5,    --¼oA¹COAI±Y¾×


--================================================================================================================


       a.spcmdcamt,


a.spcmamt,


       a.spcmisuamt,


       a.spcmmisuamt


 from acoepayt a, codeptmt b, cousermt c


where a.meddept *= b.meddept


  and a.meddr *= c.userid


--  and a.meddate > dateadd(MM, -5, getdate())





