
create or replace function  ft_get_toutendcd( aDMD_CLS in varchar2      /*청구구분*/
                                             ,aDEPT_CD in varchar2      /*청구부서*/
                                             ,aYR      in varchar2      /*년도    */ 
                                             ,aSEQ     in varchar2)     /*일련번호*/
                                              return varchar2
as
  rTOUT_END_CD varchar2(1) := 'N';
begin

       /***************************************************************************
        함수명 :  ft_get_toutendcd
        인수   :  aDMD_CLS in varchar2      청구구분
                  ,aDEPT_CD in varchar2     청구부서
                  ,aYR      in varchar2     년도     
                  ,aSEQ     in varchar2)    일련번호
        리턴값 :  완료여부 ( Y/N)
        호출폼/서버 : ge1_t_03   관리부서 청구별불출관리
                      ge2_t_04   사용부서 청구별불출관리
                      ge2_t_02   사용부서 청구내역관리          
        ***************************************************************************/
        /***************************************************************************
          청구명세의 물품별로 불출명세와 비교하여 
                     물품청구량(a.dmd_qty) > 불출총량(d.qty)이면 불출미완료임.
         ***************************************************************************/
        select  decode(sign(sum(a.dmd_qty - nvl(d.qty, 0))), 1, 'N', 'Y')   rslt_qty
	  into  rTOUT_END_CD
          from  gereqdet  a
	       ,(select   c.sub_doc_no
	  	         , c.rece_dept_cd
	                 , d.asset_cls
			 , d.mtr_cd
			 , d.mtr_subcd
			 , sum(d.qty)  qty
	      	    from  gemdpoct  c
             	         ,gemdpodt  d
		   where  d.tout_cls  = c.tout_cls
		     and  d.dept_cd   = c.dept_cd
		     and  d.yr        = c.yr
		     and  d.seq       = c.seq
	        group by  c.sub_doc_no
		         ,c.rece_dept_cd
		         ,d.asset_cls
		         ,d.mtr_cd
		         ,d.mtr_subcd     )    d
         where  a.dmd_cls         = aDMD_CLS
           and  a.dept_cd         = aDEPT_CD
   	   and  a.yr              = aYR
	   and  a.seq             = aSEQ
	   and  d.sub_doc_no(+)   = a.dmd_cls || rpad(a.dept_cd,5,'-') || a.yr ||a.seq
	   and  d.asset_cls(+)    = a.asset_cls
	   and  d.mtr_cd(+)       = a.mtr_cd
	   and  d.mtr_subcd(+)    = a.mtr_subcd
	   and  d.rece_dept_cd(+) = a.dept_cd
      group by  a.dmd_cls
               ,a.dept_cd
	       ,a.yr
	       ,a.seq ;

      return (rTOUT_END_CD);
      
end  ft_get_toutendcd; 
/

