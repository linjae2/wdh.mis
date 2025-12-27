unit ge0_t_01_c;

interface

uses SysUtils,
   Windows,
   Messages,
   Classes,
   Controls,
   Forms,
   ADODB,
   Dialogs,
   Variants;

(*구매요구 공통 테이블 수정(접수번호, 접수일자)*)
function upd_GEBRCMST(ACPTNO, ACPT_DTE, BUY_CLS, DEPT_CD, YR, SEQ: string): Integer;
(*구매요구 공통 테이블 수정(품의완료여부)*)
function upd_GEBRCMST01(CNSLT_END_CLS, BUY_CLS, DEPT_CD, YR, SEQ: string): Integer;
(*구매요구번호가 나누어서 품의 되기에 전체 완료 되었는지를 점검하여 구매요구 공통의 품의완료여부 설정*)
function upd_GEBRCMST02(BUY_CLS, DEPT_CD, YR, SEQ: string): Integer;
(*구매요구 명세 테이블 수정*)
function upd_GEBRDEST(CNSLT_SUM_QTY, CNSLT_END_CLS, CNSLT_NO, BUY_CLS, BUY_DEPT_CD, BUY_YR, BUY_SEQ, ASSET_CLS, MTR_CD, MTR_SUBCD: string): Integer;
(*품의서 공통 테이블 수정*)
function upd_GECNSTCT(OCC_WRK_DTE, EXP_NM, PURPOSE, REM, CONT_WAY_CD, NAT_CLS, TOT_MONY, MTR_CNT, BUD_MONY_CD, ID, USER_DATE, CNSLT_CLS, DEPT_CD, YR, SEQ: string): Integer;
(*품의서 공통 테이블 수정*)
function upd_GECNSTCT01(CONT_END_CLS, CONT_MTR_CNT, CNSLT_CLS, DEPT_CD, YR, SEQ: string): Integer;
(*품의서 공통 테이블 삭제*)
function del_GECNSTCT(CNSLT_CLS, DEPT_CD, YR, SEQ: string): Integer;
(*품의서 명세 테이블 삭제*)
function del_GECNSTDT(CNSLT_CLS, DEPT_CD, YR, SEQ, LINE_NO: string): Integer;
(*계약번호수정-품의서 명세 , 입찰명세 테이블 *)
function upd_CONTNO(CONT_NO,
   C_CNSLT_CLS, C_DEPT_CD, C_YR, C_SEQ, ASSET_CLS, MTR_CD, MTR_SUBCD: string;
   SET_GEBIDDDT: Boolean;
   B_BID_CLS, B_DEPT_CD, B_YR, B_SEQ: string): Integer;
(*관리부서별 거래처 등록*)
function ins_GEMDVNDT(REQ_DEPT_CD, VENDOR_CD: string): Integer;
(*종전단가 정보 등록,수정*)
function ins_GEBFCSTT(ASSET_CLS, MTR_CD, MTR_SUBCD, CONT_DTE, CASE_UNT, CONV_QTY, VENDOR_CD,
   MAKER_CD, CONT_PRC, MGT_CLS, BUY_REQ_CLS, SDTE, EDTE: string): Integer;
(*종전단가 정보 삭제*)
function del_GEBFCSTT(ASSET_CLS, MTR_CD, MTR_SUBCD, CONT_DTE: string): Integer;
(*물품코드정보 테이블수정*)
function upd_GEMTCDIT(ASSET_CLS, MTR_CD, MTR_SUBCD, VENDOR_CD, MAKER_CD, PRC, CONT_DTE, CONT_EDTE, PRC_CONT_YN,
   C_MGT_DEPT, C_ACCT_CD, C_MTR_FRCT_CLS, C_DRUG_MGT_CLS, C_EDI_NO, C_INS_CLS,
   C_FEECD, C_SUGA_DTE, C_FRM_CLS, C_DRUG_CLS, C_VENDOR_CD, C_MAKER_CD, C_MTR_NM_KOR, C_MTR_NM_ENG2, C_MTR_NM_ENG1,
   C_SZ, C_UNT, C_CASE_UNT, C_CONV_QTY, C_DCMAL_YN, C_LST_PRC, C_LST_CONT_DTE, C_LAST_CONT_EDTE, C_PRC_CONT_YN,
   C_BUY_REQ_YN, C_INP_LIST_CD, C_SELF_PROD_CD, C_PUBL_EFT, C_SNUH_EFT, C_USE_DEPT_STCK_FLG, C_EQUIP_MGTNO,
   C_POSI_CD, C_CHK_YN, C_SUGA_CONF_FLAG, C_MGT_CLS, C_KIND, C_SAVE_CLS, C_REQ_PERS_NO, C_DRUG_GRP, C_CMT, C_AVG_USE,
   C_CUR_STCK, C_REG_DTE, C_DEL_YN, C_DEL_DTE, C_UPDT_DTE, C_UPDTPS: string): Integer;
(*단가계약명세 테이블 삭제*)
function del_GEUNCNDT(PRC_CONT_CLS, DEPT_CD, YR, SEQ, LINE_NO: string): Integer;
(*단가계약공통 테이블 수정*)
function upd_GEUNCNCT(CONT_DTE, VENDOR_CD, CONT_SDTE, CONT_EDTE, EXT_EDTE, CUR_UNT,
   CONT_MONY, EXP_NM, CONT_EVI_MONY, CASH_CD, REFUND_YN, CHRG, ETC_CORR, ID,
   USER_DATE, PRC_CONT_CLS, DEPT_CD, YR, SEQ: string): Integer;
(*단가계약공통 테이블 수정*)
function upd_GEUNCNCT01(CONT_MONY, MTR_CNT, EXP_NM, CONT_EVI_MONY, CHRG, ID, USER_DATE, PRC_CONT_CLS, DEPT_CD, YR, SEQ: string): Integer;
(*계약/납품지시 명세테이블 삭제*)
function del_GECDDETT(CONT_SEND_CD, DEPT_CD, YR, SEQ, LINE_NO: string): Integer;
(*계약/납품지시 공통 테이블 수정*)
function upd_GECDCMNT(CONT_DTE, VENDOR_CD, CONT_WAY_CD, CONT_SDTE, CONT_EDTE, CUR_UNT, CONT_MONY, MTR_CNT,
   EXP_NM, CONT_EVI_MONY, CASH_CD, REFUND_YN, CHRG, ID, USER_DATE, CONT_SEND_CD, DEPT_CD, YR, SEQ: string): Integer;
(*계약/납품지시  테이블 수정*)
function upd_GECDCMNT01(CONT_MONY, MTR_CNT, EXP_NM, CONT_EVI_MONY, CHRG, ID, USER_DATE, CONT_SEND_CD, DEPT_CD, YR, SEQ: string): Integer;

function ge0_t_01_030(BID_CLS: string;
   DEPT_CD: string;
   DEPT_CD_BAR: string;
   YR: string;
   NAT_CLS: string;
   WRK_DTE: string;
   INS_PER: string;
   TOT_MONY: string;
   CNSLT_NO: string;
   BUD_AGRE_NO: string;
   REM: string;
   ID: string;
   USER_DATE: string;
   D_COUNT: string;
   D_LINE_NO: Variant;
   D_SEQ_NO: Variant;
   D_ACCT_CD: Variant;
   D_BID_CLS_CD: Variant;
   D_BID_GRP_CD: Variant;
   D_ASSET_CLS: Variant;
   D_MTR_CD: Variant;
   D_MTR_SUBCD: Variant;
   D_MAKER_CD_1: Variant;
   D_INS_M1: Variant;
   D_MAKER_CD_2: Variant;
   D_INS_M2: Variant;
   D_MAKER_CD_3: Variant;
   D_INS_M3: Variant;
   D_MAKER_CD_4: Variant;
   D_INS_M4: Variant;
   D_MAKER_CD_5: Variant;
   D_INS_M5: Variant;
   D_INS_MONY: Variant;
   D_INS_BO: Variant;
   D_INS_PER: Variant;
   D_INS_S_MONY: Variant;
   D_BEF_PRC: Variant;
   D_SER_PRC: Variant;
   D_SER_RAT: Variant;
   D_MONY: Variant;
   D_REM: Variant;
   D_BUD_AGRE_NO: Variant;
   D_QTY: Variant;
   D_END_YN: Variant;
   D_INS_PRC: Variant;
   BID_NO: Variant;
   BUY_CLS: Variant;
   BUY_DEPT: Variant;
   B_YR: Variant;
   B_SEQ: Variant;
   CNSLT_CLS: Variant;
   C_YR: Variant;
   C_SEQ: Variant): LongInt;
function ge0_t_01_034(ROW_CNT: string;
   ROW_T_CNT: string;
   APP_VEN_NO: Variant;
   BID_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   NAT_CLS: string;
   APP_DTE: string;
   APP_EVI_MONY: Variant;
   APP_TOT_MONY: string;
   BID_SEQ: string;
   REM: string;
   CASH_CD: string;
   ID: string;
   USER_DATE: string;
   BID_CLS_CD: Variant;
   BID_GRP_CD: Variant;
   APP_MONY: Variant;
   APP_RAT: Variant;
   WIN_MIN_MONY: Variant;
   WIN_MONY: Variant;
   WIN_CLS_CD: Variant;
   MAKER_CD: Variant;
   INS_MONY: Variant;
   T_REM: Variant;
   StateFlag: Variant): LongInt;
function ge0_t_01_038(ROW_CNT: string;
   PROC_END_CD: string;
   PROC_END_DTE: string;
   ID: string;
   USER_DATE: string;
   WIN_VEN_CD: Variant;
   WIN_MONY: Variant;
   WIN_RAT: Variant;
   CHO_MAKER_CD: Variant;
   REM: Variant;
   NOWIN_CNT: Variant;
   MID_MAN_YN: Variant;
   END_YN: Variant;
   BID_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   BID_SEQ: string;
   LINE_NO: Variant;
   BID_CLS_CD: Variant;
   BID_GRP_CD: Variant;
   WIN_MIN_MONY: Variant;
   WIN_CLS_CD: Variant): LongInt;
function ge0_t_01_004(ROW_CNT: string;
   I_SLP_CLS: string;
   I_DEPT_CD: string;
   I_YR: string;
   I_SEQ: string;
   VA_REM_CD: Variant): LongInt;
function ge0_t_01_023(ACPTNO: string;
   ACPT_DTE: string;
   BUY_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   StateFlag: string;
   StateFlag1: string): LongInt;
function ge0_t_01_027(ROW_CNT: string;
   CASE_UNT: Variant;
   CONV_QTY: Variant;
   CNSLT_GRP: Variant;
   CONSULT_QTY: Variant;
   CNSLT_PRC: Variant;
   CNSLT_MONY: Variant;
   CNSLT_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   LINE_NO: Variant;
   StateFlag1: Variant;
   OCC_WRK_DTE: string;
   EXP_NM: string;
   PURPOSE: string;
   REM: string;
   CONT_WAY_CD: string;
   NAT_CLS: string;
   TOT_MONY: string;
   MTR_CNT: string;
   BUD_MONY_CD: string;
   ID: string;
   USER_DATE: string;
   BUY_CLS: Variant;
   BUY_DEPT_CD: Variant;
   BUY_YR: Variant;
   BUY_SEQ: Variant;
   CNSLT_SUM_QTY: Variant;
   CNSLT_END_CLS: Variant;
   CNSLT_NO: Variant;
   ASSET_CLS: Variant;
   MTR_CD: Variant;
   MTR_SUBCD: Variant): LongInt;
function ge0_t_01_042(ROW_CNT: string;
   CONT_DTE: string;
   CONT_OLD_DTE: string;
   VENDOR_CD: string;
   CONT_SDTE: string;
   CONT_EDTE: string;
   EXT_EDTE: string;
   CUR_UNT: string;
   CONT_MONY: string;
   EXP_NM: string;
   CONT_EVI_MONY: string;
   CASH_CD: string;
   REFUND_YN: string;
   CHRG: string;
   ETC_CORR: string;
   ID: string;
   USER_DATE: string;
   PRC_CONT_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   BUY_REQ_CLS: string;
   CONT_QTY: Variant;
   PRC: Variant;
   CONT_T_MONY: Variant;
   MAKER_CD: Variant;
   LINE_NO: Variant;
   CNSLT_GRP_CD: Variant;
   ASSET_CLS: Variant;
   MTR_CD: Variant;
   MTR_SUBCD: Variant;
   PRC_CONT_YN: Variant;
   C_CHA_DTETM: Variant;
   C_MGT_DEPT: Variant;
   C_ACCT_CD: Variant;
   C_MTR_FRCT_CLS: Variant;
   C_DRUG_MGT_CLS: Variant;
   C_EDI_NO: Variant;
   C_INS_CLS: Variant;
   C_FEECD: Variant;
   C_SUGA_DTE: Variant;
   C_FRM_CLS: Variant;
   C_DRUG_CLS: Variant;
   C_VENDOR_CD: Variant;
   C_MAKER_CD: Variant;
   C_MTR_NM_KOR: Variant;
   C_MTR_NM_ENG2: Variant;
   C_MTR_NM_ENG1: Variant;
   C_SZ: Variant;
   C_UNT: Variant;
   C_CASE_UNT: Variant;
   C_CONV_QTY: Variant;
   C_DCMAL_YN: Variant;
   C_LST_PRC: Variant;
   C_LST_CONT_DTE: Variant;
   C_LAST_CONT_EDTE: Variant;
   C_PRC_CONT_YN: Variant;
   C_BUY_REQ_YN: Variant;
   C_INP_LIST_CD: Variant;
   C_SELF_PROD_CD: Variant;
   C_PUBL_EFT: Variant;
   C_SNUH_EFT: Variant;
   C_USE_DEPT_STCK_FLG: Variant;
   C_EQUIP_MGTNO: Variant;
   C_POSI_CD: Variant;
   C_CHK_YN: Variant;
   C_SUGA_CONF_FLAG: Variant;
   C_MGT_CLS: Variant;
   C_KIND: Variant;
   C_SAVE_CLS: Variant;
   C_REQ_PERS_NO: Variant;
   C_DRUG_GRP: Variant;
   C_CMT: Variant;
   C_AVG_USE: Variant;
   C_CUR_STCK: Variant;
   C_REG_DTE: Variant;
   C_DEL_YN: Variant;
   C_DEL_DTE: Variant;
   C_UPDT_DTE: Variant;
   C_UPDTPS: Variant): LongInt;
function ge0_t_01_046(ROW_CNT: string;
   CONT_OLD_DTE: string;
   CONT_DTE: string;
   VENDOR_CD: string;
   CONT_WAY_CD: string;
   CONT_SDTE: string;
   CONT_EDTE: string;
   CUR_UNT: string;
   CONT_MONY: string;
   MTR_CNT: string;
   EXP_NM: string;
   CONT_EVI_MONY: string;
   CASH_CD: string;
   REFUND_YN: string;
   CHRG: string;
   ID: string;
   USER_DATE: string;
   CONT_SEND_CD: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   BUY_REQ_CLS: string;
   CONT_POINT_QTY: Variant;
   PRC: Variant;
   MONY: Variant;
   MAKER_CD: Variant;
   LINE_NO: Variant;
   CNSLT_GRP_CD: Variant;
   ASSET_CLS: Variant;
   MTR_CD: Variant;
   MTR_SUBCD: Variant;
   PRC_CONT_YN: Variant;
   C_CHA_DTETM: Variant;
   C_MGT_DEPT: Variant;
   C_ACCT_CD: Variant;
   C_MTR_FRCT_CLS: Variant;
   C_DRUG_MGT_CLS: Variant;
   C_EDI_NO: Variant;
   C_INS_CLS: Variant;
   C_FEECD: Variant;
   C_SUGA_DTE: Variant;
   C_FRM_CLS: Variant;
   C_DRUG_CLS: Variant;
   C_VENDOR_CD: Variant;
   C_MAKER_CD: Variant;
   C_MTR_NM_KOR: Variant;
   C_MTR_NM_ENG2: Variant;
   C_MTR_NM_ENG1: Variant;
   C_SZ: Variant;
   C_UNT: Variant;
   C_CASE_UNT: Variant;
   C_CONV_QTY: Variant;
   C_DCMAL_YN: Variant;
   C_LST_PRC: Variant;
   C_LST_CONT_DTE: Variant;
   C_LAST_CONT_EDTE: Variant;
   C_PRC_CONT_YN: Variant;
   C_BUY_REQ_YN: Variant;
   C_INP_LIST_CD: Variant;
   C_SELF_PROD_CD: Variant;
   C_PUBL_EFT: Variant;
   C_SNUH_EFT: Variant;
   C_USE_DEPT_STCK_FLG: Variant;
   C_EQUIP_MGTNO: Variant;
   C_POSI_CD: Variant;
   C_CHK_YN: Variant;
   C_SUGA_CONF_FLAG: Variant;
   C_MGT_CLS: Variant;
   C_KIND: Variant;
   C_SAVE_CLS: Variant;
   C_REQ_PERS_NO: Variant;
   C_DRUG_GRP: Variant;
   C_CMT: Variant;
   C_AVG_USE: Variant;
   C_CUR_STCK: Variant;
   C_REG_DTE: Variant;
   C_DEL_YN: Variant;
   C_DEL_DTE: Variant;
   C_UPDT_DTE: Variant;
   C_UPDTPS: Variant): LongInt;
function ge0_t_01_031(BID_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   D_LINE_NO: Variant;
   D_SEQ_NO: Variant;
   D_COUNT: Double;
   D_ASSET_CLS: Variant;
   D_MTR_CD: Variant;
   D_MTR_SUBCD: Variant;
   BID_NO: string;
   BUY_CLS: Variant;
   BUY_DEPT: Variant;
   B_YR: Variant;
   B_SEQ: Variant;
   CNSLT_CLS: Variant;
   C_YR: Variant;
   C_SEQ: Variant): LongInt;
function ge0_t_01_035(ROW_CNT: string;
   APP_VEN_NO: Variant;
   BID_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string): LongInt;
function ge0_t_01_001(ROW_CNT: string;
   I_SLP_CLS: string;
   I_DEPT_CD: string;
   I_YR: string;
   SLP_CLS: string;
   DEPT_CD: string;
   YR: string;
   CONT_NO: string;
   BMONY_SLPNO: string;
   BMONY_SLI_DTE: string;
   MAK_DTE: string;
   OG_MONY: string;
   AMOUNT: string;
   EXP_NM: string;
   CTNT: string;
   ACCT_CD: string;
   US_VEN_CD: string;
   US_VEN_EXP: string;
   US_VEN_NM: string;
   LC_DTE: string;
   LC_NO: string;
   BL_NO: string;
   SLP_CLS_CD: string;
   PUTIN_DTE: string;
   DELAY_DAYS: string;
   DELAY_MONY: string;
   SLP_SEQ_NO: string;
   SLP_BMONY_CD: string;
   ID: string;
   USER_DATE: string;
   VA_REM_CD: Variant;
   VA_OG_MONY: Variant;
   REM: Variant): LongInt;
function ge0_t_01_039(ORG_5: string;
   ROW_CNT: string;
   PRC_CONT_CLS: string;
   DEPT_CD: string;
   DEPT_CD_BAR: string;
   YR: string;
   SEQ: string;
   CONT_DTE: string;
   CNSLT_NO: string;
   REQ_DEPT_CD: string;
   VENDOR_CD: string;
   CONT_SDTE: string;
   CONT_EDTE: string;
   EXT_EDTE: string;
   CUR_UNT: string;
   CONT_MONY: string;
   MTR_CNT: string;
   EXP_NM: string;
   BID_NO: string;
   CONT_EVI_MONY: string;
   CASH_CD: string;
   REFUND_YN: string;
   CHRG: string;
   ETC_CORR: string;
   ID: string;
   USER_DATE: string;
   C_CNSLT_CLS: string;
   C_DEPT_CD: string;
   C_YR: string;
   C_SEQ: string;
   B_BID_CLS: string;
   B_DEPT_CD: string;
   B_YR: string;
   B_SEQ: string;
   CONT_END_CLS: string;
   CONT_MTR_CNT: string;
   BUY_REQ_CLS: string;
   LINE_NO: Variant;
   CNSLT_GRP_CD: Variant;
   CONT_WAY_CD: Variant;
   ASSET_CLS: Variant;
   MTR_CD: Variant;
   MTR_SUBCD: Variant;
   CASE_UNT: Variant;
   CONV_QTY: Variant;
   ACCT_CD: Variant;
   REQ_QTY: Variant;
   CONT_QTY: Variant;
   PRC: Variant;
   CONT_T_MONY: Variant;
   MAKER_CD: Variant;
   BUY_REQ_NO: Variant;
   PRC_CONT_YN: Variant;
   C_CHA_DTETM: Variant;
   C_MGT_DEPT: Variant;
   C_ACCT_CD: Variant;
   C_MTR_FRCT_CLS: Variant;
   C_DRUG_MGT_CLS: Variant;
   C_EDI_NO: Variant;
   C_INS_CLS: Variant;
   C_FEECD: Variant;
   C_SUGA_DTE: Variant;
   C_FRM_CLS: Variant;
   C_DRUG_CLS: Variant;
   C_VENDOR_CD: Variant;
   C_MAKER_CD: Variant;
   C_MTR_NM_KOR: Variant;
   C_MTR_NM_ENG2: Variant;
   C_MTR_NM_ENG1: Variant;
   C_SZ: Variant;
   C_UNT: Variant;
   C_CASE_UNT: Variant;
   C_CONV_QTY: Variant;
   C_DCMAL_YN: Variant;
   C_LST_PRC: Variant;
   C_LST_CONT_DTE: Variant;
   C_LAST_CONT_EDTE: Variant;
   C_PRC_CONT_YN: Variant;
   C_BUY_REQ_YN: Variant;
   C_INP_LIST_CD: Variant;
   C_SELF_PROD_CD: Variant;
   C_PUBL_EFT: Variant;
   C_SNUH_EFT: Variant;
   C_USE_DEPT_STCK_FLG: Variant;
   C_EQUIP_MGTNO: Variant;
   C_POSI_CD: Variant;
   C_CHK_YN: Variant;
   C_SUGA_CONF_FLAG: Variant;
   C_MGT_CLS: Variant;
   C_KIND: Variant;
   C_SAVE_CLS: Variant;
   C_REQ_PERS_NO: Variant;
   C_DRUG_GRP: Variant;
   C_CMT: Variant;
   C_AVG_USE: Variant;
   C_CUR_STCK: Variant;
   C_REG_DTE: Variant;
   C_DEL_YN: Variant;
   C_DEL_DTE: Variant;
   C_UPDT_DTE: Variant;
   C_UPDTPS: Variant): LongInt;
function ge0_t_01_024(ROW_CNT: string;
   CNSLT_CLS: string;
   DEPT_CD: string;
   DEPT_CD_BAR: string;
   YR: string;
   OCC_WRK_DTE: string;
   EXP_NM: string;
   PURPOSE: string;
   REM: string;
   BUY_REQ_CLS: string;
   CONT_WAY_CD: string;
   NAT_CLS: string;
   TOT_MONY: string;
   MTR_CNT: string;
   CONT_END_CLS: string;
   CNSLT_REG_CLS: string;
   CONT_MTR_CNT: string;
   BUY_REQ_DEPT: string;
   BUD_MONY_CD: string;
   ID: string;
   USER_DATE: string;
   LINE_NO: Variant;
   CNSLT_CLS_CD: Variant;
   CNSLT_GRP: Variant;
   ASSET_CLS: Variant;
   MTR_CD: Variant;
   MTR_SUBCD: Variant;
   CASE_UNT: Variant;
   CONV_QTY: Variant;
   CONSULT_QTY: Variant;
   CNSLT_PRC: Variant;
   CNSLT_MONY: Variant;
   BUY_REQ_NO: Variant;
   CONT_NO: Variant;
   ACPTNO: Variant;
   BUY_REQ_QTY: Variant;
   BID_NO: Variant;
   RE_CNSLT_YN: Variant;
   B_BID_NO: Variant;
   LOW_APP_MONY: Variant;
   StateFlag1: Variant;
   BUY_CLS: Variant;
   BUY_DEPT_CD: Variant;
   BUY_YR: Variant;
   BUY_SEQ: Variant;
   CNSLT_SUM_QTY: Variant;
   CNSLT_END_CLS: Variant;
   CNSLT_NO: Variant): LongInt;

function ge0_t_01_024Append(ROW_CNT: string;
   CNSLT_CLS: string;
   DEPT_CD: string;
   DEPT_CD_BAR: string;
   YR: string;
   SEQ: string;
   OCC_WRK_DTE: string;
   EXP_NM: string;
   PURPOSE: string;
   REM: string;
   BUY_REQ_CLS: string;
   CONT_WAY_CD: string;
   NAT_CLS: string;
   TOT_MONY: string;
   MTR_CNT: string;
   CONT_END_CLS: string;
   CNSLT_REG_CLS: string;
   CONT_MTR_CNT: string;
   BUY_REQ_DEPT: string;
   BUD_MONY_CD: string;
   ID: string;
   USER_DATE: string;
   LINE_NO: Variant;
   CNSLT_CLS_CD: Variant;
   CNSLT_GRP: Variant;
   ASSET_CLS: Variant;
   MTR_CD: Variant;
   MTR_SUBCD: Variant;
   CASE_UNT: Variant;
   CONV_QTY: Variant;
   CONSULT_QTY: Variant;
   CNSLT_PRC: Variant;
   CNSLT_MONY: Variant;
   BUY_REQ_NO: Variant;
   CONT_NO: Variant;
   ACPTNO: Variant;
   BUY_REQ_QTY: Variant;
   BID_NO: Variant;
   RE_CNSLT_YN: Variant;
   B_BID_NO: Variant;
   LOW_APP_MONY: Variant;
   StateFlag1: Variant;
   StateFlag2: Variant;
   BUY_CLS: Variant;
   BUY_DEPT_CD: Variant;
   BUY_YR: Variant;
   BUY_SEQ: Variant;
   CNSLT_SUM_QTY: Variant;
   CNSLT_END_CLS: Variant;
   CNSLT_NO: Variant): LongInt;

function ge0_t_01_043(ORG_5: string;
   ROW_CNT: string;
   CONT_SEND_CD: string;
   DEPT_CD: string;
   DEPT_CD_BAR: string;
   YR: string;
   SEQ: string;
   REQ_DEPT_CD: string;
   CNSLT_NO: string;
   BID_NO: string;
   NAT_YN: string;
   CONT_DTE: string;
   VENDOR_CD: string;
   CONT_WAY_CD: string;
   CONT_SDTE: string;
   CONT_EDTE: string;
   CUR_UNT: string;
   CONT_MONY: string;
   MTR_CNT: string;
   EXP_NM: string;
   OCC_CD: string;
   SEND_END_CD: string;
   CONT_CLS: string;
   CONT_EVI_MONY: string;
   CASH_CD: string;
   REFUND_YN: string;
   CHRG: string;
   ID: string;
   USER_DATE: string;
   LINE_NO: Variant;
   CNSLT_GRP_CD: Variant;
   ASSET_CLS: Variant;
   MTR_CD: Variant;
   MTR_SUBCD: Variant;
   CASE_UNT: Variant;
   CONV_QTY: Variant;
   ACCT_CD: Variant;
   REQ_QTY: Variant;
   CONT_POINT_QTY: Variant;
   PRC: Variant;
   MONY: Variant;
   MAKER_CD: Variant;
   ACPTNO: Variant;
   FXASSET_MGTNO: Variant;
   C_CNSLT_CLS: string;
   C_DEPT_CD: string;
   C_YR: string;
   C_SEQ: string;
   B_BID_CLS: string;
   B_DEPT_CD: string;
   B_YR: string;
   B_SEQ: string;
   CONT_END_CLS: string;
   CONT_MTR_CNT: string;
   BUY_REQ_CLS: string;
   PRC_CONT_YN: Variant;
   C_CHA_DTETM: Variant;
   C_MGT_DEPT: Variant;
   C_ACCT_CD: Variant;
   C_MTR_FRCT_CLS: Variant;
   C_DRUG_MGT_CLS: Variant;
   C_EDI_NO: Variant;
   C_INS_CLS: Variant;
   C_FEECD: Variant;
   C_SUGA_DTE: Variant;
   C_FRM_CLS: Variant;
   C_DRUG_CLS: Variant;
   C_VENDOR_CD: Variant;
   C_MAKER_CD: Variant;
   C_MTR_NM_KOR: Variant;
   C_MTR_NM_ENG2: Variant;
   C_MTR_NM_ENG1: Variant;
   C_SZ: Variant;
   C_UNT: Variant;
   C_CASE_UNT: Variant;
   C_CONV_QTY: Variant;
   C_DCMAL_YN: Variant;
   C_LST_PRC: Variant;
   C_LST_CONT_DTE: Variant;
   C_LAST_CONT_EDTE: Variant;
   C_PRC_CONT_YN: Variant;
   C_BUY_REQ_YN: Variant;
   C_INP_LIST_CD: Variant;
   C_SELF_PROD_CD: Variant;
   C_PUBL_EFT: Variant;
   C_SNUH_EFT: Variant;
   C_USE_DEPT_STCK_FLG: Variant;
   C_EQUIP_MGTNO: Variant;
   C_POSI_CD: Variant;
   C_CHK_YN: Variant;
   C_SUGA_CONF_FLAG: Variant;
   C_MGT_CLS: Variant;
   C_KIND: Variant;
   C_SAVE_CLS: Variant;
   C_REQ_PERS_NO: Variant;
   C_DRUG_GRP: Variant;
   C_CMT: Variant;
   C_AVG_USE: Variant;
   C_CUR_STCK: Variant;
   C_REG_DTE: Variant;
   C_DEL_YN: Variant;
   C_DEL_DTE: Variant;
   C_UPDT_DTE: Variant;
   C_UPDTPS: Variant;
   BUD_AGRE_NO: string): LongInt;
function ge0_t_01_047(ROW_CNT: string;
   MTR_CD: Variant;
   BUY_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   LINE_NO: Variant): LongInt;
function ge0_t_01_032(D_COUNT: string;
   WRK_DTE: string;
   M_INS_PER: string;
   TOT_MONY: string;
   M_REM: string;
   ID: string;
   USER_DATE: string;
   SEQ_NO: Variant;
   BID_CLS_CD: Variant;
   BID_GRP_CD: Variant;
   MAKER_CD_1: Variant;
   INS_M1: Variant;
   MAKER_CD_2: Variant;
   INS_M2: Variant;
   MAKER_CD_3: Variant;
   INS_M3: Variant;
   MAKER_CD_4: Variant;
   INS_M4: Variant;
   MAKER_CD_5: Variant;
   INS_M5: Variant;
   INS_MONY: Variant;
   INS_BO: Variant;
   T_INS_PER: Variant;
   INS_S_MONY: Variant;
   BEF_PRC: Variant;
   SER_PRC: Variant;
   SER_RAT: Variant;
   MONY: Variant;
   T_REM: Variant;
   BID_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   LINE_NO: Variant;
   CNSLT_CLS: Variant;
   C_YR: Variant;
   C_SEQ: Variant;
   D_ASSET_CLS: Variant;
   D_MTR_CD: Variant;
   D_MTR_SUBCD: Variant;
   D_INS_PRC: Variant): LongInt;
function ge0_t_01_036(APP_VEN_NO: string;
   BID_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string): LongInt;
function ge0_t_01_002(ROW_CNT: string;
   I_SLP_CLS: string;
   I_DEPT_CD: string;
   I_YR: string;
   I_SEQ: string;
   CONT_NO: string;
   BMONY_SLPNO: string;
   BMONY_SLI_DTE: string;
   MAK_DTE: string;
   OG_MONY: string;
   AMOUNT: string;
   EXP_NM: string;
   CTNT: string;
   ACCT_CD: string;
   US_VEN_CD: string;
   US_VEN_EXP: string;
   US_VEN_NM: string;
   LC_DTE: string;
   LC_NO: string;
   BL_NO: string;
   SLP_CLS_CD: string;
   PUTIN_DTE: string;
   DELAY_DAYS: string;
   DELAY_MONY: string;
   SLP_SEQ_NO: string;
   SLP_BMONY_CD: string;
   ID: string;
   USER_DATE: string;
   VA_REM_CD: Variant;
   VA_OG_MONY: Variant;
   REM: Variant;
   Stateflag: Variant): LongInt;
function ge0_t_01_033_1(ROW_CNT: string;
   APP_VEN_NO: Variant;
   BID_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   BID_SEQ: string;
   BID_CLS_CD: Variant;
   BID_GRP_CD: Variant;
   APP_MONY: Variant;
   APP_RAT: Variant;
   WIN_MIN_MONY: Variant;
   WIN_MONY: Variant;
   WIN_CLS_CD: Variant;
   MAKER_CD: Variant;
   INS_MONY: Variant;
   REM: Variant): LongInt;
function ge0_t_01_006(ROW_CNT: string;
   ASSET_CLS: Variant;
   MTR_CD: Variant;
   MTR_SUBCD: Variant;
   CONT_DTE: Variant;
   CASE_UNT: Variant;
   CONV_QTY: Variant;
   VENDOR_CD: Variant;
   MAKER_CD: Variant;
   CONT_PRC: Variant;
   MGT_CLS: Variant;
   BUY_REQ_CLS: Variant;
   SDTE: Variant;
   EDTE: Variant;
   StateFlag: Variant): LongInt;
function ge0_t_01_021(CNSLT_END_CLS: string;
   BUY_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   StateFlag1: string): LongInt;
function ge0_t_01_025(ROW_CNT: string;
   CNSLT_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   M_CNSLT_END_CLS: string;
   LINE_NO: Variant;
   CNSLT_SUM_QTY: Variant;
   CNSLT_END_CLS: Variant;
   CNSLT_NO: Variant;
   BUY_CLS: Variant;
   BUY_DEPT_CD: Variant;
   BUY_YR: Variant;
   BUY_SEQ: Variant;
   ASSET_CLS: Variant;
   MTR_CD: Variant;
   MTR_SUBCD: Variant): LongInt;
function ge0_t_01_040(ROW_CNT: string;
   PRC_CONT_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   CONT_DTE: string;
   CONT_NO: string;
   VENDOR_CD: string;
   C_CNSLT_CLS: string;
   C_DEPT_CD: string;
   C_YR: string;
   C_SEQ: string;
   B_BID_CLS: string;
   B_DEPT_CD: string;
   B_YR: string;
   B_SEQ: string;
   CONT_END_CLS: string;
   CONT_MTR_CNT: string;
   LINE_NO: Variant;
   ASSET_CLS: Variant;
   MTR_CD: Variant;
   MTR_SUBCD: Variant): LongInt;
function ge0_t_01_044(ROW_CNT: string;
   CONT_SEND_CD: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   CONT_DTE: string;
   CONT_NO: string;
   VENDOR_CD: string;
   C_CNSLT_CLS: string;
   C_DEPT_CD: string;
   C_YR: string;
   C_SEQ: string;
   B_BID_CLS: string;
   B_DEPT_CD: string;
   B_YR: string;
   B_SEQ: string;
   CONT_END_CLS: string;
   CONT_MTR_CNT: string;
   LINE_NO: Variant;
   ASSET_CLS: Variant;
   MTR_CD: Variant;
   MTR_SUBCD: Variant): LongInt;
function ge0_t_01_048(CNSLT_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   LINE_NO: Variant;
   CNSLT_CLS_CD: Variant;
   CNSLT_GRP: Variant;
   ASSET_CLS: Variant;
   MTR_CD: Variant;
   MTR_SUBCD: Variant;
   CASE_UNT: Variant;
   CONV_QTY: Variant;
   CONSULT_QTY: Variant;
   CNSLT_PRC: Variant;
   CNSLT_MONY: Variant;
   BUY_REQ_NO: Variant;
   CONT_NO: Variant;
   ACPTNO: Variant;
   BUY_REQ_QTY: Variant;
   BID_NO: string;
   RE_CNSLT_YN: string;
   B_BID_NO: string;
   LOW_APP_MONY: string;
   OCC_WRK_DTE: string;
   EXP_NM: string;
   PURPOSE: string;
   REM: string;
   BUY_REQ_CLS: string;
   CONT_WAY_CD: string;
   NAT_CLS: string;
   TOT_MONY: string;
   MTR_CNT: string;
   CONT_END_CLS: string;
   CNSLT_REG_CLS: string;
   CONT_MTR_CNT: string;
   BUY_REQ_DEPT: string;
   BUD_MONY_CD: string;
   ID: string;
   USER_DATE: string;
   row_cnt: string;
   BID_CLS1: string;
   DEPT_CD1: string;
   YR1: string;
   SEQ1: string): LongInt;
function ge0_t_01_033(ROW_CNT: string;
   ROW_T_CNT: string;
   APP_VEN_NO: Variant;
   BID_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   NAT_CLS: string;
   APP_DTE: string;
   APP_EVI_MONY: Variant;
   APP_TOT_MONY: string;
   BID_SEQ: string;
   REM: string;
   CASH_CD: string;
   ID: string;
   USER_DATE: string;
   BID_CLS_CD: Variant;
   BID_GRP_CD: Variant;
   APP_MONY: Variant;
   APP_RAT: Variant;
   WIN_MIN_MONY: Variant;
   WIN_MONY: Variant;
   WIN_CLS_CD: Variant;
   MAKER_CD: Variant;
   INS_MONY: Variant;
   T_REM: Variant): LongInt;
function ge0_t_01_037(ROW_CNT: string;
   APP_TOT_MONY: string;
   ID: string;
   USER_DATE: string;
   APP_MONY: Variant;
   APP_RAT: Variant;
   WIN_MONY: Variant;
   WIN_CLS_CD: Variant;
   MAKER_CD: Variant;
   INS_MONY: Variant;
   REM: Variant;
   APP_VEN_NO: string;
   BID_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   BID_SEQ: string;
   BID_CLS_CD: Variant;
   BID_GRP_CD: Variant;
   StateFlag: Variant): LongInt;
function ge0_t_01_003(I_SLP_CLS: string;
   I_DEPT_CD: string;
   I_YR: string;
   I_SEQ: string;
   VA_REM_CD: string): LongInt;
function ge0_t_01_007(ROW_CNT: string;
   ASSET_CLS: Variant;
   MTR_CD: Variant;
   MTR_SUBCD: Variant;
   CONT_DTE: Variant;
   StateFlag: Variant): LongInt;
function ge0_t_01_022(ACPT_CLS: string;
   ACPT_DEPT_BAR: string;
   ACPT_DEPT: string;
   ACPT_YR: string;
   ACPTNO: string;
   ACPT_DTE: string;
   BUY_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   StateFlag: string): LongInt;
function ge0_t_01_026(OCC_WRK_DTE: string;
   EXP_NM: string;
   PURPOSE: string;
   REM: string;
   CONT_WAY_CD: string;
   NAT_CLS: string;
   TOT_MONY: string;
   MTR_CNT: string;
   BUD_MONY_CD: string;
   ID: string;
   USER_DATE: string;
   CNSLT_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   LINE_NO: string;
   CNSLT_SUM_QTY: string;
   CNSLT_END_CLS: string;
   CNSLT_NO: string;
   M_CNSLT_END_CLS: string;
   BUY_CLS: string;
   BUY_DEPT_CD: string;
   BUY_YR: string;
   BUY_SEQ: string;
   ASSET_CLS: string;
   MTR_CD: string;
   MTR_SUBCD: string): LongInt;
function ge0_t_01_041(CONT_MONY: string;
   MTR_CNT: string;
   EXP_NM: string;
   CONT_EVI_MONY: string;
   CHRG: string;
   ID: string;
   USER_DATE: string;
   PRC_CONT_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   CONT_NO: string;
   VENDOR_CD: string;
   C_CNSLT_CLS: string;
   C_DEPT_CD: string;
   C_YR: string;
   C_SEQ: string;
   B_BID_CLS: string;
   B_DEPT_CD: string;
   B_YR: string;
   B_SEQ: string;
   CONT_END_CLS: string;
   CONT_MTR_CNT: string;
   LINE_NO: string;
   ASSET_CLS: string;
   MTR_CD: string;
   MTR_SUBCD: string): LongInt;
function ge0_t_01_045(CONT_MONY: string;
   MTR_CNT: string;
   EXP_NM: string;
   CONT_EVI_MONY: string;
   CHRG: string;
   ID: string;
   USER_DATE: string;
   CONT_SEND_CD: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   CONT_NO: string;
   VENDOR_CD: string;
   C_CNSLT_CLS: string;
   C_DEPT_CD: string;
   C_YR: string;
   C_SEQ: string;
   B_BID_CLS: string;
   B_DEPT_CD: string;
   B_YR: string;
   B_SEQ: string;
   CONT_END_CLS: string;
   CONT_MTR_CNT: string;
   LINE_NO: string;
   ASSET_CLS: string;
   MTR_CD: string;
   MTR_SUBCD: string): LongInt;
function ge0_t_01_049(CNSLT_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   BID_CLS1: string;
   DEPT_CD1: string;
   YR1: string;
   SEQ1: string): LongInt;

implementation
uses DBT0,
   GECommon,
   GEFunc;

(*구매요구 공통 테이블 수정(접수번호, 접수일자)*)

function upd_GEBRCMST(ACPTNO, ACPT_DTE, BUY_CLS, DEPT_CD, YR, SEQ: string): Integer;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
         SQL.Clear;
         lsStep := '구매요구 공통 테이블[GEBRCMST] 수정(접수번호, 접수일자 )';
         SQL.Text := ' update GEBRCMST                                            '
            + '    set ACPTNO         = rtrim( ''' + ACPTNO + ''') '
            + '      , ACPT_DTE       = rtrim( ''' + ACPT_DTE + ''') '
            + '  where BUY_CLS        = ''' + BUY_CLS + '''               '
            + '    and DEPT_CD        = ''' + DEPT_CD + '''               '
            + '    and YR             = ''' + YR + '''               '
            + '    and SEQ            = ' + SEQ;
         ExecSQL;

      end;
   except
      on E: Exception do
      begin

         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := 1;
   Result := llRc;
end;

(*구매요구 공통 테이블 수정(품의완료여부)*)

function upd_GEBRCMST01(CNSLT_END_CLS, BUY_CLS, DEPT_CD, YR, SEQ: string): Integer;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
         SQL.Clear;
         lsStep := '구매요구 공통 테이블[GEBRCMST] 수정(품의완료여부)';
         SQL.Text := ' update GEBRCMST                                            '
            + '    set CNSLT_END_CLS  = rtrim( ''' + CNSLT_END_CLS + ''') '
            + '  where BUY_CLS        = ''' + BUY_CLS + '''               '
            + '    and DEPT_CD        = ''' + DEPT_CD + '''               '
            + '    and YR             = ''' + YR + '''               '
            + '    and SEQ            = ' + SEQ;
         ExecSQL;

      end;
   except
      on E: Exception do
      begin

         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := 1;
   Result := llRc;
end;

(*구매요구번호가 나누어서 품의 되기에 전체 완료 되었는지를 점검하여 구매요구 공통의 품의완료여부 설정*)

function upd_GEBRCMST02(BUY_CLS, DEPT_CD, YR, SEQ: string): Integer;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
         SQL.Clear;
         lsStep := '구매요구 공통테이블[GEBRCMST] 품의완료구분 수정';
         (*구매요구번호가 나누어서 품의 되기에 전체 완료 되었는지를 점검하여 구매요구 공통의 품의완료여부 설정*)
         SQL.Text := ' update GEBRCMST                                                                         '
            + '    set CNSLT_END_CLS      = (select  (case when count(*) = 0 then ''Y'' else ''N'' end) '
            + '                                from  GEBRDEST                                           '
            + '                               where  BUY_CLS        = ''' + BUY_CLS + '''          '
            + '                                 and  DEPT_CD        = ''' + DEPT_CD + '''          '
            + '                                 and  YR             = ''' + YR + '''          '
            + '                                 and  SEQ            = ' + SEQ
            + '                                 and  isnull(CNSLT_END_CLS,''N'') = ''N'')               '
            + '   where BUY_CLS            = ''' + BUY_CLS + ''''
            + '     and DEPT_CD            = ''' + DEPT_CD + ''''
            + '     and YR                 = ''' + YR + ''''
            + '     and SEQ                = ' + SEQ;
         ExecSQL;
      end;
   except
      on E: Exception do
      begin

         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := 1;
   Result := llRc;
end;

(*구매요구 명세 테이블 수정*)

function upd_GEBRDEST(CNSLT_SUM_QTY, CNSLT_END_CLS, CNSLT_NO, BUY_CLS, BUY_DEPT_CD, BUY_YR, BUY_SEQ, ASSET_CLS, MTR_CD, MTR_SUBCD: string): Integer;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
         if CNSLT_SUM_QTY = '' then
            CNSLT_SUM_QTY := '0';

         SQL.Clear;
         lsStep := '구매요구 명세테이블[GEBRDEST] 수정';
         SQL.Text := ' update GEBRDEST                                          '
            + '    set CNSLT_SUM_QTY  = ' + CNSLT_SUM_QTY
            + '      , CNSLT_END_CLS  = rtrim(''' + CNSLT_END_CLS + ''') '
            + '      , CNSLT_NO       = rtrim(''' + CNSLT_NO + ''') '
            + '  where BUY_CLS        = rtrim(''' + BUY_CLS + ''') '
            + '   and  DEPT_CD        = rtrim(''' + BUY_DEPT_CD + ''') '
            + '   and  YR             = rtrim(''' + BUY_YR + ''') '
            + '   and  SEQ            = ' + BUY_SEQ
            + '   and  ASSET_CLS      = rtrim(''' + ASSET_CLS + ''') '
            + '   and  MTR_CD         = rtrim(''' + MTR_CD + ''') '
            + '   and  MTR_SUBCD      = rtrim(''' + MTR_SUBCD + ''') ';
         ExecSQL;
      end;
   except
      on E: Exception do
      begin

         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := 1;
   Result := llRc;
end;

(*품의서 공통 테이블 수정*)

function upd_GECNSTCT(OCC_WRK_DTE, EXP_NM, PURPOSE, REM, CONT_WAY_CD, NAT_CLS, TOT_MONY, MTR_CNT, BUD_MONY_CD, ID, USER_DATE, CNSLT_CLS, DEPT_CD, YR, SEQ: string): Integer;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
         if TOT_MONY = '' then
            TOT_MONY := '0';
         if MTR_CNT = '' then
            MTR_CNT := '0';

         SQL.Clear;
         lsStep := '품의서공통 테이블[GECNSTCT] 수정';
         SQL.Text := ' update GECNSTCT                                              '
            + '    set OCC_WRK_DTE        = rtrim(''' + OCC_WRK_DTE + ''') '
            + '     ,  EXP_NM             = rtrim(''' + EXP_NM + ''') '
            + '     ,  PURPOSE            = rtrim(''' + PURPOSE + ''') '
            + '     ,  REM                = rtrim(''' + REM + ''') '
            + '     ,  CONT_WAY_CD        = rtrim(''' + CONT_WAY_CD + ''') '
            + '     ,  NAT_CLS            = rtrim(''' + NAT_CLS + ''') '
            + '     ,  TOT_MONY           = ' + TOT_MONY
            + '     ,  MTR_CNT            = ' + MTR_CNT
            + '     ,  BUD_MONY_CD        = rtrim(''' + BUD_MONY_CD + ''') '
            + '     ,  ID                 = rtrim(''' + ID + ''') '
            + '     ,  USER_DATE          = convert(datetime, rtrim(''' + USER_DATE + ''') ) '
            + ' where  CNSLT_CLS          = rtrim(''' + CNSLT_CLS + ''') '
            + '   and  DEPT_CD            = rtrim(''' + DEPT_CD + ''') '
            + '   and  YR                 = rtrim(''' + YR + ''') '
            + '   and  SEQ                = ' + SEQ;
         ExecSQL;
      end;
   except
      on E: Exception do
      begin

         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := 1;
   Result := llRc;
end;

(*품의서 공통 테이블 수정*)

function upd_GECNSTCT01(CONT_END_CLS, CONT_MTR_CNT, CNSLT_CLS, DEPT_CD, YR, SEQ: string): Integer;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin

         SQL.Clear;
         lsStep := '품의서공통 테이블[GECNSTCT] 수정';
         SQL.Text := ' update GECNSTCT                                              '
            + '    set CONT_END_CLS       = rtrim(''' + CONT_END_CLS + ''') '
            + '     ,  CONT_MTR_CNT       = ' + CONT_MTR_CNT
            + ' where  CNSLT_CLS          = rtrim(''' + CNSLT_CLS + ''') '
            + '   and  DEPT_CD            = rtrim(''' + DEPT_CD + ''') '
            + '   and  YR                 = rtrim(''' + YR + ''') '
            + '   and  SEQ                = ' + SEQ;
         ExecSQL;
      end;
   except
      on E: Exception do
      begin

         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := 1;
   Result := llRc;
end;

(*품의서 공통 테이블 삭제*)

function del_GECNSTCT(CNSLT_CLS, DEPT_CD, YR, SEQ: string): Integer;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
         SQL.Clear;
         lsStep := '품의서공통 테이블[GECNSTCT] 삭제';
         SQL.Text := ' delete from GECNSTCT                                         '
            + ' where  CNSLT_CLS          = rtrim(''' + CNSLT_CLS + ''') '
            + '   and  DEPT_CD            = rtrim(''' + DEPT_CD + ''') '
            + '   and  YR                 = rtrim(''' + YR + ''') '
            + '   and  SEQ                = ' + SEQ;
         ExecSQL;
      end;
   except
      on E: Exception do
      begin

         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := 1;
   Result := llRc;
end;

(*품의서 명세 테이블 삭제*)

function del_GECNSTDT(CNSLT_CLS, DEPT_CD, YR, SEQ, LINE_NO: string): Integer;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
         SQL.Clear;
         lsStep := '품의서명세 테이블[GECNSTDT] 삭제';
         SQL.Text := ' delete from GECNSTDT                                         '
            + ' where  CNSLT_CLS          = rtrim(''' + CNSLT_CLS + ''') '
            + '   and  DEPT_CD            = rtrim(''' + DEPT_CD + ''') '
            + '   and  YR                 = rtrim(''' + YR + ''') '
            + '   and  SEQ                = ' + SEQ;
         if Trim(LINE_NO) <> '' then
            SQL.Add(' and LINE_NO = ' + LINE_NO);
         ExecSQL;
      end;
   except
      on E: Exception do
      begin

         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := 1;
   Result := llRc;
end;

(*계약번호수정-품의서 명세 , 입찰명세 테이블 *)

function upd_CONTNO(CONT_NO,
   C_CNSLT_CLS, C_DEPT_CD, C_YR, C_SEQ, ASSET_CLS, MTR_CD, MTR_SUBCD: string;
   SET_GEBIDDDT: Boolean;
   B_BID_CLS, B_DEPT_CD, B_YR, B_SEQ: string): Integer;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
         SQL.Clear;
         lsStep := '품의서명세 테이블[GECNSTDT] 계약번호수정';
         SQL.Text := ' update GECNSTDT                                  '
            + '   set CONT_NO   = rtrim(''' + CONT_NO + ''') '
            + ' where CNSLT_CLS = rtrim(''' + C_CNSLT_CLS + ''') '
            + '   and DEPT_CD   = rtrim(''' + C_DEPT_CD + ''') '
            + '   and YR        = rtrim(''' + C_YR + ''') '
            + '   and SEQ       = ' + C_SEQ
            + '   and ASSET_CLS = rtrim(''' + ASSET_CLS + ''') '
            + '   and MTR_CD    = rtrim(''' + MTR_CD + ''') '
            + '   and MTR_SUBCD = rtrim(''' + MTR_SUBCD + ''') ';

         ExecSQL;

         if SET_GEBIDDDT then                     //입찰명세 수정여부
         begin
            if B_SEQ > '' then
            begin
               SQL.Clear;
               lsStep := '입찰 명세 테이블[GEBIDDDT] 계약번호 수정';
               SQL.Text := ' update GEBIDDDT                                '
                  + '   set CONT_NO   = rtrim(''' + CONT_NO + ''') '
                  + ' where BID_CLS   = rtrim(''' + B_BID_CLS + ''') '
                  + '   and DEPT_CD   = rtrim(''' + B_DEPT_CD + ''') '
                  + '   and YR        = rtrim(''' + B_YR + ''') '
                  + '   and SEQ       = ' + B_SEQ
                  + '   and ASSET_CLS = rtrim(''' + ASSET_CLS + ''') '
                  + '   and MTR_CD    = rtrim(''' + MTR_CD + ''') '
                  + '   and MTR_SUBCD = rtrim(''' + MTR_SUBCD + ''') ';
               ExecSQL;
            end;
         end;

      end;
   except
      on E: Exception do
      begin

         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := 1;
   Result := llRc;
end;

(*관리부서별 거래처 등록*)

function ins_GEMDVNDT(REQ_DEPT_CD, VENDOR_CD: string): Integer;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
         Close;
         SQL.Clear;
         lsStep := '관리부서별 거래처테이블[GEMDVNDT] 조회';
         SQL.Text := ' select count(*) DATA_YN                       '
            + '  from  GEMDVNDT                               '
            + ' where  MANA_DEPT_CD  = ''' + REQ_DEPT_CD + ''''
            + '   and  VENDOR_CD     = ''' + VENDOR_CD + '''';
         Open;
         if FieldByName('DATA_YN').AsInteger = 0 then
         begin
            Close;
            SQL.Clear;
            lsStep := '관리부서별 거래처테이블[GEMDVNDT] 생성';
            SQL.Text := ' Insert into GEMDVNDT(MANA_DEPT_CD,           '
               + '                     VENDOR_CD )              '
               + '              VALUES(  ''' + REQ_DEPT_CD + ''''
               + '                      ,''' + VENDOR_CD + ''''
               + '                    )                         ';
            ExecSQL;
         end;
      end;
   except
      on E: Exception do
      begin

         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := 1;
   Result := llRc;
end;

(*종전단가 정보 등록,수정*)

function ins_GEBFCSTT(ASSET_CLS, MTR_CD, MTR_SUBCD, CONT_DTE, CASE_UNT, CONV_QTY,
   VENDOR_CD, MAKER_CD, CONT_PRC, MGT_CLS, BUY_REQ_CLS, SDTE, EDTE: string): Integer;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
         if StrToIntDef(CONV_QTY, 0) = 0 then
            CONV_QTY := '1';
         if CONT_PRC = '' then
            CONT_PRC := '0';
         Close;
         SQL.Clear;
         lsStep := '종전단가정보 테이블[GEBFCSTT] 조회';
         SQL.Text := ' select count(*) DATA_YN from GEBFCSTT              '
            + '  where ASSET_CLS   = rtrim(''' + ASSET_CLS + ''') '
            + '    and MTR_CD      = rtrim(''' + MTR_CD + ''') '
            + '    and MTR_SUBCD   = rtrim(''' + MTR_SUBCD + ''') '
            + '    and CONT_DTE    = rtrim(''' + CONT_DTE + ''') ';

         Open;

         if FieldByName('DATA_YN').AsInteger = 0 then
         begin
            Close;
            SQL.Clear;
            lsStep := '종전단가정보 테이블[GEBFCSTT] 생성';
            SQL.Text := ' insert into GEBFCSTT(ASSET_CLS,         '
               + '                           MTR_CD,            '
               + '                           MTR_SUBCD,         '
               + '                           CONT_DTE,          '
               + '                           CASE_UNT,          '
               + '                           CONV_QTY,          '
               + '                           VENDOR_CD,         '
               + '                           MAKER_CD,          '
               + '                           CONT_PRC,          '
               + '                           MGT_CLS,           '
               + '                           BUY_REQ_CLS,       '
               + '                           SDTE,              '
               + '                           EDTE)              '
               + '       Values (rtrim(''' + ASSET_CLS + ''') '
               + '             , rtrim(''' + MTR_CD + ''') '
               + '             , rtrim(''' + MTR_SUBCD + ''') '
               + '             , rtrim(''' + CONT_DTE + ''') '
               + '             , rtrim(''' + CASE_UNT + ''') '
               + '             , ' + CONV_QTY
               + '             , rtrim(''' + VENDOR_CD + ''') '
               + '             , rtrim(''' + MAKER_CD + ''') '
               + '             , ' + CONT_PRC
               + '             , rtrim(''' + MGT_CLS + ''') '
               + '             , rtrim(''' + BUY_REQ_CLS + ''') '
               + '             , rtrim(''' + SDTE + ''') '
               + '             , rtrim(''' + EDTE + ''') '
               + '             )                                ';

            ExecSQL;
         end
         else
         begin
            SQL.Clear;
            lsStep := '종전단가정보 테이블[GEBFCSTT] 수정';
            SQL.Text := ' update GEBFCSTT                    '
               + '  set CASE_UNT     = rtrim(''' + CASE_UNT + ''') '
               + '    , CONV_QTY     = ' + CONV_QTY
               + '    , VENDOR_CD    = rtrim(''' + VENDOR_CD + ''') '
               + '    , MAKER_CD     = rtrim(''' + MAKER_CD + ''') '
               + '    , CONT_PRC     = ' + CONT_PRC
               + '    , MGT_CLS      = rtrim(''' + MGT_CLS + ''') '
               + '    , BUY_REQ_CLS  = rtrim(''' + BUY_REQ_CLS + ''') '
               + '    , SDTE         = rtrim(''' + SDTE + ''') '
               + '    , EDTE         = rtrim(''' + EDTE + ''') '
               + ' where ASSET_CLS   = rtrim(''' + ASSET_CLS + ''') '
               + '  and MTR_CD       = rtrim(''' + MTR_CD + ''') '
               + '  and MTR_SUBCD    = rtrim(''' + MTR_SUBCD + ''') '
               + '  and CONT_DTE     = rtrim(''' + CONT_DTE + ''') ';
            ExecSQL;
         end;
      end;
   except
      on E: Exception do
      begin
         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := 1;
   Result := llRc;
end;

(*종전단가 정보 삭제*)

function del_GEBFCSTT(ASSET_CLS, MTR_CD, MTR_SUBCD, CONT_DTE: string): Integer;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin

         Close;
         SQL.Clear;
         lsStep := '종전단가정보 테이블[GEBFCSTT] 조회';
         SQL.Text := ' select count(*) DATA_YN from GEBFCSTT              '
            + '  where ASSET_CLS   = rtrim(''' + ASSET_CLS + ''') '
            + '    and MTR_CD      = rtrim(''' + MTR_CD + ''') '
            + '    and MTR_SUBCD   = rtrim(''' + MTR_SUBCD + ''') '
            + '    and CONT_DTE    = rtrim(''' + CONT_DTE + ''') ';

         Open;

         if FieldByName('DATA_YN').AsInteger > 0 then
         begin
            SQL.Clear;
            lsStep := '종전단가정보 테이블[GEBFCSTT] 삭제';
            SQL.Text := ' delete from GEBFCSTT                               '
               + ' where ASSET_CLS   = rtrim(''' + ASSET_CLS + ''') '
               + '  and MTR_CD       = rtrim(''' + MTR_CD + ''') '
               + '  and MTR_SUBCD    = rtrim(''' + MTR_SUBCD + ''') '
               + '  and CONT_DTE     = rtrim(''' + CONT_DTE + ''') ';
            ExecSQL;
         end;
      end;
   except
      on E: Exception do
      begin
         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := 1;
   Result := llRc;
end;

(*물품코드정보 테이블수정*)

function upd_GEMTCDIT(ASSET_CLS, MTR_CD, MTR_SUBCD, VENDOR_CD, MAKER_CD, PRC, CONT_DTE, CONT_EDTE, PRC_CONT_YN,
   C_MGT_DEPT, C_ACCT_CD, C_MTR_FRCT_CLS, C_DRUG_MGT_CLS, C_EDI_NO, C_INS_CLS,
   C_FEECD, C_SUGA_DTE, C_FRM_CLS, C_DRUG_CLS, C_VENDOR_CD, C_MAKER_CD, C_MTR_NM_KOR, C_MTR_NM_ENG2, C_MTR_NM_ENG1,
   C_SZ, C_UNT, C_CASE_UNT, C_CONV_QTY, C_DCMAL_YN, C_LST_PRC, C_LST_CONT_DTE, C_LAST_CONT_EDTE, C_PRC_CONT_YN,
   C_BUY_REQ_YN, C_INP_LIST_CD, C_SELF_PROD_CD, C_PUBL_EFT, C_SNUH_EFT, C_USE_DEPT_STCK_FLG, C_EQUIP_MGTNO,
   C_POSI_CD, C_CHK_YN, C_SUGA_CONF_FLAG, C_MGT_CLS, C_KIND, C_SAVE_CLS, C_REQ_PERS_NO, C_DRUG_GRP, C_CMT, C_AVG_USE,
   C_CUR_STCK, C_REG_DTE, C_DEL_YN, C_DEL_DTE, C_UPDT_DTE, C_UPDTPS: string): Integer;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
         if StrToIntDef(C_CONV_QTY, 0) = 0 then
            C_CONV_QTY := '1';

         if PRC = '' then
            PRC := '0';
         if C_LST_PRC = '' then
            C_LST_PRC := '0';
         if C_AVG_USE = '' then
            C_AVG_USE := '0';
         if C_CUR_STCK = '' then
            C_CUR_STCK := '0';

         SQL.clear;
         lsStep := '물품코드 테이블[GEMTCDIT] 계약정보 수정';
         SQL.Text := 'update GEMTCDIT                                                '
            + '   set  VENDOR_CD          = rtrim(''' + VENDOR_CD + ''') '
            + '      , MAKER_CD           = rtrim(''' + MAKER_CD + ''') '
            + '      , LST_PRC            = ' + PRC
            + '      , LST_CONT_DTE       = rtrim(''' + CONT_DTE + ''') '
            + '      , LAST_CONT_EDTE     = rtrim(''' + CONT_EDTE + ''') '
            + '      , PRC_CONT_YN        = isnull(rtrim(''' + PRC_CONT_YN + ''') , PRC_CONT_YN)  '
            + ' where ASSET_CLS           = rtrim(''' + ASSET_CLS + ''') '
            + '   and MTR_CD              = rtrim(''' + MTR_CD + ''') '
            + '   and MTR_SUBCD           = rtrim(''' + MTR_SUBCD + ''') ';
         ExecSQL;

         SQL.Clear;
         lsStep := '물품코드이력 테이블[GEMTRCLT] 생성';
         SQL.Text := ' insert into GEMTRCLT(                                     '
            + '                      ASSET_CLS,                           '
            + '                      MTR_CD,                              '
            + '                      MTR_SUBCD,                           '
            + '                      CHA_DTETM,                           '
            + '                      MGT_DEPT,                            '
            + '                      ACCT_CD,                             '
            + '                      MTR_FRCT_CLS,                        '
            + '                      DRUG_MGT_CLS,                        '
            + '                      EDI_NO,                              '
            + '                      INS_CLS,                             '
            + '                      FEECD,                               '
            + '                      SUGA_DTE,                            '
            + '                      FRM_CLS,                             '
            + '                      DRUG_CLS,                            '
            + '                      VENDOR_CD,                           '
            + '                      MAKER_CD,                            '
            + '                      MTR_NM_KOR,                          '
            + '                      MTR_NM_ENG2,                         '
            + '                      MTR_NM_ENG1,                         '
            + '                      SZ,                                  '
            + '                      UNT,                                 '
            + '                      CASE_UNT,                            '
            + '                      CONV_QTY,                            '
            + '                      DCMAL_YN,                            '
            + '                      LST_PRC,                             '
            + '                      LST_CONT_DTE,                        '
            + '                      LAST_CONT_EDTE,                      '
            + '                      PRC_CONT_YN,                         '
            + '                      BUY_REQ_YN,                          '
            + '                      INP_LIST_CD,                         '
            + '                      SELF_PROD_CD,                        '
            + '                      PUBL_EFT,                            '
            + '                      SNUH_EFT,                            '
            + '                      USE_DEPT_STCK_FLG,                   '
            + '                      EQUIP_MGTNO,                         '
            + '                      POSI_CD,                             '
            + '                      CHK_YN,                              '
            + '                      SUGA_CONF_FLAG,                      '
            + '                      MGT_CLS,                             '
            + '                      KIND,                                '
            + '                      SAVE_CLS,                            '
            + '                      REQ_PERS_NO,                         '
            + '                      DRUG_GRP,                            '
            + '                      CMT,                                 '
            + '                      AVG_USE,                             '
            + '                      CUR_STCK,                            '
            + '                      REG_DTE,                             '
            + '                      DEL_YN,                              '
            + '                      DEL_DTE,                             '
            + '                      UPDT_DTE,                            '
            + '                      UPDTPS                               '
            + '                      )                                    '
            + '               values (                                    '
            + '                      rtrim(''' + ASSET_CLS + ''') '
            + '                   ,  rtrim(''' + MTR_CD + ''') '
            + '                   ,  rtrim(''' + MTR_SUBCD + ''') '
            + '                   ,  getdate()                            '
            + '                   ,  rtrim(''' + C_MGT_DEPT + ''') '
            + '                   ,  rtrim(''' + C_ACCT_CD + ''') '
            + '                   ,  rtrim(''' + C_MTR_FRCT_CLS + ''') '
            + '                   ,  rtrim(''' + C_DRUG_MGT_CLS + ''') '
            + '                   ,  rtrim(''' + C_EDI_NO + ''') '
            + '                   ,  rtrim(''' + C_INS_CLS + ''') '
            + '                   ,  rtrim(''' + C_FEECD + ''') '
            + '                   ,  rtrim(''' + C_SUGA_DTE + ''') '
            + '                   ,  rtrim(''' + C_FRM_CLS + ''') '
            + '                   ,  rtrim(''' + C_DRUG_CLS + ''') '
            + '                   ,  rtrim(''' + C_VENDOR_CD + ''') '
            + '                   ,  rtrim(''' + C_MAKER_CD + ''') '
            + '                   ,  rtrim(' + QuotedStr(C_MTR_NM_KOR) + ') '
            + '                   ,  rtrim(' + QuotedStr(C_MTR_NM_ENG2) + ') '
            + '                   ,  rtrim(' + QuotedStr(C_MTR_NM_ENG1) + ') '
            + '                   ,  rtrim(''' + C_SZ + ''') '
            + '                   ,  rtrim(''' + C_UNT + ''') '
            + '                   ,  rtrim(''' + C_CASE_UNT + ''') '
            + '                   ,  ' + C_CONV_QTY
            + '                   ,  rtrim(''' + C_DCMAL_YN + ''') '
            + '                   ,  ' + C_LST_PRC
            + '                   ,  rtrim(''' + C_LST_CONT_DTE + ''') '
            + '                   ,  rtrim(''' + C_LAST_CONT_EDTE + ''') '
            + '                   ,  rtrim(''' + C_PRC_CONT_YN + ''') '
            + '                   ,  rtrim(''' + C_BUY_REQ_YN + ''') '
            + '                   ,  rtrim(''' + C_INP_LIST_CD + ''') '
            + '                   ,  rtrim(''' + C_SELF_PROD_CD + ''') '
            + '                   ,  rtrim(''' + C_PUBL_EFT + ''') '
            + '                   ,  rtrim(''' + C_SNUH_EFT + ''') '
            + '                   ,  rtrim(''' + C_USE_DEPT_STCK_FLG + ''') '
            + '                   ,  rtrim(''' + C_EQUIP_MGTNO + ''') '
            + '                   ,  rtrim(''' + C_POSI_CD + ''') '
            + '                   ,  rtrim(''' + C_CHK_YN + ''') '
            + '                   ,  rtrim(''' + C_SUGA_CONF_FLAG + ''') '
            + '                   ,  rtrim(''' + C_MGT_CLS + ''') '
            + '                   ,  rtrim(''' + C_KIND + ''') '
            + '                   ,  rtrim(''' + C_SAVE_CLS + ''') '
            + '                   ,  rtrim(''' + C_REQ_PERS_NO + ''') '
            + '                   ,  rtrim(''' + C_DRUG_GRP + ''') '
            + '                   ,  rtrim(''' + C_CMT + ''') '
            + '                   ,  ' + C_AVG_USE
            + '                   ,  ' + C_CUR_STCK
            + '                   ,  rtrim(''' + C_REG_DTE + ''') '
            + '                   ,  rtrim(''' + C_DEL_YN + ''') '
            + '                   ,  rtrim(''' + C_DEL_DTE + ''') '
            + '                   ,  rtrim(''' + C_UPDT_DTE + ''') '
            + '                   ,  rtrim(''' + C_UPDTPS + ''') '
            + '                   )                                       ';
         ExecSQL;
      end;
   except
      on E: Exception do
      begin
         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := 1;
   Result := llRc;
end;

(*단가계약명세 테이블 삭제*)

function del_GEUNCNDT(PRC_CONT_CLS, DEPT_CD, YR, SEQ, LINE_NO: string): Integer;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
         SQL.Clear;
         lsStep := '단가계약명세 테이블[GEUNCNDT] 삭제';
         SQL.Text := ' delete from GEUNCNDT                             '
            + '  where PRC_CONT_CLS    = ''' + PRC_CONT_CLS + ''''
            + '    and DEPT_CD         = ''' + DEPT_CD + ''''
            + '    and YR              = ''' + YR + ''''
            + '    and SEQ             = ' + SEQ
            + '    and LINE_NO         = ' + LINE_NO;
         ExecSQL;
      end;
   except
      on E: Exception do
      begin
         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := 1;
   Result := llRc;
end;

(*단가계약공통 테이블 수정*)

function upd_GEUNCNCT(CONT_DTE, VENDOR_CD, CONT_SDTE, CONT_EDTE, EXT_EDTE, CUR_UNT,
   CONT_MONY, EXP_NM, CONT_EVI_MONY, CASH_CD, REFUND_YN, CHRG, ETC_CORR, ID,
   USER_DATE, PRC_CONT_CLS, DEPT_CD, YR, SEQ: string): Integer;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
         if CONT_MONY = '' then
            CONT_MONY := '0';
         if CONT_EVI_MONY = '' then
            CONT_EVI_MONY := '0';

         SQl.Clear;
         lsStep := '단가계약공통 테이블[GEUNCNCT] 수정';
         SQL.Text := ' update GEUNCNCT                                                   '
            + '    set                                                            '
            + '        CONT_DTE             =  rtrim(''' + CONT_DTE + ''') '
            + '      , VENDOR_CD            =  rtrim(''' + VENDOR_CD + ''') '
            + '      , CONT_SDTE            =  rtrim(''' + CONT_SDTE + ''') '
            + '      , CONT_EDTE            =  rtrim(''' + CONT_EDTE + ''') '
            + '      , EXT_EDTE             =  rtrim(''' + EXT_EDTE + ''') '
            + '      , CUR_UNT              =  rtrim(''' + CUR_UNT + ''') '
            + '      , CONT_MONY            =  ' + CONT_MONY
            + '      , EXP_NM               =  rtrim(''' + EXP_NM + ''') '
            + '      , CONT_EVI_MONY        =  ' + CONT_EVI_MONY
            + '      , CASH_CD              =  rtrim(''' + CASH_CD + ''') '
            + '      , REFUND_YN            =  rtrim(''' + REFUND_YN + ''') '
            + '      , CHRG                 =  rtrim(''' + CHRG + ''') '
            + '      , ETC_CORR             =  rtrim(''' + ETC_CORR + ''') '
            + '      , ID                   =  rtrim(''' + ID + ''') '
            + '      , USER_DATE            =  rtrim(''' + USER_DATE + ''') '
            + ' where  PRC_CONT_CLS         =  rtrim(''' + PRC_CONT_CLS + ''') '
            + '   and  DEPT_CD              =  rtrim(''' + DEPT_CD + ''') '
            + '   and  YR                   =  rtrim(''' + YR + ''') '
            + '   and  SEQ                  =  ' + SEQ;
         ExecSQL;
      end;
   except
      on E: Exception do
      begin
         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := 1;
   Result := llRc;
end;

(*단가계약공통 테이블 수정*)

function upd_GEUNCNCT01(CONT_MONY, MTR_CNT, EXP_NM, CONT_EVI_MONY, CHRG, ID, USER_DATE, PRC_CONT_CLS, DEPT_CD, YR, SEQ: string): Integer;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin

         if CONT_MONY = '' then
            CONT_MONY := '0';
         if MTR_CNT = '' then
            MTR_CNT := '0';
         if CONT_EVI_MONY = '' then
            CONT_EVI_MONY := '0';

         SQL.Clear;
         lsStep := '단가계약공통 테이블[GEUNCNCT] 수정';
         SQL.Text := ' update GEUNCNCT                                                '
            + '    set                                                         '
            + '        CONT_MONY           = ' + CONT_MONY
            + '      , MTR_CNT             = ' + MTR_CNT
            + '      , EXP_NM              = rtrim(''' + EXP_NM + ''') '
            + '      , CONT_EVI_MONY       = ' + CONT_EVI_MONY
            + '      , CHRG                = rtrim(''' + CHRG + ''') '
            + '      , ID                  = rtrim(''' + ID + ''') '
            + '      , USER_DATE           = rtrim(''' + USER_DATE + ''') '
            + ' where PRC_CONT_CLS         = rtrim(''' + PRC_CONT_CLS + ''') '
            + '   and DEPT_CD              = rtrim(''' + DEPT_CD + ''') '
            + '   and YR                   = rtrim(''' + YR + ''') '
            + '   and SEQ                  = ' + SEQ;

         ExecSQL;
      end;
   except
      on E: Exception do
      begin
         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := 1;
   Result := llRc;
end;

(*계약/납품지시 명세테이블 삭제*)

function del_GECDDETT(CONT_SEND_CD, DEPT_CD, YR, SEQ, LINE_NO: string): Integer;
var
   ADOQuery9: TADOQuery;
   lsStep: string;
begin
   Result := 0;
   lsStep := '';
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
         Close;

         SQL.Clear;
         lsStep := '계약/납품지시 명세 테이블[GECDDETT] 삭제';
         SQL.Text := ' delete                                          '
            + '   from GECDDETT                                 '
            + '  where CONT_SEND_CD  = ''' + CONT_SEND_CD + ''''
            + '    and DEPT_CD       = ''' + DEPT_CD + ''''
            + '    and YR            = ''' + YR + ''''
            + '    and SEQ           = ' + SEQ;

         if LINE_NO <> '' then
         begin
            SQL.Text := SQL.Text + '    and LINE_NO = ' + LINE_NO;
         end;
         ExecSQL;
      end;
   except
      on E: Exception do
      begin
         Result := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         Showmessage(lsStep + E.Message);
         Exit;
      end;

   end;
   Result := 1;
end;

(*계약/납품지시 공통 테이블 수정*)

function upd_GECDCMNT(CONT_DTE, VENDOR_CD, CONT_WAY_CD, CONT_SDTE, CONT_EDTE, CUR_UNT, CONT_MONY, MTR_CNT,
   EXP_NM, CONT_EVI_MONY, CASH_CD, REFUND_YN, CHRG, ID, USER_DATE,
   CONT_SEND_CD, DEPT_CD, YR, SEQ: string): Integer;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
         if CONT_MONY = '' then
            CONT_MONY := '0';
         if CONT_EVI_MONY = '' then
            CONT_EVI_MONY := '0';

         SQl.Clear;
         lsStep := '계약/납품지시 공통 테이블[GECDCMNT] 수정';
         SQL.Text := ' update GECDCMNT                                                   '
            + '    set                                                            '
            + '        CONT_DTE             =  rtrim(''' + CONT_DTE + ''') '
            + '      , VENDOR_CD            =  rtrim(''' + VENDOR_CD + ''') '
            + '      , CONT_WAY_CD          =  rtrim(''' + CONT_WAY_CD + ''') '
            + '      , CONT_SDTE            =  rtrim(''' + CONT_SDTE + ''') '
            + '      , CONT_EDTE            =  rtrim(''' + CONT_EDTE + ''') '
            + '      , CUR_UNT              =  rtrim(''' + CUR_UNT + ''') '
            + '      , CONT_MONY            =  ' + CONT_MONY
            + '      , MTR_CNT              =  ' + MTR_CNT
            + '      , EXP_NM               =  rtrim(''' + EXP_NM + ''') '
            + '      , CONT_EVI_MONY        =  ' + CONT_EVI_MONY
            + '      , CASH_CD              =  rtrim(''' + CASH_CD + ''') '
            + '      , REFUND_YN            =  rtrim(''' + REFUND_YN + ''') '
            + '      , CHRG                 =  rtrim(''' + CHRG + ''') '
            + '      , ID                   =  rtrim(''' + ID + ''') '
            + '      , USER_DATE            =  rtrim(''' + USER_DATE + ''') '
            + ' where  CONT_SEND_CD         =  rtrim(''' + CONT_SEND_CD + ''') '
            + '   and  DEPT_CD              =  rtrim(''' + DEPT_CD + ''') '
            + '   and  YR                   =  rtrim(''' + YR + ''') '
            + '   and  SEQ                  =  ' + SEQ;
         ExecSQL;
      end;
   except
      on E: Exception do
      begin
         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := 1;
   Result := llRc;
end;

(*계약/납품지시 공통 테이블 수정*)

function upd_GECDCMNT01(CONT_MONY, MTR_CNT, EXP_NM, CONT_EVI_MONY, CHRG, ID, USER_DATE, CONT_SEND_CD, DEPT_CD, YR, SEQ: string): Integer;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin

         if CONT_MONY = '' then
            CONT_MONY := '0';
         if MTR_CNT = '' then
            MTR_CNT := '0';
         if CONT_EVI_MONY = '' then
            CONT_EVI_MONY := '0';

         SQL.Clear;
         lsStep := '계약/납품지시 공통 테이블[GECDCMNT] 수정';
         SQL.Text := ' update GECDCMNT                                                '
            + '    set                                                         '
            + '        CONT_MONY           = ' + CONT_MONY
            + '      , MTR_CNT             = ' + MTR_CNT
            + '      , EXP_NM              = rtrim(''' + EXP_NM + ''') '
            + '      , CONT_EVI_MONY       = ' + CONT_EVI_MONY
            + '      , CHRG                = rtrim(''' + CHRG + ''') '
            + '      , ID                  = rtrim(''' + ID + ''') '
            + '      , USER_DATE           = rtrim(''' + USER_DATE + ''') '
            + ' where CONT_SEND_CD         = rtrim(''' + CONT_SEND_CD + ''') '
            + '   and DEPT_CD              = rtrim(''' + DEPT_CD + ''') '
            + '   and YR                   = rtrim(''' + YR + ''') '
            + '   and SEQ                  = ' + SEQ;

         ExecSQL;
      end;
   except
      on E: Exception do
      begin
         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := 1;
   Result := llRc;
end;

function ge0_t_01_001(ROW_CNT: string;
   I_SLP_CLS: string;
   I_DEPT_CD: string;
   I_YR: string;
   SLP_CLS: string;
   DEPT_CD: string;
   YR: string;
   CONT_NO: string;
   BMONY_SLPNO: string;
   BMONY_SLI_DTE: string;
   MAK_DTE: string;
   OG_MONY: string;
   AMOUNT: string;
   EXP_NM: string;
   CTNT: string;
   ACCT_CD: string;
   US_VEN_CD: string;
   US_VEN_EXP: string;
   US_VEN_NM: string;
   LC_DTE: string;
   LC_NO: string;
   BL_NO: string;
   SLP_CLS_CD: string;
   PUTIN_DTE: string;
   DELAY_DAYS: string;
   DELAY_MONY: string;
   SLP_SEQ_NO: string;
   SLP_BMONY_CD: string;
   ID: string;
   USER_DATE: string;
   VA_REM_CD: Variant;
   VA_OG_MONY: Variant;
   REM: Variant): LongInt;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
      end;
   except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge0_t_01_002(ROW_CNT: string;
   I_SLP_CLS: string;
   I_DEPT_CD: string;
   I_YR: string;
   I_SEQ: string;
   CONT_NO: string;
   BMONY_SLPNO: string;
   BMONY_SLI_DTE: string;
   MAK_DTE: string;
   OG_MONY: string;
   AMOUNT: string;
   EXP_NM: string;
   CTNT: string;
   ACCT_CD: string;
   US_VEN_CD: string;
   US_VEN_EXP: string;
   US_VEN_NM: string;
   LC_DTE: string;
   LC_NO: string;
   BL_NO: string;
   SLP_CLS_CD: string;
   PUTIN_DTE: string;
   DELAY_DAYS: string;
   DELAY_MONY: string;
   SLP_SEQ_NO: string;
   SLP_BMONY_CD: string;
   ID: string;
   USER_DATE: string;
   VA_REM_CD: Variant;
   VA_OG_MONY: Variant;
   REM: Variant;
   Stateflag: Variant): LongInt;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
      end;
   except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge0_t_01_003(I_SLP_CLS: string;
   I_DEPT_CD: string;
   I_YR: string;
   I_SEQ: string;
   VA_REM_CD: string): LongInt;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
      end;
   except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge0_t_01_004(ROW_CNT: string;
   I_SLP_CLS: string;
   I_DEPT_CD: string;
   I_YR: string;
   I_SEQ: string;
   VA_REM_CD: Variant): LongInt;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
      end;
   except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge0_t_01_006(ROW_CNT: string;
   ASSET_CLS: Variant;
   MTR_CD: Variant;
   MTR_SUBCD: Variant;
   CONT_DTE: Variant;
   CASE_UNT: Variant;
   CONV_QTY: Variant;
   VENDOR_CD: Variant;
   MAKER_CD: Variant;
   CONT_PRC: Variant;
   MGT_CLS: Variant;
   BUY_REQ_CLS: Variant;
   SDTE: Variant;
   EDTE: Variant;
   StateFlag: Variant): LongInt;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
      end;
   except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge0_t_01_007(ROW_CNT: string;
   ASSET_CLS: Variant;
   MTR_CD: Variant;
   MTR_SUBCD: Variant;
   CONT_DTE: Variant;
   StateFlag: Variant): LongInt;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
      end;
   except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge0_t_01_021(CNSLT_END_CLS: string;
   BUY_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   StateFlag1: string): LongInt;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
         if StateFlag1 = 'Y' then
         begin
            (*구매요구 공통 테이블 수정(품의완료여부)*)
            llRc := upd_GEBRCMST01(CNSLT_END_CLS, BUY_CLS, DEPT_CD, YR, SEQ);
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               Exit;
            end;
         end;
      end;
   except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

//구매요구 공통을 구매과에서 접수 처리한다

function ge0_t_01_022(ACPT_CLS: string;
   ACPT_DEPT_BAR: string;
   ACPT_DEPT: string;
   ACPT_YR: string;
   ACPTNO: string;
   ACPT_DTE: string;
   BUY_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   StateFlag: string): LongInt;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep, lsNextSEQ: string;
   liInx: Integer;
   lsACPTNO: string;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
         if StateFlag = 'Y' then
         begin
            lsACPTNO := ACPTNO;
            lsNextSEQ := Trim(Copy(ACPTNO, 11, 5));
            if Trim(ACPTNO) = '' then
            begin
               (*접수번호 채번*)
               lsNextSEQ := get_nextSEQ(ACPT_CLS, ACPT_DEPT, ACPT_YR);
               if lsNextSEQ = '0' then
               begin
                  llRc := rollback_work(ADOQuery9);
                  Exit;
               end;
               lsACPTNO := ACPT_CLS + ACPT_DEPT_BAR + ACPT_YR + lsNextSEQ;
            end;
            (*구매요구자산공통의 접수번호와 일자를 수정*)
            llRc := upd_GEBRCMST(lsACPTNO, ACPT_DTE, BUY_CLS, DEPT_CD, YR, SEQ);
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               Exit;
            end;
         end;
      end;
   except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := StrToInt(lsNextSEQ);
   Result := llRc;
end;

function ge0_t_01_023(ACPTNO: string;
   ACPT_DTE: string;
   BUY_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   StateFlag: string;
   StateFlag1: string): LongInt;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
         if StateFlag1 = 'Y' then
         begin
            (*구매요구자산공통의 접수번호와 일자를 수정*)
            llRc := upd_GEBRCMST(ACPTNO, ACPT_DTE, BUY_CLS, DEPT_CD, YR, SEQ);
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               Exit;
            end;
         end;

         if StateFlag = 'Y' then
         begin
            (*구매요구자산공통의 접수번호와 일자를 수정*)
            llRc := upd_GEBRCMST(ACPTNO, ACPT_DTE, BUY_CLS, DEPT_CD, YR, SEQ);
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               Exit;
            end;
         end;
      end;
   except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge0_t_01_024(ROW_CNT: string;
   CNSLT_CLS: string;
   DEPT_CD: string;
   DEPT_CD_BAR: string;
   YR: string;
   OCC_WRK_DTE: string;
   EXP_NM: string;
   PURPOSE: string;
   REM: string;
   BUY_REQ_CLS: string;
   CONT_WAY_CD: string;
   NAT_CLS: string;
   TOT_MONY: string;
   MTR_CNT: string;
   CONT_END_CLS: string;
   CNSLT_REG_CLS: string;
   CONT_MTR_CNT: string;
   BUY_REQ_DEPT: string;
   BUD_MONY_CD: string;
   ID: string;
   USER_DATE: string;
   LINE_NO: Variant;
   CNSLT_CLS_CD: Variant;
   CNSLT_GRP: Variant;
   ASSET_CLS: Variant;
   MTR_CD: Variant;
   MTR_SUBCD: Variant;
   CASE_UNT: Variant;
   CONV_QTY: Variant;
   CONSULT_QTY: Variant;
   CNSLT_PRC: Variant;
   CNSLT_MONY: Variant;
   BUY_REQ_NO: Variant;
   CONT_NO: Variant;
   ACPTNO: Variant;
   BUY_REQ_QTY: Variant;
   BID_NO: Variant;
   RE_CNSLT_YN: Variant;
   B_BID_NO: Variant;
   LOW_APP_MONY: Variant;
   StateFlag1: Variant;
   BUY_CLS: Variant;
   BUY_DEPT_CD: Variant;
   BUY_YR: Variant;
   BUY_SEQ: Variant;
   CNSLT_SUM_QTY: Variant;
   CNSLT_END_CLS: Variant;
   CNSLT_NO: Variant): LongInt;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep, lsNextSEQ: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);

      lsNextSEQ := get_nextSEQ(CNSLT_CLS, DEPT_CD, YR);

      if lsNextSEQ = '0' then
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         Exit;
      end;

      with ADOQuery9 do
      begin
         if TOT_MONY = '' then
            TOT_MONY := '0';
         if MTR_CNT = '' then
            MTR_CNT := '0';
         if CONT_MTR_CNT = '' then
            CONT_MTR_CNT := '0';
         SQL.Clear;
         lsStep := '품의서 공통[GECNSTCT] 등록';
         SQL.Text := 'insert into GECNSTCT(CNSLT_CLS,                        '
            + '                     DEPT_CD,                          '
            + '                     YR,                               '
            + '                     SEQ,                              '
            + '                     OCC_WRK_DTE,                      '
            + '                     EXP_NM,                           '
            + '                     PURPOSE,                          '
            + '                     REM,                              '
            + '                     BUY_REQ_CLS,                      '
            + '                     CONT_WAY_CD,                      '
            + '                     NAT_CLS,                          '
            + '                     TOT_MONY,                         '
            + '                     MTR_CNT,                          '
            + '                     CONT_END_CLS,                     '
            + '                     CNSLT_REG_CLS,                    '
            + '                     CONT_MTR_CNT,                     '
            + '                     BUY_REQ_DEPT,                     '
            + '                     BUD_MONY_CD,                      '
            + '                     ID,                               '
            + '                     USER_DATE)                        '
            + '              Values( rtrim(''' + CNSLT_CLS + ''') '
            + '                    , rtrim(''' + DEPT_CD + ''') '
            + '                    , rtrim(''' + YR + ''') '
            + '                    , ' + lsNextSEQ
            + '                    , rtrim(''' + OCC_WRK_DTE + ''') '
            + '                    , rtrim(''' + EXP_NM + ''') '
            + '                    , rtrim(''' + PURPOSE + ''') '
            + '                    , rtrim(''' + REM + ''') '
            + '                    , rtrim(''' + BUY_REQ_CLS + ''') '
            + '                    , rtrim(''' + CONT_WAY_CD + ''') '
            + '                    , rtrim(''' + NAT_CLS + ''') '
            + '                    , ' + TOT_MONY
            + '                    , ' + MTR_CNT
            + '                    , rtrim(''' + CONT_END_CLS + ''') '
            + '                    , rtrim(''' + CNSLT_REG_CLS + ''') '
            + '                    , ' + CONT_MTR_CNT
            + '                    , rtrim(''' + BUY_REQ_DEPT + ''') '
            + '                    , rtrim(''' + BUD_MONY_CD + ''') '
            + '                    , rtrim(''' + ID + ''') '
            + '                    , rtrim(''' + USER_DATE + ''') '
            + '                    )                                  ';
         ExecSQL;

         for liInx := 0 to StrToIntDef(ROW_CNT, 0) - 1 do
         begin
            if StateFlag1[liInx] = 'I' then
            begin

               if StrToIntDef(CONV_QTY[liInx], 0) = 0 then
                  CONV_QTY[liInx] := '1';         //2005-01-13
               if CONSULT_QTY[liInx] = '' then
                  CONSULT_QTY[liInx] := '0';
               if CNSLT_PRC[liInx] = '' then
                  CNSLT_PRC[liInx] := '0';
               if CNSLT_MONY[liInx] = '' then
                  CNSLT_MONY[liInx] := '0';
               if BUY_REQ_QTY[liInx] = '' then
                  BUY_REQ_QTY[liInx] := '0';
               if LOW_APP_MONY[liInx] = '' then
                  LOW_APP_MONY[liInx] := '0';
               SQL.Clear;
               lsStep := '품의서 명세[GECNSTDT] 등록';
               SQL.Text := ' insert into GECNSTDT                                    '
                  + '               (CNSLT_CLS,                               '
                  + '                DEPT_CD,                                 '
                  + '                YR,                                      '
                  + '                SEQ,                                     '
                  + '                LINE_NO,                                 '
                  + '                CNSLT_CLS_CD,                            '
                  + '                CNSLT_GRP,                               '
                  + '                ASSET_CLS,                               '
                  + '                MTR_CD,                                  '
                  + '                MTR_SUBCD,                               '
                  + '                CASE_UNT,                                '
                  + '                CONV_QTY,                                '
                  + '                CONSULT_QTY,                             '
                  + '                CNSLT_PRC,                               '
                  + '                CNSLT_MONY,                              '
                  + '                BUY_REQ_NO,                              '
                  + '                CONT_NO,                                 '
                  + '                ACPTNO,                                  '
                  + '                BUY_REQ_QTY,                             '
                  + '                BID_NO,                                  '
                  + '                RE_CNSLT_YN,                             '
                  + '                B_BID_NO,                                '
                  + '                LOW_APP_MONY                             '
                  + '               )                                         '
                  + '        values (                                         '
                  + '                 rtrim(''' + CNSLT_CLS + ''') '
                  + '               , rtrim(''' + DEPT_CD + ''') '
                  + '               , rtrim(''' + YR + ''') '
                  + '               , ' + lsNextSEQ
                  + '               , ' + LINE_NO[liInx]
                  + '               , rtrim(''' + CNSLT_CLS_CD[liInx] + ''') '
                  + '               , rtrim(''' + CNSLT_GRP[liInx] + ''') '
                  + '               , rtrim(''' + ASSET_CLS[liInx] + ''') '
                  + '               , rtrim(''' + MTR_CD[liInx] + ''') '
                  + '               , rtrim(''' + MTR_SUBCD[liInx] + ''') '
                  + '               , rtrim(''' + CASE_UNT[liInx] + ''') '
                  + '               , ' + CONV_QTY[liInx]
                  + '               , ' + CONSULT_QTY[liInx]
                  + '               , ' + CNSLT_PRC[liInx]
                  + '               , ' + CNSLT_MONY[liInx]
                  + '               , rtrim(''' + BUY_REQ_NO[liInx] + ''') '
                  + '               , rtrim(''' + CONT_NO[liInx] + ''') '
                  + '               , rtrim(''' + ACPTNO[liInx] + ''') '
                  + '               , ' + BUY_REQ_QTY[liInx]
                  + '               , rtrim(''' + BID_NO[liInx] + ''') '
                  + '               , rtrim(''' + RE_CNSLT_YN[liInx] + ''') '
                  + '               , rtrim(''' + B_BID_NO[liInx] + ''') '
                  + '               , ' + LOW_APP_MONY[liInx]
                  + '               )                                         ';
               ExecSQL;

               CNSLT_NO[liInx] := CNSLT_CLS + DEPT_CD_BAR + YR + lsNextSEQ;

               (*구매요구명세 수정*)
               llRc := upd_GEBRDEST(CNSLT_SUM_QTY[liInx]
                  , CNSLT_END_CLS[liInx]
                  , CNSLT_NO[liInx]
                  , BUY_CLS[liInx]
                  , BUY_DEPT_CD[liInx]
                  , BUY_YR[liInx]
                  , BUY_SEQ[liInx]
                  , ASSET_CLS[liInx]
                  , MTR_CD[liInx]
                  , MTR_SUBCD[liInx]);
               if llRc < 1 then
               begin
                  llRc := rollback_work(ADOQuery9);
                  llRc := 0;
                  Exit;
               end;

               (*구매요구번호가 나누어서 품의 되기에 전체 완료 되었는지를 점검하여 구매요구 공통의 품의완료여부 설정*)
               llRc := upd_GEBRCMST02(BUY_CLS[liInx], BUY_DEPT_CD[liInx], BUY_YR[liInx], BUY_SEQ[liInx]);
               if llRc < 1 then
               begin
                  llRc := rollback_work(ADOQuery9);
                  llRc := 0;
                  Exit;
               end;
            end;
         end;
      end;
   except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := StrToIntDef(lsNextSEQ, 0);
   Result := llRc;
end;

function ge0_t_01_024Append(ROW_CNT: string;
   CNSLT_CLS: string;
   DEPT_CD: string;
   DEPT_CD_BAR: string;
   YR: string;
   SEQ: string;
   OCC_WRK_DTE: string;
   EXP_NM: string;
   PURPOSE: string;
   REM: string;
   BUY_REQ_CLS: string;
   CONT_WAY_CD: string;
   NAT_CLS: string;
   TOT_MONY: string;
   MTR_CNT: string;
   CONT_END_CLS: string;
   CNSLT_REG_CLS: string;
   CONT_MTR_CNT: string;
   BUY_REQ_DEPT: string;
   BUD_MONY_CD: string;
   ID: string;
   USER_DATE: string;
   LINE_NO: Variant;
   CNSLT_CLS_CD: Variant;
   CNSLT_GRP: Variant;
   ASSET_CLS: Variant;
   MTR_CD: Variant;
   MTR_SUBCD: Variant;
   CASE_UNT: Variant;
   CONV_QTY: Variant;
   CONSULT_QTY: Variant;
   CNSLT_PRC: Variant;
   CNSLT_MONY: Variant;
   BUY_REQ_NO: Variant;
   CONT_NO: Variant;
   ACPTNO: Variant;
   BUY_REQ_QTY: Variant;
   BID_NO: Variant;
   RE_CNSLT_YN: Variant;
   B_BID_NO: Variant;
   LOW_APP_MONY: Variant;
   StateFlag1: Variant;
   StateFlag2: Variant;
   BUY_CLS: Variant;
   BUY_DEPT_CD: Variant;
   BUY_YR: Variant;
   BUY_SEQ: Variant;
   CNSLT_SUM_QTY: Variant;
   CNSLT_END_CLS: Variant;
   CNSLT_NO: Variant): LongInt;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);

      if SEQ = '0' then
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         Exit;
      end;

      with ADOQuery9 do
      begin

         for liInx := 0 to StrToIntDef(ROW_CNT, 0) - 1 do
         begin
            // 기존 자료이면 수정.
            if (StateFlag1[liInx] = 'E') and (StateFlag2[liInx] = '0') then
            begin
               if StrToIntDef(CONV_QTY[liInx], 0) = 0 then
                  CONV_QTY[liInx] := '1';         //2005-01-13
               if CONSULT_QTY[liInx] = '' then
                  CONSULT_QTY[liInx] := '0';
               if CNSLT_PRC[liInx] = '' then
                  CNSLT_PRC[liInx] := '0';
               if CNSLT_MONY[liInx] = '' then
                  CNSLT_MONY[liInx] := '0';

               SQL.Clear;
               lsStep := '품의서명세 테이블[GECNSTDT] 수정';
               SQL.Text := ' update GECNSTDT                                        '
                  + '    set                                                 '
                  + '        CASE_UNT      = rtrim(''' + CASE_UNT[liInx] + ''') '
                  + '      , CONV_QTY      = ' + CONV_QTY[liInx]
                  + '      , CNSLT_GRP     = rtrim(''' + CNSLT_GRP[liInx] + ''') '
                  + '      , CONSULT_QTY   = ' + CONSULT_QTY[liInx]
                  + '      , CNSLT_PRC     = ' + CNSLT_PRC[liInx]
                  + '      , CNSLT_MONY    = ' + CNSLT_MONY[liInx]
                  + ' where CNSLT_CLS      = rtrim(''' + CNSLT_CLS + ''') '
                  + '   and DEPT_CD        = rtrim(''' + DEPT_CD + ''') '
                  + '   and YR             = rtrim(''' + YR + ''') '
                  + '   and SEQ            = ' + SEQ
                  + '   and LINE_NO        = ' + LINE_NO[liInx];
               ExecSQL;

               (*구매요구명세 수정*)
               llRc := upd_GEBRDEST(CNSLT_SUM_QTY[liInx]
                  , CNSLT_END_CLS[liInx]
                  , CNSLT_NO[liInx]
                  , BUY_CLS[liInx]
                  , BUY_DEPT_CD[liInx]
                  , BUY_YR[liInx]
                  , BUY_SEQ[liInx]
                  , ASSET_CLS[liInx]
                  , MTR_CD[liInx]
                  , MTR_SUBCD[liInx]);
               if llRc < 1 then
               begin
                  llRc := rollback_work(ADOQuery9);
                  llRc := 0;
                  Exit;
               end;
            end
            else
            begin
               // 추가선택된 자료이면...
               if (StateFlag1[liInx] = 'I') and (StateFlag2[liInx] = '1') then
               begin

                  if StrToIntDef(CONV_QTY[liInx], 0) = 0 then
                     CONV_QTY[liInx] := '1';      //2005-01-13
                  if CONSULT_QTY[liInx] = '' then
                     CONSULT_QTY[liInx] := '0';
                  if CNSLT_PRC[liInx] = '' then
                     CNSLT_PRC[liInx] := '0';
                  if CNSLT_MONY[liInx] = '' then
                     CNSLT_MONY[liInx] := '0';
                  if BUY_REQ_QTY[liInx] = '' then
                     BUY_REQ_QTY[liInx] := '0';
                  if LOW_APP_MONY[liInx] = '' then
                     LOW_APP_MONY[liInx] := '0';
                  SQL.Clear;
                  lsStep := '품의서 명세[GECNSTDT] 등록';
                  SQL.Text := ' insert into GECNSTDT                                    '
                     + '               (CNSLT_CLS,                               '
                     + '                DEPT_CD,                                 '
                     + '                YR,                                      '
                     + '                SEQ,                                     '
                     + '                LINE_NO,                                 '
                     + '                CNSLT_CLS_CD,                            '
                     + '                CNSLT_GRP,                               '
                     + '                ASSET_CLS,                               '
                     + '                MTR_CD,                                  '
                     + '                MTR_SUBCD,                               '
                     + '                CASE_UNT,                                '
                     + '                CONV_QTY,                                '
                     + '                CONSULT_QTY,                             '
                     + '                CNSLT_PRC,                               '
                     + '                CNSLT_MONY,                              '
                     + '                BUY_REQ_NO,                              '
                     + '                CONT_NO,                                 '
                     + '                ACPTNO,                                  '
                     + '                BUY_REQ_QTY,                             '
                     + '                BID_NO,                                  '
                     + '                RE_CNSLT_YN,                             '
                     + '                B_BID_NO,                                '
                     + '                LOW_APP_MONY                             '
                     + '               )                                         '
                     + '        select                                          '
                     + '                 rtrim(''' + CNSLT_CLS + ''') '
                     + '               , rtrim(''' + DEPT_CD + ''') '
                     + '               , rtrim(''' + YR + ''') '
                     + '               , ' + SEQ
                     + '               , ISNULL(MAX(LINE_NO),0) + 1 '
                     + '               , rtrim(''' + CNSLT_CLS_CD[liInx] + ''') '
                     + '               , rtrim(''' + CNSLT_GRP[liInx] + ''') '
                     + '               , rtrim(''' + ASSET_CLS[liInx] + ''') '
                     + '               , rtrim(''' + MTR_CD[liInx] + ''') '
                     + '               , rtrim(''' + MTR_SUBCD[liInx] + ''') '
                     + '               , rtrim(''' + CASE_UNT[liInx] + ''') '
                     + '               , ' + CONV_QTY[liInx]
                     + '               , ' + CONSULT_QTY[liInx]
                     + '               , ' + CNSLT_PRC[liInx]
                     + '               , ' + CNSLT_MONY[liInx]
                     + '               , rtrim(''' + BUY_REQ_NO[liInx] + ''') '
                     + '               , rtrim(''' + CONT_NO[liInx] + ''') '
                     + '               , rtrim(''' + ACPTNO[liInx] + ''') '
                     + '               , ' + BUY_REQ_QTY[liInx]
                     + '               , rtrim(''' + BID_NO[liInx] + ''') '
                     + '               , rtrim(''' + RE_CNSLT_YN[liInx] + ''') '
                     + '               , rtrim(''' + B_BID_NO[liInx] + ''') '
                     + '               , ' + LOW_APP_MONY[liInx]
                     + ' from GECNSTDT '
                     + ' where CNSLT_CLS      = rtrim(''' + CNSLT_CLS + ''') '
                     + '   and DEPT_CD        = rtrim(''' + DEPT_CD + ''') '
                     + '   and YR             = rtrim(''' + YR + ''') '
                     + '   and SEQ            = ' + SEQ ;
                  ExecSQL;

                  CNSLT_NO[liInx] := CNSLT_CLS + DEPT_CD_BAR + YR + SEQ;

                  (*구매요구명세 수정*)
                  llRc := upd_GEBRDEST(CNSLT_SUM_QTY[liInx]
                     , CNSLT_END_CLS[liInx]
                     , CNSLT_NO[liInx]
                     , BUY_CLS[liInx]
                     , BUY_DEPT_CD[liInx]
                     , BUY_YR[liInx]
                     , BUY_SEQ[liInx]
                     , ASSET_CLS[liInx]
                     , MTR_CD[liInx]
                     , MTR_SUBCD[liInx]);
                  if llRc < 1 then
                  begin
                     llRc := rollback_work(ADOQuery9);
                     llRc := 0;
                     Exit;
                  end;
               end;
            end;

            (*구매요구번호가 나누어서 품의 되기에 전체 완료 되었는지를 점검하여 구매요구 공통의 품의완료여부 설정*)
            llRc := upd_GEBRCMST02(BUY_CLS[liInx], BUY_DEPT_CD[liInx], BUY_YR[liInx], BUY_SEQ[liInx]);
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;

         end;                                     // FOR

         (*품의서 공통 테이블 수정*)
         llRc := upd_GECNSTCT(OCC_WRK_DTE, EXP_NM, PURPOSE, REM, CONT_WAY_CD, NAT_CLS, TOT_MONY,
            MTR_CNT, BUD_MONY_CD, ID, USER_DATE, CNSLT_CLS, DEPT_CD, YR, SEQ);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;

      end;                                        //with ADOQuery9 do

      llRc := commit_work(ADOQuery9);
      llRc := StrToIntDef(SEQ, 0);
      Result := llRc;

   except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
end;

function ge0_t_01_025(ROW_CNT: string;
   CNSLT_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   M_CNSLT_END_CLS: string;
   LINE_NO: Variant;
   CNSLT_SUM_QTY: Variant;
   CNSLT_END_CLS: Variant;
   CNSLT_NO: Variant;
   BUY_CLS: Variant;
   BUY_DEPT_CD: Variant;
   BUY_YR: Variant;
   BUY_SEQ: Variant;
   ASSET_CLS: Variant;
   MTR_CD: Variant;
   MTR_SUBCD: Variant): LongInt;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin

         (*품의서 공통 DELETE한다*)
         llRc := del_GECNSTCT(CNSLT_CLS, DEPT_CD, YR, SEQ);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;
         for liInx := 0 to StrToIntDef(ROW_CNT, 0) - 1 do
         begin
            (*품의서 명세을 DELETE한다*)
            llRc := del_GECNSTDT(CNSLT_CLS, DEPT_CD, YR, SEQ, LINE_NO[liINx]);
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;

            (*구매요구명세 수정*)
            llRc := upd_GEBRDEST(CNSLT_SUM_QTY[liInx]
               , CNSLT_END_CLS[liInx]
               , CNSLT_NO[liInx]
               , BUY_CLS[liInx]
               , BUY_DEPT_CD[liInx]
               , BUY_YR[liInx]
               , BUY_SEQ[liInx]
               , ASSET_CLS[liInx]
               , MTR_CD[liInx]
               , MTR_SUBCD[liInx]);
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;

            (*구매요구 공통 테이블 수정(품의완료여부)*)
            llRc := upd_GEBRCMST01(M_CNSLT_END_CLS, BUY_CLS[liInx], BUY_DEPT_CD[liInx], BUY_YR[liInx], BUY_SEQ[liInx]);
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               Exit;
            end;

         end;
      end;
   except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge0_t_01_026(OCC_WRK_DTE: string;
   EXP_NM: string;
   PURPOSE: string;
   REM: string;
   CONT_WAY_CD: string;
   NAT_CLS: string;
   TOT_MONY: string;
   MTR_CNT: string;
   BUD_MONY_CD: string;
   ID: string;
   USER_DATE: string;
   CNSLT_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   LINE_NO: string;
   CNSLT_SUM_QTY: string;
   CNSLT_END_CLS: string;
   CNSLT_NO: string;
   M_CNSLT_END_CLS: string;
   BUY_CLS: string;
   BUY_DEPT_CD: string;
   BUY_YR: string;
   BUY_SEQ: string;
   ASSET_CLS: string;
   MTR_CD: string;
   MTR_SUBCD: string): LongInt;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
         (*품의서 공통 테이블 수정*)
         llRc := upd_GECNSTCT(OCC_WRK_DTE, EXP_NM, PURPOSE, REM, CONT_WAY_CD, NAT_CLS, TOT_MONY,
            MTR_CNT, BUD_MONY_CD, ID, USER_DATE, CNSLT_CLS, DEPT_CD, YR, SEQ);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;
         (*품의서 명세을 DELETE한다*)
         llRc := del_GECNSTDT(CNSLT_CLS, DEPT_CD, YR, SEQ, LINE_NO);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;

         (*구매요구명세 수정*)
         llRc := upd_GEBRDEST(CNSLT_SUM_QTY
            , CNSLT_END_CLS
            , CNSLT_NO
            , BUY_CLS
            , BUY_DEPT_CD
            , BUY_YR
            , BUY_SEQ
            , ASSET_CLS
            , MTR_CD
            , MTR_SUBCD);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;
         (*구매요구 공통 테이블 수정(품의완료여부)*)
         llRc := upd_GEBRCMST01(M_CNSLT_END_CLS, BUY_CLS, BUY_DEPT_CD, BUY_YR, BUY_SEQ);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            Exit;
         end;
      end;
   except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge0_t_01_027(ROW_CNT: string;
   CASE_UNT: Variant;
   CONV_QTY: Variant;
   CNSLT_GRP: Variant;
   CONSULT_QTY: Variant;
   CNSLT_PRC: Variant;
   CNSLT_MONY: Variant;
   CNSLT_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   LINE_NO: Variant;
   StateFlag1: Variant;
   OCC_WRK_DTE: string;
   EXP_NM: string;
   PURPOSE: string;
   REM: string;
   CONT_WAY_CD: string;
   NAT_CLS: string;
   TOT_MONY: string;
   MTR_CNT: string;
   BUD_MONY_CD: string;
   ID: string;
   USER_DATE: string;
   BUY_CLS: Variant;
   BUY_DEPT_CD: Variant;
   BUY_YR: Variant;
   BUY_SEQ: Variant;
   CNSLT_SUM_QTY: Variant;
   CNSLT_END_CLS: Variant;
   CNSLT_NO: Variant;
   ASSET_CLS: Variant;
   MTR_CD: Variant;
   MTR_SUBCD: Variant): LongInt;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
         for liInx := 0 to StrToIntDef(ROW_CNT, 0) - 1 do
         begin
            if StateFlag1[liInx] = 'E' then
            begin
               if StrToIntDef(CONV_QTY[liInx], 0) = 0 then
                  CONV_QTY[liInx] := '1';         //2005-01-13
               if CONSULT_QTY[liInx] = '' then
                  CONSULT_QTY[liInx] := '0';
               if CNSLT_PRC[liInx] = '' then
                  CNSLT_PRC[liInx] := '0';
               if CNSLT_MONY[liInx] = '' then
                  CNSLT_MONY[liInx] := '0';

               SQL.Clear;
               lsStep := '품의서명세 테이블[GECNSTDT] 수정';
               SQL.Text := ' update GECNSTDT                                        '
                  + '    set                                                 '
                  + '        CASE_UNT      = rtrim(''' + CASE_UNT[liInx] + ''') '
                  + '      , CONV_QTY      = ' + CONV_QTY[liInx]
                  + '      , CNSLT_GRP     = rtrim(''' + CNSLT_GRP[liInx] + ''') '
                  + '      , CONSULT_QTY   = ' + CONSULT_QTY[liInx]
                  + '      , CNSLT_PRC     = ' + CNSLT_PRC[liInx]
                  + '      , CNSLT_MONY    = ' + CNSLT_MONY[liInx]
                  + ' where CNSLT_CLS      = rtrim(''' + CNSLT_CLS + ''') '
                  + '   and DEPT_CD        = rtrim(''' + DEPT_CD + ''') '
                  + '   and YR             = rtrim(''' + YR + ''') '
                  + '   and SEQ            = ' + SEQ
                  + '   and LINE_NO        = ' + LINE_NO[liInx];
               ExecSQL;

               (*구매요구명세 수정*)
               llRc := upd_GEBRDEST(CNSLT_SUM_QTY[liInx]
                  , CNSLT_END_CLS[liInx]
                  , CNSLT_NO[liInx]
                  , BUY_CLS[liInx]
                  , BUY_DEPT_CD[liInx]
                  , BUY_YR[liInx]
                  , BUY_SEQ[liInx]
                  , ASSET_CLS[liInx]
                  , MTR_CD[liInx]
                  , MTR_SUBCD[liInx]);
               if llRc < 1 then
               begin
                  llRc := rollback_work(ADOQuery9);
                  llRc := 0;
                  Exit;
               end;
            end;
         end;

         (*품의서 공통 테이블 수정*)
         llRc := upd_GECNSTCT(OCC_WRK_DTE, EXP_NM, PURPOSE, REM, CONT_WAY_CD, NAT_CLS, TOT_MONY,
            MTR_CNT, BUD_MONY_CD, ID, USER_DATE, CNSLT_CLS, DEPT_CD, YR, SEQ);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;

         (*구매요구번호가 나누어서 품의 되기에 전체 완료 되었는지를 점검하여 구매요구 공통의 품의완료여부 설정*)
         llRc := upd_GEBRCMST02(BUY_CLS[0], BUY_DEPT_CD[0], BUY_YR[0], BUY_SEQ[0]);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;
      end;
   except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge0_t_01_030(BID_CLS: string;
   DEPT_CD: string;
   DEPT_CD_BAR: string;
   YR: string;
   NAT_CLS: string;
   WRK_DTE: string;
   INS_PER: string;
   TOT_MONY: string;
   CNSLT_NO: string;
   BUD_AGRE_NO: string;
   REM: string;
   ID: string;
   USER_DATE: string;
   D_COUNT: string;
   D_LINE_NO: Variant;
   D_SEQ_NO: Variant;
   D_ACCT_CD: Variant;
   D_BID_CLS_CD: Variant;
   D_BID_GRP_CD: Variant;
   D_ASSET_CLS: Variant;
   D_MTR_CD: Variant;
   D_MTR_SUBCD: Variant;
   D_MAKER_CD_1: Variant;
   D_INS_M1: Variant;
   D_MAKER_CD_2: Variant;
   D_INS_M2: Variant;
   D_MAKER_CD_3: Variant;
   D_INS_M3: Variant;
   D_MAKER_CD_4: Variant;
   D_INS_M4: Variant;
   D_MAKER_CD_5: Variant;
   D_INS_M5: Variant;
   D_INS_MONY: Variant;
   D_INS_BO: Variant;
   D_INS_PER: Variant;
   D_INS_S_MONY: Variant;
   D_BEF_PRC: Variant;
   D_SER_PRC: Variant;
   D_SER_RAT: Variant;
   D_MONY: Variant;
   D_REM: Variant;
   D_BUD_AGRE_NO: Variant;
   D_QTY: Variant;
   D_END_YN: Variant;
   D_INS_PRC: Variant;
   BID_NO: Variant;
   BUY_CLS: Variant;
   BUY_DEPT: Variant;
   B_YR: Variant;
   B_SEQ: Variant;
   CNSLT_CLS: Variant;
   C_YR: Variant;
   C_SEQ: Variant): LongInt;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
      end;
   except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge0_t_01_031(BID_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   D_LINE_NO: Variant;
   D_SEQ_NO: Variant;
   D_COUNT: Double;
   D_ASSET_CLS: Variant;
   D_MTR_CD: Variant;
   D_MTR_SUBCD: Variant;
   BID_NO: string;
   BUY_CLS: Variant;
   BUY_DEPT: Variant;
   B_YR: Variant;
   B_SEQ: Variant;
   CNSLT_CLS: Variant;
   C_YR: Variant;
   C_SEQ: Variant): LongInt;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
      end;
   except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge0_t_01_032(D_COUNT: string;
   WRK_DTE: string;
   M_INS_PER: string;
   TOT_MONY: string;
   M_REM: string;
   ID: string;
   USER_DATE: string;
   SEQ_NO: Variant;
   BID_CLS_CD: Variant;
   BID_GRP_CD: Variant;
   MAKER_CD_1: Variant;
   INS_M1: Variant;
   MAKER_CD_2: Variant;
   INS_M2: Variant;
   MAKER_CD_3: Variant;
   INS_M3: Variant;
   MAKER_CD_4: Variant;
   INS_M4: Variant;
   MAKER_CD_5: Variant;
   INS_M5: Variant;
   INS_MONY: Variant;
   INS_BO: Variant;
   T_INS_PER: Variant;
   INS_S_MONY: Variant;
   BEF_PRC: Variant;
   SER_PRC: Variant;
   SER_RAT: Variant;
   MONY: Variant;
   T_REM: Variant;
   BID_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   LINE_NO: Variant;
   CNSLT_CLS: Variant;
   C_YR: Variant;
   C_SEQ: Variant;
   D_ASSET_CLS: Variant;
   D_MTR_CD: Variant;
   D_MTR_SUBCD: Variant;
   D_INS_PRC: Variant): LongInt;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
      end;
   except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge0_t_01_033(ROW_CNT: string;
   ROW_T_CNT: string;
   APP_VEN_NO: Variant;
   BID_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   NAT_CLS: string;
   APP_DTE: string;
   APP_EVI_MONY: Variant;
   APP_TOT_MONY: string;
   BID_SEQ: string;
   REM: string;
   CASH_CD: string;
   ID: string;
   USER_DATE: string;
   BID_CLS_CD: Variant;
   BID_GRP_CD: Variant;
   APP_MONY: Variant;
   APP_RAT: Variant;
   WIN_MIN_MONY: Variant;
   WIN_MONY: Variant;
   WIN_CLS_CD: Variant;
   MAKER_CD: Variant;
   INS_MONY: Variant;
   T_REM: Variant): LongInt;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
      end;
   except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge0_t_01_033_1(ROW_CNT: string;
   APP_VEN_NO: Variant;
   BID_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   BID_SEQ: string;
   BID_CLS_CD: Variant;
   BID_GRP_CD: Variant;
   APP_MONY: Variant;
   APP_RAT: Variant;
   WIN_MIN_MONY: Variant;
   WIN_MONY: Variant;
   WIN_CLS_CD: Variant;
   MAKER_CD: Variant;
   INS_MONY: Variant;
   REM: Variant): LongInt;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
      end;
   except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge0_t_01_034(ROW_CNT: string;
   ROW_T_CNT: string;
   APP_VEN_NO: Variant;
   BID_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   NAT_CLS: string;
   APP_DTE: string;
   APP_EVI_MONY: Variant;
   APP_TOT_MONY: string;
   BID_SEQ: string;
   REM: string;
   CASH_CD: string;
   ID: string;
   USER_DATE: string;
   BID_CLS_CD: Variant;
   BID_GRP_CD: Variant;
   APP_MONY: Variant;
   APP_RAT: Variant;
   WIN_MIN_MONY: Variant;
   WIN_MONY: Variant;
   WIN_CLS_CD: Variant;
   MAKER_CD: Variant;
   INS_MONY: Variant;
   T_REM: Variant;
   StateFlag: Variant): LongInt;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
      end;
   except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge0_t_01_035(ROW_CNT: string;
   APP_VEN_NO: Variant;
   BID_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string): LongInt;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
      end;
   except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge0_t_01_036(APP_VEN_NO: string;
   BID_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string): LongInt;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
      end;
   except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge0_t_01_037(ROW_CNT: string;
   APP_TOT_MONY: string;
   ID: string;
   USER_DATE: string;
   APP_MONY: Variant;
   APP_RAT: Variant;
   WIN_MONY: Variant;
   WIN_CLS_CD: Variant;
   MAKER_CD: Variant;
   INS_MONY: Variant;
   REM: Variant;
   APP_VEN_NO: string;
   BID_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   BID_SEQ: string;
   BID_CLS_CD: Variant;
   BID_GRP_CD: Variant;
   StateFlag: Variant): LongInt;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
      end;
   except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge0_t_01_038(ROW_CNT: string;
   PROC_END_CD: string;
   PROC_END_DTE: string;
   ID: string;
   USER_DATE: string;
   WIN_VEN_CD: Variant;
   WIN_MONY: Variant;
   WIN_RAT: Variant;
   CHO_MAKER_CD: Variant;
   REM: Variant;
   NOWIN_CNT: Variant;
   MID_MAN_YN: Variant;
   END_YN: Variant;
   BID_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   BID_SEQ: string;
   LINE_NO: Variant;
   BID_CLS_CD: Variant;
   BID_GRP_CD: Variant;
   WIN_MIN_MONY: Variant;
   WIN_CLS_CD: Variant): LongInt;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
      end;
   except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge0_t_01_039(ORG_5: string;
   ROW_CNT: string;
   PRC_CONT_CLS: string;
   DEPT_CD: string;
   DEPT_CD_BAR: string;
   YR: string;
   SEQ: string;
   CONT_DTE: string;
   CNSLT_NO: string;
   REQ_DEPT_CD: string;
   VENDOR_CD: string;
   CONT_SDTE: string;
   CONT_EDTE: string;
   EXT_EDTE: string;
   CUR_UNT: string;
   CONT_MONY: string;
   MTR_CNT: string;
   EXP_NM: string;
   BID_NO: string;
   CONT_EVI_MONY: string;
   CASH_CD: string;
   REFUND_YN: string;
   CHRG: string;
   ETC_CORR: string;
   ID: string;
   USER_DATE: string;
   C_CNSLT_CLS: string;
   C_DEPT_CD: string;
   C_YR: string;
   C_SEQ: string;
   B_BID_CLS: string;
   B_DEPT_CD: string;
   B_YR: string;
   B_SEQ: string;
   CONT_END_CLS: string;
   CONT_MTR_CNT: string;
   BUY_REQ_CLS: string;
   LINE_NO: Variant;
   CNSLT_GRP_CD: Variant;
   CONT_WAY_CD: Variant;
   ASSET_CLS: Variant;
   MTR_CD: Variant;
   MTR_SUBCD: Variant;
   CASE_UNT: Variant;
   CONV_QTY: Variant;
   ACCT_CD: Variant;
   REQ_QTY: Variant;
   CONT_QTY: Variant;
   PRC: Variant;
   CONT_T_MONY: Variant;
   MAKER_CD: Variant;
   BUY_REQ_NO: Variant;
   PRC_CONT_YN: Variant;
   C_CHA_DTETM: Variant;
   C_MGT_DEPT: Variant;
   C_ACCT_CD: Variant;
   C_MTR_FRCT_CLS: Variant;
   C_DRUG_MGT_CLS: Variant;
   C_EDI_NO: Variant;
   C_INS_CLS: Variant;
   C_FEECD: Variant;
   C_SUGA_DTE: Variant;
   C_FRM_CLS: Variant;
   C_DRUG_CLS: Variant;
   C_VENDOR_CD: Variant;
   C_MAKER_CD: Variant;
   C_MTR_NM_KOR: Variant;
   C_MTR_NM_ENG2: Variant;
   C_MTR_NM_ENG1: Variant;
   C_SZ: Variant;
   C_UNT: Variant;
   C_CASE_UNT: Variant;
   C_CONV_QTY: Variant;
   C_DCMAL_YN: Variant;
   C_LST_PRC: Variant;
   C_LST_CONT_DTE: Variant;
   C_LAST_CONT_EDTE: Variant;
   C_PRC_CONT_YN: Variant;
   C_BUY_REQ_YN: Variant;
   C_INP_LIST_CD: Variant;
   C_SELF_PROD_CD: Variant;
   C_PUBL_EFT: Variant;
   C_SNUH_EFT: Variant;
   C_USE_DEPT_STCK_FLG: Variant;
   C_EQUIP_MGTNO: Variant;
   C_POSI_CD: Variant;
   C_CHK_YN: Variant;
   C_SUGA_CONF_FLAG: Variant;
   C_MGT_CLS: Variant;
   C_KIND: Variant;
   C_SAVE_CLS: Variant;
   C_REQ_PERS_NO: Variant;
   C_DRUG_GRP: Variant;
   C_CMT: Variant;
   C_AVG_USE: Variant;
   C_CUR_STCK: Variant;
   C_REG_DTE: Variant;
   C_DEL_YN: Variant;
   C_DEL_DTE: Variant;
   C_UPDT_DTE: Variant;
   C_UPDTPS: Variant): LongInt;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep, lsNextSEQ, lsCONTNO_NEW: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      (*번호 채번*)
      lsNextSEQ := get_nextSEQ(PRC_CONT_CLS, DEPT_CD, YR);
      if lsNextSEQ = '0' then
      begin
         llRc := rollback_work(ADOQuery9);
         Exit;
      end;

      with ADOQuery9 do
      begin
         if CUR_UNT = '' then
            CUR_UNT := '0';
         if CONT_MONY = '' then
            CONT_MONY := '0';
         if MTR_CNT = '' then
            MTR_CNT := '0';

         SQL.Clear;
         lsStep := '단가계약 공통 테이블[GEUNCNCT] 생성';
         SQL.Text := ' insert into GEUNCNCT  (PRC_CONT_CLS                          ' +#13
            + '                       ,DEPT_CD                               ' +#13
            + '                       ,YR                                    ' +#13
            + '                       ,SEQ                                   ' +#13
            + '                       ,CNSLT_NO                              ' +#13
            + '                       ,CONT_DTE                              ' +#13
            + '                       ,REQ_DEPT_CD                           ' +#13
            + '                       ,VENDOR_CD                             ' +#13
            + '                       ,CONT_SDTE                             ' +#13
            + '                       ,CONT_EDTE                             ' +#13
            + '                       ,EXT_EDTE                              ' +#13
            + '                       ,CUR_UNT                               ' +#13
            + '                       ,CONT_MONY                             ' +#13
            + '                       ,MTR_CNT                               ' +#13
            + '                       ,EXP_NM                                ' +#13
            + '                       ,BID_NO                                ' +#13
            + '                       ,CONT_EVI_MONY                         ' +#13
            + '                       ,CASH_CD                               ' +#13
            + '                       ,REFUND_YN                             ' +#13
            + '                       ,CHRG                                  ' +#13
            + '                       ,ETC_CORR                              ' +#13
            + '                       ,ID                                    ' +#13
            + '                       ,USER_DATE                             ' +#13
            + '                       )                                      ' +#13
            + '                values ( rtrim(''' + PRC_CONT_CLS + ''') ' +#13
            + '                       , rtrim(''' + DEPT_CD + ''') ' +#13
            + '                       , rtrim(''' + YR + ''') ' +#13
            + '                       , ' + lsNextSEQ +#13
            + '                       , rtrim(''' + CNSLT_NO + ''') ' +#13
            + '                       , rtrim(''' + CONT_DTE + ''') ' +#13
            + '                       , rtrim(''' + REQ_DEPT_CD + ''') ' +#13
            + '                       , rtrim(''' + VENDOR_CD + ''') ' +#13
            + '                       , rtrim(''' + CONT_SDTE + ''') ' +#13
            + '                       , rtrim(''' + CONT_EDTE + ''') ' +#13
            + '                       , rtrim(''' + EXT_EDTE + ''') ' +#13
            + '                       , rtrim(''' + CUR_UNT + ''') ' +#13
            + '                       , ' + CONT_MONY +#13
            + '                       , ' + MTR_CNT +#13
            + '                       , rtrim(''' + EXP_NM + ''') ' +#13
            + '                       , rtrim(''' + BID_NO + ''') ' +#13
            + '                       , ' + CONT_EVI_MONY +#13
            + '                       , rtrim(''' + CASH_CD + ''') ' +#13
            + '                       , rtrim(''' + REFUND_YN + ''') ' +#13
            + '                       , rtrim(''' + CHRG + ''') ' +#13
            + '                       , rtrim(''' + ETC_CORR + ''') ' +#13
            + '                       , rtrim(''' + ID + ''') ' +#13
            + '                       , rtrim(''' + USER_DATE + ''') ' +#13
            + '                       )                                      ';
         ExecSQL;
         (*품의서 공통 계약완료구분 설정*)
         llRc := upd_GECNSTCT01(CONT_END_CLS, CONT_MTR_CNT, C_CNSLT_CLS, C_DEPT_CD, C_YR, C_SEQ);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;

         (*관리부서별 거래처 등록*)
         llRc := ins_GEMDVNDT(REQ_DEPT_CD, VENDOR_CD);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;

         for liInx := 0 to StrToIntDef(ROW_CNT, 0) - 1 do
         begin
            if StrToIntDef(CONV_QTY[liInx], 0) = 0 then
               CONV_QTY[liInx] := '1';            //2005-01-15
            if REQ_QTY[liInx] = '' then
               REQ_QTY[liInx] := '0';
            if CONT_QTY[liInx] = '' then
               CONT_QTY[liInx] := '0';
            if PRC[liInx] = '' then
               PRC[liInx] := '0';
            if CONT_MONY[liInx] = '' then
               CONT_MONY[liInx] := '0';

            SQL.Clear;
            lsStep := '단가계약 명세 테이블[GEUNCNDT] 생성';
            SQL.Text := ' insert into GEUNCNDT  (' +#13
               + '                        PRC_CONT_CLS,                            ' +#13
               + '                        DEPT_CD,                                 ' +#13
               + '                        YR,                                      ' +#13
               + '                        SEQ,                                     ' +#13
               + '                        LINE_NO,                                 ' +#13
               + '                        CNSLT_GRP_CD,                            ' +#13
               + '                        CONT_WAY_CD,                             ' +#13
               + '                        ASSET_CLS,                               ' +#13
               + '                        MTR_CD,                                  ' +#13
               + '                        MTR_SUBCD,                               ' +#13
               + '                        CASE_UNT,                                ' +#13
               + '                        CONV_QTY,                                ' +#13
               + '                        ACCT_CD,                                 ' +#13
               + '                        CONT_DTE,                                ' +#13
               + '                        REQ_QTY,                                 ' +#13
               + '                        CONT_QTY,                                ' +#13
               + '                        PRC,                                     ' +#13
               + '                        CONT_MONY,                               ' +#13
               + '                        MAKER_CD,                                ' +#13
               + '                        BUY_REQ_NO                               ' +#13
               + '                       )                                         ' +#13
               + '                values (                                         ' +#13
               + '                        rtrim(''' + PRC_CONT_CLS + ''') ' +#13
               + '                      , rtrim(''' + DEPT_CD + ''') ' +#13
               + '                      , rtrim(''' + YR + ''') ' +#13
               + '                      , ' + lsNextSEQ +#13
               + '                      , ' + LINE_NO[liInx] +#13
               + '                      , rtrim(''' + CNSLT_GRP_CD[liInx] + ''') ' +#13
               + '                      , rtrim(''' + CONT_WAY_CD[liInx] + ''') ' +#13
               + '                      , rtrim(''' + ASSET_CLS[liInx] + ''') ' +#13
               + '                      , rtrim(''' + MTR_CD[liInx] + ''') ' +#13
               + '                      , rtrim(''' + MTR_SUBCD[liInx] + ''') ' +#13
               + '                      , rtrim(''' + CASE_UNT[liInx] + ''') ' +#13
               + '                      , ' + CONV_QTY[liInx] +#13
               + '                      , rtrim(''' + ACCT_CD[liInx] + ''') ' +#13
               + '                      , rtrim(''' + CONT_DTE + ''') ' +#13
               + '                      , ' + REQ_QTY[liInx] +#13
               + '                      , ' + CONT_QTY[liInx] +#13
               + '                      , ' + PRC[liInx] +#13
               + '                      , ' + CONT_T_MONY[liInx] +#13
               + '                      , rtrim(''' + MAKER_CD[liInx] + ''') ' +#13
               + '                      , rtrim(''' + BUY_REQ_NO[liInx] + ''') ' +#13
               + '                       )                                         ';

            SQLWriter( ADOQuery9 );

            ExecSQL;

            lsCONTNO_NEW := PRC_CONT_CLS + DEPT_CD_BAR + YR + lsNextSEQ;

            (*계약번호수정-품의서 명세 , 입찰명세 테이블 *)
            llRc := upd_CONTNO(lsCONTNO_NEW, C_CNSLT_CLS, C_DEPT_CD, C_YR, C_SEQ, ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx],
               (ORG_5 = 'N'), B_BID_CLS, B_DEPT_CD, B_YR, B_SEQ);
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;

            (*종전단가 정보 등록,수정*)
            llRc := ins_GEBFCSTT(ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx], CONT_DTE,
               CASE_UNT[liInx], CONV_QTY[liInx], VENDOR_CD, MAKER_CD[liInx],
               PRC[liInx], CNSLT_GRP_CD[liInx], BUY_REQ_CLS, CONT_SDTE, CONT_EDTE);

            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;

            (*물품코드정보 테이블수정*)
            llRc := upd_GEMTCDIT(ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx],
               VENDOR_CD, MAKER_CD[liInx], PRC[liInx], CONT_DTE, CONT_EDTE, 'Y',
               C_MGT_DEPT[liInx], C_ACCT_CD[liInx], C_MTR_FRCT_CLS[liInx], C_DRUG_MGT_CLS[liInx], C_EDI_NO[liInx], C_INS_CLS[liInx],
               C_FEECD[liInx], C_SUGA_DTE[liInx], C_FRM_CLS[liInx], C_DRUG_CLS[liInx], C_VENDOR_CD[liInx],
               C_MAKER_CD[liInx], C_MTR_NM_KOR[liInx], C_MTR_NM_ENG2[liInx], C_MTR_NM_ENG1[liInx],
               C_SZ[liInx], C_UNT[liInx], C_CASE_UNT[liInx], C_CONV_QTY[liInx], C_DCMAL_YN[liInx], C_LST_PRC[liInx],
               C_LST_CONT_DTE[liInx], C_LAST_CONT_EDTE[liInx], C_PRC_CONT_YN[liInx], C_BUY_REQ_YN[liInx],
               C_INP_LIST_CD[liInx], C_SELF_PROD_CD[liInx], C_PUBL_EFT[liInx], C_SNUH_EFT[liInx],
               C_USE_DEPT_STCK_FLG[liInx], C_EQUIP_MGTNO[liInx], C_POSI_CD[liInx], C_CHK_YN[liInx],
               C_SUGA_CONF_FLAG[liInx], C_MGT_CLS[liInx], C_KIND[liInx], C_SAVE_CLS[liInx], C_REQ_PERS_NO[liInx],
               C_DRUG_GRP[liInx], C_CMT[liInx], C_AVG_USE[liInx],
               C_CUR_STCK[liInx], C_REG_DTE[liInx], C_DEL_YN[liInx], C_DEL_DTE[liInx], C_UPDT_DTE[liInx], C_UPDTPS[liInx]);
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;

         end;
      end;
   except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := StrToInt(lsNextSEQ);
   Result := llRc;
end;

function ge0_t_01_040(ROW_CNT: string;
   PRC_CONT_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   CONT_DTE: string;
   CONT_NO: string;
   VENDOR_CD: string;
   C_CNSLT_CLS: string;
   C_DEPT_CD: string;
   C_YR: string;
   C_SEQ: string;
   B_BID_CLS: string;
   B_DEPT_CD: string;
   B_YR: string;
   B_SEQ: string;
   CONT_END_CLS: string;
   CONT_MTR_CNT: string;
   LINE_NO: Variant;
   ASSET_CLS: Variant;
   MTR_CD: Variant;
   MTR_SUBCD: Variant): LongInt;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
         SQL.Clear;
         lsStep := '단가계약공통 테이블[GEUNCNCT] 삭제';
         SQL.Text := ' delete from GEUNCNCT                             '
            + '  where PRC_CONT_CLS    = ''' + PRC_CONT_CLS + ''''
            + '    and DEPT_CD         = ''' + DEPT_CD + ''''
            + '    and YR              = ''' + YR + ''''
            + '    and SEQ             = ' + SEQ;
         ExecSQL;

         (*품의서 공통 계약완료구분 설정*)
         llRc := upd_GECNSTCT01(CONT_END_CLS, CONT_MTR_CNT, C_CNSLT_CLS, C_DEPT_CD, C_YR, C_SEQ);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;

         for liInx := 0 to StrToIntDef(ROW_CNT, 0) - 1 do
         begin
            (*단가계약명세 테이블 삭제*)
            llRc := del_GEUNCNDT(PRC_CONT_CLS, DEPT_CD, YR, SEQ, LINE_NO[liInx]);
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;

            (*계약번호수정-품의서 명세 , 입찰명세 테이블 *)
            llRc := upd_CONTNO(CONT_NO, C_CNSLT_CLS, C_DEPT_CD, C_YR, C_SEQ, ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx],
               TRUE, B_BID_CLS, B_DEPT_CD, B_YR, B_SEQ);
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;

            (*종전단가 정보 삭제*)
            llRc := del_GEBFCSTT(ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx], CONT_DTE);
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;

         end;
      end;
   except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge0_t_01_041(CONT_MONY: string;
   MTR_CNT: string;
   EXP_NM: string;
   CONT_EVI_MONY: string;
   CHRG: string;
   ID: string;
   USER_DATE: string;
   PRC_CONT_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   CONT_NO: string;
   VENDOR_CD: string;
   C_CNSLT_CLS: string;
   C_DEPT_CD: string;
   C_YR: string;
   C_SEQ: string;
   B_BID_CLS: string;
   B_DEPT_CD: string;
   B_YR: string;
   B_SEQ: string;
   CONT_END_CLS: string;
   CONT_MTR_CNT: string;
   LINE_NO: string;
   ASSET_CLS: string;
   MTR_CD: string;
   MTR_SUBCD: string): LongInt;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
         (*단가계약공통 테이블 수정*)
         llRc := upd_GEUNCNCT01(CONT_MONY, MTR_CNT, EXP_NM, CONT_EVI_MONY, CHRG, ID, USER_DATE, PRC_CONT_CLS, DEPT_CD, YR, SEQ);

         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;
         (*품의서 공통 계약완료구분 설정*)
         llRc := upd_GECNSTCT01(CONT_END_CLS, CONT_MTR_CNT, C_CNSLT_CLS, C_DEPT_CD, C_YR, C_SEQ);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;

         (*단가계약명세 테이블 삭제*)
         llRc := del_GEUNCNDT(PRC_CONT_CLS, DEPT_CD, YR, SEQ, LINE_NO);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;

         (*계약번호수정-품의서 명세 , 입찰명세 테이블 *)
         llRc := upd_CONTNO(CONT_NO, C_CNSLT_CLS, C_DEPT_CD, C_YR, C_SEQ, ASSET_CLS, MTR_CD, MTR_SUBCD,
            TRUE, B_BID_CLS, B_DEPT_CD, B_YR, B_SEQ);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;

      end;
   except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge0_t_01_042(ROW_CNT: string;
   CONT_DTE: string;
   CONT_OLD_DTE: string;
   VENDOR_CD: string;
   CONT_SDTE: string;
   CONT_EDTE: string;
   EXT_EDTE: string;
   CUR_UNT: string;
   CONT_MONY: string;
   EXP_NM: string;
   CONT_EVI_MONY: string;
   CASH_CD: string;
   REFUND_YN: string;
   CHRG: string;
   ETC_CORR: string;
   ID: string;
   USER_DATE: string;
   PRC_CONT_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   BUY_REQ_CLS: string;
   CONT_QTY: Variant;
   PRC: Variant;
   CONT_T_MONY: Variant;
   MAKER_CD: Variant;
   LINE_NO: Variant;
   CNSLT_GRP_CD: Variant;
   ASSET_CLS: Variant;
   MTR_CD: Variant;
   MTR_SUBCD: Variant;
   PRC_CONT_YN: Variant;
   C_CHA_DTETM: Variant;
   C_MGT_DEPT: Variant;
   C_ACCT_CD: Variant;
   C_MTR_FRCT_CLS: Variant;
   C_DRUG_MGT_CLS: Variant;
   C_EDI_NO: Variant;
   C_INS_CLS: Variant;
   C_FEECD: Variant;
   C_SUGA_DTE: Variant;
   C_FRM_CLS: Variant;
   C_DRUG_CLS: Variant;
   C_VENDOR_CD: Variant;
   C_MAKER_CD: Variant;
   C_MTR_NM_KOR: Variant;
   C_MTR_NM_ENG2: Variant;
   C_MTR_NM_ENG1: Variant;
   C_SZ: Variant;
   C_UNT: Variant;
   C_CASE_UNT: Variant;
   C_CONV_QTY: Variant;
   C_DCMAL_YN: Variant;
   C_LST_PRC: Variant;
   C_LST_CONT_DTE: Variant;
   C_LAST_CONT_EDTE: Variant;
   C_PRC_CONT_YN: Variant;
   C_BUY_REQ_YN: Variant;
   C_INP_LIST_CD: Variant;
   C_SELF_PROD_CD: Variant;
   C_PUBL_EFT: Variant;
   C_SNUH_EFT: Variant;
   C_USE_DEPT_STCK_FLG: Variant;
   C_EQUIP_MGTNO: Variant;
   C_POSI_CD: Variant;
   C_CHK_YN: Variant;
   C_SUGA_CONF_FLAG: Variant;
   C_MGT_CLS: Variant;
   C_KIND: Variant;
   C_SAVE_CLS: Variant;
   C_REQ_PERS_NO: Variant;
   C_DRUG_GRP: Variant;
   C_CMT: Variant;
   C_AVG_USE: Variant;
   C_CUR_STCK: Variant;
   C_REG_DTE: Variant;
   C_DEL_YN: Variant;
   C_DEL_DTE: Variant;
   C_UPDT_DTE: Variant;
   C_UPDTPS: Variant): LongInt;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin

         (*단가계약공통 테이블 수정*)
         llRc := upd_GEUNCNCT(CONT_DTE, VENDOR_CD, CONT_SDTE, CONT_EDTE, EXT_EDTE, CUR_UNT,
            CONT_MONY, EXP_NM, CONT_EVI_MONY, CASH_CD, REFUND_YN, CHRG, ETC_CORR, ID,
            USER_DATE, PRC_CONT_CLS, DEPT_CD, YR, SEQ);

         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;

         for liInx := 0 to StrToIntDef(ROW_CNT, 0) - 1 do
         begin
            if CONT_QTY[liInx] = '' then
               CONT_QTY[liInx] := '0';
            if PRC[liInx] = '' then
               PRC[liInx] := '0';
            if CONT_T_MONY[liInx] = '' then
               CONT_T_MONY[liInx] := '0';

            SQl.Clear;
            lsStep := '단가계약명세 테이블[GEUNCNDT] 수정';
            SQL.Text := ' update GEUNCNDT                                                   '
               + '    set                                                            '
               + '        CONT_DTE             =  rtrim(''' + CONT_DTE + ''') '
               + '      , CONT_QTY             =  ' + CONT_QTY[liInx]
               + '      , PRC                  =  ' + PRC[liInx]
               + '      , CONT_MONY            =  ' + CONT_T_MONY[liInx]
               + '      , MAKER_CD             =  rtrim(''' + MAKER_CD[liInx] + ''') '
               + ' where  PRC_CONT_CLS         =  rtrim(''' + PRC_CONT_CLS + ''') '
               + '   and  DEPT_CD              =  rtrim(''' + DEPT_CD + ''') '
               + '   and  YR                   =  rtrim(''' + YR + ''') '
               + '   and  SEQ                  =  ' + SEQ
               + '   and  LINE_NO              =  ' + LINE_NO[liInx];

            ExecSQL;

            (*수정대상계약의 종전단가정보를 조회하여 삭제한다 *)
            llRc := del_GEBFCSTT(ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx], CONT_OLD_DTE);
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;

            (*종전단가 정보 등록,수정*)
            llRc := ins_GEBFCSTT(ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx], CONT_DTE,
               C_CASE_UNT[liInx], C_CONV_QTY[liInx], VENDOR_CD, MAKER_CD[liInx],
               PRC[liInx], CNSLT_GRP_CD[liInx], BUY_REQ_CLS, CONT_SDTE, CONT_EDTE);

            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;

            (*물품코드정보 테이블수정*)
            llRc := upd_GEMTCDIT(ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx],
               VENDOR_CD, MAKER_CD[liInx], PRC[liInx], CONT_DTE, CONT_EDTE, 'Y',
               C_MGT_DEPT[liInx], C_ACCT_CD[liInx], C_MTR_FRCT_CLS[liInx], C_DRUG_MGT_CLS[liInx], C_EDI_NO[liInx], C_INS_CLS[liInx],
               C_FEECD[liInx], C_SUGA_DTE[liInx], C_FRM_CLS[liInx], C_DRUG_CLS[liInx], C_VENDOR_CD[liInx],
               C_MAKER_CD[liInx], C_MTR_NM_KOR[liInx], C_MTR_NM_ENG2[liInx], C_MTR_NM_ENG1[liInx],
               C_SZ[liInx], C_UNT[liInx], C_CASE_UNT[liInx], C_CONV_QTY[liInx], C_DCMAL_YN[liInx], C_LST_PRC[liInx],
               C_LST_CONT_DTE[liInx], C_LAST_CONT_EDTE[liInx], C_PRC_CONT_YN[liInx], C_BUY_REQ_YN[liInx],
               C_INP_LIST_CD[liInx], C_SELF_PROD_CD[liInx], C_PUBL_EFT[liInx], C_SNUH_EFT[liInx],
               C_USE_DEPT_STCK_FLG[liInx], C_EQUIP_MGTNO[liInx], C_POSI_CD[liInx], C_CHK_YN[liInx],
               C_SUGA_CONF_FLAG[liInx], C_MGT_CLS[liInx], C_KIND[liInx], C_SAVE_CLS[liInx], C_REQ_PERS_NO[liInx],
               C_DRUG_GRP[liInx], C_CMT[liInx], C_AVG_USE[liInx],
               C_CUR_STCK[liInx], C_REG_DTE[liInx], C_DEL_YN[liInx], C_DEL_DTE[liInx], C_UPDT_DTE[liInx], C_UPDTPS[liInx]);
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;
         end;
      end;
   except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge0_t_01_043(ORG_5: string;
   ROW_CNT: string;
   CONT_SEND_CD: string;
   DEPT_CD: string;
   DEPT_CD_BAR: string;
   YR: string;
   SEQ: string;
   REQ_DEPT_CD: string;
   CNSLT_NO: string;
   BID_NO: string;
   NAT_YN: string;
   CONT_DTE: string;
   VENDOR_CD: string;
   CONT_WAY_CD: string;
   CONT_SDTE: string;
   CONT_EDTE: string;
   CUR_UNT: string;
   CONT_MONY: string;
   MTR_CNT: string;
   EXP_NM: string;
   OCC_CD: string;
   SEND_END_CD: string;
   CONT_CLS: string;
   CONT_EVI_MONY: string;
   CASH_CD: string;
   REFUND_YN: string;
   CHRG: string;
   ID: string;
   USER_DATE: string;
   LINE_NO: Variant;
   CNSLT_GRP_CD: Variant;
   ASSET_CLS: Variant;
   MTR_CD: Variant;
   MTR_SUBCD: Variant;
   CASE_UNT: Variant;
   CONV_QTY: Variant;
   ACCT_CD: Variant;
   REQ_QTY: Variant;
   CONT_POINT_QTY: Variant;
   PRC: Variant;
   MONY: Variant;
   MAKER_CD: Variant;
   ACPTNO: Variant;
   FXASSET_MGTNO: Variant;
   C_CNSLT_CLS: string;
   C_DEPT_CD: string;
   C_YR: string;
   C_SEQ: string;
   B_BID_CLS: string;
   B_DEPT_CD: string;
   B_YR: string;
   B_SEQ: string;
   CONT_END_CLS: string;
   CONT_MTR_CNT: string;
   BUY_REQ_CLS: string;
   PRC_CONT_YN: Variant;
   C_CHA_DTETM: Variant;
   C_MGT_DEPT: Variant;
   C_ACCT_CD: Variant;
   C_MTR_FRCT_CLS: Variant;
   C_DRUG_MGT_CLS: Variant;
   C_EDI_NO: Variant;
   C_INS_CLS: Variant;
   C_FEECD: Variant;
   C_SUGA_DTE: Variant;
   C_FRM_CLS: Variant;
   C_DRUG_CLS: Variant;
   C_VENDOR_CD: Variant;
   C_MAKER_CD: Variant;
   C_MTR_NM_KOR: Variant;
   C_MTR_NM_ENG2: Variant;
   C_MTR_NM_ENG1: Variant;
   C_SZ: Variant;
   C_UNT: Variant;
   C_CASE_UNT: Variant;
   C_CONV_QTY: Variant;
   C_DCMAL_YN: Variant;
   C_LST_PRC: Variant;
   C_LST_CONT_DTE: Variant;
   C_LAST_CONT_EDTE: Variant;
   C_PRC_CONT_YN: Variant;
   C_BUY_REQ_YN: Variant;
   C_INP_LIST_CD: Variant;
   C_SELF_PROD_CD: Variant;
   C_PUBL_EFT: Variant;
   C_SNUH_EFT: Variant;
   C_USE_DEPT_STCK_FLG: Variant;
   C_EQUIP_MGTNO: Variant;
   C_POSI_CD: Variant;
   C_CHK_YN: Variant;
   C_SUGA_CONF_FLAG: Variant;
   C_MGT_CLS: Variant;
   C_KIND: Variant;
   C_SAVE_CLS: Variant;
   C_REQ_PERS_NO: Variant;
   C_DRUG_GRP: Variant;
   C_CMT: Variant;
   C_AVG_USE: Variant;
   C_CUR_STCK: Variant;
   C_REG_DTE: Variant;
   C_DEL_YN: Variant;
   C_DEL_DTE: Variant;
   C_UPDT_DTE: Variant;
   C_UPDTPS: Variant;
   BUD_AGRE_NO: string): LongInt;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep, lsNextSEQ, lsCONTNO_NEW: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      (*번호 채번*)
      lsNextSEQ := get_nextSEQ(CONT_SEND_CD, DEPT_CD, YR);
      if lsNextSEQ = '0' then
      begin
         llRc := rollback_work(ADOQuery9);
         Exit;
      end;
      with ADOQuery9 do
      begin
         if CONT_MONY = '' then
            CONT_MONY := '0';
         if MTR_CNT = '' then
            MTR_CNT := '0';
         if CONT_EVI_MONY = '' then
            CONT_EVI_MONY := '0';

         SQL.Clear;
         lsStep := '계약/납품지시공통 테이블[GECDCMNT] 생성';
         SQL.Text := ' insert into GECDCMNT (CONT_SEND_CD,                     '
            + '                       DEPT_CD,                          '
            + '                       YR,                               '
            + '                       SEQ,                              '
            + '                       REQ_DEPT_CD,                      '
            + '                       CNSLT_NO,                         '
            + '                       BID_NO,                           '
            + '                       NAT_YN,                           '
            + '                       CONT_DTE,                         '
            + '                       VENDOR_CD,                        '
            + '                       CONT_WAY_CD,                      '
            + '                       CONT_SDTE,                        '
            + '                       CONT_EDTE,                        '
            + '                       CUR_UNT,                          '
            + '                       CONT_MONY,                        '
            + '                       MTR_CNT,                          '
            + '                       EXP_NM,                           '
            + '                       OCC_CD,                           '
            + '                       SEND_END_CD,                      '
            + '                       CONT_CLS,                         '
            + '                       CONT_EVI_MONY,                    '
            + '                       CASH_CD,                          '
            + '                       REFUND_YN,                        '
            + '                       CHRG,                             '
            + '                       ID,                               '
            + '                       USER_DATE,                        '
            + '                       BUD_AGRE_NO                       '
            + '                      )                                  '
            + '               values (                                  '
            + '                       rtrim(''' + CONT_SEND_CD + ''') '
            + '                     , rtrim(''' + DEPT_CD + ''') '
            + '                     , rtrim(''' + YR + ''') '
            + '                     , ' + lsNextSEQ
            + '                     , rtrim(''' + REQ_DEPT_CD + ''') '
            + '                     , rtrim(''' + CNSLT_NO + ''') '
            + '                     , rtrim(''' + BID_NO + ''') '
            + '                     , rtrim(''' + NAT_YN + ''') '
            + '                     , rtrim(''' + CONT_DTE + ''') '
            + '                     , rtrim(''' + VENDOR_CD + ''') '
            + '                     , rtrim(''' + CONT_WAY_CD + ''') '
            + '                     , rtrim(''' + CONT_SDTE + ''') '
            + '                     , rtrim(''' + CONT_EDTE + ''') '
            + '                     , rtrim(''' + CUR_UNT + ''') '
            + '                     , ' + CONT_MONY
            + '                     , ' + MTR_CNT
            + '                     , rtrim(''' + EXP_NM + ''') '
            + '                     , rtrim(''' + OCC_CD + ''') '
            + '                     , rtrim(''' + SEND_END_CD + ''') '
            + '                     , rtrim(''' + CONT_CLS + ''') '
            + '                     , ' + CONT_EVI_MONY
            + '                     , rtrim(''' + CASH_CD + ''') '
            + '                     , rtrim(''' + REFUND_YN + ''') '
            + '                     , rtrim(''' + CHRG + ''') '
            + '                     , rtrim(''' + ID + ''') '
            + '                     , rtrim(''' + USER_DATE + ''') '
            + '                     , rtrim(''' + BUD_AGRE_NO + ''') '
            + '                      )                                  ';

         ExecSQL;

         (*품의서 공통 계약완료구분 설정*)
         llRc := upd_GECNSTCT01(CONT_END_CLS, CONT_MTR_CNT, C_CNSLT_CLS, C_DEPT_CD, C_YR, C_SEQ);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;

         (*관리부서별 거래처 등록*)
         llRc := ins_GEMDVNDT(REQ_DEPT_CD, VENDOR_CD);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;

         for liInx := 0 to StrToIntDef(ROW_CNT, 0) - 1 do
         begin
            if CONV_QTY[liInx] = '' then
               CONV_QTY[liInx] := '0';
            if REQ_QTY[liInx] = '' then
               REQ_QTY[liInx] := '0';
            if CONT_POINT_QTY[liInx] = '' then
               CONT_POINT_QTY[liInx] := '0';
            if PRC[liInx] = '' then
               PRC[liInx] := '0';
            if MONY[liInx] = '' then
               MONY[liInx] := '0';

            SQL.Clear;
            lsStep := '계약/납품지시 명세 테이블[GECDDETT] 생성';
            SQL.Text := ' insert into GECDDETT (CONT_SEND_CD,                   '
               + '                       DEPT_CD,                        '
               + '                       YR,                             '
               + '                       SEQ,                            '
               + '                       LINE_NO,                        '
               + '                       CNSLT_GRP_CD,                   '
               + '                       ASSET_CLS,                      '
               + '                       MTR_CD,                         '
               + '                       MTR_SUBCD,                      '
               + '                       CASE_UNT,                       '
               + '                       CONV_QTY,                       '
               + '                       ACCT_CD,                        '
               + '                       REQ_QTY,                        '
               + '                       CONT_POINT_QTY,                 '
               + '                       PRC,                            '
               + '                       MONY,                           '
               + '                       MAKER_CD,                       '
               + '                       ACPTNO,                         '
               + '                       FXASSET_MGTNO,                  '
               + '                       BUD_AGRE_NO                     '
               + '                       )                               '
               + '              select rtrim(''' + CONT_SEND_CD + ''')  '
               + '                   , rtrim(''' + DEPT_CD + ''')  '
               + '                   , rtrim(''' + YR + ''')  '
               + '                   , ' + lsNextSEQ
               + '                   , isnull(max(LINE_NO) ,0) + 1       '
               + '                   , rtrim(''' + CNSLT_GRP_CD[liInx] + ''')  '
               + '                   , rtrim(''' + ASSET_CLS[liInx] + ''')  '
               + '                   , rtrim(''' + MTR_CD[liInx] + ''')  '
               + '                   , rtrim(''' + MTR_SUBCD[liInx] + ''')  '
               + '                   , rtrim(''' + CASE_UNT[liInx] + ''')  '
               + '                   , ' + CONV_QTY[liInx]
               + '                   , rtrim(''' + ACCT_CD[liInx] + ''')  '
               + '                   , ' + REQ_QTY[liInx]
               + '                   , ' + CONT_POINT_QTY[liInx]
               + '                   , ' + PRC[liInx]
               + '                   , ' + MONY[liInx]
               + '                   , rtrim(''' + MAKER_CD[liInx] + ''')  '
               + '                   , rtrim(''' + ACPTNO[liInx] + ''')  '
               + '                   , rtrim(''' + FXASSET_MGTNO[liInx] + ''')  '
               + '                   , rtrim(''' + BUD_AGRE_NO + ''')         '
               + '             from  GECDDETT                                    '
               + '            where  CONT_SEND_CD = rtrim(''' + CONT_SEND_CD + ''') '
               + '              and  DEPT_CD      = rtrim(''' + DEPT_CD + ''') '
               + '              and  YR           = rtrim(''' + YR + ''') '
               + '              and  SEQ          = ' + lsNextSEQ;
            ExecSQL;

            lsCONTNO_NEW := CONT_SEND_CD + DEPT_CD_BAR + YR + lsNextSEQ;
            (*계약번호수정-품의서 명세 , 입찰명세 테이블 *)
            llRc := upd_CONTNO(lsCONTNO_NEW, C_CNSLT_CLS, C_DEPT_CD, C_YR, C_SEQ, ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx],
               (ORG_5 = 'N'), B_BID_CLS, B_DEPT_CD, B_YR, B_SEQ);
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;

            (*종전단가 정보 등록,수정*)
            llRc := ins_GEBFCSTT(ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx], CONT_DTE,
               CASE_UNT[liInx], CONV_QTY[liInx], VENDOR_CD, MAKER_CD[liInx],
               PRC[liInx], CNSLT_GRP_CD[liInx], BUY_REQ_CLS, CONT_SDTE, CONT_EDTE);

            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;

            (*물품코드정보 테이블수정*)
            llRc := upd_GEMTCDIT(ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx],
               VENDOR_CD, MAKER_CD[liInx], PRC[liInx], CONT_DTE, CONT_EDTE, '',
               C_MGT_DEPT[liInx], C_ACCT_CD[liInx], C_MTR_FRCT_CLS[liInx], C_DRUG_MGT_CLS[liInx], C_EDI_NO[liInx], C_INS_CLS[liInx],
               C_FEECD[liInx], C_SUGA_DTE[liInx], C_FRM_CLS[liInx], C_DRUG_CLS[liInx], C_VENDOR_CD[liInx],
               C_MAKER_CD[liInx], C_MTR_NM_KOR[liInx], C_MTR_NM_ENG2[liInx], C_MTR_NM_ENG1[liInx],
               C_SZ[liInx], C_UNT[liInx], C_CASE_UNT[liInx], C_CONV_QTY[liInx], C_DCMAL_YN[liInx], C_LST_PRC[liInx],
               C_LST_CONT_DTE[liInx], C_LAST_CONT_EDTE[liInx], C_PRC_CONT_YN[liInx], C_BUY_REQ_YN[liInx],
               C_INP_LIST_CD[liInx], C_SELF_PROD_CD[liInx], C_PUBL_EFT[liInx], C_SNUH_EFT[liInx],
               C_USE_DEPT_STCK_FLG[liInx], C_EQUIP_MGTNO[liInx], C_POSI_CD[liInx], C_CHK_YN[liInx],
               C_SUGA_CONF_FLAG[liInx], C_MGT_CLS[liInx], C_KIND[liInx], C_SAVE_CLS[liInx], C_REQ_PERS_NO[liInx],
               C_DRUG_GRP[liInx], C_CMT[liInx], C_AVG_USE[liInx],
               C_CUR_STCK[liInx], C_REG_DTE[liInx], C_DEL_YN[liInx], C_DEL_DTE[liInx], C_UPDT_DTE[liInx], C_UPDTPS[liInx]);
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;
         end;
      end;
   except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := StrToIntDef(lsNextSEQ, 0);
   Result := llRc;
end;

function ge0_t_01_044(ROW_CNT: string;
   CONT_SEND_CD: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   CONT_DTE: string;
   CONT_NO: string;
   VENDOR_CD: string;
   C_CNSLT_CLS: string;
   C_DEPT_CD: string;
   C_YR: string;
   C_SEQ: string;
   B_BID_CLS: string;
   B_DEPT_CD: string;
   B_YR: string;
   B_SEQ: string;
   CONT_END_CLS: string;
   CONT_MTR_CNT: string;
   LINE_NO: Variant;
   ASSET_CLS: Variant;
   MTR_CD: Variant;
   MTR_SUBCD: Variant): LongInt;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
         SQL.Clear;
         lsStep := '계약/납품지시 공통 테이블[GECDCMNT] 삭제';
         SQL.Text := ' delete from GECDCMNT                           '
            + '  where CONT_SEND_CD  = ''' + CONT_SEND_CD + ''''
            + '    and DEPT_CD       = ''' + DEPT_CD + ''''
            + '    and YR            = ''' + YR + ''''
            + '    and SEQ           = ' + SEQ;
         ExecSQL;

         (*품의서 공통 계약완료구분 설정*)
         llRc := upd_GECNSTCT01(CONT_END_CLS, CONT_MTR_CNT, C_CNSLT_CLS, C_DEPT_CD, C_YR, C_SEQ);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;

         for liInx := 0 to StrToIntDef(ROW_CNT, 0) - 1 do
         begin
            (*계약/납품지시 명세 삭제*)
            llRc := del_GECDDETT(CONT_SEND_CD, DEPT_CD, YR, SEQ, LINE_NO[liInx]);
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;

            (* 계약번호수정-품의서 명세 , 입찰명세 테이블 *)
            llRc := upd_CONTNO(CONT_NO, C_CNSLT_CLS, C_DEPT_CD, C_YR, C_SEQ, ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx],
               (B_BID_CLS = 'B'), B_BID_CLS, B_DEPT_CD, B_YR, B_SEQ);
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;

            (*종전단가 정보 삭제*)
            llRc := del_GEBFCSTT(ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx], CONT_DTE);
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;

         end;
      end;
   except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge0_t_01_045(CONT_MONY: string;
   MTR_CNT: string;
   EXP_NM: string;
   CONT_EVI_MONY: string;
   CHRG: string;
   ID: string;
   USER_DATE: string;
   CONT_SEND_CD: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   CONT_NO: string;
   VENDOR_CD: string;
   C_CNSLT_CLS: string;
   C_DEPT_CD: string;
   C_YR: string;
   C_SEQ: string;
   B_BID_CLS: string;
   B_DEPT_CD: string;
   B_YR: string;
   B_SEQ: string;
   CONT_END_CLS: string;
   CONT_MTR_CNT: string;
   LINE_NO: string;
   ASSET_CLS: string;
   MTR_CD: string;
   MTR_SUBCD: string): LongInt;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
         (* 일반계약 공통	UPDATE *)
         llRc := upd_GECDCMNT01(CONT_MONY, MTR_CNT, EXP_NM, CONT_EVI_MONY, CHRG, ID, USER_DATE, CONT_SEND_CD, DEPT_CD, YR, SEQ);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;

         (*품의서 공통 계약완료구분 설정*)
         llRc := upd_GECNSTCT01(CONT_END_CLS, CONT_MTR_CNT, C_CNSLT_CLS, C_DEPT_CD, C_YR, C_SEQ);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;
         (*계약/납품지시 명세 삭제*)
         llRc := del_GECDDETT(CONT_SEND_CD, DEPT_CD, YR, SEQ, LINE_NO);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;

         (*계약번호수정-품의서 명세 , 입찰명세 테이블 *)
         llRc := upd_CONTNO(CONT_NO, C_CNSLT_CLS, C_DEPT_CD, C_YR, C_SEQ, ASSET_CLS, MTR_CD, MTR_SUBCD,
            TRUE, B_BID_CLS, B_DEPT_CD, B_YR, B_SEQ);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;

      end;
   except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge0_t_01_046(ROW_CNT: string;
   CONT_OLD_DTE: string;
   CONT_DTE: string;
   VENDOR_CD: string;
   CONT_WAY_CD: string;
   CONT_SDTE: string;
   CONT_EDTE: string;
   CUR_UNT: string;
   CONT_MONY: string;
   MTR_CNT: string;
   EXP_NM: string;
   CONT_EVI_MONY: string;
   CASH_CD: string;
   REFUND_YN: string;
   CHRG: string;
   ID: string;
   USER_DATE: string;
   CONT_SEND_CD: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   BUY_REQ_CLS: string;
   CONT_POINT_QTY: Variant;
   PRC: Variant;
   MONY: Variant;
   MAKER_CD: Variant;
   LINE_NO: Variant;
   CNSLT_GRP_CD: Variant;
   ASSET_CLS: Variant;
   MTR_CD: Variant;
   MTR_SUBCD: Variant;
   PRC_CONT_YN: Variant;
   C_CHA_DTETM: Variant;
   C_MGT_DEPT: Variant;
   C_ACCT_CD: Variant;
   C_MTR_FRCT_CLS: Variant;
   C_DRUG_MGT_CLS: Variant;
   C_EDI_NO: Variant;
   C_INS_CLS: Variant;
   C_FEECD: Variant;
   C_SUGA_DTE: Variant;
   C_FRM_CLS: Variant;
   C_DRUG_CLS: Variant;
   C_VENDOR_CD: Variant;
   C_MAKER_CD: Variant;
   C_MTR_NM_KOR: Variant;
   C_MTR_NM_ENG2: Variant;
   C_MTR_NM_ENG1: Variant;
   C_SZ: Variant;
   C_UNT: Variant;
   C_CASE_UNT: Variant;
   C_CONV_QTY: Variant;
   C_DCMAL_YN: Variant;
   C_LST_PRC: Variant;
   C_LST_CONT_DTE: Variant;
   C_LAST_CONT_EDTE: Variant;
   C_PRC_CONT_YN: Variant;
   C_BUY_REQ_YN: Variant;
   C_INP_LIST_CD: Variant;
   C_SELF_PROD_CD: Variant;
   C_PUBL_EFT: Variant;
   C_SNUH_EFT: Variant;
   C_USE_DEPT_STCK_FLG: Variant;
   C_EQUIP_MGTNO: Variant;
   C_POSI_CD: Variant;
   C_CHK_YN: Variant;
   C_SUGA_CONF_FLAG: Variant;
   C_MGT_CLS: Variant;
   C_KIND: Variant;
   C_SAVE_CLS: Variant;
   C_REQ_PERS_NO: Variant;
   C_DRUG_GRP: Variant;
   C_CMT: Variant;
   C_AVG_USE: Variant;
   C_CUR_STCK: Variant;
   C_REG_DTE: Variant;
   C_DEL_YN: Variant;
   C_DEL_DTE: Variant;
   C_UPDT_DTE: Variant;
   C_UPDTPS: Variant): LongInt;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
         (*계약/납품 공통테이블[GECDCMNT] 수정*)
         llRc := upd_GECDCMNT(CONT_DTE, VENDOR_CD, CONT_WAY_CD, CONT_SDTE, CONT_EDTE, CUR_UNT, CONT_MONY, MTR_CNT,
            EXP_NM, CONT_EVI_MONY, CASH_CD, REFUND_YN, CHRG, ID, USER_DATE, CONT_SEND_CD, DEPT_CD, YR, SEQ);

         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;

         for liInx := 0 to StrToIntDef(ROW_CNT, 0) - 1 do
         begin
            SQL.Clear;
            if CONT_POINT_QTY[liInx] = '' then
               CONT_POINT_QTY[liInx] := '0';
            if PRC[liInx] = '' then
               PRC[liInx] := '0';
            if MONY[liInx] = '' then
               MONY[liInx] := '0';

            lsStep := '계약/납품지시 명세 테이블[GECDDETT] 수정';
            SQL.Text := ' update GECDDETT                                          '
               + '    set CONT_POINT_QTY     = ' + CONT_POINT_QTY[liInx]
               + '      , PRC                = ' + PRC[liInx]
               + '      , MONY               = ' + MONY[liInx]
               + '      , MAKER_CD           = ''' + MAKER_CD[liInx] + ''''
               + '  where CONT_SEND_CD       = ''' + CONT_SEND_CD + ''''
               + '    and DEPT_CD            = ''' + DEPT_CD + ''''
               + '    and YR                 = ''' + YR + ''''
               + '    and SEQ                = ' + SEQ
               + '    and LINE_NO            = ' + LINE_NO[liInx];
            ExecSQL;

            (*수정대상계약의 종전단가정보를 조회하여 삭제한다 *)
            llRc := del_GEBFCSTT(ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx], CONT_OLD_DTE);
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;

            (*종전단가 정보 등록,수정*)
            llRc := ins_GEBFCSTT(ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx], CONT_DTE,
               C_CASE_UNT[liInx], C_CONV_QTY[liInx], VENDOR_CD, MAKER_CD[liInx],
               PRC[liInx], CNSLT_GRP_CD[liInx], BUY_REQ_CLS, CONT_SDTE, CONT_EDTE);

            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;

            (*물품코드정보 테이블수정*)
            llRc := upd_GEMTCDIT(ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx],
               VENDOR_CD, MAKER_CD[liInx], PRC[liInx], CONT_DTE, CONT_EDTE, '',
               C_MGT_DEPT[liInx], C_ACCT_CD[liInx], C_MTR_FRCT_CLS[liInx], C_DRUG_MGT_CLS[liInx], C_EDI_NO[liInx], C_INS_CLS[liInx],
               C_FEECD[liInx], C_SUGA_DTE[liInx], C_FRM_CLS[liInx], C_DRUG_CLS[liInx], C_VENDOR_CD[liInx],
               C_MAKER_CD[liInx], C_MTR_NM_KOR[liInx], C_MTR_NM_ENG2[liInx], C_MTR_NM_ENG1[liInx],
               C_SZ[liInx], C_UNT[liInx], C_CASE_UNT[liInx], C_CONV_QTY[liInx], C_DCMAL_YN[liInx], C_LST_PRC[liInx],
               C_LST_CONT_DTE[liInx], C_LAST_CONT_EDTE[liInx], C_PRC_CONT_YN[liInx], C_BUY_REQ_YN[liInx],
               C_INP_LIST_CD[liInx], C_SELF_PROD_CD[liInx], C_PUBL_EFT[liInx], C_SNUH_EFT[liInx],
               C_USE_DEPT_STCK_FLG[liInx], C_EQUIP_MGTNO[liInx], C_POSI_CD[liInx], C_CHK_YN[liInx],
               C_SUGA_CONF_FLAG[liInx], C_MGT_CLS[liInx], C_KIND[liInx], C_SAVE_CLS[liInx], C_REQ_PERS_NO[liInx],
               C_DRUG_GRP[liInx], C_CMT[liInx], C_AVG_USE[liInx],
               C_CUR_STCK[liInx], C_REG_DTE[liInx], C_DEL_YN[liInx], C_DEL_DTE[liInx], C_UPDT_DTE[liInx], C_UPDTPS[liInx]);
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;

         end;
      end;
   except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge0_t_01_047(ROW_CNT: string;
   MTR_CD: Variant;
   BUY_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   LINE_NO: Variant): LongInt;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
         for liInx := 0 to StrToIntDef(ROW_CNT, 0) - 1 do
         begin
            SQL.Clear;
            lsStep := ' 구매요구명세자산테이블[GEBRDEST] 수정';
            SQL.Text := ' update GEBRDEST                          '
               + '    set MTR_CD     =  ''' + MTR_CD[liInx] + ''''
               + '  where BUY_CLS    =  ''' + BUY_CLS + ''''
               + '    and DEPT_CD    =  ''' + DEPT_CD + ''''
               + '    and YR         =  ''' + YR + ''''
               + '    and SEQ        =  ' + SEQ
               + '    and LINE_NO    =  ' + LINE_NO[liInx];
            ExecSQL;
         end;
      end;
   except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge0_t_01_048(CNSLT_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   LINE_NO: Variant;
   CNSLT_CLS_CD: Variant;
   CNSLT_GRP: Variant;
   ASSET_CLS: Variant;
   MTR_CD: Variant;
   MTR_SUBCD: Variant;
   CASE_UNT: Variant;
   CONV_QTY: Variant;
   CONSULT_QTY: Variant;
   CNSLT_PRC: Variant;
   CNSLT_MONY: Variant;
   BUY_REQ_NO: Variant;
   CONT_NO: Variant;
   ACPTNO: Variant;
   BUY_REQ_QTY: Variant;
   BID_NO: string;
   RE_CNSLT_YN: string;
   B_BID_NO: string;
   LOW_APP_MONY: string;
   OCC_WRK_DTE: string;
   EXP_NM: string;
   PURPOSE: string;
   REM: string;
   BUY_REQ_CLS: string;
   CONT_WAY_CD: string;
   NAT_CLS: string;
   TOT_MONY: string;
   MTR_CNT: string;
   CONT_END_CLS: string;
   CNSLT_REG_CLS: string;
   CONT_MTR_CNT: string;
   BUY_REQ_DEPT: string;
   BUD_MONY_CD: string;
   ID: string;
   USER_DATE: string;
   row_cnt: string;
   BID_CLS1: string;
   DEPT_CD1: string;
   YR1: string;
   SEQ1: string): LongInt;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
      end;
   except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge0_t_01_049(CNSLT_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   BID_CLS1: string;
   DEPT_CD1: string;
   YR1: string;
   SEQ1: string): LongInt;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
         (*품의서 공통 DELETE한다*)
         llRc := del_GECNSTCT(CNSLT_CLS, DEPT_CD, YR, SEQ);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;

         (*품의서 명세을 DELETE한다*)
         llRc := del_GECNSTDT(CNSLT_CLS, DEPT_CD, YR, SEQ, '');
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;

         SQL.Clear;
         lsStep := '입찰명세테이블[GEBIDDDT] 재품의여부수정';
         SQL.Text := ' update GEBIDDDT                         '
            + '    set RE_CNSLT  =  NULL                '
            + '  where BID_CLS   =  ''' + BID_CLS1 + ''''
            + '    and DEPT_CD   =  ''' + DEPT_CD1 + ''''
            + '    and YR        =  ''' + YR1 + ''''
            + '    and SEQ       =  ' + SEQ1;
         ExecSQL;

      end;
   except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

end.

