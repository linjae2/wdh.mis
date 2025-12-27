unit ge1_t_02_c;
interface
uses SysUtils,
   Windows,
   Messages,
   Classes,
   Controls,
   Forms,
   ADODB,
   Dialogs,
   myDialogs;
function upd_GEMDPICT(PUTIN_DTE, TOT_MONY, MTR_CNT, PUTIN_CLS_CD, DELAY_DAYS, PLACE,
   ID, USER_DATE, PUTIN_CLS, DEPT_CD, YR, SEQ: string): Integer;
function ins_GEMDPICT(PUTIN_CLS, DEPT_CD, YR, SEQ, SEND_DEPT_CD, VENDOR_CD, SUB_DOC_NO,
   PUTIN_DTE, TOT_MONY, MTR_CNT, PUTIN_CLS_CD, DELAY_DAYS, PLACE, ID, USER_DATE: string): Integer;
function del_GEMDPICT(PUTIN_CLS, DEPT_CD, YR, SEQ: string): Integer;
function upd_GEMDPIDT(QTY, PRC, PUTIN_MONY, PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO: string): Integer;
function ins_GEMDPIDT(PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD,
   QTY, PRC, PUTIN_MONY, MAKER_CD, CONT_POINT_QTY: string): Integer;
function del_GEMDPIDT(PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO: string): Integer;
function get_nextSEQ(I_SLP_CLS, I_DEPT_CD, I_YR: string): string;
function sel_GEMDPICT(PUTIN_CLS, DEPT_CD, YR, SEQ: string;
   var SUB_DOC_NO_CLS: string; var SUB_DOC_NO_DEPT: string; var SUB_DOC_NO_YR: string; var SUB_DOC_NO_SEQ: string): Integer;
function sel_GECDDETT02(CONT_SEND_CD, DEPT_CD, YR, SEQ, ASSET_CLS, MTR_CD, MTR_SUBCD, CONT_POINT_QTY: string;
   var old_PUTIN_SUM_QTY: string): Integer;

function upd_GECDCMNT(SEND_END_CD, PUTIN_NO, ID, USER_DATE, CONT_SEND_CD, DEPT_CD, YR, SEQ: string): Integer;
function upd_GECDDETT(PUTIN_SUM_QTY, LST_PUTIN_DTE, PUTIN_END_YN, FXASSET_MGTNO,
   CONT_SEND_CD, DEPT_CD, YR, SEQ, ASSET_CLS, MTR_CD, MTR_SUBCD: string): Integer;

function ge1_t_02_023(ROW_CNT: string;
   CONT_SEND_CD: string;
   CONT_SEND_DEPT_CD: string;
   CONT_SEND_YR: string;
   CONT_SEND_SEQ: string;
   PUTIN_CLS: string;
   DEPT_CD: string;
   YR: string;
   I_SLP_CLS: string;
   I_DEPT_CD: string;
   I_YR: string;
   LINE_NO: Variant;
   ASSET_CLS: Variant;
   MTR_CD: Variant;
   MTR_SUBCD: Variant;
   CONT_POINT_QTY: Variant;
   QTY: Variant;
   PRC: Variant;
   PUTIN_MONY: Variant;
   MAKER_CD: Variant;
   StateFlag: Variant;
   FXASSET_MGTNO: Variant;
   ACCT_CD: Variant;
   PUTIN_END_YN: Variant;
   SEND_DEPT_CD: string;
   VENDOR_CD: string;
   SUB_DOC_NO: string;
   PUTIN_DTE: string;
   TOT_MONY: string;
   MTR_CNT: string;
   PUTIN_CLS_CD: string;
   ID: string;
   USER_DATE: string;
   SEND_END_CD: string;
   LST_PUTIN_DTE: string;
   YR_MON: string;
   DELAY_DAYS: string;
   PLACE: string;
   BUD_DTE: string;
   REGDTE: string;
   FIS_YR: string;
   COST_UNT: string;
   FIS_MONTH: string;
   AGRE_STEP: string;
   PUTIN_NO_noseq: string;
   CONV_QTY: Variant): LongInt;
function ge1_t_02_024(ROW_CNT: string;
   CONT_SEND_CD: string;
   CONT_SEND_DEPT_CD: string;
   CONT_SEND_YR: string;
   CONT_SEND_SEQ: string;
   PUTIN_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   LINE_NO: Variant;
   ASSET_CLS: Variant;
   MTR_CD: Variant;
   MTR_SUBCD: Variant;
   CONT_POINT_QTY: Variant;
   QTY: Variant;
   QTY_MINUS: Variant;
   PRC: Variant;
   PUTIN_MONY: Variant;
   PUTIN_MONY_MINUS: Variant;
   MAKER_CD: Variant;
   StateFlag: Variant;
   FXASSET_MGTNO: Variant;
   ACCT_CD: Variant;
   PUTIN_END_YN: Variant;
   SEND_DEPT_CD: string;
   VENDOR_CD: string;
   SUB_DOC_NO: string;
   PUTIN_DTE: string;
   TOT_MONY: string;
   MTR_CNT: string;
   PUTIN_CLS_CD: string;
   ID: string;
   USER_DATE: string;
   SEND_END_CD: string;
   LST_PUTIN_DTE: string;
   YR_MON: string;
   DELAY_DAYS: string;
   PLACE: string;
   BUD_DTE: string;
   REGDTE: string;
   FIS_YR: string;
   COST_UNT: string;
   FIS_MONTH: string;
   AGRE_STEP: string;
   PUTIN_NO_noseq: string;
   CONV_QTY: Variant): LongInt;
function ge1_t_02_025(ROW_CNT: string;
   CONT_SEND_CD: string;
   CONT_SEND_DEPT_CD: string;
   CONT_SEND_YR: string;
   CONT_SEND_SEQ: string;
   PUTIN_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   LINE_NO: Variant;
   ASSET_CLS: Variant;
   MTR_CD: Variant;
   MTR_SUBCD: Variant;
   CONT_POINT_QTY: Variant;
   QTY: Variant;
   QTY_MINUS: Variant;
   PRC: Variant;
   PUTIN_MONY: Variant;
   PUTIN_MONY_MINUS: Variant;
   MAKER_CD: Variant;
   StateFlag: Variant;
   FXASSET_MGTNO: Variant;
   ACCT_CD: Variant;
   PUTIN_END_YN: Variant;
   SEND_DEPT_CD: string;
   VENDOR_CD: string;
   SUB_DOC_NO: string;
   PUTIN_DTE: string;
   TOT_MONY: string;
   MTR_CNT: string;
   PUTIN_CLS_CD: string;
   ID: string;
   USER_DATE: string;
   SEND_END_CD: string;
   LST_PUTIN_DTE: string;
   YR_MON: string;
   DELAY_DAYS: string;
   PLACE: string;
   BUD_DTE: string;
   BUY_REQ_NO: string;
   CONV_QTY: Variant): LongInt;
function ge1_t_02_026(ROW_CNT: string;
   CONT_SEND_CD: string;
   CONT_SEND_DEPT_CD: string;
   CONT_SEND_YR: string;
   CONT_SEND_SEQ: string;
   PUTIN_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   LINE_NO: Variant;
   ASSET_CLS: Variant;
   MTR_CD: Variant;
   MTR_SUBCD: Variant;
   CONT_POINT_QTY: Variant;
   QTY: Variant;
   QTY_MINUS: Variant;
   PRC: Variant;
   PUTIN_MONY: Variant;
   PUTIN_MONY_MINUS: Variant;
   MAKER_CD: Variant;
   StateFlag: Variant;
   FXASSET_MGTNO: Variant;
   ACCT_CD: Variant;
   PUTIN_END_YN: Variant;
   SEND_DEPT_CD: string;
   VENDOR_CD: string;
   SUB_DOC_NO: string;
   PUTIN_DTE: string;
   TOT_MONY: string;
   MTR_CNT: string;
   PUTIN_CLS_CD: string;
   ID: string;
   USER_DATE: string;
   SEND_END_CD: string;
   LST_PUTIN_DTE: string;
   YR_MON: string;
   DELAY_DAYS: string;
   PLACE: string;
   BUD_DTE: string;
   BUY_REQ_NO: string;
   CONV_QTY: Variant): LongInt;
function ge1_t_02_031(ROW_CNT: string;
   PUTIN_CLS: string;
   DEPT_CD: string;
   YR: string;
   I_SLP_CLS: string;
   I_DEPT_CD: string;
   I_YR: string;
   LINE_NO: Variant;
   ASSET_CLS: Variant;
   MTR_CD: Variant;
   MTR_SUBCD: Variant;
   QTY: Variant;
   PRC: Variant;
   PUTIN_MONY: Variant;
   MAKER_CD: Variant;
   StateFlag: Variant;
   ACCT_CD: Variant;
   VENDOR_CD: string;
   PUTIN_DTE: string;
   TOT_MONY: string;
   MTR_CNT: string;
   PUTIN_CLS_CD: string;
   ID: string;
   USER_DATE: string;
   YR_MON: string;
   BUD_DTE: string;
   REGDTE: string;
   FIS_YR: string;
   COST_UNT: string;
   FIS_MONTH: string;
   AGRE_STEP: string;
   PUTIN_NO_noseq: string): LongInt;
function ge1_t_02_032(ROW_CNT: string;
   PUTIN_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   LINE_NO: Variant;
   ASSET_CLS: Variant;
   MTR_CD: Variant;
   MTR_SUBCD: Variant;
   QTY: Variant;
   QTY_MINUS: Variant;
   PRC: Variant;
   PUTIN_MONY: Variant;
   PUTIN_MONY_MINUS: Variant;
   MAKER_CD: Variant;
   StateFlag: Variant;
   ACCT_CD: Variant;
   VENDOR_CD: string;
   PUTIN_DTE: string;
   TOT_MONY: string;
   MTR_CNT: string;
   PUTIN_CLS_CD: string;
   ID: string;
   USER_DATE: string;
   YR_MON: string;
   BUD_DTE: string;
   REGDTE: string;
   FIS_YR: string;
   COST_UNT: string;
   FIS_MONTH: string;
   AGRE_STEP: string;
   PUTIN_NO_noseq: string): LongInt;
function ge1_t_02_033(ROW_CNT: string;
   PUTIN_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   LINE_NO: Variant;
   ASSET_CLS: Variant;
   MTR_CD: Variant;
   MTR_SUBCD: Variant;
   QTY: Variant;
   QTY_MINUS: Variant;
   PRC: Variant;
   PUTIN_MONY: Variant;
   PUTIN_MONY_MINUS: Variant;
   MAKER_CD: Variant;
   StateFlag: Variant;
   ACCT_CD: Variant;
   VENDOR_CD: string;
   PUTIN_DTE: string;
   TOT_MONY: string;
   MTR_CNT: string;
   PUTIN_CLS_CD: string;
   ID: string;
   USER_DATE: string;
   YR_MON: string;
   BUD_DTE: string;
   BUY_REQ_NO: string): LongInt;
function ge1_t_02_034(ROW_CNT: string;
   PUTIN_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   LINE_NO: Variant;
   ASSET_CLS: Variant;
   MTR_CD: Variant;
   MTR_SUBCD: Variant;
   QTY: Variant;
   QTY_MINUS: Variant;
   PRC: Variant;
   PUTIN_MONY: Variant;
   PUTIN_MONY_MINUS: Variant;
   MAKER_CD: Variant;
   StateFlag: Variant;
   ACCT_CD: Variant;
   VENDOR_CD: string;
   PUTIN_DTE: string;
   TOT_MONY: string;
   MTR_CNT: string;
   PUTIN_CLS_CD: string;
   ID: string;
   USER_DATE: string;
   YR_MON: string;
   BUD_DTE: string;
   BUY_REQ_NO: string): LongInt;

implementation
uses DBT0,
   GECommon,
   GEFunc;
(*upd_GEMDPICT-자산관리부 입고공통 테이블 Update*)

function upd_GEMDPICT(PUTIN_DTE, TOT_MONY, MTR_CNT, PUTIN_CLS_CD, DELAY_DAYS, PLACE,
   ID, USER_DATE, PUTIN_CLS, DEPT_CD, YR, SEQ: string): Integer;
var
   ADOQuery9: TADOQuery;
begin
   Result := 0;
   ADOQuery9 := TADOQuery.Create(Application);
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

      {       if ExecSQL <= 0 then
            begin
               MessageDlgTimer('자산관리부 입고공통 테이블 수정 실패하였습니다');
               exit;
            end ; }
      EXECSQL;
   end;
   Result := 1;
end;

(*자산관리부 입고공통 테이블 등록*)

function ins_GEMDPICT(PUTIN_CLS, DEPT_CD, YR, SEQ, SEND_DEPT_CD, VENDOR_CD, SUB_DOC_NO,
   PUTIN_DTE, TOT_MONY, MTR_CNT, PUTIN_CLS_CD, DELAY_DAYS, PLACE, ID, USER_DATE: string): Integer;
var
   ADOQuery9: TADOQuery;
begin
   Result := 0;
   ADOQuery9 := TADOQuery.Create(Application);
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
         + '                       DELAY_DAYS      ,       '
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
         + '                     , ' + DELAY_DAYS
         + '                     , ' + PLACE
         + '                     , rtrim(''' + ID + ''')'
         + '                     , rtrim(''' + USER_DATE + ''')'
         + '                   )                           ';

      {     if ExecSQL <= 0 then
            begin
               MessageDlgTimer('자산관리부 입고공통 테이블 등록 실패하였습니다');
               exit;
            end;
       }ExecSQL;

   end;
   Result := 1;
end;
(*입고공통 테이블 삭제(입고번호삭제)*)

function del_GEMDPICT(PUTIN_CLS, DEPT_CD, YR, SEQ: string): Integer;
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

      SQL.Text := ' delete                                      '
         + '  from GEMDPICT                              '
         + ' where PUTIN_CLS    = ''' + PUTIN_CLS + ''''
         + '   and	DEPT_CD      = ''' + DEPT_CD + ''''
         + '   and	YR           = ''' + YR + ''''
         + '   and	SEQ          = ' + SEQ;

      {      if ExecSQL <= 0 then
            begin
               MessageDlgTimer('입고공통 테이블 삭제(입고번호삭제) 실패하였습니다.');
               Exit;
            end;
       }ExecSQL;
   end;
   Result := 1;
end;
(*입고명세 테이블 Update*)

function upd_GEMDPIDT(QTY, PRC, PUTIN_MONY, PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO: string): Integer;
var
   ADOQuery9: TADOQuery;
begin
   Result := 0;
   ADOQuery9 := TADOQuery.Create(Application);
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
      SQL.Text := ' update GEMDPIDT               '
         + '    set   QTY                = ' + QTY
         + '        , PRC                = ' + PRC
         + '        , PUTIN_MONY         = ' + PUTIN_MONY
         + '  where  PUTIN_CLS           = rtrim(''' + PUTIN_CLS + ''')'
         + '    and  DEPT_CD             = rtrim(''' + DEPT_CD + ''')'
         + '    and  YR                  = rtrim(''' + YR + ''')'
         + '    and  SEQ                 = ' + SEQ
         + '    and  LINE_NO             = ' + LINE_NO;

      {      if ExecSQL <= 0 then
            begin
               MessageDlgTimer('입고명세 테이블 수정 실패하였습니다.');
               Exit;
            end ;
       }ExecSQL;
   end;
   Result := 1;
end;
(*자산관리부 입고명세 테이블 insert*)

function ins_GEMDPIDT(PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD,
   QTY, PRC, PUTIN_MONY, MAKER_CD, CONT_POINT_QTY: string): Integer;
var
   ADOQuery9: TADOQuery;
begin
   Result := 0;
   ADOQuery9 := TADOQuery.Create(Application);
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
      {      if ExecSQL <= 0 then
            begin
               MessageDlgTimer('자산관리부 입고명세 테이블 생성 실패하였습니다.');
               Exit;
            end;
       }ExecSQL;
   end;
   Result := 1;
end;
(*입고명세 테이블 삭제*)

function del_GEMDPIDT(PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO: string): Integer;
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

      SQL.Text := ' delete                                      '
         + '  from GEMDPIDT                              '
         + ' where PUTIN_CLS    = ''' + PUTIN_CLS + ''''
         + '   and	DEPT_CD      = ''' + DEPT_CD + ''''
         + '   and	YR           = ''' + YR + ''''
         + '   and	SEQ          = ' + SEQ
         + '   and	LINE_NO      = ' + LINE_NO;

      {      if ExecSQL <= 0 then
            begin
               MessageDlgTimer('입고명세 테이블 삭제 실패입니다.');
               Exit;
            end ;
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
   ADOquery9.LockType := ltBatchOptimistic;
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
               MessageDlgTimer(InttoStr(   ADOQuery9.RowsAffected     ));
               MessageDlgTimer('전표번호 테이블 수정 실패하였습니다');
               exit;
            end ;
       }ExecSQL;
      Close;
   end;
   Result := lsNextSeq;
end;
(*계납/지시공통/명세테이블 수정을 위해 필요한 seq를 입고공통테이블에서 조회해옴*)

function sel_GEMDPICT(PUTIN_CLS, DEPT_CD, YR, SEQ: string;
   var SUB_DOC_NO_CLS: string; var SUB_DOC_NO_DEPT: string; var SUB_DOC_NO_YR: string; var SUB_DOC_NO_SEQ: string): Integer;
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
      SQL.Text := ' select substring(SUB_DOC_NO,1,1)                                   SUB_DOC_NO_CLS, '
         + '        rtrim(Str_replace(substring(SUB_DOC_NO,2,5),''-'','' ''))   SUB_DOC_NO_DEPT,'
         + '        substring(SUB_DOC_NO,7,4)                                   SUB_DOC_NO_YR,  '
         + '        convert(numeric(4), (substring(SUB_DOC_NO,11,5)))           SUB_DOC_NO_SEQ  '
         + '   from GEMDPICT                                                                    '
         + '  Where PUTIN_CLS = :I_PUTIN_CLS                                                    '
         + '    And DEPT_CD   = :I_DEPT_CD                                                      '
         + '    And YR        = :I_YR                                                           '
         + '    And SEQ       = :I_SEQ                                                          ';
      parameters.ParamByName('I_PUTIN_CLS').Value := PUTIN_CLS;
      parameters.ParamByName('I_DEPT_CD').Value := DEPT_CD;
      parameters.ParamByName('I_YR').Value := YR;
      parameters.ParamByName('I_SEQ').Value := StrToIntDef(SEQ, 0);
      Open;
      if RecordCount < 1 then
      begin
         MessageDlgTimer('계약/납품지시에 대한 입고자료가 없습니다.');
         Exit;
      end;
      SUB_DOC_NO_CLS := FieldByName('SUB_DOC_NO_CLS').AsString;
      SUB_DOC_NO_DEPT := FieldByName('SUB_DOC_NO_DEPT').AsString;
      SUB_DOC_NO_YR := FieldByName('SUB_DOC_NO_YR').AsString;
      SUB_DOC_NO_SEQ := IntToStr(FieldByName('SUB_DOC_NO_SEQ').AsInteger);
   end;
   Result := 1;
end;

(*계약납품지시명세 테이블 => 입고누적수량 조회*)

function sel_GECDDETT02(CONT_SEND_CD, DEPT_CD, YR, SEQ, ASSET_CLS, MTR_CD, MTR_SUBCD, CONT_POINT_QTY: string;
   var old_PUTIN_SUM_QTY: string): Integer;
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
      SQL.Text := ' select isnull(PUTIN_SUM_QTY,0) PUTIN_SUM_QTY '
         + '   from GECDDETT                         '
         + '  Where CONT_SEND_CD   = :CONT_SEND_CD   '
         + '    and DEPT_CD        = :DEPT_CD        '
         + '    and YR             = :YR             '
         + '    and SEQ            = :SEQ            '
         + '    and ASSET_CLS      = :ASSET_CLS      '
         + '    and MTR_CD         = :MTR_CD         '
         + '    and MTR_SUBCD      = :MTR_SUBCD      '
         + '    aND CONT_POINT_QTY = :CONT_POINT_QTY ';
      Parameters.ParamByName('CONT_SEND_CD').Value := CONT_SEND_CD;
      Parameters.ParamByName('DEPT_CD').Value := DEPT_CD;
      Parameters.ParamByName('YR').Value := YR;
      Parameters.ParamByName('SEQ').Value := StrToIntDef(SEQ, 0);
      Parameters.ParamByName('ASSET_CLS').Value := ASSET_CLS;
      Parameters.ParamByName('MTR_CD').Value := MTR_CD;
      Parameters.ParamByName('MTR_SUBCD').Value := MTR_SUBCD;
      Parameters.ParamByName('CONT_POINT_QTY').Value := StrToFloatDef(CONT_POINT_QTY, 0);
      Open;
      if RecordCount < 1 then
      begin
         MessageDlgTimer('계약/납품지시 명세자료가 없습니다.');
         Exit;
      end;
      old_PUTIN_SUM_QTY := FloatToStr(FieldByName('PUTIN_SUM_QTY').AsFloat);

   end;
   Result := 1;
end;
(*계약/납품지시공통테이블 UPDATE*)

function upd_GECDCMNT(SEND_END_CD, PUTIN_NO, ID, USER_DATE, CONT_SEND_CD, DEPT_CD, YR, SEQ: string): Integer;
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
      SQL.Text := ' update GECDCMNT                                    '
         + '    set   SEND_END_CD   =  ''' + SEND_END_CD + ''''
         + '        , PUTIN_NO      =  ''' + PUTIN_NO + ''''
         + '        , ID            =  ''' + ID + ''''
         + '        , USER_DATE     =  ''' + USER_DATE + ''''
         + '  where  CONT_SEND_CD   =  ''' + CONT_SEND_CD + ''''
         + '    and  DEPT_CD        =  ''' + DEPT_CD + ''''
         + '    and  YR             =  ''' + YR + ''''
         + '    and  SEQ            =  ' + SEQ;

      {      if ExecSQL <= 0 then
            begin
               MessageDlgTimer('계약납품지시 테이블 수정 실패했습니다.');
               Exit;
            end;
       }ExecSQL;
   end;
   Result := 1;
end;
(*계약/납품지시명세 테이블 입고누적수량 을 update*)

function upd_GECDDETT(PUTIN_SUM_QTY, LST_PUTIN_DTE, PUTIN_END_YN, FXASSET_MGTNO,
   CONT_SEND_CD, DEPT_CD, YR, SEQ, ASSET_CLS, MTR_CD, MTR_SUBCD: string): Integer;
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
      if PUTIN_SUM_QTY = '' then
         PUTIN_SUM_QTY := '0';

      SQL.Text := ' update  GECDDETT                           '
         + '    set  PUTIN_SUM_QTY      = ' + PUTIN_SUM_QTY
         + '        ,LST_PUTIN_DTE      = ''' + LST_PUTIN_DTE + ''''
         + '        ,PUTIN_END_YN       = ''' + PUTIN_END_YN + ''''
         + '        ,FXASSET_MGTNO      = ''' + FXASSET_MGTNO + ''''
         + '  where  CONT_SEND_CD       = ''' + CONT_SEND_CD + ''''
         + '    and  DEPT_CD            = ''' + DEPT_CD + ''''
         + '    and  YR                 = ''' + YR + ''''
         + '    and  SEQ                = ' + SEQ
         + '    and  ASSET_CLS          = ''' + ASSET_CLS + ''''
         + '    and  MTR_CD             = ''' + MTR_CD + ''''
         + '    and  MTR_SUBCD          = ''' + MTR_SUBCD + '''';

      {      if ExecSQL <= 0 then
            begin
               MessageDlgTimer('계약/납품지시명세 테이블에 해당하는 자료가 없습니다.');
               Exit;
            end;
       }ExecSQL;
   end;
   Result := 1;
end;

function ge1_t_02_023(ROW_CNT: string;
   CONT_SEND_CD: string;
   CONT_SEND_DEPT_CD: string;
   CONT_SEND_YR: string;
   CONT_SEND_SEQ: string;
   PUTIN_CLS: string;
   DEPT_CD: string;
   YR: string;
   I_SLP_CLS: string;
   I_DEPT_CD: string;
   I_YR: string;
   LINE_NO: Variant;
   ASSET_CLS: Variant;
   MTR_CD: Variant;
   MTR_SUBCD: Variant;
   CONT_POINT_QTY: Variant;
   QTY: Variant;
   PRC: Variant;
   PUTIN_MONY: Variant;
   MAKER_CD: Variant;
   StateFlag: Variant;
   FXASSET_MGTNO: Variant;
   ACCT_CD: Variant;
   PUTIN_END_YN: Variant;
   SEND_DEPT_CD: string;
   VENDOR_CD: string;
   SUB_DOC_NO: string;
   PUTIN_DTE: string;
   TOT_MONY: string;
   MTR_CNT: string;
   PUTIN_CLS_CD: string;
   ID: string;
   USER_DATE: string;
   SEND_END_CD: string;
   LST_PUTIN_DTE: string;
   YR_MON: string;
   DELAY_DAYS: string;
   PLACE: string;
   BUD_DTE: string;
   REGDTE: string;
   FIS_YR: string;
   COST_UNT: string;
   FIS_MONTH: string;
   AGRE_STEP: string;
   PUTIN_NO_noseq: string;
   CONV_QTY: Variant): LongInt;
var
   ADOQuery9: TADOQuery;
   tmpQuery: TADOQuery;
   llRc: Integer;
   liInx: Integer;
   lsNextSeq: string;
   lsPUTIN_NO, ls_old_PUTIN_SUM_QTY: string;
   lfPutin_sum_qty: Double;
begin
   llRc := 0;
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      tmpQuery := TADOQuery.Create(Application);
      tmpQuery.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      (*신규전표번호 생성 및 전표번호테이블 수정/생성*)
      lsNextSeq := get_nextSEQ(I_SLP_CLS, I_DEPT_CD, I_YR);
      with ADOQuery9 do
      begin
         lsPUTIN_NO := PUTIN_NO_noseq + lsNextSEQ;
         (*입고공통테이블 insert*)
         llRc := ins_GEMDPICT(PUTIN_CLS, DEPT_CD, YR, lsNextSEQ, SEND_DEPT_CD, VENDOR_CD, SUB_DOC_NO, PUTIN_DTE,
            TOT_MONY, MTR_CNT, PUTIN_CLS_CD, DELAY_DAYS, PLACE, ID, USER_DATE);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;
         (*계약/납품지시공통테이블 UPDATE*)
         llRc := upd_GECDCMNT(SEND_END_CD, lsPUTIN_NO, ID, USER_DATE,
            CONT_SEND_CD, CONT_SEND_DEPT_CD, CONT_SEND_YR, CONT_SEND_SEQ);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;

         for liInx := 0 to StrToIntDef(ROW_CNT, 0) - 1 do
         begin

            (*자산관리부 입고명세 테이블 insert*)
            llRc := ins_GEMDPIDT(PUTIN_CLS, DEPT_CD, YR, lsNextSeq, LINE_NO[liInx], ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx],
               QTY[liInx], PRC[liInx], PUTIN_MONY[liInx], MAKER_CD[liInx], CONT_POINT_QTY[liInx]);

            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;
            (*계약납품지시명세 테이블 => 기존 입고누적수량 조회*)
            tmpQuery.Close;
            tmpQuery.SQL.Clear;
            tmpQuery.SQL.Text := ' select isnull(PUTIN_SUM_QTY,0) PUTIN_SUM_QTY '
               + '   from GECDDETT                         '
               + '  Where CONT_SEND_CD   = :CONT_SEND_CD   '
               + '    and DEPT_CD        = :DEPT_CD        '
               + '    and YR             = :YR             '
               + '    and SEQ            = :SEQ            '
               + '    and LINE_NO        = :LINE_NO        ';

            tmpQuery.Parameters.ParamByName('CONT_SEND_CD').Value := CONT_SEND_CD;
            tmpQuery.Parameters.ParamByName('DEPT_CD').Value := CONT_SEND_DEPT_CD;
            tmpQuery.Parameters.ParamByName('YR').Value := CONT_SEND_YR;
            tmpQuery.Parameters.ParamByName('SEQ').Value := StrToIntDef(CONT_SEND_SEQ, 0);
            tmpQuery.Parameters.ParamByName('LINE_NO').Value := StrToIntDef(LINE_NO[liInx], 0);

            tmpQuery.Open;
            if tmpQuery.RecordCount < 1 then
            begin
               MessageDlgTimer('계약/납품지시 명세자료가 없습니다.');
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;
            ls_old_PUTIN_SUM_QTY := FloatToStr(tmpQuery.FieldByName('PUTIN_SUM_QTY').AsFloat);

            (*계약/납품지시공통테이블 UPDATE*)
            llRc := upd_GECDCMNT(SEND_END_CD, lsPUTIN_NO, ID, USER_DATE,
               CONT_SEND_CD, CONT_SEND_DEPT_CD, CONT_SEND_YR, CONT_SEND_SEQ);
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;

            lfPutin_sum_qty := StrToFloatDef(ls_old_PUTIN_SUM_QTY, 0) + StrToFloatDef(QTY[liInx], 0) / StrToFloatDef(CONV_QTY[liInx], 0);

            (*계약/납품지시명세 테이블 입고누적수량 을 update*)
            llRc := upd_GECDDETT(FloatToStr(lfPutin_sum_qty), PUTIN_DTE, PUTIN_END_YN[liInx], FXASSET_MGTNO[liInx],
               CONT_SEND_CD, CONT_SEND_DEPT_CD, CONT_SEND_YR, CONT_SEND_SEQ,
               ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx]);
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

function ge1_t_02_024(ROW_CNT: string;
   CONT_SEND_CD: string;
   CONT_SEND_DEPT_CD: string;
   CONT_SEND_YR: string;
   CONT_SEND_SEQ: string;
   PUTIN_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   LINE_NO: Variant;
   ASSET_CLS: Variant;
   MTR_CD: Variant;
   MTR_SUBCD: Variant;
   CONT_POINT_QTY: Variant;
   QTY: Variant;
   QTY_MINUS: Variant;
   PRC: Variant;
   PUTIN_MONY: Variant;
   PUTIN_MONY_MINUS: Variant;
   MAKER_CD: Variant;
   StateFlag: Variant;
   FXASSET_MGTNO: Variant;
   ACCT_CD: Variant;
   PUTIN_END_YN: Variant;
   SEND_DEPT_CD: string;
   VENDOR_CD: string;
   SUB_DOC_NO: string;
   PUTIN_DTE: string;
   TOT_MONY: string;
   MTR_CNT: string;
   PUTIN_CLS_CD: string;
   ID: string;
   USER_DATE: string;
   SEND_END_CD: string;
   LST_PUTIN_DTE: string;
   YR_MON: string;
   DELAY_DAYS: string;
   PLACE: string;
   BUD_DTE: string;
   REGDTE: string;
   FIS_YR: string;
   COST_UNT: string;
   FIS_MONTH: string;
   AGRE_STEP: string;
   PUTIN_NO_noseq: string;
   CONV_QTY: Variant): LongInt;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   liInx: Integer;
   lsSUB_DOC_NO_CLS, lsSUB_DOC_NO_DEPT, lsSUB_DOC_NO_YR, lsSUB_DOC_NO_SEQ: string;
   lsPUTIN_NO, ls_old_PUTIN_SUM_QTY: string;
   lfPutin_sum_qty: Double;
   lfCONT_POINT_QTY: Double;
begin
   llRc := 0;
   Result := llRc;
   lfPutin_sum_qty := 0;
   lfCONT_POINT_QTY := 0;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
         (*계납/지시공통/명세테이블 수정을 위해 필요한 seq를 입고공통테이블에서 조회해옴*)
         llRc := sel_GEMDPICT(PUTIN_CLS, DEPT_CD, YR, SEQ,
            lsSUB_DOC_NO_CLS, lsSUB_DOC_NO_DEPT, lsSUB_DOC_NO_YR, lsSUB_DOC_NO_SEQ);
         if llRc < 1 then
         begin

            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;
         (*자산관리부 입고공통 테이블 Update*)
         llRc := upd_GEMDPICT(PUTIN_DTE, TOT_MONY, MTR_CNT, PUTIN_CLS_CD, DELAY_DAYS, PLACE,
            ID, USER_DATE, PUTIN_CLS, DEPT_CD, YR, SEQ);
         if llRc < 1 then
         begin

            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;
         for liInx := 0 to StrToIntDef(ROW_CNT, 0) - 1 do
         begin
            lsPUTIN_NO := PUTIN_NO_noseq + SEQ;
            (*계약납품지시명세 테이블 => 기존 입고누적수량 조회*)
            lfCONT_POINT_QTY := StrToFloatDef(CONT_POINT_QTY[liInx], 0) / StrToFloatDef(CONV_QTY[liInx], 0);

            llRc := sel_GECDDETT02(lsSUB_DOC_NO_CLS, lsSUB_DOC_NO_DEPT, lsSUB_DOC_NO_YR, lsSUB_DOC_NO_SEQ,
               ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx], FloatToStr(lfCONT_POINT_QTY),
               ls_old_PUTIN_SUM_QTY);
            if llRc < 1 then
            begin

               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;

            if StateFlag[liInx] <> 'I' then
            begin
               (*자산관리부 입고명세 테이블 Update*)
               llRc := upd_GEMDPIDT(QTY[liInx], PRC[liInx], PUTIN_MONY[liInx], PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO[liInx]);
               if llRc < 1 then
               begin
                  llRc := rollback_work(ADOQuery9);
                  llRc := 0;
                  Exit;
               end;

               (*계약/납품지시공통테이블 UPDATE*)
               llRc := upd_GECDCMNT(SEND_END_CD, lsPUTIN_NO, ID, USER_DATE,
                  lsSUB_DOC_NO_CLS, lsSUB_DOC_NO_DEPT, lsSUB_DOC_NO_YR, lsSUB_DOC_NO_SEQ);
               if llRc < 1 then
               begin
                  llRc := rollback_work(ADOQuery9);
                  llRc := 0;
                  Exit;
               end;

               lfPutin_sum_qty := StrToFloatDef(ls_old_PUTIN_SUM_QTY, 0) + StrToFloatDef(QTY_MINUS[liInx], 0) / StrToFloatDef(CONV_QTY[liInx], 0);

               (*계약/납품지시명세 테이블 입고누적수량 을 update*)
               llRc := upd_GECDDETT(FloatToStr(lfPutin_sum_qty), PUTIN_DTE, PUTIN_END_YN[liInx], FXASSET_MGTNO[liInx],
                  lsSUB_DOC_NO_CLS, lsSUB_DOC_NO_DEPT, lsSUB_DOC_NO_YR, lsSUB_DOC_NO_SEQ,
                  ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx]);
               if llRc < 1 then
               begin
                  llRc := rollback_work(ADOQuery9);
                  llRc := 0;
                  Exit;
               end;

            end
            else
               if StateFlag[liInx] = 'I' then
            begin
               (*자산관리부 입고명세 테이블 insert*)
               llRc := ins_GEMDPIDT(PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO[liInx], ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx],
                  QTY[liInx], PRC[liInx], PUTIN_MONY[liInx], MAKER_CD[liInx], CONT_POINT_QTY[liInx]);
               if llRc < 1 then
               begin
                  llRc := rollback_work(ADOQuery9);
                  llRc := 0;
                  Exit;
               end;

               (*계약/납품지시공통테이블 UPDATE*)
               llRc := upd_GECDCMNT(SEND_END_CD, lsPUTIN_NO, ID, USER_DATE,
                  CONT_SEND_CD, CONT_SEND_DEPT_CD, CONT_SEND_YR, CONT_SEND_SEQ);
               if llRc < 1 then
               begin
                  llRc := rollback_work(ADOQuery9);
                  llRc := 0;
                  Exit;
               end;

               lfPutin_sum_qty := StrToFloatDef(ls_old_PUTIN_SUM_QTY, 0) + StrToFloatDef(QTY[liInx], 0) / StrToFloatDef(CONV_QTY[liInx], 0);

               (*계약/납품지시명세 테이블 입고누적수량 을 update*)
               llRc := upd_GECDDETT(FloatToStr(lfPutin_sum_qty), PUTIN_DTE, PUTIN_END_YN[liInx], FXASSET_MGTNO[liInx],
                  lsSUB_DOC_NO_CLS, lsSUB_DOC_NO_DEPT, lsSUB_DOC_NO_YR, lsSUB_DOC_NO_SEQ,
                  ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx]);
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
         MessageDlgTimer(E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge1_t_02_025(ROW_CNT: string;
   CONT_SEND_CD: string;
   CONT_SEND_DEPT_CD: string;
   CONT_SEND_YR: string;
   CONT_SEND_SEQ: string;
   PUTIN_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   LINE_NO: Variant;
   ASSET_CLS: Variant;
   MTR_CD: Variant;
   MTR_SUBCD: Variant;
   CONT_POINT_QTY: Variant;
   QTY: Variant;
   QTY_MINUS: Variant;
   PRC: Variant;
   PUTIN_MONY: Variant;
   PUTIN_MONY_MINUS: Variant;
   MAKER_CD: Variant;
   StateFlag: Variant;
   FXASSET_MGTNO: Variant;
   ACCT_CD: Variant;
   PUTIN_END_YN: Variant;
   SEND_DEPT_CD: string;
   VENDOR_CD: string;
   SUB_DOC_NO: string;
   PUTIN_DTE: string;
   TOT_MONY: string;
   MTR_CNT: string;
   PUTIN_CLS_CD: string;
   ID: string;
   USER_DATE: string;
   SEND_END_CD: string;
   LST_PUTIN_DTE: string;
   YR_MON: string;
   DELAY_DAYS: string;
   PLACE: string;
   BUD_DTE: string;
   BUY_REQ_NO: string;
   CONV_QTY: Variant): LongInt;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   liInx: Integer;
   lsPUTIN_NO: string;
   lsSUB_DOC_NO_CLS, lsSUB_DOC_NO_DEPT, lsSUB_DOC_NO_YR, lsSUB_DOC_NO_SEQ: string;
   lfCONT_POINT_QTY, lfPutin_sum_qty: Double;
   ls_old_PUTIN_SUM_QTY: string;
begin
   llRc := 0;
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
         (*입고명세 테이블 삭제*)
         llRc := del_GEMDPIDT(PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO[0]);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;
         TOT_MONY := FloatToStr(StrToFloatDef(TOT_MONY, 0) - StrToFloatDef(PUTIN_MONY, 0));
         (*자산관리부 입고공통 테이블 Update*)
         llRc := upd_GEMDPICT(PUTIN_DTE, TOT_MONY, MTR_CNT, PUTIN_CLS_CD, DELAY_DAYS, PLACE,
            ID, USER_DATE, PUTIN_CLS, DEPT_CD, YR, SEQ);
         if llRc < 1 then
         begin

            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;
         (*계납/지시공통/명세테이블 수정을 위해 필요한 seq를 입고공통테이블에서 조회해옴*)
         llRc := sel_GEMDPICT(PUTIN_CLS, DEPT_CD, YR, SEQ,
            lsSUB_DOC_NO_CLS, lsSUB_DOC_NO_DEPT, lsSUB_DOC_NO_YR, lsSUB_DOC_NO_SEQ);
         if llRc < 1 then
         begin

            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;
         lsPUTIN_NO := PUTIN_CLS + ConCatDept(DEPT_CD) + YR + SEQ;
         (*계약/납품지시공통 테이블을 update*)
         llRc := upd_GECDCMNT('', lsPUTIN_NO, ID, USER_DATE, lsSUB_DOC_NO_CLS, lsSUB_DOC_NO_DEPT, lsSUB_DOC_NO_YR, lsSUB_DOC_NO_SEQ);
         if llRc < 1 then
         begin

            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;
         (*계약납품지시명세 테이블 => 기존 입고누적수량 조회*)
         lfCONT_POINT_QTY := StrToFloatDef(CONT_POINT_QTY[0], 0) / StrToFloatDef(CONV_QTY[0], 0);
         llRc := sel_GECDDETT02(lsSUB_DOC_NO_CLS, lsSUB_DOC_NO_DEPT, lsSUB_DOC_NO_YR, lsSUB_DOC_NO_SEQ,
            ASSET_CLS[0], MTR_CD[0], MTR_SUBCD[0], FloatToStr(lfCONT_POINT_QTY),
            ls_old_PUTIN_SUM_QTY);
         if llRc < 1 then
         begin

            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;
         lfPutin_sum_qty := StrToFloatDef(ls_old_PUTIN_SUM_QTY, 0) + StrToFloatDef(QTY[liInx], 0) / StrToFloatDef(CONV_QTY[liInx], 0);
         (*계약/납품지시명세 테이블 입고누적수량 을 update*)
         llRc := upd_GECDDETT(FloatToStr(lfPutin_sum_qty), PUTIN_DTE, PUTIN_END_YN[liInx], FXASSET_MGTNO[liInx],
            CONT_SEND_CD, CONT_SEND_DEPT_CD, CONT_SEND_YR, CONT_SEND_SEQ,
            ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx]);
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

function ge1_t_02_026(ROW_CNT: string;
   CONT_SEND_CD: string;
   CONT_SEND_DEPT_CD: string;
   CONT_SEND_YR: string;
   CONT_SEND_SEQ: string;
   PUTIN_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   LINE_NO: Variant;
   ASSET_CLS: Variant;
   MTR_CD: Variant;
   MTR_SUBCD: Variant;
   CONT_POINT_QTY: Variant;
   QTY: Variant;
   QTY_MINUS: Variant;
   PRC: Variant;
   PUTIN_MONY: Variant;
   PUTIN_MONY_MINUS: Variant;
   MAKER_CD: Variant;
   StateFlag: Variant;
   FXASSET_MGTNO: Variant;
   ACCT_CD: Variant;
   PUTIN_END_YN: Variant;
   SEND_DEPT_CD: string;
   VENDOR_CD: string;
   SUB_DOC_NO: string;
   PUTIN_DTE: string;
   TOT_MONY: string;
   MTR_CNT: string;
   PUTIN_CLS_CD: string;
   ID: string;
   USER_DATE: string;
   SEND_END_CD: string;
   LST_PUTIN_DTE: string;
   YR_MON: string;
   DELAY_DAYS: string;
   PLACE: string;
   BUD_DTE: string;
   BUY_REQ_NO: string;
   CONV_QTY: Variant): LongInt;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   liInx: Integer;
   lsNextSeq: string;
   lsSUB_DOC_NO_CLS, lsSUB_DOC_NO_DEPT, lsSUB_DOC_NO_YR, lsSUB_DOC_NO_SEQ: string;
   lsPUTIN_NO: string;
   ls_old_PUTIN_SUM_QTY: string;
   lfCONT_POINT_QTY, lfPutin_sum_qty: Double;
begin
   llRc := 0;
   Result := llRc;
   lsPUTIN_NO := '';
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
         (*계납/지시공통/명세테이블 수정을 위해 필요한 seq를 입고공통테이블에서 조회해옴*)
         llRc := sel_GEMDPICT(PUTIN_CLS, DEPT_CD, YR, SEQ,
            lsSUB_DOC_NO_CLS, lsSUB_DOC_NO_DEPT, lsSUB_DOC_NO_YR, lsSUB_DOC_NO_SEQ);
         if llRc < 1 then
         begin

            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;
         for liInx := 0 to StrToInt(ROW_CNT) - 1 do
         begin
            {
               lsPUTIN_NO := PUTIN_CLS+ConCatDept(DEPT_CD)+YR+SEQ;
               (*계약/납품지시공통 테이블을 update*)
               llRc := upd_GECDCMNT('', lsPUTIN_NO, ID,  USER_DATE,	lsSUB_DOC_NO_CLS , lsSUB_DOC_NO_DEPT , lsSUB_DOC_NO_YR , lsSUB_DOC_NO_SEQ);
               if llRc < 1 then
               begin

                  llRc := rollback_work(ADOQuery9);
                  llRc := 0;
                  Exit;
               end;

              }
               (*계약납품지시명세 테이블 => 기존 입고누적수량 조회*)
            lfCONT_POINT_QTY := StrToFloatDef(CONT_POINT_QTY[liInx], 0) / StrToFloatDef(CONV_QTY[liInx], 0);
            llRc := sel_GECDDETT02(lsSUB_DOC_NO_CLS, lsSUB_DOC_NO_DEPT, lsSUB_DOC_NO_YR, lsSUB_DOC_NO_SEQ,
               ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx], FloatToStr(lfCONT_POINT_QTY),
               ls_old_PUTIN_SUM_QTY);
            if llRc < 1 then
            begin

               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;
            lfPutin_sum_qty := StrToFloatDef(ls_old_PUTIN_SUM_QTY, 0) + StrToFloatDef(QTY[liInx], 0) / StrToFloatDef(CONV_QTY[liInx], 0);
            (*계약/납품지시명세 테이블 입고누적수량 을 update*)
            llRc := upd_GECDDETT(FloatToStr(lfPutin_sum_qty), PUTIN_DTE, PUTIN_END_YN[liInx], FXASSET_MGTNO[liInx],
               CONT_SEND_CD, CONT_SEND_DEPT_CD, CONT_SEND_YR, CONT_SEND_SEQ,
               ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx]);
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;
            (*입고명세 테이블 삭제*)
            llRc := del_GEMDPIDT(PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO[liInx]);
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;
         end;
         (*계약/납품지시공통 테이블을 update*)
         llRc := upd_GECDCMNT('', '', ID, USER_DATE, lsSUB_DOC_NO_CLS, lsSUB_DOC_NO_DEPT, lsSUB_DOC_NO_YR, lsSUB_DOC_NO_SEQ);
         if llRc < 1 then
         begin

            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;
         (*자산관리부 입고 공통 테이블 삭제*)
         llRc := del_GEMDPICT(PUTIN_CLS, DEPT_CD, YR, SEQ);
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

function ge1_t_02_031(ROW_CNT: string;
   PUTIN_CLS: string;
   DEPT_CD: string;
   YR: string;
   I_SLP_CLS: string;
   I_DEPT_CD: string;
   I_YR: string;
   LINE_NO: Variant;
   ASSET_CLS: Variant;
   MTR_CD: Variant;
   MTR_SUBCD: Variant;
   QTY: Variant;
   PRC: Variant;
   PUTIN_MONY: Variant;
   MAKER_CD: Variant;
   StateFlag: Variant;
   ACCT_CD: Variant;
   VENDOR_CD: string;
   PUTIN_DTE: string;
   TOT_MONY: string;
   MTR_CNT: string;
   PUTIN_CLS_CD: string;
   ID: string;
   USER_DATE: string;
   YR_MON: string;
   BUD_DTE: string;
   REGDTE: string;
   FIS_YR: string;
   COST_UNT: string;
   FIS_MONTH: string;
   AGRE_STEP: string;
   PUTIN_NO_noseq: string): LongInt;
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
         (*입고공통테이블 insert*)
         llRc := ins_GEMDPICT(PUTIN_CLS, DEPT_CD, YR, lsNextSEQ, '', VENDOR_CD, '', PUTIN_DTE,
            TOT_MONY, MTR_CNT, PUTIN_CLS_CD, '0', '0', ID, USER_DATE);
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
               (*자산관리부 입고명세 테이블 Update*)
               llRc := upd_GEMDPIDT(QTY[liInx], PRC[liInx], PUTIN_MONY[liInx], PUTIN_CLS, DEPT_CD, YR, lsNextSEQ, LINE_NO[liInx]);
               if llRc < 1 then
               begin
                  llRc := rollback_work(ADOQuery9);
                  llRc := 0;
                  Exit;
               end;
            end
            else
               if StateFlag[liInx] = 'I' then
            begin
               (*자산관리부 입고명세 테이블 insert*)
               llRc := ins_GEMDPIDT(PUTIN_CLS, DEPT_CD, YR, lsNextSEQ, LINE_NO[liInx], ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx],
                  QTY[liInx], PRC[liInx], PUTIN_MONY[liInx], MAKER_CD[liInx], '0');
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
         MessageDlgTimer(E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := StrToInt(lsNextSeq);
end;

function ge1_t_02_032(ROW_CNT: string;
   PUTIN_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   LINE_NO: Variant;
   ASSET_CLS: Variant;
   MTR_CD: Variant;
   MTR_SUBCD: Variant;
   QTY: Variant;
   QTY_MINUS: Variant;
   PRC: Variant;
   PUTIN_MONY: Variant;
   PUTIN_MONY_MINUS: Variant;
   MAKER_CD: Variant;
   StateFlag: Variant;
   ACCT_CD: Variant;
   VENDOR_CD: string;
   PUTIN_DTE: string;
   TOT_MONY: string;
   MTR_CNT: string;
   PUTIN_CLS_CD: string;
   ID: string;
   USER_DATE: string;
   YR_MON: string;
   BUD_DTE: string;
   REGDTE: string;
   FIS_YR: string;
   COST_UNT: string;
   FIS_MONTH: string;
   AGRE_STEP: string;
   PUTIN_NO_noseq: string): LongInt;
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
         (*자산관리부 입고공통 테이블 Update*)
         llRc := upd_GEMDPICT(PUTIN_DTE, TOT_MONY, MTR_CNT, PUTIN_CLS_CD, '0', '0',
            ID, USER_DATE, PUTIN_CLS, DEPT_CD, YR, SEQ);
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
               (*자산관리부 입고명세 테이블 Update*)
               llRc := upd_GEMDPIDT(QTY[liInx], PRC[liInx], PUTIN_MONY[liInx], PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO[liInx]);
               if llRc < 1 then
               begin
                  llRc := rollback_work(ADOQuery9);
                  llRc := 0;
                  Exit;
               end;
            end
            else
               if StateFlag[liInx] = 'I' then
            begin
               (*자산관리부 입고명세 테이블 insert*)
               llRc := ins_GEMDPIDT(PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO[liInx], ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx],
                  QTY[liInx], PRC[liInx], PUTIN_MONY[liInx], MAKER_CD[liInx], '0');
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
         MessageDlgTimer(E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge1_t_02_033(ROW_CNT: string;
   PUTIN_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   LINE_NO: Variant;
   ASSET_CLS: Variant;
   MTR_CD: Variant;
   MTR_SUBCD: Variant;
   QTY: Variant;
   QTY_MINUS: Variant;
   PRC: Variant;
   PUTIN_MONY: Variant;
   PUTIN_MONY_MINUS: Variant;
   MAKER_CD: Variant;
   StateFlag: Variant;
   ACCT_CD: Variant;
   VENDOR_CD: string;
   PUTIN_DTE: string;
   TOT_MONY: string;
   MTR_CNT: string;
   PUTIN_CLS_CD: string;
   ID: string;
   USER_DATE: string;
   YR_MON: string;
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
         (*입고명세 테이블 삭제*)
         llRc := del_GEMDPIDT(PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO[0]);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;

         TOT_MONY := IntToStr(StrToIntDef(TOT_MONY, 0) - StrToIntDef(PUTIN_MONY[0], 0));
         MTR_CNT := IntToStr(StrToIntDef(MTR_CNT, 0) - 1);
         llRc := upd_GEMDPICT(PUTIN_DTE, TOT_MONY, MTR_CNT, PUTIN_CLS_CD, '0', '0',
            ID, USER_DATE, PUTIN_CLS, DEPT_CD, YR, SEQ);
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

function ge1_t_02_034(ROW_CNT: string;
   PUTIN_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   LINE_NO: Variant;
   ASSET_CLS: Variant;
   MTR_CD: Variant;
   MTR_SUBCD: Variant;
   QTY: Variant;
   QTY_MINUS: Variant;
   PRC: Variant;
   PUTIN_MONY: Variant;
   PUTIN_MONY_MINUS: Variant;
   MAKER_CD: Variant;
   StateFlag: Variant;
   ACCT_CD: Variant;
   VENDOR_CD: string;
   PUTIN_DTE: string;
   TOT_MONY: string;
   MTR_CNT: string;
   PUTIN_CLS_CD: string;
   ID: string;
   USER_DATE: string;
   YR_MON: string;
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
         for liInx := 0 to StrToIntDef(ROW_CNT, 0) - 1 do
         begin
            (*입고 명세 테이블 삭제*)
            llRc := del_GEMDPIDT(PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO[liInx]);
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;
         end;
         llRc := del_GEMDPICT(PUTIN_CLS, DEPT_CD, YR, SEQ);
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
end.


