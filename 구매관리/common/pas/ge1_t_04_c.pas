unit ge1_t_04_c;

interface

uses SysUtils,
     Windows,
     Messages,
     Classes,
     Controls,
     Forms,
     ADODB,
     Dialogs;

//  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
//  StdCtrls, ComCtrls, ExtCtrls, Grids, DBGrids, Buttons, Mask, Db, DBCtrls,
//          ADODB,Variants;

(*거래처 테이블 수정*)
function upd_GEVNDIFT (VENDOR_NM, REG_DEPT_CD, REG_USR,
     REGDTE, VALID, BIZSNO, PRESI, ADDR, ZIPCODE, PHONE1,
     PHONE2, FAX1, FAX2, BIZ_CLS, BIZ_TYPE, EMAIL, VENDOR_CLS_CD, VENDOR_CD: string): Integer;

(*거래처 테이블 등록*)
function ins_GEVENCLT (VENDOR_CD, CHA_DTETM, VENDOR_NM, REG_DEPT_CD, REG_USR,
     REGDTE, VALID, BIZSNO, PRESI, ADDR, ZIPCODE, PHONE1,
     PHONE2, FAX1, FAX2, BIZ_CLS, BIZ_TYPE, EMAIL, VENDOR_CLS_CD: string): Integer;

(*관리부서별 거래처 테이블 등록*)
function ins_GEMDVNDT (MGT_DEPT, VENDOR_CD: string): Integer;
(*관리부서별 거래처 테이블 수정*)
function upd_GEMDVNDT (OLD_MANA_DEPT_CD, OLD_VENDOR_CD, MANA_DEPT_CD, VENDOR_CD: string): Integer;

(*관리부서별 제조회사 테이블 등록*)
function ins_GEMDMKRT (MGT_DEPT, MAKER_CD: string): Integer;
(*관리부서별 제조회사 테이블 수정*)
function upd_GEMDMKRT (OLD_MGT_DEPT, OLD_MAKER_CD, MGT_DEPT, MAKER_CD: string): Integer;

(*물품코드 테이블 등록 *)
function ins_GEMTCDIT (ASSET_CLS, MTR_CD, MTR_SUBCD,
     MGT_DEPT, ACCT_CD, MTR_FRCT_CLS, DRUG_MGT_CLS, EDI_NO, INS_CLS, FEECD, SUGA_DTE, FRM_CLS,
     DRUG_CLS, VENDOR_CD, MAKER_CD, MTR_NM_KOR, MTR_NM_ENG2, MTR_NM_ENG1, SZ, UNT, CASE_UNT, CONV_QTY,
     DCMAL_YN, LST_PRC, LST_CONT_DTE, LAST_CONT_EDTE, PRC_CONT_YN,
     BUY_REQ_YN, INP_LIST_CD, SELF_PROD_CD, PUBL_EFT, SNUH_EFT, USE_DEPT_STCK_FLG, EQUIP_MGTNO, POSI_CD,
     CHK_YN, MGT_CLS, KIND, SAVE_CLS, GAR_RAT, REQ_PERS_NO, UPDT_DTE, UPDTPS, G_CNV, PREORDER_YN, DEL_YN: string): Integer;
(*물품코드 테이블 수정 *)
function upd_GEMTCDIT (ASSET_CLS, MTR_CD, MTR_SUBCD,
     MGT_DEPT, ACCT_CD, MTR_FRCT_CLS, DRUG_MGT_CLS, EDI_NO, INS_CLS, FEECD, SUGA_DTE, FRM_CLS,
     DRUG_CLS, VENDOR_CD, MAKER_CD, MTR_NM_KOR, MTR_NM_ENG2, MTR_NM_ENG1, SZ, UNT, CASE_UNT, CONV_QTY,
     DCMAL_YN, LST_PRC, LST_CONT_DTE, LAST_CONT_EDTE, PRC_CONT_YN,
     BUY_REQ_YN, INP_LIST_CD, SELF_PROD_CD, PUBL_EFT, SNUH_EFT, USE_DEPT_STCK_FLG, EQUIP_MGTNO, POSI_CD,
     CHK_YN, MGT_CLS, KIND, SAVE_CLS, GAR_RAT, REQ_PERS_NO, UPDT_DTE, UPDTPS, G_CNV, PREORDER_YN, DEL_YN: string): Integer;

(*물품코드 이력테이블 등록 *)
function ins_GEMTRCLT (ASSET_CLS, MTR_CD, MTR_SUBCD, CHA_DTETM,
     MGT_DEPT, ACCT_CD, MTR_FRCT_CLS, DRUG_MGT_CLS, EDI_NO, INS_CLS, FEECD, SUGA_DTE, FRM_CLS,
     DRUG_CLS, VENDOR_CD, MAKER_CD, MTR_NM_KOR, MTR_NM_ENG2, MTR_NM_ENG1, SZ, UNT, CASE_UNT, CONV_QTY,
     DCMAL_YN, LST_PRC, LST_CONT_DTE, LAST_CONT_EDTE, PRC_CONT_YN,
     BUY_REQ_YN, INP_LIST_CD, SELF_PROD_CD, PUBL_EFT, SNUH_EFT, USE_DEPT_STCK_FLG, EQUIP_MGTNO, POSI_CD,
     CHK_YN, MGT_CLS, KIND, SAVE_CLS, GAR_RAT, REQ_PERS_NO, DEL_YN, DEL_DTE, UPDT_DTE, UPDTPS, G_CNV, PREORDER_YN: string): Integer;
function delGEMTINIT (aINIT_YM: string;
     aMGT_DEPT: string;
     aASSET_CLS: string;
     aMTR_CD: string;
     aMTR_SUBCD: string): Integer;

(*자산관리부 재고원장테이블을 생성*)
function ins_GEMDPSRT (ASSET_CLS, MTR_CD, MTR_SUBCD, CURR_STCK_QTY, PRC, CURR_STCK_MONY,
     FST_PUTIN_DTE, FST_TOUT_DTE, MON_AVR_USE, PROT_STCK, SOME_STCK, AVAIL_STCK, FIR_STCK_QTY,
     USE_UNT, USE_CONV_QTY: string): Integer;

(*자산관리부 재고원장테이블을 수정*)
function upd_GEMDPSRT (
     //2005-01-26 CURR_STCK_QTY, PRC, CURR_STCK_MONY, MON_AVR_USE,
     PROT_STCK, SOME_STCK,
     //2005-01-26 AVAIL_STCK, FIR_STCK_QTY,
     USE_UNT, USE_CONV_QTY, ASSET_CLS, MTR_CD, MTR_SUBCD: string): Integer;

(*자산관리부재고원장 테이블  delete*)
function del_GEMDPSRT (ASSET_CLS, MTR_CD, MTR_SUBCD: string): Integer;
(*이동평균단가 테이블 delete*)
function del_GEMAVPRT (ASSET_CLS, MTR_CD, MTR_SUBCD: string): Integer;
(*자산괸리부 일통계 테이블 delete*)
function del_GEMTSTDT (ASSET_CLS, MTR_CD, MTR_SUBCD: string): Integer;

(*약품선정회사 테이블등록*)
function ins_GEDRGCPT (ASSET_CLS, MTR_CD, MTR_SUBCD, MAKER_CD, CHO_DTE, CHO_YN, CHO_RANK: string): Integer;
(*약품선정회사 테이블수정*)
function upd_GEDRGCPT (CHO_DTE, CHO_YN, CHO_RANK, ASSET_CLS, MTR_CD, MTR_SUBCD, MAKER_CD: string): Integer;

function ge1_t_04_060 (ASSET_CLS: string;
     MTR_CD: string;
     MTR_SUBCD: string;
     CHA_DTETM: string;
     MGT_DEPT: string;
     ACCT_CD: string;
     MTR_FRCT_CLS: string;
     DRUG_MGT_CLS: string;
     EDI_NO: string;
     INS_CLS: string;
     FEECD: string;
     SUGA_DTE: string;
     FRM_CLS: string;
     DRUG_CLS: string;
     VENDOR_CD: string;
     MAKER_CD: string;
     MTR_NM_KOR: string;
     MTR_NM_ENG2: string;
     MTR_NM_ENG1: string;
     SZ: string;
     UNT: string;
     USE_UNT: string;
     CASE_UNT: string;
     CONV_QTY: string;
     USE_CONV_QTY: string;
     DCMAL_YN: string;
     LST_PRC: string;
     LST_CONT_DTE: string;
     LAST_CONT_EDTE: string;
     PRC_CONT_YN: string;
     BUY_REQ_YN: string;
     INP_LIST_CD: string;
     SELF_PROD_CD: string;
     PUBL_EFT: string;
     SNUH_EFT: string;
     USE_DEPT_STCK_FLG: string;
     POSI_CD: string;
     CHK_YN: string;
     SAVE_CLS: string;
     REQ_PERS_NO: string;
     UPDT_DTE: string;
     UPDTPS: string;
     PROT_STCK: string;
     SOME_STCK: string;
     MAKER_COUNT: string;
     CHO_RANK: Variant;
     MAKER_CHO: Variant;
     StateFlag: Variant;
     PREORDER_YN: string;
     DEL_YN: string): LongInt;
function ge1_t_04_062 (ASSET_CLS: string;
     MTR_CD: string;
     MTR_SUBCD: string;
     CHA_DTETM: string;
     MGT_DEPT: string;
     ACCT_CD: string;
     MTR_FRCT_CLS: string;
     DRUG_MGT_CLS: string;
     EDI_NO: string;
     INS_CLS: string;
     FEECD: string;
     SUGA_DTE: string;
     FRM_CLS: string;
     DRUG_CLS: string;
     VENDOR_CD: string;
     MAKER_CD: string;
     MTR_NM_KOR: string;
     MTR_NM_ENG2: string;
     MTR_NM_ENG1: string;
     SZ: string;
     UNT: string;
     CASE_UNT: string;
     CONV_QTY: string;
     DCMAL_YN: string;
     LST_PRC: string;
     LST_CONT_DTE: string;
     LAST_CONT_EDTE: string;
     PRC_CONT_YN: string;
     BUY_REQ_YN: string;
     INP_LIST_CD: string;
     SELF_PROD_CD: string;
     PUBL_EFT: string;
     SNUH_EFT: string;
     USE_DEPT_STCK_FLG: string;
     POSI_CD: string;
     CHK_YN: string;
     SAVE_CLS: string;
     REQ_PERS_NO: string;
     DEL_YN: string;
     DEL_DTE: string;
     UPDT_DTE: string;
     UPDTPS: string;
     PROT_STCK: string;
     SOME_STCK: string;
     MAKER_COUNT: string;
     CHO_RANK: Variant;
     MAKER_CHO: Variant;
     StateFlag: Variant;
     PREORDER_YN: string): LongInt;
function ge1_t_04_064 (VENDOR_CD: string;
     CHA_DTETM: string;
     VENDOR_NM: string;
     REG_DEPT_CD: string;
     REG_USR: string;
     REGDTE: string;
     VALID: string;
     BIZSNO: string;
     PRESI: string;
     ADDR: string;
     ZIPCODE: string;
     PHONE1: string;
     PHONE2: string;
     FAX1: string;
     FAX2: string;
     BIZ_CLS: string;
     BIZ_TYPE: string;
     EMAIL: string;
     VENDOR_CLS_CD: string;
     MGT_DEPT_COUNT: string;
     MGT_DEPT: Variant;
     OLD_MGT_DEPT: Variant;
     StateFlag: Variant): LongInt;
function ge1_t_04_066 (VENDOR_CD: string;
     CHA_DTETM: string;
     VENDOR_NM: string;
     REG_DEPT_CD: string;
     REG_USR: string;
     REGDTE: string;
     VALID: string;
     BIZSNO: string;
     PRESI: string;
     ADDR: string;
     ZIPCODE: string;
     PHONE1: string;
     PHONE2: string;
     FAX1: string;
     FAX2: string;
     BIZ_CLS: string;
     BIZ_TYPE: string;
     EMAIL: string;
     VENDOR_CLS_CD: string;
     MGT_DEPT_COUNT: string;
     MGT_DEPT: Variant;
     StateFlag: Variant): LongInt;
function ge1_t_04_068 (MAKER_CD: string;
     MAKER_NM: string;
     NAT_YN: string;
     BIZNO: string;
     PRESI: string;
     ADDR: string;
     ZIPCODE: string;
     PHONE1: string;
     PHONE2: string;
     FAX1: string;
     FAX2: string;
     BIZ_CLS: string;
     BIZ_TYPE: string;
     EMAIL: string;
     ID: string;
     USER_DATE: string;
     MGT_DEPT_COUNT: string;
     MGT_DEPT: Variant;
     OLD_MGT_DEPT: Variant;
     StateFlag: Variant): LongInt;
function ge1_t_04_057 (ASSET_CLS: string;
     MTR_CD: string;
     MTR_SUBCD: string;
     CHA_DTETM: string;
     MGT_DEPT: string;
     ACCT_CD: string;
     MTR_FRCT_CLS: string;
     EDI_NO: string;
     INS_CLS: string;
     FEECD: string;
     SUGA_DTE: string;
     VENDOR_CD: string;
     MAKER_CD: string;
     MTR_NM_KOR: string;
     MTR_NM_ENG2: string;
     MTR_NM_ENG1: string;
     SZ: string;
     UNT: string;
     CASE_UNT: string;
     CONV_QTY: string;
     DCMAL_YN: string;
     LST_PRC: string;
     LST_CONT_DTE: string;
     LAST_CONT_EDTE: string;
     PRC_CONT_YN: string;
     BUY_REQ_YN: string;
     INP_LIST_CD: string;
     SELF_PROD_CD: string;
     USE_DEPT_STCK_FLG: string;
     EQUIP_MGTNO: string;
     POSI_CD: string;
     CHK_YN: string;
     MGT_CLS: string;
     SAVE_CLS: string;
     GAR_RAT: string;
     REQ_PERS_NO: string;
     UPDT_DTE: string;
     UPDTPS: string;
     PROT_STCK: string;
     SOME_STCK: string;
     KIND: string;
     G_CNV: string;
     USE_UNT: string;
     USE_CONV_QTY: string;
     DEL_YN: string): LongInt;
function ge1_t_04_059 (ASSET_CLS: string;
     MTR_CD: string;
     MTR_SUBCD: string;
     CHA_DTETM: string;
     MGT_DEPT: string;
     ACCT_CD: string;
     MTR_FRCT_CLS: string;
     EDI_NO: string;
     INS_CLS: string;
     FEECD: string;
     SUGA_DTE: string;
     VENDOR_CD: string;
     MAKER_CD: string;
     MTR_NM_KOR: string;
     MTR_NM_ENG2: string;
     MTR_NM_ENG1: string;
     SZ: string;
     UNT: string;
     CASE_UNT: string;
     CONV_QTY: string;
     DCMAL_YN: string;
     LST_PRC: string;
     LST_CONT_DTE: string;
     LAST_CONT_EDTE: string;
     PRC_CONT_YN: string;
     BUY_REQ_YN: string;
     INP_LIST_CD: string;
     SELF_PROD_CD: string;
     USE_DEPT_STCK_FLG: string;
     EQUIP_MGTNO: string;
     POSI_CD: string;
     CHK_YN: string;
     MGT_CLS: string;
     SAVE_CLS: string;
     GAR_RAT: string;
     REQ_PERS_NO: string;
     DEL_YN: string;
     DEL_DTE: string;
     UPDT_DTE: string;
     UPDTPS: string;
     PROT_STCK: string;
     SOME_STCK: string;
     KIND: string;
     G_CNV: string): LongInt;
function ge1_t_04_061 (ASSET_CLS: string;
     MTR_CD: string;
     MTR_SUBCD: string;
     CHA_DTETM: string;
     MGT_DEPT: string;
     ACCT_CD: string;
     MTR_FRCT_CLS: string;
     DRUG_MGT_CLS: string;
     EDI_NO: string;
     INS_CLS: string;
     FEECD: string;
     SUGA_DTE: string;
     FRM_CLS: string;
     DRUG_CLS: string;
     VENDOR_CD: string;
     MAKER_CD: string;
     MTR_NM_KOR: string;
     MTR_NM_ENG2: string;
     MTR_NM_ENG1: string;
     SZ: string;
     UNT: string;
     USE_UNT: string;
     CASE_UNT: string;
     CONV_QTY: string;
     USE_CONV_QTY: string;
     DCMAL_YN: string;
     LST_PRC: string;
     LST_CONT_DTE: string;
     LAST_CONT_EDTE: string;
     PRC_CONT_YN: string;
     BUY_REQ_YN: string;
     INP_LIST_CD: string;
     SELF_PROD_CD: string;
     PUBL_EFT: string;
     SNUH_EFT: string;
     USE_DEPT_STCK_FLG: string;
     POSI_CD: string;
     CHK_YN: string;
     SAVE_CLS: string;
     REQ_PERS_NO: string;
     UPDT_DTE: string;
     UPDTPS: string;
     PROT_STCK: string;
     SOME_STCK: string;
     MAKER_COUNT: string;
     CHO_RANK: Variant;
     MAKER_CHO: Variant;
     StateFlag: Variant;
     PREORDER_YN: string;
     DEL_YN: string): LongInt;
function ge1_t_04_063 (VENDOR_CD: string;
     CHA_DTETM: string;
     VENDOR_NM: string;
     REG_DEPT_CD: string;
     REG_USR: string;
     REGDTE: string;
     VALID: string;
     BIZSNO: string;
     PRESI: string;
     ADDR: string;
     ZIPCODE: string;
     PHONE1: string;
     PHONE2: string;
     FAX1: string;
     FAX2: string;
     BIZ_CLS: string;
     BIZ_TYPE: string;
     EMAIL: string;
     VENDOR_CLS_CD: string;
     MGT_DEPT_COUNT: string;
     MGT_DEPT: Variant;
     OLD_MGT_DEPT: Variant;
     StateFlag: Variant): LongInt;
function ge1_t_04_065 (VENDOR_CD: string;
     CHA_DTETM: string;
     VENDOR_NM: string;
     REG_DEPT_CD: string;
     REG_USR: string;
     REGDTE: string;
     VALID: string;
     BIZSNO: string;
     PRESI: string;
     ADDR: string;
     ZIPCODE: string;
     PHONE1: string;
     PHONE2: string;
     FAX1: string;
     FAX2: string;
     BIZ_CLS: string;
     BIZ_TYPE: string;
     EMAIL: string;
     VENDOR_CLS_CD: string;
     MGT_DEPT_COUNT: string;
     MGT_DEPT: Variant;
     StateFlag: Variant): LongInt;
function ge1_t_04_067 (MAKER_CD: string;
     MAKER_NM: string;
     NAT_YN: string;
     BIZNO: string;
     PRESI: string;
     ADDR: string;
     ZIPCODE: string;
     PHONE1: string;
     PHONE2: string;
     FAX1: string;
     FAX2: string;
     BIZ_CLS: string;
     BIZ_TYPE: string;
     EMAIL: string;
     ID: string;
     USER_DATE: string;
     MGT_DEPT_COUNT: string;
     MGT_DEPT: Variant;
     OLD_MGT_DEPT: Variant;
     StateFlag: Variant): LongInt;
function ge1_t_04_069 (MAKER_CD: string;
     MAKER_NM: string;
     NAT_YN: string;
     BIZNO: string;
     PRESI: string;
     ADDR: string;
     ZIPCODE: string;
     PHONE1: string;
     PHONE2: string;
     FAX1: string;
     FAX2: string;
     BIZ_CLS: string;
     BIZ_TYPE: string;
     EMAIL: string;
     ID: string;
     USER_DATE: string;
     MGT_DEPT_COUNT: string;
     MGT_DEPT: Variant;
     StateFlag: Variant): LongInt;
function ge1_t_04_058 (ASSET_CLS: string;
     MTR_CD: string;
     MTR_SUBCD: string;
     CHA_DTETM: string;
     MGT_DEPT: string;
     ACCT_CD: string;
     MTR_FRCT_CLS: string;
     EDI_NO: string;
     INS_CLS: string;
     FEECD: string;
     SUGA_DTE: string;
     VENDOR_CD: string;
     MAKER_CD: string;
     MTR_NM_KOR: string;
     MTR_NM_ENG2: string;
     MTR_NM_ENG1: string;
     SZ: string;
     UNT: string;
     CASE_UNT: string;
     CONV_QTY: string;
     DCMAL_YN: string;
     LST_PRC: string;
     LST_CONT_DTE: string;
     LAST_CONT_EDTE: string;
     PRC_CONT_YN: string;
     BUY_REQ_YN: string;
     INP_LIST_CD: string;
     SELF_PROD_CD: string;
     USE_DEPT_STCK_FLG: string;
     EQUIP_MGTNO: string;
     POSI_CD: string;
     CHK_YN: string;
     MGT_CLS: string;
     SAVE_CLS: string;
     GAR_RAT: string;
     REQ_PERS_NO: string;
     UPDT_DTE: string;
     UPDTPS: string;
     PROT_STCK: string;
     SOME_STCK: string;
     KIND: string;
     G_CNV: string;
     USE_UNT: string;
     USE_CONV_QTY: string;
     DEL_YN: string): LongInt;

implementation

uses DBT0,
     GECommon,
     ge1_ez_module;

(*거래처 테이블 수정*)

function upd_GEVNDIFT (VENDOR_NM, REG_DEPT_CD, REG_USR,
     REGDTE, VALID, BIZSNO, PRESI, ADDR, ZIPCODE, PHONE1,
     PHONE2, FAX1, FAX2, BIZ_CLS, BIZ_TYPE, EMAIL, VENDOR_CLS_CD, VENDOR_CD: string): Integer;
var
     ADOQuery9: TADOQuery;
     lsStep: string;
begin
     Result := 0;
     lsStep := '0';
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               Close;
               SQL.Clear;
               lsStep := '거래처 테이블[GEVNDIFT] 수정 ';
               SQL.Text := ' update GEVNDIFT              '
                    + '  set                         '
                    + '       VENDOR_NM            = rtrim(''' + VENDOR_NM + ''') '
                    + '     ,  REG_DEPT_CD         = rtrim(''' + REG_DEPT_CD + ''') '
                    + '     ,  REG_USR             = rtrim(''' + REG_USR + ''') '
                    + '     ,  REGDTE              = rtrim(''' + REGDTE + ''') '
                    + '     ,  VALID               = rtrim(''' + VALID + ''') '
                    + '     ,  BIZSNO              = rtrim(''' + BIZSNO + ''') '
                    + '     ,  PRESI               = rtrim(''' + PRESI + ''') '
                    + '     ,  ADDR                = rtrim(''' + ADDR + ''') '
                    + '     ,  ZIPCODE             = rtrim(''' + ZIPCODE + ''') '
                    + '     ,  PHONE1              = rtrim(''' + PHONE1 + ''') '
                    + '     ,  PHONE2              = rtrim(''' + PHONE2 + ''') '
                    + '     ,  FAX1                = rtrim(''' + FAX1 + ''') '
                    + '     ,  FAX2                = rtrim(''' + FAX2 + ''') '
                    + '     ,  BIZ_CLS             = rtrim(''' + BIZ_CLS + ''') '
                    + '     ,  BIZ_TYPE            = rtrim(''' + BIZ_TYPE + ''') '
                    + '     ,  EMAIL               = rtrim(''' + EMAIL + ''') '
                    + '     ,  VENDOR_CLS_CD       = rtrim(''' + VENDOR_CLS_CD + ''') '
                    + '  where                       '
                    + '       VENDOR_CD           =  rtrim(''' + VENDOR_CD + ''') ';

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

(*거래처 테이블 등록*)

function ins_GEVENCLT (VENDOR_CD, CHA_DTETM, VENDOR_NM, REG_DEPT_CD, REG_USR,
     REGDTE, VALID, BIZSNO, PRESI, ADDR, ZIPCODE, PHONE1,
     PHONE2, FAX1, FAX2, BIZ_CLS, BIZ_TYPE, EMAIL, VENDOR_CLS_CD: string): Integer;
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
               lsStep := '거래처 테이블[GEVENCLT] 등록 ';
               SQL.Text := 'insert into GEVENCLT(  VENDOR_CD       '
                    + '                     , CHA_DTETM       '
                    + '                     , VENDOR_NM       '
                    + '                     , REG_DEPT_CD     '
                    + '                     , REG_USR         '
                    + '                     , REGDTE          '
                    + '                     , VALID           '
                    + '                     , BIZSNO          '
                    + '                     , PRESI           '
                    + '                     , ADDR            '
                    + '                     , ZIPCODE         '
                    + '                     , PHONE1          '
                    + '                     , PHONE2          '
                    + '                     , FAX1            '
                    + '                     , FAX2            '
                    + '                     , BIZ_CLS         '
                    + '                     , BIZ_TYPE        '
                    + '                     , EMAIL           '
                    + '                     , VENDOR_CLS_CD   '
                    + '		             )                       '
                    + '            values(                    '
                    + '                     rtrim(''' + VENDOR_CD + ''')'
                    + '                   , CONVERT(DATETIME,' + '''' + CHA_DTETM + ''')  '
                    + '                   , rtrim(''' + VENDOR_NM + ''')'
                    + '                   , rtrim(''' + REG_DEPT_CD + ''')'
                    + '                   , rtrim(''' + REG_USR + ''')'
                    + '                   , rtrim(''' + REGDTE + ''')'
                    + '                   , rtrim(''' + VALID + ''')'
                    + '                   , rtrim(''' + BIZSNO + ''')'
                    + '                   , rtrim(''' + PRESI + ''')'
                    + '                   , rtrim(''' + ADDR + ''')'
                    + '                   , rtrim(''' + ZIPCODE + ''')'
                    + '                   , rtrim(''' + PHONE1 + ''')'
                    + '                   , rtrim(''' + PHONE2 + ''')'
                    + '                   , rtrim(''' + FAX1 + ''')'
                    + '                   , rtrim(''' + FAX2 + ''')'
                    + '                   , rtrim(''' + BIZ_CLS + ''')'
                    + '                   , rtrim(''' + BIZ_TYPE + ''')'
                    + '                   , rtrim(''' + EMAIL + ''')'
                    + '                   , rtrim(''' + VENDOR_CLS_CD + ''')'
                    + '                  )';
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

function ins_GEMDVNDT (MGT_DEPT, VENDOR_CD: string): Integer;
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
               lsStep := '관리부서별 거래처 테이블[GEMDVNDT] 등록 ';
               SQL.Text := ' insert into GEMDVNDT(MANA_DEPT_CD        '
                    + '                     ,VENDOR_CD           '
                    + '                   )                      '
                    + '             values(                      '
                    + '                 rtrim(''' + MGT_DEPT + ''')  '
                    + '                ,rtrim(''' + VENDOR_CD + ''')  '
                    + '                   )';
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

function upd_GEMDVNDT (OLD_MANA_DEPT_CD, OLD_VENDOR_CD, MANA_DEPT_CD, VENDOR_CD: string): Integer;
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
               lsStep := '관리부서별 거래처 테이블[GEMDVNDT] 수정 ';
               SQL.Text := ' update GEMDVNDT      '
                    + '    set MANA_DEPT_CD= rtrim(''' + MANA_DEPT_CD + ''') '
                    + '      , VENDOR_CD   = rtrim(''' + VENDOR_CD + ''') '
                    + '  where               '
                    + '        MANA_DEPT_CD= rtrim(''' + OLD_MANA_DEPT_CD + ''') '
                    + '    and VENDOR_CD   = rtrim(''' + OLD_VENDOR_CD + ''') ';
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

function ins_GEMDMKRT (MGT_DEPT, MAKER_CD: string): Integer;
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
               lsStep := '관리부서별 제조회사[GEMDMKRT] 등록 ';
               SQL.Text := ' insert into GEMDMKRT(MGT_DEPT_CD,MAKER_CD) '
                    + '             values(                      '
                    + '                  rtrim(''' + MGT_DEPT + ''')  '
                    + '                , rtrim(''' + MAKER_CD + ''')  '
                    + '                   )';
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
(*관리부서별 제조회사 테이블 수정*)

function upd_GEMDMKRT (OLD_MGT_DEPT, OLD_MAKER_CD, MGT_DEPT, MAKER_CD: string): Integer;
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
               lsStep := '관리부서별 제조회사 테이블[GEMDMKRT] 수정 ';
               SQL.Text := ' update GEMDMKRT      '
                    + '    set MGT_DEPT_CD = rtrim(''' + MGT_DEPT + ''') '
                    + '      , MAKER_CD    = rtrim(''' + MAKER_CD + ''') '
                    + '  where MGT_DEPT_CD = rtrim(''' + OLD_MGT_DEPT + ''') '
                    + '    and MAKER_CD    = rtrim(''' + OLD_MAKER_CD + ''') ';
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

function ins_GEMTCDIT (ASSET_CLS, MTR_CD, MTR_SUBCD,
     MGT_DEPT, ACCT_CD, MTR_FRCT_CLS, DRUG_MGT_CLS, EDI_NO, INS_CLS, FEECD, SUGA_DTE, FRM_CLS,
     DRUG_CLS, VENDOR_CD, MAKER_CD, MTR_NM_KOR, MTR_NM_ENG2, MTR_NM_ENG1, SZ, UNT, CASE_UNT, CONV_QTY,
     DCMAL_YN, LST_PRC, LST_CONT_DTE, LAST_CONT_EDTE, PRC_CONT_YN,
     BUY_REQ_YN, INP_LIST_CD, SELF_PROD_CD, PUBL_EFT, SNUH_EFT, USE_DEPT_STCK_FLG, EQUIP_MGTNO, POSI_CD,
     CHK_YN, MGT_CLS, KIND, SAVE_CLS, GAR_RAT, REQ_PERS_NO, UPDT_DTE, UPDTPS, G_CNV, PREORDER_YN, DEL_YN: string): Integer;
var
     ADOQuery9: TADOQuery;
     lsStep: string;
     lsDEL_DTE: string;
begin
     Result := 0;
     lsStep := '';
     lsDEL_DTE := '';

     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               Close;
               SQL.Clear;
               if MGT_CLS = '' then
                    MGT_CLS := 'N';
               if DEL_YN = 'Y' then
                    lsDEL_DTE := FormatDateTime ('YYYY-MM-DD', Date);
               lsStep := '물품코드 테이블[GEMTCDIT] 등록 ';
               SQL.Text := ' insert into GEMTCDIT( ASSET_CLS             , '
                    + '                       MTR_CD                , '
                    + '                       MTR_SUBCD             , '
                    + '                       MGT_DEPT              , '
                    + '                       ACCT_CD               , '
                    + '                       MTR_FRCT_CLS          , '
                    + '                       DRUG_MGT_CLS          , '
                    + '                       EDI_NO                , '
                    + '                       INS_CLS               , '
                    + '                       FEECD                 , '
                    + '                       SUGA_DTE              , '
                    + '                       FRM_CLS               , '
                    + '                       DRUG_CLS              , '
                    + '                       VENDOR_CD             , '
                    + '                       MAKER_CD              , '
                    + '                       MTR_NM_KOR            , '
                    + '                       MTR_NM_ENG2           , '
                    + '                       MTR_NM_ENG1           , '
                    + '                       SZ                    , '
                    + '                       UNT                   , '
                    + '                       CASE_UNT              , '
                    + '                       CONV_QTY              , '
                    + '                       DCMAL_YN              , '
                    + '                       LST_PRC               , '
                    + '                       LST_CONT_DTE          , '
                    + '                       LAST_CONT_EDTE        , '
                    + '                       PRC_CONT_YN           , '
                    + '                       BUY_REQ_YN            , '
                    + '                       INP_LIST_CD           , '
                    + '                       SELF_PROD_CD          , '
                    + '                       PUBL_EFT              , '
                    + '                       SNUH_EFT              , '
                    + '                       USE_DEPT_STCK_FLG     , '
                    + '                       EQUIP_MGTNO           , '
                    + '                       POSI_CD               , '
                    + '                       CHK_YN                , '
                    + '                       MGT_CLS               , '
                    + '                       KIND                  , '
                    + '                       SAVE_CLS              , '
                    + '                       GAR_RAT               , '
                    + '                       REQ_PERS_NO           , '
                    + '                       UPDT_DTE              , '
                    + '                       UPDTPS                , '
                    + '                       G_CNV                 , '
                    + '                       DEL_YN                , '
                    + '                       DEL_DTE               , '
                    + '                       PREORDER_YN             '
                    + '                  )                            '
                    + '          values (   rtrim(''' + ASSET_CLS + ''')'
                    + '                   , rtrim(''' + MTR_CD + ''')'
                    + '                   , rtrim(''' + MTR_SUBCD + ''')'
                    + '                   , rtrim(''' + MGT_DEPT + ''')'
                    + '                   , rtrim(''' + ACCT_CD + ''')'
                    + '                   , rtrim(''' + MTR_FRCT_CLS + ''')'
                    + '                   , rtrim(''' + DRUG_MGT_CLS + ''')'
                    + '                   , rtrim(''' + EDI_NO + ''')'
                    + '                   , rtrim(''' + INS_CLS + ''')'
                    + '                   , rtrim(''' + FEECD + ''')'
                    + '                   , rtrim(''' + SUGA_DTE + ''')'
                    + '                   , rtrim(''' + FRM_CLS + ''')'
                    + '                   , rtrim(''' + DRUG_CLS + ''')'
                    + '                   , rtrim(''' + VENDOR_CD + ''')'
                    + '                   , rtrim(''' + MAKER_CD + ''')'
                    + '                   , rtrim(''' + MTR_NM_KOR + ''')'
                    + '                   , rtrim(''' + MTR_NM_ENG2 + ''')'
                    + '                   , rtrim(''' + MTR_NM_ENG1 + ''')'
                    + '                   , rtrim(''' + SZ + ''')'
                    + '                   , rtrim(''' + UNT + ''')'
                    + '                   , rtrim(''' + CASE_UNT + ''')'
                    + '                   , ' + CONV_QTY
                    + '                   , rtrim(''' + DCMAL_YN + ''')'
                    + '                   , ' + LST_PRC
                    + '                   , rtrim(''' + LST_CONT_DTE + ''')'
                    + '                   , rtrim(''' + LAST_CONT_EDTE + ''')'
                    + '                   , rtrim(''' + PRC_CONT_YN + ''')'
                    + '                   , rtrim(''' + BUY_REQ_YN + ''')'
                    + '                   , rtrim(''' + INP_LIST_CD + ''')'
                    + '                   , rtrim(''' + SELF_PROD_CD + ''')'
                    + '                   , rtrim(''' + PUBL_EFT + ''')'
                    + '                   , rtrim(''' + SNUH_EFT + ''')'
                    + '                   , rtrim(''' + USE_DEPT_STCK_FLG + ''')'
                    + '                   , rtrim(''' + EQUIP_MGTNO + ''')'
                    + '                   , rtrim(''' + POSI_CD + ''')'
                    + '                   , rtrim(''' + CHK_YN + ''')'
                    + '                   , rtrim(''' + MGT_CLS + ''')'
                    + '                   , rtrim(''' + KIND + ''')'
                    + '                   , rtrim(''' + SAVE_CLS + ''')'
                    + '                   , ' + GAR_RAT
                    + '                   , rtrim(''' + REQ_PERS_NO + ''')'
                    + '                   , rtrim(''' + UPDT_DTE + ''')'
                    + '                   , rtrim(''' + UPDTPS + ''')'
                    + '                   , ' + G_CNV
                    + '                   , rtrim(''' + DEL_YN + ''')'
                    + '                   , rtrim(''' + lsDEL_DTE + ''')'
                    + '                   , rtrim(''' + PREORDER_YN + ''')'
                    + ')';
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

function upd_GEMTCDIT (ASSET_CLS, MTR_CD, MTR_SUBCD,
     MGT_DEPT, ACCT_CD, MTR_FRCT_CLS, DRUG_MGT_CLS, EDI_NO, INS_CLS, FEECD, SUGA_DTE, FRM_CLS,
     DRUG_CLS, VENDOR_CD, MAKER_CD, MTR_NM_KOR, MTR_NM_ENG2, MTR_NM_ENG1, SZ, UNT, CASE_UNT, CONV_QTY,
     DCMAL_YN, LST_PRC, LST_CONT_DTE, LAST_CONT_EDTE, PRC_CONT_YN,
     BUY_REQ_YN, INP_LIST_CD, SELF_PROD_CD, PUBL_EFT, SNUH_EFT, USE_DEPT_STCK_FLG, EQUIP_MGTNO, POSI_CD,
     CHK_YN, MGT_CLS, KIND, SAVE_CLS, GAR_RAT, REQ_PERS_NO, UPDT_DTE, UPDTPS, G_CNV, PREORDER_YN, DEL_YN: string): Integer;
var
     ADOQuery9: TADOQuery;
     lsStep: string;
     lsDEL_DTE: string;
begin
     Result := 0;
     lsStep := '';
     lsDEL_DTE := '';
     if DEL_YN = 'Y' then
          lsDEL_DTE := FormatDateTime ('YYYY-MM-DD', Date);
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               Close;
               if MGT_CLS = '' then
                    MGT_CLS := 'N';
               SQL.Clear;
               lsStep := '물품코드정보테이블[GEMTCDIT] 수정  ';

               SQL.Text := ' update GEMTCDIT                                       '
                    + '   set   MGT_DEPT           = rtrim(''' + MGT_DEPT + ''') '
                    + '       , ACCT_CD            = rtrim(''' + ACCT_CD + ''') '
                    + '       , MTR_FRCT_CLS       = rtrim(''' + MTR_FRCT_CLS + ''') '
                    + '       , DRUG_MGT_CLS       = rtrim(''' + DRUG_MGT_CLS + ''') '
                    + '       , EDI_NO             = rtrim(''' + EDI_NO + ''') '
                    + '       , INS_CLS            = rtrim(''' + INS_CLS + ''') '
                    + '       , FEECD              = rtrim(''' + FEECD + ''') '
                    + '       , SUGA_DTE           = rtrim(''' + SUGA_DTE + ''') '
                    + '       , FRM_CLS            = rtrim(''' + FRM_CLS + ''') '
                    + '       , DRUG_CLS           = rtrim(''' + DRUG_CLS + ''') '
                    + '       , VENDOR_CD          = rtrim(''' + VENDOR_CD + ''') '
                    + '       , MAKER_CD           = rtrim(''' + MAKER_CD + ''') '
                    + '       , MTR_NM_KOR         = rtrim(''' + MTR_NM_KOR + ''') '
                    + '       , MTR_NM_ENG2        = rtrim(''' + MTR_NM_ENG2 + ''') '
                    + '       , MTR_NM_ENG1        = rtrim(''' + MTR_NM_ENG1 + ''') '
                    + '       , SZ                 = rtrim(''' + SZ + ''') '
                    + '       , UNT                = rtrim(''' + UNT + ''') '
                    + '       , CASE_UNT           = rtrim(''' + CASE_UNT + ''') '
                    + '       , CONV_QTY           = ' + CONV_QTY
                    + '       , DCMAL_YN           = rtrim(''' + DCMAL_YN + ''') '
                    + '       , LST_PRC            = ' + LST_PRC
                    + '       , LST_CONT_DTE       = rtrim(''' + LST_CONT_DTE + ''') '
                    + '       , LAST_CONT_EDTE     = rtrim(''' + LAST_CONT_EDTE + ''') '
                    + '       , PRC_CONT_YN        = rtrim(''' + PRC_CONT_YN + ''') '
                    + '       , BUY_REQ_YN         = rtrim(''' + BUY_REQ_YN + ''') '
                    + '       , INP_LIST_CD        = rtrim(''' + INP_LIST_CD + ''') '
                    + '       , SELF_PROD_CD       = rtrim(''' + SELF_PROD_CD + ''') '
                    + '       , PUBL_EFT           = rtrim(''' + PUBL_EFT + ''') '
                    + '       , SNUH_EFT           = rtrim(''' + SNUH_EFT + ''') '
                    + '       , USE_DEPT_STCK_FLG  = rtrim(''' + USE_DEPT_STCK_FLG + ''') '
                    + '       , EQUIP_MGTNO        = rtrim(''' + EQUIP_MGTNO + ''') '
                    + '       , POSI_CD            = rtrim(''' + POSI_CD + ''') '
                    + '       , CHK_YN             = rtrim(''' + CHK_YN + ''') '
                    + '       , MGT_CLS            = rtrim(''' + MGT_CLS + ''') '
                    + '       , KIND               = rtrim(''' + KIND + ''') '
                    + '       , SAVE_CLS           = rtrim(''' + SAVE_CLS + ''') '
                    + '       , GAR_RAT            = ' + GAR_RAT
                    + '       , REQ_PERS_NO        = rtrim(''' + REQ_PERS_NO + ''') '
                    + '       , UPDT_DTE           = rtrim(''' + UPDT_DTE + ''') '
                    + '       , UPDTPS             = rtrim(''' + UPDTPS + ''') '
                    + '       , G_CNV              = ' + G_CNV
                    + '       , PREORDER_YN        = rtrim(''' + PREORDER_YN + ''') '
                    + '       , DEL_YN             = rtrim(''' + DEL_YN + ''') ';

               if DEL_YN <> 'Y' then
                    SQL.Text := SQL.Text
                         + '       , DEL_DTE            = null                                 '
               else
                    SQL.Text := SQL.Text
                         + '       , DEL_DTE            = (case when DEL_DTE is null then ''' + lsDEL_DTE + ''' else DEL_DTE end)  ';
               SQL.Text := SQL.Text
                    + ' where ASSET_CLS            = rtrim(''' + ASSET_CLS + ''') '
                    + '   and MTR_CD               = rtrim(''' + MTR_CD + ''') '
                    + '   and MTR_SUBCD            = rtrim(''' + MTR_SUBCD + ''') ';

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

(*-ins_GEMTRCLT-- 물품코드 변경이력테이블 insert ------------*)

function ins_GEMTRCLT (ASSET_CLS, MTR_CD, MTR_SUBCD, CHA_DTETM,
     MGT_DEPT, ACCT_CD, MTR_FRCT_CLS, DRUG_MGT_CLS, EDI_NO, INS_CLS, FEECD, SUGA_DTE, FRM_CLS,
     DRUG_CLS, VENDOR_CD, MAKER_CD, MTR_NM_KOR, MTR_NM_ENG2, MTR_NM_ENG1, SZ, UNT, CASE_UNT, CONV_QTY,
     DCMAL_YN, LST_PRC, LST_CONT_DTE, LAST_CONT_EDTE, PRC_CONT_YN,
     BUY_REQ_YN, INP_LIST_CD, SELF_PROD_CD, PUBL_EFT, SNUH_EFT, USE_DEPT_STCK_FLG, EQUIP_MGTNO, POSI_CD,
     CHK_YN, MGT_CLS, KIND, SAVE_CLS, GAR_RAT, REQ_PERS_NO, DEL_YN, DEL_DTE, UPDT_DTE, UPDTPS, G_CNV, PREORDER_YN: string): Integer;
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
               SQL.Clear;
               lsStep := '물품코드 변경이력테이블[GEMTRCLT] 등록 ';
               SQL.Text := ' insert into GEMTRCLT( ASSET_CLS             , '
                    + '                       MTR_CD                , '
                    + '                       MTR_SUBCD             , '
                    + '                       CHA_DTETM             , '
                    + '                       MGT_DEPT              , '
                    + '                       ACCT_CD               , '
                    + '                       MTR_FRCT_CLS          , '
                    + '                       DRUG_MGT_CLS          , '
                    + '                       EDI_NO                , '
                    + '                       INS_CLS               , '
                    + '                       FEECD                 , '
                    + '                       SUGA_DTE              , '
                    + '                       FRM_CLS               , '
                    + '                       DRUG_CLS              , '
                    + '                       VENDOR_CD             , '
                    + '                       MAKER_CD              , '
                    + '                       MTR_NM_KOR            , '
                    + '                       MTR_NM_ENG2           , '
                    + '                       MTR_NM_ENG1           , '
                    + '                       SZ                    , '
                    + '                       UNT                   , '
                    + '                       CASE_UNT              , '
                    + '                       CONV_QTY              , '
                    + '                       DCMAL_YN              , '
                    + '                       LST_PRC               , '
                    + '                       LST_CONT_DTE          , '
                    + '                       LAST_CONT_EDTE        , '
                    + '                       PRC_CONT_YN           , '
                    + '                       BUY_REQ_YN            , '
                    + '                       INP_LIST_CD           , '
                    + '                       SELF_PROD_CD          , '
                    + '                       PUBL_EFT              , '
                    + '                       SNUH_EFT              , '
                    + '                       USE_DEPT_STCK_FLG     , '
                    + '                       EQUIP_MGTNO           , '
                    + '                       POSI_CD               , '
                    + '                       CHK_YN                , '
                    + '                       MGT_CLS               , '
                    + '                       KIND                  , '
                    + '                       SAVE_CLS              , '
                    + '                       GAR_RAT               , '
                    + '                       REQ_PERS_NO           , '
                    + '                       DEL_YN                , '
                    + '                       DEL_DTE               , '
                    + '                       UPDT_DTE              , '
                    + '                       UPDTPS                , '
                    + '                       G_CNV                 , '
                    + '                       PREORDER_YN             '
                    + '                  )                            '
                    + '          values (   rtrim(''' + ASSET_CLS + ''')'
                    + '                   , rtrim(''' + MTR_CD + ''')'
                    + '                   , rtrim(''' + MTR_SUBCD + ''')'
                    + '                   , getDate()                            '
                    + '                   , rtrim(''' + MGT_DEPT + ''')'
                    + '                   , rtrim(''' + ACCT_CD + ''')'
                    + '                   , rtrim(''' + MTR_FRCT_CLS + ''')'
                    + '                   , rtrim(''' + DRUG_MGT_CLS + ''')'
                    + '                   , rtrim(''' + EDI_NO + ''')'
                    + '                   , rtrim(''' + INS_CLS + ''')'
                    + '                   , rtrim(''' + FEECD + ''')'
                    + '                   , rtrim(''' + SUGA_DTE + ''')'
                    + '                   , rtrim(''' + FRM_CLS + ''')'
                    + '                   , rtrim(''' + DRUG_CLS + ''')'
                    + '                   , rtrim(''' + VENDOR_CD + ''')'
                    + '                   , rtrim(''' + MAKER_CD + ''')'
                    + '                   , rtrim(''' + MTR_NM_KOR + ''')'
                    + '                   , rtrim(''' + MTR_NM_ENG2 + ''')'
                    + '                   , rtrim(''' + MTR_NM_ENG1 + ''')'
                    + '                   , rtrim(''' + SZ + ''')'
                    + '                   , rtrim(''' + UNT + ''')'
                    + '                   , rtrim(''' + CASE_UNT + ''')'
                    + '                   , ' + CONV_QTY
                    + '                   , rtrim(''' + DCMAL_YN + ''')'
                    + '                   , ' + LST_PRC
                    + '                   , rtrim(''' + LST_CONT_DTE + ''')'
                    + '                   , rtrim(''' + LAST_CONT_EDTE + ''')'
                    + '                   , rtrim(''' + PRC_CONT_YN + ''')'
                    + '                   , rtrim(''' + BUY_REQ_YN + ''')'
                    + '                   , rtrim(''' + INP_LIST_CD + ''')'
                    + '                   , rtrim(''' + SELF_PROD_CD + ''')'
                    + '                   , rtrim(''' + PUBL_EFT + ''')'
                    + '                   , rtrim(''' + SNUH_EFT + ''')'
                    + '                   , rtrim(''' + USE_DEPT_STCK_FLG + ''')'
                    + '                   , rtrim(''' + EQUIP_MGTNO + ''')'
                    + '                   , rtrim(''' + POSI_CD + ''')'
                    + '                   , rtrim(''' + CHK_YN + ''')'
                    + '                   , rtrim(''' + MGT_CLS + ''')'
                    + '                   , rtrim(''' + KIND + ''')'
                    + '                   , rtrim(''' + SAVE_CLS + ''')'
                    + '                   , ' + GAR_RAT
                    + '                   , rtrim(''' + REQ_PERS_NO + ''')'
                    + '                   , rtrim(''' + DEL_YN + ''')'
                    + '                   , rtrim(''' + DEL_DTE + ''')'
                    + '                   , rtrim(''' + UPDT_DTE + ''')'
                    + '                   , rtrim(''' + UPDTPS + ''')'
                    + '                   , ' + G_CNV
                    + '                   , rtrim(''' + PREORDER_YN + '''))';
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

function delGEMTINIT (aINIT_YM: string;
     aMGT_DEPT: string;
     aASSET_CLS: string;
     aMTR_CD: string;
     aMTR_SUBCD: string): Integer;
var
     ADOQuery9: TADOQuery;
     lsStep: string;
begin
     Result := 0;
     lsStep := '';
     if aINIT_YM = '' then
          aINIT_YM := FormatDateTime ('YYYY-MM', Date);

     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;

          with ADOQuery9 do
          begin
               Close;
               SQL.Clear;
               lsStep := '관리부 기초물품 삭제';
               SQL.Text := SQL.Text
                    + ' delete from GEMTINIT '
                    + '  where INIT_YM   = ''' + aINIT_YM + ''''
                    + '    and MGT_DEPT  = ''' + aMGT_DEPT + ''''
                    + '    and ASSET_CLS = ''' + aASSET_CLS + ''''
                    + '    and MTR_CD    = ''' + aMTR_CD + ''''
                    + '    and MTR_SUBCD = ''' + aMTR_SUBCD + '''';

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

(*자산관리부 재고원장테이블 생성*)

function ins_GEMDPSRT (ASSET_CLS, MTR_CD, MTR_SUBCD, CURR_STCK_QTY, PRC, CURR_STCK_MONY,
     FST_PUTIN_DTE, FST_TOUT_DTE, MON_AVR_USE, PROT_STCK, SOME_STCK, AVAIL_STCK, FIR_STCK_QTY,
     USE_UNT, USE_CONV_QTY: string): Integer;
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
               if CURR_STCK_QTY = '' then
                    CURR_STCK_QTY := '0';
               if PRC = '' then
                    PRC := '0';
               if CURR_STCK_MONY = '' then
                    CURR_STCK_MONY := '0';
               if MON_AVR_USE = '' then
                    MON_AVR_USE := '0';
               if PROT_STCK = '' then
                    PROT_STCK := '0';
               if SOME_STCK = '' then
                    SOME_STCK := '0';
               if AVAIL_STCK = '' then
                    AVAIL_STCK := '0';
               if FIR_STCK_QTY = '' then
                    FIR_STCK_QTY := '0';
               if USE_CONV_QTY = '' then
                    USE_CONV_QTY := '1';

               SQL.Clear;
               lsStep := '자산관리부 재고원장테이블[GEMDPSRT] 등록 ';
               SQL.Text := ' insert into GEMDPSRT( ASSET_CLS         , '
                    + '                       MTR_CD            , '
                    + '                       MTR_SUBCD         , '
                    + '                       CURR_STCK_QTY     , '
                    + '                       PRC               , '
                    + '                       CURR_STCK_MONY    , '
                    + '                       FST_PUTIN_DTE     , '
                    + '                       FST_TOUT_DTE      , '
                    + '                       MON_AVR_USE       , '
                    + '                       PROT_STCK         , '
                    + '                       SOME_STCK         , '
                    + '                       AVAIL_STCK        , '
                    + '                       FIR_STCK_QTY      , '
                    + '                       USE_UNT           , '
                    + '                       USE_CONV_QTY        '
                    + '                     )                     '
                    + '             values (  rtrim(''' + ASSET_CLS + ''') '
                    + '                     , rtrim(''' + MTR_CD + ''') '
                    + '                     , rtrim(''' + MTR_SUBCD + ''') '
                    + '                     , ' + CURR_STCK_QTY
                    + '                     , ' + PRC
                    + '                     , ' + CURR_STCK_MONY
                    + '                     , rtrim(''' + FST_PUTIN_DTE + ''') '
                    + '                     , rtrim(''' + FST_TOUT_DTE + ''') '
                    + '                     , ' + MON_AVR_USE
                    + '                     , ' + PROT_STCK
                    + '                     , ' + SOME_STCK
                    + '                     , ' + AVAIL_STCK
                    + '                     , ' + FIR_STCK_QTY
                    + '                     , rtrim(''' + USE_UNT + ''') '
                    + '                     ,' + USE_CONV_QTY
                    + '                    )                                    ';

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

function upd_GEMDPSRT (
     //2005-01-26 CURR_STCK_QTY, PRC, CURR_STCK_MONY, MON_AVR_USE,
     PROT_STCK, SOME_STCK,
     //2005-01-26 AVAIL_STCK, FIR_STCK_QTY,
     USE_UNT, USE_CONV_QTY, ASSET_CLS, MTR_CD, MTR_SUBCD: string): Integer;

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
               {2005-01-26
                        if CURR_STCK_QTY  = '' then CURR_STCK_QTY  := '0';
                        if PRC            = '' then PRC            := '0';
                        if CURR_STCK_MONY = '' then CURR_STCK_MONY := '0';
                        if MON_AVR_USE    = '' then MON_AVR_USE    := '0';
               }
               if PROT_STCK = '' then
                    PROT_STCK := '0';
               if SOME_STCK = '' then
                    SOME_STCK := '0';
               {
                        if AVAIL_STCK     = '' then AVAIL_STCK     := '0';
                        if FIR_STCK_QTY   = '' then FIR_STCK_QTY   := '0';
               }
               if USE_CONV_QTY = '' then
                    USE_CONV_QTY := '1';

               SQL.Clear;
               lsStep := '자산관리부 재고원장테이블[GEMDPSRT] 수정 ';
               SQL.Text := ' update GEMDPSRT               '
                    + '    set                        '
                    (* 2005-01-26      + '          CURR_STCK_QTY      = '   + CURR_STCK_QTY
                       + '        , PRC                = '   + PRC
                       + '        , CURR_STCK_MONY     = '   + CURR_STCK_MONY
                       + '        , MON_AVR_USE        = '   + MON_AVR_USE
    *)
               + '          PROT_STCK          = ' + PROT_STCK
                    + '        , SOME_STCK          = ' + SOME_STCK
                    (* 2005-01-26
                       + '        , AVAIL_STCK         = '   + AVAIL_STCK
                       + '        , FIR_STCK_QTY       = '   + FIR_STCK_QTY
                      *)
               + '        , USE_UNT            = rtrim(''' + USE_UNT + ''')'
                    + '        , USE_CONV_QTY       = ' + USE_CONV_QTY
                    + ' where ASSET_CLS     = rtrim(''' + ASSET_CLS + ''') '
                    + '   and MTR_CD        = rtrim(''' + MTR_CD + ''') '
                    + '   and MTR_SUBCD     = rtrim(''' + MTR_SUBCD + ''') '
                    + '   and EXISTS  (select ASSET_CLS              '
                    + '                  from GEMDPSRT               '
                    + '                 where ASSET_CLS     = rtrim(''' + ASSET_CLS + ''') '
                    + '                   and MTR_CD        = rtrim(''' + MTR_CD + ''') '
                    + '                   and MTR_SUBCD     = rtrim(''' + MTR_SUBCD + ''') )';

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

function del_GEMDPSRT (ASSET_CLS, MTR_CD, MTR_SUBCD: string): Integer;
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
               lsStep := '자산관리부 재고원장테이블[GEMDPSRT] 삭제 ';
               SQL.Text := ' delete from GEMDPSRT                        '
                    + ' where ASSET_CLS     = ''' + ASSET_CLS + ''''
                    + '   and MTR_CD        = ''' + MTR_CD + ''''
                    + '   and MTR_SUBCD     = ''' + MTR_SUBCD + '''';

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

function del_GEMAVPRT (ASSET_CLS, MTR_CD, MTR_SUBCD: string): Integer;
var
     ADOQuery9: TADOQuery;
     lsSTep: string;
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
               lsStep := '이동평균단가 테이블[GEMAVPRT] 삭제 ';
               SQL.Text := ' delete from GEMAVPRT                        '
                    + ' where ASSET_CLS     = ''' + ASSET_CLS + ''''
                    + '   and MTR_CD        = ''' + MTR_CD + ''''
                    + '   and MTR_SUBCD     = ''' + MTR_SUBCD + '''';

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

function del_GEMTSTDT (ASSET_CLS, MTR_CD, MTR_SUBCD: string): Integer;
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
               lsStep := '자산괸리부 일통계 테이블[GEMTSTDT] 삭제 ';
               SQL.Text := ' delete from GEMTSTDT                        '
                    + ' where ASSET_CLS     = ''' + ASSET_CLS + ''''
                    + '   and MTR_CD        = ''' + MTR_CD + ''''
                    + '   and MTR_SUBCD     = ''' + MTR_SUBCD + '''';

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

function ins_GEDRGCPT (ASSET_CLS, MTR_CD, MTR_SUBCD, MAKER_CD, CHO_DTE, CHO_YN, CHO_RANK: string): Integer;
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
               if CHO_RANK = '' then
                    CHO_RANK := '0';
               lsStep := '약품선정회사 테이블 등록 ';
               SQL.Text := ' insert into GEDRGCPT(ASSET_CLS  , '
                    + '                      MTR_CD     , '
                    + '                      MTR_SUBCD  , '
                    + '                      MAKER_CD   , '
                    + '                      CHO_DTE    , '
                    + '                      CHO_YN     , '
                    + '                      CHO_RANK     '
                    + '                      )            '
                    + '      values (  rtrim(''' + ASSET_CLS + ''') '
                    + '              , rtrim(''' + MTR_CD + ''') '
                    + '              , rtrim(''' + MTR_SUBCD + ''') '
                    + '              , rtrim(''' + MAKER_CD + ''') '
                    + '              , rtrim(''' + CHO_DTE + ''') '
                    + '              , rtrim(''' + CHO_YN + ''') '
                    + '              , ' + CHO_RANK + ' )';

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

function upd_GEDRGCPT (CHO_DTE, CHO_YN, CHO_RANK, ASSET_CLS, MTR_CD, MTR_SUBCD, MAKER_CD: string): Integer;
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
               if CHO_RANK = '' then
                    CHO_RANK := '0';
               lsStep := '약품선정회사 테이블[GEDRGCPT] 수정 ';
               SQL.Text := ' update GEDRGCPT                                           '
                    + '    set  CHO_DTE           = rtrim(''' + CHO_DTE + ''') '
                    + '        ,CHO_YN             = rtrim(''' + CHO_YN + ''') '
                    + '        ,CHO_RANK           = ' + CHO_RANK
                    + '  where  ASSET_CLS          = rtrim(''' + ASSET_CLS + ''') '
                    + '    and  MTR_CD             = rtrim(''' + MTR_CD + ''') '
                    + '    and  MTR_SUBCD          = rtrim(''' + MTR_SUBCD + ''') '
                    + '    and  MAKER_CD           = rtrim(''' + MAKER_CD + ''') ';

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

(*ge1_t_04_057 : 물품코드 등록  *)

function ge1_t_04_057 (ASSET_CLS: string;
     MTR_CD: string;
     MTR_SUBCD: string;
     CHA_DTETM: string;
     MGT_DEPT: string;
     ACCT_CD: string;
     MTR_FRCT_CLS: string;
     EDI_NO: string;
     INS_CLS: string;
     FEECD: string;
     SUGA_DTE: string;
     VENDOR_CD: string;
     MAKER_CD: string;
     MTR_NM_KOR: string;
     MTR_NM_ENG2: string;
     MTR_NM_ENG1: string;
     SZ: string;
     UNT: string;
     CASE_UNT: string;
     CONV_QTY: string;
     DCMAL_YN: string;
     LST_PRC: string;
     LST_CONT_DTE: string;
     LAST_CONT_EDTE: string;
     PRC_CONT_YN: string;
     BUY_REQ_YN: string;
     INP_LIST_CD: string;
     SELF_PROD_CD: string;
     USE_DEPT_STCK_FLG: string;
     EQUIP_MGTNO: string;
     POSI_CD: string;
     CHK_YN: string;
     MGT_CLS: string;
     SAVE_CLS: string;
     GAR_RAT: string;
     REQ_PERS_NO: string;
     UPDT_DTE: string;
     UPDTPS: string;
     PROT_STCK: string;
     SOME_STCK: string;
     KIND: string;
     G_CNV: string;
     USE_UNT: string;
     USE_CONV_QTY: string;
     DEL_YN: string): LongInt;
var
     ADOQuery9: TADOQuery;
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
               if CONV_QTY = '' then
                    CONV_QTY := '0';
               if LST_PRC = '' then
                    LST_PRC := '0';
               if GAR_RAT = '' then
                    GAR_RAT := '0';
               if G_CNV = '' then
                    G_CNV := '0';

               SQL.Clear;
               (*----------- 물품코드 테이블 insert ------------*)
               Result := ins_GEMTCDIT (ASSET_CLS, MTR_CD, MTR_SUBCD,
                    MGT_DEPT, ACCT_CD, MTR_FRCT_CLS, '', EDI_NO, INS_CLS, FEECD, SUGA_DTE, '',
                    '', VENDOR_CD, MAKER_CD, MTR_NM_KOR, MTR_NM_ENG2, MTR_NM_ENG1, SZ, UNT, CASE_UNT, CONV_QTY,
                    DCMAL_YN, LST_PRC, LST_CONT_DTE, LAST_CONT_EDTE, PRC_CONT_YN,
                    BUY_REQ_YN, INP_LIST_CD, SELF_PROD_CD, '', '', USE_DEPT_STCK_FLG, EQUIP_MGTNO, POSI_CD,
                    CHK_YN, MGT_CLS, KIND, SAVE_CLS, GAR_RAT, REQ_PERS_NO, UPDT_DTE, UPDTPS, G_CNV, '', DEL_YN);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               (*----------- 물품코드 변경이력테이블 insert ------------*)
               Result := ins_GEMTRCLT (ASSET_CLS, MTR_CD, MTR_SUBCD, CHA_DTETM,
                    MGT_DEPT, ACCT_CD, MTR_FRCT_CLS, '', EDI_NO, INS_CLS, FEECD, SUGA_DTE, '', '',
                    VENDOR_CD, MAKER_CD, MTR_NM_KOR, MTR_NM_ENG2, MTR_NM_ENG1, SZ, UNT, CASE_UNT, CONV_QTY,
                    DCMAL_YN, LST_PRC, LST_CONT_DTE, LAST_CONT_EDTE, PRC_CONT_YN,
                    BUY_REQ_YN, INP_LIST_CD, SELF_PROD_CD, '', '',
                    USE_DEPT_STCK_FLG, EQUIP_MGTNO, POSI_CD, CHK_YN, MGT_CLS, KIND, SAVE_CLS, GAR_RAT, REQ_PERS_NO, '', '', UPDT_DTE, UPDTPS, G_CNV, '');
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               if Trim (USE_UNT) = '' then
                    USE_UNT := UNT; //2004-08-17

               (*자산관리부 재고원장테이블을 생성*)
               Result := ins_GEMDPSRT (ASSET_CLS, MTR_CD, MTR_SUBCD, '0', '0', '0',
                    '', '', '0', PROT_STCK, SOME_STCK, '0', '0', USE_UNT, USE_CONV_QTY);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               SQL.Clear;
               lsStep := '자산관리부 일통계 테이블[GEMTSTDT] 등록 ';
               (*자산괸리부 일통계 테이블 insert     2005-01-26
               SQL.Text := ' insert into GEMTSTDT(ASSET_CLS           , '
                         + '                      MTR_CD              , '
                         + '                      MTR_SUBCD           , '
                         + '                      DTE                 , '
                         + '                      B_M_STCK_QTY        , '
                         + '                      B_M_STCK_MONY       , '
                         + '                      PUTIN_SUM_QTY       , '
                         + '                      TOUT_SUM_QTY        , '
                         + '                      BACK_PUTIN_SUM_QTY  , '
                         + '                      BACK_POUT_SUM_QTY   , '
                         + '                      ADJ_SUM_QTY         , '
                         + '                      PUTIN_SUM_MONY        '
                         + '                    )                       '
                         + '             values (  rtrim(''' + ASSET_CLS  + ''') '
                         + '                     , rtrim(''' + MTR_CD     + ''') '
                         + '                     , rtrim(''' + MTR_SUBCD  + ''') '
                         + '                     , rtrim(''' + UPDT_DTE   + ''') '
                         + '                     ,  0                            '
                         + '                     ,  0                            '
                         + '                     ,  0                            '
                         + '                     ,  0                            '
                         + '                     ,  0                            '
                         + '                     ,  0                            '
                         + '                     ,  0                            '
                         + '                     ,  0                   )        ';

               ExecSQL;
               *)
               (*  MDVan 전송 : 물품코드 등록  *)
               //TR_KIND := 'I';

               if USE_MDVAN then begin
                  Result := ge1_ez_module_Material (
                       ASSET_CLS, MTR_CD, MTR_SUBCD, CHA_DTETM, MGT_DEPT, ACCT_CD,
                       MTR_FRCT_CLS, '', EDI_NO, INS_CLS, FEECD, SUGA_DTE, '', '',
                       VENDOR_CD, MAKER_CD, MTR_NM_KOR, MTR_NM_ENG2,
                       MTR_NM_ENG1, SZ, UNT, CASE_UNT, CONV_QTY, DCMAL_YN, LST_PRC,
                       LST_CONT_DTE, LAST_CONT_EDTE, PRC_CONT_YN, BUY_REQ_YN,
                       INP_LIST_CD, '', SELF_PROD_CD, USE_DEPT_STCK_FLG,
                       EQUIP_MGTNO, POSI_CD, CHK_YN, MGT_CLS, SAVE_CLS, GAR_RAT, REQ_PERS_NO,
                       UPDT_DTE, UPDTPS, PROT_STCK, SOME_STCK, KIND, G_CNV, 'I', '');

                  (* 전송이 안된경우 해당 물품코드 등록을 ROLLBACK 시킨다. *)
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

(*ge1_t_04_058-물품코드수정*)

function ge1_t_04_058 (ASSET_CLS: string;
     MTR_CD: string;
     MTR_SUBCD: string;
     CHA_DTETM: string;
     MGT_DEPT: string;
     ACCT_CD: string;
     MTR_FRCT_CLS: string;
     EDI_NO: string;
     INS_CLS: string;
     FEECD: string;
     SUGA_DTE: string;
     VENDOR_CD: string;
     MAKER_CD: string;
     MTR_NM_KOR: string;
     MTR_NM_ENG2: string;
     MTR_NM_ENG1: string;
     SZ: string;
     UNT: string;
     CASE_UNT: string;
     CONV_QTY: string;
     DCMAL_YN: string;
     LST_PRC: string;
     LST_CONT_DTE: string;
     LAST_CONT_EDTE: string;
     PRC_CONT_YN: string;
     BUY_REQ_YN: string;
     INP_LIST_CD: string;
     SELF_PROD_CD: string;
     USE_DEPT_STCK_FLG: string;
     EQUIP_MGTNO: string;
     POSI_CD: string;
     CHK_YN: string;
     MGT_CLS: string;
     SAVE_CLS: string;
     GAR_RAT: string;
     REQ_PERS_NO: string;
     UPDT_DTE: string;
     UPDTPS: string;
     PROT_STCK: string;
     SOME_STCK: string;
     KIND: string;
     G_CNV: string;
     USE_UNT: string;
     USE_CONV_QTY: string;
     DEL_YN: string): LongInt;
var
     ADOQuery9: TADOQuery;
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
               if CONV_QTY = '' then
                    CONV_QTY := '0';
               if LST_PRC = '' then
                    LST_PRC := '0';
               if GAR_RAT = '' then
                    GAR_RAT := '0';
               if G_CNV = '' then
                    G_CNV := '0';

               (*----------- 물품코드 테이블 update ------------*)
               Result := upd_GEMTCDIT (ASSET_CLS, MTR_CD, MTR_SUBCD,
                    MGT_DEPT, ACCT_CD, MTR_FRCT_CLS, '', EDI_NO, INS_CLS, FEECD, SUGA_DTE, '',
                    '', VENDOR_CD, MAKER_CD, MTR_NM_KOR, MTR_NM_ENG2, MTR_NM_ENG1, SZ, UNT, CASE_UNT, CONV_QTY,
                    DCMAL_YN, LST_PRC, LST_CONT_DTE, LAST_CONT_EDTE, PRC_CONT_YN,
                    BUY_REQ_YN, INP_LIST_CD, SELF_PROD_CD, '', '', USE_DEPT_STCK_FLG, EQUIP_MGTNO, POSI_CD,
                    CHK_YN, MGT_CLS, KIND, SAVE_CLS, GAR_RAT, REQ_PERS_NO, UPDT_DTE, UPDTPS, G_CNV, '', DEL_YN);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               (*----------- 물품코드 변경이력테이블 insert ------------*)
               Result := ins_GEMTRCLT (ASSET_CLS, MTR_CD, MTR_SUBCD, CHA_DTETM,
                    MGT_DEPT, ACCT_CD, MTR_FRCT_CLS, '', EDI_NO, INS_CLS, FEECD, SUGA_DTE, '', '',
                    VENDOR_CD, MAKER_CD, MTR_NM_KOR, MTR_NM_ENG2, MTR_NM_ENG1, SZ, UNT, CASE_UNT, CONV_QTY,
                    DCMAL_YN, LST_PRC, LST_CONT_DTE, LAST_CONT_EDTE, PRC_CONT_YN,
                    BUY_REQ_YN, INP_LIST_CD, SELF_PROD_CD, '', '',
                    USE_DEPT_STCK_FLG, EQUIP_MGTNO, POSI_CD,
                    CHK_YN, MGT_CLS, KIND, SAVE_CLS, GAR_RAT, REQ_PERS_NO, '', '', UPDT_DTE, UPDTPS, G_CNV, '');
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;
               if Trim (USE_UNT) = '' then
                    USE_UNT := UNT; //2004-08-17

               (*자산관리부 재고원장테이블을 수정*)
      //2005-01-26         Result := upd_GEMDPSRT( '0', '0', '0', '0', PROT_STCK, SOME_STCK, '0', '0', USE_UNT,			USE_CONV_QTY, ASSET_CLS, MTR_CD, MTR_SUBCD);
               Result := upd_GEMDPSRT (PROT_STCK, SOME_STCK, USE_UNT, USE_CONV_QTY, ASSET_CLS, MTR_CD, MTR_SUBCD);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               (*  MDVan 전송 : 물품코드 등록         *)
               //TR_KIND := 'U';
               if USE_MDVAN then begin
                  Result := ge1_ez_module_Material (
                       ASSET_CLS, MTR_CD, MTR_SUBCD, CHA_DTETM, MGT_DEPT, ACCT_CD,
                       MTR_FRCT_CLS, '', EDI_NO, INS_CLS, FEECD, SUGA_DTE, '', '',
                       VENDOR_CD, MAKER_CD, MTR_NM_KOR, MTR_NM_ENG2,
                       MTR_NM_ENG1, SZ, UNT, CASE_UNT, CONV_QTY, DCMAL_YN, LST_PRC,
                       LST_CONT_DTE, LAST_CONT_EDTE, PRC_CONT_YN, BUY_REQ_YN,
                       INP_LIST_CD, '', SELF_PROD_CD, USE_DEPT_STCK_FLG,
                       EQUIP_MGTNO, POSI_CD, CHK_YN, MGT_CLS, SAVE_CLS, GAR_RAT, REQ_PERS_NO,
                       UPDT_DTE, UPDTPS, PROT_STCK, SOME_STCK, KIND, G_CNV, 'U', '');

                  (* 전송이 안된경우 해당 물품코드 등록을 ROLLBACK 시킨다.*)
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

(*ge1_t_04_059-물품코드삭제*)

function ge1_t_04_059 (ASSET_CLS: string;
     MTR_CD: string;
     MTR_SUBCD: string;
     CHA_DTETM: string;
     MGT_DEPT: string;
     ACCT_CD: string;
     MTR_FRCT_CLS: string;
     EDI_NO: string;
     INS_CLS: string;
     FEECD: string;
     SUGA_DTE: string;
     VENDOR_CD: string;
     MAKER_CD: string;
     MTR_NM_KOR: string;
     MTR_NM_ENG2: string;
     MTR_NM_ENG1: string;
     SZ: string;
     UNT: string;
     CASE_UNT: string;
     CONV_QTY: string;
     DCMAL_YN: string;
     LST_PRC: string;
     LST_CONT_DTE: string;
     LAST_CONT_EDTE: string;
     PRC_CONT_YN: string;
     BUY_REQ_YN: string;
     INP_LIST_CD: string;
     SELF_PROD_CD: string;
     USE_DEPT_STCK_FLG: string;
     EQUIP_MGTNO: string;
     POSI_CD: string;
     CHK_YN: string;
     MGT_CLS: string;
     SAVE_CLS: string;
     GAR_RAT: string;
     REQ_PERS_NO: string;
     DEL_YN: string;
     DEL_DTE: string;
     UPDT_DTE: string;
     UPDTPS: string;
     PROT_STCK: string;
     SOME_STCK: string;
     KIND: string;
     G_CNV: string): LongInt;
var
     ADOQuery9: TADOQuery;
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
               if CONV_QTY = '' then
                    CONV_QTY := '0';
               if LST_PRC = '' then
                    LST_PRC := '0';
               if GAR_RAT = '' then
                    GAR_RAT := '0';
               if G_CNV = '' then
                    G_CNV := '0';

               Result := delGEMTINIT ('', MGT_DEPT, ASSET_CLS, MTR_CD, MTR_SUBCD);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               SQL.Clear;
               lsStep := '물품코드정보테이블[GEMTCDIT] 삭제 ';
               SQL.Text := ' delete from GEMTCDIT                               '
                    + ' where ASSET_CLS            = ''' + ASSET_CLS + ''''
                    + '   and MTR_CD               = ''' + MTR_CD + ''''
                    + '   and MTR_SUBCD            = ''' + MTR_SUBCD + '''';
               ExecSQL;

               (*----------- 물품코드 변경이력테이블 insert ------------*)
               Result := ins_GEMTRCLT (ASSET_CLS, MTR_CD, MTR_SUBCD, CHA_DTETM,
                    MGT_DEPT, ACCT_CD, MTR_FRCT_CLS, '', EDI_NO, INS_CLS, FEECD, SUGA_DTE, '', '',
                    VENDOR_CD, MAKER_CD, MTR_NM_KOR, MTR_NM_ENG2, MTR_NM_ENG1, SZ, UNT, CASE_UNT, CONV_QTY,
                    DCMAL_YN, LST_PRC, LST_CONT_DTE, LAST_CONT_EDTE, PRC_CONT_YN,
                    BUY_REQ_YN, INP_LIST_CD, SELF_PROD_CD, '', '',
                    USE_DEPT_STCK_FLG, EQUIP_MGTNO, POSI_CD, CHK_YN, MGT_CLS, KIND, SAVE_CLS, GAR_RAT, REQ_PERS_NO, DEL_YN, DEL_DTE, UPDT_DTE, UPDTPS, G_CNV, '');
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               (*자산관리부재고원장 테이블  delete*)
               Result := del_GEMDPSRT (ASSET_CLS, MTR_CD, MTR_SUBCD);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               (*이동평균단가 테이블 delete*)
               Result := del_GEMAVPRT (ASSET_CLS, MTR_CD, MTR_SUBCD);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               (*자산괸리부 일통계 테이블 delete*)
               Result := del_GEMTSTDT (ASSET_CLS, MTR_CD, MTR_SUBCD);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               (*  MDVan 전송 : 물품코드 등록  *)
               //TR_KIND := 'D'
               {
               Result := ge1_ez_module_Material (
                    ASSET_CLS, MTR_CD, MTR_SUBCD, CHA_DTETM, MGT_DEPT, ACCT_CD,
                    MTR_FRCT_CLS, '', EDI_NO, INS_CLS, FEECD, SUGA_DTE, '', '',
                    VENDOR_CD, MAKER_CD, MTR_NM_KOR, MTR_NM_ENG2,
                    MTR_NM_ENG1, SZ, UNT, CASE_UNT, CONV_QTY, DCMAL_YN, LST_PRC,
                    LST_CONT_DTE, LAST_CONT_EDTE, PRC_CONT_YN, BUY_REQ_YN,
                    INP_LIST_CD, '', SELF_PROD_CD, USE_DEPT_STCK_FLG,
                    EQUIP_MGTNO, POSI_CD, CHK_YN, MGT_CLS, SAVE_CLS, GAR_RAT, REQ_PERS_NO,
                    UPDT_DTE, UPDTPS, PROT_STCK, SOME_STCK, KIND, G_CNV, 'D', '');

               (* 전송이 안된경우 해당 물품코드 등록을 ROLLBACK 시킨다. *)
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;
               }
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

(*ge1_t_04_060-약품코드등록*)

function ge1_t_04_060 (ASSET_CLS: string;
     MTR_CD: string;
     MTR_SUBCD: string;
     CHA_DTETM: string;
     MGT_DEPT: string;
     ACCT_CD: string;
     MTR_FRCT_CLS: string;
     DRUG_MGT_CLS: string;
     EDI_NO: string;
     INS_CLS: string;
     FEECD: string;
     SUGA_DTE: string;
     FRM_CLS: string;
     DRUG_CLS: string;
     VENDOR_CD: string;
     MAKER_CD: string;
     MTR_NM_KOR: string;
     MTR_NM_ENG2: string;
     MTR_NM_ENG1: string;
     SZ: string;
     UNT: string;
     USE_UNT: string;
     CASE_UNT: string;
     CONV_QTY: string;
     USE_CONV_QTY: string;
     DCMAL_YN: string;
     LST_PRC: string;
     LST_CONT_DTE: string;
     LAST_CONT_EDTE: string;
     PRC_CONT_YN: string;
     BUY_REQ_YN: string;
     INP_LIST_CD: string;
     SELF_PROD_CD: string;
     PUBL_EFT: string;
     SNUH_EFT: string;
     USE_DEPT_STCK_FLG: string;
     POSI_CD: string;
     CHK_YN: string;
     SAVE_CLS: string;
     REQ_PERS_NO: string;
     UPDT_DTE: string;
     UPDTPS: string;
     PROT_STCK: string;
     SOME_STCK: string;
     MAKER_COUNT: string;
     CHO_RANK: Variant;
     MAKER_CHO: Variant;
     StateFlag: Variant;
     PREORDER_YN: string;
     DEL_YN: string): LongInt;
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
               if CONV_QTY = '' then
                    CONV_QTY := '0';
               if LST_PRC = '' then
                    LST_PRC := '0';

               SQL.Clear;
               (*----------- 물품코드 테이블 insert ------------*)
               Result := ins_GEMTCDIT (ASSET_CLS, MTR_CD, MTR_SUBCD,
                    MGT_DEPT, ACCT_CD, MTR_FRCT_CLS, DRUG_MGT_CLS, EDI_NO, INS_CLS, FEECD, SUGA_DTE, FRM_CLS,
                    DRUG_CLS, VENDOR_CD, MAKER_CD, MTR_NM_KOR, MTR_NM_ENG2, MTR_NM_ENG1, SZ, UNT, CASE_UNT, CONV_QTY,
                    DCMAL_YN, LST_PRC, LST_CONT_DTE, LAST_CONT_EDTE, PRC_CONT_YN,
                    BUY_REQ_YN, INP_LIST_CD, SELF_PROD_CD, PUBL_EFT, SNUH_EFT, USE_DEPT_STCK_FLG, '', POSI_CD,
                    CHK_YN, '', '', SAVE_CLS, '0', REQ_PERS_NO, UPDT_DTE, UPDTPS, '0', PREORDER_YN, DEL_YN);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               (*----------- 물품코드 변경이력테이블 insert ------------*)
               Result := ins_GEMTRCLT (ASSET_CLS, MTR_CD, MTR_SUBCD, CHA_DTETM,
                    MGT_DEPT, ACCT_CD, MTR_FRCT_CLS, DRUG_MGT_CLS, EDI_NO, INS_CLS,
                    FEECD, SUGA_DTE, FRM_CLS, DRUG_CLS, VENDOR_CD, MAKER_CD,
                    MTR_NM_KOR, MTR_NM_ENG2, MTR_NM_ENG1, SZ, UNT, CASE_UNT, CONV_QTY,
                    DCMAL_YN, LST_PRC, LST_CONT_DTE, LAST_CONT_EDTE, PRC_CONT_YN,
                    BUY_REQ_YN, INP_LIST_CD, SELF_PROD_CD, PUBL_EFT, SNUH_EFT, USE_DEPT_STCK_FLG, '', POSI_CD,
                    CHK_YN, '', '', SAVE_CLS, '0', REQ_PERS_NO, '', '', UPDT_DTE, UPDTPS, '0', PREORDER_YN);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               if Trim (USE_UNT) = '' then
                    USE_UNT := UNT; //2004-08-17
               (*자산관리부 재고원장테이블을 생성*)
               Result := ins_GEMDPSRT (ASSET_CLS, MTR_CD, MTR_SUBCD, '0', '0', '0',
                    '', '', '0', PROT_STCK, SOME_STCK, '0', '0', USE_UNT, USE_CONV_QTY);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               (*약품선정회사 테이블 등록/수정*)
               if StrToIntDef (MAKER_COUNT, 0) > 0 then
               begin
                    for liInx := 0 to StrToIntDef (MAKER_COUNT, 0) - 1 do
                    begin
                         if StateFlag[liInx] = 'I' then
                         begin

                              Result := ins_GEDRGCPT (ASSET_CLS, MTR_CD, MTR_SUBCD, MAKER_CHO[liInx], UPDT_DTE, 'Y', CHO_RANK[liInx]);
                              if Result < 1 then
                              begin
                                   Result := rollback_work (ADOQuery9);
                                   Result := 0;
                                   Exit;
                              end;
                         end
                         else if StateFlag[liInx] = 'E' then
                         begin
                              Result := upd_GEDRGCPT (UPDT_DTE, 'Y', CHO_RANK[liInx], ASSET_CLS, MTR_CD, MTR_SUBCD, MAKER_CHO[liInx]);
                              if Result < 1 then
                              begin
                                   Result := rollback_work (ADOQuery9);
                                   Result := 0;
                                   Exit;
                              end;
                         end;
                    end;
               end;

               (*  MDVan 전송 : 약품코드 등록  *)
               Result := ge1_ez_module_Material (
                    ASSET_CLS, MTR_CD, MTR_SUBCD, CHA_DTETM, MGT_DEPT, ACCT_CD,
                    MTR_FRCT_CLS, DRUG_MGT_CLS, EDI_NO, INS_CLS, FEECD, SUGA_DTE, FRM_CLS, DRUG_CLS,
                    VENDOR_CD, MAKER_CD, MTR_NM_KOR, MTR_NM_ENG2,
                    MTR_NM_ENG1, SZ, UNT, CASE_UNT, CONV_QTY, DCMAL_YN, LST_PRC,
                    LST_CONT_DTE, LAST_CONT_EDTE, PRC_CONT_YN, BUY_REQ_YN,
                    INP_LIST_CD, PUBL_EFT, SELF_PROD_CD, USE_DEPT_STCK_FLG,
                    '', POSI_CD, CHK_YN, '', SAVE_CLS, '0', REQ_PERS_NO,
                    UPDT_DTE, UPDTPS, PROT_STCK, SOME_STCK, '', '0', 'I', PREORDER_YN);

               (* 전송이 안된경우 해당 약품코드 등록을 ROLLBACK 시킨다. *)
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

(*ge1_t_04_060-약품코드수정*)

function ge1_t_04_061 (ASSET_CLS: string;
     MTR_CD: string;
     MTR_SUBCD: string;
     CHA_DTETM: string;
     MGT_DEPT: string;
     ACCT_CD: string;
     MTR_FRCT_CLS: string;
     DRUG_MGT_CLS: string;
     EDI_NO: string;
     INS_CLS: string;
     FEECD: string;
     SUGA_DTE: string;
     FRM_CLS: string;
     DRUG_CLS: string;
     VENDOR_CD: string;
     MAKER_CD: string;
     MTR_NM_KOR: string;
     MTR_NM_ENG2: string;
     MTR_NM_ENG1: string;
     SZ: string;
     UNT: string;
     USE_UNT: string;
     CASE_UNT: string;
     CONV_QTY: string;
     USE_CONV_QTY: string;
     DCMAL_YN: string;
     LST_PRC: string;
     LST_CONT_DTE: string;
     LAST_CONT_EDTE: string;
     PRC_CONT_YN: string;
     BUY_REQ_YN: string;
     INP_LIST_CD: string;
     SELF_PROD_CD: string;
     PUBL_EFT: string;
     SNUH_EFT: string;
     USE_DEPT_STCK_FLG: string;
     POSI_CD: string;
     CHK_YN: string;
     SAVE_CLS: string;
     REQ_PERS_NO: string;
     UPDT_DTE: string;
     UPDTPS: string;
     PROT_STCK: string;
     SOME_STCK: string;
     MAKER_COUNT: string;
     CHO_RANK: Variant;
     MAKER_CHO: Variant;
     StateFlag: Variant;
     PREORDER_YN: string;
     DEL_YN: string): LongInt;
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
               if CONV_QTY = '' then
                    CONV_QTY := '0';
               if LST_PRC = '' then
                    LST_PRC := '0';
               (*물품코드 수정 *)
               Result := upd_GEMTCDIT (ASSET_CLS, MTR_CD, MTR_SUBCD,
                    MGT_DEPT, ACCT_CD, MTR_FRCT_CLS, DRUG_MGT_CLS, EDI_NO, INS_CLS, FEECD, SUGA_DTE, FRM_CLS,
                    DRUG_CLS, VENDOR_CD, MAKER_CD, MTR_NM_KOR, MTR_NM_ENG2, MTR_NM_ENG1, SZ, UNT, CASE_UNT, CONV_QTY,
                    DCMAL_YN, LST_PRC, LST_CONT_DTE, LAST_CONT_EDTE, PRC_CONT_YN,
                    BUY_REQ_YN, INP_LIST_CD, SELF_PROD_CD, PUBL_EFT, SNUH_EFT, USE_DEPT_STCK_FLG, '', POSI_CD,
                    CHK_YN, '', '', SAVE_CLS, '0', REQ_PERS_NO, UPDT_DTE, UPDTPS, '0', PREORDER_YN, DEL_YN);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               (*물품코드 변경이력테이블 insert *)
               Result := ins_GEMTRCLT (ASSET_CLS, MTR_CD, MTR_SUBCD, CHA_DTETM,
                    MGT_DEPT, ACCT_CD, MTR_FRCT_CLS, DRUG_MGT_CLS, EDI_NO, INS_CLS,
                    FEECD, SUGA_DTE, FRM_CLS, DRUG_CLS, VENDOR_CD, MAKER_CD,
                    MTR_NM_KOR, MTR_NM_ENG2, MTR_NM_ENG1, SZ, UNT, CASE_UNT, CONV_QTY,
                    DCMAL_YN, LST_PRC, LST_CONT_DTE, LAST_CONT_EDTE, PRC_CONT_YN,
                    BUY_REQ_YN, INP_LIST_CD, SELF_PROD_CD, PUBL_EFT, SNUH_EFT, USE_DEPT_STCK_FLG, '', POSI_CD,
                    CHK_YN, '', '', SAVE_CLS, '0', REQ_PERS_NO, '', '', UPDT_DTE, UPDTPS, '0', PREORDER_YN);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;
               if Trim (USE_UNT) = '' then
                    USE_UNT := UNT; //2004-08-17

               (*자산관리부 재고원장테이블을 수정*)
      //2005-01-26         Result := upd_GEMDPSRT( '0', '0', '0', '0', PROT_STCK, SOME_STCK, '0', '0', USE_UNT, USE_CONV_QTY, ASSET_CLS, MTR_CD, MTR_SUBCD);
               Result := upd_GEMDPSRT (PROT_STCK, SOME_STCK, USE_UNT, USE_CONV_QTY, ASSET_CLS, MTR_CD, MTR_SUBCD);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               if StrToIntDef (MAKER_COUNT, 0) > 0 then
               begin
                    for liInx := 0 to StrToIntDef (MAKER_COUNT, 0) - 1 do
                    begin
                         if StateFlag[liInx] = 'I' then
                         begin
                              Result := ins_GEDRGCPT (ASSET_CLS, MTR_CD, MTR_SUBCD, MAKER_CHO[liInx], UPDT_DTE, 'Y', CHO_RANK[liInx]);
                              if Result < 1 then
                              begin
                                   Result := rollback_work (ADOQuery9);
                                   Result := 0;
                                   Exit;
                              end;
                         end
                         else if StateFlag[liInx] = 'E' then
                         begin
                              Result := upd_GEDRGCPT (UPDT_DTE, 'Y', CHO_RANK[liInx], ASSET_CLS, MTR_CD, MTR_SUBCD, MAKER_CHO[liInx]);
                              if Result < 1 then
                              begin
                                   Result := rollback_work (ADOQuery9);
                                   Result := 0;
                                   Exit;
                              end;
                         end;
                    end;
               end;

               (*  MDVan 전송 : 약품코드 등록  *)
               Result := ge1_ez_module_Material (
                    ASSET_CLS, MTR_CD, MTR_SUBCD, CHA_DTETM, MGT_DEPT, ACCT_CD,
                    MTR_FRCT_CLS, DRUG_MGT_CLS, EDI_NO, INS_CLS, FEECD, SUGA_DTE, FRM_CLS, DRUG_CLS,
                    VENDOR_CD, MAKER_CD, MTR_NM_KOR, MTR_NM_ENG2,
                    MTR_NM_ENG1, SZ, UNT, CASE_UNT, CONV_QTY, DCMAL_YN, LST_PRC,
                    LST_CONT_DTE, LAST_CONT_EDTE, PRC_CONT_YN, BUY_REQ_YN,
                    INP_LIST_CD, PUBL_EFT, SELF_PROD_CD, USE_DEPT_STCK_FLG,
                    '', POSI_CD, CHK_YN, '', SAVE_CLS, '0', REQ_PERS_NO,
                    UPDT_DTE, UPDTPS, PROT_STCK, SOME_STCK, '', '0', 'U', PREORDER_YN);

               (* 전송이 안된경우 해당 약품코드 등록을 ROLLBACK 시킨다. *)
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

(*ge1_t_04_060-약품코드삭제*)

function ge1_t_04_062 (ASSET_CLS: string;
     MTR_CD: string;
     MTR_SUBCD: string;
     CHA_DTETM: string;
     MGT_DEPT: string;
     ACCT_CD: string;
     MTR_FRCT_CLS: string;
     DRUG_MGT_CLS: string;
     EDI_NO: string;
     INS_CLS: string;
     FEECD: string;
     SUGA_DTE: string;
     FRM_CLS: string;
     DRUG_CLS: string;
     VENDOR_CD: string;
     MAKER_CD: string;
     MTR_NM_KOR: string;
     MTR_NM_ENG2: string;
     MTR_NM_ENG1: string;
     SZ: string;
     UNT: string;
     CASE_UNT: string;
     CONV_QTY: string;
     DCMAL_YN: string;
     LST_PRC: string;
     LST_CONT_DTE: string;
     LAST_CONT_EDTE: string;
     PRC_CONT_YN: string;
     BUY_REQ_YN: string;
     INP_LIST_CD: string;
     SELF_PROD_CD: string;
     PUBL_EFT: string;
     SNUH_EFT: string;
     USE_DEPT_STCK_FLG: string;
     POSI_CD: string;
     CHK_YN: string;
     SAVE_CLS: string;
     REQ_PERS_NO: string;
     DEL_YN: string;
     DEL_DTE: string;
     UPDT_DTE: string;
     UPDTPS: string;
     PROT_STCK: string;
     SOME_STCK: string;
     MAKER_COUNT: string;
     CHO_RANK: Variant;
     MAKER_CHO: Variant;
     StateFlag: Variant;
     PREORDER_YN: string): LongInt;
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
               if CONV_QTY = '' then
                    CONV_QTY := '0';
               if LST_PRC = '' then
                    LST_PRC := '0';

               Result := delGEMTINIT ('', MGT_DEPT, ASSET_CLS, MTR_CD, MTR_SUBCD);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               SQL.Clear;
               lsStep := '물품코드 정보테이블[GEMTCDIT] 삭제 ';
               SQL.Text := ' delete from GEMTCDIT                               '
                    + ' where ASSET_CLS            = ''' + ASSET_CLS + ''''
                    + '   and MTR_CD               = ''' + MTR_CD + ''''
                    + '   and MTR_SUBCD            = ''' + MTR_SUBCD + '''';
               ExecSQL;

               (*----------- 물품코드 변경이력테이블 insert ------------*)
               Result := ins_GEMTRCLT (ASSET_CLS, MTR_CD, MTR_SUBCD, CHA_DTETM,
                    MGT_DEPT, ACCT_CD, MTR_FRCT_CLS, DRUG_MGT_CLS, EDI_NO, INS_CLS, FEECD, SUGA_DTE, FRM_CLS, DRUG_CLS,
                    VENDOR_CD, MAKER_CD, MTR_NM_KOR, MTR_NM_ENG2, MTR_NM_ENG1, SZ, UNT, CASE_UNT, CONV_QTY,
                    DCMAL_YN, LST_PRC, LST_CONT_DTE, LAST_CONT_EDTE, PRC_CONT_YN,
                    BUY_REQ_YN, INP_LIST_CD, SELF_PROD_CD, PUBL_EFT, SNUH_EFT,
                    USE_DEPT_STCK_FLG, '', POSI_CD, CHK_YN, '', '', SAVE_CLS, '0', REQ_PERS_NO, DEL_YN, DEL_DTE, UPDT_DTE, UPDTPS, '0', PREORDER_YN);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               (*자산관리부재고원장 테이블  delete*)
               Result := del_GEMDPSRT (ASSET_CLS, MTR_CD, MTR_SUBCD);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               (*이동평균단가 테이블 delete*)
               Result := del_GEMAVPRT (ASSET_CLS, MTR_CD, MTR_SUBCD);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               (*자산괸리부 일통계 테이블 delete*)
               Result := del_GEMTSTDT (ASSET_CLS, MTR_CD, MTR_SUBCD);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               if StrToIntDef (MAKER_COUNT, 0) > 0 then
               begin
                    for liInx := 0 to StrToIntDef (MAKER_COUNT, 0) - 1 do
                    begin
                         SQL.Clear;
                         lsStep := '약품선정회사 테이블등록[GEDRGCPT] 삭제 ';
                         SQL.Text := ' delete from GEDRGCPT                        '
                              + ' where ASSET_CLS     = ''' + ASSET_CLS + ''''
                              + '   and MTR_CD        = ''' + MTR_CD + ''''
                              + '   and MTR_SUBCD     = ''' + MTR_SUBCD + ''''
                              + '   and MAKER_CD      = ''' + MAKER_CD[liInx] + '''';

                         ExecSQL;
                    end;
               end;

               (*  MDVan 전송 : 약품코드 등록  *)
               Result := ge1_ez_module_Material (
                    ASSET_CLS, MTR_CD, MTR_SUBCD, CHA_DTETM, MGT_DEPT, ACCT_CD,
                    MTR_FRCT_CLS, DRUG_MGT_CLS, EDI_NO, INS_CLS, FEECD, SUGA_DTE, FRM_CLS, DRUG_CLS,
                    VENDOR_CD, MAKER_CD, MTR_NM_KOR, MTR_NM_ENG2,
                    MTR_NM_ENG1, SZ, UNT, CASE_UNT, CONV_QTY, DCMAL_YN, LST_PRC,
                    LST_CONT_DTE, LAST_CONT_EDTE, PRC_CONT_YN, BUY_REQ_YN,
                    INP_LIST_CD, PUBL_EFT, SELF_PROD_CD, USE_DEPT_STCK_FLG,
                    '', POSI_CD, CHK_YN, '', SAVE_CLS, '0', REQ_PERS_NO,
                    UPDT_DTE, UPDTPS, PROT_STCK, SOME_STCK, '', '0', 'D', PREORDER_YN);

               (* 전송이 안된경우 해당 약품코드 등록을 ROLLBACK 시킨다. *)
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

function ge1_t_04_063 (VENDOR_CD: string;
     CHA_DTETM: string;
     VENDOR_NM: string;
     REG_DEPT_CD: string;
     REG_USR: string;
     REGDTE: string;
     VALID: string;
     BIZSNO: string;
     PRESI: string;
     ADDR: string;
     ZIPCODE: string;
     PHONE1: string;
     PHONE2: string;
     FAX1: string;
     FAX2: string;
     BIZ_CLS: string;
     BIZ_TYPE: string;
     EMAIL: string;
     VENDOR_CLS_CD: string;
     MGT_DEPT_COUNT: string;
     MGT_DEPT: Variant;
     OLD_MGT_DEPT: Variant;
     StateFlag: Variant): LongInt;
var
     liInx: Integer;
     ADOQuery9: TADOQuery;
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
               Close;
               SQL.Clear;
               lsStep := '거래처정보 테이블[GEVNDIFT] 등록 ';
               SQL.Text := 'insert into GEVNDIFT(  VENDOR_CD       '
                    + '                     , VENDOR_NM       '
                    + '                     , REG_DEPT_CD     '
                    + '                     , REG_USR         '
                    + '                     , REGDTE          '
                    + '                     , VALID           '
                    + '                     , BIZSNO          '
                    + '                     , PRESI           '
                    + '                     , ADDR            '
                    + '                     , ZIPCODE         '
                    + '                     , PHONE1          '
                    + '                     , PHONE2          '
                    + '                     , FAX1            '
                    + '                     , FAX2            '
                    + '                     , BIZ_CLS         '
                    + '                     , BIZ_TYPE        '
                    + '                     , EMAIL           '
                    + '                     , VENDOR_CLS_CD   '
                    + '		             )                       '
                    + '            values(                    '
                    + '                     rtrim(''' + VENDOR_CD + ''') '
                    + '                   , rtrim(''' + VENDOR_NM + ''') '
                    + '                   , rtrim(''' + REG_DEPT_CD + ''') '
                    + '                   , rtrim(''' + REG_USR + ''') '
                    + '                   , rtrim(''' + REGDTE + ''') '
                    + '                   , rtrim(''' + VALID + ''') '
                    + '                   , rtrim(''' + BIZSNO + ''') '
                    + '                   , rtrim(''' + PRESI + ''') '
                    + '                   , rtrim(''' + ADDR + ''') '
                    + '                   , rtrim(''' + ZIPCODE + ''') '
                    + '                   , rtrim(''' + PHONE1 + ''') '
                    + '                   , rtrim(''' + PHONE2 + ''') '
                    + '                   , rtrim(''' + FAX1 + ''') '
                    + '                   , rtrim(''' + FAX2 + ''') '
                    + '                   , rtrim(''' + BIZ_CLS + ''') '
                    + '                   , rtrim(''' + BIZ_TYPE + ''') '
                    + '                   , rtrim(''' + EMAIL + ''') '
                    + '                   , rtrim(''' + VENDOR_CLS_CD + ''') '
                    + '                  )';

               ExecSQL;

               (*거래처 변경이력 등록*)
               Result := ins_GEVENCLT (VENDOR_CD, CHA_DTETM, VENDOR_NM, REG_DEPT_CD, REG_USR,
                    REGDTE, VALID, BIZSNO, PRESI, ADDR, ZIPCODE, PHONE1,
                    PHONE2, FAX1, FAX2, BIZ_CLS, BIZ_TYPE, EMAIL, VENDOR_CLS_CD);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               (*관리부서별 거래처 테이블 수정시킨다.*)
               if StrToIntDef (MGT_DEPT_COUNT, 0) > 0 then
               begin
                    for liInx := 0 to StrToIntDef (MGT_DEPT_COUNT, 0) - 1 do
                    begin
                         if StateFlag[liInx] = 'I' then
                         begin
                              Result := ins_GEMDVNDT (MGT_DEPT[liInx], VENDOR_CD);
                              if Result < 1 then
                              begin
                                   Result := rollback_work (ADOQuery9);
                                   Result := 0;
                                   Exit;
                              end;
                         end
                         else if StateFlag[liInx] = 'E' then
                         begin
                              Result := upd_GEMDVNDT (OLD_MGT_DEPT[liInx], VENDOR_CD, MGT_DEPT[liInx], VENDOR_CD);
                              if Result < 1 then
                              begin
                                   Result := rollback_work (ADOQuery9);
                                   Result := 0;
                                   Exit;
                              end;
                         end;
                    end;
               end;

               (*  MDVan 전송 : 거래처//제조사 등록  *)
               Result := ge1_ez_module_Vendor (VENDOR_CD, VENDOR_NM, '', REG_DEPT_CD, VALID, BIZSNO,
                    PRESI, ADDR, ZIPCODE, PHONE1, PHONE2, FAX1, FAX2,
                    BIZ_CLS, BIZ_TYPE, EMAIL, '', 'I', 'V');

               (* 전송이 안된경우 해당 거래처//제조사 등록을 ROLLBACK 시킨다. *)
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

function ge1_t_04_064 (VENDOR_CD: string;
     CHA_DTETM: string;
     VENDOR_NM: string;
     REG_DEPT_CD: string;
     REG_USR: string;
     REGDTE: string;
     VALID: string;
     BIZSNO: string;
     PRESI: string;
     ADDR: string;
     ZIPCODE: string;
     PHONE1: string;
     PHONE2: string;
     FAX1: string;
     FAX2: string;
     BIZ_CLS: string;
     BIZ_TYPE: string;
     EMAIL: string;
     VENDOR_CLS_CD: string;
     MGT_DEPT_COUNT: string;
     MGT_DEPT: Variant;
     OLD_MGT_DEPT: Variant;
     StateFlag: Variant): LongInt;
var
     liInx: Integer;
     ADOQuery9: TADOQuery;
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
               (*거래처 테이블 수정*)
               Result := upd_GEVNDIFT (VENDOR_NM, REG_DEPT_CD, REG_USR,
                    REGDTE, VALID, BIZSNO, PRESI, ADDR, ZIPCODE, PHONE1,
                    PHONE2, FAX1, FAX2, BIZ_CLS, BIZ_TYPE, EMAIL, VENDOR_CLS_CD, VENDOR_CD);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               (*거래처 변경이력 등록*)
               Result := ins_GEVENCLT (VENDOR_CD, CHA_DTETM, VENDOR_NM, REG_DEPT_CD, REG_USR,
                    REGDTE, VALID, BIZSNO, PRESI, ADDR, ZIPCODE, PHONE1,
                    PHONE2, FAX1, FAX2, BIZ_CLS, BIZ_TYPE, EMAIL, VENDOR_CLS_CD);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               (*관리부서별 거래처 테이블 수정시킨다.*)
               if StrToIntDef (MGT_DEPT_COUNT, 0) > 0 then
               begin
                    for liInx := 0 to StrToIntDef (MGT_DEPT_COUNT, 0) - 1 do
                    begin
                         if StateFlag[liInx] = 'I' then
                         begin
                              Result := ins_GEMDVNDT (MGT_DEPT[liInx], VENDOR_CD);
                              if Result < 1 then
                              begin
                                   Result := rollback_work (ADOQuery9);
                                   Result := 0;
                                   Exit;
                              end;
                         end
                         else if StateFlag[liInx] = 'E' then
                         begin
                              Result := upd_GEMDVNDT (OLD_MGT_DEPT[liInx], VENDOR_CD, MGT_DEPT[liInx], VENDOR_CD);
                              if Result < 1 then
                              begin
                                   Result := rollback_work (ADOQuery9);
                                   Result := 0;
                                   Exit;
                              end;
                         end;
                    end;
               end;
               { 2005-02-03 거래처 수정은 이지메디컴에 보내지 않도록 -김진만요청
               (*  MDVan 전송 : 거래처//제조사 등록  *)
                Result := ge1_ez_module_Vendor(VENDOR_CD, VENDOR_NM, '', REG_DEPT_CD, VALID, BIZSNO,
                                             PRESI, ADDR, ZIPCODE, PHONE1, PHONE2, FAX1, FAX2,
                                             BIZ_CLS, BIZ_TYPE, EMAIL, '', 'U', 'V');

                (* 전송이 안된경우 해당 거래처//제조사 등록을 ROLLBACK 시킨다. *)
                if Result < 1 then
                begin
                   Result := rollback_work(ADOQuery9);
                   Result := 0;
                   Exit;
                end;
                }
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

function ge1_t_04_065 (VENDOR_CD: string;
     CHA_DTETM: string;
     VENDOR_NM: string;
     REG_DEPT_CD: string;
     REG_USR: string;
     REGDTE: string;
     VALID: string;
     BIZSNO: string;
     PRESI: string;
     ADDR: string;
     ZIPCODE: string;
     PHONE1: string;
     PHONE2: string;
     FAX1: string;
     FAX2: string;
     BIZ_CLS: string;
     BIZ_TYPE: string;
     EMAIL: string;
     VENDOR_CLS_CD: string;
     MGT_DEPT_COUNT: string;
     MGT_DEPT: Variant;
     StateFlag: Variant): LongInt;
var
     liInx: Integer;
     ADOQuery9: TADOQuery;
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
               (*거래처 테이블 VALID='N'으로만 수정*)
               Result := upd_GEVNDIFT (VENDOR_NM, REG_DEPT_CD, REG_USR,
                    REGDTE, 'N', BIZSNO, PRESI, ADDR, ZIPCODE, PHONE1,
                    PHONE2, FAX1, FAX2, BIZ_CLS, BIZ_TYPE, EMAIL, VENDOR_CLS_CD, VENDOR_CD);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               (*거래처 변경이력 등록*)
               Result := ins_GEVENCLT (VENDOR_CD, CHA_DTETM, VENDOR_NM, REG_DEPT_CD, REG_USR,
                    REGDTE, VALID, BIZSNO, PRESI, ADDR, ZIPCODE, PHONE1,
                    PHONE2, FAX1, FAX2, BIZ_CLS, BIZ_TYPE, EMAIL, VENDOR_CLS_CD);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               (*관리부서별 거래처 테이블 삭제시킨다.*)
               if StrToIntDef (MGT_DEPT_COUNT, 0) > 0 then
               begin
                    for liInx := 0 to StrToIntDef (MGT_DEPT_COUNT, 0) - 1 do
                    begin
                         SQL.Clear;
                         lsStep := '관리부서별 거래처 테이블[GEMDVNDT] 삭제 ';
                         SQL.Text := ' delete GEMDVNDT                                     '
                              + ' where                                               '
                              + '       MANA_DEPT_CD = ''' + MGT_DEPT[liInx] + ''''
                              + '   and VENDOR_CD    = ''' + VENDOR_CD + '''';

                         ExecSQL;
                    end;
               end;

               (*  MDVan 전송 : 거래처//제조사 등록  *)
               (*거래처 테이블 VALID='N'으로만 수정*)
               Result := ge1_ez_module_Vendor (VENDOR_CD, VENDOR_NM, '', REG_DEPT_CD, 'N', BIZSNO,
                    PRESI, ADDR, ZIPCODE, PHONE1, PHONE2, FAX1, FAX2,
                    BIZ_CLS, BIZ_TYPE, EMAIL, '', 'U', 'V');

               (* 전송이 안된경우 해당 거래처//제조사 등록을 ROLLBACK 시킨다. *)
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

function ge1_t_04_066 (VENDOR_CD: string;
     CHA_DTETM: string;
     VENDOR_NM: string;
     REG_DEPT_CD: string;
     REG_USR: string;
     REGDTE: string;
     VALID: string;
     BIZSNO: string;
     PRESI: string;
     ADDR: string;
     ZIPCODE: string;
     PHONE1: string;
     PHONE2: string;
     FAX1: string;
     FAX2: string;
     BIZ_CLS: string;
     BIZ_TYPE: string;
     EMAIL: string;
     VENDOR_CLS_CD: string;
     MGT_DEPT_COUNT: string;
     MGT_DEPT: Variant;
     StateFlag: Variant): LongInt;
begin

end;

function ge1_t_04_067 (MAKER_CD: string;
     MAKER_NM: string;
     NAT_YN: string;
     BIZNO: string;
     PRESI: string;
     ADDR: string;
     ZIPCODE: string;
     PHONE1: string;
     PHONE2: string;
     FAX1: string;
     FAX2: string;
     BIZ_CLS: string;
     BIZ_TYPE: string;
     EMAIL: string;
     ID: string;
     USER_DATE: string;
     MGT_DEPT_COUNT: string;
     MGT_DEPT: Variant;
     OLD_MGT_DEPT: Variant;
     StateFlag: Variant): LongInt;
var
     liInx: Integer;
     ADOQuery9: TADOQuery;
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
               Close;
               SQL.Clear;
               lsStep := '제조회사 테이블[GEMANCOT] 추가 ';
               SQL.Text := 'insert into GEMANCOT(MAKER_CD,MAKER_NM ,NAT_YN,BIZNO,PRESI,ZIPCODE,ADDR,'
                    + '                     EMAIL,PHONE1,PHONE2,FAX1,FAX2,BIZ_CLS,BIZ_TYPE,ID,USER_DATE)'
                    + '            values(  rtrim(''' + MAKER_CD + ''') '
                    + '                   , rtrim(''' + MAKER_NM + ''') '
                    + '                   , rtrim(''' + NAT_YN + ''') '
                    + '                   , rtrim(''' + BIZNO + ''') '
                    + '                   , rtrim(''' + PRESI + ''') '
                    + '                   , rtrim(''' + ZIPCODE + ''') '
                    + '                   , rtrim(''' + ADDR + ''') '
                    + '                   , rtrim(''' + EMAIL + ''') '
                    + '                   , rtrim(''' + PHONE1 + ''') '
                    + '                   , rtrim(''' + PHONE2 + ''') '
                    + '                   , rtrim(''' + FAX1 + ''') '
                    + '                   , rtrim(''' + FAX2 + ''') '
                    + '                   , rtrim(''' + BIZ_CLS + ''') '
                    + '                   , rtrim(''' + BIZ_TYPE + ''') '
                    + '                   , rtrim(''' + ID + ''') '
                    + '                   , rtrim(''' + USER_DATE + ''') '
                    + '                  )';
               ExecSQL;

               (*관리부서별 제조회사 테이블 수정시킨다.*)
               if StrToIntDef (MGT_DEPT_COUNT, 0) > 0 then
               begin
                    for liInx := 0 to StrToIntDef (MGT_DEPT_COUNT, 0) - 1 do
                    begin
                         if StateFlag[liInx] = 'I' then
                         begin
                              Result := ins_GEMDMKRT (MGT_DEPT[liInx], MAKER_CD);
                              if Result < 1 then
                              begin
                                   Result := rollback_work (ADOQuery9);
                                   Result := 0;
                                   Exit;
                              end;
                         end
                         else if StateFlag[liInx] = 'E' then
                         begin
                              //2004-07-08 OLD_MGT_DEPT추가
                              Result := upd_GEMDMKRT (OLD_MGT_DEPT[liInx], MAKER_CD, MGT_DEPT[liInx], MAKER_CD);
                              if Result < 1 then
                              begin
                                   Result := rollback_work (ADOQuery9);
                                   Result := 0;
                                   Exit;
                              end;

                         end;
                    end;
               end;
               (*  MDVan 전송 : 거래처//제조사 등록  *)
               Result := ge1_ez_module_Vendor (MAKER_CD, MAKER_NM, NAT_YN, '', '', BIZNO,
                    PRESI, ADDR, ZIPCODE, PHONE1, PHONE2, FAX1, FAX2,
                    BIZ_CLS, BIZ_TYPE, EMAIL, ID, 'I', 'M');

               (* 전송이 안된경우 해당 거래처//제조사 등록을 ROLLBACK 시킨다. *)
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

function ge1_t_04_068 (MAKER_CD: string;
     MAKER_NM: string;
     NAT_YN: string;
     BIZNO: string;
     PRESI: string;
     ADDR: string;
     ZIPCODE: string;
     PHONE1: string;
     PHONE2: string;
     FAX1: string;
     FAX2: string;
     BIZ_CLS: string;
     BIZ_TYPE: string;
     EMAIL: string;
     ID: string;
     USER_DATE: string;
     MGT_DEPT_COUNT: string;
     MGT_DEPT: Variant;
     OLD_MGT_DEPT: Variant;
     StateFlag: Variant): LongInt;
var
     liInx: Integer;
     lsSTep: string;
     ADOQuery9: TADOQuery;
begin
     Result := 0;
     lsStep := '';

     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          Result := begin_work (ADOQuery9);
          with ADOQuery9 do
          begin
               Close;
               SQL.Clear;
               lsSTep := '제조회사 테이블[GEMANCOT] 수정 ';
               SQL.Text := 'UPDATE GEMANCOT   Set '
                    + '       MAKER_NM       = rtrim(''' + MAKER_NM + ''') ,'
                    + '       NAT_YN         = rtrim(''' + NAT_YN + ''') ,'
                    + '       BIZNO          = rtrim(''' + BIZNO + ''') ,'
                    + '       PRESI          = rtrim(''' + PRESI + ''') ,'
                    + '       ZIPCODE        = rtrim(''' + ZIPCODE + ''') ,'
                    + '       ADDR           = rtrim(''' + ADDR + ''') ,'
                    + '       EMAIL          = rtrim(''' + EMAIL + ''') ,'
                    + '       PHONE1         = rtrim(''' + PHONE1 + ''') ,'
                    + '       PHONE2         = rtrim(''' + PHONE2 + ''') ,'
                    + '       FAX1           = rtrim(''' + FAX1 + ''') ,'
                    + '       FAX2           = rtrim(''' + FAX2 + ''') ,'
                    + '       BIZ_CLS        = rtrim(''' + BIZ_CLS + ''') ,'
                    + '       BIZ_TYPE       = rtrim(''' + BIZ_TYPE + ''') ,'
                    + '       ID             = rtrim(''' + ID + ''') ,'
                    + '       USER_DATE      = rtrim(''' + USER_DATE + ''')  '
                    + ' WHERE MAKER_CD  = rtrim(''' + MAKER_CD + ''')       ';
               ExecSQL;

               (*관리부서별 제조회사 테이블 수정시킨다.*)
               if StrToIntDef (MGT_DEPT_COUNT, 0) > 0 then
               begin
                    for liInx := 0 to StrToIntDef (MGT_DEPT_COUNT, 0) - 1 do
                    begin
                         if StateFlag[liInx] = 'I' then
                         begin
                              Result := ins_GEMDMKRT (MGT_DEPT[liInx], MAKER_CD);
                              if Result < 1 then
                              begin
                                   Result := rollback_work (ADOQuery9);
                                   Result := 0;
                                   Exit;
                              end;
                         end
                         else if StateFlag[liInx] = 'E' then
                         begin
                              //2004-07-08 OLD_MGT_DEPT추가
                              Result := upd_GEMDMKRT (OLD_MGT_DEPT[liInx], MAKER_CD, MGT_DEPT[liInx], MAKER_CD);
                              if Result < 1 then
                              begin
                                   Result := rollback_work (ADOQuery9);
                                   Result := 0;
                                   Exit;
                              end;
                         end;
                    end;
               end;

               (*  MDVan 전송 : 거래처//제조사 등록  *)
               Result := ge1_ez_module_Vendor (MAKER_CD, MAKER_NM, NAT_YN, '', '', BIZNO,
                    PRESI, ADDR, ZIPCODE, PHONE1, PHONE2, FAX1, FAX2,
                    BIZ_CLS, BIZ_TYPE, EMAIL, ID, 'U', 'M');

               (* 전송이 안된경우 해당 거래처//제조사 등록을 ROLLBACK 시킨다. *)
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

function ge1_t_04_069 (MAKER_CD: string;
     MAKER_NM: string;
     NAT_YN: string;
     BIZNO: string;
     PRESI: string;
     ADDR: string;
     ZIPCODE: string;
     PHONE1: string;
     PHONE2: string;
     FAX1: string;
     FAX2: string;
     BIZ_CLS: string;
     BIZ_TYPE: string;
     EMAIL: string;
     ID: string;
     USER_DATE: string;
     MGT_DEPT_COUNT: string;
     MGT_DEPT: Variant;
     StateFlag: Variant): LongInt;
var
     liInx: Integer;
     ADOQuery9: TADOQuery;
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
               Close;
               SQL.Clear;
               lsStep := '제조회사 테이블[GEMANCOT] 삭제 ';
               SQL.Text := 'DELETE FROM GEMANCOT '
                    + '	WHERE MAKER_CD = ''' + MAKER_CD + '''';
               ExecSQL;

               (*관리부서별 거래처 테이블 삭제시킨다.*)
               if StrToIntDef (MGT_DEPT_COUNT, 0) > 0 then
               begin
                    for liInx := 0 to StrToIntDef (MGT_DEPT_COUNT, 0) - 1 do
                    begin
                         SQL.Clear;
                         lsStep := '관리부서별 제조회사[GEMDMKRT] 테이블 ';
                         SQL.Text := ' DELETE FROM GEMDMKRT                           '
                              + ' WHERE MGT_DEPT_CD = ''' + MGT_DEPT[liInx] + ''''
                              + '   and MAKER_CD    = ''' + MAKER_CD + '''';

                         ExecSQL;
                    end;
               end;

          end;
          (*  MDVan 전송 : 거래처//제조사 등록  *)
          Result := ge1_ez_module_Vendor (MAKER_CD, MAKER_NM, NAT_YN, '', '', BIZNO,
               PRESI, ADDR, ZIPCODE, PHONE1, PHONE2, FAX1, FAX2,
               BIZ_CLS, BIZ_TYPE, EMAIL, ID, 'D', 'M');

          (* 전송이 안된경우 해당 거래처//제조사 등록을 ROLLBACK 시킨다. *)
          if Result < 1 then
          begin
               Result := rollback_work (ADOQuery9);
               Result := 0;
               Exit;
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

end.
