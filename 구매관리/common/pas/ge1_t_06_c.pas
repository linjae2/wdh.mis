unit ge1_t_06_c;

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

procedure gem_ins_GEMDPOCT01 (TOUT_CLS, DEPT_CD, YR, lsNextSeq, RECE_DEPT_CD, SUB_DOC_NO,
     TOUT_DTE, MTR_CNT, TOT_MONY, TOUT_CLS_CD, EQUIP_MGTNO, ID, USER_DATE: string);
procedure gem_ins_GEMDPODT01 (TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO, ASSET_CLS,
     MTR_CD, MTR_SUBCD, QTY,
     DMD_QTY: string); //atof(DMD_QTY[i])

procedure gem_upd_GEMDPODT01 (ASSET_CLS, MTR_CD, MTR_SUBCD, QTY,
     DMD_QTY, TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO: string);

procedure gem_upd_GEMDPOCT01 (RECE_DEPT_CD, SUB_DOC_NO,
     TOUT_DTE, MTR_CNT, TOT_MONY, TOUT_CLS_CD, EQUIP_MGTNO, ID, USER_DATE,
     TOUT_CLS, DEPT_CD, YR, SEQ: string);
function gem_sel_GEMDPODT01 (TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO, ASSET_CLS,
     MTR_CD, MTR_SUBCD: string): Integer;
procedure geb_ins_GEBRCMST (BUY_CLS, DEPT_CD, YR, nextSEQ, DTE, TOT_MONY, MTR_CNT,
     BUY_REQ_RSN, REG_CD, BUY_REQ_CLS, DTE_F, DTE_T, ID, USER_DATE: string);
procedure geb_ins_GEBRDEST (BUY_CLS, DEPT_CD, YR, nextSEQ, LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD, CASE_UNT, CONV_QTY, DTE, ACCT_CD, CURR_STCK_QTY,
     AUTH_QTY, MAYB_PRC, MONY, VENDOR_CD: string);
procedure geb_upd_GEBRCMST (DTE, TOT_MONY, MTR_CNT, BUY_REQ_RSN, REG_CD, BUY_REQ_CLS,
     ID, USER_DATE, BUY_CLS, DEPT_CD, YR, SEQ: string);
procedure geb_upd_GEBRDEST (ASSET_CLS, MTR_CD, MTR_SUBCD, CASE_UNT, CONV_QTY, REQ_DTE, ACCT_CD, CURR_STCK_QTY, AUTH_QTY, MAYB_PRC,
     MONY, VENDOR_CD, BUY_CLS, DEPT_CD, YR, SEQ, LINE_NO: string);
procedure geb_del_GEBRDEST01 (BUY_CLS, DEPT_CD, YR, SEQ: string);
procedure geb_del_GEBRCMST (BUY_CLS, DEPT_CD, YR, SEQ: string);

//선납 반납불출
function ins_GESOTCMT (TOUT_CLS, DEPT_CD, YR, SEQ, RECE_DEPT_CD, SUB_DOC_NO,
     TOUT_DTE, MTR_CNT, TOT_MONY, TOUT_CLS_CD, BACK_RSN, ID, USER_DATE, IP_SEQ: string): Integer;
function ins_GESOTDET (TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD, QTY, DMD_QTY: string): Integer;

(*자산관리부불출공통  테이블 생성 *)
function ins_GEMDPOCT (TOUT_CLS, DEPT_CD, YR, SEQ, RECE_DEPT_CD, SUB_DOC_NO,
     TOUT_DTE, MTR_CNT, TOT_MONY, TOUT_CLS_CD, BACK_RSN, ID, USER_DATE, IP_SEQ: string): Integer;

(*자산관리부불출공통  테이블 수정 *)
function upd_GEMDPOCT (RECE_DEPT_CD, SUB_DOC_NO, TOUT_DTE, MTR_CNT, TOT_MONY, TOUT_CLS_CD, EQUIP_MGTNO,
     BACK_RSN, ID, USER_DATE, TOUT_CLS, DEPT_CD, YR, SEQ: string): Integer;
//선납
function upd_GESOTCMT (RECE_DEPT_CD, SUB_DOC_NO, TOUT_DTE, MTR_CNT, TOT_MONY, TOUT_CLS_CD, EQUIP_MGTNO,
     BACK_RSN, ID, USER_DATE, TOUT_CLS, DEPT_CD, YR, SEQ: string): Integer;

(*자산관리부불출공통  테이블 삭제 *)
function del_GEMDPOCT (TOUT_CLS, DEPT_CD, YR, SEQ: string): Integer;
//선납
function del_GESOTCMT (TOUT_CLS, DEPT_CD, YR, SEQ: string): Integer;

(*자산관리부불출명세  테이블 수정 *)
function upd_GEMDPODT (ASSET_CLS, MTR_CD, MTR_SUBCD, QTY, DMD_QTY, TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO: string): Integer;
//선납
function upd_GESOTDET (ASSET_CLS, MTR_CD, MTR_SUBCD, QTY, DMD_QTY, TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO: string): Integer;

(*자산관리부불출명세  테이블 삭제 *)
function del_GEMDPODT (TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO: string): Integer;
//선납
function del_GESOTDET (TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO: string): Integer;

(*자산관리부불출명세  테이블 생성 *)
function ins_GEMDPODT (TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD, QTY, DMD_QTY: string): Integer;

(*사용부서불출번호를 조회 from  자산관리부 입고의 참조장표 *)
function sel_GEMDPICT (MGT_CLS, MGT_DEPT_CD, MGT_YR, MGT_SEQ: string;
     var IN_CLS: string; var IN_DEPT: string; var IN_YR: string; var IN_SEQ: string): Integer;

(*사용부서불출공통 수정*)
function upd_GEUSDOCT (BACK_YN, ID, USER_DATE, TOUT_CLS, DEPT_CD, YR, SEQ: string): Integer;

(*입고명세 테이블 Update*)
function upd_GEMDPIDT (QTY, PRC, PUTIN_MONY, PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO: string): Integer;

(*입고공통 테이블 Update*)
function upd_GEMDPICT (PUTIN_DTE, TOT_MONY, MTR_CNT, PUTIN_CLS_CD, DELAY_DAYS, PLACE,
     ID, USER_DATE, PUTIN_CLS, DEPT_CD, YR, SEQ: string): Integer;
(*입고공통 테이블 insert*)
function ins_GEMDPICT (PUTIN_CLS, DEPT_CD, YR, SEQ, SEND_DEPT_CD, VENDOR_CD, SUB_DOC_NO,
     PUTIN_DTE, TOT_MONY, MTR_CNT, PUTIN_CLS_CD, BACK_RSN, PLACE, ID, USER_DATE: string): Integer;
(*입고명세 테이블 insert*)
function ins_GEMDPIDT (PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD,
     QTY, PRC, PUTIN_MONY, MAKER_CD, CONT_POINT_QTY: string): Integer;
(*입고명세 테이블 삭제*)
function del_GEMDPIDT (PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO: string): Integer;

(*입고공통 테이블 삭제*)
function del_GEMDPICT (PUTIN_CLS, DEPT_CD, YR, SEQ: string): Integer;

function ge1_t_06_048 (ROW_CNT: string;
     USE_CLS: string;
     USE_DEPT_CD: string;
     USE_YR: string;
     USE_SEQ: string;
     MGT_CLS: string;
     MGT_DEPT_CD: string;
     MGT_YR: string;
     MGT_SEQ: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     QTY: Variant;
     QTY_MINUS: Variant;
     AVE_PRC: Variant;
     MONY: Variant;
     MONY_MINUS: Variant;
     StateFlag: Variant;
     ACCT_CD: Variant;
     SUB_DOC_NO_USE: string;
     SUB_DOC_NO_MGT: string;
     BDTE: string;
     TOT_MONY: string;
     MTR_CNT: string;
     ID: string;
     USER_DATE: string;
     FIS_DTE: string;
     YR_MON: string): LongInt;
function ge1_t_06_037 (ROW_CNT: string;
     TOUT_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     RECE_DEPT_CD: string;
     TOUT_DTE: string;
     BACK_RSN: string;
     MTR_CNT: string;
     TOT_MONY: string;
     TOUT_CLS_CD: string;
     ID: string;
     USER_DATE: string;
     TOUT_NO: string;
     FIS_DTE: string;
     YR_MON: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     CURR_STCK_QTY: Variant;
     QTY: Variant;
     QTY_MINUS: Variant;
     TOUT_MONY: Variant;
     TOUT_MONY_MINUS: Variant;
     StateFlag: Variant;
     ACCT_CD: Variant;
     AVE_PRC: Variant): LongInt;
function ge1_t_06_003 (BUY_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     LINE_NO: string;
     MTR_CD: string;
     MONY: string;
     DTE_F: string;
     DTE_T: string): LongInt;
function ge1_t_06_041 (ROW_CNT: string;
     TOUT_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     RECE_DEPT_CD: string;
     TOUT_DTE: string;
     EQUIP_MGTNO: string;
     MTR_CNT: string;
     TOT_MONY: string;
     TOUT_CLS_CD: string;
     ID: string;
     USER_DATE: string;
     TOUT_NO: string;
     FIS_DTE: string;
     YR_MON: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     CURR_STCK_QTY: Variant;
     QTY: Variant;
     QTY_MINUS: Variant;
     TOUT_MONY: Variant;
     TOUT_MONY_MINUS: Variant;
     StateFlag: Variant;
     ACCT_CD: Variant;
     AVE_PRC: Variant): LongInt;
function ge1_t_06_049 (ROW_CNT: string;
     USE_CLS: string;
     USE_DEPT_CD: string;
     USE_YR: string;
     USE_SEQ: string;
     MGT_CLS: string;
     MGT_DEPT_CD: string;
     MGT_YR: string;
     MGT_SEQ: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     QTY: Variant;
     AVE_PRC: Variant;
     MONY: Variant;
     StateFlag: Variant;
     ACCT_CD: Variant;
     SUB_DOC_NO_USE: string;
     SUB_DOC_NO_MGT: string;
     BDTE: string;
     TOT_MONY: string;
     MTR_CNT: string;
     ID: string;
     USER_DATE: string;
     FIS_DTE: string;
     YR_MON: string): LongInt;
function ge1_t_06_038 (ROW_CNT: string;
     TOUT_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     RECE_DEPT_CD: string;
     TOUT_DTE: string;
     BACK_RSN: string;
     MTR_CNT: string;
     TOT_MONY: string;
     TOUT_CLS_CD: string;
     ID: string;
     USER_DATE: string;
     TOUT_NO: string;
     FIS_DTE: string;
     YR_MON: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     CURR_STCK_QTY: Variant;
     QTY: Variant;
     QTY_MINUS: Variant;
     TOUT_MONY: Variant;
     TOUT_MONY_MINUS: Variant;
     StateFlag: Variant;
     ACCT_CD: Variant;
     AVE_PRC: Variant): LongInt;
function ge1_t_06_004 (ROW_CNT: string;
     BUY_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     MTR_CD: Variant;
     DTE_F: string;
     DTE_T: string): LongInt;
function ge1_t_06_042 (ROW_CNT: string;
     TOUT_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     RECE_DEPT_CD: string;
     TOUT_DTE: string;
     EQUIP_MGTNO: string;
     MTR_CNT: string;
     TOT_MONY: string;
     TOUT_CLS_CD: string;
     ID: string;
     USER_DATE: string;
     TOUT_NO: string;
     FIS_DTE: string;
     YR_MON: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     CURR_STCK_QTY: Variant;
     QTY: Variant;
     QTY_MINUS: Variant;
     TOUT_MONY: Variant;
     TOUT_MONY_MINUS: Variant;
     StateFlag: Variant;
     ACCT_CD: Variant;
     AVE_PRC: Variant): LongInt;
function ge1_t_06_035 (ROW_CNT: string;
     TOUT_CLS: string;
     DEPT_CD: string;
     YR: string;
     I_SLP_CLS: string;
     I_DEPT_CD: string;
     I_YR: string;
     RECE_DEPT_CD: string;
     TOUT_DTE: string;
     BACK_RSN: string;
     MTR_CNT: string;
     TOT_MONY: string;
     TOUT_CLS_CD: string;
     ID: string;
     USER_DATE: string;
     TOUT_NO_noseq: string;
     FIS_DTE: string;
     YR_MON: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     CURR_STCK_QTY: Variant;
     QTY: Variant;
     TOUT_MONY: Variant;
     StateFlag: Variant;
     ACCT_CD: Variant;
     AVE_PRC: Variant): LongInt;
function ge1_t_06_001 (ROW_CNT: string;
     BUY_CLS: string;
     DEPT_CD: string;
     YR: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     REQ_DTE: Variant;
     CURR_STCK_QTY: Variant;
     AUTH_QTY: Variant;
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
     ACCT_CD: Variant;
     CASE_UNT: Variant;
     CONV_QTY: Variant;
     VENDOR_CD: Variant;
     DTE_F: string;
     DTE_T: string): LongInt;
function ge1_t_06_039 (ROW_CNT: string;
     TOUT_CLS: string;
     DEPT_CD: string;
     YR: string;
     I_SLP_CLS: string;
     I_DEPT_CD: string;
     I_YR: string;
     RECE_DEPT_CD: string;
     TOUT_DTE: string;
     EQUIP_MGTNO: string;
     MTR_CNT: string;
     TOT_MONY: string;
     TOUT_CLS_CD: string;
     ID: string;
     USER_DATE: string;
     TOUT_NO_noseq: string;
     FIS_DTE: string;
     YR_MON: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     CURR_STCK_QTY: Variant;
     QTY: Variant;
     TOUT_MONY: Variant;
     StateFlag: Variant;
     ACCT_CD: Variant;
     AVE_PRC: Variant): LongInt;
function ge1_t_06_050 (ROW_CNT: string;
     USE_CLS: string;
     USE_DEPT_CD: string;
     USE_YR: string;
     USE_SEQ: string;
     MGT_CLS: string;
     MGT_DEPT_CD: string;
     MGT_YR: string;
     MGT_SEQ: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     QTY: Variant;
     AVE_PRC: Variant;
     MONY: Variant;
     StateFlag: Variant;
     ACCT_CD: Variant;
     SUB_DOC_NO_USE: string;
     SUB_DOC_NO_MGT: string;
     BDTE: string;
     TOT_MONY: string;
     MTR_CNT: string;
     ID: string;
     USER_DATE: string;
     FIS_DTE: string;
     YR_MON: string;
     TOUT_CLS_CD: string;
     SUB_NO_MGT_NoSeq: string;
     BACK_RSN: string): LongInt;
function ge1_t_06_047 (ROW_CNT: string;
     USE_CLS: string;
     USE_DEPT_CD: string;
     USE_YR: string;
     USE_SEQ: string;
     MGT_CLS: string;
     MGT_DEPT_CD: string;
     MGT_YR: string;
     I_SLP_CLS: string;
     I_DEPT_CD: string;
     I_YR: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     QTY: Variant;
     AVE_PRC: Variant;
     MONY: Variant;
     StateFlag: Variant;
     ACCT_CD: Variant;
     SUB_DOC_NO_USE: string;
     SUB_DOC_NO_MGT: string;
     BDTE: string;
     TOT_MONY: string;
     MTR_CNT: string;
     ID: string;
     USER_DATE: string;
     FIS_DTE: string;
     YR_MON: string;
     BACK_RSN: string): LongInt;
function ge1_t_06_036 (ROW_CNT: string;
     TOUT_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     RECE_DEPT_CD: string;
     TOUT_DTE: string;
     BACK_RSN: string;
     MTR_CNT: string;
     TOT_MONY: string;
     TOUT_CLS_CD: string;
     ID: string;
     USER_DATE: string;
     TOUT_NO: string;
     FIS_DTE: string;
     YR_MON: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     CURR_STCK_QTY: Variant;
     QTY: Variant;
     QTY_MINUS: Variant;
     TOUT_MONY: Variant;
     TOUT_MONY_MINUS: Variant;
     StateFlag: Variant;
     ACCT_CD: Variant;
     AVE_PRC: Variant): LongInt;
function ge1_t_06_002 (ROW_CNT: string;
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
     AUTH_QTY: Variant;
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
     ACCT_CD: Variant;
     CASE_UNT: Variant;
     CONV_QTY: Variant;
     VENDOR_CD: Variant;
     DTE_F: string;
     DTE_T: string): LongInt;
function ge1_t_06_051 (ROW_CNT: string;
     USE_CLS: string;
     USE_DEPT_CD: string;
     USE_YR: string;
     USE_SEQ: string;
     MGT_CLS: string;
     MGT_DEPT_CD: string;
     MGT_YR: string;
     MGT_SEQ: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     QTY: Variant;
     AVE_PRC: Variant;
     MONY: Variant;
     StateFlag: Variant;
     ACCT_CD: Variant;
     SUB_DOC_NO_USE: string;
     SUB_DOC_NO_MGT: string;
     BDTE: string;
     TOT_MONY: string;
     MTR_CNT: string;
     ID: string;
     USER_DATE: string;
     FIS_DTE: string;
     YR_MON: string;
     TOUT_CLS_CD: string;
     SUB_NO_MGT_NoSeq: string): LongInt;
function ge1_t_06_040 (ROW_CNT: string;
     TOUT_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     RECE_DEPT_CD: string;
     TOUT_DTE: string;
     EQUIP_MGTNO: string;
     MTR_CNT: string;
     TOT_MONY: string;
     TOUT_CLS_CD: string;
     ID: string;
     USER_DATE: string;
     TOUT_NO: string;
     FIS_DTE: string;
     YR_MON: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     CURR_STCK_QTY: Variant;
     QTY: Variant;
     QTY_MINUS: Variant;
     TOUT_MONY: Variant;
     TOUT_MONY_MINUS: Variant;
     StateFlag: Variant;
     ACCT_CD: Variant;
     AVE_PRC: Variant): LongInt;

implementation
uses DBT0,
     GECommon,
     ge1_t_07_c,
     GeFunc;

function del_GESOTCMT (TOUT_CLS, DEPT_CD, YR, SEQ: string): Integer;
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
               lsStep := '자산관리부불출공통  테이블[GEMDPOCT] 삭제 ';
               SQL.Text := ' delete from GESOTCMT                                                               '
                    + ' where PRE_TOUT_CD          =  ''' + TOUT_CLS + ''''
                    + '   and DEPT_CD            =  ''' + DEPT_CD + ''''
                    + '   and YR                 =  ''' + YR + ''''
                    + '   and SEQ                =  ' + SEQ;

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

function del_GESOTDET (TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO: string): Integer;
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
               lsStep := '자산관리부불출명세  테이블[del_GESOTDET] 삭제 ';
               SQL.Text := ' delete from GESOTDET                        '
                    + '  where PRE_TOUT_CD     = ''' + TOUT_CLS + ''''
                    + '    and DEPT_CD      = ''' + DEPT_CD + ''''
                    + '    and YR           = ''' + YR + ''''
                    + '    and SEQ          = ' + SEQ
                    + '    and LINE_NO      = ' + LINE_NO;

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

function upd_GESOTDET (ASSET_CLS, MTR_CD, MTR_SUBCD, QTY, DMD_QTY, TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO: string): Integer;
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
               if QTY = '' then
                    QTY := '0';
               if DMD_QTY = '' then
                    DMD_QTY := '0';

               Close;
               SQL.Clear;
               lsStep := '자산관리부불출명세  테이블[upd_GESOTDET] 수정 ';
               SQL.Text := ' update GESOTDET                             '
                    + '   set                                        '
                    + '     ASSET_CLS       = ''' + ASSET_CLS + ''''
                    + '    ,MTR_CD          = ''' + MTR_CD + ''''
                    + '    ,MTR_SUBCD       = ''' + MTR_SUBCD + ''''
                    + '    ,QTY             = ' + QTY
                    + '    ,DMG_QTY         = ' + DMD_QTY
                    + '  where PRE_TOUT_CD     = ''' + TOUT_CLS + ''''
                    + '    and DEPT_CD      = ''' + DEPT_CD + ''''
                    + '    and YR           = ''' + YR + ''''
                    + '    and SEQ          = ' + SEQ
                    + '    and LINE_NO      = ' + LINE_NO;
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

function upd_GESOTCMT (RECE_DEPT_CD, SUB_DOC_NO, TOUT_DTE, MTR_CNT, TOT_MONY, TOUT_CLS_CD, EQUIP_MGTNO,
     BACK_RSN, ID, USER_DATE, TOUT_CLS, DEPT_CD, YR, SEQ: string): Integer;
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
               if MTR_CNT = '' then
                    MTR_CNT := '0';
               if TOT_MONY = '' then
                    TOT_MONY := '0';
               Close;
               SQL.Clear;
               lsStep := '자산관리부불출공통  테이블[upd_GESOTCMT] 수정 ';
               SQL.Text := ' update GESOTCMT                                                                    '
                    + '   set RECE_DEPT_CD       =  isnull(rtrim(''' + RECE_DEPT_CD + '''), RECE_DEPT_CD ) '
                    + '      ,SUB_DOC_NO         =  isnull(rtrim(''' + SUB_DOC_NO + '''), SUB_DOC_NO   ) '
                    + '      ,TOUT_DTE           =  isnull(rtrim(''' + TOUT_DTE + '''), TOUT_DTE     ) '
                    + '      ,MTR_CNT            =  ' + MTR_CNT
                    + '      ,TOT_MONY           =  ' + TOT_MONY
                    //                   + '      ,TOUT_CLS_CD        =  isnull(rtrim(''' + TOUT_CLS_CD  + '''), TOUT_CLS_CD  ) '
       //                   + '      ,EQUIP_MGTNO        =  isnull(rtrim(''' + EQUIP_MGTNO  + '''), EQUIP_MGTNO  ) '
               + '      ,RSNCD           =  isnull(rtrim(''' + BACK_RSN + '''), RSNCD     ) '
                    + '      ,ID                 =  isnull(rtrim(''' + ID + '''), ID           ) '
                    + '      ,USER_DATE          =  isnull(rtrim(''' + USER_DATE + '''), USER_DATE    ) '
                    + ' where PRE_TOUT_CD           =  ''' + TOUT_CLS + ''''
                    + '   and DEPT_CD            =  ''' + DEPT_CD + ''''
                    + '   and YR                 =  ''' + YR + ''''
                    + '   and SEQ                =  ' + SEQ;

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

function ins_GESOTDET (TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD, QTY, DMD_QTY: string): Integer;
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
               if QTY = '' then
                    QTY := '0';
               if DMD_QTY = '' then
                    DMD_QTY := '0';

               Close;
               SQL.Clear;
               lsStep := '자산관리부불출명세  테이블[GEMDPODT] 생성 ';
               SQL.Text := ' insert into GESOTDET(PRE_TOUT_CD,          '
                    + '                        DEPT_CD,           '
                    + '                        YR,                '
                    + '                        SEQ,               '
                    + '                        LINE_NO,           '
                    + '                        ASSET_CLS,         '
                    + '                        MTR_CD,            '
                    + '                        MTR_SUBCD,         '
                    + '                        QTY,               '
                    + '                        DMG_QTY)           '
                    + '      Values( ''' + TOUT_CLS + ''''
                    + '                   , ''' + DEPT_CD + ''''
                    + '                   , ''' + YR + ''''
                    + '                   , ' + SEQ
                    + '                   , ' + LINE_NO
                    + '                   , ''' + ASSET_CLS + ''''
                    + '                   , ''' + MTR_CD + ''''
                    + '                   , ''' + MTR_SUBCD + ''''
                    + '                   , ' + QTY
                    + '                   , ' + DMD_QTY
                    + '                 )  ';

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

function ins_GESOTCMT (TOUT_CLS, DEPT_CD, YR, SEQ, RECE_DEPT_CD, SUB_DOC_NO,
     TOUT_DTE, MTR_CNT, TOT_MONY, TOUT_CLS_CD, BACK_RSN, ID, USER_DATE, IP_SEQ: string): Integer;
var
     ADOQuery9: TADOQuery;
     lsStep: string;
begin
     Result := 0;
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               if MTR_CNT = '' then
                    MTR_CNT := '1';
               if TOT_MONY = '' then
                    TOT_MONY := '0';
               if IP_SEQ = '' then
                    IP_SEQ := 'NULL';

               lsStep := '자산관리부불출공통[ins_GESOTCMT]  테이블 생성';
               Close;
               SQL.Clear;
               SQL.Text := ' insert into GESOTCMT(PRE_TOUT_CD,          				 '
                    + '                        DEPT_CD,                 '
                    + '                        YR,                      '
                    + '                        SEQ,                     '
                    + '                        RECE_DEPT_CD,            '
                    + '                        SUB_DOC_NO,              '
                    + '                        TOUT_DTE,                '
                    + '                        MTR_CNT,                 '
                    + '                        TOT_MONY,                '
                    //                   + '                        TOUT_CLS_CD,             '
               + '                        RSNCD,                '
                    + '                        ID,                      '
                    + '                        USER_DATE)               '
                    + '             Values(     rtrim(''' + TOUT_CLS + ''')'
                    + '                       , rtrim(''' + DEPT_CD + ''')'
                    + '                       , rtrim(''' + YR + ''')'
                    + '                       , ' + SEQ
                    + '                       , rtrim(''' + RECE_DEPT_CD + ''')'
                    + '                       , rtrim(''' + SUB_DOC_NO + ''')'
                    + '                       , rtrim(''' + TOUT_DTE + ''')'
                    + '                       , ' + MTR_CNT
                    + '                       , ' + TOT_MONY
                    //                   + '                       , rtrim(''' + TOUT_CLS_CD  + ''')'
               + '                       , rtrim(''' + BACK_RSN + ''')'
                    + '                       , rtrim(''' + ID + ''')'
                    + '                       , rtrim(''' + USER_DATE + ''')   ) ';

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

procedure geb_del_GEBRCMST (BUY_CLS, DEPT_CD, YR, SEQ: string);
var
     ADOQuery9: TADOQuery;
     lsStep: string;
begin

     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               lsStep := 'geb_del_GEBRCMST';
               Close;
               with SQL do
               begin
                    Clear;
                    ADD (' delete  GEBRCMST                        ');
                    ADD ('  where                                  ');
                    ADD ('  	(  BUY_CLS           = rtrim(''' + BUY_CLS + ''')  )');
                    ADD ('    and	(  DEPT_CD     = rtrim(''' + DEPT_CD + ''')  )');
                    ADD ('    and	(  YR          = rtrim(''' + YR + ''')  )     ');
                    ADD ('    and	(  SEQ         = convert(integer, rtrim(''' + SEQ + '''))  )   ');
               end;
               ExecSql;
          end;
     except
          on E: Exception do
          begin
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);
               Exit;
          end;
     end;
end;

procedure geb_del_GEBRDEST01 (BUY_CLS, DEPT_CD, YR, SEQ: string);
var
     ADOQuery9: TADOQuery;
     lsStep: string;
begin

     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               lsStep := 'geb_del_GEBRDEST01';
               Close;
               with SQL do
               begin
                    Clear;
                    ADD (' delete  GEBRDEST                        ');
                    ADD ('  where                                  ');
                    ADD ('  	(  BUY_CLS           = rtrim(''' + BUY_CLS + ''')  )');
                    ADD ('    and	(  DEPT_CD     = rtrim(''' + DEPT_CD + ''')  )');
                    ADD ('    and	(  YR          = rtrim(''' + YR + ''')  )     ');
                    ADD ('    and	(  SEQ         = convert(integer, rtrim(''' + SEQ + '''))  )   ');
               end;
               ExecSql;
          end;
     except
          on E: Exception do
          begin
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);
               Exit;
          end;
     end;
end;

procedure geb_upd_GEBRDEST (ASSET_CLS, MTR_CD, MTR_SUBCD, CASE_UNT, CONV_QTY, REQ_DTE, ACCT_CD, CURR_STCK_QTY, AUTH_QTY, MAYB_PRC,
     MONY, VENDOR_CD, BUY_CLS, DEPT_CD, YR, SEQ, LINE_NO: string);
var
     ADOQuery9: TADOQuery;
     lsStep: string;
begin
     if (CONV_QTY = '0') or (Trim (CONV_QTY) = '') then
          CONV_QTY := '1';
     if Trim (CURR_STCK_QTY) = '' then
          CURR_STCK_QTY := '0';
     if Trim (AUTH_QTY) = '' then
          AUTH_QTY := '0';
     if Trim (MAYB_PRC) = '' then
          MAYB_PRC := '0';
     if Trim (MONY) = '' then
          MONY := '0';

     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               lsStep := 'geb_upd_GEBRDEST';
               Close;
               with SQL do
               begin
                    Clear;
                    ADD (' update GEBRDEST                                                            ');
                    ADD ('        set                                                                 ');
                    ADD ('	ASSET_CLS          = rtrim(''' + ASSET_CLS + '''),	                            ');
                    ADD ('	MTR_CD             = rtrim(''' + MTR_CD + '''),	                            ');
                    ADD ('	MTR_SUBCD          = rtrim(''' + MTR_SUBCD + '''),                               ');
                    ADD ('	CASE_UNT	  			 = rtrim(''' + CASE_UNT + '''),                                ');
                    ADD ('	CONV_QTY 	 				 = convert(float, rtrim(''' + CONV_QTY + ''')),																			');
                    ADD ('	REQ_DTE            = rtrim(''' + REQ_DTE + '''),	                            ');
                    ADD ('	ACCT_CD	           = rtrim(''' + ACCT_CD + '''),                                 ');
                    ADD ('	CURR_STCK_QTY      = convert(float, rtrim(''' + CURR_STCK_QTY + ''')),                  ');
                    ADD ('	AUTH_QTY           = convert(float, rtrim(''' + AUTH_QTY + ''')),                      					 ');
                    ADD ('	MAYB_PRC           = convert(float, rtrim(''' + MAYB_PRC + ''')),	                   					 ');
                    ADD ('	MONY               = convert(float, rtrim(''' + MONY + ''')),                         					  ');
                    ADD ('	VENDOR_CD          = rtrim(''' + VENDOR_CD + ''')                                ');
                    ADD ('  where                                                                      ');
                    ADD ('       (  BUY_CLS             =rtrim(''' + BUY_CLS + ''')  )                             ');
                    ADD ('   and (  DEPT_CD             =rtrim(''' + DEPT_CD + ''')  )                             ');
                    ADD ('   and (  YR                  =rtrim(''' + YR + ''')  )                                  ');
                    ADD ('   and (  SEQ                 =convert(integer, rtrim(''' + SEQ + '''))  )                                ');
                    ADD ('   and (  LINE_NO             =convert(integer, rtrim(''' + LINE_NO + '''))  )                              ');
               end;
               ExecSql;
          end;
     except
          on E: Exception do
          begin
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);
               Exit;
          end;
     end;
end;

procedure geb_upd_GEBRCMST (DTE, TOT_MONY, MTR_CNT, BUY_REQ_RSN, REG_CD, BUY_REQ_CLS,
     ID, USER_DATE, BUY_CLS, DEPT_CD, YR, SEQ: string);
var
     ADOQuery9: TADOQuery;
     lsStep: string;
begin
     if Trim (TOT_MONY) = '' then
          TOT_MONY := '0';
     if Trim (MTR_CNT) = '' then
          MTR_CNT := '0';

     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               lsStep := 'geb_upd_GEBRCMST';
               Close;
               with SQL do
               begin
                    Clear;
                    ADD (' update GEBRCMST                                      ');
                    ADD ('        set                                           ');
                    ADD ('	DTE		   					 = rtrim(''' + DTE + '''),	              ');
                    ADD ('	TOT_MONY	   			 = convert(float, rtrim(''' + TOT_MONY + ''')), ');
                    ADD ('	MTR_CNT            = convert(integer, rtrim(''' + MTR_CNT + ''')),	      ');
                    ADD ('	BUY_REQ_RSN        = rtrim(''' + BUY_REQ_RSN + '''),	      ');
                    ADD ('	REG_CD	           = rtrim(''' + REG_CD + '''),            ');
                    ADD ('	BUY_REQ_CLS        = rtrim(''' + BUY_REQ_CLS + '''),	      ');
                    ADD ('	ID                 = rtrim(''' + ID + '''),	              ');
                    ADD ('	USER_DATE          = rtrim(''' + USER_DATE + ''')          ');
                    ADD ('  where                                                ');
                    ADD ('       (  BUY_CLS   = rtrim(''' + BUY_CLS + ''')  )       ');
                    ADD ('   and (  DEPT_CD   = rtrim(''' + DEPT_CD + ''')  )       ');
                    ADD ('   and (  YR        = rtrim(''' + YR + ''')  )            ');
                    ADD ('   and (  SEQ       = convert(integer, rtrim(''' + SEQ + '''))  )          ');
               end;
               ExecSql;
          end;
     except
          on E: Exception do
          begin
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);
               Exit;
          end;
     end;
end;

procedure geb_ins_GEBRDEST (BUY_CLS, DEPT_CD, YR, nextSEQ, LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD, CASE_UNT, CONV_QTY, DTE, ACCT_CD, CURR_STCK_QTY,
     AUTH_QTY, MAYB_PRC, MONY, VENDOR_CD: string);
var
     ADOQuery9: TADOQuery;
     lsStep: string;
begin
     if (CONV_QTY = '0') or (Trim (CONV_QTY) = '') then
          CONV_QTY := '1';
     if Trim (CURR_STCK_QTY) = '' then
          CURR_STCK_QTY := '0';
     if Trim (AUTH_QTY) = '' then
          AUTH_QTY := '0';
     if Trim (MAYB_PRC) = '' then
          MAYB_PRC := '0';
     if Trim (MONY) = '' then
          MONY := '0';

     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               lsStep := 'geb_ins_GEBRDEST';
               Close;
               with SQL do
               begin
                    Clear;
                    ADD ('   insert into GEBRDEST(                                        ');
                    ADD ('			BUY_CLS,                                ');
                    ADD (' 		DEPT_CD,                                ');
                    ADD ('		  YR,                                     ');
                    ADD ('		  SEQ,                                    ');
                    ADD ('		  LINE_NO,                                ');
                    ADD ('		  ASSET_CLS,                              ');
                    ADD ('			MTR_CD,                                 ');
                    ADD ('			MTR_SUBCD,                              ');
                    ADD ('			CASE_UNT,                               ');
                    ADD ('			CONV_QTY,                               ');
                    ADD ('			REQ_DTE,                                ');
                    ADD ('			ACCT_CD,                                ');
                    ADD ('			CURR_STCK_QTY,                          ');
                    ADD ('			AUTH_QTY,                               ');
                    ADD ('			MAYB_PRC,                               ');
                    ADD ('			MONY,                                   ');
                    ADD ('			VENDOR_CD                               ');
                    ADD ('                        )                                       ');
                    ADD ('        values (                                                ');
                    ADD ('   rtrim(''' + BUY_CLS + '''),                                 ');
                    ADD ('		rtrim(''' + DEPT_CD + '''),                                 ');
                    ADD ('		rtrim(''' + YR + '''),                                      ');
                    ADD ('		convert(integer, rtrim(''' + nextSEQ + ''')),                                    ');
                    ADD ('		convert(integer, rrtrim(''' + LINE_NO + ''')),                                  ');
                    ADD ('		rtrim(''' + ASSET_CLS + '''), 	                        ');
                    ADD ('		rtrim(''' + MTR_CD + '''), 	                                ');
                    ADD ('		rtrim(''' + MTR_SUBCD + '''), 	                        ');
                    ADD ('		rtrim(''' + CASE_UNT + '''),                                ');
                    ADD ('		convert(float, rtrim(''' + CONV_QTY + ''')),																		');
                    ADD ('		rtrim(''' + DTE + '''),	                                ');
                    ADD ('		rtrim(''' + ACCT_CD + '''),                                 ');
                    ADD ('		convert(float, rtrim(''' + CURR_STCK_QTY + ''')), 	                ');
                    ADD ('		convert(float, rtrim(''' + AUTH_QTY + ''')), 	                ');
                    ADD ('		convert(float, rtrim(''' + MAYB_PRC + ''')), 	                ');
                    ADD ('		convert(float, rtrim(''' + MONY + ''')),                           ');
                    ADD ('		rtrim(''' + VENDOR_CD + ''') 	                        ');
                    ADD ('		)                                               ');
               end;
               ExecSql;
          end;
     except
          on E: Exception do
          begin
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);
               Exit;
          end;
     end;
end;

procedure geb_ins_GEBRCMST (BUY_CLS, DEPT_CD, YR, nextSEQ, DTE, TOT_MONY, MTR_CNT,
     BUY_REQ_RSN, REG_CD, BUY_REQ_CLS, DTE_F, DTE_T, ID, USER_DATE: string);
var
     ADOQuery9: TADOQuery;
     lsStep: string;
begin
     if TOT_MONY = '' then
          TOT_MONY := '0';
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               lsStep := 'geb_ins_GEBRCMST';
               Close;
               with SQL do
               begin
                    Clear;
                    ADD ('    insert into GEBRCMST(                  ');
                    ADD ('			BUY_CLS,           ');
                    ADD ('			DEPT_CD,           ');
                    ADD ('			YR,                ');
                    ADD ('			SEQ,               ');
                    ADD ('			DTE,               ');
                    ADD ('			TOT_MONY,          ');
                    ADD ('			MTR_CNT,           ');
                    ADD ('			BUY_REQ_RSN,       ');
                    ADD ('		  REG_CD,            ');
                    ADD ('			BUY_REQ_CLS,       ');
                    ADD ('			DTE_FROM,          ');
                    ADD ('			DTE_TO,            ');
                    ADD ('			ID,                ');
                    ADD ('			USER_DATE          ');
                    ADD ('			)                  ');
                    ADD ('        values (                           ');
                    ADD ('   rtrim(''' + BUY_CLS + '''),            ');
                    ADD ('		rtrim(''' + DEPT_CD + '''),            ');
                    ADD ('		rtrim(''' + YR + '''),                 ');
                    ADD ('		convert(integer, rtrim(''' + nextSEQ + ''')),               ');
                    ADD ('		rtrim(''' + DTE + '''),                ');
                    ADD ('		convert(float, rtrim(''' + TOT_MONY + ''')),          ');
                    ADD ('		convert(integer, rtrim(''' + MTR_CNT + ''')), 	           ');
                    ADD ('		rtrim(''' + BUY_REQ_RSN + '''),        ');
                    ADD ('		rtrim(''' + REG_CD + '''),             ');
                    ADD ('		rtrim(''' + BUY_REQ_CLS + '''),        ');
                    ADD ('		rtrim(''' + DTE_F + '''),           ');
                    ADD ('		rtrim(''' + DTE_T + '''),             ');
                    ADD ('		rtrim(''' + ID + '''),                 ');
                    ADD ('		rtrim(''' + USER_DATE + ''')     )         ');
               end;
               ExecSql;
          end;
     except
          on E: Exception do
          begin
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);
               Exit;
          end;
     end;
end;

procedure gem_ins_GEMDPOCT01 (TOUT_CLS, DEPT_CD, YR, lsNextSeq, RECE_DEPT_CD, SUB_DOC_NO,
     TOUT_DTE, MTR_CNT, TOT_MONY, TOUT_CLS_CD, EQUIP_MGTNO, ID, USER_DATE: string);
var
     ADOQuery9: TADOQuery;
     lsStep: string;
begin
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               lsStep := 'gem_ins_GEMDPOCT01';
               Close;
               with SQL do
               begin
                    Clear;
                    ADD ('   insert into GEMDPOCT(              ');
                    ADD ('			TOUT_CLS,     ');
                    ADD ('			DEPT_CD,      ');
                    ADD ('			YR,           ');
                    ADD ('			SEQ,          ');
                    ADD ('			RECE_DEPT_CD, ');
                    ADD ('			SUB_DOC_NO,   ');
                    ADD ('			TOUT_DTE,     ');
                    ADD ('			MTR_CNT,      ');
                    ADD ('			TOT_MONY,     ');
                    ADD ('			TOUT_CLS_CD,  ');
                    ADD ('			EQUIP_MGTNO,  ');
                    ADD ('			ID,           ');
                    ADD ('			USER_DATE     ');
                    ADD ('			)             ');
                    ADD ('        values (                      ');
                    ADD ('        	''' + TOUT_CLS + ''',            ');
                    ADD ('		''' + DEPT_CD + ''',             ');
                    ADD ('		''' + YR + ''',                  ');
                    ADD ('		convert(integer, ''' + lsNextSeq + '''),                 ');
                    ADD ('		''' + RECE_DEPT_CD + ''', 	      ');
                    ADD ('		''' + SUB_DOC_NO + ''', 	      ');
                    ADD ('		''' + TOUT_DTE + ''',	      ');
                    ADD ('		isnull(convert(float, ''' + MTR_CNT + '''),0), 	');
                    ADD ('		isnull(convert(float, ''' + TOT_MONY + '''),0), 	');
                    ADD ('		''' + TOUT_CLS_CD + ''', 	      ');
                    ADD ('		''' + EQUIP_MGTNO + ''', 	      ');
                    ADD ('		''' + ID + ''', 	              ');
                    ADD ('		''' + USER_DATE + '''  );        ');
               end;
               ExecSql;
          end;
     except
          on E: Exception do
          begin
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);
               Exit;
          end;
     end;
end;

procedure gem_ins_GEMDPODT01 (TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO, ASSET_CLS,
     MTR_CD, MTR_SUBCD, QTY,
     DMD_QTY: string);
var
     ADOQuery9: TADOQuery;
     lsStep: string;
begin
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          //      showmessage(TOUT_CLS+','+DEPT_CD+','+YR+','+SEQ+','+LINE_NO+','+ASSET_CLS+','+
          //                                        		MTR_CD+','+MTR_SUBCD+','+QTY+','+
          //																						DMD_QTY);
          if Trim (QTY) = '' then
               QTY := '0';
          with ADOQuery9 do
          begin
               lsStep := 'gem_ins_GEMDPODT01';
               Close;
               with SQL do
               begin
                    Clear;
                    ADD ('   insert into GEMDPODT(              ');
                    ADD ('        		TOUT_CLS,     ');
                    ADD ('			DEPT_CD,      ');
                    ADD ('			YR,           ');
                    ADD ('			SEQ,          ');
                    ADD ('			LINE_NO,      ');
                    ADD ('			ASSET_CLS,    ');
                    ADD ('			MTR_CD,       ');
                    ADD ('			MTR_SUBCD,    ');
                    ADD ('			QTY,          ');
                    ADD ('			DMD_QTY       ');
                    ADD ('			)             ');
                    ADD ('        values (                      ');
                    ADD ('   rtrim(''' + TOUT_CLS + '''),            ');
                    ADD ('		rtrim(''' + DEPT_CD + '''),             ');
                    ADD ('		rtrim(''' + YR + '''),                  ');
                    ADD ('		convert(integer, ''' + SEQ + '''),                 ');
                    ADD ('		convert(integer, ''' + LINE_NO + '''),             ');
                    ADD ('		rtrim(''' + ASSET_CLS + '''), 	      ');
                    ADD ('		rtrim(''' + MTR_CD + '''), 	      ');
                    ADD ('		rtrim(''' + MTR_SUBCD + '''), 	      ');
                    ADD ('		convert(float, ''' + QTY + '''), 	');
                    ADD ('		convert(float, ''' + DMD_QTY + ''') 	');
                    ADD ('		)	              									');
                    //            sql.SaveToFile('c:\ab.sql');
               end;
               ExecSql;
          end;
     except
          on E: Exception do
          begin
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);
               Exit;
          end;
     end;
end;

function gem_sel_GEMDPODT01 (TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO, ASSET_CLS,
     MTR_CD, MTR_SUBCD: string): Integer;
var
     ADOQuery9: TADOQuery;
     lsStep: string;
begin
     Result := 0;
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               lsStep := 'gem_sel_GEMDPODT01';
               Close;
               with SQL do
               begin
                    Clear;
                    ADD (' select 	isnull(QTY,0)  ');
                    ADD ('   from                        ');
                    ADD ('	GEMDPODT               ');
                    ADD ('  Where TOUT_CLS  =    ''' + TOUT_CLS + ''' ');
                    ADD ('   And  DEPT_CD   =    ''' + DEPT_CD + '''  ');
                    ADD ('   And  YR        =    ''' + YR + '''       ');
                    ADD ('   And  SEQ       =    convert(integer, ''' + SEQ + ''')      ');
                    ADD ('   And  LINE_NO   =    convert(integer, ''' + LINE_NO + ''')  ');
                    ADD ('   And  ASSET_CLS =    ''' + ASSET_CLS + '''  ');
                    ADD ('   And  MTR_CD    =    ''' + MTR_CD + '''     ');
                    ADD ('   And  MTR_SUBCD =    ''' + MTR_SUBCD + '''  ');
               end;
               Open;
               Result := ADOQuery9.RecordCount;
          end;
     except
          on E: Exception do
          begin
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);
               Exit;
          end;
     end;
end;

procedure gem_upd_GEMDPODT01 (ASSET_CLS, MTR_CD, MTR_SUBCD, QTY,
     DMD_QTY, TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO: string);
var
     ADOQuery9: TADOQuery;
     lsStep: string;
begin
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               lsStep := 'gem_upd_GEMDPODT01';
               Close;
               with SQL do
               begin
                    Clear;
                    ADD (' update GEMDPODT                                       ');
                    ADD ('   set                                                 ');
                    ADD ('	ASSET_CLS     =  ''' + ASSET_CLS + ''',	               ');
                    ADD ('	MTR_CD        =  ''' + MTR_CD + ''',	               ');
                    ADD ('	MTR_SUBCD     =  ''' + MTR_SUBCD + ''',	               ');
                    ADD ('	QTY           =  isnull(convert(float, ''' + QTY + '''),0),	       ');
                    ADD ('	DMD_QTY       =  isnull(convert(float, ''' + DMD_QTY + '''),0)	       ');
                    ADD ('  where                                                ');
                    ADD ('       (  TOUT_CLS  =  ''' + TOUT_CLS + '''   )        /*Y*/');
                    ADD ('   and (  DEPT_CD   =  ''' + DEPT_CD + '''   )        /*Y*/ ');
                    ADD ('   and (  YR        =  ''' + YR + '''   )        /*Y*/      ');
                    ADD ('   and (  SEQ       =  convert(integer, ''' + SEQ + ''')   )        /*Y*/     ');
                    ADD ('   and (  LINE_NO   =  convert(integer, ''' + LINE_NO + ''')   )        /*Y*/ ');
               end;

               ExecSQL;
          end;
     except
          on E: Exception do
          begin
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);
               Exit;
          end;
     end;

end;

procedure gem_upd_GEMDPOCT01 (RECE_DEPT_CD, SUB_DOC_NO,
     TOUT_DTE, MTR_CNT, TOT_MONY, TOUT_CLS_CD, EQUIP_MGTNO, ID, USER_DATE,
     TOUT_CLS, DEPT_CD, YR, SEQ: string);
var
     ADOQuery9: TADOQuery;
     lsStep: string;
begin
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          if Trim (MTR_CNT) = '' then
               MTR_CNT := '0';
          if Trim (TOT_MONY) = '' then
               TOT_MONY := '0';
          with ADOQuery9 do
          begin
               lsStep := 'gem_upd_GEMDPOCT01';
               Close;
               with SQL do
               begin
                    Clear;
                    ADD (' update GEMDPOCT                                         ');
                    ADD ('  set                                                    ');
                    ADD ('	RECE_DEPT_CD       =  rtrim(''' + RECE_DEPT_CD + '''),	         ');
                    ADD ('	SUB_DOC_NO         =  rtrim(''' + SUB_DOC_NO + '''),	         ');
                    ADD ('	TOUT_DTE           =  rtrim(''' + TOUT_DTE + '''),	                 ');
                    ADD ('	MTR_CNT            =  convert(float, ''' + MTR_CNT + '''),  	         ');
                    ADD ('	TOT_MONY           =  convert(float, ''' + TOT_MONY + '''),        	 ');
                    ADD ('	TOUT_CLS_CD        =  rtrim(''' + TOUT_CLS_CD + '''),	         ');
                    ADD ('	EQUIP_MGTNO        =  rtrim(''' + EQUIP_MGTNO + '''),	         ');
                    ADD ('	ID                 =  rtrim(''' + ID + '''),	                 ');
                    ADD ('	USER_DATE          =  rtrim(''' + USER_DATE + ''')                   ');
                    ADD ('  where                                                  ');
                    ADD ('       (  TOUT_CLS           =''' + TOUT_CLS + '''  )        /*Y*/  ');
                    ADD ('   and (  DEPT_CD            =''' + DEPT_CD + '''  )        /*Y*/   ');
                    ADD ('   and (  YR                 =''' + YR + '''  )        /*Y*/        ');
                    ADD ('   and (  SEQ                =convert(integer, ''' + SEQ + ''')  )        /*Y*/       ');
               end;

               ExecSQL;
          end;
     except
          on E: Exception do
          begin
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);
               Exit;
          end;
     end;

end;

(*자산관리부불출공통  테이블 생성 *)

function ins_GEMDPOCT (TOUT_CLS, DEPT_CD, YR, SEQ, RECE_DEPT_CD, SUB_DOC_NO,
     TOUT_DTE, MTR_CNT, TOT_MONY, TOUT_CLS_CD, BACK_RSN, ID, USER_DATE, IP_SEQ: string): Integer;
var
     ADOQuery9: TADOQuery;
     lsStep: string;
begin
     Result := 0;
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               if MTR_CNT = '' then
                    MTR_CNT := '1';
               if TOT_MONY = '' then
                    TOT_MONY := '0';
               if IP_SEQ = '' then
                    IP_SEQ := 'NULL';

               lsStep := '자산관리부불출공통[GEMDPOCT]  테이블 생성';
               Close;
               SQL.Clear;
               SQL.Text := ' insert into GEMDPOCT(TOUT_CLS,            '
                    + '                        DEPT_CD,                 '
                    + '                        YR,                      '
                    + '                        SEQ,                     '
                    + '                        RECE_DEPT_CD,            '
                    + '                        SUB_DOC_NO,              '
                    + '                        TOUT_DTE,                '
                    + '                        MTR_CNT,                 '
                    + '                        TOT_MONY,                '
                    + '                        TOUT_CLS_CD,             '
                    + '                        BACK_RSN,                '
                    + '                        ID,                      '
                    + '                        USER_DATE,               '
                    + '                        IP_SEQ        )          '
                    + '             Values(     rtrim(''' + TOUT_CLS + ''')'
                    + '                       , rtrim(''' + DEPT_CD + ''')'
                    + '                       , rtrim(''' + YR + ''')'
                    + '                       , ' + SEQ
                    + '                       , rtrim(''' + RECE_DEPT_CD + ''')'
                    + '                       , rtrim(''' + SUB_DOC_NO + ''')'
                    + '                       , rtrim(''' + TOUT_DTE + ''')'
                    + '                       , ' + MTR_CNT
                    + '                       , ' + TOT_MONY
                    + '                       , rtrim(''' + TOUT_CLS_CD + ''')'
                    + '                       , rtrim(''' + BACK_RSN + ''')'
                    + '                       , rtrim(''' + ID + ''')'
                    + '                       , rtrim(''' + USER_DATE + ''')'
                    + '                       , ' + IP_SEQ + '   )';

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

(*자산관리부불출공통  테이블 수정 *)

function upd_GEMDPOCT (RECE_DEPT_CD, SUB_DOC_NO, TOUT_DTE, MTR_CNT, TOT_MONY, TOUT_CLS_CD, EQUIP_MGTNO,
     BACK_RSN, ID, USER_DATE, TOUT_CLS, DEPT_CD, YR, SEQ: string): Integer;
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
               if MTR_CNT = '' then
                    MTR_CNT := '0';
               if TOT_MONY = '' then
                    TOT_MONY := '0';
               Close;
               SQL.Clear;
               lsStep := '자산관리부불출공통  테이블[GEMDPOCT] 수정 ';
               SQL.Text := ' update GEMDPOCT                                                                    '
                    + '   set RECE_DEPT_CD       =  isnull(rtrim(''' + RECE_DEPT_CD + '''), RECE_DEPT_CD ) '
                    + '      ,SUB_DOC_NO         =  isnull(rtrim(''' + SUB_DOC_NO + '''), SUB_DOC_NO   ) '
                    + '      ,TOUT_DTE           =  isnull(rtrim(''' + TOUT_DTE + '''), TOUT_DTE     ) '
                    + '      ,MTR_CNT            =  ' + MTR_CNT
                    + '      ,TOT_MONY           =  ' + TOT_MONY
                    + '      ,TOUT_CLS_CD        =  isnull(rtrim(''' + TOUT_CLS_CD + '''), TOUT_CLS_CD  ) '
                    + '      ,EQUIP_MGTNO        =  isnull(rtrim(''' + EQUIP_MGTNO + '''), EQUIP_MGTNO  ) '
                    + '      ,BACK_RSN           =  isnull(rtrim(''' + BACK_RSN + '''), BACK_RSN     ) '
                    + '      ,ID                 =  isnull(rtrim(''' + ID + '''), ID           ) '
                    + '      ,USER_DATE          =  isnull(rtrim(''' + USER_DATE + '''), USER_DATE    ) '
                    + ' where TOUT_CLS           =  ''' + TOUT_CLS + ''''
                    + '   and DEPT_CD            =  ''' + DEPT_CD + ''''
                    + '   and YR                 =  ''' + YR + ''''
                    + '   and SEQ                =  ' + SEQ;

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

(*자산관리부불출공통  테이블 삭제 *)

function del_GEMDPOCT (TOUT_CLS, DEPT_CD, YR, SEQ: string): Integer;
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
               lsStep := '자산관리부불출공통  테이블[GEMDPOCT] 삭제 ';
               SQL.Text := ' delete from GEMDPOCT                                                               '
                    + ' where TOUT_CLS           =  ''' + TOUT_CLS + ''''
                    + '   and DEPT_CD            =  ''' + DEPT_CD + ''''
                    + '   and YR                 =  ''' + YR + ''''
                    + '   and SEQ                =  ' + SEQ;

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

(*자산관리부불출명세  테이블 수정 *)

function upd_GEMDPODT (ASSET_CLS, MTR_CD, MTR_SUBCD, QTY, DMD_QTY, TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO: string): Integer;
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
               if QTY = '' then
                    QTY := '0';
               if DMD_QTY = '' then
                    DMD_QTY := '0';

               Close;
               SQL.Clear;
               lsStep := '자산관리부불출명세  테이블[GEMDPODT] 수정 ';
               SQL.Text := ' update GEMDPODT                             '
                    + '   set                                        '
                    + '     ASSET_CLS       = ''' + ASSET_CLS + ''''
                    + '    ,MTR_CD          = ''' + MTR_CD + ''''
                    + '    ,MTR_SUBCD       = ''' + MTR_SUBCD + ''''
                    + '    ,QTY             = ' + QTY
                    + '    ,DMD_QTY         = ' + DMD_QTY
                    + '  where TOUT_CLS     = ''' + TOUT_CLS + ''''
                    + '    and DEPT_CD      = ''' + DEPT_CD + ''''
                    + '    and YR           = ''' + YR + ''''
                    + '    and SEQ          = ' + SEQ
                    + '    and LINE_NO      = ' + LINE_NO;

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

(*자산관리부불출명세  테이블 삭제 *)

function del_GEMDPODT (TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO: string): Integer;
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
               lsStep := '자산관리부불출명세  테이블[GEMDPODT] 삭제 ';
               SQL.Text := ' delete from GEMDPODT                        '
                    + '  where TOUT_CLS     = ''' + TOUT_CLS + ''''
                    + '    and DEPT_CD      = ''' + DEPT_CD + ''''
                    + '    and YR           = ''' + YR + ''''
                    + '    and SEQ          = ' + SEQ
                    + '    and LINE_NO      = ' + LINE_NO;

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

(*자산관리부불출명세  테이블 생성 *)

function ins_GEMDPODT (TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD, QTY, DMD_QTY: string): Integer;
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
               if QTY = '' then
                    QTY := '0';
               if DMD_QTY = '' then
                    DMD_QTY := '0';

               Close;
               SQL.Clear;
               lsStep := '자산관리부불출명세  테이블[GEMDPODT] 생성 ';
               SQL.Text := ' insert into GEMDPODT(TOUT_CLS,          '
                    + '                        DEPT_CD,           '
                    + '                        YR,                '
                    + '                        SEQ,               '
                    + '                        LINE_NO,           '
                    + '                        ASSET_CLS,         '
                    + '                        MTR_CD,            '
                    + '                        MTR_SUBCD,         '
                    + '                        QTY,               '
                    + '                        DMD_QTY)           '
                    + '      Values( ''' + TOUT_CLS + ''''
                    + '                   , ''' + DEPT_CD + ''''
                    + '                   , ''' + YR + ''''
                    + '                   , ' + SEQ
                    + '                   , ' + LINE_NO
                    + '                   , ''' + ASSET_CLS + ''''
                    + '                   , ''' + MTR_CD + ''''
                    + '                   , ''' + MTR_SUBCD + ''''
                    + '                   , ' + QTY
                    + '                   , ' + DMD_QTY
                    + '                 )  ';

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

(*사용부서불출번호를 조회 from  자산관리부 입고의 참조장표 *)

function sel_GEMDPICT (MGT_CLS, MGT_DEPT_CD, MGT_YR, MGT_SEQ: string;
     var IN_CLS: string; var IN_DEPT: string; var IN_YR: string; var IN_SEQ: string): Integer;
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
               lsStep := '사용부서 불출번호 조회';
               SQL.Text := ' select substring(SUB_DOC_NO, 1, 1)                 IN_CLS,  '
                    + '        rtrim(substring(SUB_DOC_NO, 2, 5), ''-'')   IN_DEPT, '
                    + '        substring(SUB_DOC_NO, 7, 4)                 IN_YR,   '
                    + '        ltrim(substring(SUB_DOC_NO, 11, 5), ''0'')  IN_SEQ   '
                    + '  from GEMDPICT                                              '
                    + ' Where PUTIN_CLS = :I_PUTIN_CLS                              '
                    + '   And DEPT_CD   = :I_DEPT_CD                                '
                    + '   And YR        = :I_YR                                     '
                    + '   And SEQ       = :I_SEQ                                    ';
               Open;
               if RecordCount < 1 then
               begin
                    Showmessage ('사용부서 불출번호 조회자료가 없습니다.');
                    Exit;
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

(*사용부서불출공통 수정*)

function upd_GEUSDOCT (BACK_YN, ID, USER_DATE, TOUT_CLS, DEPT_CD, YR, SEQ: string): Integer;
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
               lsStep := '사용부서불출공통[GEUSDOCT] 수정';
               SQL.Text := ' update GEUSDOCT                          '
                    + '    set BACK_YN    = ''' + BACK_YN + ''''
                    + '       ,ID         = ''' + ID + ''''
                    + '       ,USER_DATE  = ''' + USER_DATE + ''''
                    + '  where                                   '
                    + '        TOUT_CLS   = ''' + TOUT_CLS + ''''
                    + '    and DEPT_CD    = ''' + DEPT_CD + ''''
                    + '    and YR         = ''' + YR + ''''
                    + '    and SEQ        = ' + SEQ;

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

(*입고명세 테이블 Update*)

function upd_GEMDPIDT (QTY, PRC, PUTIN_MONY, PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO: string): Integer;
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
               if QTY = '' then
                    QTY := '0';
               if PRC = '' then
                    PRC := '0';
               if PUTIN_MONY = '' then
                    PUTIN_MONY := '0';

               SQL.Clear;
               lsStep := '자산관리부 입고명세 테이블[GEMDPIDT] 수정 ';
               SQL.Text := ' update GEMDPIDT               '
                    + '    set   QTY                = ' + QTY
                    + '        , PRC                = ' + PRC
                    + '        , PUTIN_MONY         = ' + PUTIN_MONY
                    + '  where  PUTIN_CLS           = rtrim(''' + PUTIN_CLS + ''')'
                    + '    and  DEPT_CD             = rtrim(''' + DEPT_CD + ''')'
                    + '    and  YR                  = rtrim(''' + YR + ''')'
                    + '    and  SEQ                 = ' + SEQ
                    + '    and  LINE_NO             = ' + LINE_NO;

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

(*upd_GEMDPICT-자산관리부 입고공통 테이블 Update*)

function upd_GEMDPICT (PUTIN_DTE, TOT_MONY, MTR_CNT, PUTIN_CLS_CD, DELAY_DAYS, PLACE,
     ID, USER_DATE, PUTIN_CLS, DEPT_CD, YR, SEQ: string): Integer;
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
               if TOT_MONY = '' then
                    TOT_MONY := '0';
               if MTR_CNT = '' then
                    MTR_CNT := '0';
               if DELAY_DAYS = '' then
                    DELAY_DAYS := '0';
               if PLACE = '' then
                    PLACE := '0';
               SQL.Clear;
               lsStep := '자산관리부 입고공통 테이블[GEMDPICT] 수정 ';
               SQL.Text := ' update GEMDPICT                                          '
                    + '    set  PUTIN_DTE        = rtrim(''' + PUTIN_DTE + ''')'
                    + '        , TOT_MONY        = ' + TOT_MONY
                    + '        , MTR_CNT         = ' + MTR_CNT
                    + '        , PUTIN_CLS_CD    = rtrim(''' + PUTIN_CLS_CD + ''')'
                    + '        , DELAY_DAYS      = ' + DELAY_DAYS
                    + '        , PLACE           = ' + PLACE
                    + '        , ID              = rtrim(''' + ID + ''')'
                    + '        , USER_DATE       = rtrim(''' + USER_DATE + ''')'
                    + '  where PUTIN_CLS         = rtrim(''' + PUTIN_CLS + ''')'
                    + '    and DEPT_CD           = rtrim(''' + DEPT_CD + ''')'
                    + '    and YR                = rtrim(''' + YR + ''')'
                    + '    and SEQ               = ' + SEQ;

               EXECSQL;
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

(*자산관리부 입고공통 테이블 등록*)

function ins_GEMDPICT (PUTIN_CLS, DEPT_CD, YR, SEQ, SEND_DEPT_CD, VENDOR_CD, SUB_DOC_NO,
     PUTIN_DTE, TOT_MONY, MTR_CNT, PUTIN_CLS_CD, BACK_RSN, PLACE, ID, USER_DATE: string): Integer;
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
               if TOT_MONY = '' then
                    TOT_MONY := '0';
               if MTR_CNT = '' then
                    MTR_CNT := '0';
               if PLACE = '' then
                    PLACE := '0';
               SQL.Clear;
               lsStep := '자산관리부 입고공통 테이블[GEMDPICT] 등록 ';
               SQL.Text := ' insert into GEMDPICT( PUTIN_CLS       ,       '
                    + '                       DEPT_CD         ,       '
                    + '                       YR              ,       '
                    + '                       SEQ             ,       '
                    + '                       SEND_DEPT_CD    ,       '
                    + '                       VENDOR_CD       ,       '
                    + '                       SUB_DOC_NO      ,       '
                    + '                       PUTIN_DTE       ,       '
                    + '                       TOT_MONY        ,       '
                    + '                       MTR_CNT         ,       '
                    + '                       PUTIN_CLS_CD    ,       '
                    + '                       BACK_RSN        ,       '
                    + '                       PLACE           ,       '
                    + '                       ID              ,       '
                    + '                       USER_DATE               '
                    + '                     )                         '
                    + '             values (                          '
                    + '                       rtrim(''' + PUTIN_CLS + ''')'
                    + '                     , rtrim(''' + DEPT_CD + ''')'
                    + '                     , rtrim(''' + YR + ''')'
                    + '                     , ' + SEQ
                    + '                     , rtrim(''' + SEND_DEPT_CD + ''')'
                    + '                     , rtrim(''' + VENDOR_CD + ''')'
                    + '                     , rtrim(''' + SUB_DOC_NO + ''')'
                    + '                     , rtrim(''' + PUTIN_DTE + ''')'
                    + '                     , ' + TOT_MONY
                    + '                     , ' + MTR_CNT
                    + '                     , rtrim(''' + PUTIN_CLS_CD + ''')'
                    + '                     , rtrim(''' + BACK_RSN + ''')'
                    + '                     , ' + PLACE
                    + '                     , rtrim(''' + ID + ''')'
                    + '                     , rtrim(''' + USER_DATE + ''')'
                    + '                   )                           ';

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

(*자산관리부 입고명세 테이블 insert*)

function ins_GEMDPIDT (PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD,
     QTY, PRC, PUTIN_MONY, MAKER_CD, CONT_POINT_QTY: string): Integer;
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
               if QTY = '' then
                    QTY := '0';
               if PRC = '' then
                    PRC := '0';
               if PUTIN_MONY = '' then
                    PUTIN_MONY := '0';
               if CONT_POINT_QTY = '' then
                    CONT_POINT_QTY := '0';

               SQL.Clear;
               lsStep := '자산관리부 입고명세 조회 ';
               SQL.Text := ' select  ''Y''                             '
                    + '  from GEMDPIDT                            '
                    + ' Where PUTIN_CLS = ''' + PUTIN_CLS + ''''
                    + '   and DEPT_CD   = ''' + DEPT_CD + ''''
                    + '   and YR        = ''' + YR + ''''
                    + '   and SEQ       = ' + SEQ
                    + '   and LINE_NO   = ' + LINE_NO
                    + '   and ASSET_CLS = ''' + ASSET_CLS + ''''
                    + '   and MTR_CD    = ''' + MTR_CD + ''''
                    + '   and MTR_SUBCD = ''' + MTR_SUBCD + '''';
               Open;
               if RecordCount > 0 then
               begin
                    Close;
                    SQL.Clear;
                    lsStep := '자산관리부 입고명세[GEMDPIDT] 수정 ';
                    SQL.Text := ' update GEMDPIDT                                        '
                         + '    set   QTY                = ' + QTY
                         + '        , PRC                = ' + PRC
                         + '        , PUTIN_MONY         = ' + PUTIN_MONY
                         + '  where  PUTIN_CLS           = rtrim(''' + PUTIN_CLS + ''')'
                         + '    and  DEPT_CD             = rtrim(''' + DEPT_CD + ''')'
                         + '    and  YR                  = rtrim(''' + YR + ''')'
                         + '    and  SEQ                 = ' + SEQ
                         + '    and  LINE_NO             = ' + LINE_NO;
               end
               else
               begin
                    Close;
                    SQL.Clear;
                    lsStep := '자산관리부 입고명세[GEMDPIDT] 등록 ';
                    SQL.Text := ' insert into GEMDPIDT( PUTIN_CLS      , '
                         + '                       DEPT_CD        , '
                         + '                       YR             , '
                         + '                       SEQ            , '
                         + '                       LINE_NO        , '
                         + '                       ASSET_CLS      , '
                         + '                       MTR_CD         , '
                         + '                       MTR_SUBCD      , '
                         + '                       QTY            , '
                         + '                       PRC            , '
                         + '                       PUTIN_MONY     , '
                         + '                       MAKER_CD       , '
                         + '                       CONT_POINT_QTY   '
                         + '                     )                  '
                         + '      values (                          '
                         + '         rtrim(''' + PUTIN_CLS + ''')'
                         + '       , rtrim(''' + DEPT_CD + ''')'
                         + '       , rtrim(''' + YR + ''')'
                         + '       , ' + SEQ
                         + '       , ' + LINE_NO
                         + '       , rtrim(''' + ASSET_CLS + ''')'
                         + '       , rtrim(''' + MTR_CD + ''')'
                         + '       , rtrim(''' + MTR_SUBCD + ''')'
                         + '       , ' + QTY
                         + '       , ' + PRC
                         + '       , ' + PUTIN_MONY
                         + '       , rtrim(''' + MAKER_CD + ''')'
                         + '       , ' + CONT_POINT_QTY
                         + '             )                          ';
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

(*입고명세 테이블 삭제*)

function del_GEMDPIDT (PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO: string): Integer;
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
               lsStep := '자산관리부 입고명세 테이블[GEMDPIDT] 삭제 ';
               SQL.Text := ' delete                                      '
                    + '  from GEMDPIDT                              '
                    + ' where PUTIN_CLS    = ''' + PUTIN_CLS + ''''
                    + '   and	DEPT_CD      = ''' + DEPT_CD + ''''
                    + '   and	YR           = ''' + YR + ''''
                    + '   and	SEQ          = ' + SEQ
                    + '   and	LINE_NO      = ' + LINE_NO;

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

(*입고공통 테이블 삭제(입고번호삭제)*)

function del_GEMDPICT (PUTIN_CLS, DEPT_CD, YR, SEQ: string): Integer;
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
               lsStep := '입고공통 테이블[GEMDPICT] 삭제 ';
               SQL.Text := ' delete                                      '
                    + '  from GEMDPICT                              '
                    + ' where PUTIN_CLS    = ''' + PUTIN_CLS + ''''
                    + '   and	DEPT_CD      = ''' + DEPT_CD + ''''
                    + '   and	YR           = ''' + YR + ''''
                    + '   and	SEQ          = ' + SEQ;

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

function ge1_t_06_039 (ROW_CNT: string;
     TOUT_CLS: string;
     DEPT_CD: string;
     YR: string;
     I_SLP_CLS: string;
     I_DEPT_CD: string;
     I_YR: string;
     RECE_DEPT_CD: string;
     TOUT_DTE: string;
     EQUIP_MGTNO: string;
     MTR_CNT: string;
     TOT_MONY: string;
     TOUT_CLS_CD: string;
     ID: string;
     USER_DATE: string;
     TOUT_NO_noseq: string;
     FIS_DTE: string;
     YR_MON: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     CURR_STCK_QTY: Variant;
     QTY: Variant;
     TOUT_MONY: Variant;
     StateFlag: Variant;
     ACCT_CD: Variant;
     AVE_PRC: Variant): LongInt;
var
     ADOQuery9: TADOQuery;
     liInx: Integer;
     lsStep: string;
     lsNextSeq: string;
     count: Integer;
     i: Integer;
     row: Integer;
begin
     Result := 0;
     lsStep := '';

     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          Result := begin_work (ADOQuery9);
          with ADOQuery9 do
          begin
               lsNextSeq := get_nextSEQ (I_SLP_CLS, I_DEPT_CD, I_YR);
               // ---------- 자산관리부 불출 공통 --------------------------------------- */
               gem_ins_GEMDPOCT01 (TOUT_CLS, DEPT_CD, YR, lsNextSeq, RECE_DEPT_CD, '', //SUB_DOC_NO
                    TOUT_DTE, MTR_CNT, TOT_MONY, TOUT_CLS_CD, EQUIP_MGTNO, ID, USER_DATE);
               count := StrToInt (ROW_CNT);
               for i := 0 to count - 1 do
               begin
                    row := gem_sel_GEMDPODT01 (TOUT_CLS, DEPT_CD, YR, lsNextSeq, LINE_NO[i], ASSET_CLS[i],
                         MTR_CD[i], MTR_SUBCD[i]);
                    if row = 0 then
                         gem_ins_GEMDPODT01 (TOUT_CLS, DEPT_CD, YR, lsNextSeq, LINE_NO[i], ASSET_CLS[i],
                              MTR_CD[i], MTR_SUBCD[i], QTY[i],
                              '0') //atof(DMD_QTY[i])
                    else if row > 0 then
                         gem_upd_GEMDPODT01 (ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i], QTY[i],
                              '0', //atof(DMD_QTY[i]),
                              TOUT_CLS, DEPT_CD, YR, lsNextSeq, LINE_NO[i]);
               end; // for end
          end; // ADOQuery9 end;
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

function ge1_t_06_040 (ROW_CNT: string;
     TOUT_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     RECE_DEPT_CD: string;
     TOUT_DTE: string;
     EQUIP_MGTNO: string;
     MTR_CNT: string;
     TOT_MONY: string;
     TOUT_CLS_CD: string;
     ID: string;
     USER_DATE: string;
     TOUT_NO: string;
     FIS_DTE: string;
     YR_MON: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     CURR_STCK_QTY: Variant;
     QTY: Variant;
     QTY_MINUS: Variant;
     TOUT_MONY: Variant;
     TOUT_MONY_MINUS: Variant;
     StateFlag: Variant;
     ACCT_CD: Variant;
     AVE_PRC: Variant): LongInt;
var
     ADOQuery9: TADOQuery;
     liInx: Integer;
     lsStep: string;
     count: Integer;
     i: Integer;
     row: Integer;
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
               // ---------- 자산관리부 불출 공통 Update ----------------------------------- */
               gem_upd_GEMDPOCT01 (RECE_DEPT_CD, '', //SUB_DOC_NO,
                    TOUT_DTE, MTR_CNT, TOT_MONY, TOUT_CLS_CD, EQUIP_MGTNO, ID, USER_DATE,
                    TOUT_CLS, DEPT_CD, YR, SEQ);

               for i := 0 to count - 1 do
               begin
                    if StateFlag[i] <> 'I' then
                    begin //수정이면
                         // ---------- 자산관리부 불출물품명세테이블 생성------------------------ */
                         gem_upd_GEMDPODT01 (ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i], QTY[i],
                              '0', //atof(DMD_QTY[i]),
                              TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO[i]);
                    end
                    else if StateFlag[i] = 'I' then
                    begin //추가이면
                         row := gem_sel_GEMDPODT01 (TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO[i], ASSET_CLS[i],
                              MTR_CD[i], MTR_SUBCD[i]);
                         if row = 0 then
                              gem_ins_GEMDPODT01 (TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO[i], ASSET_CLS[i],
                                   MTR_CD[i], MTR_SUBCD[i], QTY[i],
                                   '0') //atof(DMD_QTY[i])
                         else if row > 0 then
                              gem_upd_GEMDPODT01 (ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i], QTY[i],
                                   '0', //atof(DMD_QTY[i]),
                                   TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO[i]);
                    end; // if end;
               end; // for end
          end; // ADOQuery9 end;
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
     Result := StrToInt (SEQ);

end;

function ge1_t_06_041 (ROW_CNT: string;
     TOUT_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     RECE_DEPT_CD: string;
     TOUT_DTE: string;
     EQUIP_MGTNO: string;
     MTR_CNT: string;
     TOT_MONY: string;
     TOUT_CLS_CD: string;
     ID: string;
     USER_DATE: string;
     TOUT_NO: string;
     FIS_DTE: string;
     YR_MON: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     CURR_STCK_QTY: Variant;
     QTY: Variant;
     QTY_MINUS: Variant;
     TOUT_MONY: Variant;
     TOUT_MONY_MINUS: Variant;
     StateFlag: Variant;
     ACCT_CD: Variant;
     AVE_PRC: Variant): LongInt;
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
               Result := del_GEMDPODT (TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO[0]);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Exit;
               end;

               // ---------- 자산관리부 불출 공통 Update ----------------------------------- */
               gem_upd_GEMDPOCT01 (RECE_DEPT_CD, '', //SUB_DOC_NO,
                    TOUT_DTE, MTR_CNT, TOT_MONY, TOUT_CLS_CD, EQUIP_MGTNO, ID, USER_DATE,
                    TOUT_CLS, DEPT_CD, YR, SEQ);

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

function ge1_t_06_042 (ROW_CNT: string;
     TOUT_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     RECE_DEPT_CD: string;
     TOUT_DTE: string;
     EQUIP_MGTNO: string;
     MTR_CNT: string;
     TOT_MONY: string;
     TOUT_CLS_CD: string;
     ID: string;
     USER_DATE: string;
     TOUT_NO: string;
     FIS_DTE: string;
     YR_MON: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     CURR_STCK_QTY: Variant;
     QTY: Variant;
     QTY_MINUS: Variant;
     TOUT_MONY: Variant;
     TOUT_MONY_MINUS: Variant;
     StateFlag: Variant;
     ACCT_CD: Variant;
     AVE_PRC: Variant): LongInt;
var
     ADOQuery9: TADOQuery;
     liInx: Integer;
     lsStep: string;
     count: Integer;
     i: Integer;
begin
     // 삭제일때
     Result := 0;
     lsStep := '';

     count := StrToInt (ROW_CNT);
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          Result := begin_work (ADOQuery9);
          with ADOQuery9 do
          begin
               for i := 0 to count - 1 do
               begin
                    Result := del_GEMDPODT (TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO[i]);
               end; // for end
               Result := del_GEMDPOCT (TOUT_CLS, DEPT_CD, YR, SEQ);
          end; // ADOQuery9 end;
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

function ge1_t_06_047 (ROW_CNT: string;
     USE_CLS: string;
     USE_DEPT_CD: string;
     USE_YR: string;
     USE_SEQ: string;
     MGT_CLS: string;
     MGT_DEPT_CD: string;
     MGT_YR: string;
     I_SLP_CLS: string;
     I_DEPT_CD: string;
     I_YR: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     QTY: Variant;
     AVE_PRC: Variant;
     MONY: Variant;
     StateFlag: Variant;
     ACCT_CD: Variant;
     SUB_DOC_NO_USE: string;
     SUB_DOC_NO_MGT: string;
     BDTE: string;
     TOT_MONY: string;
     MTR_CNT: string;
     ID: string;
     USER_DATE: string;
     FIS_DTE: string;
     YR_MON: string;
     BACK_RSN: string): LongInt;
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

          with ADOQuery9 do
          begin
               (*입고공통테이블 insert*)
               Result := ins_GEMDPICT (MGT_CLS, MGT_DEPT_CD, MGT_YR, lsNextSEQ, USE_DEPT_CD, '', SUB_DOC_NO_USE, BDTE,
                    TOT_MONY, MTR_CNT, '', BACK_RSN, '0', ID, USER_DATE);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               (*사용부서불출공통 수정*)
               Result := upd_GEUSDOCT ('Y', ID, USER_DATE, USE_CLS, USE_DEPT_CD, USE_YR, USE_SEQ);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               for liInx := 0 to StrToIntDef (ROW_CNT, 0) - 1 do
               begin
                    (*자산관리부 입고명세 테이블 insert*)
                    Result := ins_GEMDPIDT (MGT_CLS, MGT_DEPT_CD, MGT_YR, lsNextSeq, LINE_NO[liInx], ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx],
                         QTY[liInx], AVE_PRC[liInx], MONY[liInx], '', '0');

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
     Result := StrToIntDef (lsNextSeq, 1);

end;

function ge1_t_06_048 (ROW_CNT: string;
     USE_CLS: string;
     USE_DEPT_CD: string;
     USE_YR: string;
     USE_SEQ: string;
     MGT_CLS: string;
     MGT_DEPT_CD: string;
     MGT_YR: string;
     MGT_SEQ: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     QTY: Variant;
     QTY_MINUS: Variant;
     AVE_PRC: Variant;
     MONY: Variant;
     MONY_MINUS: Variant;
     StateFlag: Variant;
     ACCT_CD: Variant;
     SUB_DOC_NO_USE: string;
     SUB_DOC_NO_MGT: string;
     BDTE: string;
     TOT_MONY: string;
     MTR_CNT: string;
     ID: string;
     USER_DATE: string;
     FIS_DTE: string;
     YR_MON: string): LongInt;
var
     ADOQuery9: TADOQuery;
     liInx: Integer;
     lsIN_CLS, lsIN_DEPT, lsIN_YR, lsIN_SEQ: string;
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
               (*사용부서불출번호를 조회 from  자산관리부 입고의 참조장표 *)
               Result := sel_GEMDPICT (MGT_CLS, MGT_DEPT_CD, MGT_YR, MGT_SEQ,
                    lsIN_CLS, lsIN_DEPT, lsIN_YR, lsIN_SEQ);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               (*사용부서불출공통 수정*)
               Result := upd_GEUSDOCT ('Y', ID, USER_DATE, lsIN_CLS, lsIN_DEPT, lsIN_YR, lsIN_SEQ);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               (*자산관리부 입고공통 테이블 Update*)
               Result := upd_GEMDPICT (BDTE, TOT_MONY, MTR_CNT, '', '0', '0',
                    ID, USER_DATE, MGT_CLS, MGT_DEPT_CD, MGT_YR, MGT_SEQ);
               if Result < 1 then
               begin

                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               for liInx := 0 to StrToIntDef (ROW_CNT, 0) - 1 do
               begin
                    if StateFlag[liInx] <> 'I' then
                    begin
                         (*자산관리부 입고명세 테이블 Update*)
                         Result := upd_GEMDPIDT (QTY[liInx], AVE_PRC[liInx], MONY[liInx], MGT_CLS, MGT_DEPT_CD, MGT_YR, MGT_SEQ, LINE_NO[liInx]);
                         if Result < 1 then
                         begin
                              Result := rollback_work (ADOQuery9);
                              Result := 0;
                              Exit;
                         end;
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

function ge1_t_06_049 (ROW_CNT: string;
     USE_CLS: string;
     USE_DEPT_CD: string;
     USE_YR: string;
     USE_SEQ: string;
     MGT_CLS: string;
     MGT_DEPT_CD: string;
     MGT_YR: string;
     MGT_SEQ: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     QTY: Variant;
     AVE_PRC: Variant;
     MONY: Variant;
     StateFlag: Variant;
     ACCT_CD: Variant;
     SUB_DOC_NO_USE: string;
     SUB_DOC_NO_MGT: string;
     BDTE: string;
     TOT_MONY: string;
     MTR_CNT: string;
     ID: string;
     USER_DATE: string;
     FIS_DTE: string;
     YR_MON: string): LongInt;
var
     ADOQuery9: TADOQuery;
     liInx: Integer;
     lsIN_CLS, lsIN_DEPT, lsIN_YR, lsIN_SEQ: string;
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
               (*사용부서불출번호를 조회 from  자산관리부 입고의 참조장표 *)
               Result := sel_GEMDPICT (MGT_CLS, MGT_DEPT_CD, MGT_YR, MGT_SEQ,
                    lsIN_CLS, lsIN_DEPT, lsIN_YR, lsIN_SEQ);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               (*사용부서불출공통 수정*)
               Result := upd_GEUSDOCT ('N', ID, USER_DATE, lsIN_CLS, lsIN_DEPT, lsIN_YR, lsIN_SEQ);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               for liInx := 0 to StrToIntDef (ROW_CNT, 0) - 1 do
               begin
                    (*입고명세 테이블 삭제*)
                    Result := del_GEMDPIDT (MGT_CLS, MGT_DEPT_CD, MGT_YR, MGT_SEQ, LINE_NO[liInx]);
                    if Result < 1 then
                    begin
                         Result := rollback_work (ADOQuery9);
                         Result := 0;
                         Exit;
                    end;
               end;
               (*자산관리부 입고 공통 테이블 삭제*)
               Result := del_GEMDPICT (MGT_CLS, MGT_DEPT_CD, MGT_YR, MGT_SEQ);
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

function ge1_t_06_050 (ROW_CNT: string;
     USE_CLS: string;
     USE_DEPT_CD: string;
     USE_YR: string;
     USE_SEQ: string;
     MGT_CLS: string;
     MGT_DEPT_CD: string;
     MGT_YR: string;
     MGT_SEQ: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     QTY: Variant;
     AVE_PRC: Variant;
     MONY: Variant;
     StateFlag: Variant;
     ACCT_CD: Variant;
     SUB_DOC_NO_USE: string;
     SUB_DOC_NO_MGT: string;
     BDTE: string;
     TOT_MONY: string;
     MTR_CNT: string;
     ID: string;
     USER_DATE: string;
     FIS_DTE: string;
     YR_MON: string;
     TOUT_CLS_CD: string;
     SUB_NO_MGT_NoSeq: string;
     BACK_RSN: string): LongInt;
var
     ADOQuery9: TADOQuery;
     liInx: Integer;
     lsSUB_DOC_NO_DMD, lsIN_DEPT, lsIN_YR: string;
     lsDMD_CLS, lsDMD_DEPT, lsDMD_YR, lsDMD_SEQ: string;

     lsStep: string;
     lsGEUSDICT_nextSeq: string;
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
               (*자산관리반납입고번호의 참조장표조회(사용부서반납불출번호)해서
                 사용부서 불출번호의 참조장표조회(청구번호)를 조회한다. *)
               lsStep := '자산관리부서 입고에 대한 사용부서 불출요청한 청구번호 조회';
               SQL.Clear;
               SQL.Text := ' select A.SUB_DOC_NO     SUB_DOC_NO_DMD  ,                                          '
                    + '        A.DEPT_CD        IN_DEPT         ,                                          '
                    + '        A.YR             IN_YR           ,                                           '
                    + '        substring(A.SUB_DOC_NO, 1, 1)                                 DMD_CLS,      '
                    + '        rtrim(Str_replace(substring(A.SUB_DOC_NO, 2, 5), ''-'','''')) DMD_DEPT,     '
                    + '        substring(A.SUB_DOC_NO, 7, 4)                                 DMD_YR,       '
                    + '        CONVERT(numeric, substring(A.SUB_DOC_NO, 11, 5))              DMD_SEQ       '
                    + '   from GEUSDOCT  A, GEMDPICT  B                                                    '
                    + '  Where A.TOUT_CLS  = substring(B.SUB_DOC_NO, 1, 1)                                 '
                    + '    And A.DEPT_CD   = rtrim(Str_replace(substring(B.SUB_DOC_NO, 2, 5), ''-'','''')) '
                    + '    And A.YR        = substring(B.SUB_DOC_NO, 7, 4)                                 '
                    + '    And A.SEQ       = CONVERT(numeric, substring(B.SUB_DOC_NO, 11, 5))              '
                    + '    and B.PUTIN_CLS = ''' + MGT_CLS + '''                                       '
                    + '    And B.DEPT_CD   = ''' + MGT_DEPT_CD + '''                                       '
                    + '    And B.YR        = ''' + MGT_YR + '''                                       '
                    + '    And B.SEQ       = ' + MGT_SEQ;

               Open;
               if RecordCount < 1 then
               begin
                    Showmessage ('자산관리부서 입고에 대한 사용부서 불출요청한 청구번호가 없습니다.');
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
                    Exit;
               end;

               lsSUB_DOC_NO_DMD := FieldByName ('SUB_DOC_NO_DMD').AsString;
               lsIN_DEPT := FieldByname ('IN_DEPT').AsString;
               lsIN_YR := FieldByname ('IN_YR').AsString;
               lsDMD_CLS := FieldByName ('DMD_CLS').AsString;
               lsDMD_DEPT := FieldByName ('DMD_DEPT').AsString;
               lsDMD_YR := FieldByName ('DMD_YR').AsString;
               lsDMD_SEQ := FieldByName ('DMD_SEQ').AsString;

               (*사용부서 입고 SEQ 생성 및 전표번호테이블 수정/생성*)
               lsGEUSDICT_nextSeq := get_nextSEQ ('A', lsIN_DEPT, lsIN_YR);

               if lsGEUSDICT_nextSeq = '0' then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               (*불출 공통 테이블 생성*)
               Result := ins_GEMDPOCT (MGT_CLS, MGT_DEPT_CD, MGT_YR, MGT_SEQ, lsIN_DEPT, lsSUB_DOC_NO_DMD,
                    BDTE, MTR_CNT, TOT_MONY, TOUT_CLS_CD, BACK_RSN, ID, USER_DATE, lsGEUSDICT_nextSeq);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               for liInx := 0 to StrToIntDef (ROW_CNT, 0) - 1 do
               begin
                    (*청구수량 조회*)
                    Close;
                    SQL.Clear;
                    lsStep := '청구수량 조회';
                    SQL.Text := ' select DMD_QTY                                '
                         + '  from GEREQDET                                '
                         + ' Where DMD_CLS   = ''' + lsDMD_CLS + ''''
                         + '   And DEPT_CD   = ''' + lsDMD_DEPT + ''''
                         + '   And YR        = ''' + lsDMD_YR + ''''
                         + '   And SEQ       = ' + lsDMD_SEQ
                         + '   And ASSET_CLS = ''' + ASSET_CLS[liInx] + ''''
                         + '   And MTR_CD    = ''' + MTR_CD[liInx] + ''''
                         + '   And MTR_SUBCD = ''' + MTR_SUBCD[liInx] + '''';
                    Open;

                    if RecordCount < 1 then
                    begin
                         Result := rollback_work (ADOQuery9);
                         Result := 0;
                         ShowMessage ('사용부서 불출요청한 청구명세자료가 없습니다.');
                         Exit;
                    end;
                    (*불출명세 테이블 생성*)
                    Result := ins_GEMDPODT (MGT_CLS, MGT_DEPT_CD, MGT_YR, MGT_SEQ, LINE_NO[liInx],
                         ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx], QTY[liInx], FieldByName ('DMD_QTY').Value);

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

function ge1_t_06_035 (ROW_CNT: string;
     TOUT_CLS: string;
     DEPT_CD: string;
     YR: string;
     I_SLP_CLS: string;
     I_DEPT_CD: string;
     I_YR: string;
     RECE_DEPT_CD: string;
     TOUT_DTE: string;
     BACK_RSN: string;
     MTR_CNT: string;
     TOT_MONY: string;
     TOUT_CLS_CD: string;
     ID: string;
     USER_DATE: string;
     TOUT_NO_noseq: string;
     FIS_DTE: string;
     YR_MON: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     CURR_STCK_QTY: Variant;
     QTY: Variant;
     TOUT_MONY: Variant;
     StateFlag: Variant;
     ACCT_CD: Variant;
     AVE_PRC: Variant): LongInt;
var
     ADOQuery9: TADOQuery;
     liInx: Integer;
     lsNextSeq: string;
     lsStep: string;
begin
     Result := 0;
     lsStep := '';

     //------------- 반납불출 ------------------------------------------
     if not (TOUT_CLS = 'F') then
     begin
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
                    (*불출 공통 테이블 생성*)
                    Result := ins_GEMDPOCT (TOUT_CLS, DEPT_CD, YR, lsNextSeq, RECE_DEPT_CD, '',
                         TOUT_DTE, MTR_CNT, TOT_MONY, TOUT_CLS_CD, BACK_RSN, ID, USER_DATE, '');
                    if Result < 1 then
                    begin
                         Result := rollback_work (ADOQuery9);
                         Result := 0;
                         Exit;
                    end;
                    for liInx := 0 to StrToIntDef (ROW_CNT, 0) - 1 do
                    begin
                         (*불출명세 테이블 생성*)
                         Result := ins_GEMDPODT (TOUT_CLS, DEPT_CD, YR, lsNextSeq, LINE_NO[liInx], ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx], QTY[liInx], '0');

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
          Result := StrToIntDef (lsNextSeq, 0);

          //------------- 선납반납불출 ------------------------------------------
     end
     else if TOUT_CLS = 'F' then
     begin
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
                    (*불출 공통 테이블 생성*)
                    Result := ins_GESOTCMT (TOUT_CLS, DEPT_CD, YR, lsNextSeq, RECE_DEPT_CD, '',
                         TOUT_DTE, MTR_CNT, TOT_MONY, TOUT_CLS_CD, BACK_RSN, ID, USER_DATE, '');
                    if Result < 1 then
                    begin
                         Result := rollback_work (ADOQuery9);
                         Result := 0;
                         Exit;
                    end;
                    for liInx := 0 to StrToIntDef (ROW_CNT, 0) - 1 do
                    begin
                         (*불출명세 테이블 생성*)
                         Result := ins_GESOTDET (TOUT_CLS, DEPT_CD, YR, lsNextSeq, LINE_NO[liInx], ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx], QTY[liInx], '0');
                         set_GESSTMTT (ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx], TOUT_DTE);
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
          Result := StrToIntDef (lsNextSeq, 0);

     end;

end;

function ge1_t_06_036 (ROW_CNT: string;
     TOUT_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     RECE_DEPT_CD: string;
     TOUT_DTE: string;
     BACK_RSN: string;
     MTR_CNT: string;
     TOT_MONY: string;
     TOUT_CLS_CD: string;
     ID: string;
     USER_DATE: string;
     TOUT_NO: string;
     FIS_DTE: string;
     YR_MON: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     CURR_STCK_QTY: Variant;
     QTY: Variant;
     QTY_MINUS: Variant;
     TOUT_MONY: Variant;
     TOUT_MONY_MINUS: Variant;
     StateFlag: Variant;
     ACCT_CD: Variant;
     AVE_PRC: Variant): LongInt;
var
     ADOQuery9: TADOQuery;
     liInx: Integer;
     lsStep: string;
begin
     Result := 0;
     lsStep := '';

     //------------- 반납불출 ------------------------------------------
     if not (TOUT_CLS = 'F') then
     begin
          try
               ADOQuery9 := TADOQuery.Create (Application);
               ADOQuery9.Connection := DM0.ADOConnection1;
               Result := begin_work (ADOQuery9);
               with ADOQuery9 do
               begin
                    (*자산관리부불출공통  테이블 수정 *)
                    Result := upd_GEMDPOCT (RECE_DEPT_CD, '', TOUT_DTE, MTR_CNT, TOT_MONY, TOUT_CLS_CD, '',
                         BACK_RSN, ID, USER_DATE, TOUT_CLS, DEPT_CD, YR, SEQ);
                    if Result < 1 then
                    begin
                         Result := rollback_work (ADOQuery9);
                         Result := 0;
                         Exit;
                    end;
                    for liInx := 0 to StrToIntDef (ROW_CNT, 0) - 1 do
                    begin
                         if StateFlag[liInx] <> 'I' then
                         begin
                              (*자산관리부불출명세  테이블 수정 *)
                              Result := upd_GEMDPODT (ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx], QTY[liInx], '0', TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO[liInx]);
                         end
                         else
                         begin
                              (*자산관리부불출명세  테이블 생성 *)
                              Result := ins_GEMDPODT (TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO[liInx], ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx], QTY[liInx], '0');
                         end;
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

          //------------- 선납반납불출 ------------------------------------------
     end
     else if TOUT_CLS = 'F' then
     begin
          try
               ADOQuery9 := TADOQuery.Create (Application);
               ADOQuery9.Connection := DM0.ADOConnection1;
               Result := begin_work (ADOQuery9);
               with ADOQuery9 do
               begin
                    (*자산관리부불출공통  테이블 수정 *)
                    Result := upd_GESOTCMT (RECE_DEPT_CD, '', TOUT_DTE, MTR_CNT, TOT_MONY, TOUT_CLS_CD, '',
                         BACK_RSN, ID, USER_DATE, TOUT_CLS, DEPT_CD, YR, SEQ);
                    if Result < 1 then
                    begin
                         Result := rollback_work (ADOQuery9);
                         Result := 0;
                         Exit;
                    end;
                    for liInx := 0 to StrToIntDef (ROW_CNT, 0) - 1 do
                    begin
                         if StateFlag[liInx] <> 'I' then
                         begin
                              (*자산관리부불출명세  테이블 수정 *)
                              Result := upd_GESOTDET (ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx], QTY[liInx], '0', TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO[liInx]);
                         end
                         else
                         begin
                              (*자산관리부불출명세  테이블 생성 *)
                              Result := ins_GESOTDET (TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO[liInx], ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx], QTY[liInx], '0');
                         end;
                         set_GESSTMTT (ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx], TOUT_DTE);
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

end;

function ge1_t_06_037 (ROW_CNT: string;
     TOUT_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     RECE_DEPT_CD: string;
     TOUT_DTE: string;
     BACK_RSN: string;
     MTR_CNT: string;
     TOT_MONY: string;
     TOUT_CLS_CD: string;
     ID: string;
     USER_DATE: string;
     TOUT_NO: string;
     FIS_DTE: string;
     YR_MON: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     CURR_STCK_QTY: Variant;
     QTY: Variant;
     QTY_MINUS: Variant;
     TOUT_MONY: Variant;
     TOUT_MONY_MINUS: Variant;
     StateFlag: Variant;
     ACCT_CD: Variant;
     AVE_PRC: Variant): LongInt;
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
               (*불출명세 삭제*)
               Result := del_GEMDPODT (TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO[0]);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               (*불출공통 수정*)
               MTR_CNT := IntToStr (StrToIntDef (MTR_CNT, 0) - 1);
               TOT_MONY := FloatToStr (StrToFloatDef (TOT_MONY, 0) - StrToFloatDef (TOUT_MONY[0], 0));
               Result := upd_GEMDPOCT ('', '', '', MTR_CNT, TOT_MONY, '', '', '', ID, USER_DATE, TOUT_CLS, DEPT_CD, YR, SEQ);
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

function ge1_t_06_038 (ROW_CNT: string;
     TOUT_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     RECE_DEPT_CD: string;
     TOUT_DTE: string;
     BACK_RSN: string;
     MTR_CNT: string;
     TOT_MONY: string;
     TOUT_CLS_CD: string;
     ID: string;
     USER_DATE: string;
     TOUT_NO: string;
     FIS_DTE: string;
     YR_MON: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     CURR_STCK_QTY: Variant;
     QTY: Variant;
     QTY_MINUS: Variant;
     TOUT_MONY: Variant;
     TOUT_MONY_MINUS: Variant;
     StateFlag: Variant;
     ACCT_CD: Variant;
     AVE_PRC: Variant): LongInt;
var
     ADOQuery9: TADOQuery;
     liInx: Integer;
     lsStep: string;
begin
     Result := 0;
     lsStep := '';

     if not (TOUT_CLS = 'F') then
     begin
          try
               ADOQuery9 := TADOQuery.Create (Application);
               ADOQuery9.Connection := DM0.ADOConnection1;
               Result := begin_work (ADOQuery9);
               with ADOQuery9 do
               begin
                    for liInx := 0 to StrToIntDef (ROW_CNT, 0) - 1 do
                    begin
                         (*불출명세 삭제*)
                         Result := del_GEMDPODT (TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO[liInx]);
                         if Result < 1 then
                         begin
                              Result := rollback_work (ADOQuery9);
                              Result := 0;
                              Exit;
                         end;
                    end;
                    (*자산관리부불출공통  테이블 삭제 *)
                    Result := del_GEMDPOCT (TOUT_CLS, DEPT_CD, YR, SEQ);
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

     end
     else if TOUT_CLS = 'F' then
     begin
          try
               ADOQuery9 := TADOQuery.Create (Application);
               ADOQuery9.Connection := DM0.ADOConnection1;
               Result := begin_work (ADOQuery9);
               with ADOQuery9 do
               begin
                    for liInx := 0 to StrToIntDef (ROW_CNT, 0) - 1 do
                    begin
                         (*불출명세 삭제*)
                         Result := del_GESOTDET (TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO[liInx]);
                         set_GESSTMTT (ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx], TOUT_DTE);
                         if Result < 1 then
                         begin
                              Result := rollback_work (ADOQuery9);
                              Result := 0;
                              Exit;
                         end;
                    end;
                    (*자산관리부불출공통  테이블 삭제 *)
                    Result := del_GEMDPOCT (TOUT_CLS, DEPT_CD, YR, SEQ);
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

end;

function ge1_t_06_051 (ROW_CNT: string;
     USE_CLS: string;
     USE_DEPT_CD: string;
     USE_YR: string;
     USE_SEQ: string;
     MGT_CLS: string;
     MGT_DEPT_CD: string;
     MGT_YR: string;
     MGT_SEQ: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     QTY: Variant;
     AVE_PRC: Variant;
     MONY: Variant;
     StateFlag: Variant;
     ACCT_CD: Variant;
     SUB_DOC_NO_USE: string;
     SUB_DOC_NO_MGT: string;
     BDTE: string;
     TOT_MONY: string;
     MTR_CNT: string;
     ID: string;
     USER_DATE: string;
     FIS_DTE: string;
     YR_MON: string;
     TOUT_CLS_CD: string;
     SUB_NO_MGT_NoSeq: string): LongInt;
var
     ADOQuery9: TADOQuery;
     liInx: Integer;
     lsStep: string;
begin
     //사용부서청구테이블과..사용부서 재고관련 테이블은 부분은 트리거에서 수행해줌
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
                    (*불출명세 삭제*)
                    Result := del_GEMDPODT (MGT_CLS, MGT_DEPT_CD, MGT_YR, MGT_SEQ, LINE_NO[liInx]);
                    if Result < 1 then
                    begin
                         Result := rollback_work (ADOQuery9);
                         Result := 0;
                         Exit;
                    end;
               end;
               (*자산관리부불출공통  테이블 삭제 *)
               Result := del_GEMDPOCT (MGT_CLS, MGT_DEPT_CD, MGT_YR, MGT_SEQ);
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

function ge1_t_06_001 (ROW_CNT: string;
     BUY_CLS: string;
     DEPT_CD: string;
     YR: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     REQ_DTE: Variant;
     CURR_STCK_QTY: Variant;
     AUTH_QTY: Variant;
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
     ACCT_CD: Variant;
     CASE_UNT: Variant;
     CONV_QTY: Variant;
     VENDOR_CD: Variant;
     DTE_F: string;
     DTE_T: string): LongInt;
var
     ADOQuery9: TADOQuery;
     liInx: Integer;
     lsStep: string;
     nextSEQ: string;
     count: Integer;
     i: integer;
begin
     Result := 0;
     lsStep := '';

     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          Result := begin_work (ADOQuery9);

          with ADOQuery9 do
          begin
               nextSEQ := get_nextSEQ (I_SLP_CLS, I_DEPT_CD, I_YR);
               geb_ins_GEBRCMST (BUY_CLS, DEPT_CD, YR, nextSEQ, DTE, TOT_MONY, MTR_CNT,
                    BUY_REQ_RSN, REG_CD, BUY_REQ_CLS, DTE_F, DTE_T, ID, USER_DATE);
               count := StrToInt (ROW_CNT);
               for i := 0 to count - 1 do
               begin
                    geb_ins_GEBRDEST (BUY_CLS, DEPT_CD, YR, nextSEQ, LINE_NO[i], ASSET_CLS[i], MTR_CD[i],
                         MTR_SUBCD[i], CASE_UNT[i], CONV_QTY[i], DTE, ACCT_CD[i], CURR_STCK_QTY[i],
                         AUTH_QTY[i], MAYB_PRC[i], MONY[i], VENDOR_CD[i]);
               end; // for end
          end; // with ADOQuery9 end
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
     Result := StrToInt (nextSEQ);

end;

function ge1_t_06_002 (ROW_CNT: string;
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
     AUTH_QTY: Variant;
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
     ACCT_CD: Variant;
     CASE_UNT: Variant;
     CONV_QTY: Variant;
     VENDOR_CD: Variant;
     DTE_F: string;
     DTE_T: string): LongInt;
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
          with ADOQuery9 do
          begin
               count := StrToInt (ROW_CNT);
               for i := 0 to count - 1 do
               begin
                    geb_upd_GEBRCMST (DTE, TOT_MONY, MTR_CNT, BUY_REQ_RSN, REG_CD, BUY_REQ_CLS,
                         ID, USER_DATE, BUY_CLS, DEPT_CD, YR, SEQ);
                    geb_upd_GEBRDEST (ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i], CASE_UNT[i], CONV_QTY[i],
                         REQ_DTE[i], ACCT_CD[i], CURR_STCK_QTY[i], AUTH_QTY[i], MAYB_PRC[i],
                         MONY[i], VENDOR_CD[i], BUY_CLS, DEPT_CD, YR, SEQ, LINE_NO[i]);
               end; // for end
          end; // ADOQuery9 end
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

function ge1_t_06_003 (BUY_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     LINE_NO: string;
     MTR_CD: string;
     MONY: string;
     DTE_F: string;
     DTE_T: string): LongInt;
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

function ge1_t_06_004 (ROW_CNT: string;
     BUY_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     MTR_CD: Variant;
     DTE_F: string;
     DTE_T: string): LongInt;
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
               geb_del_GEBRDEST01 (BUY_CLS, DEPT_CD, YR, SEQ);
               geb_del_GEBRCMST (BUY_CLS, DEPT_CD, YR, SEQ);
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
