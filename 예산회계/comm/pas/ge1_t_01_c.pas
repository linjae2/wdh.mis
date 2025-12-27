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
   myDialogs,
   Variants;
function ins_GECDCMNT(CONT_SEND_CD, DEPT_CD, YR, SEQ, CONT_DTE, VENDOR_CD,
   CONT_SDTE, CONT_EDTE, CONT_MONY, MTR_CNT, OCC_CD,
   CONT_CLS, ID, USER_DATE, HOSPI, BUD_SEQ_NO: string): Integer;

function ins_GECDDETT(CONT_SEND_CD, DEPT_CD, YR, SEQ, ASSET_CLS, MTR_CD, MTR_SUBCD,
   CASE_UNT, CONV_QTY, ACCT_CD, CONT_POINT_QTY, PRC,
   MONY, MAKER_CD: string): Integer;
function del_GECDDETT(CONT_SEND_CD, DEPT_CD, YR, SEQ, LINE_NO: string): Integer;
function del_GECDCMNT(CONT_SEND_CD, DEPT_CD, YR, SEQ: string): Integer;

function get_nextSEQ(I_SLP_CLS, I_DEPT_CD, I_YR: string): string;
function ge1_t_01_012(ROW_CNT: string;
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
   REQ_QTY: Variant;
   PROC_END_DTE: Variant;
   PROC_END_YN: Variant;
   SUM_CHO_CD: Variant;
   I_SLP_CLS: string;
   I_DEPT_CD: string;
   I_YR: string): LongInt;
function ge1_t_01_016(ROW_CNT: string;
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
function ge1_t_01_001(ROW_CNT: string;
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
   REGDTE: string): LongInt;
function ge1_t_01_005(ROW_CNT: string;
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
   REGDTE: string): LongInt;
function ge1_t_01_009(BUY_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   LINE_NO: string;
   MONY: string;
   ID: string;
   USER_DATE: string): LongInt;
function ge1_t_01_020(ROW_CNT: string;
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
   StateFlag: Variant;
   FIS_YR: string;
   FIS_MONTH: string;
   AGRE_STEP: string;
   COST_UNT: string;
   BUD_SEQ_NO: string;
   BUD_DTE: string;
   REGDTE: string): LongInt;
function ge1_t_01_013(BUY_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   LINE_NO: string;
   MONY: string;
   ID: string;
   USER_DATE: string): LongInt;
function ge1_t_01_017(CONT_SEND_CD: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   LINE_NO: string;
   BUD_DTE: string;
   BUY_REQ_NO: string;
   MONY: string;
   ID: string;
   USER_DATE: string): LongInt;
function ge1_t_01_002(BUY_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   LINE_NO: string;
   BUD_DTE: string;
   BUY_REQ_NO: string;
   MONY: string): LongInt;
function ge1_t_01_006(ROW_CNT: string;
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
function ge1_t_01_021(ROW_CNT: string;
   CONT_SEND_CD: string;
   DEPT_CD: string;
   YR: string;
   SEQ: Variant;
   vBUY_REQ_NO: Variant): LongInt;
function ge1_t_01_010(BUY_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string): LongInt;
function ge1_t_01_014(BUY_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string): LongInt;
function ge1_t_01_018(CONT_SEND_CD: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   BUD_DTE: string;
   BUY_REQ_NO: string): LongInt;
function ge1_t_01_003(ROW_CNT: string;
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
   REGDTE: string): LongInt;
function ge1_t_01_007(ROW_CNT: string;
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
   DTE: string;
   MTR_CNT: string;
   TOT_MONY: string;
   ADM_DEPT: string;
   BUY_REQ_RSN: string;
   ID: string;
   USER_DATE: string;
   StateFlag: Variant): LongInt;
function ge1_t_01_022(I_MGT_DEPT: string;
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
function ge1_t_01_015(ROW_CNT: string;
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
function ge1_t_01_019(ROW_CNT: string;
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
   REGDTE: string): LongInt;
function ge1_t_01_004(BUY_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   BUD_DTE: string;
   BUY_REQ_NO: string): LongInt;
function ge1_t_01_008(ROW_CNT: string;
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
function ge1_t_01_023(BUY_CLS: string;
   DEPT_CD: string;
   YR: string;
   DTE: string;
   BUY_REQ_RSN: string;
   REG_CD: string;
   BUY_REQ_CLS: string;
   ID: string;
   USER_DATE: string): LongInt;

implementation
uses DBT0,
   GECommon;
(*계약/납품지시공통테이블을 insert*)

function ins_GECDCMNT(CONT_SEND_CD, DEPT_CD, YR, SEQ, CONT_DTE, VENDOR_CD,
   CONT_SDTE, CONT_EDTE, CONT_MONY, MTR_CNT, OCC_CD,
   CONT_CLS, ID, USER_DATE, HOSPI, BUD_SEQ_NO: string): Integer;
var
   ADOQuery9: TADOQuery;
begin
   Result := 0;
   ADOQuery9 := TADOQuery.Create(Application);
   ADOQuery9.Connection := DM0.ADOConnection1;
   with ADOQuery9 do
   begin
      Close;
      if CONT_MONY = '' then
         CONT_MONY := '0';
      if MTR_CNT = '' then
         MTR_CNT := '0';
      SQL.Clear;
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
         + '             BUD_SEQNO        '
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
         + '         )                                 ';

      {      if ExecSQL <= 0 then
            begin
               MessageDlgTimer('계약/납품지시공통테이블 등록 실패했습니다.');
               Exit;
            end;
       }ExecSQL;
   end;
   Result := 1;
end;

(*계약/납품지시명세 테이블을 insert*)

function ins_GECDDETT(CONT_SEND_CD, DEPT_CD, YR, SEQ, ASSET_CLS, MTR_CD, MTR_SUBCD,
   CASE_UNT, CONV_QTY, ACCT_CD, CONT_POINT_QTY, PRC,
   MONY, MAKER_CD: string): Integer;
var
   ADOQuery9: TADOQuery;
begin
   Result := 0;
   ADOQuery9 := TADOQuery.Create(Application);
   ADOQuery9.Connection := DM0.ADOConnection1;
   with ADOQuery9 do
   begin
      Close;
      if CONV_QTY = '' then
         CONV_QTY := '0';
      if CONT_POINT_QTY = '' then
         CONT_POINT_QTY := '0';
      if PRC = '' then
         PRC := '0';
      if MONY = '' then
         MONY := '0';

      SQL.Clear;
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

      {      if ExecSQL <= 0 then
            begin
               MessageDlgTimer('계약납품지시 명세 테이블 등록 실패하였습니다.');
               Exit;
            end ;
       }ExecSQL;
   end;
   Result := 1;
end;
(*계약/납품지시 공통테이블 삭제*)

function del_GECDCMNT(CONT_SEND_CD, DEPT_CD, YR, SEQ: string): Integer;
var
   ADOQuery9: TADOQuery;
begin
   Result := 0;
   ADOQuery9 := TADOQuery.Create(Application);
   ADOQuery9.Connection := DM0.ADOConnection1;
   with ADOQuery9 do
   begin
      SQL.Clear;
      SQL.Text := ' delete                                          '
         + '   from GECDCMNT                                '
         + '  where CONT_SEND_CD  = ''' + CONT_SEND_CD + ''''
         + '    and DEPT_CD       = ''' + DEPT_CD + ''''
         + '    and YR            = ''' + YR + ''''
         + '    and SEQ           = ' + SEQ;

      {      if ExecSQL <= 0 then
            begin
               MessageDlgTimer('납품지시 공통 테이블 삭제 실패하였습니다.');
               Exit;
            end ;
       }ExecSQL;
   end;
   Result := 1;
end;
(*계약/납품지시 명세테이블 삭제*)

function del_GECDDETT(CONT_SEND_CD, DEPT_CD, YR, SEQ, LINE_NO: string): Integer;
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

      {      if ExecSQL <= 0 then
            begin
               MessageDlgTimer('계약납품지시 테이블 삭제 올류입니다.');
               Exit;
            end;
       }ExecSQL;
   end;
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

function ge1_t_01_001(ROW_CNT: string;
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
   REGDTE: string): LongInt;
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

function ge1_t_01_002(BUY_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   LINE_NO: string;
   BUD_DTE: string;
   BUY_REQ_NO: string;
   MONY: string): LongInt;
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

function ge1_t_01_003(ROW_CNT: string;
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
   REGDTE: string): LongInt;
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

function ge1_t_01_004(BUY_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   BUD_DTE: string;
   BUY_REQ_NO: string): LongInt;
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

function ge1_t_01_005(ROW_CNT: string;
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
   REGDTE: string): LongInt;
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

function ge1_t_01_006(ROW_CNT: string;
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

function ge1_t_01_007(ROW_CNT: string;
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

function ge1_t_01_008(ROW_CNT: string;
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

function ge1_t_01_009(BUY_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   LINE_NO: string;
   MONY: string;
   ID: string;
   USER_DATE: string): LongInt;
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

function ge1_t_01_010(BUY_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string): LongInt;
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

function ge1_t_01_012(ROW_CNT: string;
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
   REQ_QTY: Variant;
   PROC_END_DTE: Variant;
   PROC_END_YN: Variant;
   SUM_CHO_CD: Variant;
   I_SLP_CLS: string;
   I_DEPT_CD: string;
   I_YR: string): LongInt;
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

function ge1_t_01_013(BUY_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   LINE_NO: string;
   MONY: string;
   ID: string;
   USER_DATE: string): LongInt;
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

function ge1_t_01_014(BUY_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string): LongInt;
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

function ge1_t_01_015(ROW_CNT: string;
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

function ge1_t_01_016(ROW_CNT: string;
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

function ge1_t_01_017(CONT_SEND_CD: string;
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
         (*계약/납품지시 명세 삭제*)
         llRc := del_GECDDETT(CONT_SEND_CD, DEPT_CD, YR, SEQ, LINE_NO);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;
         if MONY = '' then
            MONY := '0';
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

         {         if ExecSQL <= 0 then
                  begin
                     MessageDlgTimer('계약/납품지시공통 테이블 수정 실패하였습니다');
                     exit;
                  end ;
          }ExecSQL;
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

function ge1_t_01_018(CONT_SEND_CD: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   BUD_DTE: string;
   BUY_REQ_NO: string): LongInt;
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
         (*계약/납품지시 명세 삭제*)
         llrc := del_GECDDETT(CONT_SEND_CD, DEPT_CD, YR, SEQ, '');
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;
         (*계약/납품지시 공통삭제*)
         llrc := del_GECDCMNT(CONT_SEND_CD, DEPT_CD, YR, SEQ);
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

function ge1_t_01_019(ROW_CNT: string;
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
   REGDTE: string): LongInt;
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
         (*납품지시 공통 insert*)
         llRc := ins_GECDCMNT(CONT_SEND_CD, DEPT_CD, YR, lsNextSEQ, CONT_DTE, VENDOR_CD, CONT_DTE,
            CONT_EDTE, CONT_MONY, MTR_CNT, '2', '', ID, USER_DATE, '1', BUD_SEQ_NO);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;
         for liInx := 0 to StrToIntDef(ROW_CNT, 0) - 1 do
         begin
            (*납품지시 명세 insert*)
            llRc := ins_GECDDETT(CONT_SEND_CD, DEPT_CD, YR, lsNextSEQ, ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx],
               CASE_UNT[liInx], CONV_QTY[liInx], ACCT_CD[liInx], CONT_POINT_QTY[liInx], PRC[liInx],
               MONY[liInx], MAKER_CD[liInx]);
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
   Result := StrToInt(lsNextSEQ);
end;

function ge1_t_01_020(ROW_CNT: string;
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
   llRc: Integer;
   liInx: Integer;
   liPuin_cnt: Integer;
begin
   llRc := 0;
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      ADOTmp := TADOQuery.Create(Application);
      ADOTmp.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
         for liInx := 0 to StrToIntDef(ROW_CNT, 0) - 1 do
         begin
            if CONT_MONY = '' then
               CONT_MONY := '0';
            if MTR_CNT = '' then
               MTR_CNT := '0';
            if CONV_QTY[liInx] = '' then
               CONV_QTY[liInx] := '0';
            if CONT_POINT_QTY[liInx] = '' then
               CONT_POINT_QTY[liInx] := '0';
            if PRC[liInx] = '' then
               PRC[liInx] := '0';
            if MONY[liInx] = '' then
               MONY[liInx] := '0';

            if StateFlag[liInx] = 'I' then
            begin
               (*계약/납품지시명세 테이블을 insert*)
               llRc := ins_GECDDETT(CONT_SEND_CD, DEPT_CD, YR, SEQ, ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx],
                  CASE_UNT[liInx], CONV_QTY[liInx], ACCT_CD[liInx], CONT_POINT_QTY[liInx], PRC[liInx],
                  MONY[liInx], MAKER_CD[liInx]);
               if llRc < 1 then
               begin
                  llRc := rollback_work(ADOQuery9);
                  llRc := 0;
                  Exit;
               end;

            end
            else
               if StateFlag[liInx] <> 'I' then
            begin

               (*계약/납품지시공통 테이블을 update*)
               SQL.clear;
               SQL.Text := ' update  GECDCMNT                                          '
                  + '    set   CONT_DTE           = rtrim(''' + CONT_DTE + ''')'
                  + '        , VENDOR_CD          = rtrim(''' + VENDOR_CD + ''')'
                  + '        , CONT_EDTE          = rtrim(''' + CONT_EDTE + ''')'
                  + '        , CONT_MONY          = ' + CONT_MONY
                  + '        , MTR_CNT            = ' + MTR_CNT
                  + '        , ID                 = rtrim(''' + ID + ''')'
                  + '        , USER_DATE          = rtrim(''' + USER_DATE + ''')'
                  + '  where   CONT_SEND_CD       = rtrim(''' + CONT_SEND_CD + ''')'
                  + '    and   DEPT_CD            = rtrim(''' + DEPT_CD + ''')'
                  + '    and   YR                 = rtrim(''' + YR + ''')'
                  + '    and   SEQ                = ' + SEQ;
               {               if ExecSQL <= 0 then
                              begin
                                 MessageDlgTimer('계약/납품지시공통 테이블 수정 오류입니다.');
                                 llRc := rollback_work(ADOQuery9);
                                 llRc := 0;
                                 Exit;
                              end;
                 }ExecSQL;
               (*계약/납품지시명세 테이블을 update*)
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

               {               if ExecSQL <= 0 then
                              begin
                                 MessageDlgTimer('계약/납품지시명세 테이블 수정 오류입니다.');
                                 llRc := rollback_work(ADOQuery9);
                                 llRc := 0;
                                 Exit;
                              end;
                 }ExecSQL;

               (*수정할 입고번호 조회*)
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

               AdoTmp.Parameters.ParamByName('CONT_SEND_CD').Value := CONT_SEND_CD;
               AdoTmp.Parameters.ParamByName('DEPT_CD1').Value := DEPT_CD;
               AdoTmp.Parameters.ParamByName('DEPT_CD2').Value := DEPT_CD;
               AdoTmp.Parameters.ParamByName('YR').Value := YR;
               AdoTmp.Parameters.ParamByName('SEQ').Value := SEQ;
               AdoTmp.Parameters.ParamByName('ASSET_CLS').Value := ASSET_CLS[liInx];
               AdoTmp.Parameters.ParamByName('MTR_CD').Value := MTR_CD[liInx];
               AdoTmp.Parameters.ParamByName('MTR_SUBCD').Value := MTR_SUBCD[liInx];
               AdoTmp.Parameters.ParamByName('CONT_POINT_QTY').Value := StrToFloatDef(CONT_POINT_QTY[liInx], 0);
               AdoTmp.Open;
               if AdoTmp.RecordCount > 0 then
                  ADoTmp.First;
               while not AdoTmp.EOF do
               begin
                  SQL.Clear;
                  SQL.Text := ' UPDATE GEMDPIDT       '
                     + '   SET CONT_POINT_QTY = ' + CONT_POINT_QTY[liInx]
                     + ' WHERE PUTIN_CLS      = ''' + AdoTmp.FieldByName('PUTIN_CLS').AsString + ''''
                     + '   AND DEPT_CD        = ''' + AdoTmp.FieldByName('DEPT_CD').AsString + ''''
                     + '   AND YR             = ''' + AdoTmp.FieldByName('YR').AsString + ''''
                     + '   AND SEQ            = ' + AdoTmp.FieldByName('SEQ').AsFloat
                     + '   AND ASSET_CLS      = ''' + ASSET_CLS[liInx] + ''''
                     + '   AND MTR_CD         = ''' + MTR_CD[liInx] + ''''
                     + '   AND MTR_SUBCD      = ''' + MTR_SUBCD[liInx] + '''';
                  {                  if ExecSQL <= 0 then
                                    begin
                                       MessageDlgTimer('계약/납품지시공통 테이블 수정 오류입니다.');
                                       llRc := rollback_work(ADOQuery9);
                                       llRc := 0;
                                       Exit;
                                    end;
                    }ExecSQL;
               end;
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

function ge1_t_01_021(ROW_CNT: string;
   CONT_SEND_CD: string;
   DEPT_CD: string;
   YR: string;
   SEQ: Variant;
   vBUY_REQ_NO: Variant): LongInt;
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
            (*계약/납품지시 명세 삭제*)
            llRc := del_GECDDETT(CONT_SEND_CD, DEPT_CD, YR, SEQ[liInx], '');
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;
            (*계약/납품지시 공통삭제*)
            llRc := del_GECDCMNT(CONT_SEND_CD, DEPT_CD, YR, SEQ[liInx]);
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

function ge1_t_01_022(I_MGT_DEPT: string;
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
   llRc: Integer;
   liInx, liRows, liMtrCnt: Integer;
   lsNextSeq, lsVendor_cd: string;
   lfSubTot, lfSumMony: Double;

   VENDOR_CD, ASSET_CLS, MTR_CD, MTR_SUBCD, ACCT_CD, MAKER_CD, MTR_NM_KOR, SZ, CASE_UNT, CONV_QTY,
      UNT, LST_PRC, CURR_STCK_QTY, PROT_STCK, MON_AVR_USE, EXP_POINT_QTY, MONY: Variant;
begin
   llRc := 0;
   liInx := 0;
   lfSubTot := 0;
   lfSumMony := 0;
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      ADOTemp := TADOQuery.Create(Application);
      ADOTemp.Connection := DM0.ADOConnection1;

      llRc := begin_work(ADOQuery9);
      with ADOTemp do
      begin
         Close;
         SQL.Clear;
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

         Parameters.ParamByName('I_MGT_DEPT').Value := I_MGT_DEPT;
         Parameters.ParamByName('ACCT_CD_F').Value := ACCT_CD_F;
         Parameters.ParamByName('ACCT_CD_T').Value := ACCT_CD_T;
         Parameters.ParamByName('I_STCK_DTE').Value := STCK_DTE;
         Parameters.ParamByName('I_CONT_DTE').Value := CONT_DTE;

         Open;
         if RecordCount < 1 then
         begin
            MessageDlgTimer('물품코드정보 테이블 Select ERROR');
            Exit;
         end;
         liRows := RecordCount;
         VENDOR_CD := VarArrayCreate([0, liRows], VarOleStr);
         ASSET_CLS := VarArrayCreate([0, liRows], VarOleStr);
         MTR_CD := VarArrayCreate([0, liRows], VarOleStr);
         MTR_SUBCD := VarArrayCreate([0, liRows], VarOleStr);
         ACCT_CD := VarArrayCreate([0, liRows], VarOleStr);
         MAKER_CD := VarArrayCreate([0, liRows], VarOleStr);
         MTR_NM_KOR := VarArrayCreate([0, liRows], VarOleStr);
         SZ := VarArrayCreate([0, liRows], VarOleStr);
         CASE_UNT := VarArrayCreate([0, liRows], VarOleStr);
         CONV_QTY := VarArrayCreate([0, liRows], VarOleStr);
         UNT := VarArrayCreate([0, liRows], VarOleStr);
         LST_PRC := VarArrayCreate([0, liRows], VarOleStr);
         CURR_STCK_QTY := VarArrayCreate([0, liRows], VarOleStr);
         PROT_STCK := VarArrayCreate([0, liRows], VarOleStr);
         MON_AVR_USE := VarArrayCreate([0, liRows], VarOleStr);
         EXP_POINT_QTY := VarArrayCreate([0, liRows], VarOleStr);
         MONY := VarArrayCreate([0, liRows], VarOleStr);

         liInx := 0;
         while not EOF do
         begin
            VENDOR_CD[liInx] := FieldByName('VENDOR_CD').AsString;
            ASSET_CLS[liInx] := FieldByName('ASSET_CLS').AsString;
            MTR_CD[liInx] := FieldByName('MTR_CD').AsString;
            MTR_SUBCD[liInx] := FieldByName('MTR_SUBCD').AsString;
            ACCT_CD[liInx] := FieldByName('ACCT_CD').AsString;
            MAKER_CD[liInx] := FieldByName('MAKER_CD').AsString;
            MTR_NM_KOR[liInx] := FieldByName('MTR_NM_KOR').AsString;
            SZ[liInx] := FieldByName('SZ').AsString;
            CASE_UNT[liInx] := FieldByName('CASE_UNT').AsString;
            CONV_QTY[liInx] := FieldByName('CONV_QTY').Value;
            UNT[liInx] := FieldByName('UNT').AsString;
            LST_PRC[liInx] := FieldByName('LST_PRC').Value;
            CURR_STCK_QTY[liInx] := FieldByName('CURR_STCK_QTY').Value;
            PROT_STCK[liInx] := FieldByName('PROT_STCK').Value;
            MON_AVR_USE[liInx] := FieldByName('MON_AVR_USE').Value;
            EXP_POINT_QTY[liInx] := FieldByName('EXP_POINT_QTY').Value;
            MONY[liInx] := FieldByName('MONY').Value;
            Next;
            Inc(liInx);
         end;
         Close;
      end;
      (*신규전표번호 생성 및 전표번호테이블 수정/생성*)
      lsNextSeq := get_nextSEQ(I_SLP_CLS, I_DEPT_CD, I_YR);
      SeqFrom := lsNextSeq;                       //Out 변수 값 설정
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
               lsNextSeq := get_nextSEQ(I_SLP_CLS, I_DEPT_CD, I_YR);
               SeqTo := lsNextSeq;                //Out 변수 값 설정
            end;

            lsVendor_cd := VENDOR_CD[liInx];
            liMtrCnt := 0;
            while (lsVendor_cd = VENDOR_CD[liInx]) do
            begin
               (*  if (VENDOR_CD[liInx] = null) then break;  LCN삭제 *)
               if liInx >= liRows then
                  Break;
               (*납품지시 명세 insert*)
               llRc := ins_GECDDETT(CONT_SEND_CD, DEPT_CD, YR, lsNextSEQ, ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx],
                  CASE_UNT[liInx], CONV_QTY[liInx], ACCT_CD[liInx], EXP_POINT_QTY[liInx], LST_PRC[liInx],
                  MONY[liInx], MAKER_CD[liInx]);
               if llRc < 1 then
               begin
                  llRc := rollback_work(ADOQuery9);
                  llRc := 0;
                  Exit;
               end;
               Inc(liMtrCnt);
               lfSubTot := MONY[liInx] + lfSubTot;
               Inc(liInx);

            end;
            (*납품지시 공통 insert*)
            llRc := ins_GECDCMNT(CONT_SEND_CD, DEPT_CD, YR, lsNextSEQ, CONT_DTE, lsVENDOR_CD, CONT_DTE,
               CONT_EDTE, FloatToStr(lfSubTot), IntToStr(liMtrCnt), '1', '', ID, USER_DATE, '1', BUD_SEQ_NO);
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;
            lfSumMony := lfSumMony + lfSubTot;
            lfSubTot := 0;
         end;
      end;
      sum := FloatToStr(lfSumMony);               //Out 변수 값 설정
      cnt := IntToStr(liInx);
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

function ge1_t_01_023(BUY_CLS: string;
   DEPT_CD: string;
   YR: string;
   DTE: string;
   BUY_REQ_RSN: string;
   REG_CD: string;
   BUY_REQ_CLS: string;
   ID: string;
   USER_DATE: string): LongInt;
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


