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
     Ora,
     Variants;

function upd_GEMDPICT (PUTIN_DTE, TOT_MONY, MTR_CNT, PUTIN_CLS_CD, DELAY_DAYS, PLACE,
     ID, USER_DATE, PUTIN_CLS, DEPT_CD, YR, SEQ: string; EZTRAN: string = 'N'): Integer;
function ins_GEMDPICT (PUTIN_CLS, DEPT_CD, YR, SEQ, SEND_DEPT_CD, VENDOR_CD,
     SUB_DOC_NO, PUTIN_DTE, TOT_MONY, MTR_CNT, PUTIN_CLS_CD,
     DELAY_DAYS, PLACE, ID, USER_DATE, IP_SEQ, BACK_RSN: string; EZTRAN: string = 'N'): Integer;
function del_GEMDPICT (PUTIN_CLS, DEPT_CD, YR, SEQ: string): Integer;

function upd_GEMDPIDT (QTY, PRC, PUTIN_MONY, PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO: string; EZTRAN: string = 'N'): Integer;
(*입고명세 테이블 수수료율Update*)
function upd_GEMDPIDT02 (PUTIN_MONY, ASSET_CLS, MTR_CD, MTR_SUBCD,
     PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO,
     CONT_SEND_CD, CONT_SEND_DEPT_CD, CONT_SEND_YR, CONT_SEND_SEQ: string): Integer;

function ins_GEMDPIDT (PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD,
     QTY, PRC, PUTIN_MONY, MAKER_CD, CONT_POINT_QTY: string; EZTRAN: string = 'N'): Integer;
function del_GEMDPIDT (PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO: string): Integer;


function sel_GEMDPICT (PUTIN_CLS, DEPT_CD, YR, SEQ: string;
     var SUB_DOC_NO_CLS: string; var SUB_DOC_NO_DEPT: string; var SUB_DOC_NO_YR: string; var SUB_DOC_NO_SEQ: string): Integer;

function sel_GECDDETT02 (CONT_SEND_CD, DEPT_CD, YR, SEQ, LINE_NO: string;
     var old_PUTIN_SUM_QTY: string): Integer;

function upd_GECDCMNT (SEND_END_CD, PUTIN_NO, ID, USER_DATE, CONT_SEND_CD, DEPT_CD, YR, SEQ: string): Integer;

function getContDteFromGECDCMNT (CONT_SEND_CD, DEPT_CD, YR, SEQ: string): string;

function upd_GECDDETT (PUTIN_SUM_QTY, LST_PUTIN_DTE, PUTIN_END_YN, FXASSET_MGTNO,
     CONT_SEND_CD, DEPT_CD, YR, SEQ, LINE_NO: string; EZTRAN: string = 'N'): Integer;

function save_GCBGAGRT (PUTIN_CLS, DEPT_CD, YR, SEQ, PUTIN_DTE, ID, JOBTYPE: string): Integer;

function crt_GEUSDICT (ADOQuery9: TADOQuery; PUTIN_CLS, DEPT_CD, YR, SEQ, RECE_DEPT_CD: string): Integer;

function ge1_t_02_023 (ROW_CNT: string;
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
     PUTIN_NO_noseq: string;
     CONV_QTY: Variant;
     EZTRAN: Variant;
     B_CONT_DTE: Variant;
     B_CONT_CLS: Variant;
     USEDDEPT_IN: Boolean): LongInt;

function ge1_t_02_024 (ROW_CNT: string;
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
     PUTIN_NO_noseq: string;
     CONV_QTY: Variant;
     EZTRAN: Variant;
     B_CONT_DTE: Variant;
     B_CONT_CLS: Variant;
     USEDDEPT_IN: Boolean): LongInt;

function ge1_t_02_025 (ROW_CNT: string;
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
     CONV_QTY: Variant;
     USEDDEPT_IN: Boolean): LongInt;
function ge1_t_02_026 (ROW_CNT: string;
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
     CONV_QTY: Variant;
     USEDDEPT_IN: Boolean): LongInt;
function ge1_t_02_031 (ROW_CNT: string;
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
     BACK_RSN: string;
     USEDDEPT_IN: Boolean): LongInt;
function ge1_t_02_032 (ROW_CNT: string;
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
     USEDDEPT_IN: Boolean): LongInt;
function ge1_t_02_033 (ROW_CNT: string;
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
     USEDDEPT_IN: Boolean): LongInt;
function ge1_t_02_034 (ROW_CNT: string;
     PUTIN_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     LINE_NO: Variant;
     USEDDEPT_IN: Boolean): LongInt;

//단가계약 테이블에서 물품에대한 ez 전송 확인...
function getEZ_MTR_Info (sMtrCd, sSubCd, sasset_cls, sVandercd, sDate, sContCls: string): Integer;
function getEZ_MTR_Info2 (sMtrCd, sSubCd, sasset_cls: string): Integer;

implementation

uses DBT0,
     GECommon,
     GEFunc,
     ge1_ez_module;

(*upd_GEMDPICT-자산관리부 입고공통 테이블 Update*)

function upd_GEMDPICT (PUTIN_DTE, TOT_MONY, MTR_CNT, PUTIN_CLS_CD, DELAY_DAYS, PLACE,
     ID, USER_DATE, PUTIN_CLS, DEPT_CD, YR, SEQ: string; EZTRAN: string = 'N'): Integer;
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

               lsStep := '자산관리부 입고공통 테이블 수정';
               SQL.Clear;
               SQL.Text := ' update GEMDPICT                                          '
                    + '    set  PUTIN_DTE        = rtrim(''' + PUTIN_DTE + ''')'
                    + '        , TOT_MONY        = ' + TOT_MONY
                    + '        , MTR_CNT         = ' + MTR_CNT
                    + '        , PUTIN_CLS_CD    = rtrim(''' + PUTIN_CLS_CD + ''')'
                    + '        , DELAY_DAYS      = ' + DELAY_DAYS
                    + '        , PLACE           = ' + PLACE
                    + '        , ID              = rtrim(''' + ID + ''')'
                    //+ '        , EZTRAN          = rtrim(''' + EZTRAN       + ''')'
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
     PUTIN_DTE, TOT_MONY, MTR_CNT, PUTIN_CLS_CD, DELAY_DAYS, PLACE, ID,
     USER_DATE, IP_SEQ, BACK_RSN: string; EZTRAN: string = 'N'): Integer;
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
               if IP_SEQ = '' then
                    IP_SEQ := '0';
               SQL.Clear;
               lsStep := '자산관리부 입고공통 테이블 등록';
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
                    + '                       USER_DATE       ,       '
                    + '                       BACK_RSN        ,       '
                    + '                       EZTRAN          ,       '
                    + '                       IP_SEQ                  '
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
                    + '                     , rtrim(''' + BACK_RSN + ''')' //2005-01-21
               + '                     , rtrim(''' + EZTRAN + ''')' //2005-01-21
               + '                     , ' + IP_SEQ //204-08-18  IP_SEQ 추가
               + '                   )                           ';

               sqlwriter (sql);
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
               lsStep := '입고공통 테이블 삭제';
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

(*입고명세 테이블 Update*)

function upd_GEMDPIDT (QTY, PRC, PUTIN_MONY, PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO: string; EZTRAN: string = 'N'): Integer;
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
               lsStep := '입고명세 테이블 수정 ';
               SQL.Text := ' update GEMDPIDT               '
                    + '    set   QTY                = ' + QTY
                    + '        , PRC                = ' + PRC
                    + '        , PUTIN_MONY         = ' + PUTIN_MONY
                    + '        , EZTRAN             = rtrim(''' + EZTRAN + ''')'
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

(*입고명세 테이블 수수료율Update*)

function upd_GEMDPIDT02 (PUTIN_MONY, ASSET_CLS, MTR_CD, MTR_SUBCD,
     PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO,
     CONT_SEND_CD, CONT_SEND_DEPT_CD, CONT_SEND_YR, CONT_SEND_SEQ: string): Integer;
var
     ADOQuery9: TADOQuery;
     lsStep: string;
     lfSERVICERATE: Double;
     lfSERVICERATE_H: Double;
     lfSERVICES_MONEY: Double;
     lfSERVICES_H_MONEY: Double;
begin
     Result := 0;
     lsStep := '';
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin

               if PUTIN_MONY = '' then
                    PUTIN_MONY := '0';

               lfSERVICERATE := 0;
               lfSERVICERATE_H := 0;
               lfSERVICES_MONEY := 0;
               lfSERVICES_H_MONEY := 0;

               CLose;
               if CONT_SEND_CD = 'K' then (*일반계약 입고등록일경우 계약의 수수료율을 적용*)
               begin
                    SQL.Clear;
                    lsStep := '일반계약 수수료정보 조회';
                    SQL.Text := ' select SERVICERATE                                                      '
                         + '       ,SERVICERATE_H                                                    '
                         + '       ,round(SERVICERATE   * ' + PUTIN_MONY + ', 2 )  SERVICES_MONEY     '
                         + '       ,round(SERVICERATE_H * ' + PUTIN_MONY + ', 2 )  SERVICES_H_MONEY   '
                         + '   from GECDCMNT                                                         '
                         + '  where CONT_SEND_CD   = ''' + CONT_SEND_CD + ''''
                         + '    and DEPT_CD        = ''' + CONT_SEND_DEPT_CD + ''''
                         + '    and YR             = ''' + CONT_SEND_YR + ''''
                         + '    and SEQ            = ' + CONT_SEND_SEQ;

                    Open;
               end
               else (*단가계약 입고등록일경우는 물품코드의 수수료율을 적용 *)
                    SQL.Clear;
               lsStep := '물품코드  수수료정보 조회';
               SQL.Text := ' select SERVICERATE                                                     '
                    + '       ,SERVICERATE_H                                                   '
                    + '       ,round(SERVICERATE   * ' + PUTIN_MONY + ', 2 )  SERVICES_MONEY    '
                    + '       ,round(SERVICERATE_H * ' + PUTIN_MONY + ', 2 )  SERVICES_H_MONEY  '
                    + '   from GEMTCDIT                                                        '
                    + '  where ASSET_CLS   = ''' + ASSET_CLS + ''''
                    + '    and MTR_CD      = ''' + MTR_CD + ''''
                    + '    and MTR_SUBCD   = ''' + MTR_SUBCD + '''';
               Open;
               begin
               end;

               if RecordCount > 0 then
               begin
                    lfSERVICERATE := FieldByName ('SERVICERATE').AsFloat;
                    lfSERVICERATE_H := FieldByName ('SERVICERATE_H').AsFloat;
                    lfSERVICES_MONEY := FieldByName ('SERVICES_MONEY').AsFloat;
                    lfSERVICES_H_MONEY := FieldByName ('SERVICES_H_MONEY').AsFloat;
               end;

               Close;
               SQL.Clear;
               lsStep := '입고명세 테이블 수수료율 수정 ';
               SQL.Text := ' update GEMDPIDT                                               '
                    + '    set   SERVICERATE        = ' + FloatToStr (lfSERVICERATE)
                    + '        , SERVICERATE_H      = ' + FloatToStr (lfSERVICERATE_H)
                    + '        , SERVICES_MONEY      = ' + FloatToStr (lfSERVICES_MONEY)
                    + '        , SERVICES_H_MONEY    = ' + FloatToStr (lfSERVICES_H_MONEY)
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

(*자산관리부 입고명세 테이블 insert*)

function ins_GEMDPIDT (PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD,
     QTY, PRC, PUTIN_MONY, MAKER_CD, CONT_POINT_QTY: string; EZTRAN: string = 'N'): Integer;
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
               lsStep := '자산관리부 입고명세 테이블 조회';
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
                    lsStep := '자산관리부 입고명세 테이블 수정';
                    SQL.Text := ' update GEMDPIDT                                        '
                         + '    set   QTY                = ' + QTY
                         + '        , PRC                = ' + PRC
                         + '        , PUTIN_MONY         = ' + PUTIN_MONY
                         + '  where  PUTIN_CLS           = rtrim(''' + PUTIN_CLS + ''')'
                         + '    and  DEPT_CD             = rtrim(''' + DEPT_CD + ''')'
                         + '    and  YR                  = rtrim(''' + YR + ''')'
                         + '    and  SEQ                 = ' + SEQ
                         + '    and  LINE_NO             = ' + LINE_NO;
                    ExecSQL;
               end
               else
               begin
                    Close;
                    SQL.Clear;
                    lsStep := '자산관리부 입고명세 테이블 등록';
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
                         + '                       EZTRAN         , '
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
                         + '       , rtrim(''' + EZTRAN + ''')'
                         + '       , ' + CONT_POINT_QTY
                         + '             )                          ';

                    SQLWRITER (SQL);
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
               lsStep := '자산관리부 입고명세 테이블 삭제';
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


(*계납/지시공통/명세테이블 수정을 위해 필요한 seq를 입고공통테이블에서 조회해옴*)

function sel_GEMDPICT (PUTIN_CLS, DEPT_CD, YR, SEQ: string;
     var SUB_DOC_NO_CLS: string; var SUB_DOC_NO_DEPT: string; var SUB_DOC_NO_YR: string; var SUB_DOC_NO_SEQ: string): Integer;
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
               lsStep := '계약/납품지시에 대한 입고자료 조회 ';
               SQL.Text := ' select substring(SUB_DOC_NO,1,1)                                   SUB_DOC_NO_CLS, '
                    + '        rtrim(Str_replace(substring(SUB_DOC_NO,2,5),''-'','' ''))   SUB_DOC_NO_DEPT,'
                    + '        substring(SUB_DOC_NO,7,4)                                   SUB_DOC_NO_YR,  '
                    + '        convert(numeric(4), (substring(SUB_DOC_NO,11,5)))           SUB_DOC_NO_SEQ  '
                    + '   from GEMDPICT                                                                    '
                    + '  Where PUTIN_CLS = :I_PUTIN_CLS                                                    '
                    + '    And DEPT_CD   = :I_DEPT_CD                                                      '
                    + '    And YR        = :I_YR                                                           '
                    + '    And SEQ       = :I_SEQ                                                          ';
               parameters.ParamByName ('I_PUTIN_CLS').Value := PUTIN_CLS;
               parameters.ParamByName ('I_DEPT_CD').Value := DEPT_CD;
               parameters.ParamByName ('I_YR').Value := YR;
               parameters.ParamByName ('I_SEQ').Value := StrToIntDef (SEQ, 0);

               Open;
               if RecordCount < 1 then
               begin
                    Showmessage ('계약/납품지시에 대한 입고자료가 없습니다.');
                    Exit;
               end;

               SUB_DOC_NO_CLS := FieldByName ('SUB_DOC_NO_CLS').AsString;
               SUB_DOC_NO_DEPT := FieldByName ('SUB_DOC_NO_DEPT').AsString;
               SUB_DOC_NO_YR := FieldByName ('SUB_DOC_NO_YR').AsString;
               SUB_DOC_NO_SEQ := IntToStr (FieldByName ('SUB_DOC_NO_SEQ').AsInteger);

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

(*계약납품지시명세 테이블 => 입고누적수량 조회*)

function sel_GECDDETT02 (CONT_SEND_CD, DEPT_CD, YR, SEQ, LINE_NO: string;
     var old_PUTIN_SUM_QTY: string): Integer;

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
               lsStep := '계약/납품지시 명세자료 조회 ';
               SQL.Text := ' select isnull(PUTIN_SUM_QTY,0) PUTIN_SUM_QTY '
                    + '   from GECDDETT                         '
                    + '  Where CONT_SEND_CD   = :CONT_SEND_CD   '
                    + '    and DEPT_CD        = :DEPT_CD        '
                    + '    and YR             = :YR             '
                    + '    and SEQ            = :SEQ            '
                    + '    and LINE_NO        = :LINE_NO        ';

               Parameters.ParamByName ('CONT_SEND_CD').Value := CONT_SEND_CD;
               Parameters.ParamByName ('DEPT_CD').Value := DEPT_CD;
               Parameters.ParamByName ('YR').Value := YR;
               Parameters.ParamByName ('SEQ').Value := StrToIntDef (SEQ, 0);
               Parameters.ParamByName ('LINE_NO').Value := StrToIntDef (LINE_NO, 0);

               Open;
               if RecordCount < 1 then
               begin
                    Showmessage ('계약/납품지시 명세자료가 없습니다.');
                    Exit;
               end;

               old_PUTIN_SUM_QTY := FloatToStr (FieldByName ('PUTIN_SUM_QTY').AsFloat);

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

(*계약/납품지시공통테이블 UPDATE*)

function upd_GECDCMNT (SEND_END_CD, PUTIN_NO, ID, USER_DATE, CONT_SEND_CD, DEPT_CD, YR, SEQ: string): Integer;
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
               lsStep := '계약납품지시 테이블[GECDCMNT] 수정 ';
               SQL.Text := ' update GECDCMNT                                    '
                    + '    set   SEND_END_CD   =  ''' + SEND_END_CD + ''''
                    + '        , PUTIN_NO      =  ''' + PUTIN_NO + ''''
                    + '        , ID            =  ''' + ID + ''''
                    + '        , USER_DATE     =  ''' + USER_DATE + ''''
                    + '  where  CONT_SEND_CD   =  ''' + CONT_SEND_CD + ''''
                    + '    and  DEPT_CD        =  ''' + DEPT_CD + ''''
                    + '    and  YR             =  ''' + YR + ''''
                    + '    and  SEQ            =  ' + SEQ;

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

function getContDteFromGECDCMNT (CONT_SEND_CD, DEPT_CD, YR, SEQ: string): string;
var
     ADOQuery9: TADOQuery;
begin
     Result := '';
     ADOQuery9 := TADOQuery.Create (Application);
     try
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               Close;
               SQL.Clear;
               SQL.Text := ' SELECT CONT_DTE FROM GECDCMNT                                    '
                    + '  where  CONT_SEND_CD   =  ''' + CONT_SEND_CD + ''''
                    + '    and  DEPT_CD        =  ''' + DEPT_CD + ''''
                    + '    and  YR             =  ''' + YR + ''''
                    + '    and  SEQ            =  ' + SEQ;

               Open;

               if not isEmpty then
               begin
                    Result := FieldByName ('CONT_DTE').AsString;
               end;
          end;
     except
          on E: Exception do
          begin
               Result := '';
               Showmessage ('계약/납품지시 자료(GECDCMNT) 계약일자 조회오류' + #13#13 + E.Message);
               Exit;
          end;

     end;

end;

(*계약/납품지시명세 테이블 입고누적수량 을 update*)

function upd_GECDDETT (PUTIN_SUM_QTY, LST_PUTIN_DTE, PUTIN_END_YN, FXASSET_MGTNO,
     CONT_SEND_CD, DEPT_CD, YR, SEQ, LINE_NO: string; EZTRAN: string = 'N'): Integer;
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
               if PUTIN_SUM_QTY = '' then
                    PUTIN_SUM_QTY := '0';
               lsStep := '계약/납품지시명세 테이블[GECDDETT] 수정';
               SQL.Text := ' update  GECDDETT                           '
                    + '    set  PUTIN_SUM_QTY      = ' + PUTIN_SUM_QTY
                    + '        ,LST_PUTIN_DTE      = ''' + LST_PUTIN_DTE + ''''
                    + '        ,PUTIN_END_YN       = ''' + PUTIN_END_YN + ''''
                    + '        ,FXASSET_MGTNO      = ''' + FXASSET_MGTNO + ''''
                    + '        ,EZTRAN             = ''' + EZTRAN + ''''
                    + '  where  CONT_SEND_CD       = ''' + CONT_SEND_CD + ''''
                    + '    and  DEPT_CD            = ''' + DEPT_CD + ''''
                    + '    and  YR                 = ''' + YR + ''''
                    + '    and  SEQ                = ' + SEQ
                    + '    and  LINE_NO            = ' + LINE_NO;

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
  입고처리시 예산 집행액 반영
 ------------------------------------------------------------------------------------------------------*)

function save_GCBGAGRT (PUTIN_CLS, DEPT_CD, YR, SEQ, PUTIN_DTE, ID, JOBTYPE: string): Integer;
var
     ADOQuery9: TADOQuery;
     lsStep: string;
     lsBUY_REQ_NO, lsBUD_AGRE_NO: string; //예산합의번호 -형식ex) 200501050001
     lbSelfBud: Boolean;
begin
     Result := 0;
     lsStep := '';
     lbSelfBud := False;
     lsBUD_AGRE_NO := ''; //예산합의번호 초기화
     lsBUY_REQ_NO := PUTIN_CLS + Format ('%-5s', [DEPT_CD]) + YR + Format ('%5.5d', [StrToInt (SEQ)]);
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;

          with ADOQuery9 do
          begin
               Close;
               SQL.Clear;
               lsStep := '예산 집행액 반영여부 조회';
               SQL.Text := ' select BUD_DTE ||replicate(''0'', 4-len(convert(varchar, AGRENO))) || convert(varchar, AGRENO)  BUD_AGRE_NO '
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
                         + '    and BUY_REQ_NO = ''' + PUTIN_CLS + Format ('%-5s', [DEPT_CD]) + YR + Format ('%5.5d', [StrToInt (SEQ)]) + ''''
                    + '    and BUD_SEQ    = 3    '; (*자체통제예산 Interface자료*)
                    ExecSQL;
               end;

               if JOBTYPE <> 'D' then //입고내역 삭제가 아닐경우 예산에 집행액 반영
               begin
                    Close;
                    SQL.Clear;
                    //구매요구부서 자체통제예산
                    // - 입고 물품에 대해  계정과목 예산편성구분(BUD_CD)이 모두 "3 구매" 일경우
                    lsStep := '구매/자본예산여부 조회 ';
                    SQL.Text := ' select (case when sum(case when A.BUD_CD in (''3'') then 0 else 1 end) = 0 then ''Y'' else ''N'' end) BUD_YN '
                         + '   from  GEMDPIDT B,   GEMDPICT D,  GEMTCDIT C,  GCCACCTT A                                              '
                         + '  where B.PUTIN_CLS    = D.PUTIN_CLS                                                                  '
                         + '    and B.DEPT_CD      = D.DEPT_CD                                                                       '
                         + '    and B.YR           = D.YR                                                                            '
                         + '    and B.SEQ          = D.SEQ                                                                           '
                         + '    and C.ASSET_CLS    = B.ASSET_CLS                                                                     '
                         + '    and C.MTR_CD       = B.MTR_CD                                                                        '
                         + '    and C.MTR_SUBCD    = B.MTR_SUBCD                                                                     '
                         + '    and A.ACCT_CD      = C.ACCT_CD                                                                       '
                         + '    and D.PUTIN_CLS    = ''' + PUTIN_CLS + '''                                                       '
                         + '    and D.DEPT_CD      = ''' + DEPT_CD + '''                                                          '
                         + '    and D.YR           = ''' + YR + '''                                                          '
                         + '    and D.SEQ          = ' + SEQ;

                    Open;
                    //구매/자본예산여부 설정
                    lbSelfBud := (FieldByName ('BUD_YN').AsString = 'Y');

                    if lbSelfBud then //구매/자본예산일경우 예산에 집행액 설정
                    begin

                         if lsBUD_AGRE_NO = '' then //기존에 예산합의번호가 없을경우 새로운 합의번호 채번
                         begin
                              Close;
                              Sql.Clear;
                              lsStep := '예산 집행액 반영 합의번호 채번';
                              Sql.Add ('SELECT ISNULL(MAX(AGRENO),0)+1 FROM GCBGAGRT');
                              sql.add (' WHERE BUD_DTE  = ''' + StringReplace (PUTIN_DTE, '-', '', [rfReplaceAll]) + '''');
                              Open;
                              if RecordCount > 0 then
                              begin
                                   lsBUD_AGRE_NO := StringReplace (PUTIN_DTE, '-', '', [rfReplaceAll]) + Format ('%4.4d', [Fields[0].AsInteger]);
                              end;
                         end;

                         Close;
                         SQL.Clear;
                         lsStep := '예산 집행액 반영내역 등록';
                         SQL.Text := ' INSERT INTO GCBGAGRT ( BUD_DTE ,                                                     '
                              + '                        BUD_SEQ ,                                                     '
                              + '                        FIS_YR,                                                       '
                              + '                        HOSPI ,                                                       '
                              + '                        COST_UNT ,                                                    '
                              + '                        BUD_CD,                                                       '
                              + '                        ACCT_CD ,                                                     '
                              + '                        BUD_SEQNO ,                                                   '
                              + '                        FIS_MONTH,                                                    '
                              + '                        BUY_REQ_NO ,                                                  '
                              + '                        LINE_NO,                                                      '
                              + '                        REGDTE ,                                                      '
                              + '                        REG_USR,                                                      '
                              + '                        BUD_REQ_NO ,                                                  '
                              + '                        ROWNO ,                                                       '
                              + '                        ESTI_MONY,                                                    '
                              + '                        USED_MONY,                                                    '
                              + '                        AGRENO ,                                                      '
                              + '                        TITLE ,                                                       '
                              + '                        VENDOR,                                                       '
                              + '                        AGRE_STEP,                                                    '
                              + '                        BUY_CLS )                                                     '
                              + '                                                                                      '
                              + '                SELECT  substring(''' + lsBUD_AGRE_NO + ''', 1,8)                     '
                              + '                      , 3                                                             '
                              + '                      , substring(''' + lsBUD_AGRE_NO + ''',1,4)                      '
                              + '                      , D.HSP_CLS                                                     '
                              + '                      , A.DEPT_CD                                                     '
                              + '                      , C.BUD_CD                                                      '
                              + '                      , C.ACCT_CD                                                     '
                              + '                      , 1                                                             '
                              + '                      , substring(''' + lsBUD_AGRE_NO + ''', 5, 2)                    '
                              + '                      , ''' + lsBUY_REQ_NO + '''                                      '
                              + '                      , A.LINE_NO                                                     '
                              + '                      , convert(varchar,getDate(),112)                                '
                              + '                      , ''' + ID + '''                                      '
                              + '                      , ''' + lsBUY_REQ_NO + '''                                      '
                              + '                      , A.LINE_NO                                                     '
                              + '                      , 0                                                             '
                              + '                      , A.PUTIN_MONY                                                  '
                              + '                      , convert(int,substring(''' + lsBUD_AGRE_NO + ''', 9,4))        '
                              + '                      , substring(B.MTR_NM_KOR, 1, 50)                                '
                              + '                      , NULL                                                          '
                              + '                      , ''3''                                                         '
                              + '                      , ''2''                                                         '
                              + '                  FROM GEMDPIDT A, GEMTCDIT B, (SELECT ACCT_CD , BUD_CD, BUD_ACCT_CD  '
                              + '                                                  FROM GCCACCTT                       '
                              + '                                                 WHERE BUD_AGRE_YN = ''Y''            '
                              + '                                                    or BUD_CD = ''3'' ) C ,           '
                              + '                       CCDEPART D                                                     '
                              + '                 WHERE A.PUTIN_CLS  = ''' + PUTIN_CLS + '''                           '
                              + '                   AND A.DEPT_CD    = ''' + DEPT_CD + '''                           '
                              + '                   AND A.YR         = ''' + YR + '''                           '
                              + '                   AND A.SEQ        = ' + SEQ
                              + '                   AND B.ASSET_CLS  = A.ASSET_CLS                                     '
                              + '                   AND B.MTR_CD     = A.MTR_CD                                        '
                              + '                   AND B.MTR_SUBCD  = A.MTR_SUBCD                                     '
                              + '                   AND C.ACCT_CD    = B.ACCT_CD                                       '
                              + '                   AND D.DEPT_CD    = A.DEPT_CD                                       ';
                         ExecSQL;
                    end;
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

(****************************************************************************
  입고시 사용부서 입고자동 생성 작업
  ***************************************************************************)

function crt_GEUSDICT (ADOQuery9: TADOQuery; PUTIN_CLS, DEPT_CD, YR, SEQ, RECE_DEPT_CD: string): Integer;
var
     lsStep: string;
     lsPUTIN_CLS, lsPUTIN_DEPT, lsPUTIN_YR, lsPUTIN_SEQ: string;
     lsSUB_DOC_NO: string;
begin
     Result := 0;
     lsStep := '';

     lsPUTIN_CLS := 'A';
     if PUTIN_CLS = 'C' then
          lsPUTIN_CLS := 'C';
     lsPUTIN_DEPT := RECE_DEPT_CD;
     lsPUTIN_YR := YR;
     lsPUTIN_SEQ := '0';

     lsSUB_DOC_NO := PUTIN_CLS + concatDept (DEPT_CD) + YR + SEQ;
     try
          with ADOQuery9 do
          begin

               Close;
               SQL.Clear;
               lsStep := '입고번호로 사용부서 입고정보 있는지 조회';
               SQL.Text := SQL.Text
                    + 'select PUTIN_CLS                              '
                    + '      ,DEPT_CD                                '
                    + '      ,YR                                     '
                    + '      ,SEQ                                    '
                    + '  from GEUSDICT                               '
                    + ' where DEPT_CD    = ''' + lsPUTIN_DEPT + ''''
                    + '   and SUB_DOC_NO = ''' + lsSUB_DOC_NO + '''';
               Open;
               if RecordCount > 0 then
               begin
                    lsPUTIN_CLS := FieldByName ('PUTIN_CLS').AsString;
                    lsPUTIN_DEPT := FieldByName ('DEPT_CD').AsString;
                    lsPUTIN_YR := FieldByName ('YR').AsString;
                    lsPUTIN_SEQ := IntTostr (FieldByName ('SEQ').AsInteger);

                    Close;
                    SQL.Clear;
                    lsStep := '불출번호로 사용부서 입고 명세 삭제';
                    SQL.Text := SQL.Text
                         + ' delete                                       '
                         + '   from GEUSDIDT                              '
                         + '  where PUTIN_CLS = ''' + lsPUTIN_CLS + ''''
                         + '    and DEPT_CD   = ''' + lsPUTIN_DEPT + ''''
                         + '    and YR        = ''' + lsPUTIN_YR + ''''
                         + '    and SEQ       = ' + lsPUTIN_SEQ;

                    ExecSQL;

                    Close;
                    SQL.Clear;
                    lsStep := '불출번호로 사용부서 입고 공통 삭제';
                    SQL.Text := SQL.Text
                         + ' delete                                       '
                         + '   from GEUSDICT                              '
                         + '  where PUTIN_CLS = ''' + lsPUTIN_CLS + ''''
                         + '    and DEPT_CD   = ''' + lsPUTIN_DEPT + ''''
                         + '    and YR        = ''' + lsPUTIN_YR + ''''
                         + '    and SEQ       = ' + lsPUTIN_SEQ;

                    ExecSQL;

                    Close;
                    SQL.clear;
                    lsStep := '입고공통에  사용부서 입고번호 설정';
                    SQL.Text := SQL.Text
                         + ' update GEMDPICT                            '
                         + '    set IP_SEQ    = null                    '
                         + '  where PUTIN_CLS = ''' + PUTIN_CLS + '''  '
                         + '    and DEPT_CD   = ''' + DEPT_CD + '''   '
                         + '    and YR        = ''' + YR + '''   '
                         + '    and SEQ       = ' + SEQ;
                    ExecSQL;

               end;

               Close;
               SQL.Clear;
               (*입고물품중 사용부서 재고물품이 있는지 조회*)
               lsStep := '불출물품중 사용부서 재고물품이 있는지 조회';
               SQL.Text := SQL.Text
                    + ' select 1                                                       '
                    + '   from GEMDPIDT A                                              '
                    + '  where A.PUTIN_CLS = ''' + PUTIN_CLS + ''''
                    + '    and A.DEPT_CD  = ''' + DEPT_CD + ''''
                    + '    and A.YR       = ''' + YR + ''''
                    + '    and A.SEQ      = ' + SEQ
                    + '    and exists   (select 1                                      '
                    + '                    from GEUSDSTT B                             '
                    + '                   where B.USE_DEPT_CD = ''' + lsPUTIN_DEPT + ''''
                    + '                     and B.ASSET_CLS   = A.ASSET_CLS            '
                    + '                     and B.MTR_CD      = A.MTR_CD               '
                    + '                     and B.MTR_SUBCD   = A.MTR_SUBCD           )';
               Open;
               if RecordCount > 0 then
               begin
                    if StrToIntDef (lsPUTIN_SEQ, 0) = 0 then
                    begin
                         lsPUTIN_SEQ := get_nextSEQ (lsPUTIN_CLS, lsPUTIN_DEPT, lsPUTIN_YR);
                    end;

                    Close;
                    SQL.clear;
                    lsStep := '입고번호로 사용부서 입고 공통 생성';
                    SQL.Text := SQL.Text
                         + ' Insert into GEUSDICT(PUTIN_CLS                        '
                         + '                     ,DEPT_CD                          '
                         + '                     ,YR                               '
                         + '                     ,SEQ                              '
                         + '                     ,SEND_DEPT_CD                     '
                         + '                     ,SUB_DOC_NO                       '
                         + '                     ,PUTIN_DTE                        '
                         + '                     ,MTR_CNT                          '
                         + '                     ,ID                               '
                         + '                     ,USER_DATE)                       '
                         + '           select   rtrim(''' + lsPUTIN_CLS + ''')   '
                         + '                  , rtrim(''' + lsPUTIN_DEPT + ''')   '
                         + '                  , rtrim(''' + lsPUTIN_YR + ''')   '
                         + '                  ,         ' + lsPUTIN_SEQ
                         + '                  , rtrim(''' + DEPT_CD + ''')   '
                         + '                  , rtrim(''' + lsSUB_DOC_NO + ''')   '
                         + '                  , PUTIN_DTE                          '
                         + '                  , MTR_CNT                            '
                         + '                  , ID                                 '
                         + '                  , USER_DATE                          '
                         + '              from GEMDPICT                            '
                         + '             where PUTIN_CLS = ''' + PUTIN_CLS + '''  '
                         + '               and DEPT_CD  = ''' + DEPT_CD + '''    '
                         + '               and YR       = ''' + YR + '''    '
                         + '               and SEQ      = ' + SEQ;

                    ExecSQL;

                    Close;
                    SQL.clear;
                    lsStep := '입고번호로 사용부서 입고 명세 생성';
                    SQL.Text := SQL.Text
                         + ' Insert Into GEUSDIDT(PUTIN_CLS                                          '
                         + '                     ,DEPT_CD                                            '
                         + '                     ,YR                                                 '
                         + '                     ,SEQ                                                '
                         + '                     ,LINE_NO                                            '
                         + '                     ,ASSET_CLS                                          '
                         + '                     ,MTR_CD                                             '
                         + '                     ,MTR_SUBCD                                          '
                         + '                     ,QTY    )                                           '
                         + '           select   rtrim(''' + lsPUTIN_CLS + ''')                     '
                         + '                  , rtrim(''' + lsPUTIN_DEPT + ''')                     '
                         + '                  , rtrim(''' + lsPUTIN_YR + ''')                     '
                         + '                  ,         ' + lsPUTIN_SEQ
                         + '                  , A.LINE_NO                                            '
                         + '                  , A.ASSET_CLS                                          '
                         + '                  , A.MTR_CD                                             '
                         + '                  , A.MTR_SUBCD                                          '
                         + '                  , A.QTY * isnull(B.USE_CONV_QTY,1)                     '
                         + '             from GEMDPIDT  A , GEMDPSRT B                               '
                         + '           where A.PUTIN_CLS = ''' + PUTIN_CLS + ''''
                         + '             and A.DEPT_CD  = ''' + DEPT_CD + ''''
                         + '             and A.YR       = ''' + YR + ''''
                         + '             and A.SEQ      = ' + SEQ
                         + '             and B.ASSET_CLS = A.ASSET_CLS                               '
                         + '             and B.MTR_CD    = A.MTR_CD                                  '
                         + '             and B.MTR_SUBCD = A.MTR_SUBCD                               '
                         + '             and exists   (select 1                                      '
                         + '                             from GEUSDSTT B                             '
                         + '                            where B.USE_DEPT_CD = ''' + lsPUTIN_DEPT + ''''
                         + '                              and B.ASSET_CLS   = A.ASSET_CLS            '
                         + '                              and B.MTR_CD      = A.MTR_CD               '
                         + '                              and B.MTR_SUBCD   = A.MTR_SUBCD           )';
                    ExecSQL;

                    Close;
                    SQL.clear;
                    lsStep := '입고공통에  사용부서 입고번호 설정';
                    SQL.Text := SQL.Text
                         + ' update GEMDPICT                            '
                         + '    set IP_SEQ    = ' + lsPUTIN_SEQ
                         + '  where PUTIN_CLS = ''' + PUTIN_CLS + '''  '
                         + '    and DEPT_CD   = ''' + DEPT_CD + '''   '
                         + '    and YR        = ''' + YR + '''   '
                         + '    and SEQ       = ' + SEQ;
                    ExecSQL;
               end;
          end;
     except
          on E: Exception do
          begin
               result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               ShowMessage (lsStep + E.Message);
               Exit;
          end;
     end;
     Result := 1;
end;

function ge1_t_02_023 (ROW_CNT: string;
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
     PUTIN_NO_noseq: string;
     CONV_QTY: Variant;
     EZTRAN: Variant;
     B_CONT_DTE: Variant;
     B_CONT_CLS: Variant;
     USEDDEPT_IN: Boolean): LongInt; //2004-08-18 자체사용부서입고처리여부 USEDDEPT_IN
var
     ADOQuery9: TADOQuery;
     OraQuery1: TOraQuery;
     tmpQuery: TADOQuery;
     liInx: Integer;
     lsNextSeq, lsStep: string;
     lsPUTIN_NO, ls_old_PUTIN_SUM_QTY: string;
     lfPutin_sum_qty: Double;
     lsIP_SEQ: string; //2004-08-18
begin
     Result := 0;

     lsStep := '';
     try
          OraQuery1 := TOraQuery.Create (Application);
          OraQuery1.Session := DM0.OraSession1;
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          tmpQuery := TADOQuery.Create (Application);
          tmpQuery.Connection := DM0.ADOConnection1;

          Result := begin_work (ADOQuery9);
          (*신규전표번호 생성 및 전표번호테이블 수정/생성*)
          lsNextSeq := get_nextSEQ (I_SLP_CLS, I_DEPT_CD, I_YR);
          if lsNextSeq = '0' then
          begin
               Result := rollback_work (ADOQuery9);
               Result := 0;
               Exit;
          end;
          lsIP_SEQ := '';

          with ADOQuery9 do
          begin
               lsPUTIN_NO := PUTIN_NO_noseq + lsNextSEQ;
               (*입고공통테이블 insert*)
               Result := ins_GEMDPICT (PUTIN_CLS, DEPT_CD, YR, lsNextSEQ, SEND_DEPT_CD, VENDOR_CD, SUB_DOC_NO, PUTIN_DTE,
                    TOT_MONY, MTR_CNT, PUTIN_CLS_CD, DELAY_DAYS, PLACE, ID, USER_DATE, lsIP_SEQ, '', 'Y'); //204-08-18  IP_SEQ 추가

               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;
               (*계약/납품지시공통테이블 UPDATE*)
               Result := upd_GECDCMNT (SEND_END_CD, lsPUTIN_NO, ID, USER_DATE,
                    CONT_SEND_CD, CONT_SEND_DEPT_CD, CONT_SEND_YR, CONT_SEND_SEQ);

               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               for liInx := 0 to StrToIntDef (ROW_CNT, 0) - 1 do
               begin

                    // 단가계약 물품인지여부를 검사하여 이지 위탁구매 요구건인지여부를 저장하기위해서.
                    if getEZ_MTR_Info (MTR_CD[liInx], MTR_SUBCD[liInx], ASSET_CLS[liInx], VENDOR_CD, B_CONT_DTE[liInx], B_CONT_CLS[liInx]) > 0 then
                    begin
                         EZTRAN[liInx] := 'Y';
                    end
                    else
                    begin
                         EZTRAN[liInx] := 'N';
                    end;

                    (*자산관리부 입고명세 테이블 insert*)
                    Result := ins_GEMDPIDT (PUTIN_CLS, DEPT_CD, YR, lsNextSeq, LINE_NO[liInx], ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx],
                         QTY[liInx], PRC[liInx], PUTIN_MONY[liInx], MAKER_CD[liInx], CONT_POINT_QTY[liInx], EZTRAN[liInx]);

                    if Result < 1 then
                    begin
                         Result := rollback_work (ADOQuery9);
                         Result := 0;
                         Exit;
                    end;
                    (*계약납품지시명세 테이블 => 기존 입고누적수량 조회*)
                    tmpQuery.Close;
                    tmpQuery.SQL.Clear;
                    lsStep := '계약납품지시명세 테이블의 기존 입고누적수량 조회 ';
                    tmpQuery.SQL.Text := ' select isnull(PUTIN_SUM_QTY,0) PUTIN_SUM_QTY '
                         + '   from GECDDETT                         '
                         + '  Where CONT_SEND_CD   = :CONT_SEND_CD   '
                         + '    and DEPT_CD        = :DEPT_CD        '
                         + '    and YR             = :YR             '
                         + '    and SEQ            = :SEQ            '
                         + '    and LINE_NO        = :LINE_NO        ';

                    tmpQuery.Parameters.ParamByName ('CONT_SEND_CD').Value := CONT_SEND_CD;
                    tmpQuery.Parameters.ParamByName ('DEPT_CD').Value := CONT_SEND_DEPT_CD;
                    tmpQuery.Parameters.ParamByName ('YR').Value := CONT_SEND_YR;
                    tmpQuery.Parameters.ParamByName ('SEQ').Value := StrToIntDef (CONT_SEND_SEQ, 0);
                    tmpQuery.Parameters.ParamByName ('LINE_NO').Value := StrToIntDef (LINE_NO[liInx], 0);

                    tmpQuery.Open;
                    if tmpQuery.RecordCount < 1 then
                    begin
                         Showmessage ('계약/납품지시 명세자료가 없습니다.');
                         Result := rollback_work (ADOQuery9);
                         Result := 0;
                         Exit;
                    end;

                    ls_old_PUTIN_SUM_QTY := FloatToStr (tmpQuery.FieldByName ('PUTIN_SUM_QTY').AsFloat);

                    (*계약/납품지시공통테이블 UPDATE*)
                    Result := upd_GECDCMNT (SEND_END_CD, lsPUTIN_NO, ID, USER_DATE,
                         CONT_SEND_CD, CONT_SEND_DEPT_CD, CONT_SEND_YR, CONT_SEND_SEQ);
                    if Result < 1 then
                    begin
                         Result := rollback_work (ADOQuery9);
                         Result := 0;
                         Exit;
                    end;

                    lfPutin_sum_qty := StrToFloatDef (ls_old_PUTIN_SUM_QTY, 0) + StrToFloatDef (QTY[liInx], 0) / StrToFloatDef (CONV_QTY[liInx], 0);

                    (*계약/납품지시명세 테이블 입고누적수량 을 update   *)
                    Result := upd_GECDDETT (FloatToStr (lfPutin_sum_qty), PUTIN_DTE, PUTIN_END_YN[liInx], FXASSET_MGTNO[liInx],
                         CONT_SEND_CD, CONT_SEND_DEPT_CD, CONT_SEND_YR, CONT_SEND_SEQ,
                         LINE_NO[liInx], EZTRAN[liInx]);
                    if Result < 1 then
                    begin
                         Result := rollback_work (ADOQuery9);
                         Result := 0;
                         Exit;
                    end;

                    (*입고명세 테이블 수수료율Update *)
                    Result := upd_GEMDPIDT02 (PUTIN_MONY[liInx], ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx],
                         PUTIN_CLS, DEPT_CD, YR, lsNextSeq, LINE_NO[liInx],
                         CONT_SEND_CD, CONT_SEND_DEPT_CD, CONT_SEND_YR, CONT_SEND_SEQ);

                    if Result < 1 then
                    begin
                         Result := rollback_work (ADOQuery9);
                         Result := 0;
                         Exit;
                    end;
               end;

               //2005-01-05 입고시 관리부서 자체통제 예산집행액 설정
               Result := save_GCBGAGRT (PUTIN_CLS, DEPT_CD, YR, lsNextSeq, PUTIN_DTE, ID, 'I');
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               if USEDDEPT_IN then (*자체사용부서 입고생성 납품지시입고일경우(약국만 해당됨) *)
               begin
                    Result := crt_GEUSDICT (ADOQuery9, PUTIN_CLS, DEPT_CD, YR, lsNextSeq, DEPT_CD);
                    if Result <> 1 then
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
               Result := ora_rollback_work (OraQuery1);
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);
               Exit;
          end;
     end;
     Result := commit_work (ADOQuery9);
     Result := ora_Commit_work (OraQuery1);
     Result := StrToIntDef (lsNextSeq, 0);

end;

function ge1_t_02_024 (ROW_CNT: string;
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
     PUTIN_NO_noseq: string;
     CONV_QTY: Variant;
     EZTRAN: Variant;
     B_CONT_DTE: Variant;
     B_CONT_CLS: Variant;
     USEDDEPT_IN: Boolean): LongInt;
var
     ADOQuery9: TADOQuery;
     OraQuery1: TOraQuery;
     liInx: Integer;
     lsSUB_DOC_NO_CLS, lsSUB_DOC_NO_DEPT, lsSUB_DOC_NO_YR, lsSUB_DOC_NO_SEQ: string;
     lsPUTIN_NO, ls_old_PUTIN_SUM_QTY: string;
     lfPutin_sum_qty: Double;
     lfCONT_POINT_QTY: Double;
     lsStep: string;
begin
     Result := 0;
     lsStep := '';

     lfPutin_sum_qty := 0;
     lfCONT_POINT_QTY := 0;
     try
          OraQuery1 := TOraQuery.Create (Application);
          OraQuery1.Session := DM0.OraSession1;

          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          Result := begin_work (ADOQuery9);
          with ADOQuery9 do
          begin

               (*계약/지시공통/명세테이블 수정을 위해 필요한 seq를 입고공통테이블에서 조회해옴*)
               Result := sel_GEMDPICT (PUTIN_CLS, DEPT_CD, YR, SEQ,
                    lsSUB_DOC_NO_CLS, lsSUB_DOC_NO_DEPT, lsSUB_DOC_NO_YR, lsSUB_DOC_NO_SEQ);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;
               
               (*자산관리부 입고공통 테이블 Update*)
               Result := upd_GEMDPICT (PUTIN_DTE, TOT_MONY, MTR_CNT, PUTIN_CLS_CD, DELAY_DAYS, PLACE,
                    ID, USER_DATE, PUTIN_CLS, DEPT_CD, YR, SEQ, 'Y');
               if Result < 1 then
               begin

                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               for liInx := 0 to StrToIntDef (ROW_CNT, 0) - 1 do
               begin
                    lsPUTIN_NO := PUTIN_NO_noseq + SEQ;
                    (*계약납품지시명세 테이블 => 기존 입고누적수량 조회*)

                    if StrToFloatDef (CONV_QTY[liInx], 0) = 0 then
                       lfCONT_POINT_QTY := 0
                    else
                        lfCONT_POINT_QTY := StrToFloatDef (CONT_POINT_QTY[liInx], 0) / StrToFloatDef (CONV_QTY[liInx], 0);

                    Result := sel_GECDDETT02 (lsSUB_DOC_NO_CLS, lsSUB_DOC_NO_DEPT, lsSUB_DOC_NO_YR, lsSUB_DOC_NO_SEQ,
                         LINE_NO[liInx],
                         ls_old_PUTIN_SUM_QTY);
                    if Result < 1 then
                    begin

                         Result := rollback_work (ADOQuery9);
                         Result := 0;
                         Exit;
                    end;

                    // 단가계약 물품인지여부를 검사하여 이지 위탁구매 요구건인지여부를 저장하기위해서.
                    if getEZ_MTR_Info (MTR_CD[liInx], MTR_SUBCD[liInx], ASSET_CLS[liInx], VENDOR_CD, B_CONT_DTE[liInx], B_CONT_CLS[liInx]) > 0 then
                    begin
                         EZTRAN[liInx] := 'Y';
                    end
                    else
                    begin
                         EZTRAN[liInx] := 'N';
                    end;

                    if StateFlag[liInx] <> 'I' then
                    begin

                         //-----------------------------------------
                         (*자산관리부 입고명세 테이블 Update*)
                         //-----------------------------------------
                         Result := upd_GEMDPIDT (QTY[liInx], PRC[liInx], PUTIN_MONY[liInx], PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO[liInx], EZTRAN[liInx]);
                         if Result < 1 then
                         begin
                              Result := rollback_work (ADOQuery9);
                              Result := 0;
                              Exit;
                         end;


                         //-----------------------------------------
                         (*계약/납품지시공통테이블 UPDATE*)
                         //-----------------------------------------
                         Result := upd_GECDCMNT (SEND_END_CD, lsPUTIN_NO, ID, USER_DATE,
                              lsSUB_DOC_NO_CLS, lsSUB_DOC_NO_DEPT, lsSUB_DOC_NO_YR, lsSUB_DOC_NO_SEQ);
                         if Result < 1 then
                         begin
                              Result := rollback_work (ADOQuery9);
                              Result := 0;
                              Exit;
                         end;

                         lfPutin_sum_qty := StrToFloatDef (ls_old_PUTIN_SUM_QTY, 0) + StrToFloatDef (QTY_MINUS[liInx], 0) / StrToFloatDef (CONV_QTY[liInx], 0);


                         //-----------------------------------------
                         (*계약/납품지시명세 테이블 입고누적수량 을 update*)
                         //-----------------------------------------                         
                         Result := upd_GECDDETT (FloatToStr (lfPutin_sum_qty), PUTIN_DTE, PUTIN_END_YN[liInx], FXASSET_MGTNO[liInx],
                              lsSUB_DOC_NO_CLS, lsSUB_DOC_NO_DEPT, lsSUB_DOC_NO_YR, lsSUB_DOC_NO_SEQ,
                              LINE_NO[liInx]);
                         if Result < 1 then
                         begin
                              Result := rollback_work (ADOQuery9);
                              Result := 0;
                              Exit;
                         end;

                    end
                    else if StateFlag[liInx] = 'I' then
                    begin

                         (*자산관리부 입고명세 테이블 insert*)
                         Result := ins_GEMDPIDT (PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO[liInx], ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx],
                              QTY[liInx], PRC[liInx], PUTIN_MONY[liInx], MAKER_CD[liInx], CONT_POINT_QTY[liInx], EZTRAN[liInx]);
                         if Result < 1 then
                         begin
                              Result := rollback_work (ADOQuery9);
                              Result := 0;
                              Exit;
                         end;

                         (*계약/납품지시공통테이블 UPDATE*)
                         Result := upd_GECDCMNT (SEND_END_CD, lsPUTIN_NO, ID, USER_DATE,
                              CONT_SEND_CD, CONT_SEND_DEPT_CD, CONT_SEND_YR, CONT_SEND_SEQ);
                         if Result < 1 then
                         begin
                              Result := rollback_work (ADOQuery9);
                              Result := 0;
                              Exit;
                         end;

                         lfPutin_sum_qty := StrToFloatDef (ls_old_PUTIN_SUM_QTY, 0) + StrToFloatDef (QTY[liInx], 0) / StrToFloatDef (CONV_QTY[liInx], 0);

                         (*계약/납품지시명세 테이블 입고누적수량 을 update*)
                         Result := upd_GECDDETT (FloatToStr (lfPutin_sum_qty), PUTIN_DTE, PUTIN_END_YN[liInx], FXASSET_MGTNO[liInx],
                              lsSUB_DOC_NO_CLS, lsSUB_DOC_NO_DEPT, lsSUB_DOC_NO_YR, lsSUB_DOC_NO_SEQ,
                              LINE_NO[liInx]);
                         if Result < 1 then
                         begin
                              Result := rollback_work (ADOQuery9);
                              Result := 0;
                              Exit;
                         end;
                    end;

                    (*입고명세 테이블 수수료율Update*)
                    Result := upd_GEMDPIDT02 (PUTIN_MONY[liInx], ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx],
                         PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO[liInx],
                         CONT_SEND_CD, CONT_SEND_DEPT_CD, CONT_SEND_YR, CONT_SEND_SEQ);

                    if Result < 1 then
                    begin
                         Result := rollback_work (ADOQuery9);
                         Result := 0;
                         Exit;
                    end;

               end;

               //2005-01-05 입고시 관리부서 자체통제 예산집행액 설정
               Result := save_GCBGAGRT (PUTIN_CLS, DEPT_CD, YR, SEQ, PUTIN_DTE, ID, 'U');
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               if USEDDEPT_IN then (*자체사용부서 입고생성 납품지시입고일경우(약국만 해당됨) *)
               begin
                    Result := crt_GEUSDICT (ADOQuery9, PUTIN_CLS, DEPT_CD, YR, SEQ, DEPT_CD);
                    if Result <> 1 then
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
         Result := ora_rollback_work (OraQuery1);
         Result := 0;
         if lsStep <> '' then
              lsStep := lsStep + ' 오류입니다' + #13#10;
         Showmessage (lsStep + E.Message);
         Exit;
    end;
  end;
  Result := commit_work (ADOQuery9);
  Result := ora_commit_work (OraQuery1);
  Result := 1;
end;

function ge1_t_02_025 (ROW_CNT: string;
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
     CONV_QTY: Variant;
     USEDDEPT_IN: Boolean): LongInt;
var
     ADOQuery9: TADOQuery;
     OraQuery1: TOraQuery;
     liInx: Integer;
     lsPUTIN_NO: string;
     lsSUB_DOC_NO_CLS, lsSUB_DOC_NO_DEPT, lsSUB_DOC_NO_YR, lsSUB_DOC_NO_SEQ: string;
     lfCONT_POINT_QTY, lfPutin_sum_qty: Double;
     ls_old_PUTIN_SUM_QTY: string;
     lsStep: string;
begin
     Result := 0;
     lsStep := '';

     try
          OraQuery1 := TOraQuery.Create (Application);
          OraQuery1.Session := DM0.OraSession1;

          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          Result := begin_work (ADOQuery9);
          with ADOQuery9 do
          begin

               (*입고명세 테이블 삭제*)
               Result := del_GEMDPIDT (PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO[0]);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               TOT_MONY := FloatToStr (StrToFloatDef (TOT_MONY, 0) - StrToFloatDef (PUTIN_MONY, 0));
               (*자산관리부 입고공통 테이블 Update*)
               Result := upd_GEMDPICT (PUTIN_DTE, TOT_MONY, MTR_CNT, PUTIN_CLS_CD, DELAY_DAYS, PLACE,
                    ID, USER_DATE, PUTIN_CLS, DEPT_CD, YR, SEQ);
               if Result < 1 then
               begin

                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               (*계납/지시공통/명세테이블 수정을 위해 필요한 seq를 입고공통테이블에서 조회해옴*)
               Result := sel_GEMDPICT (PUTIN_CLS, DEPT_CD, YR, SEQ,
                    lsSUB_DOC_NO_CLS, lsSUB_DOC_NO_DEPT, lsSUB_DOC_NO_YR, lsSUB_DOC_NO_SEQ);
               if Result < 1 then
               begin

                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;
               lsPUTIN_NO := PUTIN_CLS + ConCatDept (DEPT_CD) + YR + SEQ;
               (*계약/납품지시공통 테이블을 update*)
               Result := upd_GECDCMNT ('', lsPUTIN_NO, ID, USER_DATE, lsSUB_DOC_NO_CLS, lsSUB_DOC_NO_DEPT, lsSUB_DOC_NO_YR, lsSUB_DOC_NO_SEQ);
               if Result < 1 then
               begin

                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;
               (*계약납품지시명세 테이블 => 기존 입고누적수량 조회*)
               lfCONT_POINT_QTY := StrToFloatDef (CONT_POINT_QTY[0], 0) / StrToFloatDef (CONV_QTY[0], 0);

               Result := sel_GECDDETT02 (lsSUB_DOC_NO_CLS, lsSUB_DOC_NO_DEPT, lsSUB_DOC_NO_YR, lsSUB_DOC_NO_SEQ,
                    LINE_NO[0],
                    ls_old_PUTIN_SUM_QTY);
               if Result < 1 then
               begin

                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               lfPutin_sum_qty := StrToFloatDef (ls_old_PUTIN_SUM_QTY, 0) + StrToFloatDef (QTY[liInx], 0) / StrToFloatDef (CONV_QTY[liInx], 0);
               (*계약/납품지시명세 테이블 입고누적수량 을 update*)
               Result := upd_GECDDETT (FloatToStr (lfPutin_sum_qty), PUTIN_DTE, PUTIN_END_YN[liInx], FXASSET_MGTNO[liInx],
                    CONT_SEND_CD, CONT_SEND_DEPT_CD, CONT_SEND_YR, CONT_SEND_SEQ,
                    LINE_NO[liInx]);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               //2005-01-05 입고시 관리부서 자체통제 예산집행액 설정
               Result := save_GCBGAGRT (PUTIN_CLS, DEPT_CD, YR, SEQ, PUTIN_DTE, ID, 'U');
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               if USEDDEPT_IN then (*자체사용부서 입고생성 납품지시입고일경우(약국만 해당됨) *)
               begin
                    Result := crt_GEUSDICT (ADOQuery9, PUTIN_CLS, DEPT_CD, YR, SEQ, DEPT_CD);
                    if Result <> 1 then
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
               Result := ora_rollback_work (OraQuery1);
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);
               Exit;
          end;
     end;
     Result := commit_work (ADOQuery9);
     Result := ora_commit_work (OraQuery1);
     Result := 1;

end;

function ge1_t_02_026 (ROW_CNT: string;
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
     CONV_QTY: Variant;
     USEDDEPT_IN: Boolean): LongInt;
var
     ADOQuery9: TADOQuery;
     OraQuery1: TORAQuery;
     liInx: Integer;
     lsNextSeq: string;
     lsSUB_DOC_NO_CLS, lsSUB_DOC_NO_DEPT, lsSUB_DOC_NO_YR, lsSUB_DOC_NO_SEQ: string;
     lsPUTIN_NO: string;
     ls_old_PUTIN_SUM_QTY: string;
     lfCONT_POINT_QTY, lfPutin_sum_qty: Double;
     lsStep: string;
begin
     Result := 0;
     lsStep := '';

     lsPUTIN_NO := '';
     try
          OraQuery1 := TOraQuery.Create (Application);
          OraQuery1.Session := DM0.OraSession1;

          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          Result := begin_work (ADOQuery9);
          with ADOQuery9 do
          begin

               (*계납/지시공통/명세테이블 수정을 위해 필요한 seq를 입고공통테이블에서 조회해옴*)
               Result := sel_GEMDPICT (PUTIN_CLS, DEPT_CD, YR, SEQ,
                    lsSUB_DOC_NO_CLS, lsSUB_DOC_NO_DEPT, lsSUB_DOC_NO_YR, lsSUB_DOC_NO_SEQ);
               if Result < 1 then
               begin

                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               for liInx := 0 to StrToInt (ROW_CNT) - 1 do
               begin

                    (*계약납품지시명세 테이블 => 기존 입고누적수량 조회*)
                    lfCONT_POINT_QTY := StrToFloatDef (CONT_POINT_QTY[liInx], 0) / StrToFloatDef (CONV_QTY[liInx], 0);

                    Result := sel_GECDDETT02 (lsSUB_DOC_NO_CLS, lsSUB_DOC_NO_DEPT, lsSUB_DOC_NO_YR, lsSUB_DOC_NO_SEQ,
                         LINE_NO[liInx],
                         ls_old_PUTIN_SUM_QTY);
                    if Result < 1 then
                    begin

                         Result := rollback_work (ADOQuery9);
                         Result := 0;
                         Exit;
                    end;

                    lfPutin_sum_qty := StrToFloatDef (ls_old_PUTIN_SUM_QTY, 0) - StrToFloatDef (QTY[liInx], 0) / StrToFloatDef (CONV_QTY[liInx], 0);
                    (*계약/납품지시명세 테이블 입고누적수량 을 update*)
                    Result := upd_GECDDETT (FloatToStr (lfPutin_sum_qty), PUTIN_DTE, PUTIN_END_YN[liInx], FXASSET_MGTNO[liInx],
                         CONT_SEND_CD, CONT_SEND_DEPT_CD, CONT_SEND_YR, CONT_SEND_SEQ,
                         LINE_NO[liInx]);
                    if Result < 1 then
                    begin
                         Result := rollback_work (ADOQuery9);
                         Result := 0;
                         Exit;
                    end;

                    (*입고명세 테이블 삭제*)
                    Result := del_GEMDPIDT (PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO[liInx]);
                    if Result < 1 then
                    begin
                         Result := rollback_work (ADOQuery9);
                         Result := 0;
                         Exit;
                    end;
               end;

               (*계약/납품지시공통 테이블을 update*)
               Result := upd_GECDCMNT ('', '', ID, USER_DATE, lsSUB_DOC_NO_CLS, lsSUB_DOC_NO_DEPT, lsSUB_DOC_NO_YR, lsSUB_DOC_NO_SEQ);
               if Result < 1 then
               begin

                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               //2005-01-05 입고시 관리부서 자체통제 예산집행액 설정
               Result := save_GCBGAGRT (PUTIN_CLS, DEPT_CD, YR, SEQ, PUTIN_DTE, ID, 'D');
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               if USEDDEPT_IN then (*자체사용부서 입고생성 납품지시입고일경우(약국만 해당됨) *)
               begin
                    Result := crt_GEUSDICT (ADOQuery9, PUTIN_CLS, DEPT_CD, YR, SEQ, DEPT_CD);
                    if Result <> 1 then
                    begin
                         Result := rollback_work (ADOQuery9);
                         Result := 0;
                         Exit;
                    end;
               end;

               (*자산관리부 입고 공통 테이블 삭제*)
               Result := del_GEMDPICT (PUTIN_CLS, DEPT_CD, YR, SEQ);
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
               Result := ora_rollback_work (OraQuery1);
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);
               Exit;
          end;
     end;
     Result := commit_work (ADOQuery9);
     Result := ora_commit_work (OraQuery1);
     Result := 1;

end;

function ge1_t_02_031 (ROW_CNT: string;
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
     BACK_RSN: string;
     USEDDEPT_IN: Boolean): LongInt;
var
     ADOQuery9: TADOQuery;
     liInx: Integer;
     lsNextSeq: string;
     lsStep: string;
     lsIP_SEQ: string;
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
          lsIP_SEQ := '';

          with ADOQuery9 do
          begin
               (*입고공통테이블 insert*)
               Result := ins_GEMDPICT (PUTIN_CLS, DEPT_CD, YR, lsNextSEQ, '', VENDOR_CD, '', PUTIN_DTE,
                    TOT_MONY, MTR_CNT, PUTIN_CLS_CD, '0', '0', ID, USER_DATE, lsIP_SEQ, BACK_RSN); //204-08-18  IP_SEQ  추가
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
                         Result := upd_GEMDPIDT (QTY[liInx], PRC[liInx], PUTIN_MONY[liInx], PUTIN_CLS, DEPT_CD, YR, lsNextSEQ, LINE_NO[liInx]);
                         if Result < 1 then
                         begin
                              Result := rollback_work (ADOQuery9);
                              Result := 0;
                              Exit;
                         end;
                    end
                    else if StateFlag[liInx] = 'I' then
                    begin
                         (*자산관리부 입고명세 테이블 insert*)
                         Result := ins_GEMDPIDT (PUTIN_CLS, DEPT_CD, YR, lsNextSEQ, LINE_NO[liInx], ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx],
                              QTY[liInx], PRC[liInx], PUTIN_MONY[liInx], MAKER_CD[liInx], '0');
                         if Result < 1 then
                         begin
                              Result := rollback_work (ADOQuery9);
                              Result := 0;
                              Exit;
                         end;
                    end;
               end;

               if USEDDEPT_IN then (*자체사용부서 입고생성 납품지시입고일경우(약국만 해당됨) *)
               begin
                    Result := crt_GEUSDICT (ADOQuery9, PUTIN_CLS, DEPT_CD, YR, lsNextSeq, DEPT_CD);
                    if Result <> 1 then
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
     Result := StrToInt (lsNextSeq);
end;

function ge1_t_02_032 (ROW_CNT: string;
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
     USEDDEPT_IN: Boolean): LongInt;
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
               (*자산관리부 입고공통 테이블 Update*)
               Result := upd_GEMDPICT (PUTIN_DTE, TOT_MONY, MTR_CNT, PUTIN_CLS_CD, '0', '0',
                    ID, USER_DATE, PUTIN_CLS, DEPT_CD, YR, SEQ);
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
                         Result := upd_GEMDPIDT (QTY[liInx], PRC[liInx], PUTIN_MONY[liInx], PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO[liInx]);
                         if Result < 1 then
                         begin
                              Result := rollback_work (ADOQuery9);
                              Result := 0;
                              Exit;
                         end;
                    end
                    else if StateFlag[liInx] = 'I' then
                    begin
                         (*자산관리부 입고명세 테이블 insert*)
                         Result := ins_GEMDPIDT (PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO[liInx], ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx],
                              QTY[liInx], PRC[liInx], PUTIN_MONY[liInx], MAKER_CD[liInx], '0');
                         if Result < 1 then
                         begin
                              Result := rollback_work (ADOQuery9);
                              Result := 0;
                              Exit;
                         end;
                    end;
               end;

               if USEDDEPT_IN then (*자체사용부서 입고생성 납품지시입고일경우(약국만 해당됨) *)
               begin
                    Result := crt_GEUSDICT (ADOQuery9, PUTIN_CLS, DEPT_CD, YR, SEQ, DEPT_CD);
                    if Result <> 1 then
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

function ge1_t_02_033 (ROW_CNT: string;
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
     USEDDEPT_IN: Boolean): LongInt;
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
               (*입고명세 테이블 삭제*)
               Result := del_GEMDPIDT (PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO[0]);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               TOT_MONY := IntToStr (StrToIntDef (TOT_MONY, 0) - StrToIntDef (PUTIN_MONY[0], 0));
               MTR_CNT := IntToStr (StrToIntDef (MTR_CNT, 0) - 1);
               Result := upd_GEMDPICT (PUTIN_DTE, TOT_MONY, MTR_CNT, PUTIN_CLS_CD, '0', '0',
                    ID, USER_DATE, PUTIN_CLS, DEPT_CD, YR, SEQ);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               if USEDDEPT_IN then (*자체사용부서 입고생성 납품지시입고일경우(약국만 해당됨) *)
               begin
                    Result := crt_GEUSDICT (ADOQuery9, PUTIN_CLS, DEPT_CD, YR, SEQ, DEPT_CD);
                    if Result <> 1 then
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

function ge1_t_02_034 (ROW_CNT: string;
     PUTIN_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     LINE_NO: Variant;
     USEDDEPT_IN: Boolean): LongInt;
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
                    (*입고 명세 테이블 삭제*)
                    Result := del_GEMDPIDT (PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO[liInx]);
                    if Result < 1 then
                    begin
                         Result := rollback_work (ADOQuery9);
                         Result := 0;
                         Exit;
                    end;
               end;

               if USEDDEPT_IN then (*자체사용부서 입고생성 납품지시입고일경우(약국만 해당됨) *)
               begin
                    Result := crt_GEUSDICT (ADOQuery9, PUTIN_CLS, DEPT_CD, YR, SEQ, DEPT_CD);
                    if Result <> 1 then
                    begin
                         Result := rollback_work (ADOQuery9);
                         Result := 0;
                         Exit;
                    end;
               end;

               Result := del_GEMDPICT (PUTIN_CLS, DEPT_CD, YR, SEQ);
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

function getEZ_MTR_Info (sMtrCd, sSubCd, sasset_cls, sVandercd, sDate, sContCls: string): Integer;
var
     SelQuery: TADOQuery;
begin
     try
          Result := -1;
          SelQuery := TADOQuery.Create (Application);
          SelQuery.Connection := DM0.ADOConnection1;

          with SelQuery do
          begin
               Close;
               {단가 계약 명세 테이블에서 단가를 조회해온다.      }
               SQL.Clear;

               if sContCls = '1' then
               begin
                    // 일반계약인 경우다..
                    // 이지 관련건 여부 검사방법은??

                    // 계약및 납품지시테이블에서..
                    // 1. 부서코드에 DH이니셜 여부를 검사한다.
                    // 2. EZTRAN여부를 검사해야 하나 새로 입력되는 건도 이지건 임에도 불구하고
                    //    값이 N인 자료가 생성되고 있어서 조회조건에서 제거함.
                    // 3. 계약구분이 1: 일반계약인지 여부검사
                    // 4. 계약날짜 범위를 검사.
                    // 5. 물품코드에 대한 검사.

                    SQL.Text := ' SELECT COUNT(*) AS EZTRAN ' + #13
                         + '   FROM GECDCMNT M, GECDDETT D ' + #13
                         + '  WHERE M.CONT_SEND_CD = D.CONT_SEND_CD ' + #13
                         + '    AND M.DEPT_CD     = D.DEPT_CD ' + #13
                         + '    AND M.YR          = D.YR ' + #13
                         + '    AND M.SEQ         = D.SEQ ' + #13
                         + '    AND M.YR          = ' + QuotedStr (Copy (sDate, 1, 4)) + #13
                         + '    AND M.DEPT_CD     LIKE ''DH%'' ' + #13
                         {+ '    AND D.EZTRAN      = ''Y'' ' + #13   // 이 구분은 계약 납품지시 테이블에 입력값이 정확한 시점에서 수정해야함.}
                    + '    AND M.CONT_CLS    = ''1'' ' + #13
                         + '    AND M.CONT_SDTE   <= ' + QuotedStr (sDate) + #13
                         + '    AND M.CONT_EDTE   >= ' + QuotedStr (sDate) + #13
                         + '    AND D.ASSET_CLS   = ' + QuotedStr (sAsset_Cls) + #13
                         + '    AND M.VENDOR_CD   = ' + QuotedStr (sVandercd) + #13
                         + '    And D.MTR_CD      = ' + QuotedStr (sMtrCd) + #13
                         + '    And D.MTR_SUBCD   = ' + QuotedStr (sSubCd) + #13;

               end
               else
               begin
                    // 단가계약인경우 단가계약정보를 검사해서 이지 계약건 여부를 체크한다.
                    SQL.Text := ' select COUNT(*)                EZTRAN        '
                         + ' from   GEUNCNDT D,                           '
                         + '        GEUNCNCT E                            '
                         + ' Where  D.ASSET_CLS    = ''' + sasset_cls + ''' '
                         + '   And  D.MTR_CD       = ' + QuotedStr (sMtrCd) + '            '
                         + '   And  D.MTR_SUBCD    = ' + QuotedStr (sSubCd) + '          '
                         + '   And  D.EZTRAN       = ''Y''                '
                         + '   And  E.VENDOR_CD    = ' + QuotedStr (sVandercd) + '         '
                         + '   And  D.PRC_CONT_CLS = E.PRC_CONT_CLS       '
                         + '   And  D.DEPT_CD      = E.DEPT_CD            '
                         + '   And  D.YR           = E.YR                 '
                         + '   And  D.SEQ          = E.SEQ                '
                         + '   And  E.CONT_SDTE    <= ' + QuotedStr (sDate) + '       '
                         + '   And  ISNULL(RTRIM(LTRIM(E.EXT_EDTE)),E.CONT_EDTE)    >= ' + QuotedStr (sDate) + '        ';

               end;

               Open;
               Result := Fields[0].AsInteger

          end;
     finally
          SelQuery.Close;
          SelQuery.Free;
     end;
end;

function getEZ_MTR_Info2 (sMtrCd, sSubCd, sasset_cls: string): Integer;
var
     SelQuery: TADOQuery;
begin
     try
          Result := -1;
          SelQuery := TADOQuery.Create (Application);
          SelQuery.Connection := DM0.ADOConnection1;

          with SelQuery do
          begin
               Active := False;
               {단가 계약 명세 테이블에서 단가를 조회해온다.      }
               SQL.Clear;

               SQL.Text := ' select COUNT(*)                EZTRAN        '
                    + ' from   GECDDETT D,                           '
                    + '        GECDCMNT E                            '
                    + ' Where  D.ASSET_CLS    = ''' + sasset_cls + ''' '
                    + '   And  D.MTR_CD       = :I_MTR_CD            '
                    + '   And  D.MTR_SUBCD    = :I_MTR_SUBCD         '
                    + '   And  D.EZTRAN       = ''Y''                '
                    + '   And  D.DEPT_CD      = E.DEPT_CD            '
                    + '   And  D.YR           = E.YR                 '
                    + '   And  D.SEQ          = E.SEQ                ';
               Parameters.ParamByName ('I_MTR_CD').value := sMtrCd;
               Parameters.ParamByName ('I_MTR_SUBCD').value := sSubCd;

               Active := True;
               if Fields[0].AsInteger > 0 then
               begin
                    Result := 1;
               end;
          end;
     finally
          SelQuery.Close;
          SelQuery.Free;
     end;
end;

end.
