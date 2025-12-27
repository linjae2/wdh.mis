unit gca_p_10;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   myDialogs,
   Grids,
   DBGrids,
   ComCtrls,
   StdCtrls,
   Buttons,
   ExtCtrls,
   Db,
   ComObj,
   ADODB,
   DBClient,
   DBCtrls,
   Mask,
   Clipbrd,
   Variants;

// 예금기본정보Insert,update
function gca_p_saveGCMSVMBT(i_state: string;
   i_funds_knd_cd: string;
   i_acct_cd: string;
   i_svg_cd: string;
   i_bnk_cd: string;
   i_seqno: string;
   i_accno: string;
   i_reg_usr: string;
   i_cont_dte: string;
   i_edte: string;
   i_close_dte: string;
   i_ija_cls_cd: string;
   i_yr_rat: string;
   i_cotax_rat: string;
   i_cont_mony: string;
   i_sv_remainder: string;
   i_py_dte: string;
   i_month_py: string;
   i_ija_acq_dte: string;
   i_term_cls_cd: string;
   i_t_py_cnt: string;
   i_comments: string;
   i_updt_dte: string;
   i_hospi: string): Integer;

// 현재 입력된 이자율 or 적용일이 변경되었을 경우 insert나 update 처리
function deleteGCMSVMBT(): Integer;

// 예금계좌 삭제, 예금이율정보 삭제
function saveGCMNIJAT(): Integer;

// 예금기본정보 해지일자만 update, 미수이자계상분 유효여부 N으로 설정
function gca_p_updGCMSVMBT(iclose_dte: string;
   iuserid: string;
   ifunds_knd_cd: string;
   isvg_cd: string;
   ibnk_cd: string;
   iseqno: string): Integer;

// 수입이자 명세서 출력을 위하여 자료 Select(결의일자별)
function gca_p_selGCMSVTMT1(i_from_dte: string;
   i_to_dte: string;
   i_hospi: string;
   var hospi: Variant;
   var fis_dte: Variant;
   var funds_knd_nm: Variant;
   var svg_nm: Variant;
   var bnk_nm: Variant;
   var accno: Variant;
   var remainder: Variant;
   var ija_rat: Variant;
   var from_dte: Variant;
   var to_dte: Variant;
   var tot_ija: Variant;
   var cotax: Variant;
   var ija_amt: Variant;
   var misu_ija: Variant): Integer;

// 예금미수이자관리 테이블 Insert/update
function gca_p_saveGCMSVMMT(cnt: string;
   i_fis_dte: Variant;
   i_funds_knd_cd: Variant;
   i_svg_cd: Variant;
   i_bnk_cd: Variant;
   i_seqno: Variant;
   i_sdte: Variant;
   i_edte: Variant;
   i_days: Variant;
   i_yr_rat: Variant;
   i_sv_remainder: Variant;
   i_pre_misu: Variant;
   i_misu_ija: Variant;
   i_calc_ija: Variant): Integer;

var
   o_funds_knd_cd: string;                        // 자금종류코드
   o_acct_cd: string;                             // 계정과목 코드
   o_svg_cd: string;                              // 예금종목 코드
   o_bnk_cd: string;                              // 금융기관 코드
   o_seqno: string;                               // 계좌관리일련번호
   o_seq_no: string;                              // 계좌관리일련번호
   o_accno: string;                               // 계좌번호
   o_reg_usr: string;                             // 등록자
   o_cont_dte: string;                            // 계약일자
   o_edte: string;                                // 만기일자
   o_close_dte: string;                           // 해지일자
   o_ija_cls_cd: string;                          // 이자지급구분코드
   o_yr_rat: string;                              // 연이자율
   o_cotax_rat: string;                           // 법인세율
   o_cont_mony: string;                           // 계약금액
   o_sv_remainder: string;                        // 예치원금잔액
   o_py_dte: string;                              // 납입일자
   o_month_py: string;                            // 월 납입액
   o_ija_acq_dte: string;                         // 이자수령일자
   o_term_cls_cd: string;                         // 기간구분코드
   o_t_py_cnt: string;                            // 총납입횟수
   o_comments: string;                            // 적요
   o_updt_dte: string;                            // 연이자율 적용일
   o_hospi: string;                               // 사업장구분

implementation

uses GCCmnDMT,
   GCCommon,
   mUtils;

// 예금기본정보Insert,update

function gca_p_saveGCMSVMBT(i_state: string;
   i_funds_knd_cd: string;
   i_acct_cd: string;
   i_svg_cd: string;
   i_bnk_cd: string;
   i_seqno: string;
   i_accno: string;
   i_reg_usr: string;
   i_cont_dte: string;
   i_edte: string;
   i_close_dte: string;
   i_ija_cls_cd: string;
   i_yr_rat: string;
   i_cotax_rat: string;
   i_cont_mony: string;
   i_sv_remainder: string;
   i_py_dte: string;
   i_month_py: string;
   i_ija_acq_dte: string;
   i_term_cls_cd: string;
   i_t_py_cnt: string;
   i_comments: string;
   i_updt_dte: string;
   i_hospi: string): Integer;
var
   regusr, regdte: string;                        // 기존정보있을경우 등록일자, 등록자
   wRet: Integer;                                 // 서브프로시져 실행후 결과 리턴값
   wADOQuery: TADOQuery;
   wRc: Integer;
begin
   Result := 0;
   wRc := 0;

   o_funds_knd_cd := i_funds_knd_cd;              // 자금종류코드
   o_acct_cd := i_acct_cd;                        // 계정과목 코드
   o_svg_cd := i_svg_cd;                          // 예금종목 코드
   o_bnk_cd := i_bnk_cd;                          // 금융기관 코드
   o_seqno := i_seqno;                            // 계좌관리일련번호
   o_accno := i_accno;                            // 계좌번호
   o_reg_usr := i_reg_usr;                        // 등록자
   o_cont_dte := i_cont_dte;                      // 계약일자

   if (i_ija_cls_cd = NULL) or (i_ija_cls_cd = '') then
      o_ija_cls_cd := ''
   else
      o_ija_cls_cd := i_ija_cls_cd;               // 이자지급구분코드
   if (i_seqno = NULL) or (i_seqno = '') then
      o_seqno := ''
   else
   begin
      o_seqno := i_seqno;                         // 계좌관리일련번호
      // 추가 JJY
      o_seq_no := i_seqno;                        // 계좌관리일련번호
   end;

   if (i_yr_rat = NULL) or (i_yr_rat = '') then
      o_yr_rat := '0'
   else
      o_yr_rat := i_yr_rat;                       // 연이자율
   if (i_cotax_rat = NULL) or (i_cotax_rat = '') then
      o_cotax_rat := '0'
   else
      o_cotax_rat := i_cotax_rat;                 // 법인세율
   if (i_edte = NULL) or (i_edte = '') then
      o_edte := ''
   else
      o_edte := i_edte;                           // 만기일자
   if (i_close_dte = NULL) or (i_close_dte = '') then
      o_close_dte := ''
   else
      o_close_dte := i_close_dte;                 // 해지일자
   if (i_cont_mony = NULL) or (i_cont_mony = '') then
      o_cont_mony := '0'
   else
      o_cont_mony := i_cont_mony;                 // 계약금액
   if (i_sv_remainder = NULL) or (i_sv_remainder = '') then
      o_sv_remainder := '0'
   else
      o_sv_remainder := i_sv_remainder;           // 예치원금잔액
   if (i_py_dte = NULL) or (i_py_dte = '') then
      o_py_dte := ''
   else
      o_py_dte := i_py_dte;                       // 납입일자
   if (i_month_py = NULL) or (i_month_py = '') then
      o_month_py := '0'
   else
      o_month_py := i_month_py;                   // 월 납입액
   if (i_ija_acq_dte = NULL) or (i_ija_acq_dte = '') then
      o_ija_acq_dte := ''
   else
      o_ija_acq_dte := i_ija_acq_dte;             // 이자수령일자
   if (i_term_cls_cd = NULL) or (i_term_cls_cd = '') then
      o_term_cls_cd := ''
   else
      o_term_cls_cd := i_term_cls_cd;             // 기간구분코드
   if (i_t_py_cnt = NULL) or (i_t_py_cnt = '') then
      o_t_py_cnt := '0'
   else
      o_t_py_cnt := i_t_py_cnt;                   // 총납입횟수
   if (i_comments = NULL) or (i_comments = '') then
      o_comments := ''
   else
      o_comments := i_comments;                   // 적요
   if (i_updt_dte = NULL) or (i_updt_dte = '') then
      o_updt_dte := ''
   else
      o_updt_dte := i_updt_dte;                   // 연이자율 변경일자
   if (i_hospi = NULL) or (i_hospi = '') then
      o_hospi := '1'
   else
      o_hospi := i_hospi;                         // 사업장구분

   // ADOQuery Create
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;
   // Transaction을 전체적으로 설정..JJY
   wRc := begin_work(wADOQuery);

   with wADOQuery do
   begin
      if (i_state = 'DEL') then
      begin
         wRet := deleteGCMSVMBT();

         if wRet = 0 then
         begin
            wRc := rollback_work(wADOQuery);
            wADOQuery.Destroy;
            Exit;
         end;
      end
      else
         if (i_state = 'SAVE') then
      begin
         // 예금기본정보 신규/수정
         Close;
         Sql.Clear;
         SQL.Text := 'select REGDTE , REG_USR                              '
            + '  from GCMSVMBT                                      '
            + ' where FUNDS_KND_CD = rtrim(''' + o_funds_knd_cd + ''') '
            + '   and SVG_CD       = rtrim(''' + o_svg_cd + ''') '
            + '   and BNK_CD       = rtrim(''' + o_bnk_cd + ''') '
            + '   and SEQNO        = rtrim(''' + o_seqno + ''') '
            + '   and ACCNO        = rtrim(''' + o_accno + ''') ';
         Open;
         regdte := FieldByName('REGDTE').AsString;
         regusr := FieldByName('REG_USR').AsString;

         if RecordCount > 0 then
         begin
            // 현재 예금정보 에 대하여 UPDATE하기
            try
               Close;
               Sql.Clear;
               SQL.Text := ' update GCMSVMBT '
                  + '    set UPDT_DTETM   = GETDATE()                          ' // 수정일시 (현재시간)
               + '      , UPDTPS       = rtrim(''' + o_reg_usr + ''')  ' // 수정자
               + '      , CONT_DTE     = rtrim(''' + o_cont_dte + ''')  ' // 계약일자
               + '      , EDTE         = rtrim(''' + o_edte + ''')  ' // 만기일자
               + '      , ACCT_CD      = rtrim(''' + o_acct_cd + ''')  ' // 계정코드
               + '      , CLOSE_DTE    = rtrim(''' + o_close_dte + ''')  ' // 해지일자
               + '      , IJA_CLS_CD   = rtrim(''' + o_ija_cls_cd + ''')  ' // 이자지급구분코드
               + '      , YR_RAT       = ' + o_yr_rat // 연이자율
               + '      , COTAX_RAT    = ' + o_cotax_rat // 법인세율
               + '      , CONT_MONY    = ' + o_cont_mony // 계약금액
               + '      , SV_REMAINDER = ' + o_sv_remainder // 예치원금잔액
               + '      , PY_DTE       = rtrim(''' + o_py_dte + ''')  ' // 납입일자
               + '      , MONTH_PY     = ' + o_month_py // 월 납입액
               + '      , IJA_ACQ_DTE  = rtrim(''' + o_ija_acq_dte + ''')  ' // 이자수령일자
               + '      , TERM_CLS_CD  = rtrim(''' + o_term_cls_cd + ''')  ' // 기간구분코드
               + '      , T_PY_CNT     = ' + o_t_py_cnt // 총납입횟수
               + '      , COMMENTS     = rtrim(''' + o_comments + ''')  ' // 적요
               + '      , HOSPI        = rtrim(''' + o_hospi + ''')  ' // 사업장 구분
               + ' where  FUNDS_KND_CD = rtrim(''' + o_funds_knd_cd + ''')  '
                  + '   and  SVG_CD       = rtrim(''' + o_svg_cd + ''')  '
                  + '   and  BNK_CD       = rtrim(''' + o_bnk_cd + ''')  '
                  + '   and  SEQNO        = rtrim(''' + o_seqno + ''')  '
                  + '   and  ACCNO        = rtrim(''' + o_accno + ''')  ';
               ExecSql;
            except
               on E: Exception do
               begin
                  wRc := rollback_work(wADOQuery);
                  wADOQuery.Destroy;
                  MessageDlgTimer('예금정보 수정 오류가 발생했습니다..' + #13#10 + '[' + E.Message + ']');
                  Exit;
               end;
            end;
         end
         else
         begin
            if (o_seqno = '') then
            begin
               // 사용자가 입력하지 않으면 키값의 자동증가값 넣어줌
               Close;
               Sql.Clear;
               SQL.Text := 'select ISNULL(MAX(SEQ_NO),0) '
                  + '  from GCMSVMBT '
                  + ' where FUNDS_KND_CD = rtrim(''' + o_funds_knd_cd + ''') '
                  + '   and SVG_CD       = rtrim(''' + o_svg_cd + ''') '
                  + '   and BNK_CD       = rtrim(''' + o_bnk_cd + ''') ';
               Open;
               o_seqno := Format('%5.5d', [StrToInt(Fields[0].AsString) + 1]);
               o_seq_no := IntToStr(StrToInt(Fields[0].AsString) + 1);
            end;

            try
               Close;
               Sql.Clear;
               SQL.Text := 'insert into GCMSVMBT '
                  + ' (   FUNDS_KND_CD    '
                  + '   , ACCT_CD         '
                  + '   , SVG_CD          '
                  + '   , BNK_CD          '
                  + '   , SEQNO           '
                  + '   , ACCNO           '
                  + '   , REGDTE          '
                  + '   , REG_USR         '
                  + '   , UPDT_DTETM      '
                  + '   , UPDTPS          '
                  + '   , CONT_DTE        '
                  + '   , EDTE            '
                  + '   , CLOSE_DTE       '
                  + '   , IJA_CLS_CD      '
                  + '   , YR_RAT          '
                  + '   , COTAX_RAT       '
                  + '   , CONT_MONY       '
                  + '   , SV_REMAINDER    '
                  + '   , PY_DTE          '
                  + '   , MONTH_PY        '
                  + '   , IJA_ACQ_DTE     '
                  + '   , TERM_CLS_CD     '
                  + '   , T_PY_CNT        '
                  + '   , COMMENTS        '
                  + '   , HOSPI           '
                  + '   , SEQ_NO       )  '
                  + '  values             '
                  + ' (   rtrim(''' + o_funds_knd_cd + ''') ' // 자금종류코드
               + '   , rtrim(''' + o_acct_cd + ''') ' // 계정과목 코드
               + '   , rtrim(''' + o_svg_cd + ''') ' // 예금종목 코드
               + '   , rtrim(''' + o_bnk_cd + ''') ' // 금융기관 코드
               + '   , rtrim(''' + o_seqno + ''') ' // 계좌일련번호
               + '   , rtrim(''' + o_accno + ''') ' // 계좌번호
               + '   , ISNULL(rtrim(''' + regdte + '''), ''' + gSysDate + ''') ' // 등록일자
               + '   , rtrim(''' + regusr + ''') ' // 등록자
               + '   ,  GETDATE()   '             // 수정일시 (현재시간)
               + '   , rtrim(''' + o_reg_usr + ''') ' // 수정자
               + '   , rtrim(''' + o_cont_dte + ''') ' // 계약일자
               + '   , rtrim(''' + o_edte + ''') ' // 만기일자
               + '   , rtrim(''' + o_close_dte + ''') ' // 해지일자
               + '   , rtrim(''' + o_ija_cls_cd + ''') ' // 이자지급구분코드
               + '   , ' + o_yr_rat               // 연이자율
               + '   , ' + o_cotax_rat            // 법인세율
               + '   , ' + o_cont_mony            // 계약금액
               + '   , ' + o_sv_remainder         // 예치원금잔액
               + '   , rtrim(''' + o_py_dte + ''') ' // 납입일자
               + '   , ' + o_month_py             // 월 납입액
               + '   , rtrim(''' + o_ija_acq_dte + ''') ' // 이자수령일자
               + '   , rtrim(''' + o_term_cls_cd + ''') ' // 기간구분코드
               + '   , ' + o_t_py_cnt             // 총납입횟수
               + '   , rtrim(''' + o_comments + ''') ' // 적요
               + '   , rtrim(''' + o_hospi + ''') ' // 사업장구분
               + '   , ' + o_seq_no + ' ) ';

               ExecSql;
            except
               on E: Exception do
               begin
                  wRc := rollback_work(wADOQuery);
                  wADOQuery.Destroy;
                  MessageDlgTimer('예금정보 입력중 오류가 발생했습니다...' + #13#10 + '[' + E.Message + ']');
                  Exit;
               end;
            end;
         end;

         // 변경이율관리대장 수정
         wRet := saveGCMNIJAT();
         if wRet = 0 then
         begin
            wRc := rollback_work(wADOQuery);
            wADOQuery.Destroy;
            Exit;
         end;
      end;                                        // SAVE
   end;                                           // with

   wRc := commit_work(wADOQuery);
   wADOQuery.Destroy;
   Result := 1;
end;

// 현재 입력된 이자율 or 적용일이 변경되었을 경우 insert나 update  처리

function saveGCMNIJAT(): Integer;
var
   // 가장 최근의 수정후 이자율, 수정일
   updtdte: string;
   newrat: Double;
   wADOQuery: TADOQuery;
begin
   Result := 0;
   updtdte := '';

   // ADOQuery Create
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;

   with wADOQuery do
   begin
      Close;
      Sql.Clear;
      SQL.Text := 'select /*+ index_desc (GCMNIJAT pk_GCMNIJAT) */        '
         + ' ISNULL(NEW_RAT, 0.0) NEW_RAT, UPDT_DTE                '
         + '  from GCMNIJAT                                        '
         + ' where FUNDS_KND_CD = rtrim(''' + o_funds_knd_cd + ''') '
         + '   and SVG_CD       = rtrim(''' + o_svg_cd + ''') '
         + '   and BNK_CD       = rtrim(''' + o_bnk_cd + ''') '
         + '   and SEQNO        = rtrim(''' + o_seqno + ''') '
         + ' order by UPDT_DTE DESC                                ';
      Open;
      // 한건만 처리
      First;
      newrat := Fields[0].AsFloat;
      updtdte := Fields[1].AsString;

      if RecordCount = 0 then
      begin
         newrat := 0.0;
         updtdte := '';
      end;
      Close;

      // 이자율 변경시
      if newrat <> StrToFloat(o_yr_rat) then
      begin
         // 적용일 변경시
         if (updtdte <> o_updt_dte) then
         begin
            try
               Close;
               Sql.Clear;
               SQL.Text := 'insert into GCMNIJAT  '
                  + ' (  FUNDS_KND_CD      '
                  + '  , SVG_CD            '
                  + '  , BNK_CD            '
                  + '  , SEQNO             '
                  + '  , UPDT_DTE          '
                  + '  , UPDTPS            '
                  + '  , OLD_RAT           '
                  + '  , NEW_RAT      )    '
                  + '  values              '
                  + '(  rtrim(''' + o_funds_knd_cd + ''') '
                  + ' , rtrim(''' + o_svg_cd + ''') '
                  + ' , rtrim(''' + o_bnk_cd + ''') '
                  + ' , rtrim(''' + o_seqno + ''') '
                  + ' , rtrim(''' + o_updt_dte + ''') '
                  + ' , rtrim(''' + o_reg_usr + ''') '
                  + ' , CASE ' + FloatToStr(newrat) + ' WHEN 0.0 THEN null ELSE ' + FloatToStr(newrat) + ' END '
                  + ' , ' + o_yr_rat + ')';

               ExecSql;
            except
               on E: Exception do
               begin
                  wADOQuery.Destroy;
                  MessageDlgTimer('이자율정보 입력 중 오류가 발생했습니다...' + #13#10 + '[' + E.Message + ']');
                  Exit;
               end;
            end;
         end
            // 적용일 동일할 경우
         else
         begin
            try
               Close;
               Sql.Clear;
               SQL.Text := 'update GCMNIJAT '
                  + '   set OLD_RAT = CASE ' + FloatToStr(newrat) + ' WHEN 0 THEN null ELSE ' + FloatToStr(newrat) + ' END '
                  + '     , NEW_RAT = ' + o_yr_rat
                  + '     , UPDTPS  = rtrim(''' + o_reg_usr + ''')           '
                  + ' where FUNDS_KND_CD = rtrim(''' + o_funds_knd_cd + ''') '
                  + '   and SVG_CD       = rtrim(''' + o_svg_cd + ''') '
                  + '   and BNK_CD       = rtrim(''' + o_bnk_cd + ''') '
                  + '   and SEQNO        = rtrim(''' + o_seqno + ''') '
                  + '   and UPDT_DTE     = rtrim(''' + o_updt_dte + ''') ';
               ExecSql;
            except
               on E: Exception do
               begin
                  wADOQuery.Destroy;
                  MessageDlgTimer('이자율정보 수정 중 오류가 발생했습니다...' + #13#10 + '[' + E.Message + ']');
                  Exit;
               end;
            end;
         end;
      end;
   end;                                           // with

   wADOQuery.Destroy;
   Result := 1;
end;

// 예금계좌 삭제, 예금이율정보 삭제

function deleteGCMSVMBT(): Integer;
var
   wADOQuery: TADOQuery;
begin
   Result := 0;

   // ADOQuery Create
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;

   with wADOQuery do
   begin
      try
         // 이자률변동 정보 삭제
         Close;
         Sql.Clear;
         SQL.Text := ' delete from GCMNIJAT '
            + '  where FUNDS_KND_CD = rtrim(''' + o_funds_knd_cd + ''') '
            + '    and SVG_CD       = rtrim(''' + o_svg_cd + ''') '
            + '    and BNK_CD       = rtrim(''' + o_bnk_cd + ''') '
            + '    and SEQNO        = rtrim(''' + o_seqno + ''') ';
         ExecSql;
      except
         on E: Exception do
         begin
            wADOQuery.Destroy;
            MessageDlgTimer('이자율정보 삭제 중 오류가 발생했습니다...' + #13#10 + '[' + E.Message + ']');
            Exit;
         end;
      end;

      // 예금기본정보 삭제
      try
         Close;
         Sql.Clear;
         SQL.Text := ' delete from GCMSVMBT '
            + '  where SVG_CD = rtrim(''' + o_svg_cd + ''') '
            + '    and BNK_CD = rtrim(''' + o_bnk_cd + ''') '
            + '    and SEQNO  = rtrim(''' + o_seqno + ''') ';

         ExecSql;
      except
         on E: Exception do
         begin
            wADOQuery.Destroy;
            MessageDlgTimer('예금기본정보 삭제 중 오류가 발생했습니다...' + #13#10 + '[' + E.Message + ']');
            Exit;
         end;
      end;
   end;

   wADOQuery.Destroy;
   Result := 1;
end;

// 예금기본정보 해지일자만 update, 미수이자계상분 유효여부 N으로 설정

function gca_p_updGCMSVMBT(iclose_dte: string;
   iuserid: string;
   ifunds_knd_cd: string;
   isvg_cd: string;
   ibnk_cd: string;
   iseqno: string): Integer;
var
   wADOQuery: TADOQuery;
   wRc: Integer;
begin
   Result := 0;
   wRc := 0;

   // ADOQuery Create
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;

   // Transaction을 전체적으로 설정..JJY
   wRc := begin_work(wADOQuery);

   with wADOQuery do
   begin
      try
         Close;
         Sql.Clear;
         SQL.Text := 'update GCMSVMBT                                    '
            + '   set CLOSE_DTE     = rtrim(''' + iclose_dte + ''') '
            + '     , UPDT_DTETM    = GETDATE()                   '
            + '     , UPDTPS        = rtrim(''' + iuserid + ''') '
            + ' where FUNDS_KND_CD  = ''' + ifunds_knd_cd + '''   '
            + '   and SVG_CD        = ''' + isvg_cd + '''   '
            + '   and BNK_CD        = ''' + ibnk_cd + '''   '
            + '   and SEQNO         = ''' + iseqno + '''   ';
         ExecSql;
      except
         on E: Exception do
         begin
            wADOQuery.Destroy;
            wRc := rollback_work(wADOQuery);
            MessageDlgTimer('기본정보해지일자 설정시 오류가 발생했습니다...' + #13#10 + '[' + E.Message + ']');
            Exit;
         end;
      end;

      try
         Close;
         Sql.Clear;
         SQL.Text := 'update GCMSVTMT '
            + '   set VALID         = CASE ''' + iclose_dte + ''' WHEN '' '' THEN null ELSE ''N'' END '
            + ' where FUNDS_KND_CD  = ''' + ifunds_knd_cd + ''''
            + '   and SVG_CD        = ''' + isvg_cd + ''''
            + '   and BNK_CD        = ''' + ibnk_cd + ''''
            + '   and SEQNO         = ''' + iseqno + ''''
            + '   and SVG_TRS_CD    = ''8''                    '
            + '   and FIS_DTE      <= ''' + iclose_dte + ''''
            + '   and FIS_DTE       >  ( select ISNULL(MAX(FIS_DTE), ''0'')               '
            + '                            from GCMSVTMT                                  '
            + '                           where SVG_TRS_CD   = ''7''                      '
            + '                             and FUNDS_KND_CD = ''' + ifunds_knd_cd + '''  '
            + '                             and SVG_CD       = ''' + isvg_cd + '''  '
            + '                             and BNK_CD       = ''' + ibnk_cd + '''  '
            + '                             and SEQNO        = ''' + iseqno + '''  '
            + '                             and FIS_DTE     <  ''' + iclose_dte + ''') ';
         ExecSql;
      except
         on E: Exception do
         begin
            wADOQuery.Destroy;
            wRc := rollback_work(wADOQuery);
            MessageDlgTimer('미수이자 계상유효여부 수정시 오류가 발생했습니다...' + #13#10 + '[' + E.Message + ']');
            Exit;
         end;
      end;
   end;

   wRc := commit_work(wADOQuery);
   wADOQuery.Destroy;
   Result := 1;
end;

// 수입이자 명세서 출력을 위하여 자료 Select(결의일자별)

function gca_p_selGCMSVTMT1(i_from_dte: string;
   i_to_dte: string;
   i_hospi: string;
   var hospi: Variant;
   var fis_dte: Variant;
   var funds_knd_nm: Variant;
   var svg_nm: Variant;
   var bnk_nm: Variant;
   var accno: Variant;
   var remainder: Variant;
   var ija_rat: Variant;
   var from_dte: Variant;
   var to_dte: Variant;
   var tot_ija: Variant;
   var cotax: Variant;
   var ija_amt: Variant;
   var misu_ija: Variant): Integer;
var
   rowcnt, i: Integer;
   itotamt: Double;
   c_from_dte: string;                            // 기간-From
   c_to_dte: string;                              // 기간-To
   c_hospi: string;                               // 사업장코드
   wADOQuery: TADOQuery;
   wRc: Integer;
   funds_knd_cd: Variant;
   svg_cd: Variant;
   bnk_cd: Variant;
   seqno: Variant;
const
   MAXROWS = 500;
begin
   hospi := VarArrayCreate([0, MAXROWS], VarOleStr);
   fis_dte := VarArrayCreate([0, MAXROWS], VarOleStr);
   funds_knd_nm := VarArrayCreate([0, MAXROWS], VarOleStr);
   svg_nm := VarArrayCreate([0, MAXROWS], VarOleStr);
   bnk_nm := VarArrayCreate([0, MAXROWS], VarOleStr);
   accno := VarArrayCreate([0, MAXROWS], VarOleStr);
   remainder := VarArrayCreate([0, MAXROWS], VarOleStr);
   ija_rat := VarArrayCreate([0, MAXROWS], VarOleStr);
   from_dte := VarArrayCreate([0, MAXROWS], VarOleStr);
   to_dte := VarArrayCreate([0, MAXROWS], VarOleStr);
   tot_ija := VarArrayCreate([0, MAXROWS], VarOleStr);
   cotax := VarArrayCreate([0, MAXROWS], VarOleStr);
   ija_amt := VarArrayCreate([0, MAXROWS], VarOleStr);
   misu_ija := VarArrayCreate([0, MAXROWS], VarOleStr);
   // code
   funds_knd_cd := VarArrayCreate([0, MAXROWS], VarOleStr);
   svg_cd := VarArrayCreate([0, MAXROWS], VarOleStr);
   bnk_cd := VarArrayCreate([0, MAXROWS], VarOleStr);
   seqno := VarArrayCreate([0, MAXROWS], VarOleStr);

   Result := 0;
   wRc := 0;
   i := 0;

   c_from_dte := i_from_dte;                      // 기간-From
   c_to_dte := i_to_dte;                          // 기간-To
   if (i_hospi = NULL) or (i_hospi = '') then
      c_hospi := ''
   else
      c_hospi := i_hospi;                         // 사업장구분

   try
      // ADOQuery Create
      wADOQuery := TADOQuery.Create(Application);
      wADOQuery.Connection := GCCmnDMS.ADOConnection1;

      with wADOQuery do
      begin
         // 계좌에대한 기본사항, 일자별 수입이자. 미수이자, 법인세을 구함.
         Close;
         Sql.Clear;
         SQL.TEXT := 'SELECT A.HOSPI                     HOSPI,          '
            + '       A.FIS_DTE                   FIS_DTE,        '
            + '       A.FUNDS_KND_CD              FUNDS_KND_CD,   '
            + '       D.CODNAME                   FUNDS_KND_NM,   '
            + '       A.ACCT_CD                   ACCT_CD,        '
            + '       A.SVG_CD                    SVG_CD,         '
            + '       E.CODNAME                   SVG_NM,         '
            + '       A.BNK_CD                    BNK_CD,         '
            + '       F.CODNAME                   BNK_NM,         '
            + '       A.SEQNO                     SEQNO,          '
            + '       A.ACCNO                     ACCNO,          '
            + '       ISNULL(SUM(A.IJA_AMT) ,0)  IJA_AMT,         '
            + '       ISNULL(SUM(A.MISU_IJA),0)  MISU_IJA,        '
            + '       ISNULL(SUM(A.COTAX),0)     COTAX            '
            + '       FROM CCCODEST  D, CCCODEST E, CCCODEST F,   '
            + '           (                                       '
            + '             SELECT B.HOSPI         HOSPI,         '
            + '                    A.FIS_DTE       FIS_DTE,       '
            + '                    A.FUNDS_KND_CD  FUNDS_KND_CD,  '
            + '                    A.SVG_CD        SVG_CD,        '
            + '                    A.BNK_CD        BNK_CD,        '
            + '                    A.SEQNO         SEQNO,         '
            + '                    B.ACCNO         ACCNO,         '
            + '                    B.ACCT_CD       ACCT_CD,       '
            + '                    CASE A.OCC_ACCT_CD WHEN ''11181''  THEN ISNULL(A.D_MONY,0) ELSE 0 END  MISU_IJA, '
            + '                    CASE A.OCC_ACCT_CD WHEN ''61130''  THEN ISNULL(A.C_MONY,0) ELSE 0 END  IJA_AMT,  '
            + '                    CASE A.OCC_ACCT_CD WHEN ''11221''  THEN ISNULL(A.D_MONY,0) ELSE 0 END  COTAX     '
            + '               FROM GCMSVTMT A, GCMSVMBT B         '
            + '              WHERE B.FUNDS_KND_CD = A.FUNDS_KND_CD'
            + '                AND B.SVG_CD       = A.SVG_CD      '
            + '                AND B.BNK_CD       = A.BNK_CD      '
            + '                AND B.SEQNO        = A.SEQNO       '
            + '                AND B.HOSPI LIKE rtrim(''' + c_hospi + ''') + ''%''        '
            + '                AND A.OCC_ACCT_CD IN (''61130'', ''11181'', ''11221'') '
            + '                AND A.SVG_TRS_CD  IN (''5'',''6'',''7'',''8'',''9'',''12'')  '
            + '                AND A.FIS_DTE  BETWEEN ''' + c_from_dte + ''' AND ''' + c_to_dte + ''' '
            + '            )  A                                   '
            + '       WHERE D.CCD      =  A.FUNDS_KND_CD          '
            + '         AND D.CODEGUBN = ''106''                  '
            + '         AND E.CCD      = A.SVG_CD                 '
            + '         AND E.CODEGUBN = ''108''                  '
            + '         AND F.CCD      = A.BNK_CD                 '
            + '         AND F.CODEGUBN = ''107''                  '
            + '       GROUP BY A.FIS_DTE, A.HOSPI,   A.FUNDS_KND_CD, D.CODNAME, '
            + '                A.SVG_CD,  E.CODNAME, A.BNK_CD,       F.CODNAME, '
            + '                A.SEQNO ,  A.ACCNO,   A.ACCT_CD                  '
            + '       ORDER BY FIS_DTE, ACCNO                                   ';
         Open;
         while not eof do
         begin
            hospi[i] := FieldByName('HOSPI').AsString;
            fis_dte[i] := FieldByName('FIS_DTE').AsString;
            funds_knd_nm[i] := FieldByName('FUNDS_KND_NM').AsString;
            funds_knd_cd[i] := FieldByName('FUNDS_KND_CD').AsString;
            svg_nm[i] := FieldByName('SVG_NM').AsString;
            svg_cd[i] := FieldByName('SVG_CD').AsString;
            bnk_cd[i] := FieldByName('BNK_CD').AsString;
            bnk_nm[i] := FieldByName('BNK_NM').AsString;
            accno[i] := FieldByName('ACCNO').AsString;
            seqno[i] := FieldByName('SEQNO').AsString;
            ija_amt[i] := FieldByName('IJA_AMT').AsString;
            misu_ija[i] := FieldByName('MISU_IJA').AsString;
            cotax[i] := FieldByName('COTAX').AsString;

            Inc(i);
            Next;
         end;

         // RecordCount
         rowcnt := RecordCount;

         for i := 0 to rowcnt - 1 do
         begin
            // 연이자율 구하기 (이자율변동내역에서 해당기간의 이자구해오기)
            Close;
            Sql.Clear;
            SQL.Text := 'select NEW_RAT      '
               + '  from GCMNIJAT     '
               + ' where FUNDS_KND_CD = ''' + funds_knd_cd[i] + ''''
               + '   and SVG_CD       = ''' + svg_cd[i] + ''''
               + '   and BNK_CD       = ''' + bnk_cd[i] + ''''
               + '   and SEQNO        = ''' + seqno[i] + ''''
               + '   and UPDT_DTE    <= ''' + fis_dte[i] + ''''
               + ' order by UPDT_DTE  ';
            Open;
            ija_rat[i] := FormatFloat('###.##', Fields[0].AsFloat);
            if RecordCount = 0 then
               ija_rat[i] := '0';

            // 이자계산 시작일자 -
            // 해당수입일자 발생 직전 수입일자 발생일과 계좌계약일 중 큰 날짜를 구함..
            Close;
            Sql.Clear;
            SQL.Text := 'select CASE SIGN(CONVERT(NUMERIC, ISNULL(IJA_DTE,''0''))-CONVERT(NUMERIC, C.CONT_DTE)) WHEN 1 THEN ISNULL(IJA_DTE,''0'') ELSE C.CONT_DTE END from_dte '
               + '  FROM GCMSVTMT A, GCMSVMBT C,                             '
               + '      (  SELECT FUNDS_KND_CD,SVG_CD,BNK_CD,SEQNO, CONVERT(VARCHAR(8), DATEADD(DD, 1, CONVERT(DATE, MAX(FIS_DTE))), 112) IJA_DTE '
               + '           FROM GCMSVTMT                                   '
               + '          WHERE SVG_TRS_CD IN (''5'', ''6'')               '
               + '            AND FIS_DTE      < ''' + fis_dte[i] + '''  '
               + '            AND FUNDS_KND_CD = ''' + funds_knd_cd[i] + '''  '
               + '            AND SVG_CD       = ''' + svg_cd[i] + '''  '
               + '            AND BNK_CD       = ''' + bnk_cd[i] + '''  '
               + '            AND SEQNO        = ''' + seqno[i] + '''  '
               + '          GROUP BY FUNDS_KND_CD,SVG_CD,BNK_CD,SEQNO ) B    '
               + ' WHERE B.FUNDS_KND_CD =* A.FUNDS_KND_CD                    '
               + '   AND B.SVG_CD       =* A.SVG_CD                          '
               + '   AND B.BNK_CD       =* A.BNK_CD                          '
               + '   AND B.SEQNO        =* A.SEQNO                           '
               + '   AND C.FUNDS_KND_CD = A.FUNDS_KND_CD                     '
               + '   AND C.SVG_CD       = A.SVG_CD                           '
               + '   AND C.BNK_CD       = A.BNK_CD                           '
               + '   AND C.SEQNO        = A.SEQNO                            '
               + '   AND A.FUNDS_KND_CD = ''' + funds_knd_cd[i] + '''         '
               + '   AND A.SVG_CD       = ''' + svg_cd[i] + '''         '
               + '   AND A.BNK_CD       = ''' + bnk_cd[i] + '''         '
               + '   AND A.SEQNO        = ''' + seqno[i] + '''         ';
            Open;
            from_dte[i] := Fields[0].AsString;
            to_dte[i] := fis_dte[i];

            // 예치원금 구하기 - 해지금액이 없으면 오늘,해당전표 이전모든 거래에 대한 합계 금액
            Close;
            Sql.Clear;
            SQL.Text := 'SELECT (TOT_DSUM- TOT_CSUM) TOTAMT                                     '
               + '  FROM GCMSVDYT                                                        '
               + ' WHERE ( FUNDS_KND_CD + SVG_CD + BNK_CD + SEQNO + FIS_DTE )            '
               + '    IN ( SELECT FUNDS_KND_CD + SVG_CD + BNK_CD + SEQNO + MAX(FIS_DTE)  '
               + '           FROM GCMSVDYT                                               '
               + '          WHERE FIS_DTE     <= ''' + fis_dte[i] + '''              '
               + '            AND FUNDS_KND_CD = ''' + funds_knd_cd[i] + '''              '
               + '            AND SVG_CD       = ''' + svg_cd[i] + '''              '
               + '            AND BNK_CD       = ''' + bnk_cd[i] + '''              '
               + '            AND SEQNO        = ''' + seqno[i] + '''              '
               + '          GROUP BY FUNDS_KND_CD,SVG_CD,BNK_CD,SEQNO )                  ';
            Open;
            remainder[i] := Fields[0].AsString;
            if RecordCount = 0 then
               remainder[i] := '0';

            // 예치원금이 없으면 해지시 원금인출금액 구하기
            if (remainder[i] = '0') then
            begin
               Close;
               Sql.Clear;
               SQL.Text := 'select GET_MONY                                      '
                  + '  from GCMSVEXT                                      '
                  + ' where FIS_DTE     <= ''' + fis_dte[i] + '''    '
                  + '   and FUNDS_KND_CD = ''' + funds_knd_cd[i] + '''    '
                  + '   and SVG_CD       = ''' + svg_cd[i] + '''    '
                  + '   and BNK_CD       = ''' + bnk_cd[i] + '''    '
                  + '   and SEQNO        = ''' + seqno[i] + '''    ';
               Open;
               remainder[i] := Fields[0].AsString;
               if RecordCount = 0 then
                  remainder[i] := '0';
            end;

            // 총수입이자 = 수입이자발생액 + 미수이자액
            itotamt := StrToFloat(ija_amt[i]) + StrToFloat(misu_ija[i]);
            tot_ija[i] := itotamt;
         end;                                     // end-for
      end;                                        // with

      // 조회건수를 넘긴다..
      Result := rowcnt;
   except
      Result := -1;
   end;
end;

// 예금미수이자관리 테이블 Insert/update

function gca_p_saveGCMSVMMT(cnt: string;
   i_fis_dte: Variant;
   i_funds_knd_cd: Variant;
   i_svg_cd: Variant;
   i_bnk_cd: Variant;
   i_seqno: Variant;
   i_sdte: Variant;
   i_edte: Variant;
   i_days: Variant;
   i_yr_rat: Variant;
   i_sv_remainder: Variant;
   i_pre_misu: Variant;
   i_misu_ija: Variant;
   i_calc_ija: Variant): Integer;
var
   wADOQuery: TADOQuery;
   wRc: Integer;
   iLp, irows: Integer;
begin
   Result := 0;
   wRc := 0;

   // ADOQuery Create
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;
   begin_work(wADOQuery);

   irows := StrToInt(cnt);

   for iLp := 0 to irows - 1 do
   begin
      // 일수
      if (i_days[iLp] = NULL) or (i_days[iLp] = '') then
         i_days[iLp] := '0';
      // 연이자율
      if (i_yr_rat[iLp] = NULL) or (i_yr_rat[iLp] = '') then
         i_yr_rat[iLp] := '0';
      // 기간-FROM
      if (i_sdte[iLp] = NULL) or (i_sdte[iLp] = '') then
         i_sdte[iLp] := '';
      // 기간-TO
      if (i_edte[iLp] = NULL) or (i_edte[iLp] = '') then
         i_edte[iLp] := '';
      // 예치원금잔액
      if (i_sv_remainder[iLp] = NULL) or (i_sv_remainder[iLp] = '') then
         i_sv_remainder[iLp] := '0';
      // 전월말 미수이자 누계
      if (i_pre_misu[iLp] = NULL) or (i_pre_misu[iLp] = '') then
         i_pre_misu[iLp] := '0';
      // 미수이자
      if (i_misu_ija[iLp] = NULL) or (i_misu_ija[iLp] = '') then
         i_misu_ija[iLp] := '0';
      // 자동계산된 미수이자(수정전)
      if (i_calc_ija[iLp] = NULL) or (i_calc_ija[iLp] = '') then
         i_calc_ija[iLp] := '0';

      // 재 등록을 위해 기존 자료 삭제  (동일한 From-To에 대한 내용들) 전표번호 없는 것들 other3 is null
      with wADOQuery do
      begin
         try
            Close;
            Sql.Clear;
            SQL.Text := 'delete from GCMSVMMT                                 '
               + ' where FUNDS_KND_CD = ''' + i_funds_knd_cd[iLp] + ''''
               + '   and SVG_CD       = ''' + i_svg_cd[iLp] + ''''
               + '   and BNK_CD       = ''' + i_bnk_cd[iLp] + ''''
               + '   and SEQNO        = ''' + i_seqno[iLp] + ''''
               + '   and SDTE        >= ''' + i_sdte[iLp] + ''''
               + '   and EDTE        <= ''' + i_edte[iLp] + ''''
               + '   and OTHER3      IS NULL                           ';
            ExecSql;
         except
            on E: Exception do
            begin
               wADOQuery.Destroy;
               wRc := rollback_work(wADOQuery);
               MessageDlgTimer('재등록위해 기존자료 삭제시 오류발생했습니다...' + #13#10 + '[' + E.Message + ']');
               Exit;
            end;
         end;

         try
            Close;
            Sql.Clear;
            SQL.Text := ' INSERT INTO GCMSVMMT                    '
               + ' (  FUNDS_KND_CD                         '
               + ' ,  SVG_CD                               '
               + ' ,  BNK_CD                               '
               + ' ,  SEQNO                                '
               + ' ,  FIS_DTE                              '
               + ' ,  SDTE                                 '
               + ' ,  EDTE                                 '
               + ' ,  DAYS                                 '
               + ' ,  YR_RAT                               '
               + ' ,  SV_REMAINDER                         '
               + ' ,  MISU_IJA                             '
               + ' ,  OTHER1                               '
               + ' ,  OTHER2       )                       '
               + '  VALUES                                 '
               + ' (  rtrim(''' + i_funds_knd_cd[iLp] + ''')'
               + ' ,  rtrim(''' + i_svg_cd[iLp] + ''')'
               + ' ,  rtrim(''' + i_bnk_cd[iLp] + ''')'
               + ' ,  rtrim(''' + i_seqno[iLp] + ''')'
               + ' ,  rtrim(''' + i_fis_dte[iLp] + ''')'
               + ' ,  rtrim(''' + i_sdte[iLp] + ''')'
               + ' ,  rtrim(''' + i_edte[iLp] + ''')'
               + ' ,  rtrim(''' + i_days[iLp] + ''')'
               + ' ,  ' + i_yr_rat[iLp]
               + ' ,  ' + i_sv_remainder[iLp]
               + ' ,  ' + i_misu_ija[iLp]
               + ' ,  rtrim(''' + i_pre_misu[iLp] + ''')'
               + ' ,  rtrim(''' + i_calc_ija[iLp] + ''')'
               + '  ) ';

            ExecSql;
         except
            on E: Exception do
            begin
               wADOQuery.Destroy;
               wRc := rollback_work(wADOQuery);
               MessageDlgTimer('미수이자정보 신규등록 오류발생했습니다...' + #13#10 + '[' + E.Message + ']');
               Exit;
            end;
         end;
      end;                                        // with
   end;                                           // for

   wRc := commit_work(wADOQuery);
   wADOQuery.Destroy;
   Result := 1;
end;

end.
