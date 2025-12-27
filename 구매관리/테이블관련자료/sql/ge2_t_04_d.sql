#################################################################################
###  Server Name : ge2_t_04
###  Description : 
###  RPC List    : 
###  Remark      : 
###  DATE        : 1999.03.18
###  AUTHOR      : 김 홍찬 
#################################################################################

#################################################################################
#| 	RPC Name	: ges_sel_GESSSMNT
#|	Description	: 전표번호의 순번을 구한다.
#|	Relational Table: GESSSMNT
#################################################################################
ges_sel_GESSSMNT:
select 
       [int] (nvl(MAX(SEQ), 0) + 1) nextSEQ
from   
       GESSSNMT
where  
       SLP_CLS = $SLP_CLS[char]
   and DEPT_CD = $DEPT_CD[char]
   and YR      = $YR[char]
;

#+------------------------------------------------------------------------------+
#|	RPC Name	: ges_ins_GESSSMNT
#|	Description	: 전표번호의 순번을 추가한다.
#|	Relational Table: GESSSMNT
#+------------------------------------------------------------------------------+
ges_ins_GESSSMNT:
insert into GESSSNMT(SLP_CLS,
                     DEPT_CD,
                     YR,
                     SEQ)
              values($SLP_CLS[char],
                     $DEPT_CD[char],
                     $YR[char],
                     $SEQ[int])
; 

#+------------------------------------------------------------------------------+
#|	RPC Name	: ges_upd_GESSSMNT
#|	Description	: 전표번호의 순번을 수정한다.
#|	Relational Table: GESSSMNT
#+------------------------------------------------------------------------------+
ges_upd_GESSSMNT:
update GESSSNMT
   set SEQ     = $SEQ[int]
where  
       SLP_CLS = $SLP_CLS[char]
   and DEPT_CD = $DEPT_CD[char]
   and YR      = $YR[char]
;

#################################################################################
#|	RPC name : geu_ins_GEUSDOCT
#|	Description :사용부서불출공통 추가한다.
#|	Relational Table :GEUSDOCT  GE6104T0.pas GE5204T0.pas
#################################################################################
geu_ins_GEUSDOCT:
insert into GEUSDOCT(TOUT_CLS,
                     DEPT_CD,
                     YR,
                     SEQ,
                     RECE_DEPT_CD,
                     SUB_DOC_NO,
                     TOUT_DTE,
                     BACK_YN,
                     MTR_CNT,
                     ID,
                     USER_DATE)
              values($TOUT_CLS[char],
                     $DEPT_CD[char],
                     $YR[char],
                     $SEQ[int],
                     $RECE_DEPT_CD[char],
                     $SUB_DOC_NO[char],
                     $TOUT_DTE[char],
                     $BACK_YN[char],
                     $MTR_CNT[double],
                     $ID[char],
                     $USER_DATE[char])
;

#+------------------------------------------------------------------------------+
#|	RPC name : geu_upd_GEUSDOCT
#|	Description :사용부서불출공통 edit한다.
#|	Relational Table :GEUSDOCT  GE5204T0.pas
#+------------------------------------------------------------------------------+
geu_upd_GEUSDOCT:
update	GEUSDOCT
set	TOUT_DTE    = $TOUT_DTE[char],
	MTR_CNT     = $MTR_CNT[int]
where
	TOUT_CLS    = $TOUT_CLS[char]
    and	DEPT_CD     = $DEPT_CD[char]
    and	YR          = $YR[char]
    and	SEQ         = $SEQ[int]
;

#+------------------------------------------------------------------------------+
#|	RPC name : geu_del_GEUSDOCT
#|	Description :사용부서불출공통 delete한다.
#|	Relational Table :GEUSDOCT  GE5204T0.pas
#+------------------------------------------------------------------------------+
geu_del_GEUSDOCT:
delete	GEUSDOCT
where
	TOUT_CLS = $TOUT_CLS[char]
    and DEPT_CD  = $DEPT_CD[char]
    and YR       = $YR[char]
    and SEQ      = $SEQ[int]
;

#################################################################################
#|	RPC name : geu_ins_GEUSDODT
#|	Description :사용부서불출명세 추가한다.
#|	Relational Table :GEUSDODT  GE6104T0.pas GE5204T0.pas
#################################################################################
geu_ins_GEUSDODT:
insert into GEUSDODT(TOUT_CLS,
                     DEPT_CD,
                     YR,
                     SEQ,
                     LINE_NO,
                     ASSET_CLS,
                     MTR_CD,
                     MTR_SUBCD,
                     QTY,
                     DMD_QTY)
              values($TOUT_CLS[char],
                     $DEPT_CD[char],
                     $YR[char],
                     $SEQ[int],
                     $LINE_NO[int],
                     $ASSET_CLS[char],
                     $MTR_CD[char],
                     $MTR_SUBCD[char],
                     $QTY[double],
                     $DMD_QTY[double])
;

#+------------------------------------------------------------------------------+
#|	RPC name : geu_upd_GEUSDODT
#|	Description :사용부서불출명세 edit한다.
#|	Relational Table :GEUSDODT  GE5204T0.pas
#+------------------------------------------------------------------------------+
geu_upd_GEUSDODT:
update	GEUSDODT
set	QTY       = $QTY[double],
	DMD_QTY   = $DMD_QTY[double]
where
	TOUT_CLS  = $TOUT_CLS[char]
    and DEPT_CD   = $DEPT_CD[char]
    and YR        = $YR[char]
    and SEQ       = $SEQ[int]
    and ASSET_CLS = $ASSET_CLS[char]
    and MTR_CD    = $MTR_CD[char]
    and MTR_SUBCD = $MTR_SUBCD[char]
;

#+------------------------------------------------------------------------------+
#|	RPC name : geu_del_GEUSDODT
#|	Description :사용부서불출명세 delete한다.
#|	Relational Table :GEUSDODT  GE5204T0.pas
#+------------------------------------------------------------------------------+
geu_del_GEUSDODT:
delete	GEUSDODT
where
	TOUT_CLS  = $TOUT_CLS[char]
    and DEPT_CD   = $DEPT_CD[char]
    and YR        = $YR[char]
    and SEQ       = $SEQ[int]
    and ASSET_CLS = $ASSET_CLS[char]
    and MTR_CD    = $MTR_CD[char]
    and MTR_SUBCD = $MTR_SUBCD[char]
;

#+------------------------------------------------------------------------------+
#|	RPC name : geu_upd_GEUSDSTT_04
#|	Description :사용부서재고물품 수정한다.
#|	Relational Table :GEUSDSTT  GE5204T0.pas
#+------------------------------------------------------------------------------+
geu_upd_GEUSDSTT_04:
update GEUSDSTT
   set CURR_STCK_QTY = CURR_STCK_QTY - $CURR_STCK_QTY[float],
       FST_TOUT_DTE  = $FST_TOUT_DTE[char]
 where 
       USE_DEPT_CD   = $USE_DEPT_CD[char]
   and MANA_DEPT_CD  = $MANA_DEPT_CD[char]
   and ASSET_CLS     = $ASSET_CLS[char]
   and MTR_CD        = $MTR_CD[char]
   and MTR_SUBCD     = $MTR_SUBCD[char]
;

#+------------------------------------------------------------------------------+
#|	RPC name : geu_ins_GEUSDSTT
#|	Description :사용부서재고물품 INSERT한다.
#|	Relational Table :GEUSDSTT  GE5202T0.pas
#+------------------------------------------------------------------------------+
geu_ins_GEUSDSTT:
insert into GEUSDSTT(USE_DEPT_CD,
		     MANA_DEPT_CD,
		     ASSET_CLS,
		     MTR_CD,
		     MTR_SUBCD,
		     CURR_STCK_QTY,
		     FST_TOUT_DTE,
		     SOME_STCK)
	      values($USE_DEPT_CD[char],
		     $MANA_DEPT_CD[char],
		     $ASSET_CLS[char],
		     $MTR_CD[char],
		     $MTR_SUBCD[char],
		     $CURR_STCK_QTY[double],
		     $FST_TOUT_DTE[char],
		     $SOME_STCK[double])
;

#+------------------------------------------------------------------------------+
#|	RPC name : ger_upd_GEREQDET
#|	Description :청구물품명세 테이블을 edit한다.      
#|	Relational Table :GEREQDET  GE5102T0.pas
#|    and ASSET_CLS     = $ASSET_CLS[char]
#|    and MTR_CD        = $MTR_CD[char]
#|    and MTR_SUBCD     = $MTR_SUBCD[char]
#|   수정사항         : 2001-11-06이창남누적불출수량 오류로 기존로직 삭제
#|                     update	GEREQDET
#|                     set	TOUT_ACCU_QTY = nvl(TOUT_ACCU_QTY, 0) + $TOUT_ACCU_QTY[float],
#|                     	TOUT_END_CD   = $TOUT_END_CD[char]
#|                     where
#|                     	DMD_CLS       = $DMD_CLS[char]
#|                         and DEPT_CD       = $DEPT_CD[char]
#|                         and YR            = $YR[char]
#|                         and SEQ           = $SEQ[int]
#|                         and LINE_NO       = $LINE_NO[int]
#|                         and LINE_NO       = $LINE_NO[int]
#+------------------------------------------------------------------------------+
ger_upd_GEREQDET:
  update gereqdet   aa
     set ( TOUT_END_CD ,TOUT_ACCU_QTY) = 
                         ( select decode(aa.dmd_qty, nvl(sum(b.qty),0)  , 'Y','N')
                                 ,nvl(sum(b.qty),0)
                             from geusdoct a
                                 ,geusdodt b
                            where b.tout_cls   = a.tout_cls
                              and b.dept_cd    = a.dept_cd
	                      and b.yr         = a.yr
	                      and b.seq        = a.seq
	                      and b.asset_cls  = aa.asset_cls
	                      and b.mtr_cd     = aa.mtr_cd
	                      and b.mtr_subcd  = aa.mtr_subcd
	                      and a.sub_doc_no = aa.dmd_cls||rpad(aa.dept_cd,5,'-')||aa.yr||aa.seq 
                         group by a.sub_doc_no
                                 ,b.asset_cls
		                 ,b.mtr_cd
		                 ,b.mtr_subcd  )
   where dmd_cls = $dmd_cls[char]
     and dept_cd = $dept_cd[char]
     and yr      = $yr[char]
     and seq     = $seq[int] 	 
;

#+------------------------------------------------------------------------------+
#|	RPC name : gen_upd_GEUSDLDT
#|	Description :사용부서품목별월통계에 수정한다.
#|	Relational Table :GEUSDLDT  GE6104T0.pas GE5203T0.pas
#+------------------------------------------------------------------------------+
gen_upd_GEUSDLDT:
update GEUSDLDT
   set B_M_STCK_QTY       = nvl((B_M_STCK_QTY       + $QTY[double]), 0),
       PUTIN_SUM_QTY      = nvl((PUTIN_SUM_QTY      + $PUTIN_SUM_QTY[double]), 0),
       TOUT_SUM_QTY       = nvl((TOUT_SUM_QTY       + $TOUT_SUM_QTY[double]), 0),
       BACK_PUTIN_SUM_QTY = nvl((BACK_PUTIN_SUM_QTY + $BACK_PUTIN_SUM_QTY[double]), 0),
       BACK_POUT_SUM_QTY  = nvl((BACK_POUT_SUM_QTY  + $BACK_POUT_SUM_QTY[double]), 0),
       ADJ_SUM_QTY        = nvl((ADJ_SUM_QTY        + $ADJ_SUM_QTY[double]), 0),
       BAD_SUM_QTY        = nvl((BAD_SUM_QTY        + $BAD_SUM_QTY[double]), 0),
       OCS_SUM_QTY        = nvl((OCS_SUM_QTY        + $OCS_SUM_QTY[double]), 0)
 where 
       USE_DEPT_CD   = $USE_DEPT_CD[char]
   and MANA_DEPT_CD  = $MANA_DEPT_CD[char]
   and ASSET_CLS     = $ASSET_CLS[char]
   and MTR_CD        = $MTR_CD[char]
   and MTR_SUBCD     = $MTR_SUBCD[char]
   and DTE           = $DTE[char]
;

#+------------------------------------------------------------------------------+
#|	RPC name : gen_sel_GEUSDLDT
#|	Description :사용부서품목별월통계에 select한다.
#|	Relational Table :GEUSDLDT
#+------------------------------------------------------------------------------+
gen_sel_GEUSDLDT:
select
	[double] nvl(A.B_M_STCK_QTY, 0)
from
	GEUSDLDT A
where
	A.USE_DEPT_CD  = $USE_DEPT_CD[char]
    and A.MANA_DEPT_CD = $MANA_DEPT_CD[char]
    and A.ASSET_CLS    = $ASSET_CLS[char]
    and A.MTR_CD       = $MTR_CD[char]
    and A.MTR_SUBCD    = $MTR_SUBCD[char]
    and A.DTE          = 
		(select	max(B.DTE)
		 from	GEUSDLDT B
		 where
		 	B.USE_DEPT_CD  = A.USE_DEPT_CD
    		    and B.MANA_DEPT_CD = A.MANA_DEPT_CD
    		    and B.ASSET_CLS    = A.ASSET_CLS
    		    and B.MTR_CD       = A.MTR_CD
    		    and B.MTR_SUBCD    = A.MTR_SUBCD
    		    and B.DTE          <= $DTE[char]
    		)
;


#################################################################################
#|	RPC name : gen_ins_GEUSDLDT
#|	Description :사용부서품목별월통계에 추가한다.
#|	Relational Table :GEUSDLDT  GE6104T0.pas
#################################################################################
gen_ins_GEUSDLDT:
insert into GEUSDLDT(USE_DEPT_CD,
                     MANA_DEPT_CD,
                     ASSET_CLS,
                     MTR_CD,
                     MTR_SUBCD,
                     DTE,
                     B_M_STCK_QTY,
                     PUTIN_SUM_QTY,
                     TOUT_SUM_QTY,
                     BACK_PUTIN_SUM_QTY,
                     BACK_POUT_SUM_QTY,
                     ADJ_SUM_QTY,
                     BAD_SUM_QTY,
                     OCS_SUM_QTY)
              values($USE_DEPT_CD[char],
                     $MANA_DEPT_CD[char],
                     $ASSET_CLS[char],
                     $MTR_CD[char],
                     $MTR_SUBCD[char],
                     $DTE[char],
                     $B_M_STCK_QTY[double],
                     $PUTIN_SUM_QTY[double],
                     $TOUT_SUM_QTY[double],
                     $BACK_PUTIN_SUM_QTY[double],
                     $BACK_POUT_SUM_QTY[double],
                     $ADJ_SUM_QTY[double],
                     $BAD_SUM_QTY[double],
                     $OCS_SUM_QTY[double])
;


#+------------------------------------------------------------------------------+
#|	RPC name : gen_upd_GEUSDLDT_01
#|	Description :사용부서품목별월통계에 수정한다.
#|	Relational Table :GEUSDLDT  
#+------------------------------------------------------------------------------+
gen_upd_GEUSDLDT_01:
update GEUSDLDT
   set B_M_STCK_QTY  = nvl((B_M_STCK_QTY + $QTY[double]), 0)
 where 
       USE_DEPT_CD   = $USE_DEPT_CD[char]
   and MANA_DEPT_CD  = $MANA_DEPT_CD[char]
   and ASSET_CLS     = $ASSET_CLS[char]
   and MTR_CD        = $MTR_CD[char]
   and MTR_SUBCD     = $MTR_SUBCD[char]
   and DTE           > $DTE[char]
;

#################################################################################
###  RPC name : ger_upd_GEREQCMT
###  Description : 청구공통 edit 한다.
###  Relational Table :GEREQCMT
###  수정사항         : 2001-02-07  청구수량이 전부 불출되면 TOUT_END_CD를 'Y'로 수정
###                      set	TOUT_END_CD  = $TOUT_END_CD[char],
###                      그리고 $TOUT_END_CD[char]값은 무조건 ''로 들어온다. ge2_t_04.c에서 수정함.
###                     2001-07-26 불출완료여부설정 함수호출(ft_get_toutendcd)해서 처리
###                     2001-08-07 불출완료여부 설정 원상복귀 (왜? 청구에 대해서 한건이라도 불출하면 불출등록(1)에 나타나지 않도록
###                     2001-11-06이창남 2001-07-26일자 변경내용 부활 불출완료여부설정 
###                     (구) ,TOUT_END_CD  = $TOUT_END_CD[char] => 함수호출(ft_get_toutendcd)해서 처리 
#################################################################################
ger_upd_GEREQCMT:
update	GEREQCMT
set	TOUT_SUM_QTY = nvl(TOUT_SUM_QTY, 0) + $TOUT_SUM_QTY[double]       
       ,TOUT_END_CD  = ft_get_toutendcd('GE5', $DMD_CLS[char], $DEPT_CD[char], $YR[char], $SEQ[int])
where
	DMD_CLS      = $DMD_CLS[char]
    and DEPT_CD      = $DEPT_CD[char]
    and YR           = $YR[char]
    and SEQ          = $SEQ[int]
;

#################################################################################
###  RPC name : gee_ins_GEEMMICT
###  Description : 비상약품입고공통 insert한다.
###  Relational Table :GEEMMICT
#################################################################################
gee_ins_GEEMMICT:
insert into GEEMMICT(PUTIN_CLS,
		     DEPT_CD,
		     YR,
		     SEQ,
		     REQ_DEPT_CD,
		     SUB_DOC_NO,
		     PUTIN_DTE,
		     MTR_CNT,
		     ID,
		     USER_DATE)
	      values($PUTIN_CLS[char],
		     $DEPT_CD[char],
		     $YR[char],
		     $SEQ[int],
		     $REQ_DEPT_CD[char],
		     $SUB_DOC_NO[char],
		     $PUTIN_DTE[char],
		     $MTR_CNT[double],
		     $ID[char],
		     $USER_DATE[char])
;

#+------------------------------------------------------------------------------+
###  RPC name : gee_upd_GEEMMICT
###  Description : 비상약품입고공통 edit한다.
###  Relational Table :GEEMMICT
#+------------------------------------------------------------------------------+
gee_upd_GEEMMICT:
update	GEEMMICT
set	MTR_CNT = $MTR_CNT[double]
where
	PUTIN_CLS = $PUTIN_CLS[char]
    and DEPT_CD   = $DEPT_CD[char]
    and YR        = $YR[char]
    and SEQ       = $SEQ[int]
;

#+------------------------------------------------------------------------------+
###  RPC name : gee_del_GEEMMICT
###  Description : 비상약품입고공통 delete한다.
###  Relational Table :GEEMMICT
#+------------------------------------------------------------------------------+
gee_del_GEEMMICT:
delete	GEEMMICT
where
	PUTIN_CLS = $PUTIN_CLS[char]
    and DEPT_CD   = $DEPT_CD[char]
    and YR        = $YR[char]
    and SEQ       = $SEQ[int]
;

#################################################################################
###  RPC name : gee_ins_GEEMMIDT
###  Description : 비상약품입고명세 insert한다.
###  Relational Table :GEEMMIDT
#################################################################################
gee_ins_GEEMMIDT:
insert into GEEMMIDT(PUTIN_CLS,
		     DEPT_CD,
		     YR,
		     SEQ,
		     LINE_NO,
		     ASSET_CLS,
		     MTR_CD,
		     MTR_SUBCD,
		     QTY,
		     DMD_QTY)
	      values($PUTIN_CLS[char],
		     $DEPT_CD[char],
		     $YR[char],
		     $SEQ[int],
		     $LINE_NO[int],
		     $ASSET_CLS[char],
		     $MTR_CD[char],
		     $MTR_SUBCD[char],
		     $QTY[double],
		     $DMD_QTY[double])
;

#+------------------------------------------------------------------------------+
###  RPC name : gee_upd_GEEMMIDT
###  Description : 비상약품입고명세 edit한다.
###  Relational Table :GEEMMIDT
#+------------------------------------------------------------------------------+
gee_upd_GEEMMIDT:
update	GEEMMIDT
set	QTY = $QTY[double]
where
	PUTIN_CLS = $PUTIN_CLS[char]
    and DEPT_CD   = $DEPT_CD[char]
    and YR        = $YR[char]
    and SEQ       = $SEQ[int]
    and ASSET_CLS = $ASSET_CLS[char]
    and MTR_CD    = $MTR_CD[char]
    and MTR_SUBCD = $MTR_SUBCD[char]
;

#+------------------------------------------------------------------------------+
###  RPC name : gee_del_GEEMMIDT
###  Description : 비상약품입고명세 delete한다. 하나씩
###  Relational Table :GEEMMIDT
#+------------------------------------------------------------------------------+
gee_del_GEEMMIDT:
delete	GEEMMIDT
where
	PUTIN_CLS = $PUTIN_CLS[char]
    and DEPT_CD   = $DEPT_CD[char]
    and YR        = $YR[char]
    and SEQ       = $SEQ[int]
    and ASSET_CLS = $ASSET_CLS[char]
    and MTR_CD    = $MTR_CD[char]
    and MTR_SUBCD = $MTR_SUBCD[char]
;

#+------------------------------------------------------------------------------+
###  RPC name : gee_upd_GEEMMLDT
###  Description : 비상약품품목별월통계 edit한다.
###  Relational Table : GEEMMLDT
#+------------------------------------------------------------------------------+
gee_upd_GEEMMLDT:
update	GEEMMLDT
set	B_M_STCK_QTY  = B_M_STCK_QTY + $B_M_STCK_QTY[double],
	PUTIN_SUM_QTY = PUTIN_SUM_QTY + $PUTIN_SUM_QTY[double]
where
	USE_DEPT_CD = $USE_DEPT_CD[char]
    and WARD_CD     = $WARD_CD[char]
    and ASSET_CLS   = $ASSET_CLS[char]
    and MTR_CD      = $MTR_CD[char]
    and MTR_SUBCD   = $MTR_SUBCD[char]
    and DTE         = $DTE[char]
;

#+------------------------------------------------------------------------------+
###  RPC name    : gee_sel_GEEMMLDT
###  Description : 비상약품품목별월통계 select한다.
###  Relational  : GEEMMLDT
#+------------------------------------------------------------------------------+
gee_sel_GEEMMLDT:
SELECT 	[double] nvl(A.B_M_STCK_QTY, 0)
FROM	GEEMMLDT A
WHERE 	A.USE_DEPT_CD = $USE_DEPT_CD[char]
AND     A.WARD_CD     = $WARD_CD[char]
AND     A.ASSET_CLS   = $ASSET_CLS[char]
AND     A.MTR_CD      = $MTR_CD[char]
AND     A.MTR_SUBCD   = $MTR_SUBCD[char]
AND     A.DTE         = (SELECT  Max(DTE)
                         FROM    GEEMMLDT B
                         WHERE   B.USE_DEPT_CD  = A.USE_DEPT_CD
                         AND     B.WARD_CD      = A.WARD_CD
                         AND     B.ASSET_CLS    = A.ASSET_CLS
                         AND     B.MTR_CD       = A.MTR_CD
                         AND     B.MTR_SUBCD    = A.MTR_SUBCD
                         AND     B.DTE         <= $DTE[char]
                        )
;

#################################################################################
###  RPC name : gee_ins_GEEMMLDT
###  Description : 비상약품품목별월통계 insert한다.
###  Relational Table : GEEMMLDT
#################################################################################
gee_ins_GEEMMLDT:
insert into GEEMMLDT(USE_DEPT_CD,
		     WARD_CD,
		     ASSET_CLS,
		     MTR_CD,
		     MTR_SUBCD,
		     DTE,
		     B_M_STCK_QTY,
		     PUTIN_SUM_QTY)
	      values($USE_DEPT_CD[char],
		     $WARD_CD[char],
		     $ASSET_CLS[char],
		     $MTR_CD[char],
		     $MTR_SUBCD[char],
		     $DTE[char],
		     $B_M_STCK_QTY[double],
		     $PUTIN_SUM_QTY[double])
;

#+------------------------------------------------------------------------------+
###  RPC name : gee_upd_GEEMMLDT_01
###  Description : 비상약품품목별월통계 edit한다.
###  Relational Table : GEEMMLDT
#+------------------------------------------------------------------------------+
gee_upd_GEEMMLDT_01:
update	GEEMMLDT
set	B_M_STCK_QTY  = B_M_STCK_QTY + $B_M_STCK_QTY[double]
where
	USE_DEPT_CD = $USE_DEPT_CD[char]
    and WARD_CD     = $WARD_CD[char]
    and ASSET_CLS   = $ASSET_CLS[char]
    and MTR_CD      = $MTR_CD[char]
    and MTR_SUBCD   = $MTR_SUBCD[char]
    and DTE         > $DTE[char]
;

#+------------------------------------------------------------------------------+
###  RPC name : gee_upd_GEEMMSTT
###  Description : 비상약품재고물품 edit한다.
###  Relational Table :GEEMMSTT
#+------------------------------------------------------------------------------+
gee_upd_GEEMMSTT:
update	GEEMMSTT
set	CURR_STCK_QTY = CURR_STCK_QTY + $QTY[double]
where
	USE_DEPT_CD = $USE_DEPT_CD[char]
    and WARD_CD     = $WARD_CD[char]
    and ASSET_CLS   = $ASSET_CLS[char]
    and MTR_CD      = $MTR_CD[char]
    and MTR_SUBCD   = $MTR_SUBCD[char]
;

#################################################################################
###  RPC name : gee_ins_GEEMMSTT
###  Description : 비상약품재고물품 insert한다.
###  Relational Table :GEEMMSTT
#################################################################################
gee_ins_GEEMMSTT:
insert into GEEMMSTT(USE_DEPT_CD,
		     WARD_CD,
		     ASSET_CLS,
		     MTR_CD,
		     MTR_SUBCD,
		     CURR_STCK_QTY,
		     FST_PUTIN_DTE)
	      values($USE_DEPT_CD[char],
		     $WARD_CD[char],
		     $ASSET_CLS[char],
		     $MTR_CD[char],
		     $MTR_SUBCD[char],
		     $CURR_STCK_QTY[double],
		     $FST_PUTIN_DTE[char])
;

#+------------------------------------------------------------------------------+
#|	RPC name : geu_sel_GEUSDICT
#|	Description :사용부서입고공통 select한다.
#|	Relational Table :  GEUSDICT  GE5203T0.pas
#+------------------------------------------------------------------------------+
geu_sel_GEUSDICT:
select	
	[char]  PUTIN_CLS,
	[char]  DEPT_CD,
	[char]  YR,
	[int]   SEQ
from	
	GEUSDICT
where	
	SUB_DOC_NO = $SUB_DOC_NO[char]
;

#################################################################################
#|	RPC name : geu_ins_GEUSDICT
#|	Description :사용부서입고공통 추가한다.
#|	Relational Table :  GEUSDICT  GE6104T0.pas
#################################################################################
geu_ins_GEUSDICT:
insert into GEUSDICT(PUTIN_CLS,
                     DEPT_CD,
                     YR,
                     SEQ,
                     SEND_DEPT_CD,
                     SUB_DOC_NO,
                     PUTIN_DTE,
                     MTR_CNT,
                     SUBJECT_NO,
                     ID,
                     USER_DATE)
              values($PUTIN_CLS[char],
                     $DEPT_CD[char],
                     $YR[char],
                     $SEQ[int],
                     $SEND_DEPT_CD[char],
                     $SUB_DOC_NO[char],
                     $PUTIN_DTE[char],
                     $MTR_CNT[int],
                     $SUBJECT_NO[char],
                     $ID[char],
                     $USER_DATE[char])
;

#+------------------------------------------------------------------------------+
#|	RPC name : geu_upd_GEUSDICT
#|	Description :사용부서입고공통 edit한다.
#|	Relational Table :  GEUSDICT  GE5203T0.pas
#+------------------------------------------------------------------------------+
geu_upd_GEUSDICT:
update	GEUSDICT
set	MTR_CNT    = $MTR_CNT[int],
	PUTIN_DTE  = $PUTIN_DTE[char],
	SUBJECT_NO = $SUBJECT_NO[char]
where	PUTIN_CLS  = $PUTIN_CLS[char]
    and DEPT_CD    = $DEPT_CD[char]
    and YR         = $YR[char]
    and SEQ        = $SEQ[int]
;

#+------------------------------------------------------------------------------+
#|	RPC name : geu_del_GEUSDICT
#|	Description :사용부서입고공통 delete한다.
#|	Relational Table :  GEUSDICT  GE5203T0.pas
#+------------------------------------------------------------------------------+
geu_del_GEUSDICT:
delete	GEUSDICT
where
	PUTIN_CLS = $PUTIN_CLS[char]
    and DEPT_CD   = $DEPT_CD[char]
    and YR        = $YR[char]
    and SEQ       = $SEQ[int]
;

#################################################################################
#|	RPC name : geu_ins_GEUSDIDT
#|	Description :사용부서입고명세 추가한다.
#|	Relational Table :  GEUSDIDT  GE6104T0.pas
#################################################################################
geu_ins_GEUSDIDT:
insert into GEUSDIDT(PUTIN_CLS,
                     DEPT_CD,
                     YR,
                     SEQ,
                     LINE_NO,
                     ASSET_CLS,
                     MTR_CD,
                     MTR_SUBCD,
                     QTY,
                     DMD_QTY)
              values($PUTIN_CLS[char],
                     $DEPT_CD[char],
                     $YR[char],
                     $SEQ[int],
                     $LINE_NO[int],
                     $ASSET_CLS[char],
                     $MTR_CD[char],
                     $MTR_SUBCD[char],
                     $QTY[double],
                     $DMD_QTY[double])
;

#+------------------------------------------------------------------------------+
#|	RPC name : geu_upd_GEUSDIDT
#|	Description :사용부서입고공통 delete한다.
#|	Relational Table :  GEUSDIDT  GE5203T0.pas
#+------------------------------------------------------------------------------+
geu_upd_GEUSDIDT:
update	GEUSDIDT
set	QTY       = $QTY[double]
where	PUTIN_CLS = $PUTIN_CLS[char]
  and 	DEPT_CD   = $DEPT_CD[char]
  and 	YR        = $YR[char]
  and 	SEQ       = $SEQ[int]
  and 	ASSET_CLS = $ASSET_CLS[char]
  and 	MTR_CD    = $MTR_CD[char]
  and 	MTR_SUBCD = $MTR_SUBCD[char]
;

#+------------------------------------------------------------------------------+
#|	RPC name : geu_del_GEUSDIDT
#|	Description :사용부서입고공통 delete한다.
#|	Relational Table :  GEUSDIDT  GE5203T0.pas
#+------------------------------------------------------------------------------+
geu_del_GEUSDIDT:
delete	GEUSDIDT
where
	PUTIN_CLS = $PUTIN_CLS[char]
    and DEPT_CD   = $DEPT_CD[char]
    and YR        = $YR[char]
    and SEQ       = $SEQ[int]
    and ASSET_CLS = $ASSET_CLS[char]
    and MTR_CD    = $MTR_CD[char]
    and MTR_SUBCD = $MTR_SUBCD[char]
;

#+------------------------------------------------------------------------------+
#|	RPC name : geu_upd_GEUSDSTT_02
#|	Description :사용부서재고물품 수정한다.
#|	Relational Table :GEUSDSTT  GE5203T0.pas
#+------------------------------------------------------------------------------+
geu_upd_GEUSDSTT_02:
update GEUSDSTT
   set CURR_STCK_QTY = CURR_STCK_QTY + $QUAN[double],
       FST_PUTIN_DTE = $FST_PUTIN_DTE[char]
 where 
       USE_DEPT_CD   = $USE_DEPT_CD[char]
   and MANA_DEPT_CD  = $MANA_DEPT_CD[char]
   and ASSET_CLS     = $ASSET_CLS[char]
   and MTR_CD        = $MTR_CD[char]
   and MTR_SUBCD     = $MTR_SUBCD[char]
   and FST_PUTIN_DTE like $FST_DTE[char]
;

#+------------------------------------------------------------------------------+
#|	RPC name : geu_upd_GEUSDSTT_03
#|	Description :사용부서재고물품 수정한다.
#|	Relational Table :GEUSDSTT  GE5203T0.pas
#+------------------------------------------------------------------------------+
geu_upd_GEUSDSTT_03:
update GEUSDSTT
   set CURR_STCK_QTY = CURR_STCK_QTY + $QUAN[double]
 where 
       USE_DEPT_CD   = $USE_DEPT_CD[char]
   and MANA_DEPT_CD  = $MANA_DEPT_CD[char]
   and ASSET_CLS     = $ASSET_CLS[char]
   and MTR_CD        = $MTR_CD[char]
   and MTR_SUBCD     = $MTR_SUBCD[char]
;


#################################################################################
###  RPC name : geu_sel_GEUSDSTT03
###  Description :사용부서재고물품 테이블을 조회한다.      
###  Relational Table :GEUSDSTT
#################################################################################

geu_sel_GEUSDSTT03:

 select [char]	decode(nvl(CONV_QTY,'1'),0,1,nvl(CONV_QTY,'1')) CONV_QTY
   from
	GEUSDSTT
  Where USE_DEPT_CD  =$I_USE_DEPT_CD[char] 
   And  MANA_DEPT_CD =$I_MANA_DEPT_CD[char]
   And  ASSET_CLS    =$I_ASSET_CLS[char]   
   And  MTR_CD       =$I_MTR_CD[char]      
   And  MTR_SUBCD    =$I_MTR_SUBCD[char]
;


#################################################################################
###  RPC name : ges_sel_GEEMMICT
###  Description : 비상약품입고공통 insert한다.
###  Relational Table :GEEMMICT
#################################################################################
ges_sel_GEEMMICT: 
select 
     [char] YR,
     [char] SEQ
from GEEMMICT
where SUB_DOC_NO = $I_SUB_DOC_NO[char]
;
 