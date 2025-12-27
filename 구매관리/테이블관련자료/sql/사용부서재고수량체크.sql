
select  '일통계'
,MTR_CD
,DTE
,B_M_STCK_QTY
,PUTIN_SUM_QTY
,TOUT_SUM_QTY
,BACK_PUTIN_SUM_QTY
,BACK_POUT_SUM_QTY
,ADJ_SUM_QTY
,BAD_SUM_QTY
,OCS_SUM_QTY
from GEUSDLDT
where USE_DEPT_CD = '14AA'
and MTR_CD like rtrim(::MTR_CD) || '%'
union all
select '재고원장'
,MTR_CD
,'9999-99-99'
,CURR_STCK_QTY
,0
,0
,0
,0
,0
,0
,0
from GEUSDSTT
where USE_DEPT_CD = '14AA'
and MTR_CD like rtrim(::MTR_CD) || '%'
order by MTR_CD, DTE



