unit ge1_t_01_c;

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

function ins_GECDCMNT (CONT_SEND_CD, DEPT_CD, YR, SEQ, CONT_DTE, VENDOR_CD,
     CONT_SDTE, CONT_EDTE, CONT_MONY, MTR_CNT, OCC_CD,
     CONT_CLS, ID, USER_DATE, HOSPI, BUD_SEQ_NO, COMMENTS: string): Integer;

function ins_GEBRCMST (BUY_CLS, DEPT_CD, YR, SEQ, DTE, TOT_MONY, MTR_CNT, BUY_REQ_RSN, REG_CD, BUY_REQ_CLS,
     ID, USER_DATE, HOSPI, BUD_SEQNO, BUY_NO, BUD_AGRE_YN, BUD_AGRE_NO: string): Integer;

function upd_GEBRCMST (DTE, TOT_MONY, MTR_CNT, BUY_REQ_RSN, BUY_NO, REG_CD,
     BUY_REQ_CLS, BUD_AGRE_YN, BUD_AGRE_NO, ID, USER_DATE,
     HOSPI, BUD_SEQNO, BUY_CLS, DEPT_CD, YR, SEQ, ACPTNO, ACPT_DTE, EZ_SEND: string): Integer;

function upd_GEBRCMST_BUD (BUY_CLS, DEPT_CD, YR, SEQ: string): Integer;

function getBudReminiderMoney (asCOSTUNT, asACCTCD, asCONT_DTE: string): Double;
function CheckingBudRange2 (asCOSTUNT, asACCTCD, asCONT_DTE: string; adMoney: double): Boolean;
function CheckingBudRange (asCONT_SEND_CD, asDEPT_CD, asYR, asSEQ, asCONT_DTE: string): Boolean;

function save_GCBGAGRT (CONT_SEND_CD, DEPT_CD, YR, SEQ, CONT_DTE, ID, JOBTYPE: string): Integer;

function ins_GEBRDEST (BUY_CLS, DEPT_CD, YR, SEQ, LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD,
     CASE_UNT, CONV_QTY, REQ_DTE, ACCT_CD, CURR_STCK_QTY, AUTH_QTY, MAYB_PRC,
     MONY, MGT_CLS, REQ_QTY, FXASSET_MGTNO, IVPJ_CD, BUD_ACCT_CD, BUD_ACCT_MP, ACOUITEM: string): Integer;
function upd_GEBRDEST (ASSET_CLS, MTR_CD, MTR_SUBCD, CASE_UNT, CONV_QTY, REQ_DTE, ACCT_CD, CURR_STCK_QTY,
     AUTH_QTY, MAYB_PRC, MONY, MGT_CLS, REQ_QTY, FXASSET_MGTNO, IVPJ_CD, BUD_ACCT_CD,
     BUD_ACCT_MP, ACOUITEM, BUY_CLS, DEPT_CD, YR, SEQ, LINE_NO, ACPTNO: string): Integer;

function del_GEBRDEST (BUY_CLS, DEPT_CD, YR, SEQ, LINE_NO: string): Integer;

function ins_GECDDETT (CONT_SEND_CD, DEPT_CD, YR, SEQ, ASSET_CLS, MTR_CD, MTR_SUBCD,
     CASE_UNT, CONV_QTY, ACCT_CD, CONT_POINT_QTY, PRC,
     MONY, MAKER_CD: string): Integer;
function del_GECDDETT (CONT_SEND_CD, DEPT_CD, YR, SEQ, LINE_NO: string): Integer;
function del_GECDCMNT (CONT_SEND_CD, DEPT_CD, YR, SEQ: string): Integer;
function putin_check (CONT_SEND_CD, DEPT_CD, YR, SEQ, LINE_NO: string): Integer;

//요기부터 jsr
function geb_ins_GEBRDEST01 (BUY_CLS, DEPT_CD, YR, SEQ, LINE_NO, ASSET_CLS, MTR_CD,
     MTR_SUBCD, REQ_DTE, ACCT_CD, REQ_QTY, AUTH_QTY,
     MAYB_PRC, MONY, FXASSET_MGTNO: string): Integer;
function geb_upd_GEBRCMST01 (DTE, TOT_MONY, MTR_CNT, BUY_REQ_RSN, BUY_NO, BUD_AGRE_YN,
     BUD_AGRE_NO, ID, USER_DATE, BUY_CLS, DEPT_CD, YR, SEQ, ACPTNO, ACPT_DTE, EZ_SEND: string): Integer;
function geb_upd_GEBRDEST01 (ASSET_CLS, MTR_CD, MTR_SUBCD, REQ_DTE, ACCT_CD,
     REQ_QTY, AUTH_QTY, MAYB_PRC, MONY, FXASSET_MGTNO,
     BUY_CLS, DEPT_CD, YR, SEQ, LINE_NO, ACPTNO: string): Integer;
function geb_ins_GEBRCMST01 (BUY_CLS, DEPT_CD, YR, lsNextSeq, DTE, TOT_MONY, MTR_CNT,
     BUY_REQ_RSN, BUY_NO, BUD_AGRE_YN, BUD_AGRE_NO, BUY_REQ_CLS, ID, USER_DATE: string): Integer;
function geb_ins_GEBRCMOT01 (BUY_CLS, DEPT_CD, YR, lsNextSeq, DTE, TOT_MONY, MTR_CNT,
     MGT_DEPT, BUY_REQ_RSN, ID, USER_DATE: string): Integer;
function geb_ins_GEBRDEOT01 (BUY_CLS, DEPT_CD, YR, lsNextSeq, LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD, MTR_NM, MTR_SZ,
     UNT, REQ_DTE,
     ACCT_CD, REQ_QTY, MAYB_PRC, BUY_REQ_MONY: string): Integer;
function geb_upd_GEBRCMOT (DTE, TOT_MONY, MTR_CNT, MGT_DEPT, BUY_REQ_RSN, ID, USER_DATE,
     BUY_CLS, DEPT_CD, YR, SEQ: string): Integer;
function geb_upd_GEBRDEOT (ASSET_CLS, MTR_CD, MTR_SUBCD, MTR_NM, MTR_SZ, UNT, REQ_DTE,
     REQ_QTY, MAYB_PRC, BUY_REQ_MONY, BUY_CLS, DEPT_CD, YR, SEQ, LINE_NO: string): Integer;
function geb_ins_GEBRCMAT (BUY_CLS, DEPT_CD, YR, lsNextSeq, DTE, TOT_MONY, MTR_CNT,
     BUY_REQ_RSN, ADM_DEPT, ID, USER_DATE: string): Integer;
function geb_ins_GEBRDEAT (BUY_CLS, DEPT_CD, YR, lsNextSeq, LINE_NO, ASSET_CLS,
     MTR_CD, MTR_SUBCD, MTR_NM, MTR_SZ, UNT, REQ_DTE, ACCT_CD, REQ_QTY: string): Integer;
function geb_upd_GEBRCMAT (TOT_MONY, MTR_CNT, ADM_DEPT, BUY_REQ_RSN, ID, USER_DATE, BUY_CLS, DEPT_CD,
     YR, SEQ: string): Integer;
function geb_upd_GEBRDEAT (ASSET_CLS, MTR_CD, MTR_SUBCD, MTR_NM, MTR_SZ, UNT, REQ_DTE, ACCT_CD,
     REQ_QTY, BUY_CLS, DEPT_CD, YR, SEQ, LINE_NO: string): Integer;
function geb_upd_GEBRCMAT01 (PROC_END_YN, PROC_END_DTE, SUM_BUY_NO, SUM_CHO_CD,
     R_BUY_CLS, R_DEPT_CD, R_YR, R_SEQ: string): Integer;
function geb_ins_GEBRDEOT (BUY_CLS, DEPT_CD, YR, lsNextSeq, LINE_NO, ASSET_CLS,
     MTR_CD, MTR_SUBCD, MTR_NM, MTR_SZ, UNT, REQ_DTE, ACCT_CD, REQ_QTY: string): Integer;

//요기까지 jsr


function ge1_t_01_012 (ROW_CNT: string;
     BUY_CLS: string;
     DEPT_CD: string;
     YR: string;
     DTE: string;
     MTR_CNT: string;
     MGT_DEPT: string;
     ID: string;
     USER_DATE: string;
     R_BUY_CLS: Variant;
     R_DEPT_CD: Variant;
     R_YR: Variant;
     R_SEQ: Variant;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     MTR_NM: Variant;
     MTR_SZ: Variant;
     UNT: Variant;
     REQ_DTE: Variant;
     ACCT_CD: Variant; //2004-08-12
     REQ_QTY: Variant;
     PROC_END_DTE: Variant;
     PROC_END_YN: Variant;
     SUM_CHO_CD: Variant;
     I_SLP_CLS: string;
     I_DEPT_CD: string;
     I_YR: string): LongInt;
function ge1_t_01_016 (ROW_CNT: string;
     BUY_CLS: string;
     DEPT_CD: string;
     YR: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     MTR_NM: Variant;
     MTR_SZ: Variant;
     UNT: Variant;
     REQ_DTE: Variant;
     MAYB_PRC: Variant;
     REQ_QTY: Variant;
     BUY_REQ_MONY: Variant;
     DTE: string;
     TOT_MONY: string;
     MTR_CNT: string;
     MGT_DEPT: string;
     BUY_REQ_RSN: string;
     ID: string;
     USER_DATE: string;
     StateFlag: Variant;
     I_SLP_CLS: string;
     I_DEPT_CD: string;
     I_YR: string;
     ACCT_CD: Variant): LongInt;
function ge1_t_01_001 (ROW_CNT: string;
     BUY_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     REQ_DTE: Variant;
     CURR_STCK_QTY: Variant;
     REQ_QTY: Variant;
     MAYB_PRC: Variant;
     MONY: Variant;
     DTE: string;
     TOT_MONY: string;
     MTR_CNT: string;
     BUY_REQ_RSN: string;
     REG_CD: string;
     BUY_REQ_CLS: string;
     ID: string;
     USER_DATE: string;
     StateFlag: Variant;
     FIS_YR: string;
     ACCT_CD: Variant;
     MGT_CLS: Variant;
     CASE_UNT: Variant;
     CONV_QTY: Variant;
     FIS_MONTH: string;
     AGRE_STEP: string;
     COST_UNT: string;
     BUD_SEQ_NO: string;
     BUD_DTE: string;
     REGDTE: string;
     HOSPI: string;
     BUD_SEQNO: string;
     ACPTNO: string;
     ACPT_DTE: string;
     EZ_SEND: string): LongInt;
function ge1_t_01_005 (ROW_CNT: string;
     BUY_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     MTR_NM: Variant;
     MTR_SZ: Variant;
     UNT: Variant;
     REQ_DTE: Variant;
     REQ_QTY: Variant;
     AUTH_QTY: Variant;
     MAYB_PRC: Variant;
     FXASSET_MGTNO: Variant;
     MONY: Variant;
     DTE: string;
     TOT_MONY: string;
     MTR_CNT: string;
     BUY_REQ_RSN: string;
     BUY_NO: string;
     BUD_AGRE_YN: string;
     BUD_AGRE_NO: string;
     ID: string;
     USER_DATE: string;
     StateFlag: Variant;
     FIS_YR: string;
     ACCT_CD: Variant;
     FIS_MONTH: string;
     AGRE_STEP: string;
     COST_UNT: string;
     BUD_DTE: string;
     REGDTE: string;
     ACPTNO: string;
     ACPT_DTE: string;
     EZ_SEND: string): LongInt;
function ge1_t_01_009 (BUY_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     LINE_NO: string;
     MONY: string;
     ID: string;
     USER_DATE: string): LongInt;
function ge1_t_01_020 (ROW_CNT: string;
     CONT_SEND_CD: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     CASE_UNT: Variant;
     ACCT_CD: Variant;
     CONT_POINT_QTY: Variant;
     CONV_QTY: Variant;
     PRC: Variant;
     MONY: Variant;
     MAKER_CD: Variant;
     CONT_DTE: string;
     VENDOR_CD: string;
     CONT_EDTE: string;
     CONT_MONY: string;
     MTR_CNT: string;
     ID: string;
     USER_DATE: string;
     COMMENTS: string; //2004-07-22비고추가
     StateFlag: Variant;
     FIS_YR: string;
     FIS_MONTH: string;
     AGRE_STEP: string;
     COST_UNT: string;
     BUD_SEQ_NO: string;
     BUD_DTE: string;
     REGDTE: string): LongInt;
function ge1_t_01_013 (BUY_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     LINE_NO: string;
     MONY: string;
     ID: string;
     USER_DATE: string): LongInt;
function ge1_t_01_017 (CONT_SEND_CD: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     LINE_NO: string;
     BUD_DTE: string;
     BUY_REQ_NO: string;
     MONY: string;
     ID: string;
     USER_DATE: string): LongInt;
function ge1_t_01_002 (BUY_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     LINE_NO: string;
     BUD_DTE: string;
     BUY_REQ_NO: string;
     MONY: string): LongInt;
function ge1_t_01_006 (ROW_CNT: string;
     BUY_CLS: string;
     DEPT_CD: string;
     YR: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     MTR_NM: Variant;
     MTR_SZ: Variant;
     UNT: Variant;
     REQ_DTE: Variant;
     REQ_QTY: Variant;
     AUTH_QTY: Variant;
     MAYB_PRC: Variant;
     FXASSET_MGTNO: Variant;
     MONY: Variant;
     DTE: string;
     TOT_MONY: string;
     MTR_CNT: string;
     BUY_REQ_RSN: string;
     BUY_NO: string;
     BUD_AGRE_YN: string;
     BUD_AGRE_NO: string;
     BUY_REQ_CLS: string;
     ID: string;
     USER_DATE: string;
     I_SLP_CLS: string;
     I_DEPT_CD: string;
     I_YR: string;
     StateFlag: Variant;
     FIS_YR: string;
     ACCT_CD: Variant;
     FIS_MONTH: string;
     AGRE_STEP: string;
     COST_UNT: string;
     BUD_DTE: string;
     REGDTE: string): LongInt;
function ge1_t_01_021 (ROW_CNT: string;
     CONT_SEND_CD: string;
     DEPT_CD: string;
     YR: string;
     SEQ: Variant;
     vBUY_REQ_NO: Variant): LongInt;
function ge1_t_01_010 (BUY_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string): LongInt;
function ge1_t_01_014 (BUY_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string): LongInt;
function ge1_t_01_018 (CONT_SEND_CD: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     BUD_DTE: string;
     BUY_REQ_NO: string): LongInt;
function ge1_t_01_003 (ROW_CNT: string;
     BUY_CLS: string;
     DEPT_CD: string;
     YR: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     REQ_DTE: Variant;
     CURR_STCK_QTY: Variant;
     REQ_QTY: Variant;
     MAYB_PRC: Variant;
     MONY: Variant;
     DTE: string;
     TOT_MONY: string;
     MTR_CNT: string;
     BUY_REQ_RSN: string;
     REG_CD: string;
     BUY_REQ_CLS: string;
     ID: string;
     USER_DATE: string;
     StateFlag: Variant;
     I_SLP_CLS: string;
     I_DEPT_CD: string;
     I_YR: string;
     FIS_YR: string;
     ACCT_CD: Variant;
     MGT_CLS: Variant;
     CASE_UNT: Variant;
     CONV_QTY: Variant;
     FIS_MONTH: string;
     AGRE_STEP: string;
     COST_UNT: string;
     BUD_SEQ_NO: string;
     BUD_DTE: string;
     REGDTE: string;
     HOSPI: string;
     BUD_SEQNO: string): LongInt;
function ge1_t_01_007 (ROW_CNT: string;
     BUY_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     MTR_NM: Variant;
     MTR_SZ: Variant;
     UNT: Variant;
     REQ_DTE: Variant;
     ACCT_CD: Variant; //2004-08-12
     REQ_QTY: Variant;
     DTE: string;
     MTR_CNT: string;
     TOT_MONY: string;
     ADM_DEPT: string;
     BUY_REQ_RSN: string;
     ID: string;
     USER_DATE: string;
     StateFlag: Variant): LongInt;
function ge1_t_01_022 (I_MGT_DEPT: string;
     ACCT_CD_F: string;
     ACCT_CD_T: string;
     CONT_DTE: string;
     CONT_EDTE: string;
     STCK_DTE: string;
     CONT_SEND_CD: string;
     DEPT_CD: string;
     YR: string;
     ID: string;
     USER_DATE: string;
     I_SLP_CLS: string;
     I_DEPT_CD: string;
     I_YR: string;
     var cnt: string;
     var sum: string;
     var SeqFrom: string;
     var SeqTo: string;
     FIS_YR: string;
     FIS_MONTH: string;
     AGRE_STEP: string;
     COST_UNT: string;
     BUD_SEQ_NO: string;
     BUD_DTE: string;
     REGDTE: string): LongInt;
function ge1_t_01_015 (ROW_CNT: string;
     BUY_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     MTR_NM: Variant;
     MTR_SZ: Variant;
     UNT: Variant;
     REQ_DTE: Variant;
     MAYB_PRC: Variant;
     REQ_QTY: Variant;
     BUY_REQ_MONY: Variant;
     DTE: string;
     TOT_MONY: string;
     MTR_CNT: string;
     MGT_DEPT: string;
     BUY_REQ_RSN: string;
     ID: string;
     USER_DATE: string;
     StateFlag: Variant;
     ACCT_CD: Variant): LongInt;
function ge1_t_01_019 (ROW_CNT: string;
     CONT_SEND_CD: string;
     DEPT_CD: string;
     YR: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     CASE_UNT: Variant;
     ACCT_CD: Variant;
     CONT_POINT_QTY: Variant;
     CONV_QTY: Variant;
     PRC: Variant;
     MONY: Variant;
     MAKER_CD: Variant;
     CONT_DTE: string;
     VENDOR_CD: string;
     CONT_EDTE: string;
     CONT_MONY: string;
     MTR_CNT: string;
     ID: string;
     USER_DATE: string;
     COMMENTS: string; //2004-07-22비고추가
     StateFlag: Variant;
     I_SLP_CLS: string;
     I_DEPT_CD: string;
     I_YR: string;
     FIS_YR: string;
     FIS_MONTH: string;
     AGRE_STEP: string;
     COST_UNT: string;
     BUD_SEQ_NO: string;
     BUD_DTE: string;
     REGDTE: string;
     OCC_CD: string): LongInt;
function ge1_t_01_004 (BUY_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     BUD_DTE: string;
     BUY_REQ_NO: string): LongInt;
function ge1_t_01_008 (ROW_CNT: string;
     BUY_CLS: string;
     DEPT_CD: string;
     YR: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     MTR_NM: Variant;
     MTR_SZ: Variant;
     UNT: Variant;
     REQ_DTE: Variant;
     ACCT_CD: Variant; //2004-08-12
     REQ_QTY: Variant;
     DTE: string;
     TOT_MONY: string;
     MTR_CNT: string;
     ADM_DEPT: string;
     BUY_REQ_RSN: string;
     ID: string;
     USER_DATE: string;
     StateFlag: Variant;
     I_SLP_CLS: string;
     I_DEPT_CD: string;
     I_YR: string): LongInt;
function ge1_t_01_023 (BUY_CLS: string;
     DEPT_CD: string;
     YR: string;
     DTE: string;
     BUY_REQ_RSN: string;
     REG_CD: string;
     BUY_REQ_CLS: string;
     ID: string;
     USER_DATE: string;
     HOSPI: string;
     BUD_SEQNO: string): LongInt;

implementation
uses DBT0, //GE2102T0,
     GECommon,
     GeFunc,
     ge1_ez_module
, DebugPrint, uLoggerConst, uLogger;

function geb_ins_GEBRDEOT (BUY_CLS, DEPT_CD, YR, lsNextSeq, LINE_NO, ASSET_CLS,
     MTR_CD, MTR_SUBCD, MTR_NM, MTR_SZ, UNT, REQ_DTE, ACCT_CD, REQ_QTY: string): Integer;
var
     ADOQuery9: TADOQuery;
     lsStep: string;
begin
     Result := 0;
     lsStep := '';
     if Trim (REQ_QTY) = '' then
          REQ_QTY := '0';
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               Close;
               lsStep := 'geb_ins_GEBRDEOT';
               with SQL do
               begin
                    Clear;
                    ADD ('   insert into GEBRDEOT(                ');
                    ADD ('        		BUY_CLS,        ');
                    ADD ('			DEPT_CD,        ');
                    ADD ('			YR,             ');
                    ADD ('			SEQ,            ');
                    ADD ('			LINE_NO,        ');
                    ADD ('			ASSET_CLS,      ');
                    ADD ('			MTR_CD,         ');
                    ADD ('			MTR_SUBCD,      ');
                    ADD ('			MTR_NM,         ');
                    ADD ('			MTR_SZ,         ');
                    ADD ('			UNT,            ');
                    ADD ('			REQ_DTE,        ');
                    ADD ('   ACCT_CD,        ');
                    ADD ('			REQ_QTY         ');
                    ADD ('			)               ');
                    ADD ('        values (                        ');
                    ADD ('   rtrim(''' + BUY_CLS + '''),         ');
                    ADD ('		rtrim(''' + DEPT_CD + '''),         ');
                    ADD ('		rtrim(''' + YR + '''),              ');
                    ADD ('		convert(integer, rtrim(''' + lsNextSeq + ''')),            ');
                    ADD ('		convert(integer, rtrim(''' + LINE_NO + ''')),          ');
                    ADD ('		rtrim(''' + ASSET_CLS + '''), 	');
                    ADD ('		rtrim(''' + MTR_CD + '''), 	        ');
                    ADD ('		rtrim(''' + MTR_SUBCD + '''), 	');
                    ADD ('		rtrim(''' + MTR_NM + '''), 	        ');
                    ADD ('		rtrim(''' + MTR_SZ + '''), 	        ');
                    ADD ('		rtrim(''' + UNT + '''), 	        ');
                    ADD ('		rtrim(''' + REQ_DTE + '''),	        ');
                    ADD ('		rtrim(''' + ACCT_CD + '''),	        ');
                    ADD ('		convert(float, rtrim(''' + REQ_QTY + '''))   ');
                    ADD ('		)                       ');
               end;
               ExecSQL;
          end;
     except
          on E: Exception do
          begin
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);
               Exit;
          end;

     end;
     Result := 1;
end;

function geb_upd_GEBRCMAT01 (PROC_END_YN, PROC_END_DTE, SUM_BUY_NO, SUM_CHO_CD,
     R_BUY_CLS, R_DEPT_CD, R_YR, R_SEQ: string): Integer;
var
     ADOQuery9: TADOQuery;
     lsStep: string;
begin
     Result := 0;
     lsStep := '';
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               Close;
               lsStep := 'geb_upd_GEBRCMAT';
               with SQL do
               begin
                    Clear;
                    ADD (' update GEBRCMAT                                  ');
                    ADD ('        set                                       ');
                    ADD ('	PROC_END_YN        =rtrim(''' + PROC_END_YN + '''),	  ');
                    ADD ('	PROC_END_DTE       =rtrim(''' + PROC_END_DTE + '''),	');
                    ADD ('	SUM_BUY_NO         =rtrim(''' + SUM_BUY_NO + '''),	  ');
                    ADD ('	SUM_CHO_CD         =rtrim(''' + SUM_CHO_CD + ''')     ');
                    ADD ('  where                                           ');
                    ADD ('       (  BUY_CLS            =rtrim(''' + R_BUY_CLS + ''')  ) ');
                    ADD ('   and (  DEPT_CD            =rtrim(''' + R_DEPT_CD + ''')  ) ');
                    ADD ('   and (  YR                 =rtrim(''' + R_YR + ''')  )      ');
                    ADD ('   and (  SEQ                =convert(integer, rtrim(''' + R_SEQ + '''))  )    ');
               end;
               ExecSQL;
          end;
     except
          on E: Exception do
          begin
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);
               Exit;
          end;

     end;
     Result := 1;
end;

function geb_upd_GEBRCMAT (TOT_MONY, MTR_CNT, ADM_DEPT, BUY_REQ_RSN, ID, USER_DATE, BUY_CLS, DEPT_CD,
     YR, SEQ: string): Integer;
var
     ADOQuery9: TADOQuery;
     lsStep: string;
begin
     Result := 0;
     lsStep := '';
     if Trim (TOT_MONY) = '' then
          TOT_MONY := '0';
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               Close;
               lsStep := 'geb_upd_GEBRCMAT';
               with SQL do
               begin
                    Clear;
                    ADD (' update GEBRCMAT                                     ');
                    ADD ('        set                                          ');
                    ADD ('	TOT_MONY           =convert(float, rtrim(''' + TOT_MONY + ''')),    ');
                    ADD ('	MTR_CNT            =convert(integer, rtrim(''' + MTR_CNT + ''')),	     ');
                    ADD ('	ADM_DEPT           =rtrim(''' + ADM_DEPT + '''),	     ');
                    ADD ('	BUY_REQ_RSN        =rtrim(''' + BUY_REQ_RSN + '''),	     ');
                    ADD ('	ID                 =rtrim(''' + ID + '''),	             ');
                    ADD ('	USER_DATE          =rtrim(''' + USER_DATE + ''')         ');
                    ADD ('  where                                              ');
                    ADD ('       (  BUY_CLS            =rtrim(''' + BUY_CLS + ''')  )      ');
                    ADD ('   and (  DEPT_CD            =rtrim(''' + DEPT_CD + ''')  )      ');
                    ADD ('   and (  YR                 =rtrim(''' + YR + ''')  )           ');
                    ADD ('   and (  SEQ                =convert(integer, rtrim(''' + SEQ + '''))  )         ');
               end;
               ExecSQL;
          end;
     except
          on E: Exception do
          begin
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);
               Exit;
          end;

     end;
     Result := 1;
end;

function geb_upd_GEBRDEAT (ASSET_CLS, MTR_CD, MTR_SUBCD, MTR_NM, MTR_SZ, UNT, REQ_DTE, ACCT_CD,
     REQ_QTY, BUY_CLS, DEPT_CD, YR, SEQ, LINE_NO: string): Integer;
var
     ADOQuery9: TADOQuery;
     lsStep: string;
begin
     Result := 0;
     lsStep := '';
     if Trim (REQ_QTY) = '' then
          REQ_QTY := '0';
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               Close;
               lsStep := 'geb_upd_GEBRDEAT';
               with SQL do
               begin
                    Clear;
                    ADD (' update GEBRDEAT                                    ');
                    ADD ('        set                                         ');
                    ADD ('	ASSET_CLS          =rtrim(''' + ASSET_CLS + '''),	    ');
                    ADD ('	MTR_CD             =rtrim(''' + MTR_CD + '''),	    ');
                    ADD ('	MTR_SUBCD          =rtrim(''' + MTR_SUBCD + '''),	    ');
                    ADD ('	MTR_NM             =rtrim(''' + MTR_NM + '''),	    ');
                    ADD ('	MTR_SZ             =rtrim(''' + MTR_SZ + '''),	    ');
                    ADD ('	UNT                =rtrim(''' + UNT + '''),	            ');
                    ADD ('	REQ_DTE            =rtrim(''' + REQ_DTE + '''),	    ');
                    ADD (' ACCT_CD            =rtrim(''' + ACCT_CD + '''),     ');
                    ADD ('	REQ_QTY            =convert(float, rtrim(''' + REQ_QTY + '''))	');
                    ADD ('  where                                             ');
                    ADD ('       (  BUY_CLS            =rtrim(''' + BUY_CLS + ''')  )     ');
                    ADD ('   and (  DEPT_CD            =rtrim(''' + DEPT_CD + ''')  )     ');
                    ADD ('   and (  YR                 =rtrim(''' + YR + ''')  )          ');
                    ADD ('   and (  SEQ                =convert(integer, rtrim(''' + SEQ + '''))   )        ');
                    ADD ('   and (  LINE_NO            =convert(integer, rtrim(''' + LINE_NO + '''))  )      ');
               end;
               ExecSQL;
          end;
     except
          on E: Exception do
          begin
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);
               Exit;
          end;

     end;
     Result := 1;
end;

function geb_ins_GEBRDEAT (BUY_CLS, DEPT_CD, YR, lsNextSeq, LINE_NO, ASSET_CLS,
     MTR_CD, MTR_SUBCD, MTR_NM, MTR_SZ, UNT, REQ_DTE, ACCT_CD, REQ_QTY: string): Integer;
var
     ADOQuery9: TADOQuery;
     lsStep: string;
begin
     Result := 0;
     lsStep := '';
     if Trim (REQ_QTY) = '' then
          REQ_QTY := '0';
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               Close;
               lsStep := 'geb_ins_GEBRCMAT';
               with SQL do
               begin
                    Clear;
                    ADD ('   insert into GEBRDEAT(                  ');
                    ADD ('			BUY_CLS,          ');
                    ADD ('			DEPT_CD,          ');
                    ADD ('			YR,               ');
                    ADD ('			SEQ,              ');
                    ADD ('			LINE_NO,          ');
                    ADD ('			ASSET_CLS, 	  ');
                    ADD ('			MTR_CD, 	  ');
                    ADD ('			MTR_SUBCD, 	  ');
                    ADD ('			MTR_NM, 	  ');
                    ADD ('			MTR_SZ, 	  ');
                    ADD ('			UNT, 	          ');
                    ADD ('			REQ_DTE,	  ');
                    ADD ('   ACCT_CD,   ');
                    ADD ('			REQ_QTY           ');
                    ADD ('			)                 ');
                    ADD ('        values (                          ');
                    ADD ('   rtrim(''' + BUY_CLS + '''),           ');
                    ADD ('		rtrim(''' + DEPT_CD + '''),           ');
                    ADD ('		rtrim(''' + YR + '''),                ');
                    ADD ('		convert(integer, rtrim(''' + lsNextSeq + ''')),              ');
                    ADD ('		convert(integer, rtrim(''' + LINE_NO + ''')),            ');
                    ADD ('		rtrim(''' + ASSET_CLS + '''), 	  ');
                    ADD ('		rtrim(''' + MTR_CD + '''), 	          ');
                    ADD ('		rtrim(''' + MTR_SUBCD + '''), 	  ');
                    ADD ('		rtrim(''' + MTR_NM + '''), 	          ');
                    ADD ('		rtrim(''' + MTR_SZ + '''), 	          ');
                    ADD ('		rtrim(''' + UNT + '''), 	          ');
                    ADD ('		rtrim(''' + REQ_DTE + '''),	          ');
                    ADD ('  rtrim(''' + ACCT_CD + '''),           ');
                    ADD ('		convert(float, rtrim(''' + REQ_QTY + '''))  )');
               end;
               ExecSQL;
          end;
     except
          on E: Exception do
          begin
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);
               Exit;
          end;

     end;
     Result := 1;
end;

function geb_ins_GEBRCMAT (BUY_CLS, DEPT_CD, YR, lsNextSeq, DTE, TOT_MONY, MTR_CNT,
     BUY_REQ_RSN, ADM_DEPT, ID, USER_DATE: string): Integer;
var
     ADOQuery9: TADOQuery;
     lsStep: string;
begin
     Result := 0;
     lsStep := '';
     if Trim (TOT_MONY) = '' then
          TOT_MONY := '0';
     if Trim (MTR_CNT) = '' then
          MTR_CNT := '0';
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               Close;
               lsStep := 'geb_ins_GEBRCMAT';
               with SQL do
               begin
                    Clear;
                    ADD ('insert into GEBRCMAT(               ');
                    ADD ('		BUY_CLS,       ');
                    ADD ('		DEPT_CD,       ');
                    ADD ('		YR,            ');
                    ADD ('		SEQ,           ');
                    ADD ('		DTE,	       ');
                    ADD ('		TOT_MONY,      ');
                    ADD ('		MTR_CNT, 	');
                    ADD ('		BUY_REQ_RSN,   ');
                    ADD ('		ADM_DEPT, 	');
                    ADD ('		ID,            ');
                    ADD ('		USER_DATE      ');
                    ADD ('		)              ');
                    ADD ('     values (                       ');
                    ADD ('	rtrim(''' + BUY_CLS + '''),        ');
                    ADD ('	rtrim(''' + DEPT_CD + '''),        ');
                    ADD ('	rtrim(''' + YR + '''),             ');
                    ADD ('	convert(integer, rtrim(''' + lsNextSeq + ''')),           ');
                    ADD ('	rtrim(''' + DTE + '''),	       ');
                    ADD ('	convert(float, rtrim(''' + TOT_MONY + ''')),     ');
                    ADD ('	convert(integer, rtrim(''' + MTR_CNT + ''')), 	       ');
                    ADD ('	rtrim(''' + BUY_REQ_RSN + '''), 	');
                    ADD ('	rtrim(''' + ADM_DEPT + '''), 	');
                    ADD ('	rtrim(''' + ID + '''),             ');
                    ADD ('	rtrim(''' + USER_DATE + ''')  )    ');
               end;
               ExecSQL;
          end;
     except
          on E: Exception do
          begin
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);
               Exit;
          end;

     end;
     Result := 1;
end;

function geb_upd_GEBRDEOT (ASSET_CLS, MTR_CD, MTR_SUBCD, MTR_NM, MTR_SZ, UNT, REQ_DTE,
     REQ_QTY, MAYB_PRC, BUY_REQ_MONY, BUY_CLS, DEPT_CD, YR, SEQ, LINE_NO: string): Integer;
var
     ADOQuery9: TADOQuery;
     lsStep: string;
begin
     Result := 0;
     lsStep := '';
     if Trim (REQ_QTY) = '' then
          REQ_QTY := '0';
     if Trim (MAYB_PRC) = '' then
          MAYB_PRC := '0';
     if Trim (BUY_REQ_MONY) = '' then
          BUY_REQ_MONY := '0';
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               Close;
               lsStep := 'geb_upd_GEBRDEOT';
               with SQL do
               begin
                    Clear;
                    ADD (' update GEBRDEOT                                         ');
                    ADD ('        set                                              ');
                    ADD ('	ASSET_CLS          =    rtrim(' + QuotedStr (ASSET_CLS) + '),	         ');
                    ADD ('	MTR_CD             =    rtrim(' + QuotedStr (MTR_CD) + '),	         ');
                    ADD ('	MTR_SUBCD          =    rtrim(' + QuotedStr (MTR_SUBCD) + '),	         ');
                    ADD ('	MTR_NM             =    rtrim(' + QuotedStr (MTR_NM) + '),	         ');
                    ADD ('	MTR_SZ             =    rtrim(' + QuotedStr (MTR_SZ) + '),	         ');
                    ADD ('	UNT                =    rtrim(' + QuotedStr (UNT) + '),	                 ');
                    ADD ('	REQ_DTE            =    rtrim(' + QuotedStr (REQ_DTE) + '),	         ');
                    ADD ('	REQ_QTY            =    convert(float, ISNULL(rtrim(''' + REQ_QTY + '''),''0'')),	 ');
                    ADD ('	MAYB_PRC           =    convert(float, ISNULL(rtrim(''' + MAYB_PRC + '''),''0'')),	 ');
                    ADD ('	BUY_REQ_MONY       =    convert(float, ISNULL(rtrim(''' + BUY_REQ_MONY + '''),''0''))	');
                    ADD ('  where                                                  ');
                    ADD ('       (  BUY_CLS     =    rtrim(''' + BUY_CLS + ''')  )          ');
                    ADD ('   and (  DEPT_CD     =    rtrim(''' + DEPT_CD + ''')  )          ');
                    ADD ('   and (  YR          =    rtrim(''' + YR + ''')  )               ');
                    ADD ('   and (  SEQ         =    convert(integer, rtrim(''' + SEQ + '''))  )             ');
                    ADD ('   and (  LINE_NO     =    convert(integer, rtrim(''' + LINE_NO + '''))  )           ');
               end;
               ExecSQL;
          end;
     except
          on E: Exception do
          begin
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               SQLWriter (ADOQuery9);
               Showmessage (lsStep + E.Message);
               Exit;
          end;

     end;
     Result := 1;
end;

function geb_upd_GEBRCMOT (DTE, TOT_MONY, MTR_CNT, MGT_DEPT, BUY_REQ_RSN, ID, USER_DATE,
     BUY_CLS, DEPT_CD, YR, SEQ: string): Integer;
var
     ADOQuery9: TADOQuery;
     lsStep: string;
begin
     Result := 0;
     lsStep := '';
     if Trim (TOT_MONY) = '' then
          TOT_MONY := '0';
     if Trim (MTR_CNT) = '' then
          MTR_CNT := '0';
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               Close;
               lsStep := 'geb_upd_GEBRCMOT';
               with SQL do
               begin
                    Clear;
                    ADD (' update GEBRCMOT                                              ');
                    ADD ('        set                                                   ');
                    ADD ('	DTE                = rtrim(''' + DTE + '''),	                      ');
                    ADD ('	TOT_MONY           = convert(float, rtrim(''' + TOT_MONY + ''')),	              ');
                    ADD ('	MTR_CNT            = convert(integer, rtrim(''' + MTR_CNT + ''')),                    ');
                    ADD ('	MGT_DEPT	   			 = rtrim(''' + MGT_DEPT + '''),	              ');
                    ADD ('	BUY_REQ_RSN        = rtrim(''' + BUY_REQ_RSN + '''),	              ');
                    ADD ('	ID                 = rtrim(''' + ID + '''),	                      ');
                    ADD ('	USER_DATE          = rtrim(''' + USER_DATE + ''')                  ');
                    ADD ('  where                                                       ');
                    ADD ('       (  BUY_CLS   = rtrim(''' + BUY_CLS + ''')  )        /*Y*/  ');
                    ADD ('   and (  DEPT_CD   = rtrim(''' + DEPT_CD + ''')  )        /*Y*/  ');
                    ADD ('   and (  YR        = rtrim(''' + YR + ''')  )        /*Y*/       ');
                    ADD ('   and (  SEQ       = convert(integer, rtrim(''' + SEQ + '''))  )                  ');
               end;
               ExecSQL;
          end;
     except
          on E: Exception do
          begin
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);
               Exit;
          end;

     end;
     Result := 1;
end;

function geb_ins_GEBRDEOT01 (BUY_CLS, DEPT_CD, YR, lsNextSeq, LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD, MTR_NM, MTR_SZ,
     UNT, REQ_DTE,
     ACCT_CD, REQ_QTY, MAYB_PRC, BUY_REQ_MONY: string): Integer;
var
     ADOQuery9: TADOQuery;
     lsStep: string;
begin
     Result := 0;
     lsStep := '';
     if Trim (REQ_QTY) = '' then
          REQ_QTY := '0';
     if Trim (MAYB_PRC) = '' then
          MAYB_PRC := '0';
     if Trim (BUY_REQ_MONY) = '' then
          BUY_REQ_MONY := '0';
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               Close;
               lsStep := 'geb_ins_GEBRDEOT01';
               with SQL do
               begin
                    Clear;
                    ADD ('insert into GEBRDEOT(                          ');
                    ADD ('        		BUY_CLS,               ');
                    ADD ('			DEPT_CD,               ');
                    ADD ('			YR,                    ');
                    ADD ('			SEQ,                   ');
                    ADD ('			LINE_NO,               ');
                    ADD ('			ASSET_CLS,             ');
                    ADD ('			MTR_CD,                ');
                    ADD ('			MTR_SUBCD,             ');
                    ADD ('			MTR_NM,                ');
                    ADD ('			MTR_SZ,                ');
                    ADD ('			UNT,                   ');
                    ADD ('			REQ_DTE,               ');
                    ADD ('			ACCT_CD,               ');
                    ADD ('			REQ_QTY,               ');
                    ADD ('			MAYB_PRC,              ');
                    ADD ('			BUY_REQ_MONY           ');
                    ADD ('			)                      ');
                    ADD ('        values (                               ');
                    ADD ('   rtrim(''' + BUY_CLS + '''),                ');
                    ADD ('		rtrim(''' + DEPT_CD + '''),                ');
                    ADD ('		rtrim(''' + YR + '''),                     ');
                    ADD ('		convert(integer, rtrim(''' + lsNextSeq + ''')),                   ');
                    ADD ('		convert(integer, rtrim(''' + LINE_NO + ''')),                 ');
                    ADD ('		rtrim(''' + ASSET_CLS + '''), 	       ');
                    ADD ('		rtrim(''' + MTR_CD + '''), 	               ');
                    ADD ('		rtrim(''' + MTR_SUBCD + '''), 	       ');
                    ADD ('		' + QUOTEDSTR (MTR_NM) + ', 	               ');
                    ADD ('		rtrim(''' + MTR_SZ + '''), 	              								');
                    ADD ('		rtrim(''' + UNT + '''), 	              								  ');
                    ADD ('		rtrim(''' + REQ_DTE + '''),	             								  ');
                    ADD ('		rtrim(''' + ACCT_CD + '''),                								');
                    ADD ('		convert(float, rtrim(''' + REQ_QTY + ''')), 							');
                    ADD ('		convert(float, rtrim(''' + MAYB_PRC + ''')), 							');
                    ADD ('		convert(float, rtrim(''' + BUY_REQ_MONY + '''))       )		');
                    SQL.SaveToFile ('c:\geb_ins_GEBRDEOT01.sql');
               end;
               ExecSQL;
          end;
     except
          on E: Exception do
          begin
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);
               Exit;
          end;

     end;
     Result := 1;
end;

function geb_ins_GEBRCMOT01 (BUY_CLS, DEPT_CD, YR, lsNextSeq, DTE, TOT_MONY, MTR_CNT,
     MGT_DEPT, BUY_REQ_RSN, ID, USER_DATE: string): Integer;
var
     ADOQuery9: TADOQuery;
     lsStep: string;
     BUD_SEQNO, HOSPI: string;
begin
     Result := 0;
     lsStep := '';
     if Trim (TOT_MONY) = '' then
          TOT_MONY := '0';
     if Trim (MTR_CNT) = '' then
          MTR_CNT := '0';
     //2004-08-13
     BUD_SEQNO := '1'; //예산구분 당해년도로 설정
     HOSPI := OneCodeResult ('CCDEPART', 'HSP_CLS', 'DEPT_CD', DEPT_CD);

     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               Close;
               lsStep := 'geb_ins_GEBRCMOT01';
               with SQL do
               begin
                    Clear;
                    ADD (' insert into GEBRCMOT(                                  ');
                    ADD ('                 BUY_CLS,                               ');
                    ADD ('                 DEPT_CD,                               ');
                    ADD ('                 YR,                                    ');
                    ADD ('                 SEQ,                                   ');
                    ADD ('                 DTE,                                   ');
                    ADD ('                 TOT_MONY,                              ');
                    ADD ('                 MTR_CNT,                               ');
                    ADD ('                 MGT_DEPT,                              ');
                    ADD ('                 BUY_REQ_RSN,                           ');
                    ADD ('                 ID,                                    ');
                    ADD ('                 BUD_SEQNO,                             ');
                    ADD ('                 HOSPI    ,                             ');
                    ADD ('                 USER_DATE )                            ');
                    ADD ('        values (                                        ');
                    ADD ('         rtrim(''' + BUY_CLS + '''),                        ');
                    ADD ('         rtrim(''' + DEPT_CD + '''),                        ');
                    ADD ('         rtrim(''' + YR + '''),                             ');
                    ADD ('         convert(integer, rtrim(''' + lsNextSeq + ''')),    ');
                    ADD ('         rtrim(''' + DTE + '''),                            ');
                    ADD ('         convert(float, rtrim(''' + TOT_MONY + ''')),       ');
                    ADD ('         convert(integer, rtrim(''' + MTR_CNT + ''')),      ');
                    ADD ('         rtrim(''' + MGT_DEPT + '''),                       ');
                    ADD ('         rtrim(''' + BUY_REQ_RSN + '''),                    ');
                    ADD ('         rtrim(''' + ID + '''),                             ');
                    ADD ('         ' + BUD_SEQNO + ' ,                             ');
                    ADD ('         rtrim(''' + HOSPI + '''),                          ');
                    ADD ('         rtrim(''' + USER_DATE + ''')                       ');
                    ADD ('         )                                              ');
               end;
               ExecSQL;
          end;
     except
          on E: Exception do
          begin
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);
               Exit;
          end;

     end;
     Result := 1;
end;

function geb_ins_GEBRCMST01 (BUY_CLS, DEPT_CD, YR, lsNextSeq, DTE, TOT_MONY, MTR_CNT,
     BUY_REQ_RSN, BUY_NO, BUD_AGRE_YN, BUD_AGRE_NO, BUY_REQ_CLS, ID, USER_DATE: string): Integer;
var
     ADOQuery9: TADOQuery;
     lsStep: string;
     BUD_SEQNO, HOSPI: string;
begin
     Result := 0;
     lsStep := '';
     if TOT_MONY = '' then
          TOT_MONY := '0';

     BUD_SEQNO := '1'; //예산구분 당해년도로 설정
     HOSPI := OneCodeResult ('CCDEPART', 'HSP_CLS', 'DEPT_CD', DEPT_CD);

     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               Close;
               lsStep := 'geb_ins_GEBRCMST01';
               with SQL do
               begin
                    Clear;
                    ADD ('     insert into GEBRCMST(           ');
                    ADD (' 			BUY_CLS,  								    ');
                    ADD (' 			DEPT_CD,       								');
                    ADD (' 			YR,           								');
                    ADD (' 			SEQ,            							');
                    ADD (' 			DTE,                          ');
                    ADD (' 			TOT_MONY,                     ');
                    ADD (' 			MTR_CNT,                      ');
                    ADD (' 			BUY_REQ_RSN,                  ');
                    ADD (' 			BUY_NO,                       ');
                    ADD (' 		  BUD_AGRE_YN,                  ');
                    ADD (' 			BUD_AGRE_NO,                  ');
                    ADD (' 			REG_CD,                       ');
                    ADD (' 			BUY_REQ_CLS,                  ');
                    ADD (' 			ID,                           ');
                    ADD (' 			USER_DATE,                    ');
                    ADD (' 			HOSPI,                        ');
                    ADD (' 			BUD_SEQNO                     ');
                    ADD (' 			)                             ');
                    ADD ('         values (                    ');
                    ADD ('     rtrim(''' + BUY_CLS + '''),         ');
                    ADD (' 		rtrim(''' + DEPT_CD + '''),         ');
                    ADD (' 		rtrim(''' + YR + '''),         			');
                    ADD (' 		convert(integer, rtrim(''' + lsNextSeq + ''')),               ');
                    ADD (' 		rtrim(''' + DTE + '''),             										');
                    ADD (' 		convert(float, rtrim(''' + TOT_MONY + ''')),						');
                    ADD (' 		convert(integer, rtrim(''' + MTR_CNT + ''')), 	        ');
                    ADD (' 		rtrim(''' + BUY_REQ_RSN + '''),     ');
                    ADD (' 		rtrim(''' + BUY_NO + '''),          ');
                    ADD (' 		rtrim(''' + BUD_AGRE_YN + '''),     ');
                    ADD (' 		rtrim(''' + BUD_AGRE_NO + '''),     ');
                    ADD (' 		''2'',                          ');
                    ADD (' 		rtrim(''' + BUY_REQ_CLS + '''),     ');
                    ADD (' 		rtrim(''' + ID + '''),              ');
                    ADD (' 		rtrim(''' + USER_DATE + '''),       ');
                    ADD (' 		rtrim(''' + HOSPI + '''),           ');
                    ADD (' 		convert(float, rtrim(''' + BUD_SEQNO + ''')))       ');
               end;
               ExecSQL;
          end;
     except
          on E: Exception do
          begin
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);
               Exit;
          end;

     end;
     Result := 1;
end;

function geb_upd_GEBRDEST01 (ASSET_CLS, MTR_CD, MTR_SUBCD, REQ_DTE, ACCT_CD,
     REQ_QTY, AUTH_QTY, MAYB_PRC, MONY, FXASSET_MGTNO,
     BUY_CLS, DEPT_CD, YR, SEQ, LINE_NO, ACPTNO: string): Integer;
var
     ADOQuery9: TADOQuery;
     lsStep: string;
     lsCNCLT_END_CLS: string;
begin
     Result := 0;
     lsStep := '';
     (*2004-07-14접수번호 존재할경우 품의완료처리(EZ전송일때만 구매요구시 접수번호,품의번호를 EZ전송시 따주므로 설정해줘야 함) *)
     if Trim (ACPTNO) = '' then
          lsCNCLT_END_CLS := 'N'
     else
          lsCNCLT_END_CLS := 'Y';

     if REQ_QTY = '' then
          REQ_QTY := '0';
     if AUTH_QTY = '' then
          AUTH_QTY := '0';
     if MAYB_PRC = '' then
          MAYB_PRC := '0';
     if MONY = '' then
          MONY := '0';
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               Close;
               lsStep := 'geb_upd_GEBRDEST01';
               with SQL do
               begin
                    Clear;
                    ADD (' update GEBRDEST                                      ');
                    ADD ('        set                                           ');
                    ADD ('	ASSET_CLS          =rtrim(''' + ASSET_CLS + '''),	      ');
                    ADD ('	MTR_CD             =rtrim(''' + MTR_CD + '''),	      ');
                    ADD ('	MTR_SUBCD          =rtrim(''' + MTR_SUBCD + '''),	      ');
                    ADD ('	REQ_DTE            =rtrim(''' + REQ_DTE + '''),	      ');
                    ADD ('	ACCT_CD	           =rtrim(''' + ACCT_CD + '''),           ');
                    ADD ('	REQ_QTY            =convert(float, rtrim(''' + REQ_QTY + ''')),  ');
                    ADD ('	AUTH_QTY           =convert(float, rtrim(''' + AUTH_QTY + ''')),  ');
                    ADD ('	MAYB_PRC           =convert(float, rtrim(''' + MAYB_PRC + ''')),  ');
                    ADD ('	MONY               =convert(float, rtrim(''' + MONY + ''')),  ');
                    ADD ('	FXASSET_MGTNO      =rtrim(''' + FXASSET_MGTNO + '''),      ');
                    ADD ('	CNSLT_END_CLS      = isnull(rtrim(''' + lsCNCLT_END_CLS + ''') , CNSLT_END_CLS      ),         ');
                    //2004-07-14
                    ADD ('	CNSLT_NO           =rtrim(''' + ACPTNO + ''')             ');
                    ADD ('  where                                               ');
                    ADD ('       (  BUY_CLS            =rtrim(''' + BUY_CLS + ''')  )       ');
                    ADD ('   and (  DEPT_CD            =rtrim(''' + DEPT_CD + ''')  )       ');
                    ADD ('   and (  YR                 =rtrim(''' + YR + ''')  )            ');
                    ADD ('   and (  SEQ                =convert(integer, rtrim(''' + SEQ + '''))   )  ');
                    ADD ('   and (  LINE_NO            =convert(integer, rtrim(''' + LINE_NO + '''))  )  ');
                    //          SQL.SaveToFile('c:\gebrdest01.sql');
               end;
               ExecSQL;
          end;
     except
          on E: Exception do
          begin
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);
               Exit;
          end;

     end;
     Result := 1;
end;

function geb_upd_GEBRCMST01 (DTE, TOT_MONY, MTR_CNT, BUY_REQ_RSN, BUY_NO, BUD_AGRE_YN,
     BUD_AGRE_NO, ID, USER_DATE, BUY_CLS, DEPT_CD, YR, SEQ,
     ACPTNO, ACPT_DTE, EZ_SEND: string): Integer;
var
     ADOQuery9: TADOQuery;
     lsStep: string;
     lsCNSLT_END_CLS: string;
begin
     Result := 0;
     lsStep := '';

     (*2004-07-14접수번호 존재할경우 품의완료처리(EZ전송일때만 구매요구시 접수번호,품의번호를 EZ전송시 따주므로 설정해줘야 함) *)
     if Trim (ACPTNO) = '' then
          lsCNSLT_END_CLS := 'N'
     else
          lsCNSLT_END_CLS := 'Y';

     if TOT_MONY = '' then
          TOT_MONY := '0';
     if MTR_CNT = '' then
          MTR_CNT := '0';
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               Close;
               lsStep := 'geb_upd_GEBRCMST01';
               with SQL do
               begin
                    Clear;
                    ADD (' update GEBRCMST                                               ');
                    ADD (' set                                                           ');
                    ADD ('	DTE		  					       =rtrim(''' + DTE + '''),	                      ');
                    ADD ('	TOT_MONY           =convert(float, rtrim(''' + TOT_MONY + ''')),		');
                    ADD ('	MTR_CNT            =convert(integer, rtrim(''' + MTR_CNT + ''')),	');
                    ADD ('	BUY_REQ_RSN        =rtrim(''' + BUY_REQ_RSN + '''),	     ');
                    ADD (' BUY_NO		           =rtrim(''' + BUY_NO + '''),           ');
                    ADD (' CNSLT_END_CLS      =isnull(rtrim(''' + lsCNSLT_END_CLS + '''), CNSLT_END_CLS      ) , '); //2004-07-14
                    ADD ('	ACPTNO             =rtrim(''' + ACPTNO + '''),	         ');
                    ADD ('	ACPT_DTE           =rtrim(''' + ACPT_DTE + '''),	       ');
                    ADD ('	BUD_AGRE_YN        =rtrim(''' + BUD_AGRE_YN + '''),	     ');
                    ADD ('	BUD_AGRE_NO        =rtrim(''' + BUD_AGRE_NO + '''),	     ');
                    ADD ('	ID                 =rtrim(''' + ID + '''),	             ');
                    ADD ('	USER_DATE          =rtrim(''' + USER_DATE + '''),        ');
                    ADD ('	EZ_SEND            =rtrim(''' + EZ_SEND + ''')           ');
                    ADD ('  where                                              ');
                    ADD ('       (  BUY_CLS            =rtrim(''' + BUY_CLS + ''')  )      ');
                    ADD ('   and (  DEPT_CD            =rtrim(''' + DEPT_CD + ''')  )      ');
                    ADD ('   and (  YR                 =rtrim(''' + YR + ''')  )           ');
                    ADD ('   and (  SEQ                =convert(integer, rtrim(''' + SEQ + '''))  )         ');
               end;
               ExecSQL;
          end;
     except
          on E: Exception do
          begin
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);
               Exit;
          end;

     end;
     Result := 1;
end;

function geb_ins_GEBRDEST01 (BUY_CLS, DEPT_CD, YR, SEQ, LINE_NO, ASSET_CLS, MTR_CD,
     MTR_SUBCD, REQ_DTE, ACCT_CD, REQ_QTY, AUTH_QTY,
     MAYB_PRC, MONY, FXASSET_MGTNO: string): Integer;
var
     ADOQuery9: TADOQuery;
     lsStep: string;
begin
     Result := 0;
     lsStep := '';
     if REQ_QTY = '' then
          REQ_QTY := '0';
     if AUTH_QTY = '' then
          AUTH_QTY := '0';
     if MAYB_PRC = '' then
          MAYB_PRC := '0';
     if MONY = '' then
          MONY := '0';
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               Close;
               lsStep := 'geb_ins_GEBRDEST01';
               with SQL do
               begin
                    Clear;
                    ADD ('   insert into GEBRDEST(            ');
                    ADD ('			BUY_CLS,                       ');
                    ADD (' 		DEPT_CD,                       ');
                    ADD ('		  YR,                            ');
                    ADD ('		  SEQ,                           ');
                    ADD ('		  LINE_NO,                       ');
                    ADD ('		  ASSET_CLS,                     ');
                    ADD ('			MTR_CD,                        ');
                    ADD ('			MTR_SUBCD,                     ');
                    ADD ('			REQ_DTE,                       ');
                    ADD ('			ACCT_CD,                       ');
                    ADD ('			REQ_QTY,                       ');
                    ADD ('     AUTH_QTY,                      ');
                    ADD ('			MAYB_PRC,                      ');
                    ADD ('			MONY,                          ');
                    ADD ('			FXASSET_MGTNO                  ');
                    ADD ('			)                              ');
                    ADD ('        values (                    ');
                    ADD ('   rtrim(''' + BUY_CLS + '''),          ');
                    ADD ('		rtrim(''' + DEPT_CD + '''),          ');
                    ADD ('		rtrim(''' + YR + '''),               ');
                    ADD ('		convert(integer, rtrim(''' + SEQ + ''')),        	      	 ');
                    ADD ('		convert(integer, rtrim(''' + LINE_NO + ''')),           	 ');
                    ADD ('		rtrim(''' + ASSET_CLS + '''), 	   												 ');
                    ADD ('		rtrim(''' + MTR_CD + '''), 	           										 ');
                    ADD ('		rtrim(''' + MTR_SUBCD + '''), 	   													');
                    ADD ('		rtrim(''' + REQ_DTE + '''),	           ');
                    ADD ('		rtrim(''' + ACCT_CD + '''),            ');
                    ADD ('		convert(float, rtrim(''' + REQ_QTY + ''')),             ');
                    ADD ('		convert(float, rtrim(''' + AUTH_QTY + ''')),             ');
                    ADD ('		convert(float, rtrim(''' + MAYB_PRC + ''')),             ');
                    ADD ('		convert(float, rtrim(''' + MONY + ''')),             ');
                    ADD ('		rtrim(''' + FXASSET_MGTNO + ''')     							  ');
                    ADD ('		)                         								 ');

                    SQLWriter (ADOQuery9);
               end;
               ExecSQL;
          end;
     except
          on E: Exception do
          begin
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);
               Exit;
          end;

     end;
     Result := 1;
end;

(*계약/납품지시공통테이블을 insert*)

function ins_GECDCMNT (CONT_SEND_CD, DEPT_CD, YR, SEQ, CONT_DTE, VENDOR_CD,
     CONT_SDTE, CONT_EDTE, CONT_MONY, MTR_CNT, OCC_CD,
     CONT_CLS, ID, USER_DATE, HOSPI, BUD_SEQ_NO, COMMENTS: string): Integer; //2004-07-22비고추가
var
     ADOQuery9: TADOQuery;
     lsStep: string;
begin
     Result := 0;
     lsStep := '';
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               Close;
               if CONT_MONY = '' then
                    CONT_MONY := '0';
               if MTR_CNT = '' then
                    MTR_CNT := '0';
               SQL.Clear;
               lsStep := '계약/납품지시공통테이블 등록 ';
               SQL.Text := ' insert into GECDCMNT(        '
                    + '             CONT_SEND_CD ,   '
                    + '             DEPT_CD      ,   '
                    + '             YR           ,   '
                    + '             SEQ          ,   '
                    + '             CONT_DTE     ,   '
                    + '             VENDOR_CD    ,   '
                    + '             CONT_SDTE    ,   '
                    + '             CONT_EDTE    ,   '
                    + '             CONT_MONY    ,   '
                    + '             MTR_CNT      ,   '
                    + '             OCC_CD       ,   '
                    + '             CONT_CLS     ,   '
                    + '             ID           ,   '
                    + '             USER_DATE    ,   '
                    + '             HOSPI        ,   '
                    + '             BUD_SEQNO    ,   '
                    + '             COMMENTS         ' //2004-07-22비고추가
               + '            )                 '
                    + '     values (                 '
                    + '           rtrim(''' + CONT_SEND_CD + ''')'
                    + '         , rtrim(''' + DEPT_CD + ''')'
                    + '         , rtrim(''' + YR + ''')'
                    + '         , ' + SEQ
                    + '         , rtrim(''' + CONT_DTE + ''')'
                    + '         , rtrim(''' + VENDOR_CD + ''')'
                    + '         , rtrim(''' + CONT_SDTE + ''')'
                    + '         , rtrim(''' + CONT_EDTE + ''')'
                    + '         , ' + CONT_MONY
                    + '         , ' + MTR_CNT
                    + '         , rtrim(''' + OCC_CD + ''')'
                    + '         , rtrim(''' + CONT_CLS + ''')'
                    + '         , rtrim(''' + ID + ''')'
                    + '         , rtrim(''' + USER_DATE + ''')'
                    + '         , rtrim(''' + HOSPI + ''')'
                    + '         , ' + BUD_SEQ_NO
                    + '         , rtrim(''' + COMMENTS + ''')' //2004-07-22비고추가
               + '         )                                 ';

               ExecSQL;
          end;
     except
          on E: Exception do
          begin
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);
               Exit;
          end;

     end;
     Result := 1;
end;

(* 구매요구공통자산 테이블을 insert *)

function ins_GEBRCMST (BUY_CLS, DEPT_CD, YR, SEQ, DTE, TOT_MONY, MTR_CNT, BUY_REQ_RSN, REG_CD, BUY_REQ_CLS,
     ID, USER_DATE, HOSPI, BUD_SEQNO, BUY_NO, BUD_AGRE_YN, BUD_AGRE_NO: string): Integer;
var
     ADOQuery9: TADOQuery;
     lsStep: string;
begin
     Result := 0;
     lsStep := '';
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               Close;
               if Trim (TOT_MONY) = '' then
                    TOT_MONY := '0';

               BUD_SEQNO := '1'; //예산구분 당해년도로 설정

               HOSPI := OneCodeResult ('CCDEPART', 'HSP_CLS', 'DEPT_CD', DEPT_CD);

               lsStep := '구매요구공통자산 테이블[GEBRCMST] 등록 ';
               SQL.Clear;
               SQL.Text := ' insert into GEBRCMST(                          '
                    + '                    BUY_CLS      ,              '
                    + '                    DEPT_CD      ,              '
                    + '                    YR           ,              '
                    + '                    SEQ          ,              '
                    + '                    DTE          ,              '
                    + '                    TOT_MONY     ,              '
                    + '                    MTR_CNT      ,              '
                    + '                    BUY_REQ_RSN  ,              '
                    + '                    REG_CD       ,              '
                    + '                    BUY_REQ_CLS  ,              '
                    + '                    ID           ,              '
                    + '                    USER_DATE    ,              '
                    + '                    HOSPI        ,              '
                    + '                    BUD_SEQNO    ,              '
                    + '                    BUY_NO       ,              '
                    + '                    BUD_AGRE_YN  ,              '
                    + '                    BUD_AGRE_NO                 '
                    + '                    )                           '
                    + '        values (                                '
                    + '                 rtrim(''' + BUY_CLS + ''') '
                    + '               , rtrim(''' + DEPT_CD + ''') '
                    + '               , rtrim(''' + YR + ''') '
                    + '               , ' + SEQ
                    + '               , rtrim(''' + DTE + ''') '
                    + '               , ' + TOT_MONY
                    + '               , ' + MTR_CNT
                    + '               , rtrim(''' + BUY_REQ_RSN + ''') '
                    + '               , rtrim(''' + REG_CD + ''') '
                    + '               , rtrim(''' + BUY_REQ_CLS + ''') '
                    + '               , rtrim(''' + ID + ''') '
                    + '               , rtrim(''' + USER_DATE + ''') '
                    + '               , rtrim(''' + HOSPI + ''') '
                    + '               , ' + BUD_SEQNO
                    + '               , rtrim(''' + BUY_NO + ''') '
                    + '               , rtrim(''' + BUD_AGRE_YN + ''') '
                    + '               , rtrim(''' + BUD_AGRE_NO + ''') '
                    + '               )                                ';
               ExecSQL;
          end;
     except
          on E: Exception do
          begin
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);
               Exit;
          end;

     end;
     Result := 1;
end;

//(*계약/납품지시공통테이블을 update*)

function upd_GEBRCMST (DTE, TOT_MONY, MTR_CNT, BUY_REQ_RSN, BUY_NO, REG_CD,
     BUY_REQ_CLS, BUD_AGRE_YN, BUD_AGRE_NO, ID, USER_DATE,
     HOSPI, BUD_SEQNO, BUY_CLS, DEPT_CD, YR, SEQ, ACPTNO, ACPT_DTE, EZ_SEND: string): Integer;
var
     ADOQuery9: TADOQuery;
     lsStep: string;
     lsCNSLT_END_CLS: string;
begin
     Result := 0;
     lsStep := '';
     lsCNSLT_END_CLS := '';
     (*2004-07-14  접수번호 존재할경우 품의완료처리(EZ전송일때만 구매요구시 접수번호,품의번호를 EZ전송시 따주므로 설정해줘야 함) *)
     if Trim (ACPTNO) = '' then
          lsCNSLT_END_CLS := 'N'
     else
          lsCNSLT_END_CLS := 'Y';
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               Close;
               if Trim (TOT_MONY) = '' then
                    TOT_MONY := '0';
               SQL.Clear;
               lsStep := '구매요구공통자산 테이블[GEBRCMST] 수정 ';
               SQL.Text := '  update GEBRCMST                                                            '
                    + '    set                                                                      '
                    + '         DTE         = ISNULL(RTRIM(''' + DTE + '''), DTE         ) '
                    + '       , TOT_MONY    = isnull(convert(float,rtrim(''' + TOT_MONY + ''')), TOT_MONY    ) '
                    + '       , MTR_CNT     = isnull(convert(int,rtrim(''' + MTR_CNT + ''')), MTR_CNT     ) '
                    + '       , BUY_REQ_RSN = ISNULL(RTRIM(''' + BUY_REQ_RSN + '''), BUY_REQ_RSN ) '
                    + '       , BUY_NO      = ISNULL(RTRIM(''' + BUY_NO + '''), BUY_NO      ) '
                    + '       , REG_CD      = ISNULL(RTRIM(''' + REG_CD + '''), REG_CD      ) '
                    + '       , BUY_REQ_CLS = ISNULL(RTRIM(''' + BUY_REQ_CLS + '''), BUY_REQ_CLS ) '
                    + '       , BUD_AGRE_YN = ISNULL(RTRIM(''' + BUD_AGRE_YN + '''), BUD_AGRE_YN ) '
                    + '       , BUD_AGRE_NO = ISNULL(RTRIM(''' + BUD_AGRE_NO + '''), BUD_AGRE_NO ) '
                    + '       , ID          = ISNULL(RTRIM(''' + ID + '''), ID          ) '
                    + '       , USER_DATE   = ISNULL(RTRIM(''' + USER_DATE + '''), USER_DATE   ) '
                    + '       , HOSPI       = ISNULL(RTRIM(''' + HOSPI + '''), HOSPI       ) '
                    + '       , CNSLT_END_CLS = ISNULL(RTRIM(''' + lsCNSLT_END_CLS + '''), CNSLT_END_CLS      ) ' //2004-07-14
                    + '       , ACPTNO      = ISNULL(RTRIM(''' + ACPTNO + '''), ACPTNO      ) '
                    + '       , ACPT_DTE    = ISNULL(RTRIM(''' + ACPT_DTE + '''), ACPT_DTE    ) '
                    + '       , BUD_SEQNO   = isnull(convert(int,rtrim(''' + BUD_SEQNO + ''')), BUD_SEQNO   ) '
                    + '       , EZ_SEND     = ISNULL(RTRIM(''' + EZ_SEND + '''), EZ_SEND     ) '
                    + '  where  BUY_CLS     = ''' + BUY_CLS + '''                                '
                    + '   and   DEPT_CD     = ''' + DEPT_CD + '''                                '
                    + '   and   YR          = ''' + YR + '''                                '
                    + '   and   SEQ         = ' + SEQ;
               ExecSQL;
          end;
     except
          on E: Exception do
          begin
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);
               Exit;
          end;

     end;
     Result := 1;
end;

(*------------------------------------------------------------------------------------------------------
  구매요구 공통테이블을 예산합의여부 update---2004-07-14
  구매예산인 계정들만으로 구성된것은 자체 관리부서에서 예산통제를 하므로 예산합의 한것으로 설정해줘야 함.
  --2005-01-05
  단가계약은 예산합의번호 없이 예산합의여부만 한걸로 수정
  일반계약은 예산합의번호를 채번해서 예산합의한걸로 수정
 ------------------------------------------------------------------------------------------------------*)

function upd_GEBRCMST_BUD (BUY_CLS, DEPT_CD, YR, SEQ: string): Integer;
var
     ADOQuery9: TADOQuery;
     lsStep, lsBUD_AGRE_NO: string;
     lbSelfBud: Boolean; //자체통제예산 여부
     lsBUY_REQ_CLS, lsBUD_DTE: string;
begin
     Result := 0;
     lsStep := '';
     lbSelfBud := False;
     lsBUD_AGRE_NO := ''; //예산합의번호
     lsBUY_REQ_CLS := '';
     lsBUD_DTE := '';

     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               Close;
               SQL.Clear;
               //구매요구부서 자체통제예산
               // - 구매요구명세 물품에 대해  계정과목 예산편성구분(BUD_CD)이 모두 "3 구매" 일경우
               lsStep := '구매요구공통자산 테이블[GEBRCMST] 자체통제예산 여부 조회 ';
               SQL.Text :=
                    ' select (case when sum(case when A.BUD_CD=''3'' then 0 else 1 end) = 0 then ''Y'' else ''N'' end) BUD_YN '
                    + '        ,max(D.BUD_AGRE_NO )   OLD_BUD_AGRE_NO                                                    '
                    + '        ,max(D.BUY_REQ_CLS )   BUY_REQ_CLS                                                        '
                    + '        ,max(D.DTE         )   BUD_DTE                                                        '
                    + '   from  GEBRDEST B,   GEBRCMST D,  GEMTCDIT C,  GCCACCTT A                                       '
                    + '  where B.BUY_CLS   = D.BUY_CLS                                                                   '
                    + '    and B.DEPT_CD   = D.DEPT_CD                                                                   '
                    + '    and B.YR        = D.YR                                                                        '
                    + '    and B.SEQ       = D.SEQ                                                                       '
                    + '    and C.ASSET_CLS = B.ASSET_CLS                                                                 '
                    + '    and C.MTR_CD    = B.MTR_CD                                                                    '
                    + '    and C.MTR_SUBCD = B.MTR_SUBCD                                                                 '
                    + '    and A.ACCT_CD   = C.ACCT_CD                                                                   '
                    + '    and D.BUY_CLS   = ''' + BUY_CLS + '''                                                      '
                    + '    and D.DEPT_CD   = ''' + DEPT_CD + '''                                                      '
                    + '    and D.YR        = ''' + YR + '''                                                      '
                    + '    and D.SEQ       = ' + SEQ;

               Open;

               if RecordCount > 0 then
               begin
                    //자체통제예산여부 설정
                    lbSelfBud := (FieldByName ('BUD_YN').AsString = 'Y');
                    lsBUD_AGRE_NO := FieldByName ('OLD_BUD_AGRE_NO').AsString;
                    lsBUY_REQ_CLS := FieldByName ('BUY_REQ_CLS').AsString;
                    lsBUD_DTE := FieldByName ('BUD_DTE').AsString;
               end;

               if lsBUY_REQ_CLS <> '1' then //계약구분이 일반계약'1'이 아닐경우는 exit
               begin
                    Result := 1;
                    Exit;
               end;

               Close;
               SQL.Clear;
               lsStep := '구매요구공통자산 테이블[GEBRCMST] 예산합의여부 수정 ';
               SQL.Text := ' update GEBRCMST                              '
                    + '    set BUD_AGRE_YN = null                    '
                    + '       ,BUD_AGRE_NO = null                    '
                    + '  where  BUY_CLS     = ''' + BUY_CLS + ''' '
                    + '   and   DEPT_CD     = ''' + DEPT_CD + ''' '
                    + '   and   YR          = ''' + YR + ''' '
                    + '   and   SEQ         = ' + SEQ;

               ExecSQL;

               if lbSelfBud = False then //자체통제예산이 아닐경우는  Exit
               begin
                    Result := 1;
                    Exit;
               end
               else
               begin
                    if lsBUD_AGRE_NO = '' then //기존에 예산합의번호가 없을경우 새로운 합의번호 채번
                    begin
                         Close;
                         Sql.Clear;
                         lsStep := '자체통제예산 집행액 반영 합의번호 채번';
                         Sql.Add ('SELECT ISNULL(MAX(AGRENO),0)+1 FROM GCBGAGRT');
                         sql.add (' WHERE BUD_DTE  = ''' + StringReplace (lsBUD_DTE, '-', '', [rfReplaceAll]) + '''');
                         Open;
                         if RecordCount > 0 then
                         begin
                              lsBUD_AGRE_NO := StringReplace (lsBUD_DTE, '-', '', [rfReplaceAll]) + Format ('%4.4d',
                                   [Fields[0].AsInteger]);
                         end;

                    end;

                    Close;
                    SQL.Clear;
                    lsStep := '구매요구공통자산 테이블[GEBRCMST] 예산합의여부(예산자체합의) 수정 ';
                    SQL.Text := ' update GEBRCMST                             '
                         + '    set BUD_AGRE_YN = ''Y''                  '
                         + '       ,BUD_AGRE_NO = ''' + lsBUD_AGRE_NO + ''''
                         + '  where BUY_CLS     = ''' + BUY_CLS + ''' '
                         + '    and DEPT_CD     = ''' + DEPT_CD + ''' '
                         + '    and YR          = ''' + YR + ''' '
                         + '    and SEQ         = ' + SEQ;

                    ExecSQL;
               end;
          end;
     except
          on E: Exception do
          begin
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);
               Exit;
          end;
     end;
     Result := 1;
end;

function CheckingBudRange (asCONT_SEND_CD, asDEPT_CD, asYR, asSEQ, asCONT_DTE: string): Boolean;
var
  iQuery: TADOQuery;
  i: integer;
  ldMoney: double;
  lsDEPT_CD, lsACCT_CD: string;
begin
  iQuery := TADOQuery.Create (nil);
  try
    with IQuery do begin

               Close;
               Connection := DM0.ADOConnection1;
               LockType := ltReadOnly;
               CursorType := ctOpenForwardOnly;

               SQL.Clear;

               // 해당납품지시 건에 대한 원가부서별, 계정별 금액을 집계낸다.
               // 계정별, 부서별, 분기배정액과 비교하기위해서...
               SQL.Add ('  SELECT A.DEPT_CD AS COST_UNT, ');
               SQL.Add ('         C.ACCT_CD AS ACCT_CD, ');
               SQL.Add ('         C.BUD_CD AS BUD_CD, ');
               SQL.Add ('         SUM(A.MONY)  AS GE_MONEY ');
               SQL.Add ('    FROM GECDDETT A, GEMTCDIT B, GCCACCTT C   ');
               SQL.Add ('   WHERE A.CONT_SEND_CD  = ''' + asCONT_SEND_CD + '''   ');
               SQL.Add ('     AND A.DEPT_CD       = ''' + asDEPT_CD + '''   ');
               SQL.Add ('     AND A.YR            = ''' + asYR + '''    ');
               SQL.Add ('     AND A.SEQ           = ' + asSEQ);
               SQL.Add ('     AND B.ASSET_CLS     = A.ASSET_CLS     ');
               SQL.Add ('     AND B.MTR_CD        = A.MTR_CD  ');
               SQL.Add ('     AND B.MTR_SUBCD     = A.MTR_SUBCD ');
               SQL.Add ('     AND C.ACCT_CD       = B.ACCT_CD  ');
               SQL.Add ('     AND C.BUD_CD = ''3''      ');
               SQL.Add ('     GROUP BY A.DEPT_CD, C.ACCT_CD, C.BUD_CD     ');

               Open;

               // 구매예산 계정이면...
               if SameText (FieldByName ('BUD_CD').AsString, '3') then
               begin

                    ldMoney := FieldByName ('GE_MONEY').AsFloat;
                    lsDEPT_CD := FieldByName ('COST_UNT').AsString;
                    lsACCT_CD := FieldByName ('ACCT_CD').AsString;

                    Result := CheckingBudRange2 (lsDEPT_CD, lsACCT_CD, asCONT_DTE, ldMoney);

               end
               else begin
                Result := True;
               end;
          end;
     finally
          iQuery.Close;
          iQuery.Free;
     end;
end;

function CheckingBudRange2 (asCOSTUNT, asACCTCD, asCONT_DTE: string; adMoney: double): Boolean;
var
  i: integer;
  ldMoney: double;
begin
     try

          ldMoney := getBudReminiderMoney (asCOSTUNT, asACCTCD, asCONT_DTE);
          Result := (adMoney <= ldMoney);

          if not Result then
          begin
               MessageDlg ('해당부서의 분기 배정액을 초과하므로 작업을 계속할 수 없습니다.' + #13 + #10 + '' + #13#10 +
                    '예산관리시스템 예산관리 > 분기예산 배정조회 화면에서 분기 배정액을 확인후 작업하십시오.' + #13#10 +
                    '계정과목 ' + asACCTCD + '의 분기배정 잔액은 ' + FormatFloat ('#,##0', ldMoney) + '원 입니다.' + #13#10#13#10
                    +
                    '기타 자세한 사항은 기획경영팀(내선 2097, 0274 번)으로 문의 바랍니다.' + #13#10#13#10
                    , mtInformation, [mbOK], 0);
          end;
     finally

     end;
end;

function getBudReminiderMoney (asCOSTUNT, asACCTCD, asCONT_DTE: string): Double;
var
  iQuery: TADOQuery;
  i: integer;
  ldtContDate: TDateTime;
begin
  iQuery := TADOQuery.Create (nil);
  try
    with IQuery do begin
      Close;
      Connection  := DM0.ADOConnection1;
      LockType    := ltReadOnly;
      CursorType  := ctOpenForwardOnly;

      if not TryStrToDate (asCONT_DTE, ldtContDate) then
        asCONT_DTE := FormatDateTime ('yyyyMMdd', Date);

               SQL.Clear;
               SQL.Add (' SELECT SUM(ISNULL(A.BASE_BUD,0)+ISNULL(A.ADD_BUD,0)+ISNULL(A.TRANS_BUD,0)-ISNULL(A.ESTI_MONY,0)) BUD_Money ');
               SQL.Add ('   FROM GCBGEXTT A '                                                                                         );
               SQL.Add ('  WHERE A.FIS_YR = CONVERT(VARCHAR(4),GETDATE(),112) '                                                       );
               SQL.Add ('    AND A.BUD_SEQNO = 1 '                                                                                    );
               SQL.Add ('    AND A.BUD_CD = ''3'' '                                                                                   );
               SQL.Add ('    AND A.FIS_MONTH BETWEEN ''01'' AND ''12'' '                                                              );
               SQL.Add ('    AND DATEPART(QUARTER,A.FIS_YR+A.FIS_MONTH+''01'') = DATEPART(QUARTER,' + QuotedStr (asCONT_DTE) + ') '   );
               SQL.Add ('    AND	A.COST_UNT  = ' + QuotedStr (asCOSTUNT)                                                             );
               SQL.Add ('    AND A.ACCT_CD    = ' + QuotedStr (asACCTCD)                                                              );
               SQL.Add ('    GROUP BY A.ACCT_CD, A.COST_UNT   '                                                                       );

               Open;

               Result := FieldByName ('BUD_Money').AsFloat;
          end;
     finally
          iQuery.Close;
          iQuery.Free;
     end;
end;

(*------------------------------------------------------------------------------------------------------
  재고자산 납품지시처리시 예산 추산액 반영
  구매예산인 계정들만으로 구성된것은 자체 관리부서에서 예산통제를 하므로 예산추산 한것으로 설정해줘야 함.
 ------------------------------------------------------------------------------------------------------*)
function save_GCBGAGRT (CONT_SEND_CD, DEPT_CD, YR, SEQ, CONT_DTE, ID, JOBTYPE: string): Integer;
var
  ADOQuery9: TADOQuery;
  lsStep: string;
  lsBUY_REQ_NO, lsBUD_AGRE_NO: string; //예산합의번호 -형식ex) 200501050001
  lbSelfBud: Boolean;
begin
     Result := 0;

     if (JOBTYPE <> 'D') then
          if not CheckingBudRange (CONT_SEND_CD, DEPT_CD, YR, SEQ, CONT_DTE) then
               EXIT;

     lsStep := '';
     lbSelfBud := False;
     lsBUD_AGRE_NO := ''; //예산합의번호 초기화
     lsBUY_REQ_NO := CONT_SEND_CD + Format ('%-5s', [DEPT_CD]) + YR + Format ('%5.5d', [StrToInt (SEQ)]);
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               Close;
               SQL.Clear;
               lsStep := '자체통제예산 집행액 반영여부 조회';
               SQL.Text :=
                    ' select BUD_DTE ||replicate(''0'', 4-len(convert(varchar, AGRENO))) || convert(varchar, AGRENO)  BUD_AGRE_NO '
                    + '   from GCBGAGRT          '
                    + '  where BUY_CLS    = ''2'''
                    + '    and BUY_REQ_NO = ''' + lsBUY_REQ_NO + ''''
                    + '    and BUD_SEQ    = 3    '; (*자체통제예산 Interface자료*)
               Open;
               if RecordCount > 0 then
               begin
                    (*기 집행액 반영내역이 있을경우 예산합의번호 조회한후에 재작업전 DELETE한다 *)
                    lsBUD_AGRE_NO := FieldByName ('BUD_AGRE_NO').AsString;
                    Close;
                    SQL.Clear;

                    lsStep := '자체통제예산 집행액 반영내역 삭제';
                    SQL.Text := '  delete                  '
                         + '   from GCBGAGRT          '
                         + '  where BUY_CLS    = ''2'''
                         + '    and BUY_REQ_NO = ''' + CONT_SEND_CD + Format ('%-5s', [DEPT_CD]) + YR + Format ('%5.5d',
                         [StrToInt (SEQ)]) + ''''
                    + '    and BUD_SEQ    = 3    '; (*자체통제예산 Interface자료*)
                    ExecSQL;

                    lsStep := '계약/납품지시공통[GECDCMNT] 테이블 수정 ';
                    SQL.Clear;
                    SQL.Text := ' update GECDCMNT                                     '
                         + '    set  BUD_AGRE_NO  = null                         '
                         + '       , BUD_AGRE_YN  = null                         '
                         + '  where CONT_SEND_CD  = ''' + CONT_SEND_CD + ''' '
                         + '    and DEPT_CD       = ''' + DEPT_CD + ''' '
                         + '    and YR            = ''' + YR + ''' '
                         + '    and SEQ           = ' + SEQ;

                    ExecSQL;

               end;

               if JOBTYPE <> 'D' then //납품지시내역 삭제가 아닐경우 예산에 집행액 반영
               begin

                    Close;
                    SQL.Clear;
                    //구매요구부서 자체통제예산
                    // - 납품지시명세 물품에 대해  계정과목 예산편성구분(BUD_CD)이 모두 "3 구매" 일경우
                    lsStep := '자체통제예산 여부 조회 ';
                    SQL.Text :=
                         ' select (case when sum(case when A.BUD_CD=''3'' then 0 else 1 end) = 0 then ''Y'' else ''N'' end) BUD_YN '
                         + '   from  GECDDETT B,   GECDCMNT D,  GEMTCDIT C,  GCCACCTT A                                              '
                         + '  where B.CONT_SEND_CD = D.CONT_SEND_CD                                                                  '
                         + '    and B.DEPT_CD      = D.DEPT_CD                                                                       '
                         + '    and B.YR           = D.YR                                                                            '
                         + '    and B.SEQ          = D.SEQ                                                                           '
                         + '    and C.ASSET_CLS    = B.ASSET_CLS                                                                     '
                         + '    and C.MTR_CD       = B.MTR_CD                                                                        '
                         + '    and C.MTR_SUBCD    = B.MTR_SUBCD                                                                     '
                         + '    and A.ACCT_CD      = C.ACCT_CD                                                                       '
                         + '    and D.CONT_SEND_CD = ''' + CONT_SEND_CD +
                         '''                                                       '
                         + '    and D.DEPT_CD      = ''' + DEPT_CD +
                         '''                                                          '
                         + '    and D.YR           = ''' + YR + '''                                                          '
                         + '    and D.SEQ          = ' + SEQ;

                    Open;
                    //자체통제예산여부 설정
                    lbSelfBud := (FieldByName ('BUD_YN').AsString = 'Y');

                    if lbSelfBud then //자체통제예산일경우 예산에 집행액 설정
                    begin
                         if lsBUD_AGRE_NO = '' then //기존에 예산합의번호가 없을경우 새로운 합의번호 채번
                         begin
                              Close;
                              Sql.Clear;
                              lsStep := '자체통제예산 집행액 반영 합의번호 채번';
                              Sql.Add ('SELECT ISNULL(MAX(AGRENO),0)+1 FROM GCBGAGRT');
                              sql.add (' WHERE BUD_DTE  = ''' + StringReplace (CONT_DTE, '-', '', [rfReplaceAll]) + '''');
                              Open;
                              if RecordCount > 0 then
                              begin
                                   lsBUD_AGRE_NO := StringReplace (CONT_DTE, '-', '', [rfReplaceAll]) + Format ('%4.4d', [Fields[0].AsInteger]);
                              end;
                         end;

                         Close;
                         SQL.Clear;
                         lsStep := '자체통제예산 집행액 반영내역 등록';
                         SQL.Text := ' INSERT INTO GCBGAGRT ( BUD_DTE ,                                                     '
                              + '                        BUD_SEQ ,                                                     ' + CRLF
                              + '                        FIS_YR,                                                       ' + CRLF
                              + '                        HOSPI ,                                                       ' + CRLF
                              + '                        COST_UNT ,                                                    ' + CRLF
                              + '                        BUD_CD,                                                       ' + CRLF
                              + '                        ACCT_CD ,                                                     ' + CRLF
                              + '                        BUD_SEQNO ,                                                   ' + CRLF
                              + '                        FIS_MONTH,                                                    ' + CRLF
                              + '                        BUY_REQ_NO ,                                                  ' + CRLF
                              + '                        LINE_NO ,                                                     ' + CRLF
                              + '                        REGDTE ,                                                      ' + CRLF
                              + '                        REG_USR,                                                      ' + CRLF
                              + '                        BUD_REQ_NO ,                                                  ' + CRLF
                              + '                        ROWNO ,                                                       ' + CRLF
                              + '                        ESTI_MONY,                                                    ' + CRLF
                              + '                        USED_MONY,                                                    ' + CRLF
                              + '                        AGRENO ,                                                      ' + CRLF
                              + '                        TITLE ,                                                       ' + CRLF
                              + '                        VENDOR,                                                       ' + CRLF
                              + '                        AGRE_STEP,                                                    ' + CRLF
                              + '                        BUY_CLS )                                                     ' + CRLF
                              + '                                                                                      ' + CRLF
                              + '                SELECT  substring(''' + lsBUD_AGRE_NO + ''', 1,8)                     ' + CRLF
                              + '                      , 3                                                             ' + CRLF
                              + '                      , substring(''' + lsBUD_AGRE_NO + ''',1,4)                      ' + CRLF
                              + '                      , D.HSP_CLS                                                     ' + CRLF
                              + '                      , A.DEPT_CD                                                     ' + CRLF
                              + '                      , C.BUD_CD                                                      ' + CRLF
                              + '                      , C.ACCT_CD                                                     ' + CRLF
                              + '                      , 1                                                             ' + CRLF
                              + '                      , substring(''' + lsBUD_AGRE_NO + ''', 5, 2)                    ' + CRLF
                              + '                      , ''' + lsBUY_REQ_NO + '''                                      ' + CRLF
                              + '                      , A.LINE_NO                                                     ' + CRLF
                              + '                      , convert(varchar,getDate(),112)                                ' + CRLF
                              + '                      , ''' + ID + '''                                      '           + CRLF
                              + '                      , ''' + lsBUY_REQ_NO + '''                                      ' + CRLF
                              + '                      , A.LINE_NO                                                     ' + CRLF
                              + '                      , A.MONY                                                        ' + CRLF
                              + '                      , 0                                                             ' + CRLF
                              + '                      , convert(int,substring(''' + lsBUD_AGRE_NO + ''', 9,4))        ' + CRLF
                              + '                      , substring(B.MTR_NM_KOR, 1, 50)                                ' + CRLF
                              + '                      , NULL                                                          ' + CRLF
                              + '                      , ''3''                                                         ' + CRLF
                              + '                      , ''2''                                                         ' + CRLF
                              + '                  FROM GECDDETT A, GEMTCDIT B, (SELECT ACCT_CD , BUD_CD, BUD_ACCT_CD  ' + CRLF
                              + '                                                  FROM GCCACCTT                       ' + CRLF
                              + '                                                 WHERE BUD_AGRE_YN = ''Y''            ' + CRLF
                              + '                                                    or BUD_CD = ''3'' ) C ,           ' + CRLF
                              + '                       CCDEPART D                                                     ' + CRLF
                              + '                 WHERE A.CONT_SEND_CD  = ''' + CONT_SEND_CD + '''                     ' + CRLF
                              + '                   AND A.DEPT_CD       = ''' + DEPT_CD + '''                        '   + CRLF
                              + '                   AND A.YR            = ''' + YR + '''                        '        + CRLF
                              + '                   AND A.SEQ           = ' + SEQ                                        + CRLF
                              + '                   AND B.ASSET_CLS     = A.ASSET_CLS                                  ' + CRLF
                              + '                   AND B.MTR_CD        = A.MTR_CD                                     ' + CRLF
                              + '                   AND B.MTR_SUBCD     = A.MTR_SUBCD                                  ' + CRLF
                              + '                   AND C.ACCT_CD       = B.ACCT_CD                                    ' + CRLF
                              + '                   AND D.DEPT_CD       = A.DEPT_CD                                    ';
                         LogWrite(TraceValue, 'TGE2201S0', 'save_GCBGAGRT' + CRLF + SQLDebug(ADOQuery9));
                         ExecSQL;


                         lsStep := '계약/납품지시공통[GECDCMNT] 테이블 수정 ';
                         SQL.Clear;
                         SQL.Text := ' update GECDCMNT                                     '
                              + '    set  BUD_AGRE_NO  = ''' + lsBUD_AGRE_NO + ''' '
                              + '       , BUD_AGRE_YN  = ''Y''                        '
                              + '  where CONT_SEND_CD  = ''' + CONT_SEND_CD + ''' '
                              + '    and DEPT_CD       = ''' + DEPT_CD + ''' '
                              + '    and YR            = ''' + YR + ''' '
                              + '    and SEQ           = ' + SEQ;

                         ExecSQL;

                    end;
               end;
          end;

          Result := 1;

     except
          on E: Exception do
          begin
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);
               Exit;
          end;

     end;
end;

//구매요구명세자산테이블을 insert

function ins_GEBRDEST (BUY_CLS, DEPT_CD, YR, SEQ, LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD,
     CASE_UNT, CONV_QTY, REQ_DTE, ACCT_CD, CURR_STCK_QTY, AUTH_QTY, MAYB_PRC,
     MONY, MGT_CLS, REQ_QTY, FXASSET_MGTNO, IVPJ_CD, BUD_ACCT_CD, BUD_ACCT_MP, ACOUITEM: string): Integer;
var
     ADOQuery9: TADOQuery;
     lsStep: string;
begin
     Result := 0;
     lsStep := '';
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               Close;
               if (CONV_QTY = '0') or (CONV_QTY = '') then
                    CONV_QTY := '1';
               if (CURR_STCK_QTY = '') then
                    CURR_STCK_QTY := '0';
               if (AUTH_QTY = '') then
                    AUTH_QTY := '0';
               if (MAYB_PRC = '') then
                    MAYB_PRC := '0';
               if (MONY = '') then
                    MONY := '0';
               if (REQ_QTY = '') then
                    REQ_QTY := '0';

               SQL.Clear;
               lsStep := '구매요구명세자산테이블[GEBRDEST] 등록 ';
               SQL.Text := ' insert into GEBRDEST( BUY_CLS,                     '
                    + '                       DEPT_CD,                     '
                    + '                       YR,                          '
                    + '                       SEQ,                         '
                    + '                       LINE_NO,                     '
                    + '                       ASSET_CLS,                   '
                    + '                       MTR_CD,                      '
                    + '                       MTR_SUBCD,                   '
                    + '                       CASE_UNT,                    '
                    + '                       CONV_QTY,                    '
                    + '                       REQ_DTE,                     '
                    + '                       ACCT_CD,                     '
                    + '                       CURR_STCK_QTY,               '
                    + '                       AUTH_QTY,                    '
                    + '                       MAYB_PRC,                    '
                    + '                       MONY,                        '
                    + '                       MGT_CLS,                     '
                    + '                       REQ_QTY,                     '
                    + '                       FXASSET_MGTNO,               '
                    + '                       IVPJ_CD,                     '
                    + '                       BUD_ACCT_CD,                 '
                    + '                       BUD_ACCT_MP,                 '
                    + '                       ACOUITEM                     '
                    + '                  )                                 '
                    + '           values (                                 '
                    + '                   rtrim(''' + BUY_CLS + ''') '
                    + '                 , rtrim(''' + DEPT_CD + ''') '
                    + '                 , rtrim(''' + YR + ''') '
                    + '                 , ' + SEQ
                    + '                 , ' + LINE_NO
                    + '                 , rtrim(''' + ASSET_CLS + ''') '
                    + '                 , rtrim(''' + MTR_CD + ''') '
                    + '                 , rtrim(''' + MTR_SUBCD + ''') '
                    + '                 , rtrim(''' + CASE_UNT + ''') '
                    + '                 , ' + CONV_QTY
                    + '                 , rtrim(''' + REQ_DTE + ''') '
                    + '                 , rtrim(''' + ACCT_CD + ''') '
                    + '                 , ' + CURR_STCK_QTY
                    + '                 , ' + AUTH_QTY
                    + '                 , ' + MAYB_PRC
                    + '                 , ' + MONY
                    + '                 , rtrim(''' + MGT_CLS + ''') '
                    + '                 , ' + REQ_QTY
                    + '                 , rtrim(''' + FXASSET_MGTNO + ''') '
                    + '                 , rtrim(''' + IVPJ_CD + ''') '
                    + '                 , rtrim(''' + BUD_ACCT_CD + ''') '
                    + '                 , rtrim(''' + BUD_ACCT_MP + ''') '
                    + '                 , rtrim(''' + ACOUITEM + ''') '
                    + '                 )                                  ';
               ExecSQL;
          end;
     except
          on E: Exception do
          begin
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);
               Exit;
          end;

     end;
     Result := 1;
end;

function upd_GEBRDEST (ASSET_CLS, MTR_CD, MTR_SUBCD, CASE_UNT, CONV_QTY, REQ_DTE, ACCT_CD, CURR_STCK_QTY,
     AUTH_QTY, MAYB_PRC, MONY, MGT_CLS, REQ_QTY, FXASSET_MGTNO, IVPJ_CD, BUD_ACCT_CD,
     BUD_ACCT_MP, ACOUITEM, BUY_CLS, DEPT_CD, YR, SEQ, LINE_NO, ACPTNO: string): Integer;
var
     ADOQuery9: TADOQuery;
     lsStep: string;
     lsCNSLT_END_CLS: string;
begin
     Result := 0;
     lsStep := '';
     lsCNSLT_END_CLS := '';
     (*2004-07-14 접수번호 존재할경우 품의완료처리(EZ전송일때만 구매요구시 접수번호,품의번호를 EZ전송시 따주므로 설정해줘야 함) *)
     if Trim (ACPTNO) = '' then
          lsCNSLT_END_CLS := 'N'
     else
          lsCNSLT_END_CLS := 'Y';
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               Close;
               SQL.Clear;
               lsStep := '구매요구명세자산 테이블[GEBRDEST] 수정';
               SQL.Text :=
                    ' update GEBRDEST                                                                                     '
                    + '    set                                                                                              '
                    + '        CONV_QTY           = CONVERT(int,rtrim(''' + CONV_QTY + '''))            '
                    + '      , CURR_STCK_QTY      = CONVERT(float,rtrim(''' + CURR_STCK_QTY + ''')) '
                    + '      , AUTH_QTY           = CONVERT(float,rtrim(''' + AUTH_QTY + '''))'
                    + '      , MAYB_PRC           = CONVERT(float,rtrim(''' + MAYB_PRC + '''))'
                    + '      , MONY               = CONVERT(float,rtrim(''' + MONY + '''))'
                    + '      , CNSLT_END_CLS      = ISNULL(RTRIM(''' + lsCNSLT_END_CLS + ''') , CNSLT_END_CLS      )         '
                    + '      , CNSLT_NO           = ISNULL(RTRIM(''' + ACPTNO + ''') , CNSLT_NO      )              '
                    + '      , MGT_CLS            = ISNULL(RTRIM(''' + MGT_CLS + ''') , MGT_CLS       )              '
                    + '      , REQ_QTY            = CONVERT(int,rtrim(''' + REQ_QTY + '''))'
                    + '      , FXASSET_MGTNO      = ISNULL(RTRIM(''' + FXASSET_MGTNO + ''') , FXASSET_MGTNO )              '
                    + '      , IVPJ_CD            = ISNULL(RTRIM(''' + IVPJ_CD + ''') , IVPJ_CD       )              '
                    + '      , BUD_ACCT_CD        = ISNULL(RTRIM(''' + BUD_ACCT_CD + ''') , BUD_ACCT_CD   )              '
                    + '      , BUD_ACCT_MP        = ISNULL(RTRIM(''' + BUD_ACCT_MP + ''') , BUD_ACCT_MP   )              '
                    + '      , ACOUITEM           = ISNULL(RTRIM(''' + ACOUITEM + ''') , ACOUITEM      )              '
                    + '  where BUY_CLS            = ''' + BUY_CLS + '''                                                    '
                    + '   and  DEPT_CD            = ''' + DEPT_CD + '''                                                    '
                    + '   and  YR                 = ''' + YR + '''                                                    '
                    + '   and  SEQ                = ' + SEQ
                    + '   AND  ASSET_CLS          = ' + Quotedstr (Trim (ASSET_CLS)) + ' '
                    + '   AND  MTR_CD             = ' + Quotedstr (Trim (MTR_CD)) + ''
                    + '   AND  MTR_SUBCD          = ' + Quotedstr (Trim (MTR_SUBCD)) + ' '
                    + '   and  LINE_NO            = ' + LINE_NO;

               ExecSQL;
          end;
     except
          on E: Exception do
          begin
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);
               Exit;
          end;

     end;
     Result := 1;
end;

(*구매요구명세자산 테이블 삭제*)

function del_GEBRDEST (BUY_CLS, DEPT_CD, YR, SEQ, LINE_NO: string): Integer;
var
     ADOQuery9: TADOQuery;
     lsStep: string;
begin
     Result := 0;
     lsStep := '';
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               Close;
               SQL.Clear;
               lsStep := '구매요구명세자산 테이블[GEBRDEST] 삭제';
               SQL.Add (' delete from GEBRDEST                         ');
               SQL.Add ('  where BUY_CLS       = ''' + BUY_CLS + '''  ');
               SQL.Add ('   and  DEPT_CD       = ''' + DEPT_CD + '''  ');
               SQL.Add ('   and  YR            = ''' + YR + '''  ');
               SQL.Add ('   and  SEQ           = ' + SEQ);

               if Trim (LINE_NO) <> '' then
                    SQL.Add (' and  LINE_NO =' + LINE_NO);
               ExecSQL;
          end;
     except
          on E: Exception do
          begin
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);
               Exit;
          end;

     end;
     Result := 1;
end;

(*계약/납품지시명세 테이블을 insert*)

function ins_GECDDETT (CONT_SEND_CD, DEPT_CD, YR, SEQ, ASSET_CLS, MTR_CD, MTR_SUBCD,
     CASE_UNT, CONV_QTY, ACCT_CD, CONT_POINT_QTY, PRC,
     MONY, MAKER_CD: string): Integer;
var
     ADOQuery9: TADOQuery;
     lsStep: string;
begin
     Result := 0;
     lsStep := '';
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               Close;
               if StrToIntDef (CONV_QTY, 0) = 0 then
                    CONV_QTY := '1';
               if CONT_POINT_QTY = '' then
                    CONT_POINT_QTY := '0';
               if PRC = '' then
                    PRC := '0';
               if MONY = '' then
                    MONY := '0';

               SQL.Clear;
               lsStep := '계약납품지시 명세 테이블 등록';
               SQL.Text := ' insert into GECDDETT(CONT_SEND_CD   ,  '
                    + '                      DEPT_CD        ,  '
                    + '                      YR             ,  '
                    + '                      SEQ            ,  '
                    + '                      LINE_NO        ,  '
                    + '                      ASSET_CLS      ,  '
                    + '                      MTR_CD         ,  '
                    + '                      MTR_SUBCD      ,  '
                    + '                      CASE_UNT       ,  '
                    + '                      CONV_QTY       ,  '
                    + '                      ACCT_CD        ,  '
                    + '                      CONT_POINT_QTY ,  '
                    + '                      PRC            ,  '
                    + '                      MONY           ,  '
                    + '                      MAKER_CD       )  '
                    + '               select  rtrim(''' + CONT_SEND_CD + ''')'
                    + '                     , rtrim(''' + DEPT_CD + ''')'
                    + '                     , rtrim(''' + YR + ''')'
                    + '                     , ' + SEQ
                    + '                     , isnull(max(LINE_NO),0) +1       '
                    + '                     , rtrim(''' + ASSET_CLS + ''')'
                    + '                     , rtrim(''' + MTR_CD + ''')'
                    + '                     , rtrim(''' + MTR_SUBCD + ''')'
                    + '                     , rtrim(''' + CASE_UNT + ''')'
                    + '                     , ' + CONV_QTY
                    + '                     , rtrim(''' + ACCT_CD + ''')'
                    + '                     , ' + CONT_POINT_QTY
                    + '                     , ' + PRC
                    + '                     , ' + MONY
                    + '                     , rtrim(''' + MAKER_CD + ''')'
                    + '           from  GECDDETT                       '
                    + '          where  CONT_SEND_CD = ''' + CONT_SEND_CD + ''''
                    + '            and  DEPT_CD      = ''' + DEPT_CD + ''''
                    + '            and  YR           = ''' + YR + ''''
                    + '            and  SEQ          = ' + SEQ;

               ExecSQL;
          end;
     except
          on E: Exception do
          begin
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);
               Exit;
          end;

     end;
     Result := 1;
end;

(*계약/납품지시 공통테이블 삭제*)

function del_GECDCMNT (CONT_SEND_CD, DEPT_CD, YR, SEQ: string): Integer;
var
     ADOQuery9: TADOQuery;
     lsStep: string;
begin
     Result := 0;
     lsStep := '';
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               SQL.Clear;
               lsStep := '납품지시 공통 테이블 삭제 ';
               SQL.Text := ' delete                                          '
                    + '   from GECDCMNT                                '
                    + '  where CONT_SEND_CD  = ''' + CONT_SEND_CD + ''''
                    + '    and DEPT_CD       = ''' + DEPT_CD + ''''
                    + '    and YR            = ''' + YR + ''''
                    + '    and SEQ           = ' + SEQ;

               ExecSQL;
          end;
     except
          on E: Exception do
          begin
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);
               Exit;
          end;

     end;
     Result := 1;
end;

(*계약/납품지시 명세테이블 삭제*)

function del_GECDDETT (CONT_SEND_CD, DEPT_CD, YR, SEQ, LINE_NO: string): Integer;
var
     ADOQuery9: TADOQuery;
     lsStep: string;
begin
     Result := 0;
     lsStep := '';
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               Close;
               SQL.Clear;
               lsStep := '납품지시 공통 테이블 삭제';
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
               Showmessage (lsStep + E.Message);
               Exit;
          end;

     end;
     Result := 1;
end;

(* 계약/납품지시서 항목의 입고처리 여부 체크
   리턴값 : 1:입고처리없음, 0:입고수량 존재, -1:오류*)

function putin_check (CONT_SEND_CD, DEPT_CD, YR, SEQ, LINE_NO: string): Integer;
var
     ADOQuery9: TADOQuery;
     lsStep: string;
begin
     Result := 0;
     lsStep := '';
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               Close;
               //2005-01-06 명세 삭제전 기입고수량 존재체크
               SQL.Clear;
               lsStep := '기입고수량 존재여부 체크';
               SQL.Text := ' select 1                                        '
                    + '   from GECDDETT                                 '
                    + '  where CONT_SEND_CD  = ''' + CONT_SEND_CD + ''''
                    + '    and DEPT_CD       = ''' + DEPT_CD + ''''
                    + '    and YR            = ''' + YR + ''''
                    + '    and SEQ           = ' + SEQ
                    + '    and (PUTIN_END_YN = ''Y'' or PUTIN_SUM_QTY > 0) ';

               if LINE_NO <> '' then
               begin
                    SQL.Text := SQL.Text + '    and LINE_NO = ' + LINE_NO;
               end;
               Open;
               if RecordCount > 0 then
               begin
                    Result := 0;
                    Exit;
               end;
          end;
     except
          on E: Exception do
          begin
               Result := -1;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);
               Exit;
          end;

     end;
     Result := 1;
end;



function ge1_t_01_001 (ROW_CNT: string;
     BUY_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     REQ_DTE: Variant;
     CURR_STCK_QTY: Variant;
     REQ_QTY: Variant;
     MAYB_PRC: Variant;
     MONY: Variant;
     DTE: string;
     TOT_MONY: string;
     MTR_CNT: string;
     BUY_REQ_RSN: string;
     REG_CD: string;
     BUY_REQ_CLS: string;
     ID: string;
     USER_DATE: string;
     StateFlag: Variant;
     FIS_YR: string;
     ACCT_CD: Variant;
     MGT_CLS: Variant;
     CASE_UNT: Variant;
     CONV_QTY: Variant;
     FIS_MONTH: string;
     AGRE_STEP: string;
     COST_UNT: string;
     BUD_SEQ_NO: string;
     BUD_DTE: string;
     REGDTE: string;
     HOSPI: string;
     BUD_SEQNO: string;
     ACPTNO: string;
     ACPT_DTE: string;
     EZ_SEND: string): LongInt;
var
     ADOQuery9: TADOQuery;
     liInx: Integer;
     lsStep: string;
begin
     Result := 0;
     lsStep := '';

     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          Result := begin_work (ADOQuery9);
          with ADOQuery9 do
          begin
               for liInx := 0 to StrToIntDef (ROW_CNT, 0) - 1 do
               begin
                    if StateFlag[liInx] = 'I' then
                    begin
                         Result := ins_GEBRDEST (BUY_CLS, DEPT_CD, YR, SEQ, LINE_NO[liInx], ASSET_CLS[liInx], MTR_CD[liInx],
                              MTR_SUBCD[liInx],
                              CASE_UNT[liInx], CONV_QTY[liInx], REQ_DTE[liInx], ACCT_CD[liInx], CURR_STCK_QTY[liInx],
                              REQ_QTY[liInx],
                              MAYB_PRC[liInx], MONY[liInx], MGT_CLS[liInx], '', '', '', '', '', '');
                    end
                    else
                    begin
                         Result := upd_GEBRDEST (ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx], CASE_UNT[liInx],
                              CONV_QTY[liInx],
                              REQ_DTE[liInx], ACCT_CD[liInx], CURR_STCK_QTY[liInx], REQ_QTY[liInx],
                              MAYB_PRC[liInx], MONY[liInx], MGT_CLS[liInx], '', '', '', '', '', '',
                              BUY_CLS, DEPT_CD, YR, SEQ, LINE_NO[liInx], ACPTNO);

                    end;
                    if Result < 1 then
                    begin
                         Result := rollback_work (ADOQuery9);
                         Result := 0;

                         Exit;
                    end;
               end;
               Result := upd_GEBRCMST (DTE, TOT_MONY, MTR_CNT, BUY_REQ_RSN, '', REG_CD, BUY_REQ_CLS, '', '',
                    ID, USER_DATE, HOSPI, BUD_SEQNO, BUY_CLS, DEPT_CD, YR, SEQ,
                    ACPTNO, ACPT_DTE, EZ_SEND);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;

                    Exit;
               end;

               (*------------------------------------------------------------------------------------------------------
                 계약/납품지시공통테이블을 예산합의여부 update---2004-07-14
                구매예산인 계정들만으로 구성된것은 자체 관리부서에서 예산통제를 하므로 예산합의 한것으로 설정해줘야 함.
                ------------------------------------------------------------------------------------------------------*)
               Result := upd_GEBRCMST_BUD (BUY_CLS, DEPT_CD, YR, SEQ);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;

                    Exit;
               end;

          end;
     except
          on E: Exception do
          begin
               Result := rollback_work (ADOQuery9);
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);

               Exit;
          end;
     end;
     Result := commit_work (ADOQuery9);
     Result := 1;

end;

function ge1_t_01_002 (BUY_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     LINE_NO: string;
     BUD_DTE: string;
     BUY_REQ_NO: string;
     MONY: string): LongInt;
var
     ADOQuery9: TADOQuery;
     liInx: Integer;
     lsStep: string;
begin
     Result := 0;
     lsStep := '';

     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          Result := begin_work (ADOQuery9);
          with ADOQuery9 do
          begin
               Result := del_GEBRDEST (BUY_CLS, DEPT_CD, YR, SEQ, LINE_NO);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;

                    Exit;
               end;
               SQL.Clear;
               lsStep := '구매요구공통자산 테이블[GEBRCMST] 수정 ';
               SQL.Text := '  update GEBRCMST                             '
                    + '    set                                       '
                    + '         TOT_MONY    = TOT_MONY - ' + MONY
                    + '       , MTR_CNT     = MTR_CNT  - 1           '
                    + '  where  BUY_CLS     = ''' + BUY_CLS + ''' '
                    + '   and   DEPT_CD     = ''' + DEPT_CD + ''' '
                    + '   and   YR          = ''' + YR + ''' '
                    + '   and   SEQ         = ' + SEQ;
               ExecSQL;

               (*------------------------------------------------------------------------------------------------------
                 계약/납품지시공통테이블을 예산합의여부 update---2004-07-14
                구매예산인 계정들만으로 구성된것은 자체 관리부서에서 예산통제를 하므로 예산합의 한것으로 설정해줘야 함.
                ------------------------------------------------------------------------------------------------------*)
               Result := upd_GEBRCMST_BUD (BUY_CLS, DEPT_CD, YR, SEQ);

               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;

                    Exit;
               end;

          end;
     except
          on E: Exception do
          begin
               Result := rollback_work (ADOQuery9);
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);

               Exit;
          end;
     end;
     Result := commit_work (ADOQuery9);
     Result := 1;

end;

function ge1_t_01_003 (ROW_CNT: string;
     BUY_CLS: string;
     DEPT_CD: string;
     YR: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     REQ_DTE: Variant;
     CURR_STCK_QTY: Variant;
     REQ_QTY: Variant;
     MAYB_PRC: Variant;
     MONY: Variant;
     DTE: string;
     TOT_MONY: string;
     MTR_CNT: string;
     BUY_REQ_RSN: string;
     REG_CD: string;
     BUY_REQ_CLS: string;
     ID: string;
     USER_DATE: string;
     StateFlag: Variant;
     I_SLP_CLS: string;
     I_DEPT_CD: string;
     I_YR: string;
     FIS_YR: string;
     ACCT_CD: Variant;
     MGT_CLS: Variant;
     CASE_UNT: Variant;
     CONV_QTY: Variant;
     FIS_MONTH: string;
     AGRE_STEP: string;
     COST_UNT: string;
     BUD_SEQ_NO: string;
     BUD_DTE: string;
     REGDTE: string;
     HOSPI: string;
     BUD_SEQNO: string): LongInt;
var
     ADOQuery9: TADOQuery;
     liInx: Integer;
     lsStep, lsNextSeq: string;
begin
     Result := 0;
     lsStep := '';

     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          Result := begin_work (ADOQuery9);
          (*신규전표번호 생성 및 전표번호테이블 수정/생성*)
          lsNextSeq := get_nextSEQ (I_SLP_CLS, I_DEPT_CD, I_YR);
          if lsNextSeq = '0' then
          begin
               Result := rollback_work (ADOQuery9);
               Result := 0;

               Exit;
          end;

          with ADOQuery9 do
          begin
               {
                         if ((BUY_REQ_CLS = '2') AND (ASSET_CLS[0] <> '4'))  then
                            Result := ins_GEBRCMST( BUY_CLS ,DEPT_CD ,YR ,lsNextSeq ,DTE ,TOT_MONY ,
                                                  MTR_CNT ,BUY_REQ_RSN ,REG_CD ,BUY_REQ_CLS ,
                                                  ID ,USER_DATE ,HOSPI ,BUD_SEQNO ,'' ,'Y' ,'' )
                        else
                       }
               Result := ins_GEBRCMST (BUY_CLS, DEPT_CD, YR, lsNextSeq, DTE, TOT_MONY,
                    MTR_CNT, BUY_REQ_RSN, REG_CD, BUY_REQ_CLS,
                    ID, USER_DATE, HOSPI, BUD_SEQNO, '', '', '');

               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;

                    Exit;
               end;
               for liInx := 0 to StrToIntDef (ROW_CNT, 0) - 1 do
               begin
                    Result := ins_GEBRDEST (BUY_CLS, DEPT_CD, YR, lsNextSeq, LINE_NO[liInx], ASSET_CLS[liInx], MTR_CD[liInx],
                         MTR_SUBCD[liInx],
                         CASE_UNT[liInx], CONV_QTY[liInx], REQ_DTE[liInx], ACCT_CD[liInx], CURR_STCK_QTY[liInx], REQ_QTY[liInx],
                         MAYB_PRC[liInx], MONY[liInx], MGT_CLS[liInx], '', '', '', '', '', '');
                    if Result < 1 then
                    begin
                         Result := rollback_work (ADOQuery9);
                         Result := 0;

                         Exit;
                    end;
               end;

               (*------------------------------------------------------------------------------------------------------
                 계약/납품지시공통테이블을 예산합의여부 update---2004-07-14
                구매예산인 계정들만으로 구성된것은 자체 관리부서에서 예산통제를 하므로 예산합의 한것으로 설정해줘야 함.
                ------------------------------------------------------------------------------------------------------*)
               Result := upd_GEBRCMST_BUD (BUY_CLS, DEPT_CD, YR, lsNextSeq);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;

                    Exit;
               end;

          end;
     except
          on E: Exception do
          begin
               Result := rollback_work (ADOQuery9);
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);

               Exit;
          end;
     end;
     Result := commit_work (ADOQuery9);
     Result := StrToInt (lsNextSeq);

end;

function ge1_t_01_004 (BUY_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     BUD_DTE: string;
     BUY_REQ_NO: string): LongInt;
var
     ADOQuery9: TADOQuery;
     liInx: Integer;
     lsStep: string;
begin
     Result := 0;
     lsStep := '';

     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          Result := begin_work (ADOQuery9);
          with ADOQuery9 do
          begin
               Result := del_GEBRDEST (BUY_CLS, DEPT_CD, YR, SEQ, '');
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;

                    Exit;
               end;

               SQL.Clear;
               lsStep := '구매요구공통자산 테이블[GEBRCMST] 삭제';
               SQL.Text := ' delete from GEBRCMST                         '
                    + '  where BUY_CLS       = ''' + BUY_CLS + '''  '
                    + '   and  DEPT_CD       = ''' + DEPT_CD + '''  '
                    + '   and  YR            = ''' + YR + '''  '
                    + '   and  SEQ           = ' + SEQ;
               ExecSQL;

               SQL.Clear;
               lsStep := '운영부서에서 올라온 취합분 삭제시는 운영부서구매요구[GEBRCMOT]에 처리완료 Clear ';
               SQL.Text := ' update GEBRCMOT                   '
                    + '  set  PROC_END_YN    = null,      '
                    + '       PROC_END_DTE   = null,      '
                    + '       SUM_BUY_NO     = null,      '
                    + '       SUM_CHO_CD     = null       '
                    + ' where SUM_BUY_NO     = ''' + BUY_CLS + DEPT_CD + YR + SEQ + '''';
               ExecSQL;
          end;
     except
          on E: Exception do
          begin
               Result := rollback_work (ADOQuery9);
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);

               Exit;
          end;
     end;
     Result := commit_work (ADOQuery9);
     Result := 1;

end;

function ge1_t_01_005 (ROW_CNT: string;
     BUY_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     MTR_NM: Variant;
     MTR_SZ: Variant;
     UNT: Variant;
     REQ_DTE: Variant;
     REQ_QTY: Variant;
     AUTH_QTY: Variant;
     MAYB_PRC: Variant;
     FXASSET_MGTNO: Variant;
     MONY: Variant;
     DTE: string;
     TOT_MONY: string;
     MTR_CNT: string;
     BUY_REQ_RSN: string;
     BUY_NO: string;
     BUD_AGRE_YN: string;
     BUD_AGRE_NO: string;
     ID: string;
     USER_DATE: string;
     StateFlag: Variant;
     FIS_YR: string;
     ACCT_CD: Variant;
     FIS_MONTH: string;
     AGRE_STEP: string;
     COST_UNT: string;
     BUD_DTE: string;
     REGDTE: string;
     ACPTNO: string;
     ACPT_DTE: string;
     EZ_SEND: string): LongInt;
var
     ADOQuery9: TADOQuery;
     liInx: Integer;
     lsStep: string;
     count: Integer;
     i: Integer;
begin
     Result := 0;
     lsStep := '';

     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          Result := begin_work (ADOQuery9);
          count := StrToInt (ROW_CNT);
          with ADOQuery9 do
          begin
               //2004-08-12
               Result := geb_upd_GEBRCMST01 (DTE, TOT_MONY, MTR_CNT, BUY_REQ_RSN, BUY_NO, BUD_AGRE_YN,
                    BUD_AGRE_NO, ID, USER_DATE, BUY_CLS, DEPT_CD, YR, SEQ, ACPTNO, ACPT_DTE, EZ_SEND);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;

                    Exit;
               end;

               for i := 0 to count - 1 do
               begin
                    if StateFlag[i] = 'I' then
                    begin
                         Result := geb_ins_GEBRDEST01 (BUY_CLS, DEPT_CD, YR, SEQ, LINE_NO[i], ASSET_CLS[i], MTR_CD[i],
                              MTR_SUBCD[i], REQ_DTE[i], ACCT_CD[i], REQ_QTY[i], AUTH_QTY[i],
                              MAYB_PRC[i], MONY[i], FXASSET_MGTNO[i]);
                         if Result < 1 then
                         begin
                              Result := rollback_work (ADOQuery9);
                              Result := 0;

                              Exit;
                         end;
                    end
                    else
                    begin

                         Result := geb_upd_GEBRDEST01 (ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i], REQ_DTE[i], ACCT_CD[i],
                              REQ_QTY[i], AUTH_QTY[i], MAYB_PRC[i], MONY[i], FXASSET_MGTNO[i],
                              BUY_CLS, DEPT_CD, YR, SEQ, LINE_NO[i], ACPTNO);
                         if Result < 1 then
                         begin
                              Result := rollback_work (ADOQuery9);
                              Result := 0;

                              Exit;
                         end;
                    end; //else end
               end; // for end

          end; // ADOQUery end
     except
          on E: Exception do
          begin
               Result := rollback_work (ADOQuery9);
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);

               Exit;
          end;
     end;
     Result := commit_work (ADOQuery9);
     Result := 1;

end;

function ge1_t_01_006 (ROW_CNT: string;
     BUY_CLS: string;
     DEPT_CD: string;
     YR: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     MTR_NM: Variant;
     MTR_SZ: Variant;
     UNT: Variant;
     REQ_DTE: Variant;
     REQ_QTY: Variant;
     AUTH_QTY: Variant;
     MAYB_PRC: Variant;
     FXASSET_MGTNO: Variant;
     MONY: Variant;
     DTE: string;
     TOT_MONY: string;
     MTR_CNT: string;
     BUY_REQ_RSN: string;
     BUY_NO: string;
     BUD_AGRE_YN: string;
     BUD_AGRE_NO: string;
     BUY_REQ_CLS: string;
     ID: string;
     USER_DATE: string;
     I_SLP_CLS: string;
     I_DEPT_CD: string;
     I_YR: string;
     StateFlag: Variant;
     FIS_YR: string;
     ACCT_CD: Variant;
     FIS_MONTH: string;
     AGRE_STEP: string;
     COST_UNT: string;
     BUD_DTE: string;
     REGDTE: string): LongInt;
var
     ADOQuery9: TADOQuery;
     liInx: Integer;
     lsStep: string;
     count: Integer;
     i: Integer;
     lsNextSeq: string;
begin
     Result := 0;
     lsStep := '';

     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          Result := begin_work (ADOQuery9);

          count := StrToInt (ROW_CNT);
          with ADOQuery9 do
          begin
               lsNextSeq := get_nextSEQ (I_SLP_CLS, I_DEPT_CD, I_YR);
               if lsNextSeq = '0' then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;

                    Exit;
               end;

               Result := geb_ins_GEBRCMST01 (BUY_CLS, DEPT_CD, YR, lsNextSeq, DTE, TOT_MONY, MTR_CNT,
                    BUY_REQ_RSN, BUY_NO, BUD_AGRE_YN, BUD_AGRE_NO, BUY_REQ_CLS, ID, USER_DATE);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;

                    Exit;
               end;

               for i := 0 to count - 1 do
               begin
                    Result := geb_ins_GEBRDEST01 (BUY_CLS, DEPT_CD, YR, lsNextSeq, LINE_NO[i], ASSET_CLS[i], MTR_CD[i],
                         MTR_SUBCD[i], REQ_DTE[i], ACCT_CD[i], REQ_QTY[i], AUTH_QTY[i],
                         MAYB_PRC[i], MONY[i], FXASSET_MGTNO[i]);
                    if Result < 1 then
                    begin
                         Result := rollback_work (ADOQuery9);
                         Result := 0;

                         Exit;
                    end;
               end; // for end

               if Trim (BUY_NO) <> '' then
               begin
                    Close;
                    SQL.Clear;
                    lsStep := '운영부서에서 올라온 취합분은 운영부서구매요구[GEBRCMOT]에 처리완료 설정';

                    SQL.Text := ' update GEBRCMOT                                                         '
                         + '    set  PROC_END_YN   = ''Y''                                           '
                         + '       , PROC_END_DTE  = ''' + DTE + '''                                 '
                         + '       , SUM_BUY_NO    = ''' + BUY_CLS + DEPT_CD + YR + lsNextSEQ + '''  '
                         + '       , SUM_CHO_CD    = ''Y''                                           '
                         + '   where  BUY_CLS      = ''' + Copy (BUY_NO, 1, 1) + '''        '
                         + '     and  DEPT_CD      = ''' + DeleteBar (Copy (BUY_NO, 2, 5)) + '''        '
                         + '     and  YR           = ''' + Copy (BUY_NO, 7, 4) + '''        '
                         + '     and  SEQ          = ' + Copy (BUY_NO, 11, 5);
                    ExecSQL;
               end;
          end; // ADOQUery end
     except
          on E: Exception do
          begin
               Result := rollback_work (ADOQuery9);
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);

               Exit;
          end;
     end;
     Result := commit_work (ADOQuery9);
     Result := StrToInt (lsNextSeq);

end;

function ge1_t_01_007 (ROW_CNT: string;
     BUY_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     MTR_NM: Variant;
     MTR_SZ: Variant;
     UNT: Variant;
     REQ_DTE: Variant;
     ACCT_CD: Variant; //2004-08-12
     REQ_QTY: Variant;
     DTE: string;
     MTR_CNT: string;
     TOT_MONY: string;
     ADM_DEPT: string;
     BUY_REQ_RSN: string;
     ID: string;
     USER_DATE: string;
     StateFlag: Variant): LongInt;
var
     ADOQuery9: TADOQuery;
     liInx: Integer;
     lsStep: string;
     count: Integer;
     i: Integer;
begin
     Result := 0;
     lsStep := '';

     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          Result := begin_work (ADOQuery9);
          count := StrToInt (ROW_CNT);
          with ADOQuery9 do
          begin
               for i := 0 to count - 1 do
               begin
                    if StateFlag[i] = 'I' then
                    begin
                         Result := geb_ins_GEBRDEAT (BUY_CLS, DEPT_CD, YR, SEQ, LINE_NO[i], ASSET_CLS[i],
                              MTR_CD[i], MTR_SUBCD[i], MTR_NM[i], MTR_SZ[i], UNT[i], REQ_DTE[i], ACCT_CD[i], REQ_QTY[i]);
                         //2004-08-12
                         if Result < 1 then
                         begin
                              Result := rollback_work (ADOQuery9);
                              Result := 0;

                              Exit;
                         end;
                    end
                    else
                    begin
                         Result := geb_upd_GEBRCMAT (TOT_MONY, MTR_CNT, ADM_DEPT, BUY_REQ_RSN, ID, USER_DATE, BUY_CLS, DEPT_CD,
                              YR, SEQ);
                         if Result < 1 then
                         begin
                              Result := rollback_work (ADOQuery9);
                              Result := 0;

                              Exit;
                         end;
                         Result := geb_upd_GEBRDEAT (ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i], MTR_NM[i], MTR_SZ[i], UNT[i],
                              REQ_DTE[i], ACCT_CD[i], //2004-08-12
                              REQ_QTY[i], BUY_CLS, DEPT_CD, YR, SEQ, LINE_NO[i]);
                         if Result < 1 then
                         begin
                              Result := rollback_work (ADOQuery9);
                              Result := 0;

                              Exit;
                         end;
                    end; //else end
               end; // for end
          end; // ADOQUery end
     except
          on E: Exception do
          begin
               Result := rollback_work (ADOQuery9);
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);

               Exit;
          end;
     end;
     Result := commit_work (ADOQuery9);
     Result := 1;

end;

function ge1_t_01_008 (ROW_CNT: string;
     BUY_CLS: string;
     DEPT_CD: string;
     YR: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     MTR_NM: Variant;
     MTR_SZ: Variant;
     UNT: Variant;
     REQ_DTE: Variant;
     ACCT_CD: Variant; //2004-08-12
     REQ_QTY: Variant;
     DTE: string;
     TOT_MONY: string;
     MTR_CNT: string;
     ADM_DEPT: string;
     BUY_REQ_RSN: string;
     ID: string;
     USER_DATE: string;
     StateFlag: Variant;
     I_SLP_CLS: string;
     I_DEPT_CD: string;
     I_YR: string): LongInt;
var
     ADOQuery9: TADOQuery;
     liInx: Integer;
     lsStep: string;
     count: Integer;
     i: Integer;
     lsNextSeq: string;
begin
     Result := 0;
     lsStep := '';

     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          Result := begin_work (ADOQuery9);
          count := StrToInt (ROW_CNT);
          with ADOQuery9 do
          begin
               lsNextSeq := get_nextSEQ (I_SLP_CLS, I_DEPT_CD, I_YR);
               if lsNextSeq = '0' then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;

                    Exit;
               end;
               Result := geb_ins_GEBRCMAT (BUY_CLS, DEPT_CD, YR, lsNextSeq, DTE, TOT_MONY, MTR_CNT,
                    BUY_REQ_RSN, ADM_DEPT, ID, USER_DATE);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;

                    Exit;
               end;
               for i := 0 to count - 1 do
               begin
                    Result := geb_ins_GEBRDEAT (BUY_CLS, DEPT_CD, YR, lsNextSeq, LINE_NO[i], ASSET_CLS[i],
                         MTR_CD[i], MTR_SUBCD[i], MTR_NM[i], MTR_SZ[i], UNT[i], REQ_DTE[i], ACCT_CD[i], REQ_QTY[i]); //2004-08-12
                    if Result < 1 then
                    begin
                         Result := rollback_work (ADOQuery9);
                         Result := 0;

                         Exit;
                    end;
               end; // for end
          end; // ADOQuery end
     except
          on E: Exception do
          begin
               Result := rollback_work (ADOQuery9);
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);

               Exit;
          end;
     end;
     Result := commit_work (ADOQuery9);
     Result := StrToInt (lsNextSeq);

end;

function ge1_t_01_009 (BUY_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     LINE_NO: string;
     MONY: string;
     ID: string;
     USER_DATE: string): LongInt;
var
     ADOQuery9: TADOQuery;
     liInx: Integer;
     lsStep: string;
begin
     Result := 0;
     lsStep := '';

     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          Result := begin_work (ADOQuery9);
          with ADOQuery9 do
          begin
          end;
     except
          on E: Exception do
          begin
               Result := rollback_work (ADOQuery9);
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);

               Exit;
          end;
     end;
     Result := commit_work (ADOQuery9);
     Result := 1;

end;

function ge1_t_01_010 (BUY_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string): LongInt;
var
     ADOQuery9: TADOQuery;
     liInx: Integer;
     lsStep: string;
begin
     Result := 0;
     lsStep := '';

     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          Result := begin_work (ADOQuery9);
          with ADOQuery9 do
          begin
          end;
     except
          on E: Exception do
          begin
               Result := rollback_work (ADOQuery9);
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);

               Exit;
          end;
     end;
     Result := commit_work (ADOQuery9);
     Result := 1;

end;

function ge1_t_01_012 (ROW_CNT: string;
     BUY_CLS: string;
     DEPT_CD: string;
     YR: string;
     DTE: string;
     MTR_CNT: string;
     MGT_DEPT: string;
     ID: string;
     USER_DATE: string;
     R_BUY_CLS: Variant;
     R_DEPT_CD: Variant;
     R_YR: Variant;
     R_SEQ: Variant;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     MTR_NM: Variant;
     MTR_SZ: Variant;
     UNT: Variant;
     REQ_DTE: Variant;
     ACCT_CD: Variant; //2004-08-12
     REQ_QTY: Variant;
     PROC_END_DTE: Variant;
     PROC_END_YN: Variant;
     SUM_CHO_CD: Variant;
     I_SLP_CLS: string;
     I_DEPT_CD: string;
     I_YR: string): LongInt;
var
     ADOQuery9: TADOQuery;
     liInx: Integer;
     lsStep: string;
     lsNextSeq: string;
     count: Integer;
     SUM_BUY_NO: string;
     i: integer;
begin
     Result := 0;
     lsStep := '';

     count := StrToInt (ROW_CNT);
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          Result := begin_work (ADOQuery9);
          with ADOQuery9 do
          begin
               lsNextSeq := get_nextSEQ (BUY_CLS, DEPT_CD, YR);
               if lsNextSeq = '0' then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;

                    Exit;
               end;

               Result := geb_ins_GEBRCMOT01 (BUY_CLS, DEPT_CD, YR, lsNextSeq, DTE, '0', MTR_CNT, MGT_DEPT, '', ID, USER_DATE);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;

                    Exit;
               end;

               SUM_BUY_NO := BUY_CLS + DEPT_CD + YR + lsNextSeq;
               for i := 0 to count - 1 do
               begin
                    Result := geb_upd_GEBRCMAT01 (PROC_END_YN[i], PROC_END_DTE[i], SUM_BUY_NO, SUM_CHO_CD[i],
                         R_BUY_CLS[i], R_DEPT_CD[i], R_YR[i], R_SEQ[i]);
                    if Result < 1 then
                    begin
                         Result := rollback_work (ADOQuery9);
                         Result := 0;

                         Exit;
                    end;
                    Result := geb_ins_GEBRDEOT (BUY_CLS, DEPT_CD, YR, lsNextSeq, LINE_NO[i], ASSET_CLS[i],
                         MTR_CD[i], MTR_SUBCD[i], MTR_NM[i], MTR_SZ[i], UNT[i], REQ_DTE[i], ACCT_CD[i], REQ_QTY[i]);
               end; // for end;
          end; // ADOQuery end
     except
          on E: Exception do
          begin
               Result := rollback_work (ADOQuery9);
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);

               Exit;
          end;
     end;
     Result := commit_work (ADOQuery9);
     Result := StrToIntDef (lsNextSeq, 0); //2004-08-12

end;

function ge1_t_01_013 (BUY_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     LINE_NO: string;
     MONY: string;
     ID: string;
     USER_DATE: string): LongInt;
var
     ADOQuery9: TADOQuery;
     liInx: Integer;
     lsStep: string;
begin
     Result := 0;
     lsStep := '';

     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          Result := begin_work (ADOQuery9);
          with ADOQuery9 do
          begin
               SQL.Clear;
               lsStep := '구매요구명세운영 테이블[GEBRDEOT] 삭제 ';
               SQL.Text := '  delete GEBRDEOT                             '
                    + '  where  BUY_CLS     = ''' + BUY_CLS + ''' '
                    + '   and   DEPT_CD     = ''' + DEPT_CD + ''' '
                    + '   and   YR          = ''' + YR + ''' '
                    + '   and   SEQ         = ' + SEQ
                    + '   and   LINE_NO     = ' + LINE_NO;
               ExecSQL;

               SQL.Clear;
               lsStep := '구매요구공통운영 테이블[GEBRCMOT] 수정 ';
               SQL.Text := '  update GEBRCMOT                             '
                    + '    set                                       '
                    + '         TOT_MONY    = TOT_MONY - ' + MONY
                    + '       , MTR_CNT     = MTR_CNT  - 1           '
                    + '  where  BUY_CLS     = ''' + BUY_CLS + ''' '
                    + '   and   DEPT_CD     = ''' + DEPT_CD + ''' '
                    + '   and   YR          = ''' + YR + ''' '
                    + '   and   SEQ         = ' + SEQ;
               ExecSQL;

          end;
     except
          on E: Exception do
          begin
               Result := rollback_work (ADOQuery9);
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);

               Exit;
          end;
     end;
     Result := commit_work (ADOQuery9);
     Result := 1;

end;

function ge1_t_01_014 (BUY_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string): LongInt;
var
     ADOQuery9: TADOQuery;
     liInx: Integer;
     lsStep, lsFIS_YR, lsCOST_UNT, lsSEQNO: string;
begin
     Result := 0;
     lsStep := '';

     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          Result := begin_work (ADOQuery9);
          with ADOQuery9 do
          begin
               SQL.Clear;
               lsStep := '운영부서 구매요구 명세[GEBRDEOT] 삭제';
               SQL.Text := ' delete from GEBRDEOT                         '
                    + '  where BUY_CLS       = ''' + BUY_CLS + '''  '
                    + '   and  DEPT_CD       = ''' + DEPT_CD + '''  '
                    + '   and  YR            = ''' + YR + '''  '
                    + '   and  SEQ           = ' + SEQ;
               ExecSQL;

               SQL.Clear;
               lsStep := '운영부서 구매요구 공통[GEBRCMOT] 삭제 ';
               SQL.Text := ' delete from GEBRCMOT                         '
                    + '  where BUY_CLS       = ''' + BUY_CLS + '''  '
                    + '   and  DEPT_CD       = ''' + DEPT_CD + '''  '
                    + '   and  YR            = ''' + YR + '''  '
                    + '   and  SEQ           = ' + SEQ;
               ExecSQL;

               Close;
               SQL.clear;
               lsStep := '의료기기 예산신청 테이블[GCBMBADT] 구매요구번호 존재여부 체크';
               SQL.Text := ' select FIS_YR,                  '
                    + '        COST_UNT,                '
                    + '        SEQNO                    '
                    + '  FROM  GCBMBADT                 '
                    + ' where  BUY_REQ_NO = ''' + BUY_CLS + ConCatDept (DEPT_CD) + YR + SEQ + ''' ';

               Open;
               if RecordCount > 0 then
               begin
                    lsFIS_YR := FieldByName ('FIS_YR').AsString;
                    lsCOST_UNT := FieldByName ('FIS_YR').AsString;
                    lsSEQNO := IntToStr (FieldByName ('SEQNO').AsInteger);
                    Close;
                    SQL.Clear;
                    lsStep := '의료기기 예산신청 테이블[GCBMBADT] 구매요구번호 Clear';
                    SQL.Text := ' UPDATE  GCBMBADT                              '
                         + '    SET  BUY_REQ_NO = null                     '
                         + '  WHERE FIS_YR      = ''' + lsFIS_YR + ''' '
                         + '    AND  COST_UNT   = ''' + lsCOST_UNT + ''' '
                         + '    AND  SEQNO      = ' + lsSEQNO;

                    ExecSQL;
               end;
               Close;
               SQL.Clear;
               lsStep := '사용부서에서 올라온 취합분 삭제시는 사용부서구매요구에 처리완료등 field clear ';
               SQL.Text := ' UPDATE GEBRCMAT                 '
                    + '    SET PROC_END_YN    = null,	  '
                    + ' 	      PROC_END_DTE   = null,	  '
                    + ' 	      SUM_BUY_NO     = null,	  '
                    + ' 	      SUM_CHO_CD     = null    '
                    + '  WHERE SUM_BUY_NO     = ''' + BUY_CLS + DEPT_CD + YR + SEQ + '''';
               ExecSQL;

          end;
     except
          on E: Exception do
          begin
               Result := rollback_work (ADOQuery9);
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);

               Exit;
          end;
     end;
     Result := commit_work (ADOQuery9);
     Result := 1;

end;

function ge1_t_01_015 (ROW_CNT: string;
     BUY_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     MTR_NM: Variant;
     MTR_SZ: Variant;
     UNT: Variant;
     REQ_DTE: Variant;
     MAYB_PRC: Variant;
     REQ_QTY: Variant;
     BUY_REQ_MONY: Variant;
     DTE: string;
     TOT_MONY: string;
     MTR_CNT: string;
     MGT_DEPT: string;
     BUY_REQ_RSN: string;
     ID: string;
     USER_DATE: string;
     StateFlag: Variant;
     ACCT_CD: Variant): LongInt;
var
     ADOQuery9: TADOQuery;
     liInx: Integer;
     lsStep: string;
     count: Integer;
     i: Integer;
begin
     Result := 0;
     lsStep := '';

     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          Result := begin_work (ADOQuery9);
          count := StrToInt (ROW_CNT);
          with ADOQuery9 do
          begin
               for i := 0 to count - 1 do
               begin
                    if StateFlag[i] = 'I' then
                    begin
                         Result := geb_ins_GEBRDEOT01 (BUY_CLS, DEPT_CD, YR, SEQ, LINE_NO[i], ASSET_CLS[i], MTR_CD[i],
                              MTR_SUBCD[i],
                              MTR_NM[i], MTR_SZ[i], UNT[i], REQ_DTE[i], ACCT_CD[i], REQ_QTY[i], MAYB_PRC[i], BUY_REQ_MONY[i]);
                         if Result < 1 then
                         begin
                              Result := rollback_work (ADOQuery9);
                              Result := 0;

                              Exit;
                         end;
                    end
                    else
                    begin
                         Result := geb_upd_GEBRCMOT (DTE, TOT_MONY, MTR_CNT, MGT_DEPT, BUY_REQ_RSN, ID, USER_DATE,
                              BUY_CLS, DEPT_CD, YR, SEQ);
                         if Result < 1 then
                         begin
                              Result := rollback_work (ADOQuery9);
                              Result := 0;

                              Exit;
                         end;
                         Result := geb_upd_GEBRDEOT (ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i], MTR_NM[i], MTR_SZ[i], UNT[i],
                              REQ_DTE[i],
                              REQ_QTY[i], MAYB_PRC[i], BUY_REQ_MONY[i], BUY_CLS, DEPT_CD, YR, SEQ, LINE_NO[i]);
                         if Result < 1 then
                         begin
                              Result := rollback_work (ADOQuery9);
                              Result := 0;

                              Exit;
                         end;
                    end; //else end
               end; // for end
          end; // ADOQUery end
     except
          on E: Exception do
          begin
               Result := rollback_work (ADOQuery9);
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);

               Exit;
          end;
     end;
     Result := commit_work (ADOQuery9);
     Result := 1;

end;

function ge1_t_01_016 (ROW_CNT: string;
     BUY_CLS: string;
     DEPT_CD: string;
     YR: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     MTR_NM: Variant;
     MTR_SZ: Variant;
     UNT: Variant;
     REQ_DTE: Variant;
     MAYB_PRC: Variant;
     REQ_QTY: Variant;
     BUY_REQ_MONY: Variant;
     DTE: string;
     TOT_MONY: string;
     MTR_CNT: string;
     MGT_DEPT: string;
     BUY_REQ_RSN: string;
     ID: string;
     USER_DATE: string;
     StateFlag: Variant;
     I_SLP_CLS: string;
     I_DEPT_CD: string;
     I_YR: string;
     ACCT_CD: Variant): LongInt;
var
     ADOQuery9: TADOQuery;
     liInx: Integer;
     lsStep: string;
     count: Integer;
     i: Integer;
     lsNextSeq: string;
begin
     Result := 0;
     lsStep := '';

     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          Result := begin_work (ADOQuery9);
          count := StrToInt (ROW_CNT);
          with ADOQuery9 do
          begin
               lsNextSeq := get_nextSEQ (I_SLP_CLS, I_DEPT_CD, I_YR);
               if lsNextSeq = '0' then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;

                    Exit;
               end;

               Result := geb_ins_GEBRCMOT01 (BUY_CLS, DEPT_CD, YR, lsNextSeq, DTE, TOT_MONY, MTR_CNT,
                    MGT_DEPT, BUY_REQ_RSN, ID, USER_DATE);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;

                    Exit;
               end;
               for i := 0 to count - 1 do
               begin
                    Result := geb_ins_GEBRDEOT01 (BUY_CLS, DEPT_CD, YR, lsNextSeq, LINE_NO[i], ASSET_CLS[i],
                         MTR_CD[i], MTR_SUBCD[i], MTR_NM[i], MTR_SZ[i], UNT[i], REQ_DTE[i],
                         ACCT_CD[i], REQ_QTY[i], MAYB_PRC[i], BUY_REQ_MONY[i]);
                    if Result < 1 then
                    begin
                         Result := rollback_work (ADOQuery9);
                         Result := 0;

                         Exit;
                    end;
               end; // for end
          end; // ADOQuery end
     except
          on E: Exception do
          begin
               Result := rollback_work (ADOQuery9);
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);

               Exit;
          end;
     end;
     Result := commit_work (ADOQuery9);
     Result := StrToInt (lsNextSeq);

end;

function ge1_t_01_017 (CONT_SEND_CD: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     LINE_NO: string;
     BUD_DTE: string;
     BUY_REQ_NO: string;
     MONY: string;
     ID: string;
     USER_DATE: string): LongInt;
var
     ADOQuery9: TADOQuery;
     liInx: Integer;
     lsStep: string;
begin
     Result := 0;

     lsStep := '';
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          Result := begin_work (ADOQuery9);
          with ADOQuery9 do
          begin
               (*삭제전 입고여부 확인*)
               Result := putin_check (CONT_SEND_CD, DEPT_CD, YR, SEQ, LINE_NO);
               if Result < 1 then
               begin
                    if Result = 0 then
                         MessageDlg ('입고가 이미 발생한 물품이 존재하기에 삭제가 불가능합니다.!!', mtWarning, [mbOK], 0);

                    Result := rollback_work (ADOQuery9);
                    Result := 0;

                    Exit;
               end;

               (*계약/납품지시 명세 삭제*)
               Result := del_GECDDETT (CONT_SEND_CD, DEPT_CD, YR, SEQ, LINE_NO);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;

                    Exit;
               end;

               if MONY = '' then
                    MONY := '0';
               lsStep := '계약/납품지시공통[GECDCMNT] 테이블 수정 ';
               SQL.Clear;
               SQL.Text := ' update GECDCMNT                                     '
                    + '    set  CONT_MONY    = CONT_MONY-' + MONY
                    + '       , MTR_CNT      = MTR_CNT -1                   '
                    + '       , ID           = rtrim(''' + ID + ''')'
                    + '       , USER_DATE    = rtrim(''' + USER_DATE + ''')'
                    + '  where CONT_SEND_CD  = ''' + CONT_SEND_CD + ''' '
                    + '    and DEPT_CD       = ''' + DEPT_CD + ''' '
                    + '    and YR            = ''' + YR + ''' '
                    + '    and SEQ           = ' + SEQ;

               ExecSQL;

               //2005-01-05 납품지시시 관리부서 자체통제 예산집행액 설정
               Result := save_GCBGAGRT (CONT_SEND_CD, DEPT_CD, YR, SEQ, BUD_DTE, ID, 'U');
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;

                    Exit;
               end;

          end;
     except
          on E: Exception do
          begin
               Result := rollback_work (ADOQuery9);
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);

               Exit;
          end;
     end;
     Result := commit_work (ADOQuery9);
     Result := 1;

end;

function ge1_t_01_018 (CONT_SEND_CD: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     BUD_DTE: string;
     BUY_REQ_NO: string): LongInt;
var
     ADOQuery9: TADOQuery;
     liInx: Integer;
     lsStep: string;

begin
     Result := 0;

     lsStep := '';
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          Result := begin_work (ADOQuery9);
          with ADOQuery9 do
          begin
               (*삭제전 입고여부 확인*)//2005-01-06
               Result := putin_check (CONT_SEND_CD, DEPT_CD, YR, SEQ, '');
               if Result < 1 then
               begin
                    if Result = 0 then
                         MessageDlg ('입고가 이미 발생한 물품이 존재하기에 삭제가 불가능합니다.!!', mtWarning, [mbOK], 0);

                    Result := rollback_work (ADOQuery9);
                    Result := 0;

                    Exit;
               end;

               (*계약/납품지시 명세 삭제*)
               Result := del_GECDDETT (CONT_SEND_CD, DEPT_CD, YR, SEQ, '');
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;

                    Exit;
               end;

               //2005-01-05 납품지시시 관리부서 자체통제 예산집행액 설정
               Result := save_GCBGAGRT (CONT_SEND_CD, DEPT_CD, YR, SEQ, BUD_DTE, '', 'D');
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;

                    Exit;
               end;

               (*ez전송 여부 확인*)//2005-01-06
               if ge1_ez_module_Storage_Check (CONT_SEND_CD, DEPT_CD, YR, SEQ, BUD_DTE) = 'I' then
               begin
                    MessageDlg ('이미 전송된 자료가 있습니다. 전송취소를 먼저 해주세요.!!', mtWarning, [mbOK], 0);
                    Result := rollback_work (ADOQuery9);
                    Result := 0;

                    Exit;
               end;

               (*계약/납품지시 공통삭제*)
               Result := del_GECDCMNT (CONT_SEND_CD, DEPT_CD, YR, SEQ);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;

                    Exit;
               end;
          end;
     except
          on E: Exception do
          begin
               Result := rollback_work (ADOQuery9);
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);

               Exit;
          end;
     end;
     Result := commit_work (ADOQuery9);
     Result := 1;

end;

function ge1_t_01_019 (ROW_CNT: string;
     CONT_SEND_CD: string;
     DEPT_CD: string;
     YR: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     CASE_UNT: Variant;
     ACCT_CD: Variant;
     CONT_POINT_QTY: Variant;
     CONV_QTY: Variant;
     PRC: Variant;
     MONY: Variant;
     MAKER_CD: Variant;
     CONT_DTE: string;
     VENDOR_CD: string;
     CONT_EDTE: string;
     CONT_MONY: string;
     MTR_CNT: string;
     ID: string;
     USER_DATE: string;
     COMMENTS: string; //2004-07-22비고추가
     StateFlag: Variant;
     I_SLP_CLS: string;
     I_DEPT_CD: string;
     I_YR: string;
     FIS_YR: string;
     FIS_MONTH: string;
     AGRE_STEP: string;
     COST_UNT: string;
     BUD_SEQ_NO: string;
     BUD_DTE: string;
     REGDTE: string;
     OCC_CD: string): LongInt;
var
     ADOQuery9: TADOQuery;
     liInx: Integer;
     lsNextSeq: string;
     lsStep: string;
begin
     Result := 0;
     lsStep := '';

     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          Result := begin_work (ADOQuery9);
          (*신규전표번호 생성 및 전표번호테이블 수정/생성*)
          lsNextSeq := get_nextSEQ (I_SLP_CLS, I_DEPT_CD, I_YR);
          if lsNextSeq = '0' then
          begin
               Result := rollback_work (ADOQuery9);
               Result := 0;

               Exit;
          end;

          if lsNextSeq = '0' then
          begin
               Result := rollback_work (ADOQuery9);
               Result := 0;

               Exit;
          end;

          with ADOQuery9 do
          begin
               (*납품지시 공통 insert*)
               Result := ins_GECDCMNT (CONT_SEND_CD, DEPT_CD, YR, lsNextSEQ, CONT_DTE, VENDOR_CD, CONT_DTE,
                    CONT_EDTE, CONT_MONY, MTR_CNT, OCC_CD, '', ID, USER_DATE, '1', BUD_SEQ_NO, COMMENTS); //2004-07-22비고추가
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;

                    Exit;
               end;

               for liInx := 0 to StrToIntDef (ROW_CNT, 0) - 1 do
               begin
                    if StrToIntDef (CONT_POINT_QTY[liInx], 0) = 0 then
                         Continue; //2004-09-08

                    (*납품지시 명세 insert*)
                    Result := ins_GECDDETT (CONT_SEND_CD, DEPT_CD, YR, lsNextSEQ, ASSET_CLS[liInx], MTR_CD[liInx],
                         MTR_SUBCD[liInx],
                         CASE_UNT[liInx], CONV_QTY[liInx], ACCT_CD[liInx], CONT_POINT_QTY[liInx], PRC[liInx],
                         MONY[liInx], MAKER_CD[liInx]);
                    if Result < 1 then
                    begin
                         Result := rollback_work (ADOQuery9);
                         Result := 0;

                         Exit;
                    end;
               end;
               (*계약/납품지시공통 테이블을 물품건수 update*)//2004-09-08
               lsStep := '계약/납품지시공통 테이블[GECDCMNT] 물품건수 수정 ';
               SQL.clear;
               SQL.Text := ' update  GECDCMNT                                                                  '
                    + '    set   MTR_CNT            = ( select count(1)                                   '
                    + '                                   from GECDDETT A                                 '
                    + '                                  where A.CONT_SEND_CD = GECDCMNT.CONT_SEND_CD     '
                    + '                                    and A.DEPT_CD      = GECDCMNT.DEPT_CD          '
                    + '                                    and A.YR           = GECDCMNT.YR               '
                    + '                                    and A.SEQ          = GECDCMNT.SEQ           )  '
                    + '  where   CONT_SEND_CD       = rtrim(''' + CONT_SEND_CD + ''')                     '
                    + '    and   DEPT_CD            = rtrim(''' + DEPT_CD + ''')                     '
                    + '    and   YR                 = rtrim(''' + YR + ''')                     '
                    + '    and   SEQ                = ' + lsNextSEQ;
               ExecSQL;

               //2005-01-05 납품지시시 관리부서 자체통제 예산집행액 설정
               Result := save_GCBGAGRT (CONT_SEND_CD, DEPT_CD, YR, lsNextSEQ, CONT_DTE, ID, 'I');

               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;

                    Exit;
               end;

          end;
     except
          on E: Exception do
          begin
               Result := rollback_work (ADOQuery9);
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);

               Exit;
          end;
     end;
     Result := commit_work (ADOQuery9);
     Result := 1;
     Result := StrToInt (lsNextSEQ);
end;

function ge1_t_01_020 (ROW_CNT: string;
     CONT_SEND_CD: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     CASE_UNT: Variant;
     ACCT_CD: Variant;
     CONT_POINT_QTY: Variant;
     CONV_QTY: Variant;
     PRC: Variant;
     MONY: Variant;
     MAKER_CD: Variant;
     CONT_DTE: string;
     VENDOR_CD: string;
     CONT_EDTE: string;
     CONT_MONY: string;
     MTR_CNT: string;
     ID: string;
     USER_DATE: string;
     COMMENTS: string; //2004-07-22비고추가
     StateFlag: Variant;
     FIS_YR: string;
     FIS_MONTH: string;
     AGRE_STEP: string;
     COST_UNT: string;
     BUD_SEQ_NO: string;
     BUD_DTE: string;
     REGDTE: string): LongInt;
var
     ADOQuery9: TADOQuery;
     ADOTmp: TADOQuery;
     liInx: Integer;
     liPuin_cnt: Integer;
     lsStep: string;
begin
     Result := 0;

     lsStep := '';
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          ADOTmp := TADOQuery.Create (Application);
          ADOTmp.Connection := DM0.ADOConnection1;
          Result := begin_work (ADOQuery9);
          with ADOQuery9 do
          begin
               if CONT_MONY = '' then
                    CONT_MONY := '0';
               if MTR_CNT = '' then
                    MTR_CNT := '0';

               (*계약/납품지시공통 테이블을 update*)
               lsStep := '계약/납품지시공통 테이블[GECDCMNT] 수정 ';
               with ADOQuery9 do
               begin
                    SQL.clear;
                    SQL.Text := ' update  GECDCMNT                                          '
                         + '    set   CONT_DTE           = rtrim(''' + CONT_DTE + ''')'
                         + '        , VENDOR_CD          = rtrim(''' + VENDOR_CD + ''')'
                         + '        , CONT_EDTE          = rtrim(''' + CONT_EDTE + ''')'
                         + '        , CONT_MONY          = ' + CONT_MONY
                         + '        , MTR_CNT            = ' + MTR_CNT
                         + '        , ID                 = rtrim(''' + ID + ''')'
                         + '        , COMMENTS           = rtrim(''' + COMMENTS + ''')' //2004-07-22비고추가
                         + '        , USER_DATE          = rtrim(''' + USER_DATE + ''')'
                         + '  where   CONT_SEND_CD       = rtrim(''' + CONT_SEND_CD + ''')'
                         + '    and   DEPT_CD            = rtrim(''' + DEPT_CD + ''')'
                         + '    and   YR                 = rtrim(''' + YR + ''')'
                         + '    and   SEQ                = ' + SEQ;
                    ExecSQL;
               end;

               for liInx := 0 to StrToIntDef (ROW_CNT, 0) - 1 do begin
                    if StrToIntDef (CONV_QTY[liInx], 0) = 0 then
                         CONV_QTY[liInx] := '1';
                    if CONT_POINT_QTY[liInx] = '' then
                         CONT_POINT_QTY[liInx] := '0';
                    if PRC[liInx] = '' then
                         PRC[liInx] := '0';
                    if MONY[liInx] = '' then
                         MONY[liInx] := '0';

                    if StateFlag[liInx] = 'I' then
                    begin
                         if StrToIntDef (CONT_POINT_QTY[liInx], 0) = 0 then
                              Continue; //2004-09-08
                         (*계약/납품지시명세 테이블을 insert*)
                         Result := ins_GECDDETT (CONT_SEND_CD, DEPT_CD, YR, SEQ, ASSET_CLS[liInx], MTR_CD[liInx],
                              MTR_SUBCD[liInx],
                              CASE_UNT[liInx], CONV_QTY[liInx], ACCT_CD[liInx], CONT_POINT_QTY[liInx], PRC[liInx],
                              MONY[liInx], MAKER_CD[liInx]);
                         if Result < 1 then
                         begin
                              Result := rollback_work (ADOQuery9);
                              Result := 0;

                              Exit;
                         end;

                    end
                    else if StateFlag[liInx] <> 'I' then
                    begin
                         (*계약/납품지시명세 테이블을 update*)
                         lsStep := '계약/납품지시명세 테이블[GECDDETT] 수정 ';
                         with ADOQuery9 do
                         begin
                              SQL.Clear;
                              SQL.Text := ' update GECDDETT                                       '
                                   + '    set  ASSET_CLS          = rtrim(''' + ASSET_CLS[liInx] + ''')'
                                   + '        ,MTR_CD             = rtrim(''' + MTR_CD[liInx] + ''')'
                                   + '        ,MTR_SUBCD          = rtrim(''' + MTR_SUBCD[liInx] + ''')'
                                   + '        ,CASE_UNT           = rtrim(''' + CASE_UNT[liInx] + ''')'
                                   + '        ,CONV_QTY           = ' + CONV_QTY[liInx]
                                   + '        ,ACCT_CD            = rtrim(''' + ACCT_CD[liInx] + ''')'
                                   + '        ,CONT_POINT_QTY     = ' + CONT_POINT_QTY[liInx]
                                   + '        ,PRC                = ' + PRC[liInx]
                                   + '        ,MONY               = ' + MONY[liInx]
                                   + '        ,MAKER_CD           = rtrim(''' + MAKER_CD[liInx] + ''')'
                                   + '  where  CONT_SEND_CD       = rtrim(''' + CONT_SEND_CD + ''')'
                                   + '    and  DEPT_CD            = rtrim(''' + DEPT_CD + ''')'
                                   + '    and  YR                 = rtrim(''' + YR + ''')'
                                   + '    and  SEQ                = ' + SEQ
                                   + '    and  LINE_NO            = ' + LINE_NO[liInx];

                              ExecSQL;
                         end;

                         (*수정할 입고번호 조회*)
                         lsStep := '입고번호 조회 ';
                         AdoTmp.Close;
                         AdoTmp.SQL.Clear;
                         AdoTmp.SQL.Text := ' SELECT A.PUTIN_CLS   PUTIN_CLS,           '
                              + '        A.DEPT_CD     DEPT_CD  ,           '
                              + '        A.YR          YR       ,           '
                              + '        A.SEQ         SEQ                  '
                              + '  FROM GEMDPICT A, GEMDPIDT B              '
                              + ' WHERE A.SUB_DOC_NO     =  :CONT_SEND_CD || :DEPT_CD1 || replicate(''-'',5-len(:DEPT_CD2)) || :YR || :SEQ  '
                              + '   AND A.PUTIN_CLS      =  B.PUTIN_CLS     '
                              + '   AND A.DEPT_CD        =  B.DEPT_CD       '
                              + '   AND A.YR             =  B.YR            '
                              + '   AND A.SEQ            =  B.SEQ           '
                              + '   AND B.ASSET_CLS      =  :ASSET_CLS      '
                              + '   AND B.MTR_CD         =  :MTR_CD         '
                              + '   AND B.MTR_SUBCD      =  :MTR_SUBCD      '
                              + '   And B.CONT_POINT_QTY <> :CONT_POINT_QTY ';

                         AdoTmp.Parameters.ParamByName ('CONT_SEND_CD').Value := CONT_SEND_CD;
                         AdoTmp.Parameters.ParamByName ('DEPT_CD1').Value := DEPT_CD;
                         AdoTmp.Parameters.ParamByName ('DEPT_CD2').Value := DEPT_CD;
                         AdoTmp.Parameters.ParamByName ('YR').Value := YR;
                         AdoTmp.Parameters.ParamByName ('SEQ').Value := SEQ;
                         AdoTmp.Parameters.ParamByName ('ASSET_CLS').Value := ASSET_CLS[liInx];
                         AdoTmp.Parameters.ParamByName ('MTR_CD').Value := MTR_CD[liInx];
                         AdoTmp.Parameters.ParamByName ('MTR_SUBCD').Value := MTR_SUBCD[liInx];
                         AdoTmp.Parameters.ParamByName ('CONT_POINT_QTY').Value := StrToFloatDef (CONT_POINT_QTY[liInx], 0);
                         AdoTmp.Open;
                         if AdoTmp.RecordCount > 0 then
                              ADoTmp.First;
                         while not AdoTmp.EOF do begin
                              with ADOQuery9 do
                              begin
                                   SQL.Clear;
                                   lsStep := '계약/납품지시공통 테이블[GEMDPIDT] 수정 ';
                                   SQL.Text := ' UPDATE GEMDPIDT       '
                                        + '   SET CONT_POINT_QTY = :CONT_POINT_QTY ' //+ CONT_POINT_QTY[liInx]
                                   + ' WHERE PUTIN_CLS      = ''' + AdoTmp.FieldByName ('PUTIN_CLS').AsString + ''''
                                        + '   AND DEPT_CD        = ''' + AdoTmp.FieldByName ('DEPT_CD').AsString + ''''
                                        + '   AND YR             = ''' + AdoTmp.FieldByName ('YR').AsString + ''''
                                        + '   AND SEQ            = ' + AdoTmp.FieldByName ('SEQ').AsString
                                        + '   AND ASSET_CLS      = ''' + ASSET_CLS[liInx] + ''''
                                        + '   AND MTR_CD         = ''' + MTR_CD[liInx] + ''''
                                        + '   AND MTR_SUBCD      = ''' + MTR_SUBCD[liInx] + '''';
                                   Parameters.ParamByName ('CONT_POINT_QTY').Value := StrToFloatDef (CONT_POINT_QTY[liInx], 0);
                                   ExecSQL;
                              end;
                              AdoTmp.Next;
                         end;
                    end;
               end;

               (*계약/납품지시공통 테이블을 물품건수 update*)//2004-09-08
               lsStep := '계약/납품지시공통 테이블[GECDCMNT] 물품건수 수정 ';
               with ADOQuery9 do
               begin
                    SQL.clear;
                    SQL.Text := ' update  GECDCMNT                                                                  '
                         + '    set   MTR_CNT            = ( select count(1)                                   '
                         + '                                   from GECDDETT A                                 '
                         + '                                  where A.CONT_SEND_CD = GECDCMNT.CONT_SEND_CD     '
                         + '                                    and A.DEPT_CD      = GECDCMNT.DEPT_CD          '
                         + '                                    and A.YR           = GECDCMNT.YR               '
                         + '                                    and A.SEQ          = GECDCMNT.SEQ           )  '
                         + '  where   CONT_SEND_CD       = rtrim(''' + CONT_SEND_CD + ''')                     '
                         + '    and   DEPT_CD            = rtrim(''' + DEPT_CD + ''')                     '
                         + '    and   YR                 = rtrim(''' + YR + ''')                     '
                         + '    and   SEQ                = ' + SEQ;
                    ExecSQL;
               end;
               //2005-01-05 납품지시시 관리부서 자체통제 예산집행액 설정
               Result := save_GCBGAGRT (CONT_SEND_CD, DEPT_CD, YR, SEQ, CONT_DTE, ID, 'U');

               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;

                    Exit;
               end;

          end;
     except
          on E: Exception do
          begin
               Result := rollback_work (ADOQuery9);
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);

               Exit;
          end;
     end;
     Result := commit_work (ADOQuery9);
     Result := 1;

end;

function ge1_t_01_021 (ROW_CNT: string;
     CONT_SEND_CD: string;
     DEPT_CD: string;
     YR: string;
     SEQ: Variant;
     vBUY_REQ_NO: Variant): LongInt;
var
     ADOQuery9: TADOQuery;
     liInx: Integer;
     lsStep: string;
     lsContDte: string;
begin
     Result := 0;

     lsStep := '';
     lsContDte := '';

     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          Result := begin_work (ADOQuery9);
          with ADOQuery9 do
          begin
               for liInx := 0 to StrToIntDef (ROW_CNT, 0) - 1 do
               begin
                    Close;
                    SQL.Clear;
                    SQL.Text := ' select str_replace(CONT_DTE,''-'',null)         '
                         + '   from GECDCMNT                                 '
                         + '  where CONT_SEND_CD  = ''' + CONT_SEND_CD + ''''
                         + '    and DEPT_CD       = ''' + DEPT_CD + ''''
                         + '    and YR            = ''' + YR + ''''
                         + '    and SEQ           = ' + SEQ[liInx];
                    Open;
                    lsContDte := Fields[0].AsString;

                    (*ez전송 여부 확인*)//2005-01-06
                    if ge1_ez_module_Storage_Check (CONT_SEND_CD, DEPT_CD, YR, SEQ[liInx], lsContDte) = 'I' then
                    begin
                         Continue; //전송된것은 skip
                    end;

                    (*삭제전 입고여부 확인*)//2005-01-06
                    Result := putin_check (CONT_SEND_CD, DEPT_CD, YR, SEQ[liInx], '');
                    if Result < 1 then
                    begin
                         if Result = 0 then // 기 입고된 내역이 있을경우 skip
                         begin
                              Continue;
                         end
                         else
                         begin //오류일경우 exit;
                              Result := rollback_work (ADOQuery9);
                              Result := 0;

                              Exit;
                         end;
                    end;

                    (*계약/납품지시 명세 삭제*)
                    Result := del_GECDDETT (CONT_SEND_CD, DEPT_CD, YR, SEQ[liInx], '');
                    if Result < 1 then
                    begin
                         Result := rollback_work (ADOQuery9);
                         Result := 0;

                         Exit;
                    end;

                    //2005-01-05 납품지시시 관리부서 자체통제 예산집행액 설정
                    Result := save_GCBGAGRT (CONT_SEND_CD, DEPT_CD, YR, SEQ, lsContDte, '', 'D');
                    if Result < 1 then
                    begin
                         Result := rollback_work (ADOQuery9);
                         Result := 0;

                         Exit;
                    end;

                    (*계약/납품지시 공통삭제*)
                    Result := del_GECDCMNT (CONT_SEND_CD, DEPT_CD, YR, SEQ[liInx]);
                    if Result < 1 then
                    begin

                         Result := rollback_work (ADOQuery9);
                         Result := 0;

                         Exit;
                    end;
               end;
          end;
     except
          on E: Exception do
          begin
               Result := rollback_work (ADOQuery9);
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);

               Exit;
          end;
     end;
     Result := commit_work (ADOQuery9);
     Result := 1;

end;

function ge1_t_01_022 (I_MGT_DEPT: string;
     ACCT_CD_F: string;
     ACCT_CD_T: string;
     CONT_DTE: string;
     CONT_EDTE: string;
     STCK_DTE: string;
     CONT_SEND_CD: string;
     DEPT_CD: string;
     YR: string;
     ID: string;
     USER_DATE: string;
     I_SLP_CLS: string;
     I_DEPT_CD: string;
     I_YR: string;
     var cnt: string;
     var sum: string;
     var SeqFrom: string;
     var SeqTo: string;
     FIS_YR: string;
     FIS_MONTH: string;
     AGRE_STEP: string;
     COST_UNT: string;
     BUD_SEQ_NO: string;
     BUD_DTE: string;
     REGDTE: string): LongInt;
var
     ADOQuery9, ADOTemp: TADOQuery;
     liInx, liRows, liMtrCnt: Integer;
     lsNextSeq, lsVendor_cd: string;
     lfSubTot, lfSumMony: Double;
     lsStep: string;
     VENDOR_CD, ASSET_CLS, MTR_CD, MTR_SUBCD, ACCT_CD, MAKER_CD, MTR_NM_KOR, SZ, CASE_UNT, CONV_QTY,
          UNT, LST_PRC, CURR_STCK_QTY, PROT_STCK, MON_AVR_USE, EXP_POINT_QTY, MONY: Variant;
begin
     Result := 0;
     liInx := 0;
     lfSubTot := 0;
     lfSumMony := 0;
     lsStep := '';

     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          ADOTemp := TADOQuery.Create (Application);
          ADOTemp.Connection := DM0.ADOConnection1;

          Result := begin_work (ADOQuery9);
          with ADOTemp do
          begin
               Close;
               SQL.Clear;
               lsStep := '물품코드정보 테이블 조회 ';
               SQL.Text := ' SELECT                                                          '
                    + '        A.VENDOR_CD                          VENDOR_CD     ,     '
                    + '        A.ASSET_CLS                          ASSET_CLS     ,     '
                    + '        A.MTR_CD                             MTR_CD        ,     '
                    + '        A.MTR_SUBCD                          MTR_SUBCD     ,     '
                    + '        A.ACCT_CD                            ACCT_CD       ,     '
                    + '        A.MAKER_CD                           MAKER_CD      ,     '
                    + '        A.EDI_NO                             EDI_NO        ,     '
                    + '        A.MTR_NM_KOR                         MTR_NM_KOR    ,     '
                    + '        A.SZ                                 SZ            ,     '
                    + '        A.CASE_UNT                           CASE_UNT      ,     '
                    + '        A.CONV_QTY                           CONV_QTY      ,     '
                    + '        A.UNT                                UNT           ,     '
                    + '        A.LST_PRC                            LST_PRC       ,     '
                    + '        C.B_M_STCK_QTY                       CURR_STCK_QTY ,     '
                    + '        ISNULL(B.PROT_STCK,0)                PROT_STCK     ,     '
                    + '        ISNULL(B.MON_AVR_USE,0)              MON_AVR_USE   ,     '
                    + '        ISNULL(Round(B.SOME_STCK*1.5,0),0)   EXP_POINT_QTY ,     '
                    + '        ISNULL(Round(A.LST_PRC*(B.SOME_STCK*1.5),0),0) MONY      '
                    + ' FROM  	GEMTCDIT A ,                                             '
                    + '         GEMDPSRT B ,                                            '
                    + '         GEMTSTDT C                                              '
                    + ' WHERE   A.ASSET_CLS     = B.ASSET_CLS                           '
                    + ' AND     A.MTR_CD        = B.MTR_CD                              '
                    + ' AND     A.MTR_SUBCD     = B.MTR_SUBCD                           '
                    + ' AND     A.ASSET_CLS     = C.ASSET_CLS                           '
                    + ' AND     A.MTR_CD        = C.MTR_CD                              '
                    + ' AND     A.MTR_SUBCD     = C.MTR_SUBCD                           '
                    + ' AND     A.BUY_REQ_YN    = ''Y''                                 '
                    + ' AND     A.PRC_CONT_YN   = ''Y''                                 '
                    + ' AND     A.MGT_CLS      <> ''Y''                                 '
                    + ' AND     A.MGT_DEPT      = :I_MGT_DEPT                           '
                    + ' AND     A.ACCT_CD Between :ACCT_CD_F and :ACCT_CD_T             '
                    + ' AND     C.DTE           = (select Max(AA.DTE)                   '
                    + ' 			                          from  GEMTSTDT AA                  '
                    + ' 		                          where  AA.ASSET_CLS  = A.ASSET_CLS  '
                    + '    			                        and  AA.MTR_CD     = A.MTR_CD     '
                    + '    			                        and  AA.MTR_SUBCD  = A.MTR_SUBCD  '
                    + ' 			                           and  AA.DTE       <= :I_STCK_DTE  '
                    + ' 			               )                                             '
                    + ' AND     A.LAST_CONT_EDTE >= :I_CONT_DTE                         '
                    + ' ORDER BY A.VENDOR_CD                                            ';

               Parameters.ParamByName ('I_MGT_DEPT').Value := I_MGT_DEPT;
               Parameters.ParamByName ('ACCT_CD_F').Value := ACCT_CD_F;
               Parameters.ParamByName ('ACCT_CD_T').Value := ACCT_CD_T;
               Parameters.ParamByName ('I_STCK_DTE').Value := STCK_DTE;
               Parameters.ParamByName ('I_CONT_DTE').Value := CONT_DTE;

               Open;
               if RecordCount < 1 then
               begin
                    Showmessage ('물품코드정보 테이블 Select ERROR');
                    Exit;
               end;
               liRows := RecordCount;
               VENDOR_CD := VarArrayCreate ([0, liRows], VarOleStr);
               ASSET_CLS := VarArrayCreate ([0, liRows], VarOleStr);
               MTR_CD := VarArrayCreate ([0, liRows], VarOleStr);
               MTR_SUBCD := VarArrayCreate ([0, liRows], VarOleStr);
               ACCT_CD := VarArrayCreate ([0, liRows], VarOleStr);
               MAKER_CD := VarArrayCreate ([0, liRows], VarOleStr);
               MTR_NM_KOR := VarArrayCreate ([0, liRows], VarOleStr);
               SZ := VarArrayCreate ([0, liRows], VarOleStr);
               CASE_UNT := VarArrayCreate ([0, liRows], VarOleStr);
               CONV_QTY := VarArrayCreate ([0, liRows], VarOleStr);
               UNT := VarArrayCreate ([0, liRows], VarOleStr);
               LST_PRC := VarArrayCreate ([0, liRows], VarOleStr);
               CURR_STCK_QTY := VarArrayCreate ([0, liRows], VarOleStr);
               PROT_STCK := VarArrayCreate ([0, liRows], VarOleStr);
               MON_AVR_USE := VarArrayCreate ([0, liRows], VarOleStr);
               EXP_POINT_QTY := VarArrayCreate ([0, liRows], VarOleStr);
               MONY := VarArrayCreate ([0, liRows], VarOleStr);

               liInx := 0;
               while not EOF do
               begin
                    VENDOR_CD[liInx] := FieldByName ('VENDOR_CD').AsString;
                    ASSET_CLS[liInx] := FieldByName ('ASSET_CLS').AsString;
                    MTR_CD[liInx] := FieldByName ('MTR_CD').AsString;
                    MTR_SUBCD[liInx] := FieldByName ('MTR_SUBCD').AsString;
                    ACCT_CD[liInx] := FieldByName ('ACCT_CD').AsString;
                    MAKER_CD[liInx] := FieldByName ('MAKER_CD').AsString;
                    MTR_NM_KOR[liInx] := FieldByName ('MTR_NM_KOR').AsString;
                    SZ[liInx] := FieldByName ('SZ').AsString;
                    CASE_UNT[liInx] := FieldByName ('CASE_UNT').AsString;
                    CONV_QTY[liInx] := FieldByName ('CONV_QTY').Value;
                    UNT[liInx] := FieldByName ('UNT').AsString;
                    LST_PRC[liInx] := FieldByName ('LST_PRC').Value;
                    CURR_STCK_QTY[liInx] := FieldByName ('CURR_STCK_QTY').Value;
                    PROT_STCK[liInx] := FieldByName ('PROT_STCK').Value;
                    MON_AVR_USE[liInx] := FieldByName ('MON_AVR_USE').Value;
                    EXP_POINT_QTY[liInx] := FieldByName ('EXP_POINT_QTY').Value;
                    MONY[liInx] := FieldByName ('MONY').Value;
                    Next;
                    Inc (liInx);
               end;
               Close;
          end;
          (*신규전표번호 생성 및 전표번호테이블 수정/생성*)
          lsNextSeq := get_nextSEQ (I_SLP_CLS, I_DEPT_CD, I_YR);
          if lsNextSeq = '0' then
          begin
               Result := rollback_work (ADOQuery9);
               Result := 0;

               Exit;
          end;

          SeqFrom := lsNextSeq; //Out 변수 값 설정
          liInx := 0;
          with ADOQuery9 do
          begin

               while True do
               begin
                    if liInx >= liRows then
                         Break;

                    (*  if (VENDOR_CD[liInx] = null) then break;  LCN삭제 *)
                    if liInx > 0 then
                    begin
                         (*신규전표번호 생성 및 전표번호테이블 수정/생성*)
                         lsNextSeq := get_nextSEQ (I_SLP_CLS, I_DEPT_CD, I_YR);
                         SeqTo := lsNextSeq; //Out 변수 값 설정
                         if lsNextSeq = '0' then
                         begin
                              Result := rollback_work (ADOQuery9);
                              Result := 0;

                              Exit;
                         end;
                    end;

                    lsVendor_cd := VENDOR_CD[liInx];
                    liMtrCnt := 0;
                    while (lsVendor_cd = VENDOR_CD[liInx]) do
                    begin
                         (*  if (VENDOR_CD[liInx] = null) then break;  LCN삭제 *)
                         if liInx >= liRows then
                              Break;
                         (*납품지시 명세 insert*)
                         Result := ins_GECDDETT (CONT_SEND_CD, DEPT_CD, YR, lsNextSEQ, ASSET_CLS[liInx], MTR_CD[liInx],
                              MTR_SUBCD[liInx],
                              CASE_UNT[liInx], CONV_QTY[liInx], ACCT_CD[liInx], EXP_POINT_QTY[liInx], LST_PRC[liInx],
                              MONY[liInx], MAKER_CD[liInx]);
                         if Result < 1 then
                         begin
                              Result := rollback_work (ADOQuery9);
                              Result := 0;

                              Exit;
                         end;
                         Inc (liMtrCnt);
                         lfSubTot := MONY[liInx] + lfSubTot;
                         Inc (liInx);

                    end;

                    (*납품지시 공통 insert*)
                    Result := ins_GECDCMNT (CONT_SEND_CD, DEPT_CD, YR, lsNextSEQ, CONT_DTE, lsVENDOR_CD, CONT_DTE,
                         CONT_EDTE, FloatToStr (lfSubTot), IntToStr (liMtrCnt), '1', '', ID, USER_DATE, '1', BUD_SEQ_NO, '');
                    //2004-07-22비고추가
                    if Result < 1 then
                    begin
                         Result := rollback_work (ADOQuery9);
                         Result := 0;

                         Exit;
                    end;

                    //2005-01-05 납품지시시 관리부서 자체통제 예산집행액 설정
                    Result := save_GCBGAGRT (CONT_SEND_CD, DEPT_CD, YR, lsNextSEQ, CONT_DTE, ID, 'I');
                    if Result < 1 then
                    begin
                         Result := rollback_work (ADOQuery9);
                         Result := 0;

                         Exit;
                    end;

                    lfSumMony := lfSumMony + lfSubTot;
                    lfSubTot := 0;

               end;
          end;
          sum := FloatToStr (lfSumMony); //Out 변수 값 설정
          cnt := IntToStr (liInx);
     except
          on E: Exception do
          begin
               Result := rollback_work (ADOQuery9);
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);

               Exit;
          end;
     end;
     Result := commit_work (ADOQuery9);
     Result := 1;

end;

function ge1_t_01_023 (BUY_CLS: string;
     DEPT_CD: string;
     YR: string;
     DTE: string;
     BUY_REQ_RSN: string;
     REG_CD: string;
     BUY_REQ_CLS: string;
     ID: string;
     USER_DATE: string;
     HOSPI: string;
     BUD_SEQNO: string): LongInt;
var
     ADOQuery9: TADOQuery;
     liInx: Integer;
     lsStep, lsNextSeq: string;
     lfSubTot: Double;
begin
     Result := 0;
     lsStep := '';

     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          Result := begin_work (ADOQuery9);
          (*신규전표번호 생성 및 전표번호테이블 수정/생성*)
          lsNextSeq := get_nextSEQ (BUY_CLS, DEPT_CD, YR);
          if lsNextSeq = '0' then
          begin
               Result := rollback_work (ADOQuery9);
               Result := 0;

               Exit;
          end;

          with ADOQuery9 do
          begin
               SQL.Clear;
               SQL.Text :=
                    ' SELECT   A.ASSET_CLS              ASSET_CLS                                                                           '
                    + '        , A.MTR_CD                 MTR_CD                                                                              '
                    + '        , A.MTR_SUBCD              MTR_SUBCD                                                                           '
                    + '        , A.ACCT_CD                ACCT_CD                                                                             '
                    + '        , A.CASE_UNT               CASE_UNT                                                                            '
                    + '        , A.CONV_QTY               CONV_QTY                                                                            '
                    + '        , A.LST_PRC                LST_PRC                                                                             '
                    + '        , A.LAST_CONT_EDTE         LAST_CONT_EDTE                                                                      '
                    + '        , A.MGT_CLS                MGT_CLS                                                                             '
                    + '        , B.B_M_STCK_QTY           CURR_STCK_QTY                                                                       '
                    + '        , (case when isnull(C.MON_AVR_USE,0)*12 = 0 then 1 else isnull(C.MON_AVR_USE,0)*12 end) AUTH_QTY                   '
                    + '        , round(A.LST_PRC*(case when isnull(C.MON_AVR_USE,0)*12=0 then 1 else isnull(C.MON_AVR_USE,0)*12 end ),0) MONY    '
                    + ' FROM    GEMTCDIT A                                                                                                        '
                    + '        ,GEMTSTDT B                                                                                                        '
                    + '        ,GEMDPSRT C                                                                                                        '
                    + ' WHERE   A.ASSET_CLS     = B.ASSET_CLS                                                                                     '
                    + '   AND   A.MTR_CD        = B.MTR_CD                                                                                        '
                    + '   AND   A.MTR_SUBCD     = B.MTR_SUBCD                                                                                     '
                    + '   AND   A.ASSET_CLS     = C.ASSET_CLS                                                                                     '
                    + '   AND   A.MTR_CD        = C.MTR_CD                                                                                        '
                    + '   AND   A.MTR_SUBCD     = C.MTR_SUBCD                                                                                     '
                    + '   AND   A.MGT_DEPT      = ''' + DEPT_CD +
                    '''                                                                            '
                    + '   AND   A.ASSET_CLS     = ''1''                                                                                           '
                    + '   AND   A.PRC_CONT_YN   = ''Y''                                                                                           '
                    + '   AND   A.BUY_REQ_YN    = ''Y''                                                                                           '
                    + '   AND   B.DTE           = (SELECT  Max(DTE)                                                                               '
                    + '                            FROM    GEMTSTDT                                                                               '
                    + '                            WHERE   ASSET_CLS   = A.ASSET_CLS                                                              '
                    + '                            AND     MTR_CD      = A.MTR_CD                                                                 '
                    + '                            AND     MTR_SUBCD   = A.MTR_SUBCD                                                              '
                    + '                            AND     DTE        <= ''' + DTE +
                    '''                                                         '
                    + '                           )                                                                                               '
                    + '   AND   datediff(day, CONVERT(datetime, ''' + DTE +
                    ''') , CONVERT(datetime, A.LAST_CONT_EDTE)) <= 93                    '
                    + '   AND   datediff(day, CONVERT(datetime, ''' + DTE +
                    ''') , CONVERT(datetime, A.LAST_CONT_EDTE)) >= 0                     ';

               Open;
               First;
               if RecordCount = 0 then
               begin
                    Showmessage ('단가계약 물품코드정보 조회자료가 없습니다.');
                    Result := 0;
                    Exit;
               end;

               lfSubTot := 0;
               liInx := 0;
               while not (EOF) do
               begin

                    Inc (liInx);
                    Result := ins_GEBRDEST (BUY_CLS, DEPT_CD, YR, lsNextSeq, IntToStr (liInx),
                         FieldByName ('ASSET_CLS').AsString,
                         FieldByName ('MTR_CD').AsString,
                         FieldByName ('MTR_SUBCD').AsString,
                         FieldByName ('CASE_UNT').AsString,
                         IntToStr (FieldByName ('CONV_QTY').AsInteger),
                         DTE,
                         FieldByName ('ACCT_CD').AsString,
                         IntToStr (FieldByName ('CURR_STCK_QTY').AsInteger),
                         IntToStr (FieldByName ('AUTH_QTY').AsInteger),
                         FloatToStr (FieldByName ('LST_PRC').AsFloat),
                         FloatToStr (FieldByName ('MONY').AsFloat),
                         FieldByName ('MGT_CLS').AsString,
                         '', '', '', '', '', '');

                    if Result < 1 then
                    begin
                         Result := rollback_work (ADOQuery9);
                         Result := 0;

                         Exit;
                    end;
                    lfSubTot := lfSubTot + FieldByName ('MONY').AsFloat;
                    Next;

               end;

               Result := ins_GEBRCMST (BUY_CLS, DEPT_CD, YR, lsNextSeq, DTE, FloatToStr (lfSubTot),
                    IntToStr (RecordCount), BUY_REQ_RSN, REG_CD, BUY_REQ_CLS,
                    ID, USER_DATE, HOSPI, BUD_SEQNO, '', '', '');
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;

                    Exit;
               end;

          end;
     except
          on E: Exception do
          begin
               Result := rollback_work (ADOQuery9);
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);

               Exit;
          end;
     end;
     Result := commit_work (ADOQuery9);
     Result := StrToInt (lsNextSeq);

end;

end.

