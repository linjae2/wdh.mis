#################################################################################
###  Server Name : ge2_t_07
###  Description : 
###  RPC List    : 
###  Remark      : 
###  DATE        : 1999.07.16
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
#|      RPC Name	: gee_ins_GEEMMOCT
#|	Description	: 
#|	Relational Table: GEEMMOCT
#################################################################################
gee_ins_GEEMMOCT:
insert into GEEMMOCT(TOUT_CLS,
                     DEPT_CD,
                     YR,
                     SEQ,
                     RECE_DEPT_CD,
                     TOUT_DTE,
                     BACK_RSN,
                     MTR_CNT,
                     ID,
                     USER_DATE)
              values($TOUT_CLS[char],
                     $DEPT_CD[char],
                     $YR[char],
                     $SEQ[int],
                     $RECE_DEPT_CD[char],
                     $TOUT_DTE[char],
                     $BACK_RSN[char],
                     $MTR_CNT[int],
                     $ID[char],
                     $USER_DATE[char])
;

#################################################################################
#|      RPC Name	: gee_del_GEEMMOCT
#|	Description	: 
#|	Relational Table: GEEMMOCT
#################################################################################
gee_del_GEEMMOCT:
delete	GEEMMOCT
where
	TOUT_CLS = $TOUT_CLS[char]
  and	DEPT_CD  = $DEPT_CD[char]
  and	YR       = $YR[char]
  and	SEQ      = $SEQ[int]
;

#################################################################################
#|      RPC Name	: gee_ins_GEEMMODT
#|	Description	: 
#|	Relational Table: GEEMMODT
#################################################################################
gee_ins_GEEMMODT:
insert into GEEMMODT(TOUT_CLS,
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

#################################################################################
#|      RPC Name	: gee_upd_GEEMMODT
#|	Description	: 
#|	Relational Table: GEEMMODT
#################################################################################
gee_upd_GEEMMODT:
update	GEEMMODT
   set	QTY = $QTY[double]
where
	TOUT_CLS  = $TOUT_CLS[char]
  and	DEPT_CD   = $DEPT_CD[char]
  and	YR        = $YR[char]
  and	SEQ       = $SEQ[int]
  and	ASSET_CLS = $ASSET_CLS[char]
  and	MTR_CD    = $MTR_CD[char]
  and	MTR_SUBCD = $MTR_SUBCD[char]
;

#################################################################################
#|      RPC Name	: gee_del_GEEMMODT_01
#|	Description	: 
#|	Relational Table: GEEMMODT
#################################################################################
gee_del_GEEMMODT_01:
delete	GEEMMODT
where
	TOUT_CLS  = $TOUT_CLS[char]
  and	DEPT_CD   = $DEPT_CD[char]
  and	YR        = $YR[char]
  and	SEQ       = $SEQ[int]
  and	ASSET_CLS = $ASSET_CLS[char]
  and	MTR_CD    = $MTR_CD[char]
  and	MTR_SUBCD = $MTR_SUBCD[char]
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
###  RPC name : gee_sel_GEEMMLDT
###  Description : 비상약품품목별월통계 select한다.
###  Relational Table : GEEMMLDT
#+------------------------------------------------------------------------------+
gee_sel_GEEMMLDT:
select
	[double] nvl(A.B_M_STCK_QTY, 0)
from
	GEEMMLDT A
where
	A.USE_DEPT_CD = $USE_DEPT_CD[char]
    and A.WARD_CD     = $WARD_CD[char]
    and A.ASSET_CLS   = $ASSET_CLS[char]
    and A.MTR_CD      = $MTR_CD[char]
    and A.MTR_SUBCD   = $MTR_SUBCD[char]
    and A.DTE         = 
		(select	max(DTE)
		 from	GEEMMLDT B
		 where
		 	B.USE_DEPT_CD = A.USE_DEPT_CD
		    and B.WARD_CD     = A.WARD_CD
		    and B.ASSET_CLS   = A.ASSET_CLS
    		    and B.MTR_CD      = A.MTR_CD
     	 	    and B.MTR_SUBCD   = A.MTR_SUBCD
                    and B.DTE         <= $DTE[char]
		)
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

