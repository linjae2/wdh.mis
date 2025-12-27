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
   myDialogs,
   Variants;

(*자산관리부불출공통  테이블 생성 *)
function ins_GEMDPOCT(TOUT_CLS, DEPT_CD, YR, SEQ, RECE_DEPT_CD, SUB_DOC_NO,
   TOUT_DTE, MTR_CNT, TOT_MONY, TOUT_CLS_CD, BACK_RSN, ID, USER_DATE: string): Integer;

(*자산관리부불출공통  테이블 수정 *)
function upd_GEMDPOCT(RECE_DEPT_CD, SUB_DOC_NO, TOUT_DTE, MTR_CNT, TOT_MONY, TOUT_CLS_CD, EQUIP_MGTNO,
   BACK_RSN, ID, USER_DATE, TOUT_CLS, DEPT_CD, YR, SEQ: string): Integer;

(*자산관리부불출공통  테이블 삭제 *)
function del_GEMDPOCT(TOUT_CLS, DEPT_CD, YR, SEQ: string): Integer;

(*자산관리부불출명세  테이블 수정 *)
function upd_GEMDPODT(ASSET_CLS, MTR_CD, MTR_SUBCD, QTY, DMD_QTY, TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO: string): Integer;

(*자산관리부불출명세  테이블 삭제 *)
function del_GEMDPODT(TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO: string): Integer;

(*자산관리부불출명세  테이블 생성 *)
function ins_GEMDPODT(TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD, QTY, DMD_QTY: string): Integer;
(*신규전표 번호 생성*)
function get_nextSEQ(I_SLP_CLS, I_DEPT_CD, I_YR: string): string;

function ge1_t_06_048(ROW_CNT: string;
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
function ge1_t_06_037(ROW_CNT: string;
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
function ge1_t_06_003(BUY_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   LINE_NO: string;
   MTR_CD: string;
   MONY: string;
   DTE_F: string;
   DTE_T: string): LongInt;
function ge1_t_06_041(ROW_CNT: string;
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
function ge1_t_06_049(ROW_CNT: string;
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
function ge1_t_06_038(ROW_CNT: string;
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
function ge1_t_06_004(ROW_CNT: string;
   BUY_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   MTR_CD: Variant;
   DTE_F: string;
   DTE_T: string): LongInt;
function ge1_t_06_042(ROW_CNT: string;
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
function ge1_t_06_035(ROW_CNT: string;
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
function ge1_t_06_001(ROW_CNT: string;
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
function ge1_t_06_039(ROW_CNT: string;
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
function ge1_t_06_050(ROW_CNT: string;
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
function ge1_t_06_047(ROW_CNT: string;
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
function ge1_t_06_036(ROW_CNT: string;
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
function ge1_t_06_002(ROW_CNT: string;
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
function ge1_t_06_051(ROW_CNT: string;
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
function ge1_t_06_040(ROW_CNT: string;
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
   GECommon;

(*자산관리부불출공통  테이블 생성 *)

function ins_GEMDPOCT(TOUT_CLS, DEPT_CD, YR, SEQ, RECE_DEPT_CD, SUB_DOC_NO,
   TOUT_DTE, MTR_CNT, TOT_MONY, TOUT_CLS_CD, BACK_RSN, ID, USER_DATE: string): Integer;
var
   ADOQuery9: TADOQuery;
begin
   Result := 0;
   ADOQuery9 := TADOQuery.Create(Application);
   ADOQuery9.Connection := DM0.ADOConnection1;
   with ADOQuery9 do
   begin
      if MTR_CNT = '' then
         MTR_CNT := '1';
      if TOT_MONY = '' then
         TOT_MONY := '0';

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
         + '                       , rtrim(''' + TOUT_CLS_CD + ''')'
         + '                       , rtrim(''' + BACK_RSN + ''')'
         + '                       , rtrim(''' + ID + ''')'
         + '                       , rtrim(''' + USER_DATE + ''') )';

      {      if ExecSQL <= 0 then
            begin
               MessageDlgTimer('자산관리부불출공통  테이블 생성 실패하였습니다.');
               Exit;
            end;
       }ExecSQL;
   end;
   Result := 1;
end;

(*자산관리부불출공통  테이블 수정 *)

function upd_GEMDPOCT(RECE_DEPT_CD, SUB_DOC_NO, TOUT_DTE, MTR_CNT, TOT_MONY, TOUT_CLS_CD, EQUIP_MGTNO,
   BACK_RSN, ID, USER_DATE, TOUT_CLS, DEPT_CD, YR, SEQ: string): Integer;
var
   ADOQuery9: TADOQuery;
begin
   Result := 0;
   ADOQuery9 := TADOQuery.Create(Application);
   ADOQuery9.Connection := DM0.ADOConnection1;
   with ADOQuery9 do
   begin
      if MTR_CNT = '' then
         MTR_CNT := '0';
      if TOT_MONY = '' then
         TOT_MONY := '0';
      Close;
      SQL.Clear;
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

      {      if ExecSQL <= 0 then
            begin
               MessageDlgTimer('자산관리부불출공통  테이블 수정 실패하였습니다.');
               Exit;
            end;
       }ExecSQL;
   end;
   Result := 1;
end;

(*자산관리부불출공통  테이블 삭제 *)

function del_GEMDPOCT(TOUT_CLS, DEPT_CD, YR, SEQ: string): Integer;
var
   ADOQuery9: TADOQuery;
begin
   Result := 0;
   ADOQuery9 := TADOQuery.Create(Application);
   ADOQuery9.Connection := DM0.ADOConnection1;
   with ADOQuery9 do
   begin
      Close;
      SQL.Clear;
      SQL.Text := ' delete from GEMDPOCT                                                               '
         + ' where TOUT_CLS           =  ''' + TOUT_CLS + ''''
         + '   and DEPT_CD            =  ''' + DEPT_CD + ''''
         + '   and YR                 =  ''' + YR + ''''
         + '   and SEQ                =  ' + SEQ;

      {      if ExecSQL <= 0 then
            begin
               MessageDlgTimer('자산관리부불출공통  테이블 삭제 실패하였습니다.');
               Exit;
            end;
       }ExecSQL;
   end;
   Result := 1;
end;

(*자산관리부불출명세  테이블 수정 *)

function upd_GEMDPODT(ASSET_CLS, MTR_CD, MTR_SUBCD, QTY, DMD_QTY, TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO: string): Integer;
var
   ADOQuery9: TADOQuery;
begin
   Result := 0;
   ADOQuery9 := TADOQuery.Create(Application);
   ADOQuery9.Connection := DM0.ADOConnection1;
   with ADOQuery9 do
   begin
      if QTY = '' then
         QTY := '0';
      if DMD_QTY = '' then
         DMD_QTY := '0';

      Close;
      SQL.Clear;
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

      {      if ExecSQL <= 0 then
            begin
               MessageDlgTimer('자산관리부불출명세  테이블 수정 실패하였습니다.');
               Exit;
            end;
       }ExecSQL;
   end;
   Result := 1;
end;

(*자산관리부불출명세  테이블 삭제 *)

function del_GEMDPODT(TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO: string): Integer;
var
   ADOQuery9: TADOQuery;
begin
   Result := 0;
   ADOQuery9 := TADOQuery.Create(Application);
   ADOQuery9.Connection := DM0.ADOConnection1;
   with ADOQuery9 do
   begin

      Close;
      SQL.Clear;
      SQL.Text := ' delete from GEMDPODT                        '
         + '  where TOUT_CLS     = ''' + TOUT_CLS + ''''
         + '    and DEPT_CD      = ''' + DEPT_CD + ''''
         + '    and YR           = ''' + YR + ''''
         + '    and SEQ          = ' + SEQ
         + '    and LINE_NO      = ' + LINE_NO;

      {      if ExecSQL <= 0 then
            begin
               MessageDlgTimer('자산관리부불출명세  테이블 삭제 실패하였습니다.');
               Exit;
            end;
       }ExecSQL;
   end;
   Result := 1;
end;

(*자산관리부불출명세  테이블 생성 *)

function ins_GEMDPODT(TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD, QTY, DMD_QTY: string): Integer;
var
   ADOQuery9: TADOQuery;
begin
   Result := 0;
   ADOQuery9 := TADOQuery.Create(Application);
   ADOQuery9.Connection := DM0.ADOConnection1;
   with ADOQuery9 do
   begin
      if QTY = '' then
         QTY := '0';
      if DMD_QTY = '' then
         DMD_QTY := '0';

      Close;
      SQL.Clear;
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

      {      if ExecSQL <= 0 then
            begin
               MessageDlgTimer('자산관리부불출명세  테이블 생성 실패하였습니다.');
               Exit;
            end;
       }ExecSQL;
   end;
   Result := 1;
end;

(*새로운 전표번호 생성*)

function get_nextSEQ(I_SLP_CLS, I_DEPT_CD, I_YR: string): string;
var
   ADOQuery9: TADOQuery;
   lsNextSeq: string;

begin

   lsNextSeq := '1';

   ADOQuery9 := TADOQuery.Create(Application);
   ADOQuery9.Connection := DM0.ADOConnection1;
   with ADOQuery9 do
   begin
      Close;
      SQL.Clear;
      SQL.Text := ' Select  isnull(Max(SEQ),0)+1   nextSEQ  '
         + '   from  GESSSNMT                        '
         + '  Where  SLP_CLS = ''' + I_SLP_CLS + ''''
         + '    And  DEPT_CD = ''' + I_DEPT_CD + ''''
         + '    And  YR      = ''' + I_YR + '''';
      Open;
      if FieldByName('nextSEQ').Value > 1 then
      begin
         lsNextSeq := FieldByName('nextSEQ').Value;
         Close;
         SQL.Clear;
         SQL.Text := ' update GESSSNMT                         '
            + '    set SEQ      = ' + lsNextSeq
            + '  where SLP_CLS  = rtrim(''' + I_SLP_CLS + ''')'
            + '    and DEPT_CD  = rtrim(''' + I_DEPT_CD + ''')'
            + '    and YR       = rtrim(''' + I_YR + ''')';

      end
      else
         if FieldByName('nextSEQ').Value = 1 then
      begin
         Close;
         SQL.Clear;
         SQL.Text := ' insert into GESSSNMT(SLP_CLS,             '
            + '                      DEPT_CD,             '
            + '                      YR     ,             '
            + '                      SEQ    )             '
            + '              values ( rtrim(''' + I_SLP_CLS + ''')'
            + '                      ,rtrim(''' + I_DEPT_CD + ''')'
            + '                      ,rtrim(''' + I_YR + ''')'
            + '                      , 1                  '
            + '                     )                     ';

      end;

      {      if ExecSQL <= 0 then
            begin
               MessageDlgTimer('전표번호 테이블 수정 실패하였습니다');
               exit;
            end ;
       }ExecSQL;
      Close;
   end;
   Result := lsNextSeq;
end;

function ge1_t_06_039(ROW_CNT: string;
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
   llRc: Integer;
   liInx: Integer;
begin
   llRc := 0;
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
         MessageDlgTimer(E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge1_t_06_040(ROW_CNT: string;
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
   llRc: Integer;
   liInx: Integer;
begin
   llRc := 0;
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
         MessageDlgTimer(E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge1_t_06_041(ROW_CNT: string;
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
   llRc: Integer;
   liInx: Integer;
begin
   llRc := 0;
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
         MessageDlgTimer(E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge1_t_06_042(ROW_CNT: string;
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
   llRc: Integer;
   liInx: Integer;
begin
   llRc := 0;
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
         MessageDlgTimer(E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge1_t_06_047(ROW_CNT: string;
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
   llRc: Integer;
   liInx: Integer;
begin
   llRc := 0;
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
         MessageDlgTimer(E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge1_t_06_048(ROW_CNT: string;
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
   llRc: Integer;
   liInx: Integer;
begin
   llRc := 0;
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
         MessageDlgTimer(E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge1_t_06_049(ROW_CNT: string;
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
   llRc: Integer;
   liInx: Integer;
begin
   llRc := 0;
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
         MessageDlgTimer(E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge1_t_06_050(ROW_CNT: string;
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
   llRc: Integer;
   liInx: Integer;
begin
   llRc := 0;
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
         MessageDlgTimer(E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge1_t_06_035(ROW_CNT: string;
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
   llRc: Integer;
   liInx: Integer;
   lsNextSeq: string;
begin
   llRc := 0;
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      (*신규전표번호 생성 및 전표번호테이블 수정/생성*)
      lsNextSeq := get_nextSEQ(I_SLP_CLS, I_DEPT_CD, I_YR);

      with ADOQuery9 do
      begin
         (*불출 공통 테이블 생성*)
         llRc := ins_GEMDPOCT(TOUT_CLS, DEPT_CD, YR, lsNextSeq, RECE_DEPT_CD, '',
            TOUT_DTE, MTR_CNT, TOT_MONY, TOUT_CLS_CD, BACK_RSN, ID, USER_DATE);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;
         for liInx := 0 to StrToIntDef(ROW_CNT, 0) - 1 do
         begin
            (*불출명세 테이블 생성*)
            llRc := ins_GEMDPODT(TOUT_CLS, DEPT_CD, YR, lsNextSeq, LINE_NO[liInx], ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx], QTY[liInx], '0');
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
         MessageDlgTimer(E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := StrToIntDef(lsNextSeq, 0);
   Result := llRc;
end;

function ge1_t_06_036(ROW_CNT: string;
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
   llRc: Integer;
   liInx: Integer;
begin
   llRc := 0;
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
         (*자산관리부불출공통  테이블 수정 *)
         llRc := upd_GEMDPOCT(RECE_DEPT_CD, '', TOUT_DTE, MTR_CNT, TOT_MONY, TOUT_CLS_CD, '',
            BACK_RSN, ID, USER_DATE, TOUT_CLS, DEPT_CD, YR, SEQ);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;
         for liInx := 0 to StrToIntDef(ROW_CNT, 0) - 1 do
         begin
            if StateFlag[liInx] <> 'I' then
            begin
               (*자산관리부불출명세  테이블 수정 *)
               llRc := upd_GEMDPODT(ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx], QTY[liInx], '0', TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO[liInx]);
            end
            else
            begin
               (*자산관리부불출명세  테이블 생성 *)
               llRc := ins_GEMDPODT(TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO[liInx], ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx], QTY[liInx], '0');
            end;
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
         MessageDlgTimer(E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge1_t_06_037(ROW_CNT: string;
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
   llRc: Integer;
   liInx: Integer;
begin
   llRc := 0;
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
         (*불출명세 삭제*)
         llRc := del_GEMDPODT(TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO[0]);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;
         (*불출공통 수정*)
         MTR_CNT := IntToStr(StrToIntDef(MTR_CNT, 0) - 1);
         TOT_MONY := FloatToStr(StrToFloatDef(TOT_MONY, 0) - StrToFloatDef(TOUT_MONY[0], 0));
         llRc := upd_GEMDPOCT('', '', '', MTR_CNT, TOT_MONY, '', '', '', ID, USER_DATE, TOUT_CLS, DEPT_CD, YR, SEQ);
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
         MessageDlgTimer(E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge1_t_06_038(ROW_CNT: string;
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
   llRc: Integer;
   liInx: Integer;
begin
   llRc := 0;
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
         for liInx := 0 to StrToIntDef(ROW_CNT, 0) - 1 do
         begin
            (*불출명세 삭제*)
            llRc := del_GEMDPODT(TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO[liInx]);
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;
         end;
         (*자산관리부불출공통  테이블 삭제 *)
         llRc := del_GEMDPOCT(TOUT_CLS, DEPT_CD, YR, SEQ);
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
         MessageDlgTimer(E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge1_t_06_051(ROW_CNT: string;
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
   llRc: Integer;
   liInx: Integer;
begin
   llRc := 0;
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
         MessageDlgTimer(E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge1_t_06_001(ROW_CNT: string;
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
   llRc: Integer;
   liInx: Integer;
begin
   llRc := 0;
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
         MessageDlgTimer(E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge1_t_06_002(ROW_CNT: string;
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
   llRc: Integer;
   liInx: Integer;
begin
   llRc := 0;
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
         MessageDlgTimer(E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge1_t_06_003(BUY_CLS: string;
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
   llRc: Integer;
   liInx: Integer;
begin
   llRc := 0;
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
         MessageDlgTimer(E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge1_t_06_004(ROW_CNT: string;
   BUY_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   MTR_CD: Variant;
   DTE_F: string;
   DTE_T: string): LongInt;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   liInx: Integer;
begin
   llRc := 0;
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
         MessageDlgTimer(E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

end.

