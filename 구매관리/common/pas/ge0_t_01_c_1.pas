unit ge0_t_01_c_1;

interface

uses SysUtils,
   Windows,
   Messages,
   Classes,
   Controls,
   Forms,
   ADODB,
   Dialogs;
//jsr start...
function geo_ins_GEOGDCMT(SLP_CLS, DEPT_CD, YR, lsNextSEQ, CONT_NO, BMONY_SLPNO, BMONY_SLI_DTE,
   MAK_DTE, OG_MONY, AMOUNT, EXP_NM, CTNT, ACCT_CD, US_VEN_CD, US_VEN_EXP,
   US_VEN_NM, LC_DTE, LC_NO, BL_NO, SLP_CLS_CD, PUTIN_DTE, DELAY_DAYS,
   DELAY_MONY, SLP_SEQ_NO, SLP_BMONY_CD, ID, USER_DATE: string): INteger;
function geo_ins_GEOGDDET(SLP_CLS, DEPT_CD, YR, lsNextSEQ, VA_REM_CD, VA_OG_MONY, REM: string): Integer;
function geo_del_GEOGDCMT(I_SLP_CLS, I_DEPT_CD, I_YR, I_SEQ: string): Integer;
function geo_del_GEOGDDET(I_SLP_CLS, I_DEPT_CD, I_YR, I_SEQ, VA_REM_CD: string): Integer;
function geo_upd_GEOGDCMT(CONT_NO, BMONY_SLPNO, BMONY_SLI_DTE, MAK_DTE, OG_MONY, AMOUNT,
   EXP_NM, CTNT, ACCT_CD, US_VEN_CD, US_VEN_EXP, US_VEN_NM, LC_DTE,
   LC_NO, BL_NO, SLP_CLS_CD, PUTIN_DTE, DELAY_DAYS, DELAY_MONY, SLP_SEQ_NO,
   SLP_BMONY_CD, ID, USER_DATE, I_SLP_CLS, I_DEPT_CD, I_YR, I_SEQ: string): Integer;
function geo_upd_GEOGDDET(VA_OG_MONY, REM, I_SLP_CLS, I_DEPT_CD, I_YR, I_SEQ, VA_REM_CD: string): Integer;
function geb_ins_GEBFCSTT(ASSET_CLS, MTR_CD, MTR_SUBCD, CONT_DTE, CASE_UNT,
   CONV_QTY, VENDOR_CD, MAKER_CD, CONT_PRC, MGT_CLS,
   BUY_REQ_CLS, SDTE, EDTE: string): Integer;
function geb_upd_GEBFCSTT(CASE_UNT, CONV_QTY, VENDOR_CD, MAKER_CD, CONT_PRC,
   MGT_CLS, BUY_REQ_CLS, SDTE, EDTE, ASSET_CLS,
   MTR_CD, MTR_SUBCD, CONT_DTE: string): Integer;
function geb_ins_GEBIDDCT(BID_CLS, DEPT_CD, YR, lsNextSEQ, NAT_CLS, WRK_DTE, INS_PER,
   TOT_MONY, CNSLT_NO, BUD_AGRE_NO, REM, ID, USER_DATE: string): INteger;
function geb_ins_GEBIDDDT(BID_CLS, DEPT_CD, YR, lsNextSEQ, D_LINE_NO, D_SEQ_NO, D_ACCT_CD, D_BID_CLS_CD,
   D_BID_GRP_CD, D_ASSET_CLS, D_MTR_CD, D_MTR_SUBCD, D_MAKER_CD_1, D_INS_M1, D_MAKER_CD_2,
   D_INS_M2, D_MAKER_CD_3, D_INS_M3, D_MAKER_CD_4, D_INS_M4, D_MAKER_CD_5, D_INS_M5,
   D_INS_MONY, D_INS_BO, D_INS_PER, D_INS_S_MONY, D_BEF_PRC, D_QTY, D_SER_PRC,
   D_SER_RAT, D_MONY, D_REM, D_BUD_AGRE_NO, CNSLT_NO, D_END_YN: string): Integer;
function geb_upd_GEBRDEST_01(BID_NO, D_SEQ_NO, D_BID_CLS_CD, BUY_CLS, BUY_DEPT, B_YR,
   B_SEQ, D_ASSET_CLS, D_MTR_CD, D_MTR_SUBCD: string): Integer;
function gec_upd_GECNSTDT_03(D_SER_PRC, D_MONY, CNSLT_CLS, DEPT_CD, C_YR, C_SEQ, D_ASSET_CLS, D_MTR_CD, D_MTR_SUBCD: string): Integer;
//function gec_upd_GECNSTDT_03(SER_PRC, MONY, CNSLT_CLS, DEPT_CD, C_YR, C_SEQ, D_ASSET_CLS, D_MTR_CD, D_MTR_SUBCD :String) :Integer;
function gec_upd_GECNSTCT_02(TOT_MONY, ID, USER_DATE, CNSLT_CLS, DEPT_CD, C_YR, C_SEQ: string): Integer;
function gem_upd_GEMTCDIT_02(D_INS_PRC, D_ASSET_CLS, D_MTR_CD, D_MTR_SUBCD: string): Integer;
function geb_upd_GEBIDDCT(WRK_DTE, M_INS_PER, TOT_MONY, M_REM, ID, USER_DATE, BID_CLS,
   DEPT_CD, YR, SEQ: string): Integer;
function geb_upd_GEBIDDDT(SEQ_NO, BID_CLS_CD, BID_GRP_CD, MAKER_CD_1, INS_M1, MAKER_CD_2,
   INS_M2, MAKER_CD_3, INS_M3, MAKER_CD_4, INS_M4, MAKER_CD_5,
   INS_M5, INS_MONY, INS_BO, T_INS_PER, INS_S_MONY, BEF_PRC, SER_PRC,
   SER_RAT, MONY, T_REM, BID_CLS, DEPT_CD, YR, SEQ, LINE_NO: string): Integer;
function geb_del_GEBIDDCT(BID_CLS, DEPT_CD, YR, SEQ: string): Integer;
function geb_del_GEBIDDDT(BID_CLS, DEPT_CD, YR, SEQ, D_LINE_NO: string): Integer;
function gec_upd_GECNSTDT_01(BID_NO, B_BID_NO, CNSLT_CLS, DEPT_CD, C_YR, C_SEQ,
   D_ASSET_CLS, D_MTR_CD, D_MTR_SUBCD: string): Integer;
function gea_ins_GEAPPCCT(APP_VEN_NO, BID_CLS, DEPT_CD, YR, SEQ, NAT_CLS, APP_DTE,
   APP_EVI_MONY, APP_TOT_MONY, BID_SEQ, REM, CASH_CD, ID, USER_DATE: string): Integer;
function gea_ins_GEAPPCDT(APP_VEN_NO, BID_CLS, DEPT_CD, YR, SEQ, BID_SEQ, BID_CLS_CD,
   BID_GRP_CD, APP_MONY, APP_RAT, WIN_MIN_MONY, WIN_MONY,
   WIN_CLS_CD, MAKER_CD, INS_MONY, REM: string): Integer;
function gea_del_GEAPPCCT_01(APP_VEN_NO, BID_CLS, DEPT_CD, YR, SEQ: string): Integer;
function gea_del_GEAPPCDT_01(APP_VEN_NO, BID_CLS, DEPT_CD, YR, SEQ: string): Integer;
function gea_upd_GEAPPCCT(APP_EVI_MONY, APP_TOT_MONY, REM, CASH_CD, ID, USER_DATE,
   APP_VEN_NO, BID_CLS, DEPT_CD, YR, SEQ: string): Integer;
function gea_upd_GEAPPCCT_01(APP_TOT_MONY, BID_SEQ, ID, USER_DATE, APP_VEN_NO,
   BID_CLS, DEPT_CD, YR, SEQ: string): Integer;
function gea_upd_GEAPPCDT(APP_MONY, APP_RAT, WIN_MONY, WIN_CLS_CD, MAKER_CD, INS_MONY,
   REM, APP_VEN_NO, BID_CLS, DEPT_CD, YR, SEQ, BID_SEQ, BID_CLS_CD, BID_GRP_CD: string): Integer;
function geb_upd_GEBIDDCT_01(PROC_END_CD, PROC_END_DTE, ID, USER_DATE, BID_CLS,
   DEPT_CD, YR, SEQ: string): Integer;
function geb_upd_GEBIDDDT_01(WIN_VEN_CD, WIN_MONY, WIN_RAT, CHO_MAKER_CD,
   REM, NOWIN_CNT, MID_MAN_YN, END_YN, BID_CLS, DEPT_CD,
   YR, SEQ, LINE_NO: string): Integer;
function gea_upd_GEAPPCDT_01(WIN_MIN_MONY, WIN_MONY, WIN_CLS_CD, WIN_VEN_CD, BID_CLS,
   DEPT_CD, YR, SEQ, BID_SEQ, BID_CLS_CD, BID_GRP_CD: string): Integer;

//function gec_upd_GECNSTCT_02(TOT_MONY, ID, USER_DATE, CNSLT_CLS, DEPT_CD, C_YR, C_SEQ :STring) :integer;
//function gem_upd_GEMTCDIT_02(D_INS_PRC, D_ASSET_CLS, D_MTR_CD, D_MTR_SUBCD :STring) :Integer;
// jsr end...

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
(*품의서 공통 테이블 삭제*)
function del_GECNSTCT(CNSLT_CLS, DEPT_CD, YR, SEQ: string): Integer;
(*품의서 명세 테이블 삭제*)
function del_GECNSTDT(CNSLT_CLS, DEPT_CD, YR, SEQ, LINE_NO: string): Integer;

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
   C_UPDTPS: Variant): LongInt;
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

function gea_upd_GEAPPCDT_01(WIN_MIN_MONY, WIN_MONY, WIN_CLS_CD, WIN_VEN_CD, BID_CLS,
   DEPT_CD, YR, SEQ, BID_SEQ, BID_CLS_CD, BID_GRP_CD: string): Integer;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   if Trim(WIN_MIN_MONY) = '' then
      WIN_MIN_MONY := '0';
   if Trim(WIN_MONY) = '' then
      WIN_MONY := '0';

   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
         SQL.Clear;
         lsStep := 'gea_upd_GEAPPCDT_01';
         with SQL do
         begin
            Clear;
            ADD(' update GEAPPCDT                                    ');
            ADD('        set                                         ');
            ADD('	WIN_MIN_MONY       =convert(float, rtrim(''' + WIN_MIN_MONY + ''')),  ');
            ADD('	WIN_MONY           =convert(float, rtrim(''' + WIN_MONY + ''')),      ');
            ADD('	WIN_CLS_CD         =rtrim(''' + WIN_CLS_CD + ''')       ');
            ADD('  where                                             ');
            ADD('       (APP_VEN_NO         =rtrim(''' + WIN_VEN_CD + '''))      ');
            ADD('   and (BID_CLS            =rtrim(''' + BID_CLS + '''))         ');
            ADD('   and (DEPT_CD            =rtrim(''' + DEPT_CD + '''))         ');
            ADD('   and (YR                 =rtrim(''' + YR + '''))              ');
            ADD('   and (SEQ                =convert(integer, rtrim(''' + SEQ + ''')))              ');
            ADD('   and (BID_SEQ            =convert(integer, rtrim(''' + BID_SEQ + ''')))          ');
            ADD('   and (BID_CLS_CD         =rtrim(''' + BID_CLS_CD + '''))      ');
            ADD('   and (BID_GRP_CD         =rtrim(''' + BID_GRP_CD + '''))      ');
         end;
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

function geb_upd_GEBIDDDT_01(WIN_VEN_CD, WIN_MONY, WIN_RAT, CHO_MAKER_CD,
   REM, NOWIN_CNT, MID_MAN_YN, END_YN, BID_CLS, DEPT_CD,
   YR, SEQ, LINE_NO: string): Integer;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   if Trim(WIN_MONY) = '' then
      WIN_MONY := '0';
   if Trim(WIN_RAT) = '' then
      WIN_RAT := '0';
   if Trim(CHO_MAKER_CD) = '' then
      CHO_MAKER_CD := '0';

   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
         SQL.Clear;
         lsStep := 'geb_upd_GEBIDDDT_01';
         with SQL do
         begin
            Clear;
            ADD(' update GEBIDDDT                                      ');
            ADD('        set                                           ');
            ADD('	WIN_VEN_CD         =rtrim(''' + WIN_VEN_CD + '''),        ');
            ADD('	WIN_MONY           =convert(float, rtrim(''' + WIN_MONY + ''')),        ');
            ADD('	WIN_RAT            =convert(float, rtrim(''' + WIN_RAT + ''')),         ');
            ADD('	CHO_MAKER_NO       =convert(integer, rtrim(''' + CHO_MAKER_CD + ''')),      ');
            ADD('	REM                =rtrim(''' + REM + '''),               ');
            ADD('	NOWIN_CNT          =convert(integer, rtrim(''' + NOWIN_CNT + ''')),	      ');
            ADD('	MID_MAN_YN         =rtrim(''' + MID_MAN_YN + '''),        ');
            ADD('	END_YN             =rtrim(''' + END_YN + ''')             ');
            ADD('  where                                               ');
            ADD('       (BID_CLS            =rtrim(''' + BID_CLS + '''))           ');
            ADD('   and (DEPT_CD            =rtrim(''' + DEPT_CD + '''))           ');
            ADD('   and (YR                 =rtrim(''' + YR + '''))                ');
            ADD('   and (SEQ                =convert(integer, rtrim(''' + SEQ + ''')))                ');
            ADD('   and (LINE_NO            =convert(integer, rtrim(''' + LINE_NO + ''')))            ');
         end;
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

function geb_upd_GEBIDDCT_01(PROC_END_CD, PROC_END_DTE, ID, USER_DATE, BID_CLS,
   DEPT_CD, YR, SEQ: string): Integer;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   //	 if Trim(APP_MONY) 			= '' then 	APP_MONY 			:= '0';

   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
         SQL.Clear;
         lsStep := 'geb_upd_GEBIDDCT_01';
         with SQL do
         begin
            Clear;
            ADD(' update GEBIDDCT                                  ');
            ADD('        set                                       ');
            ADD('        PROC_END_CD        =rtrim(''' + PROC_END_CD + '''),   ');
            ADD('        PROC_END_DTE       =rtrim(''' + PROC_END_DTE + '''),  ');
            ADD('        ID                 =rtrim(''' + ID + '''),            ');
            ADD('        USER_DATE          =rtrim(''' + USER_DATE + ''')      ');
            ADD('  where                                           ');
            ADD('       (BID_CLS            =rtrim(''' + BID_CLS + '''))       ');
            ADD('   and (DEPT_CD            =rtrim(''' + DEPT_CD + '''))       ');
            ADD('   and (YR                 =rtrim(''' + YR + '''))            ');
            ADD('   and (SEQ                =convert(integer, rtrim(''' + SEQ + ''')))            ');
         end;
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

function gea_upd_GEAPPCDT(APP_MONY, APP_RAT, WIN_MONY, WIN_CLS_CD, MAKER_CD, INS_MONY,
   REM, APP_VEN_NO, BID_CLS, DEPT_CD, YR, SEQ, BID_SEQ, BID_CLS_CD, BID_GRP_CD: string): Integer;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   if Trim(APP_MONY) = '' then
      APP_MONY := '0';
   if Trim(APP_RAT) = '' then
      APP_RAT := '0';
   if Trim(WIN_MONY) = '' then
      WIN_MONY := '0';
   if Trim(INS_MONY) = '' then
      INS_MONY := '0';

   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
         SQL.Clear;
         lsStep := 'gea_upd_GEAPPCDT';
         with SQL do
         begin
            Clear;
            ADD(' update GEAPPCDT                                  ');
            ADD('        set                                       ');
            ADD('	APP_MONY           =convert(float, rtrim(''' + APP_MONY + ''')),    ');
            ADD('	APP_RAT            =convert(float, rtrim(''' + APP_RAT + ''')),     ');
            ADD('	WIN_MONY           =convert(float, rtrim(''' + WIN_MONY + ''')),    ');
            ADD('	WIN_CLS_CD         =rtrim(''' + WIN_CLS_CD + '''),    ');
            ADD('	MAKER_CD           =rtrim(''' + MAKER_CD + '''),      ');
            ADD('	INS_MONY           =convert(float, rtrim(''' + INS_MONY + ''')),    ');
            ADD('	REM                =rtrim(''' + REM + ''')            ');
            ADD('  where                                           ');
            ADD('       (APP_VEN_NO         =rtrim(''' + APP_VEN_NO + '''))    ');
            ADD('   and (BID_CLS            =rtrim(''' + BID_CLS + '''))       ');
            ADD('   and (DEPT_CD            =rtrim(''' + DEPT_CD + '''))       ');
            ADD('   and (YR                 =rtrim(''' + YR + '''))            ');
            ADD('   and (SEQ                =convert(integer, rtrim(''' + SEQ + ''')))            ');
            ADD('   and (BID_SEQ            =convert(integer, rtrim(''' + BID_SEQ + ''')))        ');
            ADD('   and (BID_CLS_CD         =rtrim(''' + BID_CLS_CD + '''))    ');
            ADD('   and (BID_GRP_CD         =rtrim(''' + BID_GRP_CD + '''))    ');
         end;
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

function gea_upd_GEAPPCCT_01(APP_TOT_MONY, BID_SEQ, ID, USER_DATE, APP_VEN_NO,
   BID_CLS, DEPT_CD, YR, SEQ: string): Integer;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   if Trim(APP_TOT_MONY) = '' then
      APP_TOT_MONY := '0';

   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
         SQL.Clear;
         lsStep := 'gea_upd_GEAPPCCT_01';
         with SQL do
         begin
            Clear;
            ADD(' update GEAPPCCT                                   ');
            ADD('        set                                        ');
            ADD('	APP_TOT_MONY       =convert(float, rtrim(''' + APP_TOT_MONY + ''')), ');
            ADD('	BID_SEQ            =convert(integer, rtrim(''' + BID_SEQ + ''')),         ');
            ADD('	ID                 =rtrim(''' + ID + '''),	           ');
            ADD('	USER_DATE          =rtrim(''' + USER_DATE + ''')       ');
            ADD('  where                                            ');
            ADD('       (APP_VEN_NO         =rtrim(''' + APP_VEN_NO + '''))     ');
            ADD('   and (BID_CLS            =rtrim(''' + BID_CLS + '''))        ');
            ADD('   and (DEPT_CD            =rtrim(''' + DEPT_CD + '''))        ');
            ADD('   and (YR                 =rtrim(''' + YR + '''))             ');
            ADD('   and (SEQ                =convert(integer, rtrim(''' + SEQ + ''')))             ');
         end;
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

function gea_upd_GEAPPCCT(APP_EVI_MONY, APP_TOT_MONY, REM, CASH_CD, ID, USER_DATE,
   APP_VEN_NO, BID_CLS, DEPT_CD, YR, SEQ: string): Integer;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   if Trim(APP_EVI_MONY) = '' then
      APP_EVI_MONY := '0';
   if Trim(APP_TOT_MONY) = '' then
      APP_TOT_MONY := '0';

   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
         SQL.Clear;
         lsStep := 'gea_upd_GEAPPCCT';
         with SQL do
         begin
            Clear;
            ADD(' update GEAPPCCT                                    ');
            ADD('        set                                         ');
            ADD('	APP_EVI_MONY       =convert(float, rtrim(''' + APP_EVI_MONY + ''')),  ');
            ADD('	APP_TOT_MONY       =convert(float, rtrim(''' + APP_TOT_MONY + ''')),  ');
            ADD('	REM                =rtrim(''' + REM + '''),             ');
            ADD('	CASH_CD            =rtrim(''' + CASH_CD + '''),         ');
            ADD('	ID                 =rtrim(''' + ID + '''),	            ');
            ADD('	USER_DATE          =rtrim(''' + USER_DATE + ''')        ');
            ADD('  where                                             ');
            ADD('       (APP_VEN_NO         =rtrim(''' + APP_VEN_NO + '''))      ');
            ADD('   and (BID_CLS            =rtrim(''' + BID_CLS + '''))         ');
            ADD('   and (DEPT_CD            =rtrim(''' + DEPT_CD + '''))         ');
            ADD('   and (YR                 =rtrim(''' + YR + '''))              ');
            ADD('   and (SEQ                =convert(integer, rtrim(''' + SEQ + ''')))              ');
         end;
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

function gea_del_GEAPPCDT_01(APP_VEN_NO, BID_CLS, DEPT_CD, YR, SEQ: string): Integer;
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
         lsStep := 'gea_del_GEAPPCDT_01';
         with SQL do
         begin
            Clear;
            ADD(' delete  GEAPPCDT                               ');
            ADD('  where                                         ');
            ADD('         (APP_VEN_NO    =   rtrim(''' + APP_VEN_NO + '''))     ');
            ADD('    and  (BID_CLS       =   rtrim(''' + BID_CLS + '''))        ');
            ADD('    and  (DEPT_CD       =   rtrim(''' + DEPT_CD + '''))        ');
            ADD('    and  (YR            =   rtrim(''' + YR + '''))             ');
            ADD('    and  (SEQ           =   convert(integer, rtrim(''' + SEQ + ''')))             ');
         end;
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

function gea_del_GEAPPCCT_01(APP_VEN_NO, BID_CLS, DEPT_CD, YR, SEQ: string): Integer;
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
         lsStep := 'gea_del_GEAPPCCT_01';
         with SQL do
         begin
            Clear;
            ADD(' delete  GEAPPCCT                               ');
            ADD('  where                                         ');
            ADD('         (APP_VEN_NO    =   rtrim(''' + APP_VEN_NO + '''))     ');
            ADD('    and  (BID_CLS       =   rtrim(''' + BID_CLS + '''))        ');
            ADD('    and  (DEPT_CD       =   rtrim(''' + DEPT_CD + '''))        ');
            ADD('    and  (YR            =   rtrim(''' + YR + '''))             ');
            ADD('    and  (SEQ           =   convert(integer, rtrim(''' + SEQ + ''')))             ');
         end;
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

function gea_ins_GEAPPCDT(APP_VEN_NO, BID_CLS, DEPT_CD, YR, SEQ, BID_SEQ, BID_CLS_CD,
   BID_GRP_CD, APP_MONY, APP_RAT, WIN_MIN_MONY, WIN_MONY,
   WIN_CLS_CD, MAKER_CD, INS_MONY, REM: string): Integer;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   if Trim(APP_MONY) = '' then
      APP_MONY := '0';
   if Trim(APP_RAT) = '' then
      APP_RAT := '0';
   if Trim(WIN_MIN_MONY) = '' then
      WIN_MIN_MONY := '0';
   if Trim(WIN_MONY) = '' then
      WIN_MONY := '0';
   if Trim(INS_MONY) = '' then
      INS_MONY := '0';

   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
         SQL.Clear;
         lsStep := 'gea_ins_GEAPPCDT';
         with SQL do
         begin
            Clear;
            ADD(' insert into GEAPPCDT  (APP_VEN_NO,               ');
            ADD('			BID_CLS,                                ');
            ADD('			DEPT_CD,                                ');
            ADD('			YR,                                     ');
            ADD('			SEQ,                                    ');
            ADD('			BID_SEQ,                                ');
            ADD('			BID_CLS_CD,                             ');
            ADD('			BID_GRP_CD,                             ');
            ADD('			APP_MONY,                               ');
            ADD('			APP_RAT,  	                       			');
            ADD('			WIN_MIN_MONY,                           ');
            ADD('			WIN_MONY,  	                        		');
            ADD('	    WIN_CLS_CD,                             ');
            ADD('	    MAKER_CD,                               ');
            ADD('	    INS_MONY,                               ');
            ADD('	    REM                                     ');
            ADD('	    )                                        ');
            ADD('                values (                         	 ');
            ADD('     rtrim(''' + APP_VEN_NO + '''),   						   	  ');
            ADD('			rtrim(''' + BID_CLS + '''),                    	   ');
            ADD('			rtrim(''' + DEPT_CD + '''),                    	   ');
            ADD('			rtrim(''' + YR + '''),                         	   ');
            ADD('			convert(integer, rtrim(''' + SEQ + ''')),          ');
            ADD('			convert(integer, rtrim(''' + BID_SEQ + ''')),      ');
            ADD('			rtrim(''' + BID_CLS_CD + '''),                      ');
            ADD('			rtrim(''' + BID_GRP_CD + '''),                      ');
            ADD('			convert(float, rtrim(''' + APP_MONY + ''')),        ');
            ADD('			convert(float, rtrim(''' + APP_RAT + ''')),         ');
            ADD('			convert(float, rtrim(''' + WIN_MIN_MONY + ''')),    ');
            ADD('			convert(float, rtrim(''' + WIN_MONY + ''')),        ');
            ADD('	    rtrim(''' + WIN_CLS_CD + '''),                      ');
            ADD('	    rtrim(''' + MAKER_CD + '''),                        ');
            ADD('	    convert(float, rtrim(''' + INS_MONY + ''')),        ');
            ADD('	    rtrim(''' + REM + ''')          							      ');
            ADD('	    )                      											  	');
         end;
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

function gea_ins_GEAPPCCT(APP_VEN_NO, BID_CLS, DEPT_CD, YR, SEQ, NAT_CLS, APP_DTE,
   APP_EVI_MONY, APP_TOT_MONY, BID_SEQ, REM, CASH_CD, ID, USER_DATE: string): Integer;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   if Trim(APP_EVI_MONY) = '' then
      APP_EVI_MONY := '0';
   if Trim(APP_TOT_MONY) = '' then
      APP_TOT_MONY := '0';

   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
         SQL.Clear;
         lsStep := 'gea_ins_GEAPPCCT';
         with SQL do
         begin
            Clear;
            ADD(' insert into GEAPPCCT  (APP_VEN_NO,           ');
            ADD('			BID_CLS,                                 ');
            ADD('			DEPT_CD,                                 ');
            ADD('			YR,                                      ');
            ADD('			SEQ,                                     ');
            ADD('			NAT_CLS,                                 ');
            ADD('			APP_DTE,                                 ');
            ADD('			APP_EVI_MONY,                            ');
            ADD('			APP_TOT_MONY,                            ');
            ADD('			BID_SEQ,                                 ');
            ADD('			REM,                                     ');
            ADD('			CASH_CD,                                 ');
            ADD('			ID,                                      ');
            ADD('			USER_DATE               			       		 ');
            ADD('		       )                                   ');
            ADD('                values (                      ');
            ADD('     rtrim(''' + APP_VEN_NO + '''),               ');
            ADD('			rtrim(''' + BID_CLS + '''),                  ');
            ADD('			rtrim(''' + DEPT_CD + '''),                  ');
            ADD('			rtrim(''' + YR + '''),                       ');
            ADD('			convert(integer, rtrim(''' + SEQ + ''')),    ');
            ADD('			rtrim(''' + NAT_CLS + '''),                  ');
            ADD('			rtrim(''' + APP_DTE + '''),                  ');
            ADD('			convert(float, rtrim(''' + APP_EVI_MONY + ''')),   ');
            ADD('			convert(float, rtrim(''' + APP_TOT_MONY + ''')),   ');
            ADD('			convert(integer, rtrim(''' + BID_SEQ + ''')),      ');
            ADD('			rtrim(''' + REM + '''),              ');
            ADD('			rtrim(''' + CASH_CD + '''),          ');
            ADD('			rtrim(''' + ID + '''),               ');
            ADD('	    rtrim(''' + USER_DATE + ''') )         ');
         end;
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

function gec_upd_GECNSTDT_01(BID_NO, B_BID_NO, CNSLT_CLS, DEPT_CD, C_YR, C_SEQ,
   D_ASSET_CLS, D_MTR_CD, D_MTR_SUBCD: string): Integer;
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
         lsStep := 'gec_upd_GECNSTDT_01';
         with SQL do
         begin
            Clear;
            ADD(' update GECNSTDT                        							  		  ');
            ADD('        set                             							  		  ');
            ADD('        BID_NO             =    rtrim(''' + BID_NO + '''), 		 ');
            ADD('        B_BID_NO           =    rtrim(''' + B_BID_NO + ''')		 ');
            ADD('  where                                         							');
            ADD('        CNSLT_CLS          =    rtrim(''' + CNSLT_CLS + ''')				');
            ADD('   and  DEPT_CD            =    rtrim(''' + DEPT_CD + ''') 			 ');
            ADD('   and  YR                 =    rtrim(''' + C_YR + ''')       				');
            ADD('   and  SEQ                =    convert(integer, rtrim(''' + C_SEQ + '''))       ');
            ADD('   and  ASSET_CLS          =    rtrim(''' + D_ASSET_CLS + ''')			');
            ADD('   and  MTR_CD             =    rtrim(''' + D_MTR_CD + ''')  			 ');
            ADD('   and  MTR_SUBCD          =    rtrim(''' + D_MTR_SUBCD + ''')			');
         end;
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

function geb_del_GEBIDDDT(BID_CLS, DEPT_CD, YR, SEQ, D_LINE_NO: string): Integer;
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
         lsStep := 'geb_del_GEBIDDDT';
         with SQL do
         begin
            Clear;
            ADD(' delete  GEBIDDDT                    ');
            ADD('  where                              ');
            ADD('    			(BID_CLS    =    rtrim(''' + BID_CLS + ''')) ');
            ADD('    and	(DEPT_CD    =    rtrim(''' + DEPT_CD + ''')) ');
            ADD('    and	(YR         =    rtrim(''' + YR + '''))      ');
            ADD('    and	(SEQ        =    convert(integer, rtrim(''' + SEQ + ''')))      ');
            ADD('    and	(LINE_NO    =    convert(integer, rtrim(''' + D_LINE_NO + ''')))  ');
         end;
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

function geb_del_GEBIDDCT(BID_CLS, DEPT_CD, YR, SEQ: string): Integer;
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
         lsStep := 'geb_del_GEBIDDCT';
         with SQL do
         begin
            Clear;
            ADD(' delete  GEBIDDCT                       ');
            ADD('  where                                 ');
            ADD('				(BID_CLS   =  rtrim(''' + BID_CLS + '''))   ');
            ADD('  and  (DEPT_CD   =  rtrim(''' + DEPT_CD + '''))   ');
            ADD('  and	(YR        =  rtrim(''' + YR + '''))        ');
            ADD('  and	(SEQ       =  convert(integer, ''' + SEQ + ''')  )        ');
         end;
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

function geb_upd_GEBIDDDT(SEQ_NO, BID_CLS_CD, BID_GRP_CD, MAKER_CD_1, INS_M1, MAKER_CD_2,
   INS_M2, MAKER_CD_3, INS_M3, MAKER_CD_4, INS_M4, MAKER_CD_5,
   INS_M5, INS_MONY, INS_BO, T_INS_PER, INS_S_MONY, BEF_PRC, SER_PRC,
   SER_RAT, MONY, T_REM, BID_CLS, DEPT_CD, YR, SEQ, LINE_NO: string): Integer;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   if Trim(INS_M1) = '' then
      INS_M1 := '0';
   if Trim(INS_M2) = '' then
      INS_M2 := '0';
   if Trim(INS_M3) = '' then
      INS_M3 := '0';
   if Trim(INS_M4) = '' then
      INS_M4 := '0';
   if Trim(INS_M5) = '' then
      INS_M5 := '0';
   if Trim(INS_MONY) = '' then
      INS_MONY := '0';
   if Trim(INS_BO) = '' then
      INS_BO := '0';
   if Trim(T_INS_PER) = '' then
      T_INS_PER := '0';
   if Trim(INS_S_MONY) = '' then
      INS_S_MONY := '0';
   if Trim(BEF_PRC) = '' then
      BEF_PRC := '0';
   if Trim(SER_PRC) = '' then
      SER_PRC := '0';
   if Trim(SER_RAT) = '' then
      SER_RAT := '0';
   if Trim(MONY) = '' then
      MONY := '0';

   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
         SQL.Clear;
         lsStep := 'geb_upd_GEBIDDDT';
         with SQL do
         begin
            Clear;
            ADD(' update GEBIDDDT                                									  ');
            ADD('        set                                      									');
            ADD(' SEQ_NO             =    convert(integer, rtrim(''' + SEQ_NO + ''')),  ');
            ADD('	BID_CLS_CD         =    rtrim(''' + BID_CLS_CD + '''),							  ');
            ADD('	BID_GRP_CD         =    rtrim(''' + BID_GRP_CD + '''),							  ');
            ADD('	MAKER_CD_1         =    rtrim(''' + MAKER_CD_1 + '''),							  ');
            ADD('	INS_M1             =    convert(float, rtrim(''' + INS_M1 + ''')),	  ');
            ADD('	MAKER_CD_2         =    rtrim(''' + MAKER_CD_2 + '''),							  ');
            ADD('	INS_M2             =    convert(float, rtrim(''' + INS_M2 + ''')),	  ');
            ADD('	MAKER_CD_3         =    rtrim(''' + MAKER_CD_3 + '''),							  ');
            ADD('	INS_M3             =    convert(float, rtrim(''' + INS_M3 + ''')),	  ');
            ADD('	MAKER_CD_4         =    rtrim(''' + MAKER_CD_4 + '''),							  ');
            ADD('	INS_M4             =    convert(float, rtrim(''' + INS_M4 + ''')),	  ');
            ADD('	MAKER_CD_5         =    rtrim(''' + MAKER_CD_5 + '''),							  ');
            ADD('	INS_M5             =    convert(float, rtrim(''' + INS_M5 + ''')),	  ');
            ADD('	INS_MONY           =    convert(float, rtrim(''' + INS_MONY + ''')),	');
            ADD('	INS_BO             =    convert(float, rtrim(''' + INS_BO + ''')),	  ');
            ADD('	INS_PER            =    convert(float, rtrim(''' + T_INS_PER + ''')),	  ');
            ADD('	INS_S_MONY         =    convert(float, rtrim(''' + INS_S_MONY + ''')), 	 ');
            ADD('	BEF_PRC            =    convert(float, rtrim(''' + BEF_PRC + ''')),	  ');
            ADD('	SER_PRC            =    convert(float, rtrim(''' + SER_PRC + ''')),	  ');
            ADD('	SER_RAT            =    convert(float, rtrim(''' + SER_RAT + ''')),	  ');
            ADD('	MONY               =    convert(float, rtrim(''' + MONY + ''')),	  	');
            ADD('	REM                =    rtrim(''' + T_REM + ''')       					     		');
            ADD('  where                                         								  	');
            ADD('       (BID_CLS     =    rtrim(''' + BID_CLS + '''))       ');
            ADD('   and (DEPT_CD     =    rtrim(''' + DEPT_CD + '''))       ');
            ADD('   and (YR          =    rtrim(''' + YR + '''))            ');
            ADD('   and (SEQ         =    convert(integer, rtrim(''' + SEQ + ''')))            ');
            ADD('   and (LINE_NO     =    convert(integer, rtrim(''' + LINE_NO + ''')))        ');
         end;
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

function geb_upd_GEBIDDCT(WRK_DTE, M_INS_PER, TOT_MONY, M_REM, ID, USER_DATE, BID_CLS,
   DEPT_CD, YR, SEQ: string): Integer;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   if Trim(M_INS_PER) = '' then
      M_INS_PER := '0';
   if Trim(TOT_MONY) = '' then
      TOT_MONY := '0';

   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
         SQL.Clear;
         lsStep := 'geb_upd_GEBIDDCT';
         with SQL do
         begin
            Clear;
            ADD(' update GEBIDDCT                             ');
            ADD('        set                                  ');
            ADD('	WRK_DTE            =    rtrim(''' + WRK_DTE + '''),  ');
            ADD('	INS_PER            =    convert(float, rtrim(''' + M_INS_PER + ''')),  ');
            ADD('	TOT_MONY           =    convert(float, rtrim(''' + TOT_MONY + ''')),  ');
            ADD('	REM                =    rtrim(''' + M_REM + '''),	     ');
            ADD('	ID                 =    rtrim(''' + ID + '''),	     ');
            ADD('	USER_DATE          =    rtrim(''' + USER_DATE + ''')  ');
            ADD('  where                                      ');
            ADD('       (BID_CLS     =    rtrim(''' + BID_CLS + '''))       ');
            ADD('   and (DEPT_CD     =    rtrim(''' + DEPT_CD + '''))       ');
            ADD('   and (YR          =    rtrim(''' + YR + '''))       ');
            ADD('   and (SEQ         =    convert(integer, rtrim(''' + SEQ + ''')))       ');
         end;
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

function gem_upd_GEMTCDIT_02(D_INS_PRC, D_ASSET_CLS, D_MTR_CD, D_MTR_SUBCD: string): Integer;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   if Trim(D_INS_PRC) = '' then
      D_INS_PRC := '0';

   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
         SQL.Clear;
         lsStep := 'gem_upd_GEMTCDIT_02';
         with SQL do
         begin
            Clear;
            ADD('  update GEMTCDIT                                 ');
            ADD('  set    INS_PRC     =  convert(float, rtrim(''' + D_INS_PRC + '''))     ');
            ADD('  where  ASSET_CLS   =  rtrim(''' + D_ASSET_CLS + ''')     ');
            ADD('  and    MTR_CD      =  rtrim(''' + D_MTR_CD + ''')        ');
            ADD('  and    MTR_SUBCD   =  rtrim(''' + D_MTR_SUBCD + ''')     ');
         end;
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

function gec_upd_GECNSTCT_02(TOT_MONY, ID, USER_DATE, CNSLT_CLS, DEPT_CD, C_YR, C_SEQ: string): Integer;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   if Trim(TOT_MONY) = '' then
      TOT_MONY := '0';

   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
         SQL.Clear;
         lsStep := 'gec_upd_GECNSTCT_02';
         with SQL do
         begin
            Clear;
            ADD(' update GECNSTCT                                    ');
            ADD('        set                                         ');
            ADD('	TOT_MONY                  =    convert(float, rtrim(''' + TOT_MONY + ''')),	    ');
            ADD('	ID                        =    rtrim(''' + ID + '''),	            ');
            ADD('	USER_DATE                 =    rtrim(''' + USER_DATE + ''')        ');
            ADD('  where                                                       ');
            ADD('       (CNSLT_CLS          =    rtrim(''' + CNSLT_CLS + '''))       ');
            ADD('   and (DEPT_CD            =    rtrim(''' + DEPT_CD + '''))         ');
            ADD('   and (YR                 =    rtrim(''' + C_YR + '''))              ');
            ADD('   and (SEQ                =    convert(integer, rtrim(''' + C_SEQ + ''')))              ');
         end;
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

function gec_upd_GECNSTDT_03(D_SER_PRC, D_MONY, CNSLT_CLS, DEPT_CD, C_YR, C_SEQ, D_ASSET_CLS, D_MTR_CD, D_MTR_SUBCD: string): Integer;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   if Trim(CNSLT_CLS) = '' then
      CNSLT_CLS := '0';
   if Trim(D_MONY) = '' then
      D_MONY := '0';

   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
         SQL.Clear;
         lsStep := 'gec_upd_GECNSTDT_03';
         with SQL do
         begin
            Clear;
            ADD(' update GECNSTDT                                  ');
            ADD('        set                                       ');
            ADD('        CNSLT_PRC          =    convert(float, rtrim(''' + D_SER_PRC + ''')),   ');
            ADD('        CNSLT_MONY         =    convert(float, rtrim(''' + D_MONY + '''))   ');
            ADD('  where                                               ');
            ADD('        CNSLT_CLS          =    rtrim(''' + CNSLT_CLS + ''')      ');
            ADD('   and  DEPT_CD            =    rtrim(''' + DEPT_CD + ''')        ');
            ADD('   and  YR                 =    rtrim(''' + C_YR + ''')             ');
            ADD('   and  SEQ                =    convert(integer, rtrim(''' + C_SEQ + '''))             ');
            ADD('   and  ASSET_CLS          =    rtrim(''' + D_ASSET_CLS + ''')      ');
            ADD('   and  MTR_CD             =    rtrim(''' + D_MTR_CD + ''')         ');
            ADD('   and  MTR_SUBCD          =    rtrim(''' + D_MTR_SUBCD + ''')      ');
         end;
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

function geb_upd_GEBRDEST_01(BID_NO, D_SEQ_NO, D_BID_CLS_CD, BUY_CLS, BUY_DEPT, B_YR,
   B_SEQ, D_ASSET_CLS, D_MTR_CD, D_MTR_SUBCD: string): Integer;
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
         lsStep := 'geb_upd_GEBRDEST_01';
         with SQL do
         begin
            Clear;
            ADD(' update GEBRDEST                               ');
            ADD('        set                                    ');
            ADD('        BID_NO             =  rtrim(''' + BID_NO + '''),     ');
            ADD('        SEQ_NO             =  convert(integer, rtrim(''' + D_SEQ_NO + ''')),      ');
            ADD('        BID_CLS            =  rtrim(''' + D_BID_CLS_CD + ''')     ');
            ADD(' where                                          					');
            ADD('        BUY_CLS            =  rtrim(''' + BUY_CLS + ''')     ');
            ADD('   and  DEPT_CD            =  rtrim(''' + BUY_DEPT + ''')     ');
            ADD('   and  YR                 =  rtrim(''' + B_YR + ''')          ');
            ADD('   and  SEQ                =  convert(integer, rtrim(''' + B_SEQ + '''))          ');
            ADD('   and  ASSET_CLS          =  rtrim(''' + D_ASSET_CLS + ''')   ');
            ADD('   and  MTR_CD             =  rtrim(''' + D_MTR_CD + ''')      ');
            ADD('   and  MTR_SUBCD          =  rtrim(''' + D_MTR_SUBCD + ''')   ');
         end;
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

function geb_ins_GEBIDDDT(BID_CLS, DEPT_CD, YR, lsNextSEQ, D_LINE_NO, D_SEQ_NO, D_ACCT_CD, D_BID_CLS_CD,
   D_BID_GRP_CD, D_ASSET_CLS, D_MTR_CD, D_MTR_SUBCD, D_MAKER_CD_1, D_INS_M1, D_MAKER_CD_2,
   D_INS_M2, D_MAKER_CD_3, D_INS_M3, D_MAKER_CD_4, D_INS_M4, D_MAKER_CD_5, D_INS_M5,
   D_INS_MONY, D_INS_BO, D_INS_PER, D_INS_S_MONY, D_BEF_PRC, D_QTY, D_SER_PRC,
   D_SER_RAT, D_MONY, D_REM, D_BUD_AGRE_NO, CNSLT_NO, D_END_YN: string): Integer;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   if Trim(D_INS_M1) = '' then
      D_INS_M1 := '0';
   if Trim(D_INS_M2) = '' then
      D_INS_M2 := '0';
   if Trim(D_INS_M3) = '' then
      D_INS_M3 := '0';
   if Trim(D_INS_M4) = '' then
      D_INS_M4 := '0';
   if Trim(D_INS_M5) = '' then
      D_INS_M5 := '0';
   if Trim(D_INS_MONY) = '' then
      D_INS_MONY := '0';
   if Trim(D_INS_BO) = '' then
      D_INS_BO := '0';
   if Trim(D_INS_PER) = '' then
      D_INS_PER := '0';
   if Trim(D_INS_S_MONY) = '' then
      D_INS_S_MONY := '0';
   if Trim(D_BEF_PRC) = '' then
      D_BEF_PRC := '0';
   if Trim(D_QTY) = '' then
      D_QTY := '0';
   if Trim(D_SER_PRC) = '' then
      D_SER_PRC := '0';
   if Trim(D_SER_RAT) = '' then
      D_SER_RAT := '0';
   if Trim(D_MONY) = '' then
      D_MONY := '0';

   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
         SQL.Clear;
         lsStep := 'geb_ins_GEBIDDCT';
         with SQL do
         begin
            Clear;
            ADD('insert into GEBIDDDT (BID_CLS,                ');
            ADD('		      DEPT_CD,                ');
            ADD('		      YR,                     ');
            ADD('		      SEQ,                    ');
            ADD('		      LINE_NO,                ');
            ADD('		      SEQ_NO,                 ');
            ADD('		      ACCT_CD,                ');
            ADD('		      BID_CLS_CD,             ');
            ADD('		      BID_GRP_CD,             ');
            ADD('		      ASSET_CLS,              ');
            ADD('		      MTR_CD,                 ');
            ADD('		      MTR_SUBCD,              ');
            ADD('		      MAKER_CD_1,             ');
            ADD('		      INS_M1,                 ');
            ADD('		      MAKER_CD_2,             ');
            ADD('		      INS_M2,                 ');
            ADD('		      MAKER_CD_3,             ');
            ADD('		      INS_M3,                 ');
            ADD('		      MAKER_CD_4,             ');
            ADD('		      INS_M4,                 ');
            ADD('		      MAKER_CD_5,             ');
            ADD('		      INS_M5,                 ');
            ADD('		      INS_MONY,               ');
            ADD('		      INS_BO,                 ');
            ADD('		      INS_PER,                ');
            ADD('		      INS_S_MONY,             ');
            ADD('		      BEF_PRC,                ');
            ADD('		      QTY,                    ');
            ADD('		      SER_PRC,                ');
            ADD('		      SER_RAT,                ');
            ADD('		      MONY,                   ');
            ADD('		      REM,                    ');
            ADD('		      BUD_AGRE_NO,            ');
            ADD('		      CNSLT_NO,               ');
            ADD('		      END_YN)                 ');
            ADD('              values (rtrim(''' + BID_CLS + '''),         ');
            ADD('		      rtrim(''' + DEPT_CD + '''),         ');
            ADD('		      rtrim(''' + YR + '''),              ');
            ADD('		      convert(integer, rtrim(''' + lsNextSEQ + ''')),              ');
            ADD('		      convert(integer, rtrim(''' + D_LINE_NO + ''')),          ');
            ADD('		      convert(integer, rtrim(''' + D_SEQ_NO + ''')),           ');
            ADD('		      rtrim(''' + D_ACCT_CD + '''),         ');
            ADD('		      rtrim(''' + D_BID_CLS_CD + '''),      ');
            ADD('		      rtrim(''' + D_BID_GRP_CD + '''),      ');
            ADD('		      rtrim(''' + D_ASSET_CLS + '''),       ');
            ADD('		      rtrim(''' + D_MTR_CD + '''),          ');
            ADD('		      rtrim(''' + D_MTR_SUBCD + '''),       ');
            ADD('		      rtrim(''' + D_MAKER_CD_1 + '''),      ');
            ADD('		      convert(float, rtrim(''' + D_INS_M1 + ''')),        ');
            ADD('		      rtrim(''' + D_MAKER_CD_2 + '''),      ');
            ADD('		      convert(float, rtrim(''' + D_INS_M2 + ''')),        ');
            ADD('		      rtrim(''' + D_MAKER_CD_3 + '''),      ');
            ADD('		      convert(float, rtrim(''' + D_INS_M3 + ''')),        ');
            ADD('		      rtrim(''' + D_MAKER_CD_4 + '''),      ');
            ADD('		      convert(float, rtrim(''' + D_INS_M4 + ''')),        ');
            ADD('		      rtrim(''' + D_MAKER_CD_5 + '''),      ');
            ADD('		      convert(float, rtrim(''' + D_INS_M5 + ''')),        ');
            ADD('		      convert(float, rtrim(''' + D_INS_MONY + ''')),      ');
            ADD('		      convert(float, rtrim(''' + D_INS_BO + ''')),        ');
            ADD('		      convert(float, rtrim(''' + D_INS_PER + ''')),       ');
            ADD('		      convert(float, rtrim(''' + D_INS_S_MONY + ''')),    ');
            ADD('		      convert(float, rtrim(''' + D_BEF_PRC + ''')),       ');
            ADD('		      convert(float, rtrim(''' + D_QTY + ''')),           ');
            ADD('		      convert(float, rtrim(''' + D_SER_PRC + ''')),       ');
            ADD('		      convert(float, rtrim(''' + D_SER_RAT + ''')),       ');
            ADD('		      convert(float, rtrim(''' + D_MONY + ''')),          ');
            ADD('		      rtrim(''' + D_REM + '''),             ');
            ADD('		      rtrim(''' + D_BUD_AGRE_NO + '''),     ');
            ADD('		      rtrim(''' + CNSLT_NO + '''),        ');
            ADD('		      rtrim(''' + D_END_YN + ''')           ');
            ADD('		      )                       ');
         end;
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

function geb_ins_GEBIDDCT(BID_CLS, DEPT_CD, YR, lsNextSEQ, NAT_CLS, WRK_DTE, INS_PER,
   TOT_MONY, CNSLT_NO, BUD_AGRE_NO, REM, ID, USER_DATE: string): INteger;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   if Trim(INS_PER) = '' then
      INS_PER := '0';
   if Trim(TOT_MONY) = '' then
      TOT_MONY := '0';

   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
         SQL.Clear;
         lsStep := 'geb_ins_GEBIDDCT';
         with SQL do
         begin
            Clear;
            ADD('insert into GEBIDDCT (BID_CLS,           ');
            ADD('		      DEPT_CD,           ');
            ADD('		      YR,                ');
            ADD('		      SEQ,               ');
            ADD('		      NAT_CLS,           ');
            ADD('		      WRK_DTE,           ');
            ADD('		      INS_PER,           ');
            ADD('		      TOT_MONY,          ');
            ADD('		      CNSLT_NO,          ');
            ADD('		      BUD_AGRE_NO,       ');
            ADD('		      REM,               ');
            ADD('		      ID,                ');
            ADD('		      USER_DATE          ');
            ADD('		      )                  ');
            ADD('              values  (                  ');
            ADD('         rtrim(''' + BID_CLS + '''),    ');
            ADD('		      rtrim(''' + DEPT_CD + '''),    ');
            ADD('		      rtrim(''' + YR + '''),         ');
            ADD('		      convert(integer, rtrim(''' + lsNextSEQ + ''')),         ');
            ADD('		      rtrim(''' + NAT_CLS + '''),    ');
            ADD('		      rtrim(''' + WRK_DTE + '''),    ');
            ADD('		      convert(float, rtrim(''' + INS_PER + ''')),  ');
            ADD('		      convert(float, rtrim(''' + TOT_MONY + ''')), ');
            ADD('		      rtrim(''' + CNSLT_NO + '''),   ');
            ADD('		      rtrim(''' + BUD_AGRE_NO + '''),  ');
            ADD('		      rtrim(''' + REM + '''),        ');
            ADD('		      rtrim(''' + ID + '''),         ');
            ADD('		      rtrim(''' + USER_DATE + ''')   ');
            ADD('		      )                  ');
         end;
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

function geb_upd_GEBFCSTT(CASE_UNT, CONV_QTY, VENDOR_CD, MAKER_CD, CONT_PRC,
   MGT_CLS, BUY_REQ_CLS, SDTE, EDTE, ASSET_CLS,
   MTR_CD, MTR_SUBCD, CONT_DTE: string): Integer;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   if Trim(CONV_QTY) = '' then
      CONV_QTY := '0';
   if Trim(CONT_PRC) = '' then
      CONT_PRC := '0';

   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
         SQL.Clear;
         lsStep := 'geb_upd_GEBFCSTT';
         with SQL do
         begin
            Clear;
            ADD('update GEBFCSTT                           ');
            ADD('       set                                ');
            ADD('       CASE_UNT    = rtrim(''' + CASE_UNT + '''),     ');
            ADD('       CONV_QTY    = convert(float, rtrim(''' + CONV_QTY + ''')),   ');
            ADD('       VENDOR_CD   = rtrim(''' + VENDOR_CD + '''),    ');
            ADD('       MAKER_CD    = rtrim(''' + MAKER_CD + '''),     ');
            ADD('       CONT_PRC    = convert(float, rtrim(''' + CONT_PRC + ''')),   ');
            ADD('       MGT_CLS     = rtrim(''' + MGT_CLS + '''),      ');
            ADD('       BUY_REQ_CLS = rtrim(''' + BUY_REQ_CLS + '''),  ');
            ADD('       SDTE        = rtrim(''' + SDTE + '''),         ');
            ADD('       EDTE        = rtrim(''' + EDTE + ''')          ');
            ADD('Where  ASSET_CLS   = rtrim(''' + ASSET_CLS + ''')     ');
            ADD('And    MTR_CD      = rtrim(''' + MTR_CD + ''')        ');
            ADD('And    MTR_SUBCD   = rtrim(''' + MTR_SUBCD + ''')     ');
            ADD('And    CONT_DTE    = rtrim(''' + CONT_DTE + ''')      ');
         end;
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

function geb_ins_GEBFCSTT(ASSET_CLS, MTR_CD, MTR_SUBCD, CONT_DTE, CASE_UNT,
   CONV_QTY, VENDOR_CD, MAKER_CD, CONT_PRC, MGT_CLS,
   BUY_REQ_CLS, SDTE, EDTE: string): Integer;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   if Trim(CONV_QTY) = '' then
      CONV_QTY := '0';
   if Trim(CONT_PRC) = '' then
      CONT_PRC := '0';

   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
         SQL.Clear;
         lsStep := 'geb_ins_GEBFCSTT';
         with SQL do
         begin
            Clear;
            ADD('insert into GEBFCSTT(ASSET_CLS,           ');
            ADD('                     MTR_CD,              ');
            ADD('                     MTR_SUBCD,           ');
            ADD('                     CONT_DTE,            ');
            ADD('                     CASE_UNT,            ');
            ADD('                     CONV_QTY,            ');
            ADD('                     VENDOR_CD,           ');
            ADD('                     MAKER_CD,            ');
            ADD('                     CONT_PRC,            ');
            ADD('                     MGT_CLS,             ');
            ADD('                     BUY_REQ_CLS,         ');
            ADD('                     SDTE,                ');
            ADD('                     EDTE                 ');
            ADD('                     )                    ');
            ADD('             values (rtrim(''' + ASSET_CLS + '''),    ');
            ADD('                     rtrim(''' + MTR_CD + '''),       ');
            ADD('                     rtrim(''' + MTR_SUBCD + '''),    ');
            ADD('                     rtrim(''' + CONT_DTE + '''),     ');
            ADD('                     rtrim(''' + CASE_UNT + '''),     ');
            ADD('                     convert(float, rtrim(''' + CONV_QTY + ''')),   ');
            ADD('                     rtrim(''' + VENDOR_CD + '''),    ');
            ADD('                     rtrim(''' + MAKER_CD + '''),     ');
            ADD('                     convert(float, rtrim(''' + CONT_PRC + ''')),   ');
            ADD('                     rtrim(''' + MGT_CLS + '''),      ');
            ADD('                     rtrim(''' + BUY_REQ_CLS + '''),  ');
            ADD('                     rtrim(''' + SDTE + '''),         ');
            ADD('                     rtrim(''' + EDTE + ''')          ');
            ADD('                     )                    ');
         end;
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

function geo_upd_GEOGDDET(VA_OG_MONY, REM, I_SLP_CLS, I_DEPT_CD, I_YR, I_SEQ, VA_REM_CD: string): Integer;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   if Trim(VA_OG_MONY) = '' then
      VA_OG_MONY := '0';
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
         SQL.Clear;
         lsStep := 'geo_upd_GEOGDCMT';
         with SQL do
         begin
            Clear;
            ADD(' update GEOGDDET                                        ');
            ADD('        set                                             ');
            ADD('	OG_MONY            				 =    convert(float, rtrim(''' + VA_OG_MONY + ''')),          ');
            ADD('	REM               			   =    rtrim(''' + REM + ''')                 ');
            ADD('  where                                                     ');
            ADD('       (SLP_CLS             =    rtrim(''' + I_SLP_CLS + '''))            ');
            ADD('   and (DEPT_CD             =    rtrim(''' + I_DEPT_CD + '''))            ');
            ADD('   and (YR                  =    rtrim(''' + I_YR + '''))                 ');
            ADD('   and (SEQ                 =    convert(integer, rtrim(''' + I_SEQ + ''')))                 ');
            ADD('   and (REM_CD              =    rtrim(''' + VA_REM_CD + '''))             ');
         end;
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

function geo_upd_GEOGDCMT(CONT_NO, BMONY_SLPNO, BMONY_SLI_DTE, MAK_DTE, OG_MONY, AMOUNT,
   EXP_NM, CTNT, ACCT_CD, US_VEN_CD, US_VEN_EXP, US_VEN_NM, LC_DTE,
   LC_NO, BL_NO, SLP_CLS_CD, PUTIN_DTE, DELAY_DAYS, DELAY_MONY, SLP_SEQ_NO,
   SLP_BMONY_CD, ID, USER_DATE, I_SLP_CLS, I_DEPT_CD, I_YR, I_SEQ: string): Integer;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   if Trim(DELAY_MONY) = '' then
      DELAY_MONY := '0';
   if Trim(OG_MONY) = '' then
      OG_MONY := '0';
   if Trim(AMOUNT) = '' then
      AMOUNT := '0';

   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
         SQL.Clear;
         lsStep := 'geo_upd_GEOGDCMT';
         with SQL do
         begin
            Clear;
            ADD(' update GEOGDCMT                                                     ');
            ADD('        set                                                          ');
            ADD('	CONT_NO             =      rtrim(''' + CONT_NO + '''),	                     ');
            ADD('	BMONY_SLPNO         =      rtrim(''' + BMONY_SLPNO + '''),	             ');
            ADD('	BMONY_SLI_DTE       =      rtrim(''' + BMONY_SLI_DTE + '''),	             ');
            ADD('	MAK_DTE             =      rtrim(''' + MAK_DTE + '''),	                     ');
            ADD('	OG_MONY             =      convert(float, rtrim(''' + OG_MONY + ''')),	    ');
            ADD('	AMOUNT              =      convert(float, rtrim(''' + AMOUNT + ''')),	      ');
            ADD('	EXP_NM              =      rtrim(''' + EXP_NM + '''),	                     ');
            ADD('	CTNT                =      rtrim(''' + CTNT + '''),	                     ');
            ADD('	ACCT_CD             =      rtrim(''' + ACCT_CD + '''),	                     ');
            ADD('	US_VEN_CD           =      rtrim(''' + US_VEN_CD + '''),	                     ');
            ADD('	US_VEN_EXP          =      rtrim(''' + US_VEN_EXP + '''),                      ');
            ADD('	US_VEN_NM	   			  =      rtrim(''' + US_VEN_NM + '''),		             ');
            ADD('	LC_DTE              =      rtrim(''' + LC_DTE + '''),	                     ');
            ADD('	LC_NO               =      rtrim(''' + LC_NO + '''),	                     ');
            ADD('	BL_NO               =      rtrim(''' + BL_NO + '''),	                     ');
            ADD('	SLP_CLS_CD          =      rtrim(''' + SLP_CLS_CD + '''),	                     ');
            ADD('	PUTIN_DTE           =      rtrim(''' + PUTIN_DTE + '''),	                     ');
            ADD('	DELAY_DAYS          =      convert(integer, rtrim(''' + DELAY_DAYS + ''')),	                     ');
            ADD('	DELAY_MONY          =      convert(float, rtrim(''' + DELAY_MONY + ''')),                    ');
            ADD('	SLP_SEQ_NO          =      convert(integer, rtrim(''' + SLP_SEQ_NO + ''')),                       ');
            ADD('	SLP_BMONY_CD        =      rtrim(''' + SLP_BMONY_CD + '''),                    ');
            ADD('	ID                  =      rtrim(''' + ID + '''),                              ');
            ADD('	USER_DATE           =      rtrim(''' + USER_DATE + ''')									  ');
            ADD('  where                                                              ');
            ADD('       (SLP_CLS      =      rtrim(''' + I_SLP_CLS + '''))                         ');
            ADD('   and (DEPT_CD      =      rtrim(''' + I_DEPT_CD + '''))                         ');
            ADD('   and (YR           =      rtrim(''' + I_YR + '''))                              ');
            ADD('   and (SEQ          =      convert(integer, rtrim(''' + I_SEQ + ''')) )                              ');
         end;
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

function geo_del_GEOGDDET(I_SLP_CLS, I_DEPT_CD, I_YR, I_SEQ, VA_REM_CD: string): Integer;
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
         lsStep := 'geo_del_GEOGDCMT';
         with SQL do
         begin
            Clear;
            ADD(' delete  GEOGDDET                                                ');
            ADD('  where                                                          ');
            ADD('					(SLP_CLS   =rtrim(''' + I_SLP_CLS + '''))                    ');
            ADD('    and	(DEPT_CD   =rtrim(''' + I_DEPT_CD + '''))                    ');
            ADD('    and	(YR        =rtrim(''' + I_YR + '''))                         ');
            ADD('    and	(SEQ       =convert(integer, rtrim(''' + I_SEQ + ''')))       ');
            ADD('    and	(REM_CD    =rtrim(''' + VA_REM_CD + '''))  									 ');
         end;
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

function geo_del_GEOGDCMT(I_SLP_CLS, I_DEPT_CD, I_YR, I_SEQ: string): Integer;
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
         lsStep := 'geo_del_GEOGDCMT';
         with SQL do
         begin
            Clear;
            ADD(' delete  GEOGDCMT                          ');
            ADD('  where                                    ');
            ADD('					(SLP_CLS   =rtrim(''' + I_SLP_CLS + '''))     ');
            ADD('    and	(DEPT_CD   =rtrim(''' + I_DEPT_CD + '''))     ');
            ADD('    and	(YR        =rtrim(''' + I_YR + '''))          ');
            ADD('    and	(SEQ       =convert(integer, rtrim(''' + I_SEQ + ''')))          ');
         end;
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

function geo_ins_GEOGDDET(SLP_CLS, DEPT_CD, YR, lsNextSEQ, VA_REM_CD, VA_OG_MONY, REM: string): Integer;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   if Trim(VA_OG_MONY) = '' then
      VA_OG_MONY := '0';

   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
         SQL.Clear;
         lsStep := 'geo_ins_GEOGDDET';
         with SQL do
         begin
            Clear;
            ADD(' insert into GEOGDDET(SLP_CLS,          ');
            ADD('                      DEPT_CD,          ');
            ADD('                      YR,               ');
            ADD('                      SEQ,              ');
            ADD('                      REM_CD,           ');
            ADD('                      OG_MONY,          ');
            ADD('                      REM               ');
            ADD('                      )                 ');
            ADD('               values (                 ');
            ADD('                 	rtrim(''' + SLP_CLS + '''),   ');
            ADD('           	      rtrim(''' + DEPT_CD + '''),   		');
            ADD('	                  rtrim(''' + YR + '''),        			');
            ADD('	                  convert(integer, rtrim(''' + lsNextSEQ + ''')),       			 ');
            ADD('	                  rtrim(''' + VA_REM_CD + '''),    			');
            ADD('             	    convert(float, rtrim(''' + VA_OG_MONY + ''')), ');
            ADD('	             			rtrim(''' + REM + ''')        				');
            ADD('	              )                				 ');
         end;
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

function geo_ins_GEOGDCMT(SLP_CLS, DEPT_CD, YR, lsNextSEQ, CONT_NO, BMONY_SLPNO, BMONY_SLI_DTE,
   MAK_DTE, OG_MONY, AMOUNT, EXP_NM, CTNT, ACCT_CD, US_VEN_CD, US_VEN_EXP,
   US_VEN_NM, LC_DTE, LC_NO, BL_NO, SLP_CLS_CD, PUTIN_DTE, DELAY_DAYS,
   DELAY_MONY, SLP_SEQ_NO, SLP_BMONY_CD, ID, USER_DATE: string): INteger;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   if Trim(OG_MONY) = '' then
      OG_MONY := '0';
   if Trim(AMOUNT) = '' then
      AMOUNT := '0';
   if Trim(DELAY_MONY) = '' then
      DELAY_MONY := '0';
   if Trim(DELAY_DAYS) = '' then
      DELAY_DAYS := '0';
   if Trim(SLP_SEQ_NO) = '' then
      SLP_SEQ_NO := '0';

   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
         SQL.Clear;
         lsStep := 'geo_ins_GEOGDCMT';
         with SQL do
         begin
            Clear;
            ADD(' insert into GEOGDCMT(                       ');
            ADD('        SLP_CLS,                ');
            ADD('		     DEPT_CD,                ');
            ADD('		     YR,                     ');
            ADD('		     SEQ,                    ');
            ADD('        CONT_NO,                ');
            ADD('        BMONY_SLPNO,            ');
            ADD('		     BMONY_SLI_DTE,          ');
            ADD('		     MAK_DTE,                ');
            ADD('		     OG_MONY,                ');
            ADD('        AMOUNT,                 ');
            ADD('        EXP_NM,                 ');
            ADD('		     CTNT,                   ');
            ADD('		     ACCT_CD,                ');
            ADD('		     US_VEN_CD,              ');
            ADD('        US_VEN_EXP,             ');
            ADD('        US_VEN_NM,              ');
            ADD('		     LC_DTE,                 ');
            ADD('		     LC_NO,                  ');
            ADD('		     BL_NO,                  ');
            ADD('        SLP_CLS_CD, 	     ');
            ADD('        PUTIN_DTE, 	     ');
            ADD('		     DELAY_DAYS,             ');
            ADD('		     DELAY_MONY,             ');
            ADD('		     SLP_SEQ_NO,             ');
            ADD('		     SLP_BMONY_CD,           ');
            ADD('        ID,                     ');
            ADD('        USER_DATE               ');
            ADD('                     )                       ');
            ADD('              values (                       ');
            ADD('        rtrim(''' + SLP_CLS + '''),                   ');
            ADD('		     rtrim(''' + DEPT_CD + '''),                   ');
            ADD('		     rtrim(''' + YR + '''),                        ');
            ADD('		     convert(integer, rtrim(''' + lsNextSEQ + ''')),                    ');
            ADD('        rtrim(''' + CONT_NO + '''),                   ');
            ADD('        rtrim(''' + BMONY_SLPNO + '''),               ');
            ADD('		     rtrim(''' + BMONY_SLI_DTE + '''),             ');
            ADD('		     rtrim(''' + MAK_DTE + '''),                   ');
            ADD('		     convert(float, rtrim(''' + OG_MONY + ''')),                 ');
            ADD('        convert(float, rtrim(''' + AMOUNT + ''')),                  ');
            ADD('        rtrim(''' + EXP_NM + '''),                    ');
            ADD('		     rtrim(''' + CTNT + '''),                      ');
            ADD('		     rtrim(''' + ACCT_CD + '''),                   ');
            ADD('		     rtrim(''' + US_VEN_CD + '''),                 ');
            ADD('        rtrim(''' + US_VEN_EXP + '''),                ');
            ADD('        rtrim(''' + US_VEN_NM + '''),                 ');
            ADD('		     rtrim(''' + LC_DTE + '''),                    ');
            ADD('		     rtrim(''' + LC_NO + '''),                     ');
            ADD('		     rtrim(''' + BL_NO + '''),                     ');
            ADD('        rtrim(''' + SLP_CLS_CD + '''),                ');
            ADD('        rtrim(''' + PUTIN_DTE + '''),                 ');
            ADD('		     convert(integer, rtrim(''' + DELAY_DAYS + ''')),                 ');
            ADD('		     convert(float, rtrim(''' + DELAY_MONY + ''')),              ');
            ADD('		     convert(integer, rtrim(''' + SLP_SEQ_NO + ''')),                 ');
            ADD('		     rtrim(''' + SLP_BMONY_CD + '''),              ');
            ADD('        rtrim(''' + ID + '''),                        ');
            ADD('        rtrim(''' + USER_DATE + ''')                  ');
            ADD('                     )                       ');
         end;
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

(*새로운 전표번호 생성*)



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
   lsNextSEQ: string;
   rv, count, i: Integer;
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
         lsNextSEQ := get_nextSEQ(I_SLP_CLS, I_DEPT_CD, I_YR);
         rv := geo_ins_GEOGDCMT(SLP_CLS, DEPT_CD, YR, lsNextSEQ, CONT_NO, BMONY_SLPNO, BMONY_SLI_DTE,
            MAK_DTE, OG_MONY, AMOUNT, EXP_NM, CTNT, ACCT_CD, US_VEN_CD, US_VEN_EXP,
            US_VEN_NM, LC_DTE, LC_NO, BL_NO, SLP_CLS_CD, PUTIN_DTE, DELAY_DAYS,
            DELAY_MONY, SLP_SEQ_NO, SLP_BMONY_CD, ID, USER_DATE);
         count := StrToInt(ROW_CNT);
         for i := 0 to count - 1 do
         begin
            rv := geo_ins_GEOGDDET(SLP_CLS, DEPT_CD, YR, lsNextSEQ, VA_REM_CD[i], VA_OG_MONY[i], REM[i]);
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
   rv, count, i: Integer;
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
         rv := geo_upd_GEOGDCMT(CONT_NO, BMONY_SLPNO, BMONY_SLI_DTE, MAK_DTE, OG_MONY, AMOUNT,
            EXP_NM, CTNT, ACCT_CD, US_VEN_CD, US_VEN_EXP, US_VEN_NM, LC_DTE,
            LC_NO, BL_NO, SLP_CLS_CD, PUTIN_DTE, DELAY_DAYS, DELAY_MONY, SLP_SEQ_NO,
            SLP_BMONY_CD, ID, USER_DATE, I_SLP_CLS, I_DEPT_CD, I_YR, I_SEQ);

         count := StrToInt(ROW_CNT);
         for i := 0 to count - 1 do
         begin
            if Trim(Stateflag[i]) = 'E' then
               rv := geo_upd_GEOGDDET(VA_OG_MONY[i], REM[i], I_SLP_CLS, I_DEPT_CD, I_YR, I_SEQ, VA_REM_CD[i]);
            if Trim(Stateflag[i]) = 'I' then
               rv := geo_ins_GEOGDDET(I_SLP_CLS, I_DEPT_CD, I_YR, I_SEQ, VA_REM_CD[i], VA_OG_MONY[i], REM[i]);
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
   rv: Integer;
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
         rv := geo_del_GEOGDDET(I_SLP_CLS, I_DEPT_CD, I_YR, I_SEQ, VA_REM_CD);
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
   rv, i, count: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   count := StrToInt(ROW_CNT);
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
         rv := geo_del_GEOGDCMT(I_SLP_CLS, I_DEPT_CD, I_YR, I_SEQ);
         for i := 0 to count - 1 do
         begin
            rv := geo_del_GEOGDDET(I_SLP_CLS, I_DEPT_CD, I_YR, I_SEQ, VA_REM_CD[i]);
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
   i, count, rv: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      count := StrToInt(ROW_CNT);

      with ADOQuery9 do
      begin
         for i := 0 to count - 1 do
         begin
            if StateFlag[i] = 'I' then
               rv := geb_ins_GEBFCSTT(ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i], CONT_DTE[i], CASE_UNT[i],
                  CONV_QTY[i], VENDOR_CD[i], MAKER_CD[i], CONT_PRC[i], MGT_CLS[i],
                  BUY_REQ_CLS[i], SDTE[i], EDTE[i])
            else
               if StateFlag[i] = 'E' then
               rv := geb_upd_GEBFCSTT(CASE_UNT[i], CONV_QTY[i], VENDOR_CD[i], MAKER_CD[i], CONT_PRC[i],
                  MGT_CLS[i], BUY_REQ_CLS[i], SDTE[i], EDTE[i], ASSET_CLS[i],
                  MTR_CD[i], MTR_SUBCD[i], CONT_DTE[i]);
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
            (*접수번호 채번*)
            lsNextSEQ := get_nextSEQ(ACPT_CLS, ACPT_DEPT, ACPT_YR);
            if lsNextSEQ = '0' then
            begin
               llRc := rollback_work(ADOQuery9);
               Exit;
            end;
            lsACPTNO := ACPT_CLS + ACPT_DEPT_BAR + ACPT_YR + lsNextSEQ;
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
               if CONV_QTY[liInx] = '' then
                  CONV_QTY[liInx] := '0';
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
               if CONV_QTY[liInx] = '' then
                  CONV_QTY[liInx] := '0';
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
   lsNextSEQ: string;
   count: Integer;
   i, rv: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      lsNextSEQ := get_nextSEQ(BID_CLS, DEPT_CD, YR);
      geb_ins_GEBIDDCT(BID_CLS, DEPT_CD, YR, lsNextSEQ, NAT_CLS, WRK_DTE, INS_PER,
         TOT_MONY, CNSLT_NO, BUD_AGRE_NO, REM, ID, USER_DATE);
      count := StrToInt(D_COUNT);
      for i := 0 to count - 1 do
      begin
         rv := geb_ins_GEBIDDDT(BID_CLS, DEPT_CD, YR, lsNextSEQ, D_LINE_NO[i], D_SEQ_NO[i], D_ACCT_CD[i], D_BID_CLS_CD[i],
            D_BID_GRP_CD[i], D_ASSET_CLS[i], D_MTR_CD[i], D_MTR_SUBCD[i], D_MAKER_CD_1[i], D_INS_M1[i], D_MAKER_CD_2[i],
            D_INS_M2[i], D_MAKER_CD_3[i], D_INS_M3[i], D_MAKER_CD_4[i], D_INS_M4[i], D_MAKER_CD_5[i], D_INS_M5[i],
            D_INS_MONY[i], D_INS_BO[i], D_INS_PER[i], D_INS_S_MONY[i], D_BEF_PRC[i], D_QTY[i], D_SER_PRC[i],
            D_SER_RAT[i], D_MONY[i], D_REM[i], D_BUD_AGRE_NO[i], CNSLT_NO, D_END_YN[i]);
         BID_NO[i] := BID_CLS + DEPT_CD_BAR + YR + lsNextSEQ;
         rv := geb_upd_GEBRDEST_01(BID_NO[i], D_SEQ_NO[i], D_BID_CLS_CD[i], BUY_CLS[i], BUY_DEPT[i], B_YR[i],
            B_SEQ[i], D_ASSET_CLS[i], D_MTR_CD[i], D_MTR_SUBCD[i]);
         rv := gec_upd_GECNSTDT_03(D_SER_PRC[i], D_MONY[i], CNSLT_CLS[i], DEPT_CD, C_YR[i], C_SEQ[i], D_ASSET_CLS[i], D_MTR_CD[i], D_MTR_SUBCD[i]);
         rv := gec_upd_GECNSTCT_02(TOT_MONY, ID, USER_DATE, CNSLT_CLS[i], DEPT_CD, C_YR[i], C_SEQ[i]);
         rv := gem_upd_GEMTCDIT_02(D_INS_PRC[i], D_ASSET_CLS[i], D_MTR_CD[i], D_MTR_SUBCD[i]);
      end;                                        // for4 end;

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
   Result := StrToInt(lsNextSEQ);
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
   count, i, rv: Integer;
   temp: string;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   temp := FloatToStr(D_COUNT);
   count := StrToInt(temp);
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      rv := geb_del_GEBIDDCT(BID_CLS, DEPT_CD, YR, SEQ);
      for i := 0 to count - 1 do
      begin
         rv := geb_del_GEBIDDDT(BID_CLS, DEPT_CD, YR, SEQ, D_LINE_NO[i]);
         rv := geb_upd_GEBRDEST_01(BID_NO, BID_NO, BID_NO, BUY_CLS[i], BUY_DEPT[i], B_YR[i], B_SEQ[i],
            D_ASSET_CLS[i], D_MTR_CD[i], D_MTR_SUBCD[i]);
         rv := gec_upd_GECNSTDT_01(BID_NO, BID_NO, CNSLT_CLS[i], DEPT_CD, C_YR[i], C_SEQ[i],
            D_ASSET_CLS[i], D_MTR_CD[i], D_MTR_SUBCD[i]);
      end;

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
   i, rv, count: INteger;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      geb_upd_GEBIDDCT(WRK_DTE, M_INS_PER, TOT_MONY, M_REM, ID, USER_DATE, BID_CLS,
         DEPT_CD, YR, SEQ);
      count := StrToInt(D_COUNT);
      for i := 0 to count - 1 do
      begin
         geb_upd_GEBIDDDT(SEQ_NO[i], BID_CLS_CD[i], BID_GRP_CD[i], MAKER_CD_1[i], INS_M1[i], MAKER_CD_2[i],
            INS_M2[i], MAKER_CD_3[i], INS_M3[i], MAKER_CD_4[i], INS_M4[i], MAKER_CD_5[i],
            INS_M5[i], INS_MONY[i], INS_BO[i], T_INS_PER[i], INS_S_MONY[i], BEF_PRC[i], SER_PRC[i],
            SER_RAT[i], MONY[i], T_REM[i], BID_CLS, DEPT_CD, YR, SEQ, LINE_NO[i]);
         gec_upd_GECNSTDT_03(SER_PRC[i], MONY[i], CNSLT_CLS[i], DEPT_CD, C_YR[i], C_SEQ[i],
            D_ASSET_CLS[i], D_MTR_CD[i], D_MTR_SUBCD[i]);
         gec_upd_GECNSTCT_02(TOT_MONY, ID, USER_DATE, CNSLT_CLS[i], DEPT_CD, C_YR[i], C_SEQ[i]);
         gem_upd_GEMTCDIT_02(D_INS_PRC[i], D_ASSET_CLS[i], D_MTR_CD[i], D_MTR_SUBCD[i]);

      end;                                        // for end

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
   count, i, j, rv, count1: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      count := StrToInt(ROW_CNT);
      for i := 0 to count - 1 do                  //204-07-24
      begin
         rv := gea_ins_GEAPPCCT(APP_VEN_NO[i], BID_CLS, DEPT_CD, YR, SEQ, NAT_CLS, APP_DTE,
            APP_EVI_MONY[i], APP_TOT_MONY, BID_SEQ, REM, CASH_CD, ID, USER_DATE);

         count1 := StrToInt(ROW_T_CNT);
         for j := 0 to count1 - 1 do
         begin
            {	showmessage(APP_VEN_NO[j]+', '+ BID_CLS+', '+ DEPT_CD+', '+ YR+', '+ SEQ+', '+ BID_SEQ+', '+ BID_CLS_CD[j]+', '+
                          BID_GRP_CD[j]+', '+ APP_MONY[j]+', APP_RAT = '+ APP_RAT[j]+', '+ WIN_MIN_MONY[j]+', '+ WIN_MONY[j]+', '+
                          WIN_CLS_CD[j]+', '+ MAKER_CD[j]+', '+ INS_MONY[j]+', '+ REM);}
            rv := gea_ins_GEAPPCDT(APP_VEN_NO[i], BID_CLS, DEPT_CD, YR, SEQ, BID_SEQ, BID_CLS_CD[j],
               BID_GRP_CD[j], APP_MONY[j], APP_RAT[j], WIN_MIN_MONY[j], WIN_MONY[j],
               WIN_CLS_CD[j], MAKER_CD[j], INS_MONY[j], REM);
         end;
      end;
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
   i, count, rv, j, count1: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      count := StrToInt(ROW_CNT);
      for i := 0 to count - 1 do
      begin
         if StateFlag[i] = 'E' then
            rv := gea_upd_GEAPPCCT(APP_EVI_MONY[i], APP_TOT_MONY, REM, CASH_CD, ID, USER_DATE,
               APP_VEN_NO[i], BID_CLS, DEPT_CD, YR, SEQ);
         if StateFlag[i] = 'I' then
         begin
            rv := gea_ins_GEAPPCCT(APP_VEN_NO[i], BID_CLS, DEPT_CD, YR, SEQ, NAT_CLS, APP_DTE,
               APP_EVI_MONY[i], APP_TOT_MONY, BID_SEQ, REM, CASH_CD, ID, USER_DATE);
            count1 := StrToInt(ROW_T_CNT);
            for j := 0 to count1 - 1 do
               rv := gea_ins_GEAPPCDT(APP_VEN_NO[i], BID_CLS, DEPT_CD, YR, SEQ, BID_SEQ, BID_CLS_CD[j],
                  BID_GRP_CD[j], APP_MONY[j], APP_RAT[j], WIN_MIN_MONY[j], WIN_MONY[j],
                  WIN_CLS_CD[j], MAKER_CD[j], INS_MONY[j], T_REM[j]);
         end;                                     // if end;
      end;                                        // for i end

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
   i, count, rv: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      count := StrToInt(ROW_CNT);
      for i := 0 to count - 1 do
      begin
         rv := gea_del_GEAPPCCT_01(APP_VEN_NO[i], BID_CLS, DEPT_CD, YR, SEQ);
         rv := gea_del_GEAPPCDT_01(APP_VEN_NO[i], BID_CLS, DEPT_CD, YR, SEQ);
      end;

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
   i, rv, count: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      rv := gea_upd_GEAPPCCT_01(APP_TOT_MONY, BID_SEQ, ID, USER_DATE, APP_VEN_NO,
         BID_CLS, DEPT_CD, YR, SEQ);
      count := StrToInt(ROW_CNT);
      for i := 0 to count - 1 do
         rv := gea_upd_GEAPPCDT(APP_MONY[i], APP_RAT[i], WIN_MONY[i], WIN_CLS_CD[i], MAKER_CD[i], INS_MONY[i],
            REM[i], APP_VEN_NO, BID_CLS, DEPT_CD, YR, SEQ, BID_SEQ, BID_CLS_CD[i], BID_GRP_CD[i]);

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
   i, rv, count: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      rv := geb_upd_GEBIDDCT_01(PROC_END_CD, PROC_END_DTE, ID, USER_DATE, BID_CLS,
         DEPT_CD, YR, SEQ);
      count := StrToInt(ROW_CNT);
      for i := 0 to count - 1 do
      begin
         if END_YN[i] = 'Y' then
         begin
            rv := geb_upd_GEBIDDDT_01(WIN_VEN_CD[i], WIN_MONY[i], WIN_RAT[i], CHO_MAKER_CD[i],
               REM[i], NOWIN_CNT[i], MID_MAN_YN[i], END_YN[i], BID_CLS, DEPT_CD,
               YR, SEQ, LINE_NO[i]);
            rv := gea_upd_GEAPPCDT_01(WIN_MIN_MONY[i], WIN_MONY[i], WIN_CLS_CD[i], WIN_VEN_CD[i], BID_CLS,
               DEPT_CD, YR, SEQ, BID_SEQ, BID_CLS_CD[i], BID_GRP_CD[i]);
         end
         else
            rv := geb_upd_GEBIDDDT_01(WIN_VEN_CD[i], WIN_MONY[i], WIN_RAT[i], CHO_MAKER_CD[i], REM[i], NOWIN_CNT[i],
               MID_MAN_YN[i], END_YN[i], BID_CLS, DEPT_CD, YR, SEQ, LINE_NO[i]);
      end;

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
