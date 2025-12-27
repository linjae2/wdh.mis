unit gca_p_40;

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

// 고정자산 감가상각 자동대체결의
function gca_p_saveGCFXDRPT(var oslpno: string;
   iuserid: string;
   idept_cd: string;
   ifis_yr: string;
   ifis_month: string;
   ifis_dte: string;
   islpno: string;
   ihospi: string;
   icnt: string;
   iacct_cd: Variant;
   iacct_nm: Variant;
   icost_unt: Variant;
   irplc_mony: Variant): Integer;

// 전표테이블에 신규등록
function insertGCSLIPFT24(ADOQUery: TADOQuery;
   Aacct_cd: string;
   Acd_yn: string;
   Amony: Double;
   isApplyBud: Boolean = True): Integer;

// 고정자산 불용처분내역 자동대체결의
function gca_p_saveGCSDEALT(var oslpno: string;
   iuserid: string;
   idept_cd: string;
   ifis_yr: string;
   ifis_month: string;
   ifis_dte: string;
   islpno: string;
   ihospi: string;
   icnt: string;
   iacct_cd: Variant;
   icost_unt: Variant;
   ititle: Variant;
   ideal_amt: Variant;
   iacq_prc: Variant;
   icurr_dprc: Variant;
   ideal_add: Variant;
   ideal_dis: Variant): Integer;

// 전표테이블에 신규등록
function insertGCSLIPFT25(ADOQuery: TADOQuery;
   Aacct_cd: string;
   Acd_yn: string;
   Amony: Double;
   isApplyBud: Boolean = True): Integer;

// 예산-추정재무재표조회
function gca_p_selGCBGLIST(iyear: string;
   ikbn: string;
   ihospi: string;
   var levl: Variant;
   var acct_cd: Variant;
   var acct_cdnm: Variant;
   var pre_bud: Variant;
   var curr_bud: Variant): Integer;

function calc_listamt(s_curr_yr, s_kbn, s_hospi, s_job_dte: string; Acnt: Integer): Integer;

// 예산전용내역 수정/신규저장
function gca_p_saveGCBGTRDT(RecCnt: string;
   ifis_yr: Variant;
   ifis_month: Variant;
   icost_unt: Variant;
   ibud_cd: Variant;
   iacct_cd: Variant;
   ibud_seqno: Variant;
   iuserID: Variant;
   itrans_dte: Variant;
   itrans_seqno: Variant;
   itrans_mony: Variant;
   itrans_rsn: Variant;
   ito_cost_unt: Variant;
   ito_bud_cd: Variant;
   ito_acct_cd: Variant;
   ito_bud_seqno: Variant;
   iold_cost_unt: Variant;
   iold_bud_cd: Variant;
   iold_acct_cd: Variant;
   iold_bud_seqno: Variant;
   iold_trans_mony: Variant;
   var strSQL: string): Integer;

// 가전표등록
function insertGCPSLPFT26(): Integer;

// 가전표수정
function updateGCPSLPFT26(): Integer;

// 가전표삭제
function gca_p_delGCSLPWNT(ifis_dte: string;
   ihospi: string;
   islpno: string;
   islp_regdte: string): Integer;

// 의료수입결의처리
function gca_p_saveGCSLPWNT02(var oslpno: string;
   ihospi: string;
   iuserid: string;
   idept_cd: string;
   icost_unt: string;
   ifis_dte: string;
   islpno: string;
   iworktype: string;
   icnt: string;
   iaccutype: Variant;
   iacct_cd: Variant;
   iitemtype: Variant;
   icd_yn: Variant;
   iamount: Variant;
   irowno: Variant;
   ititle: Variant): Integer;

// 전표테이블에 신규등록
function insertGCSLIPFT28(Aacct_cd: string;
   Acd_yn: string;
   Amony: Double): Integer;

// 가전표테이블수정
function updateGCSLIPFT28(Aacct_cd: string;
   Acd_yn: string;
   ARowNo: string;
   Amony: Double): Integer;

// 월입원수익자동대체결의 삭제
function gca_p_delGCSLPWNT02(ifis_dte: string;
   ihospi: string;
   islpno: string;
   iworktype: string): Integer;

var
   w_USERID: string;
   w_DEPT_CD: string;
   w_FIS_YR: string;
   w_FIS_MONTH: string;
   w_FIS_DTE: string;
   w_SLPNO: string;
   w_HOSPI: string;
   w_ACCT_CD: string;
   w_REGDTE: string;
   w_ACCT_NM: string;
   w_COST_UNT: string;
   w_RPLC_MONY: string;
   w_STATE: string;
   w_WORKTYPE: string;
   w_GUBUN: string;
   w_ITEMTYPE: string;
   w_CD_YN: string;
   w_AMOUNT: string;
   w_ROWNO: string;
   w_ACCNO: string;
   w_MGTNO: string;
   w_ACCUTYPE: string;
   w_TITLE: string;                               //품명
   w_DEAL_AMT: string;                            //처분금액
   w_ACQ_PRC: string;                             //취득금액
   w_CURR_DPRC: string;                           //감가상각누계액
   w_DEAL_ADD: string;                            //처분이익
   w_DEAL_DIS: string;                            //처분손실

   // 예산 추정재무재표관련 변수
   s_acct_cd: Variant;
   s_mster_cd: Variant;
   s_pre_bud: Variant;
   s_curr_bud: Variant;
   r_levl: Variant;
   r_acct_cd: Variant;
   r_acct_cdnm: Variant;
   r_mster_cd: Variant;
   r_pre_bud: Variant;
   r_curr_bud: Variant;

const

   LOSE_ACCT_1 = '71221';                         // 유형자산처분손실(의료장비)
   LOSE_ACCT_9 = '71229';                         // 기타유형자산처분손실
   INTEREST_ACCT_1 = '61221';                     // 유형자산처분이익(의료장비)
   INTEREST_ACCT_9 = '61229';                     // 기타유형자산처분이익

implementation

uses GCCmnDMT,
   GCCommon,
   mUtils;

// 고정자산 감가상각 자동대체결의

function gca_p_saveGCFXDRPT(var oslpno: string;
   iuserid: string;
   idept_cd: string;
   ifis_yr: string;
   ifis_month: string;
   ifis_dte: string;
   islpno: string;
   ihospi: string;
   icnt: string;
   iacct_cd: Variant;
   iacct_nm: Variant;
   icost_unt: Variant;
   irplc_mony: Variant): LongInt;
var
   wADOQuery: TADOQuery;
   wRc, iRecCnt, ilp, wRet, iExist: Integer;
   sD_Acct_cd, sC_Acct_cd: string;
begin
   Result := 0;
   wRc := 0;

   if (iuserid = NULL) or (iuserid = '') then
      w_USERID := ''
   else
      w_USERID := iuserid;
   if (idept_cd = NULL) or (idept_cd = '') then
      w_DEPT_CD := ''
   else
      w_DEPT_CD := idept_cd;
   if (ifis_yr = NULL) or (ifis_yr = '') then
      w_FIS_YR := ''
   else
      w_FIS_YR := ifis_yr;
   if (ifis_month = NULL) or (ifis_month = '') then
      w_FIS_MONTH := ''
   else
      w_FIS_MONTH := ifis_month;
   if (ifis_dte = NULL) or (ifis_dte = '') then
      w_FIS_DTE := ''
   else
      w_FIS_DTE := ifis_dte;
   if (islpno = NULL) or (islpno = '') then
      w_SLPNO := ''
   else
      w_SLPNO := islpno;
   if (ihospi = NULL) or (ihospi = '') then
      w_HOSPI := ''
   else
      w_HOSPI := ihospi;

   iRecCnt := StrToInt(icnt);

   // ADOQuery Create
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;
   // Transaction을 전체적으로 설정..JJY
   wRc := begin_work(wADOQuery);

   with wADOQuery do
   begin
      if (w_slpno = '') then
      begin
         // 해당년도 감각상각결의중 해당월의 전표번호가 존재할경우는 그 전표를 사용한다
         Close;
         Sql.Clear;
         SQL.Text :=
              ' SELECT ISNULL(MAX(CASE CONVERT(NUMERIC, ''' + w_FIS_MONTH + ''') WHEN  1 THEN MARK01  '
            + '                                                              WHEN  2 THEN MARK02  '
            + '                                                              WHEN  3 THEN MARK03  '
            + '                                                              WHEN  4 THEN  MARK04 '
            + '                                                              WHEN  5 THEN MARK05  '
            + '                                                              WHEN  6 THEN MARK06  '
            + '                                                              WHEN  7 THEN MARK07  '
            + '                                                              WHEN  8 THEN MARK08  '
            + '                                                              WHEN  9 THEN MARK09  '
            + '                                                              WHEN 10 THEN MARK10  '
            + '                                                              WHEN 11 THEN MARK11  '
            + '                                                              WHEN 12 THEN MARK12 END), ''**'') '
            + '  FROM GCFXDRPT                                                                    '
            + ' WHERE FIS_YR   = ''' + w_FIS_YR + '''                                               '
            + '   AND (CASE CONVERT(NUMERIC, ''' + w_FIS_MONTH + ''') WHEN  1 THEN MARK01             '
            + '                                                   WHEN  2 THEN MARK02             '
            + '                                                   WHEN  3 THEN MARK03             '
            + '                                                   WHEN  4 THEN MARK04             '
            + '                                                   WHEN  5 THEN MARK05             '
            + '                                                   WHEN  6 THEN MARK06             '
            + '                                                   WHEN  7 THEN MARK07             '
            + '                                                   WHEN  8 THEN MARK08             '
            + '                                                   WHEN  9 THEN MARK09             '
            + '                                                   WHEN 10 THEN MARK10             '
            + '                                                   WHEN 11 THEN MARK11             '
            + '                                                   WHEN 12 THEN MARK12 END) LIKE ''' + w_FIS_DTE + ''' || ''%'' ';

         SQLWriter(wADOQuery);

         Open;
         w_SLPNO := Fields[0].AsString;

         if (w_slpno = '**') then
         begin
            Close;
            Sql.Clear;
            SQL.Text := ' SELECT ISNULL(MAX(BIL_NO), ''0'')  '
               + '   FROM GCSLIPFT                    '
               + '  WHERE FIS_DTE = ''' + w_FIS_DTE + ''''
               + '    AND SLP_CD  = ''6''             ';
            Open;
            w_SLPNO := w_FIS_DTE + '6' + Format('%3.3d', [StrToInt(Fields[0].AsString) + 1]);
         end;
      end;

      for ilp := 0 to iRecCnt - 1 do
      begin
         if (iacct_cd[ilp] = NULL) or (iacct_cd[ilp] = '') then
            w_acct_cd := ''
         else
            w_acct_cd := iacct_cd[ilp];
         if (iacct_nm[ilp] = NULL) or (iacct_nm[ilp] = '') then
            w_acct_nm := ''
         else
            w_acct_nm := iacct_nm[ilp];
         if (icost_unt[ilp] = NULL) or (icost_unt[ilp] = '') then
            w_cost_unt := ''
         else
            w_cost_unt := icost_unt[ilp];
         if (irplc_mony[ilp] = NULL) or (irplc_mony[ilp] = '') then
            w_rplc_mony := '0'
         else
            w_rplc_mony := irplc_mony[ilp];

         (**********************************************************************************/
         /* 유형자산계정을 대변대체계정으로 가진 계정의 계정코드와 차변대체계정코드를 조회 */
         /* 감가상각비계정과 감가상각누계액계정을 찾는다                                   */
         /**********************************************************************************)
         Close;
         Sql.Clear;
         SQL.Text := 'SELECT ACCT_CD, D_ACCT_CD           '
            + '  FROM GCCACCTT                     '
            + ' WHERE C_ACCT_CD = ''' + w_ACCT_CD + '''';
         Open;
         sC_ACCT_CD := FieldByName('ACCT_CD').AsString;
         sD_ACCT_CD := FieldByName('D_ACCT_CD').AsString;

         if RecordCount = 0 then
            continue;
         if w_rplc_mony = '0' then
            continue;

         (**********************************************************************************/
         /* 차변계정분개 : xxx감가상각비                                                   */
         /* 무형자산계정일 경우엔 차대변 반대로 분개를 친다. (2005-02-24)                  */
         /**********************************************************************************)
         if Copy(w_ACCT_CD, 1, 3) = '125' then
            wRet := insertGCSLIPFT24(wADOQuery, sD_Acct_cd, 'C', StrToFloat(w_rplc_mony))
         else
            wRet := insertGCSLIPFT24(wADOQuery, sD_Acct_cd, 'D', StrToFloat(w_rplc_mony));

         if wRet = 0 then
         begin
            wRc := rollback_work(wADOQuery);
            wADOQuery.Destroy;
            Exit;
         end;

         (**********************************************************************************/
         /* 대변계정분개 : xxx감가상각누계액                                               */
         /* 무형자산계정일 경우엔 차대변 반대로 분개를 친다. (2005-02-24)                  */
         /**********************************************************************************)
         if Copy(w_ACCT_CD, 1, 3) = '125' then
            wRet := insertGCSLIPFT24(wADOQuery, sC_Acct_cd, 'D', StrToFloat(w_rplc_mony))
         else
            wRet := insertGCSLIPFT24(wADOQuery, sC_Acct_cd, 'C', StrToFloat(w_rplc_mony));

         if wRet = 0 then
         begin
            wRc := rollback_work(wADOQuery);
            wADOQuery.Destroy;
            Exit;
         end;

         (**********************************************************************************/
         /* 년간감가상각결의관리테이블에 적용시킴                                          */
         /**********************************************************************************)
         Close;
         Sql.Clear;
         SQL.Text := ' select COUNT(1)                      '
            + '   FROM GCFXDRPT                      '
            + '  WHERE FIS_YR   = ''' + w_FIS_YR + ''''
            + '    AND ACCT_CD  = ''' + w_ACCT_CD + ''''
            + '    AND HOSPI    = ''' + w_HOSPI + '''';
         Open;
         iExist := Fields[0].AsInteger;

         // 계정+사업장+회계년도에 대해 기존자료 가 없을 경우 신규등록
         if (iExist = 0) then
         begin
            try
               Close;
               Sql.Clear;
               SQL.Text := ' INSERT INTO GCFXDRPT '
                  + ' (  FIS_YR            '
                  + '  , ACCT_CD           '
                  + '  , HOSPI             '
                  + '  , DPRC01            '
                  + '  , MARK01            '
                  + '  , DPRC02            '
                  + '  , MARK02            '
                  + '  , DPRC03            '
                  + '  , MARK03            '
                  + '  , DPRC04            '
                  + '  , MARK04            '
                  + '  , DPRC05            '
                  + '  , MARK05            '
                  + '  , DPRC06            '
                  + '  , MARK06            '
                  + '  , DPRC07            '
                  + '  , MARK07            '
                  + '  , DPRC08            '
                  + '  , MARK08            '
                  + '  , DPRC09            '
                  + '  , MARK09            '
                  + '  , DPRC10            '
                  + '  , MARK10            '
                  + '  , DPRC11            '
                  + '  , MARK11            '
                  + '  , DPRC12            '
                  + '  , MARK12)           '
                  + '  values              '
                  + '( ''' + w_fis_yr + ''''      // 회계년도
               + ', ''' + w_acct_cd + ''''        // 계정과목
               + ', ''' + w_hospi + ''''          // 사업장
               + ', CASE CONVERT(NUMERIC,''' + w_fis_month + ''') WHEN  1 THEN ' + w_rplc_mony + ' else 0 END ' // 1월감가상각액
               + ', CASE CONVERT(NUMERIC,''' + w_fis_month + ''') WHEN  1 THEN ''' + w_slpno + ''' ELSE null END ' // 1월대체전표NO
               + ', CASE CONVERT(NUMERIC,''' + w_fis_month + ''') WHEN  2 THEN ' + w_rplc_mony + ' else 0 END ' // 2월감가상각액
               + ', CASE CONVERT(NUMERIC,''' + w_fis_month + ''') WHEN  2 THEN ''' + w_slpno + ''' ELSE null END ' // 2월대체전표NO
               + ', CASE CONVERT(NUMERIC,''' + w_fis_month + ''') WHEN  3 THEN ' + w_rplc_mony + ' else 0 END ' // 3월감가상각액
               + ', CASE CONVERT(NUMERIC,''' + w_fis_month + ''') WHEN  3 THEN ''' + w_slpno + ''' ELSE null END ' // 3월대체전표NO
               + ', CASE CONVERT(NUMERIC,''' + w_fis_month + ''') WHEN  4 THEN ' + w_rplc_mony + ' else 0 END ' // 4월감가상각액
               + ', CASE CONVERT(NUMERIC,''' + w_fis_month + ''') WHEN  4 THEN ''' + w_slpno + ''' ELSE null END ' // 4월대체전표NO
               + ', CASE CONVERT(NUMERIC,''' + w_fis_month + ''') WHEN  5 THEN ' + w_rplc_mony + ' else 0 END ' // 5월감가상각액
               + ', CASE CONVERT(NUMERIC,''' + w_fis_month + ''') WHEN  5 THEN ''' + w_slpno + ''' ELSE null END ' // 5월대체전표NO
               + ', CASE CONVERT(NUMERIC,''' + w_fis_month + ''') WHEN  6 THEN ' + w_rplc_mony + ' else 0 END ' // 6월감가상각액
               + ', CASE CONVERT(NUMERIC,''' + w_fis_month + ''') WHEN  6 THEN ''' + w_slpno + ''' ELSE null END ' // 6월대체전표NO
               + ', CASE CONVERT(NUMERIC,''' + w_fis_month + ''') WHEN  7 THEN ' + w_rplc_mony + ' else 0 END ' // 7월감가상각액
               + ', CASE CONVERT(NUMERIC,''' + w_fis_month + ''') WHEN  7 THEN ''' + w_slpno + ''' ELSE null END ' // 7월대체전표NO
               + ', CASE CONVERT(NUMERIC,''' + w_fis_month + ''') WHEN  8 THEN ' + w_rplc_mony + ' else 0 END ' // 8월감가상각액
               + ', CASE CONVERT(NUMERIC,''' + w_fis_month + ''') WHEN  8 THEN ''' + w_slpno + ''' ELSE null END ' // 8대체전표NO
               + ', CASE CONVERT(NUMERIC,''' + w_fis_month + ''') WHEN  9 THEN ' + w_rplc_mony + ' else 0 END ' // 9감가상각액
               + ', CASE CONVERT(NUMERIC,''' + w_fis_month + ''') WHEN  9 THEN ''' + w_slpno + ''' ELSE null END ' // 9월대체전표NO
               + ', CASE CONVERT(NUMERIC,''' + w_fis_month + ''') WHEN 10 THEN ' + w_rplc_mony + ' else 0 END ' //10월감가상각액
               + ', CASE CONVERT(NUMERIC,''' + w_fis_month + ''') WHEN 10 THEN ''' + w_slpno + ''' ELSE null END ' //10월대체전표NO
               + ', CASE CONVERT(NUMERIC,''' + w_fis_month + ''') WHEN 11 THEN ' + w_rplc_mony + ' else 0 END ' //11월감가상각액
               + ', CASE CONVERT(NUMERIC,''' + w_fis_month + ''') WHEN 11 THEN ''' + w_slpno + ''' ELSE null END ' //11월대체전표NO
               + ', CASE CONVERT(NUMERIC,''' + w_fis_month + ''') WHEN 12 THEN ' + w_rplc_mony + ' else 0 END ' //12월감가상각액
               + ', CASE CONVERT(NUMERIC,''' + w_fis_month + ''') WHEN 12 THEN ''' + w_slpno + ''' ELSE null END ' //12월대체전표NO
               + ' ) ';

               SQLWriter(wADOQuery);

               ExecSql;
            except
               on E: Exception do
               begin
                  wRc := rollback_work(wADOQuery);
                  wADOQuery.Destroy;
                  MessageDlgTimer('계정[' + w_acct_cd + '] 감가상각 관리테이블등록시 오류발생했습니다.' + #13#10 + '[' + E.Message + ']');
                  Exit;
               end;
            end;
         end
            // 계정+사업장+회계년도에 대해 기존자료가 있을 경우 수정
         else
            if (iExist > 0) then
         begin
            try
               Close;
               Sql.Clear;
               SQL.Text := ' UPDATE GCFXDRPT '
                  + '    SET DPRC01 = CASE CONVERT(NUMERIC, ''' + w_FIS_MONTH + ''') WHEN  1 THEN ' + w_RPLC_MONY + ' ELSE DPRC01 END  '
                  + '       ,DPRC02 = CASE CONVERT(NUMERIC, ''' + w_FIS_MONTH + ''') WHEN  2 THEN ' + w_RPLC_MONY + ' ELSE DPRC02 END  '
                  + '       ,DPRC03 = CASE CONVERT(NUMERIC, ''' + w_FIS_MONTH + ''') WHEN  3 THEN ' + w_RPLC_MONY + ' ELSE DPRC03 END  '
                  + '       ,DPRC04 = CASE CONVERT(NUMERIC, ''' + w_FIS_MONTH + ''') WHEN  4 THEN ' + w_RPLC_MONY + ' ELSE DPRC04 END  '
                  + '       ,DPRC05 = CASE CONVERT(NUMERIC, ''' + w_FIS_MONTH + ''') WHEN  5 THEN ' + w_RPLC_MONY + ' ELSE DPRC05 END  '
                  + '       ,DPRC06 = CASE CONVERT(NUMERIC, ''' + w_FIS_MONTH + ''') WHEN  6 THEN ' + w_RPLC_MONY + ' ELSE DPRC06 END  '
                  + '       ,DPRC07 = CASE CONVERT(NUMERIC, ''' + w_FIS_MONTH + ''') WHEN  7 THEN ' + w_RPLC_MONY + ' ELSE DPRC07 END  '
                  + '       ,DPRC08 = CASE CONVERT(NUMERIC, ''' + w_FIS_MONTH + ''') WHEN  8 THEN ' + w_RPLC_MONY + ' ELSE DPRC08 END  '
                  + '       ,DPRC09 = CASE CONVERT(NUMERIC, ''' + w_FIS_MONTH + ''') WHEN  9 THEN ' + w_RPLC_MONY + ' ELSE DPRC09 END  '
                  + '       ,DPRC10 = CASE CONVERT(NUMERIC, ''' + w_FIS_MONTH + ''') WHEN 10 THEN ' + w_RPLC_MONY + ' ELSE DPRC10 END  '
                  + '       ,DPRC11 = CASE CONVERT(NUMERIC, ''' + w_FIS_MONTH + ''') WHEN 11 THEN ' + w_RPLC_MONY + ' ELSE DPRC11 END  '
                  + '       ,DPRC12 = CASE CONVERT(NUMERIC, ''' + w_FIS_MONTH + ''') WHEN 12 THEN ' + w_RPLC_MONY + ' ELSE DPRC12 END  '
                  + '       ,MARK01 = CASE CONVERT(NUMERIC, ''' + w_FIS_MONTH + ''') WHEN  1 THEN ''' + w_SLPNO + ''' ELSE MARK01 END     '
                  + '       ,MARK02 = CASE CONVERT(NUMERIC, ''' + w_FIS_MONTH + ''') WHEN  2 THEN ''' + w_SLPNO + ''' ELSE MARK02 END     '
                  + '       ,MARK03 = CASE CONVERT(NUMERIC, ''' + w_FIS_MONTH + ''') WHEN  3 THEN ''' + w_SLPNO + ''' ELSE MARK03 END     '
                  + '       ,MARK04 = CASE CONVERT(NUMERIC, ''' + w_FIS_MONTH + ''') WHEN  4 THEN ''' + w_SLPNO + ''' ELSE MARK04 END     '
                  + '       ,MARK05 = CASE CONVERT(NUMERIC, ''' + w_FIS_MONTH + ''') WHEN  5 THEN ''' + w_SLPNO + ''' ELSE MARK05 END     '
                  + '       ,MARK06 = CASE CONVERT(NUMERIC, ''' + w_FIS_MONTH + ''') WHEN  6 THEN ''' + w_SLPNO + ''' ELSE MARK06 END     '
                  + '       ,MARK07 = CASE CONVERT(NUMERIC, ''' + w_FIS_MONTH + ''') WHEN  7 THEN ''' + w_SLPNO + ''' ELSE MARK07 END     '
                  + '       ,MARK08 = CASE CONVERT(NUMERIC, ''' + w_FIS_MONTH + ''') WHEN  8 THEN ''' + w_SLPNO + ''' ELSE MARK08 END     '
                  + '       ,MARK09 = CASE CONVERT(NUMERIC, ''' + w_FIS_MONTH + ''') WHEN  9 THEN ''' + w_SLPNO + ''' ELSE MARK09 END     '
                  + '       ,MARK10 = CASE CONVERT(NUMERIC, ''' + w_FIS_MONTH + ''') WHEN 10 THEN ''' + w_SLPNO + ''' ELSE MARK10 END     '
                  + '       ,MARK11 = CASE CONVERT(NUMERIC, ''' + w_FIS_MONTH + ''') WHEN 11 THEN ''' + w_SLPNO + ''' ELSE MARK11 END     '
                  + '       ,MARK12 = CASE CONVERT(NUMERIC, ''' + w_FIS_MONTH + ''') WHEN 12 THEN ''' + w_SLPNO + ''' ELSE MARK12 END     '
                  + '  WHERE FIS_YR   = ''' + w_FIS_YR + '''  '
                  + '    AND ACCT_CD  = ''' + w_ACCT_CD + '''  '
                  + '    AND HOSPI    = ''' + w_HOSPI + '''  ';

               SQLWriter(wADOQuery);

               ExecSql;
            except
               on E: Exception do
               begin
                  wRc := rollback_work(wADOQuery);
                  wADOQuery.Destroy;
                  MessageDlgTimer('계정[' + w_acct_cd + '] 감가상각 관리테이블수정시 오류발생했습니다.' + #13#10 + '[' + E.Message + ']');
                  Exit;
               end;
            end;
         end;
      end;
   end;

   // 전표번호 리턴
   oslpno := w_SLPNO;
   wRc := commit_work(wADOQuery);
   wADOQuery.Destroy;
   Result := 1;
end;

// 전표테이블에 신규등록

function insertGCSLIPFT24(ADOQuery: TADOQUery;
   Aacct_cd: string;
   Acd_yn: string;
   Amony: Double;
   isApplyBud: Boolean = True): Integer;
begin
   Result := 0;

   with ADOQuery do
   begin
      try
         CLose;
         Sql.Clear;
         SQL.Text := ' insert into GCSLIPFT   '
            + ' ( FIS_DTE              '
            + ' , SLP_CD               '
            + ' , SEQNO                '
            + ' , BIL_NO               '
            + ' , ROWNO                '
            + ' , HOSPI                '
            + ' , OCC_DTE              '
            + ' , REGDTE               '
            + ' , REG_USR              '
            + ' , DEPT_CD              '
            + ' , COST_UNT             '
            + ' , FUNDS_KND_CD         '
            + ' , ACCT_CD              '
            + ' , D_MONY               '
            + ' , C_MONY               '
            + ' , FUNDS_CD             '
            + ' , SLP_ACT_CD           '
            + ' , TITLE                '
            + ' , VENDOR               '
            + ' , BNK_CD               '
            + ' , ACCNO                '
            + ' , MGTNO                '
            + ' , BIL_CD               '
            + ' , COMMENTS             '
            + ' , SVG_TRS_CD           '
            + ' , MGTITEM1             '
            + ' , MGTITEM2             '
            + ' , MGTITEM3)            '
            + ' select                 '
            + '   rtrim(''' + w_FIS_DTE + ''') '  //지출예정일자
         + ' , ''6''                       '      //전표구분 -자동대체
         + ' , SUBSTRING(''' + w_SLPNO + ''',10,3) ' //전표SEQNO
         + ' , SUBSTRING(''' + w_SLPNO + ''',10,3) ' //전표BIL_NO
         + ' , ISNULL(MAX(ROWNO), 0) + 1       '  //ROWNO
         + ' , rtrim(''' + w_HOSPI + ''')          ' //사업장
         + ' , ''' + gSysDate + '''           '   //OCC_DTE등록일자
         + ' , ''' + w_FIS_DTE + '''           '   //REGDTE등록일자

//         + ' , ''' + gSysDate + '''           '   //REGDTE등록일자
         + ' , rtrim(''' + w_USERID + ''')    '   //등록자
         + ' , rtrim(''' + w_DEPT_CD + ''')    '  //작성부서
         + ' , rtrim(''' + w_COST_UNT + ''')    ' //신청부서
         + ' , ''1''                           '  //자금종류-자체자금
         + ' , rtrim(''' + Aacct_cd + ''')    '   //계정과목
         + ' , CASE ''' + ACD_YN + ''' WHEN ''D'' THEN ' + FloatToSTr(AMONY) + ' ELSE 0 END' //차변금액
         + ' , CASE ''' + ACD_YN + ''' WHEN ''C'' THEN ' + FloatToSTr(AMONY) + ' ELSE 0 END' //대변금액
         + ' , rtrim(''' + Aacct_cd + ''')    '   //최초계정-계정과목
         + ' , ''7''                           '  //전표처리단계
         + ' , ''' + w_FIS_YR + ''' + ''년''+''' + w_FIS_MONTH + '''+''월 ''+''' + w_ACCT_NM + '''+''감가상각비계상''' //품명
         + ' , rtrim(''' + W_COST_UNT + ''')    ' //거래처 (자산관리부서)
         + ' , CASE ''' + Aacct_cd + ''' WHEN ''' + gsGIACCT_CD + ''' THEN ''' + gsGIACCNOBNKCD + ''' ELSE NULL END ' //은행코드
         + ' , CASE ''' + Aacct_cd + ''' WHEN ''' + gsGIACCT_CD + ''' THEN ''' + gsGIACCNO + ''' ELSE NULL END ' //계좌번호
         + ' , CASE ''' + Aacct_cd + ''' WHEN ''' + gsGIACCT_CD + ''' THEN ''' + gsGIACCNOSEQNO + ''' ELSE NULL END ' //관리번호
         + ' , ''2''                           '  //거래처구분(기타)
         + ' , ''' + w_FIS_YR + ''' + ''년''+''' + w_FIS_MONTH + '''+''월 ''+''' + w_ACCT_NM + '''+''감가상각비계상''' //품명
         + ' , CASE ''' + Aacct_cd + ''' WHEN ''' + gsGIACCT_CD + ''' THEN ''1'' ELSE NULL END ' //예금처리코드
         + ' , NULL                            '  //관리항목1
         + ' , NULL                            '  //관리항목2
         + ' , NULL                            '  //관리항목3
         + '  FROM  GCSLIPFT                   '
            + ' WHERE FIS_DTE = ''' + w_FIS_DTE + ''' '
            + '   AND SLP_CD  = ''6''             '
            + '   AND BIL_NO  = SUBSTRING(''' + w_SLPNO + ''', 10,3)';
         ExecSql;
      except
         on E: Exception do
         begin
            MessageDlgTimer('계정[' + w_acct_cd + '] 전표등록시  오류발생했습니다.' + #13#10 + '[' + E.Message + ']');
            Exit;
         end;
      end;
   end;

   Result := 1;
end;

// 고정자산 불용처분내역 자동대체결의

function gca_p_saveGCSDEALT(var oslpno: string;
   iuserid: string;
   idept_cd: string;
   ifis_yr: string;
   ifis_month: string;
   ifis_dte: string;
   islpno: string;
   ihospi: string;
   icnt: string;
   iacct_cd: Variant;
   icost_unt: Variant;
   ititle: Variant;
   ideal_amt: Variant;
   iacq_prc: Variant;
   icurr_dprc: Variant;
   ideal_add: Variant;
   ideal_dis: Variant): Integer;
var
   wADOQuery: TADOQuery;
   wRc, iRecCnt, iLp, wRet: Integer;
   sAcct_cd: string;
begin
   Result := 0;

   if (iuserid = NULL) or (iuserid = '') then
      w_userid := ''
   else
      w_userid := iuserid;
   if (idept_cd = NULL) or (idept_cd = '') then
      w_dept_cd := ''
   else
      w_dept_cd := idept_cd;
   if (ifis_yr = NULL) or (ifis_yr = '') then
      w_fis_yr := ''
   else
      w_fis_yr := ifis_yr;
   if (ifis_month = NULL) or (ifis_month = '') then
      w_fis_month := ''
   else
      w_fis_month := ifis_month;
   if (ifis_dte = NULL) or (ifis_dte = '') then
      w_fis_dte := ''
   else
      w_fis_dte := ifis_dte;
   if (islpno = NULL) or (islpno = '') then
      w_slpno := ''
   else
      w_slpno := islpno;
   if (ihospi = NULL) or (ihospi = '') then
      w_hospi := ''
   else
      w_hospi := ihospi;

   // ADOQuery Create
   wADOQuery := TADOQuery.Create(Application);
   try
      wADOQuery.Connection := GCCmnDMS.ADOConnection1;
      // Transaction을 전체적으로 설정..JJY
      wRc := begin_work(wADOQuery);
      try

         iRecCnt := StrToInt(icnt);

         with wADOQuery do
         begin
            if (w_slpno = '') then
            begin
               Close;
               Sql.Clear;
               SQL.Text := ' SELECT ISNULL(MAX(SLPNO), ''**'')  '
                  + '   FROM GCSDEALT                    '
                  + '  WHERE DEAL_DTE LIKE ''' + w_FIS_YR + ''' + ''' + w_FIS_MONTH + ''' + ''%'' '
                  + '    AND SLPNO    LIKE ''' + w_FIS_DTE + ''' + ''%''';
               Open;
               w_SLPNO := Fields[0].AsString;

               if (w_slpno = '**') then
               begin
                  Close;
                  Sql.CLear;
                  SQL.Text := 'SELECT ISNULL(MAX(BIL_NO), ''0'')  '
                     + '  FROM GCSLIPFT                    '
                     + ' WHERE FIS_DTE = ''' + w_FIS_DTE + ''''
                     + '   AND SLP_CD  = ''6''             ';
                  Open;
                  w_SLPNO := w_FIS_DTE + '6' + Format('%3.3d', [StrToInt(Fields[0].AsString) + 1]);
               end;
            end;

            for ilp := 0 to iRecCnt - 1 do
            begin
               if (iacct_cd[ilp] = NULL) or (iacct_cd[ilp] = '') then
                  w_acct_cd := ''
               else
                  w_acct_cd := iacct_cd[ilp];
               if (icost_unt[ilp] = NULL) or (icost_unt[ilp] = '') then
                  w_cost_unt := ''
               else
                  w_cost_unt := icost_unt[ilp];
               if (ititle[ilp] = NULL) or (ititle[ilp] = '') then
                  w_title := ''
               else
                  w_title := ititle[ilp];
               if (ideal_amt[ilp] = NULL) or (ideal_amt[ilp] = '') then
                  w_deal_amt := '0'
               else
                  w_deal_amt := ideal_amt[ilp];
               if (iacq_prc[ilp] = NULL) or (iacq_prc[ilp] = '') then
                  w_acq_prc := '0'
               else
                  w_acq_prc := iacq_prc[ilp];
               if (icurr_dprc[ilp] = NULL) or (icurr_dprc[ilp] = '') then
                  w_curr_dprc := '0'
               else
                  w_curr_dprc := icurr_dprc[ilp];
               if (ideal_add[ilp] = NULL) or (ideal_add[ilp] = '') then
                  w_deal_add := '0'
               else
                  w_deal_add := ideal_add[ilp];
               if (ideal_add[ilp] = '') or (ideal_add[ilp] = '') then
                  w_deal_add := '0'
               else
                  w_deal_add := ideal_add[ilp];
               if (ideal_dis[ilp] = NULL) or (ideal_dis[ilp] = '') then
                  w_deal_dis := '0'
               else
                  w_deal_dis := ideal_dis[ilp];

               (***************************************************************/
               /* 유형자산계정을 대변대체계정으로 가진 계정의 계정코드를 조회 */
               /***************************************************************)
               Close;
               Sql.Clear;
               SQL.Text := ' SELECT ACCT_CD   '
                  + '   FROM GCCACCTT  '
                  + '  WHERE C_ACCT_CD = ''' + w_ACCT_CD + '''';
               Open;
               sACCT_CD := Fields[0].AsString;

               if (RecordCount = 0) then
                  continue;

               if (w_deal_amt <> '0') then
               begin
                  (**********************************************************************************/
                  /* 1) 차변계정분개 : 유형자산 처분에 따른 가수금 발생('33919')                    */
                  /*   기존에는 가수금으로 처리했으나 처분금액도 손실금액으로 본다.                 */
                  /*   의료장비는 의료장비계정으로 처리한다. (2005-02-24)                           */
                  /**********************************************************************************)

                  if w_ACCT_CD = MEDICALTOOL_ACCTCD then
                     wRet := insertGCSLIPFT25(wADOQuery, LOSE_ACCT_1, 'D', StrToFloat(w_deal_amt), False)
                  else
                     wRet := insertGCSLIPFT25(wADOQuery, LOSE_ACCT_9, 'D', StrToFloat(w_deal_amt), False);

                  if wRet = 0 then
                  begin
                     wRc := rollback_work(wADOQuery);
                     Exit;
                  end;
               end;

               if (w_acq_prc <> '0') then
               begin
                  (**********************************************************************************/
                  /* 2) 대변계정분개 : 유형자산 처분에따른 유형자산계정 감소                        */
                  /**********************************************************************************)
                  wRet := insertGCSLIPFT25(wADOQuery, w_acct_cd, 'C', StrToFloat(w_acq_prc), False);
                  if wRet = 0 then
                  begin
                     wRc := rollback_work(wADOQuery);
                     Exit;
                  end;
               end;

               if (w_curr_dprc <> '0') then
               begin
                  (**********************************************************************************/
                   /* 3) 차변계정분개 : 유형자산감가상각누계액  감소                                 */
                   /**********************************************************************************)
                  wRet := insertGCSLIPFT25(wADOQuery, sAcct_cd, 'D', StrToFloat(w_curr_dprc), False);
                  if wRet = 0 then
                  begin
                     wRc := rollback_work(wADOQuery);
                     Exit;
                  end;
               end;

               (**********************************************************************************/
               /* 4) 유형자산 처분손익에 대한 분개 :  손실-차변, 이익-대변                       */
               /*   의료장비는 의료장비계정으로 처리한다. (2005-02-24)                           */
               /**********************************************************************************)
               // 유형자산 처분이익
               if (w_deal_add <> '0') then
               begin
                  if w_ACCT_CD = MEDICALTOOL_ACCTCD then
                     wRet := insertGCSLIPFT25(wADOQuery, INTEREST_ACCT_1, 'C', StrToFloat(w_deal_add), False)
                  else
                     wRet := insertGCSLIPFT25(wADOQuery, INTEREST_ACCT_9, 'C', StrToFloat(w_deal_add), False);

                  if wRet = 0 then
                  begin
                     wRc := rollback_work(wADOQuery);
                     Exit;
                  end;
               end
                  // 유형자산 처분손실
               else
                  if (w_deal_dis <> '0') then
               begin
                  if w_ACCT_CD = MEDICALTOOL_ACCTCD then // 의료장비
                     wRet := insertGCSLIPFT25(wADOQuery, LOSE_ACCT_1, 'D', StrToFloat(w_deal_dis), False)
                  else
                     wRet := insertGCSLIPFT25(wADOQuery, LOSE_ACCT_9, 'D', StrToFloat(w_deal_dis), False);

                  if wRet = 0 then
                  begin
                     wRc := rollback_work(wADOQuery);
                     Exit;
                  end;
               end
            end;

            try
               Close;
               Sql.Clear;
               SQL.Text := ' INSERT INTO GCSDEALT '
                  + ' ( DEAL_DTE           '
                  + ' , HOSPI              '
                  + ' , MGTNO              '
                  + ' , SEQNO              '
                  + ' , ACCT_CD            '
                  + ' , MODEL_NM           '
                  + ' , DEAL_CTNT_CD       '
                  + ' , ACQ_PRC            '
                  + ' , DEAL_MONY          '
                  + ' , PRE_DPRC_SUM       '
                  + ' , CURR_DPRC          '
                  + ' , SLPNO  )           '
                  + '  SELECT              '
                  + '   A.DEAL_DTE         '      // 처분일자
               + ' , rtrim(''' + w_HOSPI + ''') ' // 사업장
               + ' , A.MGTNO                '     // 관리번호
               + ' , A.SEQNO                '     // 일련번호
               + ' , B.ACCT_CD              '     // 계정과목
               + ' , A.MODEL_NM             '     // 물품명
               + ' , A.DEAL_CTNT_CD         '     // 처분코드
               + ' , A.ACQ_PRC              '     // 취득금액
               + ' , A.DEAL_MONY            '     // 처분금액
               + ' , C.PRE_DPRC_SUM         '     // 기초상각
               + ' , (ISNULL(C.DPRC01,0) +  '     // 당기상각
               + '    ISNULL(C.DPRC02,0) +  '
                  + '    ISNULL(C.DPRC03,0) +  '
                  + '    ISNULL(C.DPRC04,0) +  '
                  + '    ISNULL(C.DPRC05,0) +  '
                  + '    ISNULL(C.DPRC06,0) +  '
                  + '    ISNULL(C.DPRC07,0) +  '
                  + '    ISNULL(C.DPRC08,0) +  '
                  + '    ISNULL(C.DPRC09,0) +  '
                  + '    ISNULL(C.DPRC10,0) +  '
                  + '    ISNULL(C.DPRC11,0) +  '
                  + '    ISNULL(C.DPRC12,0)  ) '
                  + ' , rtrim(''' + w_SLPNO + ''') ' // 전표번호
               + '  FROM GCFXASDT A,        '     // 고정자산명세
               + '       GCFXASTT B,        '     // 고정자산기본
               + '       GCFADYDT C         '     // 감가상각
               + ' WHERE A.DEAL_DTE    LIKE ''' + w_FIS_YR + w_FIS_MONTH + ''' + ''%'''
                  + '   AND B.MGTNO  = A.MGTNO  '
                  + '   AND C.FIS_YR = ''' + w_FIS_YR + ''' '
                  + '   AND C.MGTNO  = A.MGTNO  '
                  + '   AND C.SEQNO  = A.SEQNO  '
                  + '   AND B.ASSET_OPER_DEPT IN (SELECT DEPT_CD FROM CCDEPART WHERE HSP_CLS = ''' + w_HOSPI + ''')';
               ExecSql;
            except
               on E: Exception do
               begin
                  wRc := rollback_work(wADOQuery);
                  MessageDlgTimer('처분결의 명세테이블 등록시 오류발생했습니다.' + #13#10 + '[' + E.Message + ']');
                  Exit;
               end;
            end;
         end;

         // 전표번호 리턴
         oslpno := w_SLPNO;
         wRc := commit_work(wADOQuery);
         Result := 1;
      except
         oslpno := EmptyStr;
         wRc := rollback_work(wADOQuery);
         Result := -1;
      end;
   finally
      wADOQuery.Close;
      wADOQuery.Free;
   end;
end;

// 전표테이블에 신규등록

function insertGCSLIPFT25(ADOQuery: TADOQuery;
   Aacct_cd: string;
   Acd_yn: string;
   Amony: Double;
   isApplyBud: Boolean = True): Integer;
var
   o_agreno: string;
begin

   with ADOQuery do
   begin
      try
         // 고정자산 처분및 폐기관련 자동대체 전표 처리시 예산데이터 반영작업을 컨트롤하기 위해서..
         if isApplyBud then
         begin
            try
               (**********************************************************************************************/
               /* 3) 재고자산의 비용계정(51%) : 예산추산지출테이블에 추산액과 집행액을 넣어준다. (04-12-07)  */
               /**********************************************************************************************)
               // 예산합의 번호 채번
               Close;
               Sql.Clear;
               SQL.Text := 'DELETE GCBGAGRT '
                  + ' WHERE BUD_DTE = ''' + w_FIS_DTE + ''''
                  + ' AND BUD_SEQ = 3          '
                  + ' AND BUD_SEQNO = 1          '
                  + ' AND ACCT_CD = ''' + Aacct_cd + ''''
                  + ' AND COST_UNT = ''' + w_COST_UNT + ''''
                  + ' AND ESTI_MONY =  ' + FloatToSTr(AMONY)
                  + ' AND USED_MONY =  ' + FloatToSTr(AMONY);

               SQLWriter(ADOQuery);

               ExecSql;

            except
               on E: Exception do
               begin
                  MessageDlgTimer('계정[' + w_acct_cd + '] 예산 추산및 집행금액 삭제시 오류발생했습니다.' + #13#10 + '[' + E.Message + ']');
                  Result := 0;
                  Exit;
               end;
            end;

            try
               Close;
               Sql.Clear;
               SQL.Text := ' SELECT ISNULL(MAX(AGRENO), 0) + 1   '
                  + '   FROM GCBGAGRT                     '
                  + '  WHERE BUD_DTE = ''' + w_FIS_DTE + '''';
               Open;
               o_agreno := Format('%4.4d', [Fields[0].AsInteger]);
            except
               on E: Exception do
               begin
                  MessageDlgTimer('[insertGCSLIPFT25 : ' + SQL.Text + '] 예산합의번호 채번중 오류가 발생하였습니다.' + #13#10 + '[' + E.Message + ']');
                  Result := 0;
                  Exit;
               end;
            end;

            try
               Close;
               Sql.Clear;
               SQL.Text := 'INSERT INTO GCBGAGRT '
                  + ' ( BUD_DTE,          '
                  + '   BUD_SEQ,          '
                  + '   FIS_YR,           '
                  + '   COST_UNT,         '
                  + '   BUD_CD,           '
                  + '   ACCT_CD,          '
                  + '   BUD_SEQNO,        '
                  + '   FIS_MONTH,        '
                  + '   SLPNO,            '
                  + '   BUD_REQ_NO,       '
                  + '   ROWNO,            '
                  + '   REGDTE,           '
                  + '   REG_USR,          '
                  + '   AGRE_STEP,        '
                  + '   TITLE,            '
                  + '   VENDOR,           '
                  + '   AGRENO,           '
                  + '   ESTI_MONY,        '
                  + '   USED_MONY,        '
                  + '   HOSPI, WORK_VALUE )           '
                  + '  values             '
                  + ' ( rtrim(''' + w_FIS_DTE + ''') '
                  + ' , 3 '                       // I/F의 자료는 3으로 넣음 (1: 구매/결의합의자료 2: 직접입력합의 3:I/F)
               + ' , rtrim(''' + Copy(w_FIS_DTE, 1, 4) + ''') '
                  + ' , rtrim(''' + w_COST_UNT + ''') '
                  + ' , ''2'' '                   // 직접비용계정(5%)은 '비용계정'
               + ' , rtrim(''' + Aacct_cd + ''') ' // 구매계정이 아닌 비용계정으로 예산집행액/추산액을 입력한다.(04-12-08)
               + ' , 1 '                          // 예산항목번호 1로 설정
               + ' , rtrim(''' + Copy(w_FIS_DTE, 5, 2) + ''') '
                  + ' , rtrim(''' + w_SLPNO + ''') ' // 전표번호를 대체전표번호로 넣는다. (05-01-11)
               + ' , rtrim(''' + w_SLPNO + ''') ' // 요구번호는 대체전표번호로 넣는다. (05-01-11)
               + ' , 1 '
                  + ' , rtrim(''' + gSysDate + ''') '
                  + ' , rtrim(''' + w_USERID + ''') '
                  + ' , ''3'' '                   // 합의된거라고 본다.
               + ' , rtrim(''' + w_TITLE + ''') '
                  + ' , rtrim(''' + w_COST_UNT + ''') '
                  + ' ,         ' + o_agreno
                  + '  , ' + FloatToSTr(AMONY)
                  + '  , ' + FloatToSTr(AMONY)
                  + ' , ''1'' '
                  + ' , ''gca_p_40(insertGCSLIPFT25):'' + CONVERT(VARCHAR(8),GETDATE(),112)  )       ';

               SQLWriter(ADOQuery);

               ExecSql;
            except
               on E: Exception do
               begin
                  MessageDlgTimer('계정[' + w_acct_cd + '] 예산 추산및 집행금액 등록시 오류발생했습니다.' + #13#10 + '[' + E.Message + ']');
                  Result := 0;
                  Exit;
               end;
            end;

         end;

         try

            // 예산합의 처리기가 필요함.
            Close;
            SQL.Clear;
            SQL.Text := ' INSERT INTO GCSLIPFT  '
               + '  ( FIS_DTE            '
               + '  , SLP_CD             '
               + '  , SEQNO              '
               + '  , BIL_NO             '
               + '  , ROWNO              '
               + '  , HOSPI              '
               + '  , OCC_DTE            '
               + '  , REGDTE             '
               + '  , REG_USR            '
               + '  , DEPT_CD            '
               + '  , COST_UNT           '
               + '  , FUNDS_KND_CD       '
               + '  , ACCT_CD            '
               + '  , D_MONY             '
               + '  , C_MONY             '
               + '  , FUNDS_CD           '
               + '  , SLP_ACT_CD         '
               + '  , TITLE              '
               + '  , VENDOR             '
               + '  , BNK_CD             '
               + '  , ACCNO              '
               + '  , MGTNO              '
               + '  , BIL_CD             '
               + '  , COMMENTS           '
               + '  , SVG_TRS_CD         '
               + '  , MGTITEM1           '
               + '  , MGTITEM2           '
               + '  , MGTITEM3)          '
               + ' SELECT                '
               + '   ''' + w_FIS_DTE + ''' '      //지출예정일자
            + '  , ''6''              '           //전표구분 -자동대체
            + '  , SUBSTRING(''' + w_SLPNO + ''',10,3) ' //전표SEQNO
            + '  , SUBSTRING(''' + w_SLPNO + ''',10,3) ' //전표BIL_NO
            + '  , ISNULL(MAX(ROWNO), 0) +1        ' //ROWNO
            + '  , ''' + w_HOSPI + '''          ' //사업장
            + '  , ''' + gSysDate + '''          ' //OCC_DTE등록일자
            + '  , ''' + gSysDate + '''          ' //REGDTE등록일자
            + '  , ''' + w_USERID + '''          ' //등록자
            + '  , ''' + w_DEPT_CD + '''          ' //작성부서
            + '  , ''' + w_COST_UNT + '''          ' //신청부서
            + '  , ''1''                           ' //자금종류-자체자금
            + '  , ''' + Aacct_cd + '''          ' //계정과목
            + '  , CASE ''' + ACD_YN + ''' WHEN ''D'' THEN ' + FloatToSTr(AMONY) + ' ELSE NULL END' //차변금액
            + '  , CASE ''' + ACD_YN + ''' WHEN ''C'' THEN ' + FloatToSTr(AMONY) + ' ELSE NULL END' //대변금액
            + '  , ''' + Aacct_cd + '''          ' //최초계정-계정과목
            + '  , ''7''                           ' //전표처리단계
            + '  , ''' + w_TITLE + '''          ' //품명
            + '  , ''' + w_COST_UNT + '''          ' //거래처 (자산관리부서)
            + '  , CASE ''' + Aacct_cd + ''' WHEN ''' + gsGIACCT_CD + ''' THEN ''' + gsGIACCNOBNKCD + ''' ELSE NULL END' //은행코드
            + '  , CASE ''' + Aacct_cd + ''' WHEN ''' + gsGIACCT_CD + ''' THEN ''' + gsGIACCNO + ''' ELSE NULL END' //계좌번호
            + '  , CASE ''' + Aacct_cd + ''' WHEN ''' + gsGIACCT_CD + ''' THEN ''' + gsGIACCNOSEQNO + ''' ELSE NULL END' //관리번호
            + '  , ''2''                           ' //거래처구분(부서)
            + '  , rtrim(''' + w_TITLE + ''')         ' //적요
            + '  , CASE ''' + Aacct_cd + ''' WHEN ''' + gsGIACCT_CD + ''' THEN ''1'' ELSE NULL END' //예금처리코드
            + '  , NULL                            ' //관리항목1
            + '  , NULL                            ' //관리항목2
            + '  , NULL                            ' //관리항목3
            + '  FROM GCSLIPFT                     '
               + ' WHERE FIS_DTE = ''' + w_FIS_DTE + ''' '
               + '   AND SLP_CD  = ''6''              '
               + '   AND BIL_NO  = SUBSTRING(''' + w_SLPNO + ''', 10,3) ';

            SQLWriter(ADOQuery);

            ExecSql;

            Result := 1;
         except
            on E: Exception do
            begin
               MessageDlgTimer('계정[' + w_acct_cd + '] 전표등록시  오류발생했습니다.' + #13#10 + '[' + E.Message + ']');
               Result := 0;
               Exit;
            end;
         end;

      finally

      end;
   end;

end;

// 예산-추정재무재표조회

function gca_p_selGCBGLIST(iyear: string;
   ikbn: string;
   ihospi: string;
   var levl: Variant;
   var acct_cd: Variant;
   var acct_cdnm: Variant;
   var pre_bud: Variant;
   var curr_bud: Variant): Integer;
var
   w_fis_year, w_year, w_kbn, w_hospi, w_job_dte: string;
   w_pre_bud: string;
   w_curr_bud: string;
   w_levl: Variant;
   w_acct_cd: Variant;
   w_acct_cdnm: Variant;
   w_acct_bln: Variant;
   llRc, wRc, iLp, iRecCnt, iRt: Integer;
   wADOQuery: TADOQuery;
begin
   Result := 0;
   iRecCnt := 0;
   iLp := 0;
   iRt := 0;

   if (iyear = NULL) or (iyear = '') then
      w_year := ''
   else
      w_year := iyear;
   if (ihospi = NULL) or (ihospi = '') then
      w_hospi := ''
   else
      w_hospi := ihospi;
   if (ikbn = NULL) or (ikbn = '') then
      w_kbn := ''
   else
      w_kbn := ikbn;
   // 전년도
   w_fis_year := IntToStr(StrToInt(w_year) - 1);

   // ADOQuery Create
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;
   // Transaction을 전체적으로 설정..JJY
   wRc := begin_work(wADOQuery);

   with wADOQuery do
   begin
      // Table Delete
      Close;
      Sql.Clear;
      SQL.Text := 'DELETE FROM GCBGLIST ';
      ExecSql;

      // 현재작업일자와 작업시간을 구한다.
      CLose;
      Sql.Clear;
      SQL.Text := 'select Str_replace(CONVERT(VARCHAR(10), GETDATE(), 102), ''.'', null) || '
         + '       Str_replace(CONVERT(VARCHAR(10), GETDATE(), 108), '':'', null)    ';
      Open;
      w_job_dte := Fields[0].AsString;

      // 계정과목 조회 : 목계정까지만 출력한다.
      Close;
      Sql.Clear;
      SQL.Text := 'SELECT DISTINCT A.ACCT_CD, REPLICATE('' '',6-LEN(A.ACCT_CD))+A.ACCT_CD+A.ACCT_NM ACCT_NM, A.LEVL, A.ACCT_BLN    '
         + '  FROM GCCACCTT A, GCCACCTT_CON B                                                                               '
         + ' WHERE ISNULL(A.BS_YN, ''*'') LIKE (CASE ''' + w_kbn + ''' WHEN ''BS'' THEN ''Y'' ELSE ''%'' END)                   '
         + '   AND ISNULL(A.PL_YN, ''*'') LIKE (CASE ''' + w_kbn + ''' WHEN ''PL'' THEN ''Y'' ELSE ''%'' END)                   '
         + '   AND 3 >= (CASE ISNULL(A.MSTER_CD,''*'') WHEN ''*'' THEN A.LEVL ELSE 3 END)                                   '
         + '   AND A.ACCT_CD in (B.ACCT0, B.ACCT1, B.ACCT2, B.ACCT3, B.ACCT4, B.ACCT5)                                      '
         + '   AND B.ACCT_CD IN (SELECT DISTINCT ACCT_CD FROM GCBGEXTT WHERE FIS_YR IN (''' + w_year + ''',''' + w_fis_year + ''')) '
         + ' ORDER BY A.ACCT_CD                                                                                             ';
      Open;
      First;
      iRecCnt := RecordCount;
      if iRecCnt = 0 then
      begin
         MessageDlgTimer('조회된 계정코드가 없습니다.');
         Exit;
      end;

      w_acct_cd := VarArrayCreate([0, iRecCnt - 1], VarOleStr);
      w_acct_cdnm := VarArrayCreate([0, iRecCnt - 1], VarOleStr);
      w_levl := VarArrayCreate([0, iRecCnt - 1], VarOleStr);
      w_acct_bln := VarArrayCreate([0, iRecCnt - 1], VarOleStr);
      iRecCnt := 0;
      while not eof do
      begin
         w_acct_cd[iRecCnt] := FieldByName('ACCT_CD').AsString;
         w_acct_cdnm[iRecCnt] := FieldByName('ACCT_NM').AsString;
         w_levl[iRecCnt] := FieldByName('LEVL').AsString;
         w_acct_bln[iRecCnt] := FieldByName('ACCT_BLN').AsString;

         inc(iRecCnt);
         Next;
      end;

      // 계정별 전기, 당기금액을 가져온다.
      for iLp := 0 to iRecCnt - 1 do
      begin
         Close;
         Sql.Clear;
         SQL.Text := 'SELECT SUM(CASE FIS_YR WHEN ''' + w_year + ''' THEN 0 ELSE ISNULL(a.BASE_BUD,0) + ISNULL(a.ADD_BUD,0) + ISNULL(a.TRANS_BUD,0) END) '
            + '     , SUM(CASE FIS_YR WHEN ''' + w_year + ''' THEN ISNULL(a.BASE_BUD,0) + ISNULL(a.ADD_BUD,0) + ISNULL(a.TRANS_BUD,0) ELSE 0 END) '
            + '  FROM GCBGEXTT a, CCDEPART c                                                     '
            + ' WHERE a.FIS_YR IN (''' + w_year + ''', ''' + w_fis_year + ''')                           '
            + '   AND ( a.ACCT_CD IN ( SELECT AA.ACCT_CD FROM GCCACCTT_CON AA,                   '
            + '                                        ( SELECT ACCT_CD, LEVL                    '
            + '                                            FROM GCCACCTT                         '
            + '                                           WHERE ACCT_CD = ''' + w_acct_cd[iLp] + ''' '
            + '                                        ) BB,                                     '
            + '                                        ( SELECT ACCT_CD FROM GCCACCTT            '
            + '                                           WHERE IN_ACCT_YN = ''Y''               '
            + '                                             AND BUD_CD IS NOT NULL               '
            + '                                        ) CC                                      '
            + '                        WHERE BB.ACCT_CD = (CASE BB.LEVL WHEN 0 THEN AA.ACCT0     '
            + '                                                         WHEN 1 THEN AA.ACCT1     '
            + '                                                         WHEN 2 THEN AA.ACCT2     '
            + '                                                         WHEN 3 THEN AA.ACCT3     '
            + '                                                         WHEN 4 THEN AA.ACCT4     '
            + '                                                         WHEN 5 THEN AA.ACCT5     '
            + '                                            END)                                  '
            + '                          AND AA.ACCT_CD != ''' + w_acct_cd[iLp] + '''                '
            + '                          AND AA.ACCT_CD = CC.ACCT_CD )                           '
            + '        OR (a.ACCT_CD = ''' + w_acct_cd[iLp] + ''' ) )                                '
            + '   AND c.DEPT_CD = a.COST_UNT                                                     '
            + '   AND c.HSP_CLS LIKE rtrim(''' + w_hospi + ''') || ''%''                             ';
         Open;
         w_pre_bud := FloatToStr(StrToFloatDef(Fields[0].AsString, 0));
         w_curr_bud := FloatToStr(StrToFloatDef(Fields[1].AsString, 0));

         if RecordCount > 0 then
         begin
            // 작업테이블에 쓰기
            try
               Close;
               Sql.Clear;
               SQL.Text := 'INSERT INTO GCBGLIST                 '
                  + '    (   JOB_DTE                      '
                  + '      , JOB_KBN                      '
                  + '      , ACCT_CD                      '
                  + '      , PRE_BUD                      '
                  + '      , CURR_BUD                     '
                  + '    )                                '
                  + '      VALUES                         '
                  + '    (  rtrim(''' + w_job_dte + ''') '
                  + '     , rtrim(''' + w_kbn + ''') '
                  + '     , rtrim(''' + w_acct_cd[iLp] + ''') '
                  + '     , ' + w_pre_bud
                  + '     , ' + w_curr_bud
                  + '    )                                ';
               ExecSql;
            except
               on E: Exception do
               begin
                  wRc := rollback_work(wADOQuery);
                  wADOQuery.Destroy;
                  MessageDlgTimer('재무재표 작업테이블에 입력시 오류가 발생했습니다.' + #13#10 + '[' + E.Message + ']');
                  Exit;
               end;
            end;
         end;                                     // if
      end;                                        // for

      // 대차대조표인 경우 처리
      if (w_kbn = 'BS') then
      begin
         // 차기이월잉여금 금액을 구하기 위함.
         Close;
         Sql.Clear;
         SQL.Text := 'SELECT ISNULL(SUM(CASE ACCT_CD WHEN ''10000'' THEN 1 ELSE (-1) END * PRE_BUD), 0),  '
            + '       ISNULL(SUM(CASE ACCT_CD WHEN ''10000'' THEN 1 ELSE (-1) END * CURR_BUD),0)   '
            + '  FROM GCBGLIST                                                                     '
            + ' WHERE JOB_DTE = ''' + w_job_dte + '''                                                  '
            + '   AND ACCT_CD in (''10000'', ''20000'', ''30000'')                                 ';
         Open;
         w_pre_bud := Fields[0].AsString;
         w_curr_bud := Fields[1].AsString;

         // 작업테이블에 차기이월잉여금이 있는지 확인한다.
         Close;
         Sql.Clear;
         SQL.Text := 'SELECT COUNT(1) FROM GCBGLIST      '
            + ' WHERE JOB_DTE = ''' + w_job_dte + ''' '
            + '   AND ACCT_CD = ''32210''         ';
         Open;
         if Fields[0].AsInteger > 0 then
         begin
            try
               Close;
               Sql.Clear;
               SQL.Text := 'UPDATE GCBGLIST                    '
                  + '   SET PRE_BUD  = ' + w_pre_bud
                  + '     , CURR_BUD = ' + w_curr_bud
                  + ' WHERE JOB_DTE = ''' + w_job_dte + ''' '
                  + '   AND ACCT_CD = ''32210''         ';
               ExecSql;
            except
               on E: Exception do
               begin
                  wRc := rollback_work(wADOQuery);
                  wADOQuery.Destroy;
                  MessageDlgTimer('재무재표 작업테이블에 차이이월잉여금금액 수정시 오류가 발생했습니다.' + #13#10 + '[' + E.Message + ']');
                  Exit;
               end;
            end;
         end
         else
         begin
            try
               Close;
               Sql.Clear;
               SQL.Text := ' INSERT INTO GCBGLIST                '
                  + '          ( JOB_DTE                  '
                  + '          , JOB_KBN                  '
                  + '          , ACCT_CD                  '
                  + '          , PRE_BUD                  '
                  + '          , CURR_BUD                 '
                  + '          )                          '
                  + '      VALUES                         '
                  + '          ( rtrim(''' + w_job_dte + ''') '
                  + '          , rtrim(''' + w_kbn + ''') '
                  + '          , ''32210''                '
                  + '          , ' + w_pre_bud
                  + '          , ' + w_curr_bud
                  + '          )                          ';
               ExecSql;
            except
               on E: Exception do
               begin
                  wRc := rollback_work(wADOQuery);
                  wADOQuery.Destroy;
                  MessageDlgTimer('재무재표 작업테이블에 차이이월잉여금금액 입력시 오류가 발생했습니다.' + #13#10 + '[' + E.Message + ']');
                  Exit;
               end;
            end;
         end;

         // 작업테이블에 이익잉여금이 있는지 확인한다.
         Close;
         Sql.Clear;
         SQL.Text := 'SELECT COUNT(1) FROM GCBGLIST      '
            + ' WHERE JOB_DTE = ''' + w_job_dte + ''' '
            + '   AND ACCT_CD = ''32200''         ';
         Open;
         if Fields[0].AsInteger > 0 then
         begin
            try
               Close;
               Sql.Clear;
               SQL.Text := 'UPDATE GCBGLIST                    '
                  + '   SET PRE_BUD  = ' + w_pre_bud
                  + '     , CURR_BUD = ' + w_curr_bud
                  + ' WHERE JOB_DTE = ''' + w_job_dte + ''' '
                  + '   AND ACCT_CD = ''32200''         ';
               ExecSql;
            except
               on E: Exception do
               begin
                  wRc := rollback_work(wADOQuery);
                  wADOQuery.Destroy;
                  MessageDlgTimer('재무재표 작업테이블에 이익잉여금금액 수정시 오류가 발생했습니다.' + #13#10 + '[' + E.Message + ']');
                  Exit;
               end;
            end;
         end
         else
         begin
            try
               Close;
               Sql.Clear;
               SQL.Text := ' INSERT INTO GCBGLIST                '
                  + '          ( JOB_DTE                  '
                  + '          , JOB_KBN                  '
                  + '          , ACCT_CD                  '
                  + '          , PRE_BUD                  '
                  + '          , CURR_BUD                 '
                  + '          )                          '
                  + '      VALUES                         '
                  + '          ( rtrim(''' + w_job_dte + ''') '
                  + '          , rtrim(''' + w_kbn + ''') '
                  + '          , ''32200''                '
                  + '          , ' + w_pre_bud
                  + '          , ' + w_curr_bud
                  + '          )                          ';
               ExecSql;
            except
               on E: Exception do
               begin
                  wRc := rollback_work(wADOQuery);
                  wADOQuery.Destroy;
                  MessageDlgTimer('재무재표 작업테이블에 이익잉여금금액 입력시 오류가 발생했습니다.' + #13#10 + '[' + E.Message + ']');
                  Exit;
               end;
            end;
         end;

         // 작업테이블에 자본금이 있는지 확인한다.
         Close;
         Sql.Clear;
         SQL.Text := 'SELECT COUNT(1) FROM GCBGLIST      '
            + ' WHERE JOB_DTE = ''' + w_job_dte + ''' '
            + '   AND ACCT_CD = ''30000''         ';
         Open;
         if Fields[0].AsInteger > 0 then
         begin
            try
               Close;
               Sql.Clear;
               SQL.Text := 'UPDATE GCBGLIST                    '
                  + '   SET PRE_BUD  = ' + w_pre_bud
                  + '     , CURR_BUD = ' + w_curr_bud
                  + ' WHERE JOB_DTE = ''' + w_job_dte + ''' '
                  + '   AND ACCT_CD = ''30000''         ';
               ExecSql;
            except
               on E: Exception do
               begin
                  wRc := rollback_work(wADOQuery);
                  wADOQuery.Destroy;
                  MessageDlgTimer('재무재표 작업테이블에 자본금액 수정시 오류가 발생했습니다.' + #13#10 + '[' + E.Message + ']');
                  Exit;
               end;
            end;
         end
         else
         begin
            try
               Close;
               Sql.Clear;
               SQL.Text := ' INSERT INTO GCBGLIST                '
                  + '          ( JOB_DTE                  '
                  + '          , JOB_KBN                  '
                  + '          , ACCT_CD                  '
                  + '          , PRE_BUD                  '
                  + '          , CURR_BUD                 '
                  + '          )                          '
                  + '      VALUES                         '
                  + '          ( rtrim(''' + w_job_dte + ''') '
                  + '          , rtrim(''' + w_kbn + ''') '
                  + '          , ''30000''                '
                  + '          , ' + w_pre_bud
                  + '          , ' + w_curr_bud
                  + '          )                          ';
               ExecSql;
            except
               on E: Exception do
               begin
                  wRc := rollback_work(wADOQuery);
                  wADOQuery.Destroy;
                  MessageDlgTimer('재무재표 작업테이블에 자본금액 입력시 오류가 발생했습니다.' + #13#10 + '[' + E.Message + ']');
                  Exit;
               end;
            end;
         end;
      end
         // 손익계산서일경우는 사업이익/경상이익/당기순이익을 구한다
      else
         if (w_kbn = 'PL') then
      begin
         // 의료이익의 금액을 구한다.
         Close;
         Sql.Clear;
         SQL.Text := 'SELECT ISNULL(SUM(CASE ACCT_CD WHEN ''40000'' THEN 1 ELSE (-1) END  * PRE_BUD),0),  '
            + '       ISNULL(SUM(CASE ACCT_CD WHEN ''40000'' THEN 1 ELSE (-1) END  * CURR_BUD),0)  '
            + '  FROM GCBGLIST                                                                     '
            + ' WHERE JOB_DTE = ''' + w_job_dte + '''                                                  '
            + '   AND ACCT_CD in (''40000'', ''50000'')                                            ';
         Open;
         w_pre_bud := Fields[0].AsString;
         w_curr_bud := Fields[1].AsString;

         // 의료이익계정 추가등록
         try
            Close;
            Sql.Clear;
            SQL.Text := ' INSERT INTO GCBGLIST                '
               + '          ( JOB_DTE                  '
               + '          , JOB_KBN                  '
               + '          , ACCT_CD                  '
               + '          , PRE_BUD                  '
               + '          , CURR_BUD                 '
               + '          )                          '
               + '      VALUES                         '
               + '          ( rtrim(''' + w_job_dte + ''') '
               + '          , rtrim(''' + w_kbn + ''') '
               + '          , ''59999''                '
               + '          , ' + w_pre_bud
               + '          , ' + w_curr_bud
               + '          )                          ';
            ExecSql;
         except
            on E: Exception do
            begin
               wRc := rollback_work(wADOQuery);
               wADOQuery.Destroy;
               MessageDlgTimer('재무재표 작업테이블에 의료이익금액 입력시 오류가 발생했습니다.' + #13#10 + '[' + E.Message + ']');
               Exit;
            end;
         end;

         // 경상이익의 금액을 구한다.
         Close;
         Sql.Clear;
         SQL.Text := 'SELECT ISNULL(SUM(CASE ACCT_CD WHEN ''70000'' THEN (-1) ELSE 1 END  * PRE_BUD),0),  '
            + '       ISNULL(SUM(CASE ACCT_CD WHEN ''70000'' THEN (-1) ELSE 1 END  * CURR_BUD),0)  '
            + '  FROM GCBGLIST                                                                     '
            + ' WHERE JOB_DTE = ''' + w_job_dte + '''                                                 '
            + '   AND ACCT_CD IN (''59999'',''60000'',''70000'')                                   ';
         Open;
         w_pre_bud := Fields[0].AsString;
         w_curr_bud := Fields[1].AsString;

         // 경상이익계정 추가등록
         try
            Close;
            Sql.Clear;
            SQL.Text := ' INSERT INTO GCBGLIST                '
               + '          ( JOB_DTE                  '
               + '          , JOB_KBN                  '
               + '          , ACCT_CD                  '
               + '          , PRE_BUD                  '
               + '          , CURR_BUD                 '
               + '          )                          '
               + '      VALUES                         '
               + '          ( rtrim(''' + w_job_dte + ''') '
               + '          , rtrim(''' + w_kbn + ''') '
               + '          , ''79999''                '
               + '          , ' + w_pre_bud
               + '          , ' + w_curr_bud
               + '          )                          ';
            ExecSql;
         except
            on E: Exception do
            begin
               wRc := rollback_work(wADOQuery);
               wADOQuery.Destroy;
               MessageDlgTimer('재무재표 작업테이블에 경상이익금액 입력시 오류가 발생했습니다.' + #13#10 + '[' + E.Message + ']');
               Exit;
            end;
         end;

         // 당기순이익의 금액을 구한다.
         Close;
         Sql.Clear;
         SQL.Text := 'SELECT ISNULL(SUM(CASE ACCT_CD WHEN ''90000'' THEN (-1) ELSE 1 END  * PRE_BUD),0),  '
            + '       ISNULL(SUM(CASE ACCT_CD WHEN ''90000'' THEN (-1) ELSE 1 END  * CURR_BUD),0)  '
            + '  FROM GCBGLIST                                                                     '
            + ' WHERE JOB_DTE = ''' + w_job_dte + '''                                                 '
            + '   AND ACCT_CD IN (''79999'',''80000'',''90000'')                                   ';
         Open;
         w_pre_bud := Fields[0].AsString;
         w_curr_bud := Fields[1].AsString;

         // 당기순이익계정 추가등록
         try
            Close;
            Sql.Clear;
            SQL.Text := ' INSERT INTO GCBGLIST                '
               + '          ( JOB_DTE                  '
               + '          , JOB_KBN                  '
               + '          , ACCT_CD                  '
               + '          , PRE_BUD                  '
               + '          , CURR_BUD                 '
               + '          )                          '
               + '      VALUES                         '
               + '          ( rtrim(''' + w_job_dte + ''') '
               + '          , rtrim(''' + w_kbn + ''') '
               + '          , ''99999''                '
               + '          , ' + w_pre_bud
               + '          , ' + w_curr_bud
               + '          )                          ';
            ExecSql;
         except
            on E: Exception do
            begin
               wRc := rollback_work(wADOQuery);
               wADOQuery.Destroy;
               MessageDlgTimer('재무재표 작업테이블에 당기순이익금액 입력시 오류가 발생했습니다.' + #13#10 + '[' + E.Message + ']');
               Exit;
            end;
         end;
      end;                                        // PL

      // 차감대상 계정 계산및 자료 select 함수 호출- select_list */
      // 차감대상계정이 있는 계정과목을 select 합니다
      Close;
      Sql.Clear;
      SQL.Text := 'SELECT cc.MSTER_CD  MSTER_CD,                                                                  '
         + '       aa.ACCT_CD   ACCT_CD,                                                                   '
         + '       aa.PRE_BUD   PRE_BUD,                                                                   '
         + '       aa.CURR_BUD  CURR_BUD                                                                   '
         + '  FROM GCCACCTT cc ,                                                                           '
         + '     ( SELECT ACCT_CD ,                                                                        '
         + '              PRE_BUD ,                                                                        '
         + '              CURR_BUD                                                                         '
         + '         FROM GCBGLIST                                                                         '
         + '        WHERE JOB_DTE = ''' + w_job_dte + ''') aa                                                  '
         + ' WHERE aa.ACCT_CD = cc.ACCT_CD                                                                 '
         + '   AND ISNULL(cc.BS_YN, ''*'') LIKE (CASE ''' + w_kbn + ''' WHEN ''BS'' THEN ''Y'' ELSE ''%'' END) '
         + '   AND ISNULL(cc.PL_YN, ''*'') LIKE (CASE ''' + w_kbn + ''' WHEN ''PL'' THEN ''Y'' ELSE ''%'' END) '
         + '   AND cc.MSTER_CD IS NOT NULL                                                                 ';
      Open;

      if RecordCount > 0 then
      begin
         iRecCnt := RecordCount;
         s_mster_cd := VarArrayCreate([0, iRecCnt - 1], VarOleStr);
         s_acct_cd := VarArrayCreate([0, iRecCnt - 1], VarOleStr);
         s_pre_bud := VarArrayCreate([0, iRecCnt - 1], VarOleStr);
         s_curr_bud := VarArrayCreate([0, iRecCnt - 1], VarOleStr);
         iLp := 0;

         while not eof do
         begin
            s_mster_cd[iLp] := FieldByName('MSTER_CD').AsString;
            s_acct_cd[iLp] := FieldByName('ACCT_CD').AsString;
            s_pre_bud[iLp] := FormatFloat('0', FieldByName('PRE_BUD').AsFloat);
            s_curr_bud[iLp] := FormatFloat('0', FieldByName('CURR_BUD').AsFloat);

            Next;
            Inc(iLp);
         end;

         (*차감대상계정의 MSTER_CD계정금액 차감  *)
         llRc := calc_listamt(w_year, w_kbn, w_hospi, w_job_dte, iRecCnt);
         if llRc < 1 then
         begin
            Exit;
         end;
      end;

      {*****************************************************/
      /* 전체계정에대한 발생금액을 구하는 InLine_View      */
      /*****************************************************}
      Close;
      Sql.Clear;
      SQL.ADD('  SELECT A.INY        INY      ,                                                                                     ');
      SQL.ADD('         A.CD_PLAC    CD_PLAC  ,                                                                                     ');
      SQL.ADD('         A.ACCT_BLN   ACCT_BLN ,                                                                                     ');
      SQL.ADD('         A.MSTER_CD   MSTER_CD ,                                                                                     ');
      SQL.ADD('         A.ACCT_CD    ACCT_CD  ,                                                                                     ');
      SQL.ADD('         A.ACCT_CDNM  ACCT_CDNM,                                                                                     ');
      SQL.ADD('         A.LEVL       LEVL     ,                                                                                     ');
      SQL.ADD('         (case when A.INY=''Y'' then A.PRE_BUD  else (-1 * A.PRE_BUD)  end)                             PRE_BUD,     ');
      SQL.ADD('         (case when A.INY=''Y'' then A.CURR_BUD else (-1 * A.CURR_BUD) end)                             CURR_BUD     ');
      SQL.ADD('   FROM                                                                                                              ');
      (*****************************************************
         전체계정에대한 발생금액을 구하는 INLINE_VIEW => A
       *****************************************************)
      SQL.ADD('        (SELECT /*+ RULE */                                                                                          ');
      SQL.ADD('                (case when CC.MSTER_CD is NULL then ''Y'' else ''N'' end)     INY,                                   ');
      SQL.ADD('                (case when CC.MSTER_CD is NULL then (case when CC.ACCT_BLN=(case when ''' + w_kbn + '''=''BS'' then 1 else 5 end) then ''D'' else ''C'' end) ');
      SQL.ADD('                                  else DD.CD_YN end) CD_PLAC,                                                                              ');
      SQL.ADD('                (case when CC.MSTER_CD is NULL then (case when CC.ACCT_CD=''99999'' then CC.ACCT_CD || ''99''                              ');
      SQL.ADD('                                                           else (case when (CC.LEVL =0 and ''' + w_kbn + '''=''BS'') then  convert(varchar,CC.ACCT_BLN) ||''9''  ');
      SQL.ADD('                                                                      else convert(varchar,CC.ACCT_BLN) end) end)                          ');
      SQL.ADD('                      else convert(varchar, DD.ACCT_BLN ) end ) ACCT_BLN,                                                                  ');
      SQL.ADD('                (case when CC.MSTER_CD is NULL then CC.ACCT_CD else CC.MSTER_CD || ''999'' end)    MSTER_CD,                               ');
      SQL.ADD('                (case when CC.LEVL= 0 then '''' else CC.ACCT_CD end) ACCT_CD,                                                              ');
      SQL.ADD('                (case when (CC.LEVL =0 and ''' + w_kbn + '''=''BS'') then CC.ACCT_NM ||''총계''                                             ');
      SQL.ADD('                      else  CC.ACCT_CD||replicate('' '',7-LEN(CC.ACCT_CD)) || CC.ACCT_NM end)  ACCT_CDNM,                                  ');
      SQL.ADD('                CC.LEVL   LEVL ,                                                                                                           ');
      SQL.ADD('                CC.CD_YN  CD_YN,                                                                                                           ');
      SQL.ADD('                FLOOR(ISNULL(AA.PRE_BUD,  0))  PRE_BUD,                                                                                    ');
      SQL.ADD('                FLOOR(ISNULL(AA.CURR_BUD, 0))  CURR_BUD                                                                                    ');
      SQL.ADD('       FROM  GCCACCTT  CC,                                                                                                                 ');
      (* 일반계정을 가져오기위해  *)
      SQL.ADD('             (SELECT ACCT_CD, LEVL, ACCT_BLN, CD_YN                                                                                        ');
      SQL.ADD('                FROM (                                                                                                                     ');
      SQL.ADD('                       SELECT A.ACCT_CD    ACCT_CD,                                                                                        ');
      SQL.ADD('          	                   A.LEVL       LEVL   ,                                                                                        ');
      SQL.ADD('          	                   B.ACCT_BLN   ACCT_BLN,                                                                                       ');
      SQL.ADD('          	                   B.CD_YN      CD_YN,                                                                                          ');
      SQL.ADD('                              B.ACCT_CD    MSTER_CD,                                                                                       ');
      SQL.ADD('                              B.LEVL       MSTER_LEVL                                                                                      ');
      SQL.ADD('                         FROM GCCACCTT  A,                                                                                                 ');
      SQL.ADD('                              (SELECT ACCT_CD, ACCT_BLN, CD_YN, LEVL                                                                       ');
      SQL.ADD('                                 FROM GCCACCTT                                                                                             ');
      SQL.ADD('                                WHERE LEVL <= 3)  B                                                                                        ');
      SQL.ADD('                        WHERE B.ACCT_CD =* A.MSTER_CD                                                                                      ');
      SQL.ADD('                          AND A.LEVL <= (case when A.MSTER_CD = A.ACCT_CD then 0 else 3 end) ) KK ) DD,                                    ');
      SQL.ADD('            (SELECT ACCT_CD,                                                                                                               ');
      SQL.ADD('                    ISNULL(SUM(PRE_BUD/1000),0)   PRE_BUD,                                                                                 ');
      SQL.ADD('                    ISNULL(SUM(CURR_BUD/1000),0)  CURR_BUD                                                                                 ');
      SQL.ADD('               FROM GCBGLIST                                                                                                               ');
      SQL.ADD('              WHERE JOB_DTE = ''' + w_job_dte + '''                                                                                        ');
      SQL.ADD('              GROUP BY ACCT_CD             ) AA                                                                                            ');
      SQL.ADD('         WHERE AA.ACCT_CD =* CC.ACCT_CD                                                                                                    ');
      SQL.ADD('           AND DD.ACCT_CD =  CC.ACCT_CD                                                                                                    ');
      SQL.ADD('           AND isnull(CC.BS_YN, ''*'') LIKE (case when ''' + w_kbn + ''' =''BS'' then ''Y'' else ''%'' end)                                 ');
      SQL.ADD('           AND isnull(CC.PL_YN, ''*'') LIKE (case when ''' + w_kbn + ''' =''PL'' then ''Y'' else ''%'' end) )  A,                           ');
      (****************************************************
       * 차감계정에대한 발생금액을 구하는 INLINE_VIEW => B *
       *****************************************************)
      SQL.ADD('       (SELECT  /*+ RULE */                                                                                                                ');
      SQL.ADD('               CC.MSTER_CD            MSTER_CD,                                                                                            ');
      SQL.ADD('               FLOOR(ISNULL(SUM(PRE_BUD/1000),  0))  PRE_BUD,                                                                              ');
      SQL.ADD('               FLOOR(ISNULL(SUM(CURR_BUD/1000), 0))  CURR_BUD                                                                              ');
      SQL.ADD('         FROM GCCACCTT  CC ,                                                                                                               ');
      SQL.ADD('           ( SELECT ACCT_CD,                                                                                                               ');
      SQL.ADD('                    ISNULL(SUM(PRE_BUD/1000),0)   PRE_BUD,                                                                                 ');
      SQL.ADD('                    ISNULL(SUM(CURR_BUD/1000),0)  CURR_BUD                                                                                 ');
      SQL.ADD('               FROM GCBGLIST                                                                                                               ');
      SQL.ADD('              WHERE JOB_DTE = ''' + w_job_dte + '''                                                                                        ');
      SQL.ADD('              GROUP BY ACCT_CD   ) AA                                                                                                      ');
      SQL.ADD('        WHERE AA.ACCT_CD =* CC.ACCT_CD                                                                                                     ');
      SQL.ADD('          AND isnull(CC.BS_YN, ''*'') LIKE (case when ''' + w_kbn + ''' =''BS'' then ''Y'' else ''%'' end)                                  ');
      SQL.ADD('          AND isnull(CC.PL_YN, ''*'') LIKE (case when ''' + w_kbn + ''' =''PL'' then ''Y'' else ''%'' end)                                  ');
      SQL.ADD('          AND CC.MSTER_CD IN (SELECT ACCT_CD                                                                                               ');
      SQL.ADD('                                FROM GCCACCTT                                                                                              ');
      SQL.ADD('                               WHERE LEVL <= 3)                                                                                            ');
      SQL.ADD('        GROUP BY CC.MSTER_CD ) B                                                                                                           ');
      SQL.ADD('  WHERE B.MSTER_CD =* A.ACCT_CD                                                                                                            ');
      SQL.ADD('  ORDER BY  (case when ''' + w_kbn + ''' =''BS'' then ACCT_BLN else '''' end), MSTER_CD, ACCT_CD                                            ');
      Open;
      First;
      iRecCnt := RecordCount;
      levl := VarArrayCreate([0, iRecCnt - 1], VarOleStr);
      acct_cd := VarArrayCreate([0, iRecCnt - 1], VarOleStr);
      acct_cdnm := VarArrayCreate([0, iRecCnt - 1], VarOleStr);
      pre_bud := VarArrayCreate([0, iRecCnt - 1], VarOleStr);
      curr_bud := VarArrayCreate([0, iRecCnt - 1], VarOleStr);

      iRecCnt := 0;
      while not eof do
      begin
         levl[iRecCnt] := FieldByName('LEVL').AsString;
         acct_cd[iRecCnt] := FieldByName('ACCT_CD').AsString;
         acct_cdnm[iRecCnt] := FieldByName('ACCT_CDNM').AsString;
         pre_bud[iRecCnt] := FormatFloat('0', FieldByName('PRE_BUD').AsFloat);
         curr_bud[iRecCnt] := FormatFloat('0', FieldByName('CURR_BUD').AsFloat);

         Next;
         Inc(iRecCnt);
      end;
   end;

   wRc := commit_work(wADOQuery);
   wADOQuery.Destroy;
   Result := iRecCnt;
end;

(*차감대상계정의 MSTER_CD계정금액 차감 *)

function calc_listamt(s_curr_yr, s_kbn, s_hospi, s_job_dte: string; Acnt: Integer): Integer;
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
      ADOQuery9.Connection := GCCmnDMS.ADOConnection1;

      with ADOQuery9 do
      begin
         for liInx := 0 to Acnt - 1 do
         begin
            Close;
            SQL.Clear;
            SQL.Text := ' SELECT COUNT(1)   CNT                                                   '
               + '   FROM GCCACCTT                                                         '
               + '  WHERE ACCT_CD IN (SELECT AA.ACCT_CD                                    '
               + '                    FROM GCCACCTT_CON AA,                                '
               + '                        (SELECT ACCT_CD, LEVL                            '
               + '                           FROM GCCACCTT                                 '
               + '                          WHERE ACCT_CD = ''' + s_acct_cd[liInx] + ''' ) BB  '
               + '                  WHERE BB.ACCT_CD = (CASE BB.LEVL WHEN 0 THEN AA.ACCT0  '
               + '                                                   WHEN 1 THEN AA.ACCT1  '
               + '                                                   WHEN 2 THEN AA.ACCT2  '
               + '                                                   WHEN 3 THEN AA.ACCT3  '
               + '                                                   WHEN 4 THEN AA.ACCT4  '
               + '                                                   WHEN 5 THEN AA.ACCT5  '
               + '                                       END)                              '
               + '                  and AA.ACCT_CD !=  ''' + s_acct_cd[liInx] + ''')           '
               + '  AND MSTER_CD IN (SELECT ACCT_CD                                        '
               + '                     FROM GCCACCTT                                       '
               + '                    WHERE LEVL <= 3)                                     ';

            Open;
            if FieldByName('CNT').AsInteger > 0 then
               Continue;

            Close;
            SQL.Clear;
            lsStep := 'Master계정(' + s_mster_cd[liInx] + ')의 상위계정들에 대하여 해당 발생금액 차감';
            SQL.Text := ' update GCBGLIST                                                                                       '
               + '    set PRE_BUD  = isnull(PRE_BUD,0)  - convert(float, ''' + s_pre_bud[liInx] + ''')                  '
               + '      , CURR_BUD = isnull(CURR_BUD,0) - convert(float, ''' + s_curr_bud[liInx] + ''')                  '
               + ' where JOB_DTE  = ''' + s_job_dte + '''                                                                '
               + '   and ACCT_CD   IN ( select AA.ACCT_CD                                                                '
               + '                        from GCCACCTT AA, GCCACCTT_CON BB                                              '
               + '                       where AA.ACCT_CD in (BB.ACCT0, BB.ACCT1,BB.ACCT2, BB.ACCT3,BB.ACCT4, BB.ACCT5)  '
               + '                         and BB.ACCT_CD  = ''' + s_mster_cd[liInx] + '''                               '
               + '                         and AA.ACCT_CD != ''' + s_mster_cd[liInx] + '''                               '
               // 자기상위계정에 대한 마스터계정은 제외해야 한다. (04-10-19)
            + '                         and not exists ( SELECT 1 FROM GCCACCTT WHERE MSTER_CD = AA.ACCT_CD) )        ';
            ExecSQL;

            Close;
            SQL.Clear;
            lsStep := '자기계정(' + w_acct_cd[liInx] + ')의 상위계정들에 대하여 해당 발생금액 차감';
            SQL.Text := ' update GCBGLIST                                                                                       '
               + '    set PRE_BUD  = isnull(PRE_BUD,0)  - convert(float, ''' + s_pre_bud[liInx] + ''')                  '
               + '      , CURR_BUD = isnull(CURR_BUD,0) - convert(float, ''' + s_curr_bud[liInx] + ''')                  '
               + ' where JOB_DTE  = ''' + s_job_dte + '''                                                                '
               + '   and ACCT_CD   IN ( select AA.ACCT_CD                                                                '
               + '                        from GCCACCTT AA, GCCACCTT_CON BB                                              '
               + '                       where AA.ACCT_CD in (BB.ACCT0, BB.ACCT1,BB.ACCT2, BB.ACCT3,BB.ACCT4, BB.ACCT5)  '
               + '                         and BB.ACCT_CD  = ''' + s_acct_cd[liInx] + '''                               '
               + '                         and AA.ACCT_CD != ''' + s_acct_cd[liInx] + '''                               '
               + '                         and AA.MSTER_CD is null        )                                              ';
            ExecSQL;
         end;
      end;

   except
      on E: Exception do
      begin
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         MessageDlgTimer(lsStep + E.Message);
         Exit;
      end;
   end;

   Result := 1;
end;

// 예산전용내역 수정/신규저장

function gca_p_saveGCBGTRDT(RecCnt: string;
   ifis_yr: Variant;
   ifis_month: Variant;
   icost_unt: Variant;
   ibud_cd: Variant;
   iacct_cd: Variant;
   ibud_seqno: Variant;
   iuserID: Variant;
   itrans_dte: Variant;
   itrans_seqno: Variant;
   itrans_mony: Variant;
   itrans_rsn: Variant;
   ito_cost_unt: Variant;
   ito_bud_cd: Variant;
   ito_acct_cd: Variant;
   ito_bud_seqno: Variant;
   iold_cost_unt: Variant;
   iold_bud_cd: Variant;
   iold_acct_cd: Variant;
   iold_bud_seqno: Variant;
   iold_trans_mony: Variant;
   var strSQL: string): Integer;
var
   wRc, iLp, iRecCnt: Integer;
   wADOQuery: TADOQuery;
   w_fis_yr: string;
   w_fis_month: string;
   w_cost_unt: string;
   w_bud_cd: string;
   w_acct_cd: string;
   w_bud_seqno: string;
   w_userID: string;
   w_trans_dte: string;
   w_trans_seqno: string;
   w_trans_mony: string;
   w_trans_rsn: string;
   w_to_cost_unt: string;
   w_to_bud_cd: string;
   w_to_acct_cd: string;
   w_to_bud_seqno: string;
   w_old_cost_unt: string;
   w_old_bud_cd: string;
   w_old_acct_cd: string;
   w_old_bud_seqno: string;
   w_old_trans_mony: string;
   w_mony: string;
   w_gubun: string;
begin
   try
      Result := 0;
      iReccnt := StrToInt(RecCnt);

      // ADOQuery Create
      wADOQuery := TADOQuery.Create(Application);
      wADOQuery.Connection := GCCmnDMS.ADOConnection1;

      // Transaction을 전체적으로 설정..JJY
      wRc := begin_work(wADOQuery);

      with wADOQuery do
      begin
         for iLp := 0 to iReccnt - 1 do
         begin
            if (ifis_yr[iLp] = NULL) or (ifis_yr[iLp] = '') then
               w_fis_yr := ''
            else
               w_fis_yr := ifis_yr[iLp];
            if (ifis_month[iLp] = NULL) or (ifis_month[iLp] = '') then
               w_fis_month := ''
            else
               w_fis_month := ifis_month[iLp];
            if (icost_unt[iLp] = NULL) or (icost_unt[iLp] = '') then
               w_cost_unt := ''
            else
               w_cost_unt := icost_unt[iLp];
            if (ibud_cd[iLp] = NULL) or (ibud_cd[iLp] = '') then
               w_bud_cd := ''
            else
               w_bud_cd := ibud_cd[iLp];
            if (iacct_cd[iLp] = NULL) or (iacct_cd[iLp] = '') then
               w_acct_cd := ''
            else
               w_acct_cd := iacct_cd[iLp];
            if (ibud_seqno[iLp] = NULL) or (ibud_seqno[iLp] = '') then
               w_bud_seqno := ''
            else
               w_bud_seqno := ibud_seqno[iLp];
            if (iuserID[iLp] = NULL) or (iuserID[iLp] = '') then
               w_userID := ''
            else
               w_userID := iuserID[iLp];
            if (itrans_dte[iLp] = NULL) or (itrans_dte[iLp] = '') then
               w_trans_dte := ''
            else
               w_trans_dte := itrans_dte[iLp];
            if (itrans_seqno[iLp] = NULL) or (itrans_seqno[iLp] = '') then
               w_trans_seqno := ''
            else
               w_trans_seqno := itrans_seqno[iLp];
            if (itrans_mony[iLp] = NULL) or (itrans_mony[iLp] = '') then
               w_trans_mony := ''
            else
               w_trans_mony := itrans_mony[iLp];
            if (itrans_rsn[iLp] = NULL) or (itrans_rsn[iLp] = '') then
               w_trans_rsn := ''
            else
               w_trans_rsn := itrans_rsn[iLp];
            if (ito_cost_unt[iLp] = NULL) or (ito_cost_unt[iLp] = '') then
               w_to_cost_unt := ''
            else
               w_to_cost_unt := ito_cost_unt[iLp];
            if (ito_bud_cd[iLp] = NULL) or (ito_bud_cd[iLp] = '') then
               w_to_bud_cd := ''
            else
               w_to_bud_cd := ito_bud_cd[iLp];
            if (ito_acct_cd[iLp] = NULL) or (ito_acct_cd[iLp] = '') then
               w_to_acct_cd := ''
            else
               w_to_acct_cd := ito_acct_cd[iLp];
            if (ito_bud_seqno[iLp] = NULL) or (ito_bud_seqno[iLp] = '') then
               w_to_bud_seqno := ''
            else
               w_to_bud_seqno := ito_bud_seqno[iLp];
            if (iold_cost_unt[iLp] = NULL) or (iold_cost_unt[iLp] = '') then
               w_old_cost_unt := ''
            else
               w_old_cost_unt := iold_cost_unt[iLp];
            if (iold_bud_cd[iLp] = NULL) or (iold_bud_cd[iLp] = '') then
               w_old_bud_cd := ''
            else
               w_old_bud_cd := iold_bud_cd[iLp];
            if (iold_acct_cd[iLp] = NULL) or (iold_acct_cd[iLp] = '') then
               w_old_acct_cd := ''
            else
               w_old_acct_cd := iold_acct_cd[iLp];
            if (iold_bud_seqno[iLp] = NULL) or (iold_bud_seqno[iLp] = '') then
               w_old_bud_seqno := '0'
            else
               w_old_bud_seqno := iold_bud_seqno[iLp];
            if (iold_trans_mony[iLp] = NULL) or (iold_trans_mony[iLp] = '') then
               w_old_trans_mony := '0'
            else
               w_old_trans_mony := iold_trans_mony[iLp];

            // 신규일경우
            if (w_trans_seqno = '') then
            begin
               // 계정이 아예 바뀐 경우 : 10
               if (Copy(w_acct_cd, 1, 3) <> Copy(w_to_acct_cd, 1, 3)) then
                  w_gubun := '10'
                     // 계정뒷자리나 부서가 바뀐 경우 : 20
               else
                  if (w_acct_cd <> w_to_acct_cd) then
                  w_gubun := '20'
                     // 계정은 같고 부서만 바뀐 경우
               else
                  w_gubun := '30';

               // 전용번호를 딴다. (05-01-13)
               Close;
               Sql.Clear;
               SQL.Text := 'SELECT ISNULL(MAX(TRANS_SEQNO),''0'') TRANS_SEQNO'
                  + '  FROM GCBGTRDT                                  '
                  + ' WHERE FIS_YR    = ''' + w_fis_yr + '''       '
                  + '   AND FIS_MONTH = ''' + w_fis_month + '''       '
                  + '   AND TRANS_DTE = ''' + w_trans_dte + '''       ';

               Open;

               w_trans_seqno := Format('%5.5d', [StrToInt(FieldByName('TRANS_SEQNO').AsString) + 1]);

               try
                  Close;
                  Sql.Clear;
                  SQL.Text := 'INSERT INTO GCBGTRDT     '
                     + ' ( FIS_YR                '
                     + ' , FIS_MONTH             '
                     + ' , COST_UNT              '
                     + ' , BUD_CD                '
                     + ' , ACCT_CD               '
                     + ' , BUD_SEQNO             '
                     + ' , HOSPI                 '
                     + ' , REGDTE                '
                     + ' , REG_USR               '
                     + ' , TRANS_DTE             '
                     + ' , TRANS_SEQNO           '
                     + ' , TRANS_MONY            '
                     + ' , TRANS_RSN             '
                     + ' , TO_COST_UNT           '
                     + ' , TO_BUD_CD             '
                     + ' , TO_ACCT_CD            '
                     + ' , TO_BUD_SEQNO          '
                     + ' , GUBUN )               '
                     + ' VALUES                  '
                     + ' ( rtrim(''' + w_fis_yr + ''') '
                     + ' , rtrim(''' + w_fis_month + ''') '
                     + ' , rtrim(''' + w_cost_unt + ''') '
                     + ' , rtrim(''' + w_bud_cd + ''') '
                     + ' , rtrim(''' + w_acct_cd + ''') '
                     + ' , ' + w_bud_seqno
                     + ' , ''1''                            '
                     + ' , CONVERT(VARCHAR(8),GETDATE(),112)'
                     + ' , rtrim(''' + gUserID + ''') '
                     + ' , rtrim(''' + w_trans_dte + ''') '
                     + ' , rtrim(''' + w_trans_seqno + ''') '
                     + ' , ' + w_trans_mony
                     + ' , rtrim(''' + w_trans_rsn + ''') '
                     + ' , rtrim(''' + w_to_cost_unt + ''') '
                     + ' , rtrim(''' + w_to_bud_cd + ''') '
                     + ' , rtrim(''' + w_to_acct_cd + ''') '
                     + ' , rtrim(''' + w_to_bud_seqno + ''') '
                     + ' , rtrim(''' + w_gubun + '''))';

                  strSQL := strSQL + SQL.Text;

                  ExecSql;
               except
                  on E: Exception do
                  begin
                     wRc := rollback_work(wADOQuery);
                     wADOQuery.Destroy;
                     MessageDlgTimer('전용정보 신규등록시 오류발생했습니다...' + #13#10 + '[' + E.Message + ']');
                     Exit;
                  end;
               end;
            end
            else
            begin
               try
                  Close;
                  Sql.Clear;
                  SQL.Text := ' UPDATE GCBGTRDT '
                     + '    SET TRANS_MONY   = ' + w_trans_mony
                     + '      , TRANS_RSN    = rtrim(''' + w_trans_rsn + ''') '
                     + '      , TO_BUD_CD    = rtrim(''' + w_to_bud_cd + ''') '
                     + '      , TO_COST_UNT  = rtrim(''' + w_to_cost_unt + ''') '
                     + '      , TO_ACCT_CD   = rtrim(''' + w_to_acct_cd + ''') '
                     + '      , TO_BUD_SEQNO = rtrim(''' + w_to_bud_seqno + ''') '
                     + '  WHERE FIS_YR       = rtrim(''' + w_fis_yr + ''') '
                     + '    AND FIS_MONTH    = rtrim(''' + w_fis_month + ''') '
                     + '    AND COST_UNT     = rtrim(''' + w_cost_unt + ''') '
                     + '    AND BUD_CD       = rtrim(''' + w_bud_cd + ''') '
                     + '    AND ACCT_CD      = rtrim(''' + w_acct_cd + ''') '
                     + '    AND BUD_SEQNO    = 1 '
                     + '    AND TRANS_DTE    = rtrim(''' + w_trans_dte + ''') '
                     + '    AND TRANS_SEQNO  = rtrim(''' + w_trans_seqno + ''') ';
                  strSQL := strSQL + SQL.Text;

                  ExecSql;
               except
                  on E: Exception do
                  begin
                     wRc := rollback_work(wADOQuery);
                     wADOQuery.Destroy;
                     MessageDlgTimer('전용정보 수정시 오류발생했습니다...' + #13#10 + '[' + E.Message + ']');
                     Exit;
                  end;
               end;
            end;

            // From은 금액을 더해주고 To는 금액을 빼줘야 함.
            w_mony := FloatToStr(StrToFloat(w_old_trans_mony) - StrToFloat(w_trans_mony));

            Close;
            Sql.Clear;
            SQL.Text := ' SELECT * FROM GCBGEXTT '
               + '  WHERE FIS_YR    = rtrim(''' + w_fis_yr + ''') '
               + '    AND COST_UNT  = rtrim(''' + w_cost_unt + ''') '
               + '    AND BUD_CD    = rtrim(''' + w_bud_cd + ''') '
               + '    AND ACCT_CD   = rtrim(''' + w_acct_cd + ''') '
               + '    AND BUD_SEQNO = 1                               '
               + '    AND FIS_MONTH = rtrim(''' + w_fis_month + ''') ';
            strSQL := strSQL + SQL.Text;

            Open;
            if RecordCount > 0 then
            begin
               // 실행예산 테이블에 전용예산 정보 Update
               // 전용대상-from
               try
                  Close;
                  Sql.Clear;
                  SQL.Text := ' UPDATE GCBGEXTT '
                     + '    SET TRANS_BUD = ISNULL(TRANS_BUD, 0) + ' + w_mony
                     + '  WHERE FIS_YR    = rtrim(''' + w_fis_yr + ''') '
                     + '    AND COST_UNT  = rtrim(''' + w_cost_unt + ''') '
                     + '    AND BUD_CD    = rtrim(''' + w_bud_cd + ''') '
                     + '    AND ACCT_CD   = rtrim(''' + w_acct_cd + ''') '
                     + '    AND BUD_SEQNO = 1                               '
                     + '    AND FIS_MONTH = rtrim(''' + w_fis_month + ''') ';
                  strSQL := strSQL + SQL.Text;

                  ExecSql;
               except
                  on E: Exception do
                  begin
                     wRc := rollback_work(wADOQuery);
                     wADOQuery.Destroy;
                     MessageDlgTimer('실행예산테이블 전용대상-From 전용예산 수정시 오류발생했습니다...' + #13#10 + '[' + E.Message + ']');
                     Exit;
                  end;
               end;
            end
            else
            begin
               // 실행예산 테이블에 전용예산 정보 Insert
               // 전용대상-from
               try
                  Close;
                  Sql.Clear;
                  SQL.Text := ' INSERT INTO GCBGEXTT '
                     + ' ( FIS_YR             '
                     + ' , COST_UNT           '
                     + ' , BUD_CD             '
                     + ' , ACCT_CD            '
                     + ' , BUD_SEQNO          '
                     + ' , FIS_MONTH          '
                     + ' , TRANS_BUD          '
                     + ' , HOSPI)             '
                     + ' SELECT               '
                     + '   rtrim(''' + w_fis_yr + ''') '
                     + ' , rtrim(''' + w_cost_unt + ''') '
                     + ' , rtrim(''' + w_bud_cd + ''') '
                     + ' , rtrim(''' + w_acct_cd + ''') '
                     + ' , 1                               '
                     + ' , rtrim(''' + w_fis_month + ''') '
                     + ' , ' + FloatToStr(StrToFloat(w_trans_mony) * -1)
                     + ' , HSP_CLS                         '
                     + ' FROM CCDEPART                     '
                     + 'WHERE DEPT_CD = ''' + w_cost_unt + ''' ';
                  strSQL := strSQL + SQL.Text;

                  ExecSql;
               except
                  on E: Exception do
                  begin
                     wRc := rollback_work(wADOQuery);
                     wADOQuery.Destroy;
                     MessageDlgTimer('실행예산테이블 전용대상-From 전용예산 신규등록시 오류발생했습니다...' + #13#10 + '[' + E.Message + ']');
                     Exit;
                  end;
               end;
            end;

            // 전용대상 To부서나 To계정이 변경된 경우에만 변경전 자료에는 금액만 빼준다.
            if (w_to_cost_unt <> w_old_cost_unt) or (w_to_bud_cd <> w_old_bud_cd) or
               (w_to_acct_cd <> w_old_acct_cd) or (w_to_bud_seqno <> w_old_bud_seqno) then
            begin
               try
                  Close;
                  Sql.Clear;
                  SQl.Text := ' UPDATE GCBGEXTT   '
                     + '    SET TRANS_BUD = ISNULL(TRANS_BUD,0) - ' + w_old_trans_mony
                     + '  WHERE FIS_YR    = rtrim(''' + w_fis_yr + ''') '
                     + '    AND COST_UNT  = rtrim(''' + w_old_cost_unt + ''') '
                     + '    AND BUD_CD    = rtrim(''' + w_old_bud_cd + ''') '
                     + '    AND ACCT_CD   = rtrim(''' + w_old_acct_cd + ''') '
                     + '    AND FIS_MONTH = rtrim(''' + w_fis_month + ''') '
                     + '    AND BUD_SEQNO = 1';
                  strSQL := strSQL + SQL.Text;

                  ExecSql;
               except
                  on E: Exception do
                  begin
                     wRc := rollback_work(wADOQuery);
                     wADOQuery.Destroy;
                     MessageDlgTimer('실행예산정보 전용대상-To(old) 정보 수정시 오류발생했습니다...' + #13#10 + '[' + E.Message + ']');
                     Exit;
                  end;
               end;

               w_old_trans_mony := '0';
               // From은 금액을 더해주고 To는 금액을 빼줘야 함. 추가해줌 (2005-02-11)
               w_mony := FloatToStr(StrToFloat(w_old_trans_mony) - StrToFloat(w_trans_mony));
            end;

            // 전용대상 : To계정 To부서에 대한 자료
            Close;
            Sql.Clear;
            SQL.Text := ' SELECT * FROM GCBGEXTT '
               + '  WHERE FIS_YR    = rtrim(''' + w_fis_yr + ''') '
               + '    AND COST_UNT  = rtrim(''' + w_to_cost_unt + ''') '
               + '    AND BUD_CD    = rtrim(''' + w_to_bud_cd + ''') '
               + '    AND ACCT_CD   = rtrim(''' + w_to_acct_cd + ''') '
               + '    AND FIS_MONTH = rtrim(''' + w_fis_month + ''') '
               + '    AND BUD_SEQNO = 1';
            strSQL := strSQL + SQL.Text;
            Open;
            if RecordCount > 0 then
            begin
               try
                  Close;
                  Sql.Clear;
                  SQl.Text := ' UPDATE GCBGEXTT  '
                     + '    SET TRANS_BUD = ISNULL(TRANS_BUD, 0) - ' + w_mony
                     + '  WHERE FIS_YR    = rtrim(''' + w_fis_yr + ''') '
                     + '    AND COST_UNT  = rtrim(''' + w_to_cost_unt + ''') '
                     + '    AND BUD_CD    = rtrim(''' + w_to_bud_cd + ''') '
                     + '    AND ACCT_CD   = rtrim(''' + w_to_acct_cd + ''') '
                     + '    AND FIS_MONTH = rtrim(''' + w_fis_month + ''') '
                     + '    AND BUD_SEQNO = 1';
                  strSQL := strSQL + SQL.Text;
                  ExecSql;
               except
                  on E: Exception do
                  begin
                     wRc := rollback_work(wADOQuery);
                     wADOQuery.Destroy;
                     MessageDlgTimer('실행예산정보 전용대상-To 정보 수정시 오류발생했습니다...' + #13#10 + '[' + E.Message + ']');
                     Exit;
                  end;
               end;
            end
            else
            begin
               try
                  Close;
                  Sql.Clear;
                  SQL.Text := ' INSERT INTO GCBGEXTT '
                     + ' ( FIS_YR             '
                     + ' , COST_UNT           '
                     + ' , BUD_CD             '
                     + ' , ACCT_CD            '
                     + ' , BUD_SEQNO          '
                     + ' , FIS_MONTH          '
                     + ' , TRANS_BUD          '
                     + ' , HOSPI)             '
                     + ' SELECT               '
                     + '   rtrim(''' + w_fis_yr + ''') '
                     + ' , rtrim(''' + w_to_cost_unt + ''') '
                     + ' , rtrim(''' + w_to_bud_cd + ''') '
                     + ' , rtrim(''' + w_to_acct_cd + ''') '
                     + ' , 1                               '
                     + ' , rtrim(''' + w_fis_month + ''') '
                     + ' , ' + w_trans_mony
                     + ' , HSP_CLS                         '
                     + ' FROM CCDEPART                     '
                     + 'WHERE DEPT_CD = ''' + w_cost_unt + ''' ';
                  strSQL := strSQL + SQL.Text;
                  ExecSql;
               except
                  on E: Exception do
                  begin
                     wRc := rollback_work(wADOQuery);
                     wADOQuery.Destroy;
                     MessageDlgTimer('실행예산테이블 전용대상-To 전용예산 신규등록시 오류발생했습니다...' + #13#10 + '[' + E.Message + ']');
                     Exit;
                  end;
               end;
            end;
         end;                                     // for
      end;                                        // with

      wRc := commit_work(wADOQuery);
      wADOQuery.Destroy;
      Result := 1;
   finally
   end;
end;

// 의료수입결의처리

function gca_p_saveGCSLPWNT(var oslpno: string;
   ihospi: string;
   iuserid: string;
   idept_cd: string;
   icost_unt: string;
   ifis_dte: string;
   iregdte: string;
   islpno: string;
   icnt: string;
   istate: Variant;
   iworktype: Variant;
   igubun: Variant;
   iaccutype: Variant;
   iitemtype: Variant;
   iacct_cd: Variant;
   icd_yn: Variant;
   iamount: Variant;
   irowno: Variant;
   ititle: Variant;
   iaccno: Variant;
   imgtno: Variant): Integer;
var
   wRc, subRtn, ilp, iRecCnt: Integer;
   o_slpno: string;
   wADOQuery: TADOQuery;
begin
   Result := 0;
   ilp := 0;
   iRecCnt := 0;
   subRtn := 0;

   if (ihospi = NULL) or (ihospi = '') then
      w_hospi := ''
   else
      w_hospi := ihospi;
   if (iuserid = NULL) or (iuserid = '') then
      w_userid := ''
   else
      w_userid := iuserid;
   if (idept_cd = NULL) or (idept_cd = '') then
      w_dept_cd := ''
   else
      w_dept_cd := idept_cd;
   if (icost_unt = NULL) or (icost_unt = '') then
      w_cost_unt := ''
   else
      w_cost_unt := icost_unt;
   if (ifis_dte = NULL) or (ifis_dte = '') then
      w_fis_dte := ''
   else
      w_fis_dte := ifis_dte;
   if (islpno = NULL) or (islpno = '') then
      w_slpno := ''
   else
      w_slpno := islpno;
   if (iregdte = NULL) or (iregdte = '') then
      w_regdte := gSysDate
   else
      w_regdte := iregdte;

   iRecCnt := StrToInt(icnt);

   // ADOQuery Create
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;
   // Transaction을 전체적으로 설정..JJY
   wRc := begin_work(wADOQuery);

   with wADOQuery do
   begin
      // 신규전표번호 채번
      if (w_slpno = '') then
      begin
         Close;
         Sql.Clear;
         SQL.Text := 'SELECT ISNULL(MAX(SEQNO),0)+1  SEQNO '
            + '  FROM GCPSLPFT                      '
            + ' WHERE REGDTE = ''' + gSysDate + ''' '
            + '   AND SLP_CD = ''1''                ';
         Open;
         w_slpno := ifis_dte + '1' + Format('%3.3d', [FieldByName('SEQNO').AsInteger]);
      end;

      try
         Close;
         Sql.Clear;
         SQL.Text := ' UPDATE GCSLPWNT  '
            + '    SET SLPNO    = rtrim(''' + w_slpno + ''') '
            + '      , REGDTE   = rtrim(''' + w_regdte + ''') '
            + '      , REG_USR  = rtrim(''' + w_userid + ''') '
            + '  WHERE FIS_DTE  = rtrim(''' + w_fis_dte + ''') '
            + '    AND HOSPI    = rtrim(''' + w_hospi + ''') '
            + '    AND WORKTYPE = ''01'' ';
         ExecSql;
      except
         on E: Exception do
         begin
            wRc := rollback_work(wADOQuery);
            wADOQuery.Destroy;
            MessageDlgTimer('일일의료수입결의 테이블 전표번호,행번호 수정시 오류발생했습니다...' + #13#10 + '[' + E.Message + ']');
            Exit;
         end;
      end;

      for ilp := 0 to iRecCnt - 1 do
      begin
         if (istate[ilp] = NULL) or (istate[ilp] = '') then
            w_state := ''
         else
            w_state := istate[ilp];
         if (iworktype[ilp] = NULL) or (iworktype[ilp] = '') then
            w_worktype := ''
         else
            w_worktype := iworktype[ilp];
         if (igubun[ilp] = NULL) or (igubun[ilp] = '') then
            w_gubun := ''
         else
            w_gubun := igubun[ilp];
         if (iaccutype[ilp] = NULL) or (iaccutype[ilp] = '') then
            w_accutype := ''
         else
            w_accutype := iaccutype[ilp];
         if (iitemtype[ilp] = NULL) or (iitemtype[ilp] = '') then
            w_itemtype := ''
         else
            w_itemtype := iitemtype[ilp];
         if (iacct_cd[ilp] = NULL) or (iacct_cd[ilp] = '') then
            w_acct_cd := ''
         else
            w_acct_cd := iacct_cd[ilp];
         if (icd_yn[ilp] = NULL) or (icd_yn[ilp] = '') then
            w_cd_yn := ''
         else
            w_cd_yn := icd_yn[ilp];
         if (iamount[ilp] = NULL) or (iamount[ilp] = '') then
            w_amount := '0'
         else
            w_amount := iamount[ilp];
         if (irowno[ilp] = NULL) or (irowno[ilp] = '') then
            w_rowno := ''
         else
            w_rowno := irowno[ilp];
         if (ititle[ilp] = NULL) or (ititle[ilp] = '') then
            w_title := ''
         else
            w_title := ititle[ilp];
         if (iaccno[ilp] = NULL) or (iaccno[ilp] = '') then
            w_accno := ''
         else
            w_accno := iaccno[ilp];
         if (imgtno[ilp] = NULL) or (imgtno[ilp] = '') then
            w_mgtno := ''
         else
            w_mgtno := imgtno[ilp];

         (*------------------------------------------------------------------------------*/
         /*카드관련항목(  '31' <= accutype <= '40' )은 개별로 분개처리하지 않는다        */
         /*따라서 분개대상항목은 accutype가 '31'보다작거나 '40'보다는 큰것들만 해당된다. */
         /*------------------------------------------------------------------------------*)
         if ((StrToInt(w_accutype) < 31) or (StrToInt(w_accutype) > 40)) then
         begin
            // 신규등록일경우
            if (w_state = 'I') then
            begin
               // 0이상일경우만
               if (StrToFloat(w_amount) <> 0) then
               begin
                  subRtn := insertGCPSLPFT26();
                  // 행번호 재설정
                  w_rowno := IntToStr(subRtn);
                  if (subRtn <= 0) then
                  begin
                     wRc := rollback_work(wADOQuery);
                     wADOQuery.Destroy;
                     Exit;
                  end;
               end;
            end
            else
               if (w_state = 'U') then
            begin
               subRtn := updateGCPSLPFT26();
               if (subRtn <= 0) then
               begin
                  wRc := rollback_work(wADOQuery);
                  wADOQuery.Destroy;
                  Exit;
               end;

               if (w_amount = '0') then
                  w_rowno := '';
            end;                                  // end-if 작업상태별 처리 )
         end;                                     // end-if 분개대상항목에 대한 처리

         Close;
         Sql.Clear;
         SQL.Text := 'SELECT COUNT(1) FROM GCSLPWNT '
            + ' WHERE FIS_DTE   = rtrim(''' + w_fis_dte + ''') '
            + '   AND HOSPI     = rtrim(''' + w_hospi + ''') '
            + '   AND WORKTYPE  = rtrim(''' + w_worktype + ''') '
            + '   AND GUBUN     = rtrim(''' + w_gubun + ''') '
            + '   AND ACCUTYPE  = rtrim(''' + w_accutype + ''') '
            + '   AND ITEMTYPE  = rtrim(''' + w_itemtype + ''') ';
         Open;
         if Fields[0].AsInteger = 0 then
         begin
            try
               Close;
               Sql.Clear;
               SQL.Text := ' INSERT INTO GCSLPWNT            '
                  + ' ( FIS_DTE                       '
                  + ' , HOSPI                         '
                  + ' , WORKTYPE                      '
                  + ' , GUBUN                         '
                  + ' , ACCUTYPE                      '
                  + ' , ITEMTYPE                      '
                  + ' , AMOUNT                        '
                  + ' , SLPNO                         '
                  + ' , ROWNO                         '
                  + ' , REGDTE                        '
                  + ' , REG_USR )                     '
                  + ' VALUES                          '
                  + ' ( rtrim(''' + w_fis_dte + ''') '
                  + ' , rtrim(''' + w_hospi + ''') '
                  + ' , rtrim(''' + w_worktype + ''') '
                  + ' , rtrim(''' + w_gubun + ''') '
                  + ' , rtrim(''' + w_accutype + ''') '
                  + ' , rtrim(''' + w_itemtype + ''') '
                  + ' , ' + w_amount
                  + ' , rtrim(''' + w_slpno + ''') '
                  + ' , ' + w_rowno
                  + ' , rtrim(''' + w_regdte + ''') '
                  + ' , rtrim(''' + w_userid + ''') '
                  + ' ) ';
               ExecSql;
            except
               on E: Exception do
               begin
                  wRc := rollback_work(wADOQuery);
                  wADOQuery.Destroy;
                  MessageDlgTimer('일일의료수입결의 카드수입 직접입력데이터 신규등록시 오류발생했습니다...' + #13#10 + '[' + E.Message + ']');
                  Exit;
               end;
            end;
         end
         else
         begin
            try
               Close;
               Sql.Clear;
               SQL.Text := 'UPDATE  GCSLPWNT  '
                  + '   SET  SLPNO     = rtrim(''' + w_slpno + ''') '
                  + '      , UPDT_DTE  = rtrim(''' + gSysDate + ''') '
                  + '      , UPDTPS    = rtrim(''' + w_userid + ''') '
                  + '      , ROWNO     = ' + w_rowno
                  + '      , AMOUNT    = ' + w_amount
                  + '  WHERE FIS_DTE   = rtrim(''' + w_fis_dte + ''') '
                  + '    AND HOSPI     = rtrim(''' + w_hospi + ''') '
                  + '    AND WORKTYPE  = rtrim(''' + w_worktype + ''') '
                  + '    AND GUBUN     = rtrim(''' + w_gubun + ''') '
                  + '    AND ACCUTYPE  = rtrim(''' + w_accutype + ''') '
                  + '    AND ITEMTYPE  = rtrim(''' + w_itemtype + ''') ';
               ExecSql;
            except
               on E: Exception do
               begin
                  wRc := rollback_work(wADOQuery);
                  wADOQuery.Destroy;
                  MessageDlgTimer('일일의료수입결의 테이블 전표번호,행번호 수정시 오류발생했습니다...' + #13#10 + '[' + E.Message + ']');
                  Exit;
               end;
            end;
         end;
      end;                                        // for
   end;                                           // with

   // 전표번호 리턴
   o_slpno := w_slpno;
   wRc := commit_work(wADOQuery);
   wADOQuery.Destroy;
   Result := 1;
end;

{**************************************************************/
/* sub_function : insertGCPSLPFT26                            */
/* 개요         : 가전표테이블에 신규등록                     */
/* 리턴값       : 정상: 등록 행번호                           */
/**************************************************************}

function insertGCPSLPFT26(): Integer;
var
   wRc: Integer;
   Amount: Double;
   sRevCD: string;
   wADOQuery: TADOQuery;
   iRowNo: Integer;
   w_slp_act_cd: string;
begin
   Result := 0;
   iRowNo := 0;
   Amount := 0;
   sRevCD := w_cd_yn;
   Amount := StrToFloat(w_amount);

   if (Amount < 0) then
   begin
      Amount := Amount * (-1);
      if (sRevCD = 'C') then
         sRevCD := 'D'
      else
         sRevCD := 'C';
   end;

   // ADOQuery Create
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;

   with wADOQuery do
   begin
      // 행번호를 구한다.
      Close;
      Sql.Clear;
      SQL.Text := 'SELECT ISNULL(MAX(ROWNO), 0) + 1 ROWNO, ISNULL(MAX(SLP_ACT_CD), 7) SLP_ACT_CD '
         + '  FROM GCPSLPFT '
         + ' WHERE REGDTE = rtrim(''' + w_regdte + ''')           '
         + '   AND SLP_CD = rtrim(''' + Copy(w_slpno, 9, 1) + ''') '
         + '   AND SEQNO  = rtrim(''' + Copy(w_slpno, 10, 3) + ''') ';
      Open;
      iRowNo := FieldByName('ROWNO').AsInteger;
      w_slp_act_cd := FieldByName('SLP_ACT_CD').AsString;

      try
         Close;
         Sql.Clear;
         SQL.Text := ' INSERT INTO GCPSLPFT  '
            + ' ( FIS_DTE             '
            + ' , SLP_CD              '
            + ' , SEQNO               '
            + ' , ROWNO               '
            + ' , HOSPI               '
            + ' , REGDTE              '
            + ' , REG_USR             '
            + ' , DEPT_CD             '
            + ' , COST_UNT            '
            + ' , FUNDS_KND_CD        '
            + ' , ACCT_CD             '
            + ' , D_MONY              '
            + ' , C_MONY              '
            + ' , FUNDS_CD            '
            + ' , SLP_ACT_CD          '
            + ' , TITLE               '
            + ' , VENDOR              '
            + ' , BNK_CD              '
            + ' , ACCNO               '
            + ' , MGTNO               '
            + ' , BIL_CD              '
            + ' , COMMENTS            '
            + ' , SVG_TRS_CD          '
            + ' , MGTITEM1            '
            + ' , MGTITEM2            '
            + ' , MGTITEM3            '
            + ' , EXENM   )           '
            + ' VALUES                '
            + ' ( rtrim(''' + w_fis_dte + ''')    ' // 지출예정일자
         + ' , ''1''                           '  // 전표구분 -수입전표
         + ' , SUBSTRING(''' + w_slpno + ''',10,3) ' // 전표SEQNO
         + ' , ' + IntToStr(iRowNo)               // ROWNO
         + ' , rtrim(''' + w_hospi + ''')    '    // 사업장
         + ' , rtrim(''' + w_regdte + ''')    '   // regdte등록일자
         + ' , rtrim(''' + w_userid + ''')    '   // 등록자
         + ' , rtrim(''' + w_dept_cd + ''')    '  // 작성부서
         + ' , rtrim(''' + w_cost_unt + ''')    ' // 신청부서
         + ' , ''1''                           '  // 자금종류-자체자금
         + ' , rtrim(''' + w_acct_cd + ''')    '  // 계정과목
         + ' , CASE rtrim(''' + sRevCD + ''') WHEN ''D'' THEN ' + FloatToStr(Amount) + ' ELSE null END ' // 차변금액
         + ' , CASE rtrim(''' + sRevCD + ''') WHEN ''C'' THEN ' + FloatToStr(Amount) + ' ELSE null END ' // 대변금액
         + ' , rtrim(''' + w_acct_cd + ''')    '  // 최초계정-계정과목
         + ' , rtrim(''' + w_slp_act_cd + ''')   ' // 전표처리단계(처리상태로한다)
         + ' , rtrim(''' + w_title + ''')    '    // 품명
         + ' , rtrim(''' + gsAC + ''')    '       // 거래처(원무과)
         + ' , CASE  ''' + w_acct_cd + ''' WHEN ''11113'' WHEN ''A'' WHEN ''11111'' THEN ''*'' ELSE null END ' // 은행코드
         + ' , rtrim(''' + w_accno + ''') '       // 계좌번호
         + ' , rtrim(''' + w_mgtno + ''') '       // 관리번호
         + ' , ''2''                        '     // 거래처구분(부서)
         + ' , rtrim(''' + w_title + ''') '       // 적요
         + ' , CASE  ''' + w_acct_cd + ''' WHEN ''11113'' WHEN ''0'' WHEN ''11111'' THEN ''0'' ELSE null END ' // 은행코드
         + ' , rtrim(''' + w_mgtno + ''') '       // 관리항목1
         + ' , null     '                         // 관리항목2
         + ' , null     '                         // 관리항목3
         + ' , ''GC1'') ';                        // 등록프로그램
         ExecSql;
      except
         on E: Exception do
         begin
            wADOQuery.Destroy;
            MessageDlgTimer('계정[' + w_acct_cd + '] 전표등록시 오류발생했습니다...' + #13#10 + '[' + E.Message + ']');
            Exit;
         end;
      end;
   end;                                           // with

   // 행번호 리턴
   wADOQuery.Destroy;
   Result := iRowNo;
end;

{***************************************************************/
/* sub_function : updateGCPSLPFT26                            */
/* 개요         : 가전표테이블수정                            */
/* 리턴값       : 정상 :SUCCESS                               */
/**************************************************************}

function updateGCPSLPFT26(): Integer;
var
   wRc: Integer;
   Amount: Double;
   sRevCD: string;
   wADOQuery: TADOQuery;
   iRowNo: Integer;
   w_slp_act_cd: string;
begin
   Result := 0;
   iRowNo := 0;
   Amount := 0;
   sRevCD := w_cd_yn;
   Amount := StrToFloat(w_amount);

   if (Amount < 0) then
   begin
      Amount := Amount * (-1);
      if (sRevCD = 'C') then
         sRevCD := 'D'
      else
         sRevCD := 'C';
   end;

   // ADOQuery Create
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;

   with wADOQuery do
   begin
      // 금액이 0일경우
      if (w_amount = '0') then
      begin
         try
            Close;
            Sql.Clear;
            SQL.Text := ' DELETE FROM GCPSLPFT                            '
               + '  WHERE REGDTE = rtrim(''' + w_regdte + ''')     '
               + '    AND SLP_CD = ''1''                           '
               + '    AND SEQNO  = SUBSTRING(''' + w_slpno + ''',10,3) '
               + '    AND ROWNO  = ' + w_rowno;
            ExecSql;
         except
            on E: Exception do
            begin
               wADOQuery.Destroy;
               MessageDlgTimer('계정[' + w_acct_cd + '] 전표삭제시 오류발생했습니다...' + #13#10 + '[' + E.Message + ']');
               Exit;
            end;
         end;
      end
      else
         if (w_rowno <> '0') then
      begin
         try
            Close;
            Sql.Clear;
            SQL.Text := ' UPDATE GCPSLPFT  '
               + '    SET ACCT_CD    = rtrim(''' + w_acct_cd + ''') ' // 계정과목
            + '      , UPDT_DTE   = rtrim(''' + gSysDate + ''') ' // 수정일자
            + '      , UPDTPS     = rtrim(''' + w_userid + ''') ' // 수정자
            + '      , D_MONY     = CASE ''' + sRevCD + ''' WHEN ''D'' THEN ' + FloatToStr(Amount) + ' ELSE NULL END ' // 차변금액
            + '      , C_MONY     = CASE ''' + sRevCD + ''' WHEN ''C'' THEN ' + FloatToStr(Amount) + ' ELSE NULL END ' // 대변금액
            + '      , FUNDS_CD   = rtrim(''' + w_acct_cd + ''') ' // 최초계정-계정과목
            + '      , BNK_CD     = CASE  ''' + w_acct_cd + ''' WHEN ''11113'' THEN ''A'' WHEN ''11111'' THEN ''*'' ELSE NULL END ' // 은행코드
            + '      , ACCNO      = rtrim(''' + w_accno + ''') ' // 계좌번호
            + '      , MGTNO      = rtrim(''' + w_mgtno + ''') ' // 관리번호
            + '      , SVG_TRS_CD = CASE  ''' + w_acct_cd + ''' WHEN ''11113'' THEN ''0'' WHEN ''11111'' THEN ''0'' ELSE SVG_TRS_CD END ' // 예금처리코드
            + '  WHERE REGDTE     = rtrim(''' + w_regdte + ''') '
               + '    AND SLP_CD     = ''1'' '
               + '    AND SEQNO      = SUBSTRING(''' + w_slpno + ''',10,3) '
               + '    AND ROWNO      = ' + w_rowno;
            ExecSql;
         except
            on E: Exception do
            begin
               wADOQuery.Destroy;
               MessageDlgTimer('계정[' + w_acct_cd + '] 전표수정시 오류발생했습니다...' + #13#10 + '[' + E.Message + ']');
               Exit;
            end;
         end;
      end;
   end;                                           // with

   wADOQuery.Destroy;
   Result := 1;
end;

// 가전표삭제

function gca_p_delGCSLPWNT(ifis_dte: string;
   ihospi: string;
   islpno: string;
   islp_regdte: string): Integer;
var
   wRc: Integer;
   wADOQuery: TADOQuery;
begin
   Result := 0;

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
         SQL.Text := ' DELETE FROM GCSLPWNT  '
            + '  WHERE FIS_DTE  = rtrim(''' + ifis_dte + ''') '
            + '    AND HOSPI LIKE rtrim(''' + ihospi + ''') || ''%'' '
            + '    AND WORKTYPE = ''01''';
         ExecSql;
      except
         on E: Exception do
         begin
            wADOQuery.Destroy;
            MessageDlgTimer('일일의료수입정보 삭제시 오류발생했습니다...' + #13#10 + '[' + E.Message + ']');
            Exit;
         end;
      end;

      try
         Close;
         Sql.Clear;
         SQL.Text := ' DELETE FROM GCPSLPFT  '
            + '  WHERE REGDTE = rtrim(''' + islp_regdte + ''')   '
            + '    AND SLP_CD = SUBSTRING(''' + islpno + ''', 9, 1) '
            + '    AND SEQNO  = SUBSTRING(''' + islpno + ''',10, 3) ';
         ExecSql;
      except
         on E: Exception do
         begin
            wRc := rollback_work(wADOQuery);
            wADOQuery.Destroy;
            MessageDlgTimer('가전표 삭제시 오류발생했습니다...' + #13#10 + '[' + E.Message + ']');
            Exit;
         end;
      end;
   end;

   wRc := commit_work(wADOQuery);
   wADOQuery.Destroy;
   Result := 1;
end;

// 의료수입결의처리

function gca_p_saveGCSLPWNT02(var oslpno: string;
   ihospi: string;
   iuserid: string;
   idept_cd: string;
   icost_unt: string;
   ifis_dte: string;
   islpno: string;
   iworktype: string;
   icnt: string;
   iaccutype: Variant;
   iacct_cd: Variant;
   iitemtype: Variant;
   icd_yn: Variant;
   iamount: Variant;
   irowno: Variant;
   ititle: Variant): Integer;
var
   wRc, subRtn, ilp, iRecCnt: Integer;
   wADOQuery: TADOQuery;
begin
   Result := 0;
   ilp := 0;
   iRecCnt := 0;
   subRtn := 0;

   if (ihospi = NULL) or (ihospi = '') then
      w_hospi := ''
   else
      w_hospi := ihospi;
   if (iuserid = NULL) or (iuserid = '') then
      w_userid := ''
   else
      w_userid := iuserid;
   if (idept_cd = NULL) or (idept_cd = '') then
      w_dept_cd := ''
   else
      w_dept_cd := idept_cd;
   if (icost_unt = NULL) or (icost_unt = '') then
      w_cost_unt := ''
   else
      w_cost_unt := icost_unt;
   if (ifis_dte = NULL) or (ifis_dte = '') then
      w_fis_dte := ''
   else
      w_fis_dte := ifis_dte;
   if (islpno = NULL) or (islpno = '') then
      w_slpno := ''
   else
      w_slpno := islpno;
   if (iworktype = NULL) or (iworktype = '') then
      w_worktype := ''
   else
      w_worktype := iworktype;

   iRecCnt := StrToInt(icnt);

   // ADOQuery Create
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;
   // Transaction을 전체적으로 설정..JJY
   wRc := begin_work(wADOQuery);

   with wADOQuery do
   begin
      if (w_slpno = '') then
      begin
         Close;
         Sql.Clear;
         SQL.Text := ' SELECT ISNULL(MAX(SLPNO), ''**'') SLPNO          '
            + '   FROM GCSLPWNT                                  '
            + '  WHERE FIS_DTE   = rtrim(''' + w_fis_dte + ''') '
            + '    AND WORKTYPE  = rtrim(''' + w_worktype + ''') '
            + '    AND SLPNO LIKE ''' + w_fis_dte + ''' || ''%''     ';
         Open;
         w_slpno := FieldByName('SLPNO').AsString;

         if w_slpno = '**' then
         begin
            Close;
            Sql.Clear;
            SQL.Text := ' SELECT ISNULL(MAX(SEQNO), 0) + 1 SEQNO '
               + '   FROM GCSLIPFT                        '
               + '  WHERE FIS_DTE = ''' + ifis_dte + '''   '
               + '    AND SLP_CD  = ''6''                 ';
            Open;
            w_slpno := w_fis_dte + '6' + Format('%3.3d', [FieldByName('SEQNO').AsInteger]);
         end;
      end;

      try
         Close;
         Sql.Clear;
         SQL.Text := ' UPDATE GCSLPWNT  '
            + '    SET SLPNO    = rtrim(''' + w_slpno + ''') '
            + '      , REGDTE   = rtrim(''' + gSysDate + ''') '
            + '      , REG_USR  = rtrim(''' + w_userid + ''') '
            + '  WHERE FIS_DTE  = rtrim(''' + w_fis_dte + ''') '
            + '    AND HOSPI    = rtrim(''' + w_hospi + ''') '
            + '    AND WORKTYPE = rtrim(''' + w_worktype + ''') ';
         ExecSql;
      except
         on E: Exception do
         begin
            wRc := rollback_work(wADOQuery);
            wADOQuery.Destroy;
            MessageDlgTimer('의료수입결의 테이블 전표번호,행번호 수정시 오류발생했습니다...' + #13#10 + '[' + E.Message + ']');
            Exit;
         end;
      end;

      for ilp := 0 to iRecCnt - 1 do
      begin
         if (iaccutype[ilp] = NULL) or (iaccutype[ilp] = '') then
            w_accutype := ''
         else
            w_accutype := iaccutype[ilp];
         if (iacct_cd[ilp] = NULL) or (iacct_cd[ilp] = '') then
            w_acct_cd := ''
         else
            w_acct_cd := iacct_cd[ilp];
         if (iitemtype[ilp] = NULL) or (iitemtype[ilp] = '') then
            w_itemtype := ''
         else
            w_itemtype := iitemtype[ilp];
         if (icd_yn[ilp] = NULL) or (icd_yn[ilp] = '') then
            w_cd_yn := ''
         else
            w_cd_yn := icd_yn[ilp];
         if (iamount[ilp] = NULL) or (iamount[ilp] = '') then
            w_amount := ''
         else
            w_amount := iamount[ilp];
         if (irowno[ilp] = NULL) or (irowno[ilp] = '') then
            w_rowno := ''
         else
            w_rowno := irowno[ilp];
         if (ititle[ilp] = NULL) or (ititle[ilp] = '') then
            w_title := ''
         else
            w_title := ititle[ilp];

         // 신규등록일경우
         if (w_rowno = '') then
         begin
            // 0이아닐경우만
            if (StrToFloat(w_amount) <> 0) then
            begin
               subRtn := insertGCSLIPFT28(w_acct_cd, w_cd_yn, StrToFloat(w_amount));
               w_rowno := IntToStr(subRtn);       // 행번호 재설정
               if (subRtn <= 0) then
               begin
                  wRc := rollback_work(wADOQuery);
                  wADOQuery.Destroy;
                  Exit;
               end;
            end;
         end
         else
            if (w_rowno <> '') then
         begin
            subRtn := updateGCSLIPFT28(w_acct_cd, w_cd_yn, w_rowno, StrToFloat(w_amount));
            if (subRtn <= 0) then
            begin
               wRc := rollback_work(wADOQuery);
               wADOQuery.Destroy;
               Exit;
            end;

            if (w_amount = '0') then
               w_rowno := '';
         end;                                     // 작업상태별 처리

         Close;
         Sql.Clear;
         SQL.Text := 'SELECT COUNT(1) FROM GCSLIPWNT                 '
            + ' WHERE FIS_DTE  = rtrim(''' + w_fis_dte + ''') '
            + '   AND HOSPI    = rtrim(''' + w_hospi + ''') '
            + '   AND WORKTYPE = rtrim(''' + w_worktype + ''') '
            + '   AND GUBUN    = ''1''                        '
            + '   AND ACCUTYPE = rtrim(''' + w_accutype + ''') '
            + '   AND ITEMTYPE = rtrim(''' + w_itemtype + ''') ';

         if Fields[0].AsInteger = 0 then
         begin
            try
               Close;
               Sql.Clear;
               SQL.Text := ' INSERT INTO GCSLPWNT            '
                  + ' ( FIS_DTE                       '
                  + ' , HOSPI                         '
                  + ' , WORKTYPE                      '
                  + ' , GUBUN                         '
                  + ' , ACCUTYPE                      '
                  + ' , ITEMTYPE                      '
                  + ' , AMOUNT                        '
                  + ' , SLPNO                         '
                  + ' , ROWNO                         '
                  + ' , REGDTE                        '
                  + ' , REG_USR )                     '
                  + ' VALUES                          '
                  + '(  rtrim(''' + w_fis_dte + ''') '
                  + ' , rtrim(''' + w_hospi + ''') '
                  + ' , rtrim(''' + w_worktype + ''') '
                  + ' , ''1''                         '
                  + ' , rtrim(''' + w_accutype + ''') '
                  + ' , rtrim(''' + w_itemtype + ''') '
                  + ' ,         ' + w_amount
                  + ' , rtrim(''' + w_slpno + ''') '
                  + ' ,         ' + w_rowno
                  + ' , rtrim(''' + gSysDate + ''') '
                  + ' , rtrim(''' + w_userid + '''))';
               ExecSql;
            except
               on E: Exception do
               begin
                  wRc := rollback_work(wADOQuery);
                  wADOQuery.Destroy;
                  MessageDlgTimer('의료수입결의 입력데이터 신규등록시 오류발생했습니다...' + #13#10 + '[' + E.Message + ']');
                  Exit;
               end;
            end;
         end
         else
         begin
            try
               Close;
               Sql.Clear;
               SQL.Text := ' UPDATE GCSLPWNT                                 '
                  + '    SET SLPNO    = rtrim(''' + w_slpno + ''') '
                  + '      , ROWNO    = ' + w_rowno
                  + '      , AMOUNT   = ' + w_amount
                  + '      , UPDT_DTE = rtrim(''' + gSysDate + ''') '
                  + '      , UPDTPS   = rtrim(''' + w_userid + ''') '
                  + '  WHERE FIS_DTE  = rtrim(''' + w_fis_dte + ''') '
                  + '    AND HOSPI    = rtrim(''' + w_hospi + ''') '
                  + '    AND WORKTYPE = rtrim(''' + w_worktype + ''') '
                  + '    AND GUBUN    = ''1'' '
                  + '    AND ACCUTYPE = rtrim(''' + w_accutype + ''') '
                  + '    AND ITEMTYPE = rtrim(''' + w_itemtype + ''') ';
               ExecSql;
            except
               on E: Exception do
               begin
                  wRc := rollback_work(wADOQuery);
                  wADOQuery.Destroy;
                  MessageDlgTimer('의료수입결의 테이블 전표번호,행번호 수정시 오류발생했습니다...' + #13#10 + '[' + E.Message + ']');
                  Exit;
               end;
            end;
         end;
      end;                                        // for
   end;                                           // with

   // 전표번호 리턴
   oslpno := w_slpno;
   wRc := commit_work(wADOQuery);
   wADOQuery.Destroy;
   Result := 1;
end;

// 전표테이블에 신규등록

function insertGCSLIPFT28(Aacct_cd: string;
   Acd_yn: string;
   Amony: Double): Integer;
var
   iRowNo, wRc: Integer;
   wADOQuery: TADOQuery;
   sRevCD: string;
begin
   Result := 0;
   iRowNo := 0;
   sRevCD := Acd_yn;

   if (Amony < 0) then
   begin
      Amony := Amony * (-1);
      if sRevCD = 'C' then
         sRevCD := 'D'
      else
         sRevCD := 'C';
   end;

   // ADOQuery Create
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;

   with wADOQuery do
   begin
      Close;
      Sql.Clear;
      SQL.Text := ' SELECT ISNULL(MAX(ROWNO),0) + 1   ROWNO           '
         + '   FROM GCSLIPFT                                   '
         + '  WHERE FIS_DTE = rtrim(''' + w_fis_dte + ''')     '
         + '   AND SLP_CD   = SUBSTRING(''' + w_slpno + ''', 9, 1) '
         + '   AND SEQNO    = SUBSTRING(''' + w_slpno + ''',10, 3) ';
      Open;
      iRowNo := FieldByName('ROWNO').AsInteger;

      try
         Close;
         Sql.Clear;
         SQL.Text := ' INSERT INTO GCSLIPFT                 '
            + ' ( FIS_DTE                            '
            + ' , SLP_CD                             '
            + ' , SEQNO                              '
            + ' , BIL_NO                             '
            + ' , ROWNO                              '
            + ' , HOSPI                              '
            + ' , REGDTE                             '
            + ' , REG_USR                            '
            + ' , DEPT_CD                            '
            + ' , COST_UNT                           '
            + ' , FUNDS_KND_CD                       '
            + ' , ACCT_CD                            '
            + ' , D_MONY                             '
            + ' , C_MONY                             '
            + ' , FUNDS_CD                           '
            + ' , SLP_ACT_CD                         '
            + ' , TITLE                              '
            + ' , VENDOR                             '
            + ' , BIL_CD                             '
            + ' , COMMENTS )                         '
            + ' VALUES                               '
            + ' ( rtrim(''' + w_fis_dte + ''')      ' // 지출예정일자
         + ' , ''6''                              ' // 전표구분-자동대체
         + ' , SUBSTRING(''' + w_slpno + ''', 10, 3)  ' // 전표SEQNO
         + ' , SUBSTRING(''' + w_slpno + ''', 10, 3)  ' // 전표BIL_NO
         + ' , ' + IntToStr(iRowNo)               // ROWNO
         + ' , rtrim(''' + w_hospi + ''')      '  // 사업장
         + ' , rtrim(''' + w_fis_dte + ''')      ' // 등록일자
         + ' , rtrim(''' + w_userid + ''')      ' // 등록자
         + ' , rtrim(''' + w_dept_cd + ''')      ' // 작성부서
         + ' , rtrim(''' + w_cost_unt + ''')      ' // 신청부서
         + ' , ''1''                              ' // 자금종류-자체자금
         + ' , rtrim(''' + Aacct_cd + ''')      ' // 계정과목
         + ' , CASE ''' + sRevCD + ''' WHEN ''D'' THEN ' + FloatToStr(Amony) + ' ELSE null END ' // 차변금액
         + ' , CASE ''' + sRevCD + ''' WHEN ''C'' THEN ' + FloatToStr(Amony) + ' ELSE null END ' // 대변금액
         + ' , rtrim(''' + Aacct_cd + ''')      ' // 최초계정-계정과목
         + ' , ''7''                              ' // 전표처리단계
         + ' , rtrim(''' + w_title + ''')      '  // 품명
         + ' , rtrim(''' + w_cost_unt + ''')      ' // 거래처
         + ' , ''2''                              ' // 거래처구분(부서)
         + ' , rtrim(''' + w_title + ''')  )   '; // 적요
         ExecSql;
      except
         on E: Exception do
         begin
            wRc := rollback_work(wADOQuery);
            wADOQuery.Destroy;
            MessageDlgTimer('계정[' + w_acct_cd + '] 전표등록시 오류발생했습니다...' + #13#10 + '[' + E.Message + ']');
            Exit;
         end;
      end;
   end;                                           // with

   wADOQuery.Destroy;
   Result := iRowNo;
end;

// 가전표테이블수정

function updateGCSLIPFT28(Aacct_cd: string;
   Acd_yn: string;
   ARowNo: string;
   Amony: Double): Integer;
var
   iRowNo, wRc: Integer;
   wADOQuery: TADOQuery;
   sRevCD: string;
begin
   Result := 0;
   iRowNo := 0;
   sRevCD := Acd_yn;

   if (Amony < 0) then
   begin
      Amony := Amony * (-1);
      if sRevCD = 'C' then
         sRevCD := 'D'
      else
         sRevCD := 'C';
   end;

   // ADOQuery Create
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;

   with wADOQuery do
   begin
      // 금액이 0일경우
      if (Amony = 0) then
      begin
         try
            Close;
            Sql.Clear;
            SQL.Text := ' DELETE FROM GCSLIPFT   '
               + '  WHERE FIS_DTE = rtrim(''' + w_fis_dte + ''')     '
               + '    AND SLP_CD  = ''6'' '
               + '    AND BIL_NO  = SUBSTRING(''' + w_slpno + ''', 10, 3) '
               + '    AND ROWNO   = ' + ARowNo;
            ExecSql;
         except
            on E: Exception do
            begin
               wRc := rollback_work(wADOQuery);
               wADOQuery.Destroy;
               MessageDlgTimer('계정[' + w_acct_cd + '] 전표삭제시 오류발생했습니다...' + #13#10 + '[' + E.Message + ']');
               Exit;
            end;
         end;
      end
      else
      begin
         try
            Close;
            Sql.Clear;
            SQL.Text := ' UPDATE GCSLIPFT '
               + '    SET ACCT_CD  = rtrim(''' + Aacct_cd + ''')       '
               + '      , UPDT_DTE = rtrim(''' + gSysDate + ''')       '
               + '      , UPDTPS   = rtrim(''' + w_userid + ''')       '
               + '      , D_MONY   = CASE ''' + sRevCD + ''' WHEN ''D'' THEN ' + FloatToStr(Amony) + ' ELSE null END '
               + '      , C_MONY   = CASE ''' + sRevCD + ''' WHEN ''C'' THEN ' + FloatToStr(Amony) + ' ELSE null END '
               + '      , FUNDS_CD = rtrim(''' + Aacct_cd + ''')       '
               + '  WHERE FIS_DTE  = rtrim(''' + w_fis_dte + ''')       '
               + '    AND SLP_CD   = ''6''                             '
               + '    AND BIL_NO   = SUBSTRING(''' + w_slpno + ''', 10, 3) '
               + '    AND ROWNO    = ' + ARowNo;
            ExecSql;
         except
            on E: Exception do
            begin
               wRc := rollback_work(wADOQuery);
               wADOQuery.Destroy;
               MessageDlgTimer('계정[' + w_acct_cd + '] 전표수정시시 오류발생했습니다...' + #13#10 + '[' + E.Message + ']');
               Exit;
            end;
         end;
      end;
   end;

   wADOQuery.Destroy;
   Result := 1;
end;

// 월입원수익자동대체결의 삭제

function gca_p_delGCSLPWNT02(ifis_dte: string;
   ihospi: string;
   islpno: string;
   iworktype: string): Integer;
var
   iRowNo, wRc: Integer;
   wADOQuery: TADOQuery;
begin
   Result := 0;

   if (ifis_dte = NULL) or (ifis_dte = '') then
      w_fis_dte := ''
   else
      w_fis_dte := ifis_dte;
   if (islpno = NULL) or (islpno = '') then
      w_slpno := ''
   else
      w_slpno := islpno;
   if (ihospi = NULL) or (ihospi = '') then
      w_hospi := ''
   else
      w_hospi := ihospi;
   if (iworktype = NULL) or (iworktype = '') then
      w_worktype := ''
   else
      w_worktype := iworktype;

   // ADOQuery Create
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;
   wRc := begin_work(wADOQuery);

   with wADOQuery do
   begin
      try
         Close;
         Sql.Clear;
         SQL.Text := ' DELETE FROM GCSLIPFT '
            + '  WHERE FIS_DTE = SUBSTRING(''' + w_slpno + ''', 1, 8) '
            + '    AND SLP_CD  = SUBSTRING(''' + w_slpno + ''', 9, 1) '
            + '    AND BIL_NO  = SUBSTRING(''' + w_slpno + ''',10, 3) '
            + '    AND HOSPI   = rtrim(''' + w_hospi + ''')       ';
         ExecSql;
      except
         on E: Exception do
         begin
            wRc := rollback_work(wADOQuery);
            wADOQuery.Destroy;
            MessageDlgTimer('전표 삭제시 오류발생했습니다...' + #13#10 + '[' + E.Message + ']');
            Exit;
         end;
      end;

      try
         Close;
         Sql.Clear;
         SQL.Text := ' DELETE FROM GCSLPWNT  '
            + '  WHERE FIS_DTE  = rtrim(''' + w_fis_dte + ''') '
            + '    AND HOSPI    = rtrim(''' + w_hospi + ''') '
            + '    AND WORKTYPE = rtrim(''' + w_worktype + ''') '
            + '    AND SLPNO    = rtrim(''' + w_slpno + ''') ';
         ExecSql;
      except
         on E: Exception do
         begin
            wRc := rollback_work(wADOQuery);
            wADOQuery.Destroy;
            MessageDlgTimer('월의료수익자동대체결의 명세 삭제시 오류발생했습니다...' + #13#10 + '[' + E.Message + ']');
            Exit;
         end;
      end;
   end;

   wRc := commit_work(wADOQuery);
   wADOQuery.Destroy;
   Result := 1;
end;

end.
