#################################################################################
###  Server Name : ge2_t_11
###  Description : 반납붚출관리
###  RPC List    : 
###  Remark      : 
###  DATE        : 1999.08.13
###  AUTHOR      : 김 홍찬 
#################################################################################

#################################################################################
#|	RPC Name	: ges_sel_GESSSMNT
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
#|	Relational Table :GEUSDOCT
#################################################################################
geu_ins_GEUSDOCT:
insert into GEUSDOCT(TOUT_CLS,
                     DEPT_CD,
                     YR,
                     SEQ,
                     RECE_DEPT_CD,
                     SUB_DOC_NO,
                     TOUT_DTE,
                     BACK_RSN,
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
                     $BACK_RSN[char],
                     $BACK_YN[char],
                     $MTR_CNT[double],
                     $ID[char],
                     $USER_DATE[char])
;

#+------------------------------------------------------------------------------+
#|	RPC name : geu_upd_GEUSDOCT
#|	Description :사용부서불출공통 edit한다.
#|	Relational Table :GEUSDOCT
#+------------------------------------------------------------------------------+
geu_upd_GEUSDOCT:
update	GEUSDOCT
set	MTR_CNT     = $MTR_CNT[int]
where
	TOUT_CLS    = $TOUT_CLS[char]
    and	DEPT_CD     = $DEPT_CD[char]
    and	YR          = $YR[char]
    and	SEQ         = $SEQ[int]
;

#+------------------------------------------------------------------------------+
#|	RPC name : geu_upd_GEUSDOCT_01
#|	Description :병동불출공통 edit한다.
#|	Relational Table :GEUSDOCT
#+------------------------------------------------------------------------------+
geu_upd_GEUSDOCT_01:
update	GEUSDOCT
set	BACK_YN	   = $BACK_YN_S[char],
        SUB_DOC_NO = $U_SUB_DOC_NO[char]
where
        SUB_DOC_NO = $SUB_DOC_NO[char]
    and TOUT_DTE between $DTE_F[char] and $DTE_T[char]
    and	BACK_YN  = $BACK_YN_W[char]
;

#+------------------------------------------------------------------------------+
#|	RPC name : geu_upd_GEUSDOCT_02
#|	Description :병동불출공통 edit한다.
#|	Relational Table :GEUSDOCT
#+------------------------------------------------------------------------------+
geu_upd_GEUSDOCT_02:
update	GEUSDOCT
set	BACK_YN	   = $BACK_YN_S[char],
        SUB_DOC_NO = $U_SUB_DOC_NO[char]
where
        TOUT_DTE between $DTE_F[char] and $DTE_T[char]
    and	BACK_YN  = $BACK_YN_W[char]
    and DEPT_CD in
		(select WARD_CD
		 from	GEEMDEPT
		 where
		 	EM_DEPT_CD = $DEPT_CD[char]
		)
;

#+------------------------------------------------------------------------------+
#|	RPC name : geu_del_GEUSDOCT
#|	Description :사용부서불출공통 delete한다.
#|	Relational Table :GEUSDOCT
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
#|	Relational Table :GEUSDODT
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
                     QTY)
              values($TOUT_CLS[char],
                     $DEPT_CD[char],
                     $YR[char],
                     $SEQ[int],
                     $LINE_NO[int],
                     $ASSET_CLS[char],
                     $MTR_CD[char],
                     $MTR_SUBCD[char],
                     $QTY[double])
;

#+------------------------------------------------------------------------------+
#|	RPC name : geu_upd_GEUSDODT
#|	Description :사용부서불출명세 edit한다.
#|	Relational Table :GEUSDODT
#+------------------------------------------------------------------------------+
geu_upd_GEUSDODT:
update	GEUSDODT
set	QTY       = $QTY[double]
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
#|	Relational Table :GEUSDODT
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

#################################################################################
#|	RPC name : geu_ins_GEUSDICT
#|	Description :사용부서입고공통 추가한다.
#|	Relational Table :
#################################################################################
geu_ins_GEUSDICT:
insert into GEUSDICT(PUTIN_CLS,
                     DEPT_CD,
                     YR,
                     SEQ,
                     SEND_DEPT_CD,
                     PUTIN_DTE,
                     MTR_CNT,
                     BACK_RSN,
                     ID,
                     USER_DATE)
              values($PUTIN_CLS[char],
                     $DEPT_CD[char],
                     $YR[char],
                     $SEQ[int],
                     $SEND_DEPT_CD[char],
                     $PUTIN_DTE[char],
                     $MTR_CNT[int],
                     $BACK_RSN[char],
                     $ID[char],
                     $USER_DATE[char])
;

#+------------------------------------------------------------------------------+
#|	RPC name : geu_upd_GEUSDICT
#|	Description :사용부서입고공통 edit한다.
#|	Relational Table :  GEUSDICT
#+------------------------------------------------------------------------------+
geu_upd_GEUSDICT:
update	GEUSDICT
set	MTR_CNT    = $MTR_CNT[int]
where	PUTIN_CLS  = $PUTIN_CLS[char]
    and DEPT_CD    = $DEPT_CD[char]
    and YR         = $YR[char]
    and SEQ        = $SEQ[int]
;

#+------------------------------------------------------------------------------+
#|	RPC name : geu_del_GEUSDICT
#|	Description :사용부서입고공통 delete한다.
#|	Relational Table :  GEUSDICT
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
#|	Relational Table :  GEUSDIDT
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
                     QTY)
              values($PUTIN_CLS[char],
                     $DEPT_CD[char],
                     $YR[char],
                     $SEQ[int],
                     $LINE_NO[int],
                     $ASSET_CLS[char],
                     $MTR_CD[char],
                     $MTR_SUBCD[char],
                     $QTY[double])
;

#+------------------------------------------------------------------------------+
#|	RPC name : geu_upd_GEUSDIDT
#|	Description :사용부서입고공통 edit한다.
#|	Relational Table :  GEUSDIDT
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
#|	Relational Table :  GEUSDIDT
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
#|	RPC name : geu_upd_GEUSDSTT
#|	Description :사용부서재고물품 수정한다.
#|	Relational Table :GEUSDSTT
#+------------------------------------------------------------------------------+
geu_upd_GEUSDSTT:
update GEUSDSTT
   set CURR_STCK_QTY = CURR_STCK_QTY + $QUAN[float]
 where 
       USE_DEPT_CD   = $I_USE_DEPT_CD[char]
   and ASSET_CLS     = $I_ASSET_CLS[char]
   and MTR_CD        = $I_MTR_CD[char]
   and MTR_SUBCD     = $I_MTR_SUBCD[char]
;

#+------------------------------------------------------------------------------+
#|	RPC name : gen_upd_GEUSDLDT
#|	Description :사용부서품목별월통계에 수정한다.
#|	Relational Table :GEUSDLDT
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
#|	Relational Table :GEUSDLDT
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
   set B_M_STCK_QTY  = B_M_STCK_QTY + $QTY[double]
 where 
       USE_DEPT_CD   = $USE_DEPT_CD[char]
   and MANA_DEPT_CD  = $MANA_DEPT_CD[char]
   and ASSET_CLS     = $ASSET_CLS[char]
   and MTR_CD        = $MTR_CD[char]
   and MTR_SUBCD     = $MTR_SUBCD[char]
   and DTE           > $DTE[char]
;

#+------------------------------------------------------------------------------+
#|	RPC name : ger_ins_GEREQDET
#|	Description :청구물품명세 테이블을 insert한다.      
#|	Relational Table :GEREQDET
#+------------------------------------------------------------------------------+
ger_ins_GEREQDET:
insert into GEREQDET(DMD_CLS,
		     DEPT_CD,
		     YR,
		     SEQ,
		     LINE_NO,
		     ASSET_CLS,
		     MTR_CD,
		     MTR_SUBCD,
		     DMD_QTY)
	      values($DMD_CLS[char],
		     $DEPT_CD[char],
		     $YR[char],
		     $SEQ[int],
		     $LINE_NO[int],
		     $ASSET_CLS[char],
		     $MTR_CD[char],
		     $MTR_SUBCD[char],
		     $DMD_QTY[double])
;

#+------------------------------------------------------------------------------+
#|	RPC name : ger_upd_GEREQDET_01
#|	Description :청구물품명세 테이블을 edit한다.      
#|	Relational Table :GEREQDET
#+------------------------------------------------------------------------------+
ger_upd_GEREQDET_01:
update	GEREQDET
set	DMD_QTY       = $DMD_QTY[double]
where
	DMD_CLS       = $DMD_CLS[char]
    and DEPT_CD       = $DEPT_CD[char]
    and YR            = $YR[char]
    and SEQ           = $SEQ[int]
    and ASSET_CLS     = $ASSET_CLS[char]
    and MTR_CD        = $MTR_CD[char]
    and MTR_SUBCD     = $MTR_SUBCD[char]
;

#+------------------------------------------------------------------------------+
#|	RPC name : ger_del_GEREQDET
#|	Description :청구물품명세 테이블을 one delete한다.      
#|	Relational Table :GEREQDET
#+------------------------------------------------------------------------------+
ger_del_GEREQDET:
delete	GEREQDET
where
	DMD_CLS   = $DMD_CLS[char]
    and DEPT_CD   = $DEPT_CD[char]
    and YR        = $YR[char]
    and SEQ       = $SEQ[int]
    and ASSET_CLS = $ASSET_CLS[char]
    and MTR_CD    = $MTR_CD[char]
    and MTR_SUBCD = $MTR_SUBCD[char]
;

#+------------------------------------------------------------------------------+
###  RPC name : ger_ins_GEREQCMT
###  Description : 청구공통 insert 한다.
###  Relational Table :GEREQCMT
#+------------------------------------------------------------------------------+
ger_ins_GEREQCMT:
insert into GEREQCMT(DMD_CLS,
		     DEPT_CD,
		     YR,
		     SEQ,
		     RECE_DEPT_CD,
		     DMD_DTE,
		     EM_CLS_CD,
		     MTR_CNT,
		     TOT_DEMND_QTY,
		     EMR_CLS,
		     ID,
		     USER_DATE)
	      values($DMD_CLS[char],
		     $DEPT_CD[char],
		     $YR[char],
		     $SEQ[int],
		     $RECE_DEPT_CD[char],
		     $DMD_DTE[char],
		     $EM_CLS_CD[char],
		     $MTR_CNT[double],
		     $TOT_DEMND_QTY[double],
		     $EMR_CLS[char],
		     $ID[char],
		     $USER_DATE[char])
;

#+------------------------------------------------------------------------------+
###  RPC name : ger_upd_GEREQCMT_01
###  Description : 청구공통 edit 한다.
###  Relational Table :GEREQCMT
#+------------------------------------------------------------------------------+
ger_upd_GEREQCMT_01:
update	GEREQCMT
set	MTR_CNT       = $MTR_CNT[double],
	TOT_DEMND_QTY = TOT_DEMND_QTY + $TOT_DEMND_QTY[double]
where
	DMD_CLS       = $DMD_CLS[char]
    and DEPT_CD       = $DEPT_CD[char]
    and YR            = $YR[char]
    and SEQ           = $SEQ[int]
;

#+------------------------------------------------------------------------------+
###  RPC name : ger_del_GEREQCMT
###  Description : 청구공통 delete 한다.
###  Relational Table :GEREQCMT
#+------------------------------------------------------------------------------+
ger_del_GEREQCMT:
delete	GEREQCMT
where
	DMD_CLS = $DMD_CLS[char]
    and DEPT_CD = $DEPT_CD[char]
    and YR      = $YR[char]
    and SEQ     = $SEQ[int]
;

