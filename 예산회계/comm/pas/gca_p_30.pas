unit gca_p_30;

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

// 대체전표삭제
function gca_p_delGCSLNPYT(FIS_DTE : string;
   SLP_CD : string;
   BIL_NO : string) : Integer;

// 전표,대체내역삭제
function gca_del_GCSLNPYT1(PUTIN_NO : string) : Integer;

// 지출확인처리 전표삭제
function gca_p_delGCPSLPFT(PUTIN_NO : Variant;
   ROWNO : Variant;
   SLP_CD : Variant;
   COMP_YN : Variant;
   OLD_OG_DTE : Variant;
   OG_DTE : Variant;
   ACCT_CD : Variant;
   COST_UNT : Variant;
   VENDOR_CD : Variant;
   MONY : Variant;
   DELAY_MONY : Variant;
   TEXT : Variant;
   REG_USR : Variant;
   FUNDS_CD : Variant;
   CHECK_NO : Variant;
   HOSPI : Variant;
   COUNT : Integer) : Integer;

// 지출일자 세팅시 전표 입력
function gca_p_INS_GCSLIPFT(PUTIN_NO : string;
   ROWNO : string;
   COMP_YN : string;
   SLP_CD : string;
   OLD_OG_DTE : string;
   OG_DTE : string;
   ACCT_CD : string;
   VENDOR_CD : string;
   COST_UNT : string;
   TEXT : string;
   MONY : string;
   DELAY_MONY : string;
   FUNDS_CD : string;
   CHECK_NO : string;
   REG_USR : string;
   HOSPI : string) : Integer;

// 수표번호 수정시 전표수정
function gca_p_UPD_GCSLIPFT(PUTIN_NO : string;
   SLP_CD : string;
   OLD_OG_DTE : string;
   OG_DTE : string;
   FUNDS_CD : string;
   CHECK_NO : string;
   REG_USR : string) : Integer;

// 지출일자 NULL로 세팅시 전표 삭제
function gca_p_DEL_GCSLIPFT(PUTIN_NO : string;
   COMP_YN : string;
   VENDOR_CD : string;
   ACCT_CD : string;
   OLD_OG_DTE : string;
   OG_DTE : string) : Integer;

// 수표발행부조회시 수표일자세팅
function gca_p_updGCCHKT(COMP_YN : Variant;
   OG_DTE : Variant;
   REGDTE : Variant;
   OLD_CHECK_NO : Variant;
   NEW_CHECK_NO : Variant;
   EXCG_DTE : Variant;
   SHEETNO : Variant;
   SEQNO : Variant;
   VENDOR_CD : Variant;
   COUNT : Integer) : Integer;

// 검수입고정보를 미불정보에 Insert함
function gca_p_saveGCSLNPYT(o_errrow : Variant;
   i_cnt : string;
   i_putin_no : Variant;
   i_fis_dte : Variant;
   i_rowno : Variant;
   i_cost_unt : Variant;
   i_acct_cd : Variant;
   i_vendor_cd : Variant;
   i_user_id : Variant;
   i_putin_mony : Variant;
   i_delay_days : Variant;
   i_delay_mony : Variant;
   i_text : Variant;
   i_cont_edte : Variant;
   i_hospi : Variant;
   i_row : Variant;
   i_eztran : Variant) : Integer;

// 검수입고분 자료를 전표대체처리
function gca_p_saveGCSLIPFT(PUTIN_NO : Variant;
   FIS_DTE : Variant;
   ROWNO : Variant;
   COST_UNT : Variant;
   FUNDS_CD : Variant;
   ACCT_CD : Variant;
   VENDOR_CD : Variant;
   ID : Variant;
   MONY : Variant;
   TEXT : Variant;
   HOSPI : Variant;
   GCBGAGRT_NO : Variant;
   COUNT : Integer) : Integer;

// 고정자산 입고정보를 미불정보에 Insert함
function gca_p_saveGCSLNPYT02(o_errrow : Variant;
   i_cnt : string;
   i_mgtno : Variant;
   i_fis_dte : Variant;
   i_rowno : Variant;
   i_cost_unt : Variant;
   i_acct_cd : Variant;
   i_vendor_cd : Variant;
   i_user_id : Variant;
   i_putin_mony : Variant;
   i_text : Variant;
   i_hospi : Variant;
   i_row : Variant;
   i_delay_days : Variant;
   i_delay_mony : Variant;
   i_EZTran : Variant) : Integer;

// 구매재고의 검수입고데이터를 세금계산서 insert
function gca_p_saveGCTAXBLT(ISSUE_DTE : Variant;
   VENDOR_CD : Variant;
   TEXT : Variant;
   MONY : Variant;
   COST_UNT : Variant;
   REGDTE : Variant;
   REG_USR : Variant;
   COUNT : Integer) : Integer;

// 세금계산서등록
function gca_p_regGCTAXBLT(FLAG : Variant;
   NEW_HOSPI : Variant;
   NEW_FIS_YR : Variant;
   NEW_QUARTER : Variant;
   SEQ : Variant;
   ISSUE_DTE : Variant;
   REGDTE : Variant;
   REG_USR : Variant;
   VALID : Variant;
   BOOK_NO : Variant;
   SEQNO : Variant;
   MTR_CLS_CD : Variant;
   TAXBIL_CD : Variant;
   NEW_BUY_YN : Variant;
   VENDOR_CD : Variant;
   SUP_MONY : Variant;
   TAX : Variant;
   TEXT : Variant;
   COST_UNT : Variant;
   MONY : Variant;
   OLD_HOSPI : Variant;
   OLD_FIS_YR : Variant;
   OLD_QUARTER : Variant;
   OLD_BUY_YN : Variant;
   OLD_BOOK_NO : Variant;
   ACCT_CD : Variant;
   ACCT_NM : Variant;
   COUNT : Integer) : Integer; overload;

// 세금계산서등록   - 자동등록
function gca_p_regGCTAXBLT(FLAG : Variant;
   NEW_HOSPI : Variant;
   NEW_FIS_YR : Variant;
   NEW_QUARTER : Variant;
   SEQ : Variant;
   ISSUE_DTE : Variant;
   REGDTE : Variant;
   REG_USR : Variant;
   VALID : Variant;
   BOOK_NO : Variant;
   SEQNO : Variant;
   MTR_CLS_CD : Variant;
   TAXBIL_CD : Variant;
   NEW_BUY_YN : Variant;
   VENDOR_CD : Variant;
   SUP_MONY : Variant;
   TAX : Variant;
   TEXT : Variant;
   COST_UNT : Variant;
   MONY : Variant;
   OLD_HOSPI : Variant;
   OLD_FIS_YR : Variant;
   OLD_QUARTER : Variant;
   OLD_BUY_YN : Variant;
   OLD_BOOK_NO : Variant;
   ACCT_CD : Variant;
   ACCT_NM : Variant;
   SLIPFT_NO: Variant;
   COUNT : Integer) : Integer;    overload;


// 권별세금계산서 수정
function gca_p_updGCTAXBLT(FLAG : Variant;
   NEW_HOSPI : Variant;
   NEW_FIS_YR : Variant;
   NEW_QUARTER : Variant;
   SEQ : Variant;
   ISSUE_DTE : Variant;
   REGDTE : Variant;
   REG_USR : Variant;
   VALID : Variant;
   BOOK_NO : Variant;
   SEQNO : Variant;
   MTR_CLS_CD : Variant;
   TAXBIL_CD : Variant;
   NEW_BUY_YN : Variant;
   VENDOR_CD : Variant;
   SUP_MONY : Variant;
   TAX : Variant;
   TEXT : Variant;
   COST_UNT : Variant;
   MONY : Variant;
   OLD_HOSPI : Variant;
   OLD_FIS_YR : Variant;
   OLD_QUARTER : Variant;
   OLD_BUY_YN : Variant;
   COUNT : Integer) : Integer;

// 지출내역에 대한 수수료 정보를 수수료 정보에 Insert함
function gca_p_saveGCSLNFEE(
   i_cnt : Integer;
   i_fis_dte : Variant;
   i_sheet_no : Variant;
   i_putin_no : Variant;
   i_cont_rn : Variant;
   i_acct_cd : Variant;
   i_fee : Variant;
   i_fee_mony : Variant;
   i_yn : Variant) : Integer;

implementation

uses GCCMNDMT,
   GCCommon,
   mUtils;

var
   iHOSPI : string = '';
   iSLP_CD : string = '';
   iFUNDS_KND_CD : string = '';
   iACCT_CD1 : string = '';
   iACCT_CD2 : string = '';
   iACCT_CD3 : string = '';
   iSLP_ACT_CD : string = '';
   iBIL_CD : string = '';
   iFUNDS_KND_CD1 : string = '';
   iBNK_CD : string = '';
   iSEQNO1 : string = '';
   iACCNO : string = '';
   iSEQNO : string = '';
   iROWNO : Integer = 0;
   gDELAY_ACCT : string = '612992';               // 지체상금
   m_MONY : string = '0';                         // 마이너스 입고금액의 합계
   m_DELAY_MONY : string = '0';                   // 마이너스 지체상금의 합계

   // 전표삭제

function gca_p_delGCSLNPYT(FIS_DTE : string; SLP_CD : string; BIL_NO : string) : Integer;
var
   iCnt : Integer;
   FIS_MONTH : string;
   wADOQuery : TADOQuery;
   wRc : Integer;
   wACCT_CD, wMONY : string;
begin
   Result := 0;
   wRc := 0;
   iCnt := 0;
   FIS_MONTH := '';

   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;
   wRc := begin_work(wADOQuery);

   with wADOQuery do
   begin
      // 검수입고 대체
      if ((SLP_CD = 'A') or (SLP_CD = '6')) then
      begin
         Close;
         Sql.Clear;
         // 대체전표 삭제시 지출전표가 있으면 삭제할 수 었다 */
         SQL.Text := 'select *                           '
            + '  from GCSLNPYT                    '
            + ' where RPLC_SLPNO LIKE :iRPLC_SLPNO'
            + '   and OG_DTE is not NULL          ';
         Parameters.ParamByName('iRPLC_SLPNO').Value := FIS_DTE + '6' + BIL_NO + '%';
         Open;
         iCnt := RecordCount;

         if (iCnt > 0) then
         begin
            wRc := rollback_work(wADOQuery);
            wADOQuery.Destroy;
            MessageDlgTimer('검수대체전표삭제불가 : 지출처리된 전표가 존재합니다.');
            Exit;
         end;

         Close;
         Sql.Clear;
         // 대체전표 삭제시 지출전표가 있으면 삭제할 수 었다 */
         SQL.Text := 'select *                           '
            + '  from GCPSLPFT                    '
            + ' where RPLC_SLPNO LIKE :iRPLC_SLPNO'
            + '   and SLP_ACT_CD = ''5''          ';
         Parameters.ParamByName('iRPLC_SLPNO').Value := FIS_DTE + '6' + BIL_NO + '%';
         Open;
         iCnt := RecordCount;

         if (iCnt > 0) then
         begin
            try
               Close;
               Sql.Clear;
               SQL.Text := 'update GCPSLPFT                    '
                  + '   set SLP_ACT_CD = ''3''          '
                  + '     , RPLC_SLPNO = rtrim('''')    '
                  + ' where RPLC_SLPNO LIKE :iRPLC_SLPNO';
               Parameters.ParamByName('iRPLC_SLPNO').Value := FIS_DTE + '6' + BIL_NO + '%';

               SQLWriter(SQL);

               ExecSql;
            except
               on E : Exception do
               begin
                  wRc := rollback_work(wADOQuery);
                  wADOQuery.Destroy;
                  MessageDlgTimer('가전표 대체여부 수정시 오류가 발생했습니다..' + #13#10 + '[' + E.Message + ']');
                  Exit;
               end;
            end;
         end;

         // 2002-01-30 입고공통에 회계대체여부 설정 같은 입고번호중 대체번호가 다른대체가 존재하지 않을경우 'N'으로 설정
         try
            Close;
            Sql.Clear;
            SQL.Text := 'update GEMDPICT                                        '
               + '   set SLP_YN = ''N''                                  '
               + ' where PUTIN_CLS + DEPT_CD  + YR + CONVERT(VARCHAR(5),SEQ) in '
               + '( select SUBSTRING(PUTIN_NO,1,1) + RTRIM(SUBSTRING(PUTIN_NO,2,5)) + SUBSTRING(PUTIN_NO,7,4) + CONVERT(VARCHAR(5),CONVERT(NUMERIC,RTRIM(SUBSTRING(PUTIN_NO,11,5)))) '
               + '    from GCSLNPYT  a                                   '
               + '   where RPLC_SLPNO LIKE :iRPLC_SLPNO                  '
               + '     and not exists                                    '
               + '           (  select ''Y''                             '
               + '                from GCSLNPYT b                        '
               + '               where b.RPLC_YN  is not null            '
               + '                 and b.PUTIN_NO   = a.PUTIN_NO         '
               + '                 and b.RPLC_SLPNO <> a.RPLC_SLPNO ) )  ';
            Parameters.ParamByName('iRPLC_SLPNO').Value := FIS_DTE + '6' + BIL_NO + '%';

            SQLWriter(SQL);

            ExecSql;
         except
            on E : Exception do
            begin
               wRc := rollback_work(wADOQuery);
               wADOQuery.Destroy;
               MessageDlgTimer('입고공통에 회계대체여부 수정시 오류가 발생했습니다...' + #13#10 + '[' + E.Message + ']');
               Exit;
            end;
         end;

         // 미불관리대장에 대체여부 수정한다.
         try
            Close;
            Sql.Clear;
            SQL.Text := 'update GCSLNPYT                      '
               + '   set RPLC_YN    = ''N''            '
               + '     , RPLC_SLPNO = rtrim('''')      '
               + ' where RPLC_SLPNO LIKE :iRPLC_SLPNO  ';
            Parameters.ParamByName('iRPLC_SLPNO').Value := FIS_DTE + '6' + BIL_NO + '%';

            SQLWriter(SQL);

            ExecSql;
         except
            on E : Exception do
            begin
               wRc := rollback_work(wADOQuery);
               wADOQuery.Destroy;
               MessageDlgTimer('미불관리에 대체여부 수정시 오류가 발생했습니다..' + #13#10 + '[' + E.Message + ']');
               Exit;
            end;
         end;
      end;

      // 경과비용 대체
      if (SLP_CD = 'B') then
      begin
         FIS_MONTH := Copy(FIS_DTE, 5, 2);
         // 비용계정에 월별 대체여부 수정한다.
         try
            Close;
            Sql.Clear;
            SQL.Text := 'update GCRPLCOT  '
               + '   set JAN_MARK   = CASE ''' + FIS_MONTH + ''' WHEN ''01'' THEN '''' ELSE JAN_MARK END  '
               + '     ,	FEB_MARK   = CASE ''' + FIS_MONTH + ''' WHEN ''02'' THEN '''' ELSE FEB_MARK END  '
               + '     , MAR_MARK   = CASE ''' + FIS_MONTH + ''' WHEN ''03'' THEN '''' ELSE MAR_MARK END  '
               + '     , APR_MARK   = CASE ''' + FIS_MONTH + ''' WHEN ''04'' THEN '''' ELSE APR_MARK END  '
               + '     , MAY_MARK   = CASE ''' + FIS_MONTH + ''' WHEN ''05'' THEN '''' ELSE MAY_MARK END  '
               + '     , JUN_MARK   = CASE ''' + FIS_MONTH + ''' WHEN ''06'' THEN '''' ELSE JUN_MARK END  '
               + '     , JUL_MARK   = CASE ''' + FIS_MONTH + ''' WHEN ''07'' THEN '''' ELSE JUL_MARK END  '
               + '     , AUG_MARK   = CASE ''' + FIS_MONTH + ''' WHEN ''08'' THEN '''' ELSE AUG_MARK END  '
               + '     , SEP_MARK   = CASE ''' + FIS_MONTH + ''' WHEN ''09'' THEN '''' ELSE SEP_MARK END  '
               + '     , OCT_MARK   = CASE ''' + FIS_MONTH + ''' WHEN ''10'' THEN '''' ELSE OCT_MARK END  '
               + '     , NOV_MARK   = CASE ''' + FIS_MONTH + ''' WHEN ''11'' THEN '''' ELSE NOV_MARK END  '
               + '     , DEC_MARK   = CASE ''' + FIS_MONTH + ''' WHEN ''12'' THEN '''' ELSE DEC_MARK END  '
               + ' where ( CASE ''' + FIS_MONTH + ''' WHEN ''01'' THEN JAN_MARK                           '
               + '          		              	   WHEN ''02'' THEN FEB_MARK                           '
               + '       	  	               	   WHEN ''03'' THEN MAR_MARK                           '
               + '       		                 	   WHEN ''04'' THEN APR_MARK                           '
               + '       		                 	   WHEN ''05'' THEN MAY_MARK                           '
               + '       		                 	   WHEN ''06'' THEN JUN_MARK                           '
               + '       		                	   WHEN ''07'' THEN JUL_MARK                           '
               + '       		                	   WHEN ''08'' THEN AUG_MARK                           '
               + '       		                	   WHEN ''09'' THEN SEP_MARK                           '
               + '       		              	     WHEN ''10'' THEN OCT_MARK                           '
               + '       		              	     WHEN ''11'' THEN NOV_MARK                           '
               + '       		              	     WHEN ''12'' THEN DEC_MARK END ) = :iMARK            ';

            Parameters.ParamByName('iMARK').Value := FIS_DTE + 'B' + BIL_NO;

            SQLWriter(SQL);

            ExecSql;
         except
            on E : Exception do
            begin
               wRc := rollback_work(wADOQuery);
               wADOQuery.Destroy;
               MessageDlgTimer('비용계정에 대체여부 수정시 오류가 발생했습니다...' + #13#10 + '[' + E.Message + ']');
               Exit;
            end;
         end;
      end;

      // 직접비용계정 : 예산추산지출의 집행액내역을 삭제한다. (05-01-11)
      try
         Close;
         Sql.Clear;
         SQL.Text := 'DELETE FROM GCBGAGRT                                         '
            + ' WHERE BUD_DTE    = ''' + FIS_DTE + '''                      '
            + '   AND BUD_REQ_NO = ''' + FIS_DTE + SLP_CD + BIL_NO + '''    '
            + '   AND ACCT_CD    IN ( SELECT ACCT_CD FROM GCSLIPFT          '
            + '                        WHERE FIS_DTE = ''' + FIS_DTE + '''  '
            + '                          AND SLP_CD  = ''' + SLP_CD + '''  '
            + '                          AND BIL_NO  = ''' + BIL_NO + ''') '
            + '   AND BUD_CD     = ''2''                                    '
            + '   AND BUD_SEQ    = 3                                        '
            + '   AND BUD_SEQNO  = 1                                        '
            + '   AND ESTI_MONY  = 0                                        ';

         SQLWriter(SQL);

         ExecSql;
      except
         on E : Exception do
         begin
            wRc := rollback_work(wADOQuery);
            wADOQuery.Destroy;
            MessageDlgTimer('예산집행액내역 삭제시 오류발생했습니다.' + #13#10 + '[' + E.Message + ']');
            Exit;
         end;
      end;

      // 2020.07.27, 김민우(2020210)...지난 전표를 자꾸 삭제하고...심지어 기억도 못함....Start
      // 불안해하는 문팀장님을 위해 특별히? 삭제 전표 HISTORY 테이블 인서트 되도록 생성....
      try
         Close;
         Sql.Clear;
         SQL.Text := ' INSERT INTO GCSLIPFT_HIS                          '
            + ' SELECT * , ''' + gUserID + ''', getdate() FROM GCSLIPFT  '
            + '  where FIS_DTE = ''' + FIS_DTE + '''  '
            + '    and SLP_CD  = ''' + SLP_CD + '''   '
            + '    and BIL_NO  = ''' + BIL_NO + '''   ';

         SQLWriter(SQL);

         ExecSql;
      except
         on E : Exception do
         begin
            wRc := rollback_work(wADOQuery);
            wADOQuery.Destroy;
            MessageDlgTimer('전표 삭제이력 생성에 실패했습니다.' + #13#10 + '[' + E.Message + ']');
            Exit;
         end;
      end;
      // 2020.07.27, 김민우(2020210)...지난 전표를 자꾸 삭제하고...심지어 기억도 못함....
      // 불안해하는 문팀장님을 위해 특별히? 삭제 전표 HISTORY 테이블 인서트 되도록 생성.... End...

      // 전표 삭제
      try
         Close;
         Sql.Clear;
         SQL.Text := ' delete GCSLIPFT                   '
            + '  where FIS_DTE = ''' + FIS_DTE + '''  '
            + '    and SLP_CD  = ''' + SLP_CD + '''   '
            + '    and BIL_NO  = ''' + BIL_NO + '''   ';

         SQLWriter(SQL);

         ExecSql;
      except
         on E : Exception do
         begin
            wRc := rollback_work(wADOQuery);
            wADOQuery.Destroy;
            MessageDlgTimer('전표삭제시 오류가 발생했습니다...' + #13#10 + '[' + E.Message + ']');
            Exit;
         end;
      end;
   end;

   wRc := commit_work(wADOQuery);
   wADOQuery.Destroy;
   Result := 1;
end;

// 전표,대체내역 삭제

function gca_del_GCSLNPYT1(PUTIN_NO : string) : Integer;
var
   iCnt : Integer;
   wADOQuery : TADOQuery;
   wRc : Integer;
   wFIS_DTE : string;
   wSLP_CD : string;
   wBIL_NO : string;
   wROWNO : string;
   wROWNO1 : string;
   wACCT_CD : string;
   wMONY : string;
begin
   Result := 0;
   wRc := 0;
   iCnt := 0;

   // ADOQuery Create
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;
   wRc := begin_work(wADOQuery);

   with wADOQuery do
   begin
      Close;
      Sql.Clear;
      SQL.Text := 'select *                             '
         + '  from GCSLNPYT                      '
         + ' where PUTIN_NO = ''' + PUTIN_NO + '''  '
         + '   and ACCT_CD LIKE ''6%''           ';
      Open;
      iCnt := RecordCount;

      if (iCnt = 0) then
      begin
         // 대체전표 삭제
         try
            Close;
            Sql.Clear;
            // 입고번호에 해당하는 대체전표를 가져온다.   (04.05.13)
            SQL.Text := 'SELECT RPLC_SLPNO, ACCT_CD, MONY       '
               + '   FROM GCSLNPYT                       '
               + '  WHERE PUTIN_NO   = ''' + PUTIN_NO + '''  '
               + '    AND OG_SCHDTE  IS  NULL            ';
            Open;
            // 삭제될 키값을 가져온다
            wFIS_DTE := Copy(FieldByName('RPLC_SLPNO').AsString, 1, 8);
            wSLP_CD := Copy(FieldByName('RPLC_SLPNO').AsString, 9, 1);
            wBIL_NO := Copy(FieldByName('RPLC_SLPNO').AsString, 10, 3);
            wROWNO := IntToStr(StrToInt(Copy(FieldByName('RPLC_SLPNO').AsString, 13, 4)));
            wROWNO1 := IntToStr(StrToInt(Copy(FieldByName('RPLC_SLPNO').AsString, 13, 4)) + 1);
            // 예산정보를 삭제하기 위한 계정코드, 금액 조회 (05-01-11)
            wACCT_CD := FieldByName('ACCT_CD').AsString;
            wMONY := FloatToSTr(FieldByName('MONY').AsFloat);

            // 전표삭제 ( 대체전표 발생시 외상매입금 계정이 하나 더 생기므로 두개의 행을 삭제해준다. )
            Close;
            Sql.Clear;
            SQL.Text := ' DELETE FROM GCSLIPFT  '
               + '  WHERE FIS_DTE = ''' + wFIS_DTE + ''' '
               + '    AND SLP_CD  = ''' + wSLP_CD + ''' '
               + '    AND BIL_NO  = ''' + wBIL_NO + ''' '
               + '    AND ( ROWNO = ' + wROWNO + ' OR ROWNO = ' + wROWNO1 + ')';

            SQLWriter(SQL);

            ExecSql;
         except
            on E : Exception do
            begin
               wRc := rollback_work(wADOQuery);
               wADOQuery.Destroy;
               MessageDlgTimer('미불관리 대체전표번호 삭제시 오류가 발생했습니다...' + #13#10 + '[' + E.Message + ']');
               Exit;
            end;
         end;

         // 2002-01-30 입고공통에 회계대체여부 설정 같은 입고번호중 대체번호가 다른대체가 존재하지 않을경우 'N'으로 설정
         try
            Close;
            Sql.Clear;
            SQL.Text := ' update GEMDPICT                                               '
               + '    set SLP_YN = ''N''                                         '
               + '   where (PUTIN_CLS+DEPT_CD+YR+CONVERT(VARCHAR(4),SEQ)) in     '
               + ' (select SUBSTRING(PUTIN_NO,1,1) + RTRIM(SUBSTRING(PUTIN_NO,2,5)) + SUBSTRING(PUTIN_NO,7,4) + CONVERT(VARCHAR(4),CONVERT(NUMERIC,SUBSTRING(PUTIN_NO,11,4))) '
               + '    from GCSLNPYT                                              '
               + '   where PUTIN_NO = ''' + PUTIN_NO + '''                           '
               + '     AND NOT EXISTS ( SELECT ''Y''                             '
               + '                        FROM GCSLNPYT B, GCSLNPYT A            '
               + '                       WHERE B.RPLC_YN IS NOT NULL             '
               + '                         AND A.PUTIN_NO   = ''' + PUTIN_NO + '''   '
               + '                         AND B.PUTIN_NO   = A.PUTIN_NO         '
               + '                         AND B.RPLC_SLPNO <> A.RPLC_SLPNO ) )  ';

            SQLWriter(SQL);

            ExecSql;
         except
            on E : Exception do
            begin
               wRc := rollback_work(wADOQuery);
               wADOQuery.Destroy;
               MessageDlgTimer('입고공통에 회계대체여부 수정시 오류가 발생했습니다....' + #13#10 + '[' + E.Message + ']');
               Exit;
            end;
         end;
      end;

      // 미불정보 삭제
      try
         Close;
         Sql.Clear;
         SQL.Text := 'delete from GCSLNPYT               '
            + '	where PUTIN_NO = ''' + PUTIN_NO + ''' '
            + '   and OG_SCHDTE IS NULL           ';

         SQLWriter(SQL);

         ExecSql;
      except
         on E : Exception do
         begin
            wRc := rollback_work(wADOQuery);
            wADOQuery.Destroy;
            MessageDlgTimer('미불관리 삭제시 오류가 발생했습니다....' + #13#10 + '[' + E.Message + ']');
            Exit;
         end;
      end;

      // 직접비용계정 : 예산추산지출의 집행액내역을 삭제한다. (05-01-11)
      try
         Close;
         Sql.Clear;
         SQL.Text := 'DELETE FROM GCBGAGRT                      '
            + ' WHERE BUD_DTE    = ''' + wFIS_DTE + '''  '
            + '   AND ACCT_CD    = ''' + wACCT_CD + '''  '
            + '   AND BUD_REQ_NO = ''' + wFIS_DTE + wSLP_CD + wBIL_NO + ''''
            + '   AND BUD_CD     = ''2''                 '
            + '   AND BUD_SEQ    = 3                     '
            + '   AND BUD_SEQNO  = 1                     '
            + '   AND ESTI_MONY  = 0                     '
            + '   AND USED_MONY  = ' + wMONY;

         SQLWriter(SQL);

         ExecSql;
      except
         on E : Exception do
         begin
            wRc := rollback_work(wADOQuery);
            wADOQuery.Destroy;
            MessageDlgTimer('예산집행액내역 삭제시 오류발생했습니다.' + #13#10 + '[' + E.Message + ']');
            Exit;
         end;
      end;
   end;

   wRc := commit_work(wADOQuery);
   wADOQuery.Destroy;
   Result := 1;
end;

// 지출확인처리 전표삭제

function gca_p_delGCPSLPFT(PUTIN_NO : Variant;
   ROWNO : Variant;
   SLP_CD : Variant;
   COMP_YN : Variant;
   OLD_OG_DTE : Variant;
   OG_DTE : Variant;
   ACCT_CD : Variant;
   COST_UNT : Variant;
   VENDOR_CD : Variant;
   MONY : Variant;
   DELAY_MONY : Variant;
   TEXT : Variant;
   REG_USR : Variant;
   FUNDS_CD : Variant;
   CHECK_NO : Variant;
   HOSPI : Variant;
   COUNT : Integer) : Integer;
var
   wRet : Integer;
   wADOQuery : TADOQuery;
   i, wRc : Integer;
begin
   Result := 0;
   wRc := 0;

   // ADOQuery Create
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;

   // Transaction을 전체적으로 설정..JJY
   wRc := begin_work(wADOQuery);

   // 조회된 건수만큼 입력한다.
   for i := 0 to COUNT - 1 do
   begin
      // 지출일자 Null일 경우
      if (trim(OG_DTE[i]) = '') then
      begin
         wRet := gca_p_DEL_GCSLIPFT(PUTIN_NO[i],
            COMP_YN[i],
            VENDOR_CD[i],
            ACCT_CD[i],
            OLD_OG_DTE[i],
            OG_DTE[i]);
         if wRet = 0 then
         begin
            wRc := rollback_work(wADOQuery);
            wADOQuery.Destroy;
            Exit;
         end;
      end
         // 지출일자 세팅시 전표입력
      else
      begin
         // 입력한 전표가 아닌 경우
         if (trim(OLD_OG_DTE[i]) = '') then
         begin
            wRet := gca_p_INS_GCSLIPFT(PUTIN_NO[i], ROWNO[i],
               COMP_YN[i], SLP_CD[i],
               OLD_OG_DTE[i], OG_DTE[i],
               ACCT_CD[i], VENDOR_CD[i],
               COST_UNT[i], TEXT[i],
               MONY[i], DELAY_MONY[i],
               FUNDS_CD[i],
               CHECK_NO[i], REG_USR[i],
               HOSPI[i]);
            if wRet = 0 then
            begin
               wRc := rollback_work(wADOQuery);
               wADOQuery.Destroy;
               Exit;
            end;
         end
            // 입력된 전표인 경우
         else
         begin
            wRet := gca_p_UPD_GCSLIPFT(PUTIN_NO[i], SLP_CD[i],
               OLD_OG_DTE[i], OG_DTE[i],
               FUNDS_CD[i], CHECK_NO[i],
               REG_USR[i]);
            if wRet = 0 then
            begin
               wRc := rollback_work(wADOQuery);
               wADOQuery.Destroy;
               Exit;
            end;
         end;
      end;

      with wADOQuery do
      begin
         try
            Close;
            Sql.Clear;
            // 미불데이터 수정
            SQL.Text := 'UPDATE GCSLNPYT                                 '
               + '   set OG_DTE   = rtrim(''' + OG_DTE[i] + ''')  '
               + '      ,CHECK_NO = rtrim(''' + CHECK_NO[i] + ''')  '
               + '      ,FUNDS_CD = rtrim(''' + FUNDS_CD[i] + ''')  '
               + ' where PUTIN_NO = ''' + PUTIN_NO[i] + '''         '
               + '   and ROWNO    = ' + ROWNO[i];

            SQLWriter(SQL);

            ExecSql;
         except
            on E : Exception do
            begin
               wRc := rollback_work(wADOQuery);
               wADOQuery.Destroy;
               MessageDlgTimer('미불에 지출일자,수표번호 수정시 오류가 발생했습니다...' + #13#10 + '[' + E.Message + ']');
               Exit;
            end;
         end;
      end;
   end;

   wRc := commit_work(wADOQuery);
   wADOQuery.Destroy;
   Result := 1;
end;

// 지출일자 세팅시 전표 입력

function gca_p_INS_GCSLIPFT(PUTIN_NO : string;
   ROWNO : string;
   COMP_YN : string;
   SLP_CD : string;
   OLD_OG_DTE : string;
   OG_DTE : string;
   ACCT_CD : string;
   VENDOR_CD : string;
   COST_UNT : string;
   TEXT : string;
   MONY : string;
   DELAY_MONY : string;
   FUNDS_CD : string;
   CHECK_NO : string;
   REG_USR : string;
   HOSPI : string) : Integer;
var
   nCnt : Integer;
   wADOQuery : TADOQuery;
begin
   Result := 0;
   nCnt := 0;
   m_MONY := '0';
   m_DELAY_MONY := '0';

   // 자동지출전표
   iSLP_CD := '5';
   iFUNDS_KND_CD := FUNDS_CD;
   iACCT_CD2 := gsGIACCT_CD;                      // 보통예금으로 변경 (2004-09-02)
   iACCT_CD3 := '612992';                         // 기타의 잡이익
   iBIL_CD := '1';                                // 증빙코드를 거래처로 세팅
   iHOSPI := HOSPI;
   // 전표처리단계를 세팅 => 수표번호가 있으면 '지출완료', 수표번호가 없으면 '지출처리'로 세팅
   if (CHECK_NO = '') then
      iSLP_ACT_CD := '7'
   else
      iSLP_ACT_CD := '8';

   // ADOQuery Create
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;

   with wADOQuery do
   begin
      // 처리할 금액 중에 마이너스 금액이 존재할 경우
      Close;
      Sql.Clear;
      SQL.Text := 'select * from GCSLNPYT                  '
         + ' where PUTIN_NO  = ''' + PUTIN_NO + ''' '
         + '   and VENDOR_CD = ''' + VENDOR_CD + ''' '
         + '   and ACCT_CD   = ''' + ACCT_CD + ''' '
         + '   and RPLC_YN   = ''Y''                '
         + '   and MONY      <  0                   ';
      Open;
      nCnt := RecordCount;

      // 마이너스 금액이 존재할 경우
      if (nCnt > 0) then
      begin
         Close;
         Sql.Clear;
         SQL.Text := 'select * from GCSLNPYT                 '
            + ' where PUTIN_NO  = ''' + PUTIN_NO + ''' '
            + '   and VENDOR_CD = ''' + VENDOR_CD + ''' '
            + '   and ACCT_CD   = ''' + ACCT_CD + ''' '
            + '   and OG_DTE IS NULL                  ';
         Open;
         nCnt := RecordCount;

         // 마이너스 금액과 지출일을 이미 모두 세팅했을 경우에는 전표입력을 할 필요가 없다
         if (nCnt = 0) then
         begin
            MessageDlgTimer('이미 처리된 마이너스 금액입니다. ');
            Result := 1;
            Exit;
         end
         else
         begin
            // 마이너스 금액을 처리하기 위해 입고금액, 지체상금의 합계를 구한다. */
            Close;
            Sql.Clear;
            SQL.Text := 'select SUM(MONY), SUM(DELAY_MONY)      '
               + '  from GCSLNPYT                        '
               + ' where PUTIN_NO  = ''' + PUTIN_NO + ''' '
               + '   and VENDOR_CD = ''' + VENDOR_CD + ''' '
               + '   and ACCT_CD   = ''' + ACCT_CD + ''' '
               + '   and RPLC_YN   = ''Y''               ';
            Open;
            m_MONY := Fields[0].AsString;
            m_DELAY_MONY := Fields[1].AsString;

            try
               // 마이너스 금액이 존재시 지출일자를 일괄 세팅한다.
               Close;
               Sql.Clear;
               SQL.Text := 'update GCSLNPYT                             '
                  + '   set OG_DTE    = rtrim(''' + OG_DTE + ''') '
                  + ' where PUTIN_NO  = ''' + PUTIN_NO + '''      '
                  + '   and VENDOR_CD = ''' + VENDOR_CD + '''      '
                  + '   and ACCT_CD   = ''' + ACCT_CD + '''      '
                  + '   and RPLC_YN   = ''Y''                    ';

               SQLWriter(SQL);

               ExecSql;
            except
               on E : Exception do
               begin
                  wADOQuery.Destroy;
                  MessageDlgTimer('마이너스금액이 존재시 지출일자 수정시 오류가 발생했습니다...' + #13#10 + '[' + E.Message + ']');
                  Exit;
               end;
            end;
         end;
      end
         // 마이너스 금액이 존재하지 않을 경우
      else
      begin
         // 마이너스 금액이 존재하지 않을 경우 입력받은 금액을 변수에 대입한다.
         m_MONY := MONY;
         m_DELAY_MONY := DELAY_MONY;
      end;

      // 차변계정을 설정하는 부분
      if (COMP_YN = 'M') then
      begin
         try
            Close;
            Sql.Clear;
            SQL.Text := 'select C_ACCT_CD from GCCACCTT     '
               + ' where ACCT_CD = ''' + ACCT_CD + ''' ';
            Open;
            iACCT_CD1 := Fields[0].AsString;
         except
            on E : Exception do
            begin
               wADOQuery.Destroy;
               MessageDlgTimer('물건비인 경우 대변계정 조회시 오류가 발생했습니다...' + #13#10 + '[' + E.Message + ']');
               Exit;
            end;
         end;
      end;

      // 지출전표인 경우
      if (SLP_CD = '2') and (OG_DTE <> '') then
      begin
         //가전표의 전표처리단계중 대변만 갱신된다.
         try
            Close;
            Sql.Clear;
            SQL.Text := 'update GCPSLPFT  '
               + '   set SLP_ACT_CD  = rtrim(''' + iSLP_ACT_CD + ''')        '
               + '     , FIS_DTE     = rtrim(''' + OG_DTE + ''')        '
               + ' where REGDTE      = SUBSTRING(''' + PUTIN_NO + ''', 1, 8)   '
               + '   and SLP_CD      = ''2''                               '
               + '   and SEQNO       = SUBSTRING(''' + PUTIN_NO + ''',10, 3)   '
               + '   and ROWNO       = ' + ROWNO;

            SQLWriter(SQL);

            ExecSql;
         except
            on E : Exception do
            begin
               wADOQuery.Destroy;
               MessageDlgTimer('지출전표 : 가전표수정시 오류가 발생했습니다...' + #13#10 + '[' + E.Message + ']');
               Exit;
            end;
         end;

         // 전표의 처리단계,처리일자 세팅. 대변만 갱신
         try
            Close;
            Sql.Clear;
            SQL.Text := 'update GCSLIPFT  '
               + '   set SLP_ACT_CD = rtrim(''' + iSLP_ACT_CD + ''')     '
               + '     , FIS_DTE    = rtrim(''' + OG_DTE + ''')     '
               + ' where REGDTE     = SUBSTRING(''' + PUTIN_NO + ''', 1, 8)'
               + '   and SLP_CD     = ''2''                            '
               + '   and SEQNO      = SUBSTRING(''' + PUTIN_NO + ''',10, 3)'
               + '   and ROWNO      = ' + ROWNO;

            SQLWriter(SQL);

            ExecSql;
         except
            on E : Exception do
            begin
               wADOQuery.Destroy;
               MessageDlgTimer('지출전표 : 전표수정시 오류가 발생했습니다...' + #13#10 + '[' + E.Message + ']');
               Exit;
            end;
         end;
      end;

      // 물건비: 지출하기 위해 자동대체한 경우 전표테이블에 자동지출전표 삽입
      if (SLP_CD = '6') and (OLD_OG_DTE = '') and (OG_DTE <> '') then
      begin
         // 전표번호를 결정하는 logic  2003.07.28 변경 where FIS_DTE = :OG_DTE */
         Close;
         Sql.Clear;
         SQL.Text := 'select ISNULL(max(SEQNO), ''000'')   '
            + '  from GCSLIPFT                      '
            + ' where REGDTE  = ''' + OG_DTE + ''' '
            + '   and SLP_CD  = ''' + iSLP_CD + ''' '
            + '   and VENDOR  = ''' + VENDOR_CD + ''' ';
         Open;
         iSEQNO := Fields[0].AsString;

         if (iSEQNO = '000') then
         begin
            Close;
            Sql.Clear;
            SQL.Text := 'select ISNULL(max(SEQNO), ''000'')   '
               + '  from GCSLIPFT                      '
               + ' where REGDTE  = ''' + OG_DTE + ''' '
               + '   and SLP_CD  = ''' + iSLP_CD + ''' ';
            Open;
            // SEQNO '001'로 만들기위함..
            iSEQNO := Format('%3.3d', [StrToInt(Fields[0].AsString) + 1]);
         end;

         // 입력행번호
         Close;
         Sql.Clear;
         SQL.Text := 'select ISNULL(max(ROWNO),0) + 1       '
            + '  from GCSLIPFT                       '
            + ' where REGDTE  = ''' + OG_DTE + ''' '
            + '   and SLP_CD  = ''' + iSLP_CD + ''' '
            + '   and SEQNO   = ''' + iSEQNO + ''' '
            + '   and VENDOR  = ''' + VENDOR_CD + ''' ';
         Open;
         iROWNO := Fields[0].AsInteger;

         // 미불계정 삭감.
         try
            Close;
            Sql.Clear;
            SQL.Text := 'INSERT INTO GCSLIPFT '
               + ' (    FIS_DTE	          '
               + '   ,  SLP_CD	            '
               + '   ,  SEQNO	            '
               + '   ,  ROWNO	            '
               + '   ,  HOSPI	            '
               + '   ,  REGDTE             '
               + '   ,  DEPT_CD	          '
               + '   ,  COST_UNT	          '
               + '   ,  FUNDS_KND_CD	      '
               + '   ,  ACCT_CD	          '
               + '   ,  D_MONY	            '
               + '   ,  C_MONY	            '
               + '   ,  DET_REQ_NO         '
               + '   ,  SLP_ACT_CD         '
               + '   ,  TITLE              '
               + '   ,  VENDOR             '
               + '   ,  BIL_CD	            '
               + '   ,  BIL_NO	            '
               + '   ,  MGTITEM1           '
               + '   ,  MGTITEM2           '
               + '   ,  CHECK_NO           '
               + '   ,  REG_USR )          '
               + ' VALUES              '
               + ' (   rtrim(''' + OG_DTE + ''') '
               + '   , rtrim(''' + iSLP_CD + ''') '
               + '   , rtrim(''' + iSEQNO + ''') '
               + '   , ' + IntToStr(iROWNO)
               + '   , rtrim(''' + iHOSPI + ''') '
               + '   , rtrim(''' + OG_DTE + ''') '
               + '   , rtrim(''' + COST_UNT + ''') '
               + '   , rtrim(''' + COST_UNT + ''') '
               + '   , rtrim(''' + iFUNDS_KND_CD + ''') '
               + '   , rtrim(''' + iACCT_CD1 + ''') '
               + '   , abs(CASE sign(' + m_MONY + '-0) WHEN  1 THEN ' + m_MONY + ' ELSE 0 END) ' // 마이너스금액이 아닐경우 차변
            + '   , abs(CASE sign(' + m_MONY + '-0) WHEN -1 THEN ' + m_MONY + ' ELSE 0 END) ' // 마이너스금액일 경우는   대변
            + '   , rtrim(''' + PUTIN_NO + ''') '
               + '   , rtrim(''' + iSLP_ACT_CD + ''') '
               + '   , rtrim(''' + TEXT + ''') '
               + '   , rtrim(''' + VENDOR_CD + ''') '
               + '   , rtrim(''' + iBIL_CD + ''') '
               + '   , rtrim(''' + iSEQNO + ''') '
               + '   , rtrim(''' + VENDOR_CD + ''') '
               + '   , rtrim(''' + ACCT_CD + ''') '
               + '   , rtrim(''' + CHECK_NO + ''') '
               + '   , rtrim(''' + REG_USR + '''))';

            SQLWriter(SQL);

            ExecSql;
         except
            on E : Exception do
            begin
               wADOQuery.Destroy;
               MessageDlgTimer('미불계정:전표입력시 오류가 발생했습니다...' + #13#10 + '[' + E.Message + ']');
               Exit;
            end;
         end;

         try
            // 당좌계정 삭감
            Close;
            Sql.Clear;
            SQL.Text := 'INSERT INTO GCSLIPFT '
               + ' (    FIS_DTE	          '
               + '   ,  SLP_CD	            '
               + '   ,  SEQNO	            '
               + '   ,  ROWNO	            '
               + '   ,  HOSPI	            '
               + '   ,  REGDTE             '
               + '   ,  DEPT_CD	          '
               + '   ,  COST_UNT	          '
               + '   ,  FUNDS_KND_CD	      '
               + '   ,  ACCT_CD	          '
               + '   ,  D_MONY	            '
               + '   ,  C_MONY	            '
               + '   ,  FUNDS_CD           '
               + '   ,  DET_REQ_NO         '
               + '   ,  SLP_ACT_CD         '
               + '   ,  TITLE              '
               + '   ,  VENDOR             '
               + '   ,  BIL_CD	            '
               + '   ,  BIL_NO	            '
               + '   ,  MGTITEM1           '
               + '   ,  MGTITEM2           '
               + '   ,  BNK_CD             '
               + '   ,  MGTNO              '
               + '   ,  ACCNO              '
               + '   ,  SVG_TRS_CD         '
               + '   ,  CHECK_NO           '
               + '   ,  REG_USR )          '
               + ' VALUES                  '
               + ' (   rtrim(''' + OG_DTE + ''') '
               + '   , rtrim(''' + iSLP_CD + ''') '
               + '   , rtrim(''' + iSEQNO + ''') '
               + '   , ' + IntToStr(iROWNO + 1)
               + '   , rtrim(''' + iHOSPI + ''') '
               + '   , rtrim(''' + OG_DTE + ''') '
               + '   , rtrim(''' + COST_UNT + ''') '
               + '   , rtrim(''' + COST_UNT + ''') '
               + '   , rtrim(''' + gsGIACCNOFUNDS + ''') '
               + '   , rtrim(''' + iACCT_CD2 + ''') '
               + '   , abs(CASE SIGN(' + m_MONY + '-ISNULL(' + m_DELAY_MONY + ',0)-0) WHEN -1 THEN ' + m_MONY + '-ISNULL(' + m_DELAY_MONY + ',0) ELSE 0 END) ' // 마이너스금액일 경우는 차변
            + '   , abs(CASE SIGN(' + m_MONY + '-ISNULL(' + m_DELAY_MONY + ',0)-0) WHEN  1 THEN ' + m_MONY + '-ISNULL(' + m_DELAY_MONY + ',0) ELSE 0 END) ' // 마이너스금액이 아닐경우 대변
            + '   , rtrim(''' + ACCT_CD + ''') '
               + '   , rtrim(''' + PUTIN_NO + ''') '
               + '   , rtrim(''' + iSLP_ACT_CD + ''') '
               + '   , rtrim(''' + TEXT + ''') '
               + '   , rtrim(''' + VENDOR_CD + ''') '
               + '   , rtrim(''' + iBIL_CD + ''') '
               + '   , rtrim(''' + iSEQNO + ''') '
               + '   , rtrim(''' + VENDOR_CD + ''') '
               + '   , rtrim(''' + ACCT_CD + ''') '
               + '   , rtrim(''' + gsGIACCNOBNKCD + ''') '
               + '   , rtrim(''' + gsGIACCNOSEQNO + ''') '
               + '   , rtrim(''' + gsGIACCNO + ''') '
               + '   , CASE SIGN(' + m_MONY + '-ISNULL(' + m_DELAY_MONY + ',0)-0) WHEN  1 THEN ''1'' ELSE ''0'' END ' // 마이너스금액이아닐경우 인출-마이너스금액일경우는 불입
            + '   , rtrim(''' + CHECK_NO + ''') '
               + '   , rtrim(''' + REG_USR + '''))';

            SQLWriter(SQL);

            ExecSql;
         except
            on E : Exception do
            begin
               wADOQuery.Destroy;
               MessageDlgTimer('보통예금계정:전표입력시 오류가 발생했습니다...' + #13#10 + '[' + E.Message + ']');
               Exit;
            end;
         end;

         if (StrToFloat(DELAY_MONY) > 0) then
         begin
            try
               // 지체상금 삭감
               Close;
               Sql.Clear;
               SQL.Text := 'INSERT INTO GCSLIPFT '
                  + ' (    FIS_DTE	          '
                  + '   ,  SLP_CD	            '
                  + '   ,  SEQNO	            '
                  + '   ,  ROWNO	            '
                  + '   ,  HOSPI	            '
                  + '   ,  REGDTE             '
                  + '   ,  DEPT_CD	          '
                  + '   ,  COST_UNT	          '
                  + '   ,  FUNDS_KND_CD	      '
                  + '   ,  ACCT_CD	          '
                  + '   ,  D_MONY	            '
                  + '   ,  C_MONY	            '
                  + '   ,  DET_REQ_NO         '
                  + '   ,  SLP_ACT_CD         '
                  + '   ,  TITLE              '
                  + '   ,  VENDOR             '
                  + '   ,  BIL_CD	            '
                  + '   ,  BIL_NO	            '
                  + '   ,  MGTITEM1           '
                  + '   ,  MGTITEM2           '
                  + '   ,  CHECK_NO           '
                  + '   ,  REG_USR )          '
                  + ' VALUES                  '
                  + ' (   rtrim(''' + OG_DTE + ''') '
                  + '   , rtrim(''' + iSLP_CD + ''') '
                  + '   , rtrim(''' + iSEQNO + ''') '
                  + '   , ' + IntToStr(iROWNO + 2)
                  + '   , rtrim(''' + iHOSPI + ''') '
                  + '   , rtrim(''' + OG_DTE + ''') '
                  + '   , rtrim(''' + COST_UNT + ''') '
                  + '   , rtrim(''' + COST_UNT + ''') '
                  + '   , rtrim(''' + iFUNDS_KND_CD + ''') '
                  + '   , rtrim(''' + iACCT_CD3 + ''') '
                  + '   , 0 '
                  + '   , ISNULL(' + m_DELAY_MONY + ',0) '
                  + '   , rtrim(''' + PUTIN_NO + ''') '
                  + '   , rtrim(''' + iSLP_ACT_CD + ''') '
                  + '   , rtrim(''' + TEXT + ''') '
                  + '   , rtrim(''' + VENDOR_CD + ''') '
                  + '   , rtrim(''' + iBIL_CD + ''') '
                  + '   , rtrim(''' + iSEQNO + ''') '
                  + '   , rtrim(''' + VENDOR_CD + ''') '
                  + '   , rtrim(''' + ACCT_CD + ''') '
                  + '   , rtrim(''' + CHECK_NO + ''') '
                  + '   , rtrim(''' + REG_USR + '''))';

               SQLWriter(SQL);

               ExecSql;
            except
               on E : Exception do
               begin
                  wADOQuery.Destroy;
                  MessageDlgTimer('지체상금 계정:전표입력시 오류가 발생했습니다...' + #13#10 + '[' + E.Message + ']');
                  Exit;
               end;
            end;
         end;
      end;                                        // 물건비
   end;                                           // with

   wADOQuery.Destroy;
   Result := 1;
end;

// 수표번호 수정시 전표수정

function gca_p_UPD_GCSLIPFT(PUTIN_NO : string;
   SLP_CD : string;
   OLD_OG_DTE : string;
   OG_DTE : string;
   FUNDS_CD : string;
   CHECK_NO : string;
   REG_USR : string) : Integer;
var
   wADOQuery : TADOQuery;
begin
   Result := 0;

   if (CHECK_NO = '') then
      iSLP_ACT_CD := '7'
   else
      iSLP_ACT_CD := '8';

   // ADOQuery Create
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;

   with wADOQuery do
   begin
      try
         Close;
         Sql.Clear;
         SQL.Text := ' UPDATE GCSLIPFT                                     '
            + '    set CHECK_NO     = rtrim(''' + CHECK_NO + ''') '
            + '      , SLP_ACT_CD   = rtrim(''' + iSLP_ACT_CD + ''') '
            + '      , UPDTPS       = rtrim(''' + REG_USR + ''') '
            + '      , FUNDS_KND_CD = rtrim(''' + FUNDS_CD + ''') '
            + '  where FIS_DTE      = ''' + OG_DTE + '''        '
            + '    and REGDTE       = ''' + OG_DTE + '''        '
            + '    and DET_REQ_NO   = ''' + PUTIN_NO + '''        '
            + '    and SLP_ACT_CD  >= ''7''                         '
            + '    and SLP_CD       = ''5''                         ';

         SQLWriter(SQL);

         ExecSql;
      except
         on E : Exception do
         begin
            wADOQuery.Destroy;
            MessageDlgTimer('물건비:전표수정시 오류가 발생했습니다...' + #13#10 + '[' + E.Message + ']');
            Exit;
         end;
      end;
   end;

   wADOQuery.Destroy;
   Result := 1;
end;

// 지출일자 NULL로 세팅시 전표 삭제

function gca_p_DEL_GCSLIPFT(PUTIN_NO : string;
   COMP_YN : string;
   VENDOR_CD : string;
   ACCT_CD : string;
   OLD_OG_DTE : string;
   OG_DTE : string) : Integer;
var
   wADOQuery : TADOQuery;
   nCnt : Integer;
begin
   Result := 0;

   // ADOQuery Create
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;

   with wADOQuery do
   begin
      if (COMP_YN = 'D') then
      begin
         try
            // 일건비인 경우에는 전표 삭제
            Close;
            Sql.Clear;
            SQL.Text := ' delete GCPSLPFT                                     '
               + '  where FIS_DTE = ''' + OG_DTE + '''                   '
               + '    and REGDTE  = SUBSTRING(''' + PUTIN_NO + ''',  1, 8) '
               + '    and SLP_CD  = SUBSTRING(''' + PUTIN_NO + ''',  9, 1) '
               + '    and SEQNO   = SUBSTRING(''' + PUTIN_NO + ''', 10, 3) ';

            SQLWriter(SQL);

            ExecSql;
         except
            on E : Exception do
            begin
               wADOQuery.Destroy;
               MessageDlgTimer('일건비:가전표삭제시 오류가 발생했습니다...' + #13#10 + '[' + E.Message + ']');
               Exit;
            end;
         end;
      end
      else
         if (COMP_YN = 'M') then
      begin
         try
            // 물건비인 경우에는 자동지출전표 삭제
            Close;
            Sql.Clear;
            SQL.Text := ' delete GCSLIPFT                      '
               + '  where FIS_DTE = ''' + OLD_OG_DTE + ''''
               + '    and SLP_CD  = ''5''               '
               + '    and VENDOR  = ''' + VENDOR_CD + ''' ';

            SQLWriter(SQL);

            ExecSql;
         except
            on E : Exception do
            begin
               wADOQuery.Destroy;
               MessageDlgTimer('물건비:지출전표삭제시 오류가 발생했습니다...' + #13#10 + '[' + E.Message + ']');
               Exit;
            end;
         end;

         // 처리할 금액 중에 마이너스 금액이 존재할 경우
         Close;
         Sql.Clear;
         SQL.Text := 'select *                                '
            + '  from GCSLNPYT                         '
            + ' where PUTIN_NO  = ''' + PUTIN_NO + ''' '
            + '   and VENDOR_CD = ''' + VENDOR_CD + ''' '
            + '   and ACCT_CD   = ''' + ACCT_CD + ''' '
            + '   and RPLC_YN   = ''Y''                '
            + '   and MONY      <  0                   ';
         Open;
         nCnt := RecordCount;

         if (nCnt > 0) then
         begin
            Close;
            Sql.Clear;
            SQL.Text := 'select *                                '
               + '  from GCSLNPYT                         '
               + ' where PUTIN_NO  = ''' + PUTIN_NO + ''' '
               + '   and VENDOR_CD = ''' + VENDOR_CD + ''' '
               + '   and ACCT_CD   = ''' + ACCT_CD + ''' '
               + '   and OG_DTE IS NOT NULL               ';
            Open;
            nCnt := RecordCount;

            // 마이너스 금액이 존재시 지출일자를 NULL로 세팅 안 된것이 있으면 일괄 세팅한다.
            if (nCnt > 0) then
            begin
               // 마이너스 금액이 존재시 지출일자를 일괄 삭제한다. 지출일자를 삭제시 지출예정일, 행번호, 수표번호를 일괄적으로 삭제한다
               try
                  Close;
                  Sql.Clear;
                  SQL.Text := 'update GCSLNPYT'
                     + '   set OG_DTE    = rtrim('''')  '
                     + '     , CHECK_NO  = rtrim('''')  '
                     + '     , FUNDS_CD  = rtrim('''')  '
                     + ' 		, ORDER_NO  = 0            '
                     + ' where PUTIN_NO  = ''' + PUTIN_NO + ''' '
                     + '   and VENDOR_CD = ''' + VENDOR_CD + ''' '
                     + '   and ACCT_CD   = ''' + ACCT_CD + ''' '
                     + '   and RPLC_YN   = ''Y''                ';

                  SQLWriter(SQL);

                  ExecSql;
               except
                  on E : Exception do
                  begin
                     wADOQuery.Destroy;
                     MessageDlgTimer('마이너스금액이 존재시 지출일자 NULL로 수정시 오류가 발생했습니다...' + #13#10 + '[' + E.Message + ']');
                     Exit;
                  end;
               end;
            end;
         end;

         // 같은 전표번호인 미불관리 자료의 지출일자를 모두 NULL로 세팅한다.
         // 지출일자를 삭제시 지출예정일, 행번호, 수표번호를 일괄적으로 삭제한다.
         // 지출예정일자는 삭제하지 않음 (왜? 물건비예정관리부터 다시해야 되니깐 번거로워여~)
         try
            Close;
            Sql.Clear;
            SQL.Text := 'update GCSLNPYT                          '
               + '   set OG_DTE     = rtrim('''')          '
               + '     , CHECK_NO   = rtrim('''')          '
               + '     , FUNDS_CD   = rtrim('''')          '
               + '     , ORDER_NO   = 0                    '
               + ' where OG_DTE     = rtrim(''' + OLD_OG_DTE + ''') '
               + '   and VENDOR_CD  = rtrim(''' + VENDOR_CD + ''') '
               + '   and RPLC_YN    = ''Y''                ';

            SQLWriter(SQL);

            ExecSql;
         except
            on E : Exception do
            begin
               wADOQuery.Destroy;
               MessageDlgTimer('물건비 미불관리 일자 NULL로 세팅시 오류가 발생했습니다...' + #13#10 + '[' + E.Message + ']');
               Exit;
            end;
         end;
      end;
   end;

   wADOQuery.Destroy;
   Result := 1;
end;

// 수표발행부조회시 수표일자세팅

function gca_p_updGCCHKT(COMP_YN : Variant;
   OG_DTE : Variant;
   REGDTE : Variant;
   OLD_CHECK_NO : Variant;
   NEW_CHECK_NO : Variant;
   EXCG_DTE : Variant;
   SHEETNO : Variant;
   SEQNO : Variant;
   VENDOR_CD : Variant;
   COUNT : Integer) : Integer;
var
   i, wRc : Integer;
   wADOQuery : TADOQuery;
begin
   Result := 0;
   wRc := 0;
   iSLP_ACT_CD := '';

   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;
   wRc := begin_work(wADOQuery);

   with wADOQuery do
   begin
      // 조회된 건수만큼 입력한다.
      for i := 0 to COUNT - 1 do
      begin
         // 일건비
         if COMP_YN[i] = 'D' then
         begin
            // 수표번호를 입력했을 때
            if (NEW_CHECK_NO[i] <> '') then
            begin
               // 기존의 수표번호가 없으면 수표번호 신규 등록
               if (OLD_CHECK_NO[i] = '') then
               begin
                  try
                     // 전표에 수표교환일자를 수정한다.
                     Close;
                     Sql.Clear;
                     SQL.Text := ' update GCPSLPFT                                      '
                        + '    set SLP_ACT_CD = ''8''                            '
                        + '      , EXCG_DTE   = rtrim(''' + EXCG_DTE[i] + ''') '
                        + '      , CHECK_NO   = rtrim(''' + NEW_CHECK_NO[i] + ''') '
                        + '  where REGDTE     = ''' + REGDTE[i] + '''        '
                        + '    and FIS_DTE    = ''' + OG_DTE[i] + '''        '
                        + '    and SLP_CD     = ''2''                            '
                        + '    and SEQNO      = ''' + SEQNO[i] + '''        '
                        + '    and SLP_ACT_CD >= ''7''                           ';

                     SQLWriter(SQL);

                     ExecSql;
                  except
                     on E : Exception do
                     begin
                        wRc := rollback_work(wADOQuery);
                        wADOQuery.Destroy;
                        MessageDlgTimer('전표신규등록(수표번호)시 오류가 발생했습니다...' + #13#10 + '[' + E.Message + ']');
                        Exit;
                     end;
                  end;
               end
                  // 수표번호수정
               else
               begin
                  try
                     // 가전표에 수표교환일자를 수정한다.
                     Close;
                     Sql.Clear;
                     SQL.Text := ' update GCPSLPFT                                      '
                        + '    set EXCG_DTE   = rtrim(''' + EXCG_DTE[i] + ''') '
                        + '      , CHECK_NO   = rtrim(''' + NEW_CHECK_NO[i] + ''') '
                        + '  where REGDTE     = ''' + REGDTE[i] + '''        '
                        + '    and FIS_DTE    = ''' + OG_DTE[i] + '''        '
                        + '    and SLP_CD     = ''2''                            '
                        + '    and SEQNO      = ''' + SEQNO[i] + '''        '
                        + '    and ISNULL(CHECK_NO,''*'') = ISNULL(rtrim(''' + OLD_CHECK_NO[i] + '''), ''*'')';

                     SQLWriter(SQL);

                     ExecSql;
                  except
                     on E : Exception do
                     begin
                        wRc := rollback_work(wADOQuery);
                        wADOQuery.Destroy;
                        MessageDlgTimer('가전표에 수표번호, 수표교환일자 수정시 오류가 발생했습니다...' + #13#10 + '[' + E.Message + ']');
                        Exit;
                     end;
                  end;

                  // 전표에 수표교환일자를 수정한다.
                  try
                     Close;
                     Sql.Clear;
                     SQL.Text := ' update GCSLIPFT                                        '
                        + '    set EXCG_DTE   = rtrim(''' + EXCG_DTE[i] + ''')   '
                        + '      , CHECK_NO   = rtrim(''' + NEW_CHECK_NO[i] + ''')   '
                        + '  where FIS_DTE    = SUBSTRING(''' + SHEETNO[i] + ''', 1, 8)'
                        + '    and SLP_CD     = SUBSTRING(''' + SHEETNO[i] + ''', 9, 1)'
                        + '    and BIL_NO     = SUBSTRING(''' + SHEETNO[i] + ''',10, 3)'
                        + '    and ISNULL(CHECK_NO,''*'') = ISNULL(rtrim(''' + OLD_CHECK_NO[i] + '''), ''*'')';

                     SQLWriter(SQL);

                     ExecSql;
                  except
                     on E : Exception do
                     begin
                        wRc := rollback_work(wADOQuery);
                        wADOQuery.Destroy;
                        MessageDlgTimer('전표에 수표번호, 수표교환일자 수정시 오류가 발생했습니다...' + #13#10 + '[' + E.Message + ']');
                        Exit;
                     end;
                  end;
               end;
            end
               // 수표번호를 삭제할 때
            else
            begin
               // 가전표에 수표교환일자를 수정한다.
               try
                  Close;
                  Sql.Clear;
                  SQL.Text := ' update GCPSLPFT                                  '
                     + '    set EXCG_DTE   = rtrim(''' + EXCG_DTE[i] + ''') '
                     + '      , CHECK_NO   = rtrim('''')                  '
                     + '      , SLP_ACT_CD = ''7''                        '
                     + '  where REGDTE     = ''' + REGDTE[i] + '''    '
                     + '    and FIS_DTE    = ''' + OG_DTE[i] + '''    '
                     + '    and SLP_CD     = ''2''                        '
                     + '    and SEQNO      = ''' + SEQNO[i] + '''    ';

                  SQLWriter(SQL);

                  ExecSql;
               except
                  on E : Exception do
                  begin
                     wRc := rollback_work(wADOQuery);
                     wADOQuery.Destroy;
                     MessageDlgTimer('가전표에 수표번호 삭제시 오류가 발생했습니다...' + #13#10 + '[' + E.Message + ']');
                     Exit;
                  end;
               end;
            end;
         end
            // 물건비
         else
         begin
            if (NEW_CHECK_NO[i] = '') then
               iSLP_ACT_CD := '7'
            else
               iSLP_ACT_CD := '8';

            // 전표에 수표번호, 수표교환일자, 전표처리코드를 수정한다.
            // 수표발행부 조회시 물건비인 경우에는 사업장과 등록일자는 MAX와 NULL로 조회된다.
            try
               Close;
               Sql.Clear;
               SQL.Text := 'update GCSLIPFT                                       '
                  + '   set EXCG_DTE   = rtrim(''' + EXCG_DTE[i] + ''')  '
                  + '     , CHECK_NO   = rtrim(''' + NEW_CHECK_NO[i] + ''')  '
                  + '     , SLP_ACT_CD = rtrim(''' + iSLP_ACT_CD + ''')  '
                  + ' where FIS_DTE    = ''' + OG_DTE[i] + '''         '
                  + '   and SLP_CD     = ''5''                             '
                  + '   and ISNULL(CHECK_NO,''*'') = ISNULL(rtrim(''' + OLD_CHECK_NO[i] + '''), ''*'')';

               SQLWriter(SQL);

               ExecSql;
            except
               on E : Exception do
               begin
                  wRc := rollback_work(wADOQuery);
                  wADOQuery.Destroy;
                  MessageDlgTimer('물건비: 전표에 수표번호, 수표교환일자 수정시 오류가 발생했습니다...' + #13#10 + '[' + E.Message + ']');
                  Exit;
               end;
            end;

            // 미불관리대장에 수표교환일자를 수정한다.
            // 수표발행부 조회시 물건비인 경우에는 사업장과 등록일자는 MAX와 NULL로 조회된다.
            try
               Close;
               Sql.Clear;
               SQL.Text := 'update GCSLNPYT                                       '
                  + '   set EXCG_DTE   = rtrim(''' + EXCG_DTE[i] + ''')  '
                  + '     , CHECK_NO   = rtrim(''' + NEW_CHECK_NO[i] + ''')  '
                  + ' where OG_DTE     = rtrim(''' + OG_DTE[i] + ''')  '
                  + '   and ISNULL(CHECK_NO,''*'') = ISNULL(rtrim(''' + OLD_CHECK_NO[i] + '''), ''*'')';

               SQLWriter(SQL);

               ExecSql;
            except
               on E : Exception do
               begin
                  wRc := rollback_work(wADOQuery);
                  wADOQuery.Destroy;
                  MessageDlgTimer('미불관리에 수표교환일자 수정시 오류가 발생했습니다...' + #13#10 + '[' + E.Message + ']');
                  Exit;
               end;
            end;
         end;
      end;                                        // for
   end;                                           // with

   wRc := commit_work(wADOQuery);
   wADOQuery.Destroy;
   Result := 1;
end;

// 검수입고정보를 미불정보에 Insert함

function gca_p_saveGCSLNPYT(o_errrow : Variant;
   i_cnt : string;
   i_putin_no : Variant;
   i_fis_dte : Variant;
   i_rowno : Variant;
   i_cost_unt : Variant;
   i_acct_cd : Variant;
   i_vendor_cd : Variant;
   i_user_id : Variant;
   i_putin_mony : Variant;
   i_delay_days : Variant;
   i_delay_mony : Variant;
   i_text : Variant;
   i_cont_edte : Variant;
   i_hospi : Variant;
   i_row : Variant;
   i_eztran : Variant) : Integer;
var
   iLp, itotcnt : Integer;
   w_putin_no : string;
   w_fis_dte : string;
   w_rowno : string;
   w_cost_unt : string;
   w_acct_cd : string;
   w_vendor_cd : string;
   w_user_id : string;
   w_putin_mony : string;
   w_delay_days : string;
   w_delay_mony : string;
   w_text : string;
   w_cont_edte : string;
   w_hospi : string;
   w_row : string;
   w_eztran : string;
   w_union_no : string;
   w_sSEQNO : string;
   irt, icnt, iSEQNO : Integer;
   wRc : Integer;
   wADOQuery : TADOQuery;
   o_rows : Variant;
begin
  irt        := 0;
  iLp        := 0;
  icnt       := 0;
  iSEQNO     := 0;
  itotcnt    := 0;
  itotcnt    := StrToInt(i_cnt);
  Result     := 0;

  // Query Create
  wADOQuery            := TADOQuery.Create(Application);
  wADOQuery.Connection := GCCmnDMS.ADOConnection1;
  wRc                  := begin_work(wADOQuery);

  // Data
  for iLp := 0 to itotcnt - 1 do begin
    w_putin_no    := i_putin_no[iLp];
    w_fis_dte     := i_fis_dte[iLp];
    w_rowno       := i_rowno[iLp];
    w_cost_unt    := i_cost_unt[iLp];
    w_acct_cd     := i_acct_cd[iLp];
    w_vendor_cd   := i_vendor_cd[iLp];
    w_user_id     := i_user_id[iLp];
    w_putin_mony  := i_putin_mony[iLp];
    w_delay_days  := i_delay_days[iLp];
    w_delay_mony  := i_delay_mony[iLp];
    w_hospi       := i_hospi[iLp];
    w_row         := i_row[iLp];
    w_eztran      := i_eztran[iLp];

    if (i_text[iLp] = NULL) or (i_text[iLp] = '') then
      w_text := ''
    else
      w_text := i_text[iLp];

    if (i_cont_edte[iLp] = NULL) or (i_cont_edte[iLp] = '') then
      w_cont_edte := ''
    else
      w_cont_edte := i_cont_edte[iLp];

    with wADOQuery do begin
      try
        Close;
        Sql.Clear;

        SQL.Text :=
            'DELETE from GCSLNPYT'
          + ' where PUTIN_NO  = ''' + w_putin_no + ''' '
          + '   and ACCT_CD   = ''' + w_acct_cd + ''' '
          + '   and VENDOR_CD = ''' + w_vendor_cd + ''' '
          + '   and EZTRAN    = ''' + w_eztran + ''' '
          + '   and ISNULL(RPLC_YN, ''N'') <> ''Y''   ';

        SQLWriter(SQL);
        ExecSql;
      except
        on E : Exception do begin
          SQLWriter(SQL);
          wRc := rollback_work(wADOQuery);
          wADOQuery.Destroy;
          MessageDlgTimer('기존미불정보 삭제시 오류입니다...' + #13#10 + '[' + E.Message + ']');
          Exit;
          end;
        end;

        icnt := 0;
        Close;
        Sql.Clear;
        SQL.Text := ' select COUNT(ACCT_CD)                   '
           + '   from GCSLNPYT                         '
           + '  where PUTIN_NO  = ''' + w_putin_no + ''' '
           + '    and ACCT_CD   = ''' + w_acct_cd + ''' '
           + '    and VENDOR_CD = ''' + w_vendor_cd + ''' '
           + '    and EZTRAN    = ''' + w_eztran + ''' '
           + '    and ISNULL(RPLC_YN, ''N'') = ''Y''   ';
        Open;
        icnt := Fields[0].AsInteger;

         Close;
         Sql.Clear;
         SQL.Text := 'select ISNULL(MAX(SEQNO),''0'')        '
            + '  from GCSLNPYT                        '
            + ' where ISNULL(RPLC_YN, ''N'') = ''Y''  '
            + '   and EXCG_DTE = ''' + gSysDate + '''   ';
         Open;
         w_sSEQNO := Format('%3.3d', [StrToInt(Fields[0].AsString) + 1]);

         if (icnt <> 0) then
            Continue;

         try
            Close;
            Sql.Clear;
            SQL.Text := 'INSERT INTO GCSLNPYT  '
               + ' (   PUTIN_NO         '
               + '   , COMP_YN          '
               + '   , FIS_DTE          '
               + '   , SLP_CD           '
               + '   , REGDTE           '
               + '   , ROWNO            '
               + '   , COST_UNT         '
               + '   , ACCT_CD          '
               + '   , VENDOR_CD        '
               + '   , ID               '
               + '   , MONY             '
               + '   , DELAY_DAYS       '
               + '   , DELAY_MONY       '
               + '   , TEXT             '
               + '   , ORDER_DTE        '
               + '   , RPLC_YN          '
               + '   , HOSPI            '
               + '   , UNION_NO         '
               + '   , SEQNO            '
               + '   , EXCG_DTE            '
               + '   , EZTRAN )       '
               + ' select               '
               + '     rtrim(''' + w_putin_no + ''')'
               + '   , ''M''                       '
               + '   , rtrim(''' + w_fis_dte + ''')'
               + '   , CASE SUBSTRING(''' + w_acct_cd + ''',1,1) WHEN ''6'' THEN ''6'' ELSE NULL END '
               + '   , rtrim(''' + w_fis_dte + ''')'
               + '   , ISNULL(max(ROWNO),0) + 1    '
               + '   , rtrim(''' + w_cost_unt + ''')'
               + '   , rtrim(''' + w_acct_cd + ''')'
               + '   , rtrim(''' + w_vendor_cd + ''')'
               + '   , rtrim(''' + w_user_id + ''')'
               + '   , CONVERT(NUMERIC(16,2), ' + w_putin_mony + ')'
               + '   , CONVERT(NUMERIC(3,0),  ' + w_delay_days + ')'
               + '   , CONVERT(NUMERIC(16,2), ' + w_delay_mony + ')'
               + '   , rtrim(''' + w_text + ''')'
               + '   , rtrim(''' + w_cont_edte + ''')'
               + '   , CASE SUBSTRING(''' + w_acct_cd + ''',1,1) WHEN ''6'' THEN ''Y'' ELSE ''N'' END'
               + '   , rtrim(''' + w_hospi + ''')'
               + '   , rtrim(''' + w_union_no + ''')'
               + '   , rtrim(''' + w_sSEQNO + ''')'
               + '   , rtrim(''' + gSysDate + ''')'
               + '   , rtrim(''' + w_eztran + ''')'
               + '   from GCSLNPYT                 '
               + '  where PUTIN_NO = ''' + w_putin_no + ''' ';
            SQLWriter(SQL);
            ExecSql;
         except
            SQLWriter(SQL);
            o_rows[irt] := w_row;
            Inc(irt);
         end;
      end;                                        // with
   end;                                           // for

   wRc := commit_work(wADOQuery);
   wADOQuery.Destroy;

   // 에러처리건수가 있을 경우
   if irt > 0 then
   begin
      o_errrow := o_rows;
      Result := irt;
   end
   else
      Result := 1;
end;

// 검수입고분 자료를 전표대체처리

function gca_p_saveGCSLIPFT(PUTIN_NO : Variant;
   FIS_DTE : Variant;
   ROWNO : Variant;
   COST_UNT : Variant;
   FUNDS_CD : Variant;
   ACCT_CD : Variant;
   VENDOR_CD : Variant;
   ID : Variant;
   MONY : Variant;
   TEXT : Variant;
   HOSPI : Variant;
   GCBGAGRT_NO : Variant;
   COUNT : Integer) : Integer;
var
   o_C_ACCT_CD : string;                          // 대변계정코드
   o_RPLC_SLPNO : string;                         // 대체전표번호
   o_BIL_NO : string;                             // BIL_NO
   o_SEQ_NO : string;                             // SEQ_NO
   o_HOSPI : string;                              // 사업장
   t_ACCT_CD : string;                            // 임시계정코드
   o_BUD_CD : string;                             // 편성구분(05-01-11)
   o_agreno : string;                             // 예산합의번호(05-01-11)
   i, t_ROWNO : Integer;
   t_ROWNO1 : Integer;
   wRc : Integer;
   wADOQuery : TADOQuery;
   // 용역비계정여부
   wCheck : Integer;
begin
   Result := 0;
   wCheck := 0;

   t_ROWNO := 0;
   t_ROWNO1 := 0;

   // Query Create
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;
   wRc := begin_work(wADOQuery);

   // 조회된 건수만큼 입력한다.
   for i := 0 to COUNT - 1 do
   begin
      with wADOQuery do
      begin
         o_C_ACCT_CD := '';
         o_HOSPI := '';
         t_ACCT_CD := '';

         // 하나의 전표번호로 딴다. (04.05.13)
         if (i = 0) then
         begin
            o_BIL_NO := '';
            o_SEQ_NO := '';
            o_RPLC_SLPNO := '';

            // bil_no 조회
            Close;
            Sql.Clear;
            SQL.Text := 'select ISNULL(MAX(BIL_NO), ''0'')    '
               + '  from GCSLIPFT                      '
               + ' where FIS_DTE = ''' + FIS_DTE[i] + ''''
               + '   and SLP_CD  = ''6''               ';
            Open;
            o_BIL_NO := Format('%3.3d', [StrToInt(Fields[0].AsString) + 1]);

            // SEQ_NO 조회
            Close;
            Sql.Clear;
            SQL.Text := 'SELECT ISNULL(MAX(SEQNO), ''0'')     '
               + '  from GCSLIPFT                      '
               + ' where REGDTE = ''' + FIS_DTE[i] + ''''
               + '   and SLP_CD  = ''6''               ';
            Open;
            o_SEQ_NO := Format('%3.3d', [StrToInt(Fields[0].AsString) + 1]);
            // 대체전표번호 : 회계일자(8)+전표코드(2)+전표번호(3)
            o_RPLC_SLPNO := FIS_DTE[i] + '6' + o_BIL_NO;

            // 전표 행번호
            Close;
            Sql.Clear;
            SQL.Text := 'SELECT ISNULL(MAX(ROWNO),0)           '
               + '  from GCSLIPFT                       '
               + ' where FIS_DTE = ''' + FIS_DTE[i] + ''''
               + '   and BIL_NO  = ''' + o_BIL_NO + ''''
               + '   and SLP_CD  = ''6''                ';
            Open;
            t_ROWNO1 := Fields[0].AsInteger;
         end;

         // 상대계정코드
         Close;
         Sql.Clear;
         SQL.Text := 'SELECT BUD_CD, CASE SUBSTRING(ACCT_CD,1,1) WHEN ''6'' THEN ''11291'' ELSE C_ACCT_CD END'
            + '  from GCCACCTT '
            + ' where ACCT_CD = ''' + ACCT_CD[i] + '''';
         Open;
         o_BUD_CD := Fields[0].AsString;
         o_C_ACCT_CD := Fields[1].AsString;

         // 상대계정코드가 없는 경우
         if (RecordCount = 0) or (o_C_ACCT_CD = '') then
         begin
            wRc := rollback_work(wADOQuery);
            wADOQuery.Destroy;
            MessageDlgTimer('상대계정코드가 존재하지 않습니다...');
            Exit;
         end;

         // 마이너스 금액이 들어오면 기존전표의 반대계정으로 전표를 발생한다.
         if (StrToFloat(MONY[i]) < 0) then
         begin
            t_ACCT_CD := ACCT_CD[i];
            ACCT_CD[i] := o_C_ACCT_CD;
            o_C_ACCT_CD := t_ACCT_CD;
            MONY[i] := FloatToStr(StrToFloat(MONY[i]) * (-1))
         end;

         // 비용계정인 경우 예산추산지출정보에 집행액을 넣어준다. (05-01-11)
         if o_BUD_CD = '2' then
         begin
            // 용역비계정은 추산액이 잡히는데가 없으므로 추산액/집행액을 예산직접입력으로 처리한다.
            // 그러므로 용역비계정은 예산정보에 입력할 필요가 없슴. (2005-02-11)
            Close;

            // 용역비 관련계정이면 처리를 안하게 되어있음..ㅡㅡ;  왜 이런지 알수 없음...

            // 예산프로그램에서 예산합의 직접입력한 자료를 기초로 작성된 자료만
            // 예산 추산 집행액 정보를 등록하는걸 취소하고 나머지는 모두 허용한다...
            //  현재 용역비 관련 계정에 대해서만으로 되어있는데...이 제한조건은 없앤다...
            {
            Sql.Clear;
            SQL.Text := ' SELECT COUNT(1) FROM GCCACCTT      '
                      + '  WHERE ACCT_NM LIKE ''%용역%''     '
                      + '    AND ACCT_CD = '''+ACCT_CD[i]+'''';
            Open;

            // 건수
            wCheck := Fields[0].AsInteger;
            }

            //if Fields[0].AsInteger = 0 then begin
    //        if Trim(GCBGAGRT_NO[i]) = EmptyStr then
            if Trim(GCBGAGRT_NO[i]) = EmptyStr then
            begin
               (**********************************************************************************************/
               /* 3) 재고자산의 비용계정(51%) : 예산추산지출테이블에 추산액과 집행액을 넣어준다. (04-12-07)  */
               /**********************************************************************************************)
               // 예산합의 번호 채번
               Close;
               Sql.Clear;
               SQL.Text := ' SELECT ISNULL(MAX(AGRENO), 0) + 1   '
                  + '   FROM GCBGAGRT                     '
                  + '  WHERE BUD_DTE = ''' + FIS_DTE[i] + '''';
               Open;
               o_agreno := Format('%4.4d', [Fields[0].AsInteger]);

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
                     + '   HOSPI )           '
                     + '  values             '
                     + ' ( rtrim(''' + FIS_DTE[i] + ''') '
                     + ' , 3 '                    // I/F의 자료는 3으로 넣음 (1: 구매/결의합의자료 2: 직접입력합의 3:I/F)
                  + ' , rtrim(''' + Copy(FIS_DTE[i], 1, 4) + ''') '
                     + ' , rtrim(''' + COST_UNT[i] + ''') '
                     + ' , ''2'' '                // 직접비용계정(5%)은 '비용계정'
                  + ' , rtrim(''' + ACCT_CD[i] + ''') ' // 구매계정이 아닌 비용계정으로 예산집행액/추산액을 입력한다.(04-12-08)
                  + ' , 1 '                       // 예산항목번호 1로 설정
                  + ' , rtrim(''' + Copy(FIS_DTE[i], 5, 2) + ''') '
                     + ' , rtrim(''' + o_RPLC_SLPNO + ''') ' // 전표번호를 대체전표번호로 넣는다. (05-01-11)
                  + ' , rtrim(''' + o_RPLC_SLPNO + ''') ' // 요구번호는 대체전표번호로 넣는다. (05-01-11)
                  + ' , 1 '
                     + ' , rtrim(''' + gSysDate + ''') '
                     + ' , rtrim(''' + gUserId + ''') '
                     + ' , ''3'' '                // 합의된거라고 본다.
                  + ' , rtrim(''' + TEXT[i] + ''') '
                     + ' , rtrim(''' + COST_UNT[i] + ''') '
                     + ' ,         ' + o_agreno
                     + ' , 0       '
                     + ' ,         ' + MONY[i]
                     + ' , ''1'' '
                     + ' )       ';

                  SQLWriter(SQL, True);

                  ExecSql;
               except
                  on E : Exception do
                  begin
                     wRc := rollback_work(wADOQuery);
                     wADOQuery.Destroy;
                     MessageDlgTimer('예산 추산액/집행액 금액 입력시 오류발생했습니다.' + #13#10 + '[' + E.Message + ']');
                     Exit;
                  end;
               end;
            end;
         end;

         // 전표에 자기계정으로 입력
         try
            t_ROWNO := (i * 2) + 1 + t_ROWNO1;

            Close;
            Sql.Clear;
            SQL.Text := 'insert into GCSLIPFT '
               + ' (   FIS_DTE         '
               + '   , SLP_CD          '
               + '   , SEQNO           '
               + '   , ROWNO           '
               + '   , HOSPI           '
               + '   , REGDTE          '
               + '   , DEPT_CD         '
               + '   , COST_UNT        '
               + '   , FUNDS_KND_CD    '
               + '   , ACCT_CD         '
               + '   , D_MONY          '
               + '   , C_MONY          '
               + '   , DET_REQ_NO      '
               + '   , SLP_ACT_CD      '
               + '   , TITLE           '
               + '   , BIL_CD          '
               + '   , BIL_NO          '
               + '   , VENDOR          '
               + '   , MGTITEM1        '
               + '   , MGTITEM2        '
               + '   , RPLC_SLPNO      '
               + '   , REG_USR   )     '
               + '  values             '
               + ' (   rtrim(''' + FIS_DTE[i] + ''')'
               + '   , ''6'''
               + '   , rtrim(''' + o_SEQ_NO + ''')'
               + '   , ' + IntToStr(t_ROWNO)
               + '   , rtrim(''' + HOSPI[i] + ''')'
               + '   , rtrim(''' + FIS_DTE[i] + ''')'
               + '   , ''' + gsAC + ''''
               + '   , rtrim(''' + COST_UNT[i] + ''')'
               + '   , rtrim(''' + FUNDS_CD[i] + ''')'
               + '   , rtrim(''' + ACCT_CD[i] + ''')'
               + '   , ' + MONY[i]
               + '   , 0 '
               + '   , rtrim(''' + PUTIN_NO[i] + ''')'
               + '   , ''7'' '
               + '   , rtrim(''' + TEXT[i] + ''')'
               + '   , ''1'' '
               + '   , rtrim(''' + o_BIL_NO + ''')'
               + '   , rtrim(''' + VENDOR_CD[i] + ''')'
               + '   , rtrim(''' + VENDOR_CD[i] + ''')'
               + '   , rtrim(''' + ACCT_CD[i] + ''')'
               + '   , ''' + o_RPLC_SLPNO + ''' + REPLICATE(''0'', 4-LEN(CONVERT(VARCHAR(4), ' + IntToStr(t_ROWNO) + '))) + CONVERT(VARCHAR(4), ' + IntToStr(t_ROWNO) + ')'
               + '   , rtrim(''' + ID[i] + ''') ) ';

            SQLWriter(SQL, True);

            ExecSql;
         except
            on E : Exception do
            begin
               wRc := rollback_work(wADOQuery);
               wADOQuery.Destroy;
               MessageDlgTimer('전표에 자기계정으로 입력시 오류가 발생했습니다...' + #13#10 + '[' + E.Message + ']');
               Exit;
            end;
         end;

         // 전표에 상대계정으로 입력
         try
            // 행번호
            t_ROWNO := (i * 2) + 2 + t_ROWNO1;
            Close;
            Sql.Clear;
            SQL.Text := 'insert into GCSLIPFT '
               + ' (   FIS_DTE         '
               + '   , SLP_CD          '
               + '   , SEQNO           '
               + '   , ROWNO           '
               + '   , HOSPI           '
               + '   , REGDTE          '
               + '   , DEPT_CD         '
               + '   , COST_UNT        '
               + '   , FUNDS_KND_CD    '
               + '   , ACCT_CD         '
               + '   , D_MONY          '
               + '   , C_MONY          '
               + '   , DET_REQ_NO      '
               + '   , SLP_ACT_CD      '
               + '   , TITLE           '
               + '   , BIL_CD          '
               + '   , BIL_NO          '
               + '   , VENDOR          '
               + '   , MGTITEM1        '
               + '   , MGTITEM2        '
               + '   , RPLC_SLPNO      '
               + '   , REG_USR   )     '
               + '  values             '
               + ' (   rtrim(''' + FIS_DTE[i] + ''')'
               + '   , ''6'''
               + '   , rtrim(''' + o_SEQ_NO + ''')'
               + '   , ' + IntToStr(t_ROWNO)
               + '   , rtrim(''' + HOSPI[i] + ''')'
               + '   , rtrim(''' + FIS_DTE[i] + ''')'
               + '   , ''' + gsAC + ''''
               + '   , rtrim(''' + COST_UNT[i] + ''')'
               + '   , rtrim(''' + FUNDS_CD[i] + ''')'
               + '   , rtrim(''' + o_C_ACCT_CD + ''')'
               + '   , 0 '
               + '   , ' + MONY[i]
               + '   , rtrim(''' + PUTIN_NO[i] + ''')'
               + '   , ''7'' '
               + '   , rtrim(''' + TEXT[i] + ''')'
               + '   , ''1'' '
               + '   , rtrim(''' + o_BIL_NO + ''')'
               + '   , rtrim(''' + VENDOR_CD[i] + ''')'
               + '   , rtrim(''' + VENDOR_CD[i] + ''')'
               + '   , rtrim(''' + o_C_ACCT_CD + ''')'
               + '   , ''' + o_RPLC_SLPNO + ''' + REPLICATE(''0'', 4-LEN(CONVERT(VARCHAR(4), ' + IntToStr(t_ROWNO) + '))) + CONVERT(VARCHAR(4), ' + IntToStr(t_ROWNO) + ')'
               + '   , rtrim(''' + ID[i] + ''') ) ';

            SQLWriter(SQL, True);

            ExecSql;
         except
            on E : Exception do
            begin
               wRc := rollback_work(wADOQuery);
               wADOQuery.Destroy;
               MessageDlgTimer('전표에 상대계정으로 입력시 오류가 발생했습니다...' + #13#10 + '[' + E.Message + ']');
               Exit;
            end;
         end;

         // 미불관리대장에 전표번호와 대체여부를 수정한다.
         try
            t_ROWNO := (i * 2) + 1 + t_ROWNO1;

            Close;
            Sql.Clear;
            SQL.Text := 'update GCSLNPYT           '
               + '   set RPLC_YN    = ''Y'' '
               + '     , SLP_CD     = ''6'' '
               + '     , RPLC_SLPNO = ''' + o_RPLC_SLPNO + ''' + REPLICATE(''0'',4-LEN(CONVERT(VARCHAR(4),' + IntToStr(t_ROWNO) + ')))+CONVERT(VARCHAR(4),' + IntToStr(t_ROWNO) + ')'
               + ' FROM GCSLNPYT A '
               + ' where A.PUTIN_NO   = ''' + PUTIN_NO[i] + ''''
               + '   and A.ROWNO      = ' + ROWNO[i];

            SQLWriter(SQL, True);

            ExecSql;

            // 이지 위탁구매 관련 자료인 경우
            // 이지 계정별 수수료 테이블에서 해당 수수료율을 이용하여..
            // 이지 수수료 컬럼에 금액을 계산하여 대입해 준다..
            Close;
            Sql.Clear;
            SQL.Text := 'update GCSLNPYT           '
               + '   set COMMISSION = (CASE WHEN A.EZTRAN = ''Y'' THEN FLOOR(A.MONY * IsNull(B.RATIO, 0.0171)) ELSE 0 END) '
               + ' FROM GCSLNPYT A, GCRATIOT B '
               + ' where A.ACCT_CD *= B.ACCT_CD '
               + '   and B.USE_CD <> ''N'' '
               + '   and A.EZTRAN = ''Y'' '
               + '   and A.VENDOR_CD NOT IN (SELECT VENDOR_CD FROM GCRATIOX) '
               + '   and A.PUTIN_NO   = ''' + PUTIN_NO[i] + ''''
               + '   and A.ROWNO      = ' + ROWNO[i];

            SQLWriter(SQL, True);

            ExecSql;

            // 업체별 예외 수수료율을 따라 수수료를 계산한다.
            Close;
            Sql.Clear;
            SQL.Text := 'update GCSLNPYT           '
               + '   set COMMISSION = (CASE WHEN A.EZTRAN = ''Y'' THEN FLOOR(A.MONY * X.RATIO) ELSE 0 END) '
               + ' FROM GCSLNPYT A, GCRATIOT B, GCRATIOX X '
               + ' where A.ACCT_CD = B.ACCT_CD '
               + '   and B.USE_CD <> ''N'' '
               + '   and A.EZTRAN = ''Y'' '
               + '   and A.VENDOR_CD = X.VENDOR_CD '
               + '   and A.PUTIN_NO   = ''' + PUTIN_NO[i] + ''''
               + '   and A.ROWNO      = ' + ROWNO[i];

            SQLWriter(SQL, True);

            ExecSql;

         except
            on E : Exception do
            begin
               wRc := rollback_work(wADOQuery);
               wADOQuery.Destroy;
               MessageDlgTimer('미불관리에 대체전표번호,대체여부 수정시 오류가 발생했습니다...' + #13#10 + '[' + E.Message + ']');
               Exit;
            end;
         end;

         if (Copy(PUTIN_NO[i], 1, 1) = 'A') then
         begin
            try
               // 2002-01-30 입고공통에 회계대체여부 설정
               Close;
               Sql.Clear;
               SQL.Text := 'update GEMDPICT        '
                  + '   set SLP_YN = ''Y''  '
                  + ' where PUTIN_CLS = SUBSTRING(''' + PUTIN_NO[i] + ''',  1, 1)      '
                  + '   and DEPT_CD   = RTRIM(SUBSTRING(''' + PUTIN_NO[i] + ''', 2, 5))'
                  + '   and YR        = SUBSTRING(''' + PUTIN_NO[i] + ''',  7, 4)      '
                  + '   and SEQ       = CONVERT(NUMERIC, SUBSTRING(''' + PUTIN_NO[i] + ''', 11, 5) )';

               SQLWriter(SQL, True);

               ExecSql;
            except
               on E : Exception do
               begin
                  wRc := rollback_work(wADOQuery);
                  wADOQuery.Destroy;
                  MessageDlgTimer('입고공통에 회계대체여부 수정시 오류가 발생했습니다...' + #13#10 + '[' + E.Message + ']');
                  Exit;
               end;
            end;
         end;
      end;                                        // with
   end;                                           // for

   wRc := commit_work(wADOQuery);
   wADOQuery.Destroy;
   Result := 1;
end;

// 고정자산 입고정보를 미불정보에 Insert함

function gca_p_saveGCSLNPYT02(o_errrow : Variant;
   i_cnt : string;
   i_mgtno : Variant;
   i_fis_dte : Variant;
   i_rowno : Variant;
   i_cost_unt : Variant;
   i_acct_cd : Variant;
   i_vendor_cd : Variant;
   i_user_id : Variant;
   i_putin_mony : Variant;
   i_text : Variant;
   i_hospi : Variant;
   i_row : Variant;
   i_delay_days : Variant;
   i_delay_mony : Variant;
   i_EZTran : Variant) : Integer;
var
   wRc : Integer;
   wADOQuery : TADOQuery;
   o_rows : Variant;
   iLp, itotcnt : Integer;
   irt, icnt : Integer;
   w_putin_no : string;
   w_fis_dte : string;
   w_rowno : string;
   w_cost_unt : string;
   w_acct_cd : string;
   w_vendor_cd : string;
   w_user_id : string;
   w_putin_mony : string;
   w_delay_days : string;
   w_delay_mony : string;
   w_text : string;
   w_hospi : string;
   w_row : string;
   w_mgtno : string;
   w_sSEQNO : string;
   w_EZTran : string;

begin
   Result := 0;
   irt := 0;
   iLp := 0;
   itotcnt := 0;
   icnt := 0;

   itotcnt := StrToInt(i_cnt);

   // Query Create
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;
   wRc := begin_work(wADOQuery);

   for iLp := 0 to itotcnt - 1 do
   begin
      w_mgtno := i_mgtno[iLp];
      w_fis_dte := i_fis_dte[iLp];
      w_rowno := i_rowno[iLp];
      w_cost_unt := i_cost_unt[iLp];
      w_acct_cd := i_acct_cd[iLp];
      w_vendor_cd := i_vendor_cd[iLp];
      w_user_id := i_user_id[iLp];
      w_putin_mony := i_putin_mony[iLp];
      w_hospi := i_hospi[iLp];
      w_row := i_row[iLp];
      w_delay_days := i_delay_days[iLp];
      w_delay_mony := i_delay_mony[iLp];
      w_EZTran := i_EZTran[iLp];

      if (i_text[iLp] = NULL) or (i_text[iLp] = '') then
         w_text := ''
      else
         w_text := i_text[iLp];

      with wADOQuery do
      begin
         try
            Close;
            Sql.Clear;
            SQL.Text := ' delete from GCSLNPYT                          ' + #13
               + '  where MGTNO     = ''' + i_mgtno[iLp] + '''' + #13
               + '    and ACCT_CD   = ''' + i_acct_cd[iLp] + '''' + #13
               + '    and VENDOR_CD = ''' + i_vendor_cd[iLp] + '''' + #13
               + '    and FIS_DTE = ''' + w_fis_dte + '''' + #13
               + '    and ISNULL(RPLC_YN, ''N'') <> ''Y''        ' + #13;

            ExecSql;
         except
            on E : Exception do
            begin
               SQLWriter(SQL);
               wRc := rollback_work(wADOQuery);
               wADOQuery.Destroy;
               MessageDlgTimer('기존미불정보 삭제시 오류입니다...' + #13#10 + '[' + E.Message + ']');
               Exit;
            end;
         end;

         Close;
         Sql.Clear;
         SQL.Text := 'select COUNT(ACCT_CD)                          ' + #13
            + '  from GCSLNPYT                                ' + #13
            + '  where MGTNO     = ''' + i_mgtno[iLp] + '''' + #13
            + '    and ACCT_CD   = ''' + i_acct_cd[iLp] + '''' + #13
            + '    and VENDOR_CD = ''' + i_vendor_cd[iLp] + '''' + #13
            + '    and FIS_DTE = ''' + w_fis_dte + '''' + #13
            + '    and ISNULL(RPLC_YN, ''N'') = ''Y''        ' + #13;

         Open;

         icnt := Fields[0].AsInteger;

         Close;
         Sql.Clear;
         SQL.Text := 'select ISNULL(MAX(SEQNO), ''0'')               '
            + '  from GCSLNPYT                                ' + #13
            + ' where ISNULL(RPLC_YN, ''N'') <> ''Y''         ' + #13
            + '   and EXCG_DTE = ''' + gSysDate + '''' + #13;
         Open;
         w_sSEQNO := Format('%3.3d', [StrToInt(Fields[0].AsString) + 1]);

         // 기대체전표이면 skip
         if (icnt <> 0) then
            continue;

         if (w_rowno = '1') then
         begin
            Close;
            Sql.Clear;
            SQL.Text := 'select ISNULL(MAX(SUBSTRING(PUTIN_NO, 11, 5)), ''0'') ' + #13
               + '  from GCSLNPYT                                       ' + #13
               + ' where PUTIN_NO LIKE ''B'' + ''' + w_cost_unt + ''' + REPLICATE('' '', 5-LEN(''' + w_cost_unt + ''')) + SUBSTRING(''' + w_fis_dte + ''',1,4) + ''%''' + #13;
            Open;

            // 구분(1) + 부서(5) + 년도 (4) + 일련번호(5)
            if RecordCount = 0 then
               w_putin_no := 'B' + Format('%-5.5s', [w_cost_unt]) + Copy(w_fis_dte, 1, 4) + '00001'
            else
               w_putin_no := 'B' + Format('%-5.5s', [w_cost_unt]) + Copy(w_fis_dte, 1, 4) + Format('%5.5d', [StrToInt(Fields[0].AsString) + 1]);
         end;

         try
            Close;
            Sql.Clear;
            SQL.Text := 'INSERT INTO GCSLNPYT ' + #13
               + ' (   PUTIN_NO         ' + #13
               + '   , COMP_YN          ' + #13
               + '   , FIS_DTE          ' + #13
               + '   , REGDTE           ' + #13
               + '   , ROWNO            ' + #13
               + '   , COST_UNT         ' + #13
               + '   , ACCT_CD          ' + #13
               + '   , VENDOR_CD        ' + #13
               + '   , ID               ' + #13
               + '   , MONY             ' + #13
               + '   , TEXT             ' + #13
               + '   , RPLC_YN          ' + #13
               + '   , MGTNO            ' + #13
               + '   , HOSPI            ' + #13
               + '   , DELAY_DAYS       ' + #13
               + '   , DELAY_MONY       ' + #13
               + '   , SEQNO            ' + #13
               + '   , EXCG_DTE           ' + #13
               + '   , EZTRAN  )      ' + #13
               + ' values               ' + #13
               + '   ( rtrim(''' + w_putin_no + ''')  ' + #13
               + '   , ''M''' + #13
               + '   , rtrim(''' + w_fis_dte + ''')  ' + #13
               + '   , rtrim(''' + w_fis_dte + ''')  ' + #13
               + '   , ' + w_rowno + #13
               + '   , rtrim(''' + w_cost_unt + ''')  ' + #13
               + '   , rtrim(''' + w_acct_cd + ''')  ' + #13
               + '   , rtrim(''' + w_vendor_cd + ''')  ' + #13
               + '   , rtrim(''' + w_user_id + ''')  ' + #13
               + '   , ' + w_putin_mony + #13
               + '   , rtrim(''' + w_text + ''')  ' + #13
               + '   , ''N'' ' + #13
               + '   , rtrim(''' + w_mgtno + ''')  ' + #13
               + '   , rtrim(''' + w_hospi + ''')  ' + #13
               + '   , ' + w_delay_days + #13
               + '   , ' + w_delay_mony + #13
               + '   , rtrim(''' + w_sSEQNO + ''')  ' + #13
               + '   , rtrim(''' + gSysDate + ''')  ' + #13
               + '   , rtrim(''' + w_eztran + ''') )' + #13;

            ExecSql;

         except
            // 오류행번호 stringGrid의 행
            SQLWriter(SQL);
            o_rows[irt] := w_row;
            Inc(irt);
         end;
      end;
   end;

   wRc := commit_work(wADOQuery);
   wADOQuery.Destroy;

   // 에러처리건수가 있을 경우
   if irt > 0 then
   begin
      o_errrow := o_rows;
      Result := irt;
   end
   else
      Result := 1;
end;

// 구매재고의 검수입고데이터를 세금계산서 insert

function gca_p_saveGCTAXBLT(ISSUE_DTE : Variant;
   VENDOR_CD : Variant;
   TEXT : Variant;
   MONY : Variant;
   COST_UNT : Variant;
   REGDTE : Variant;
   REG_USR : Variant;
   COUNT : Integer) : Integer;
var
   i, wRc : Integer;
   wADOQuery : TADOQuery;
   o_MONY : Double;
   wQuarter : string;
begin
   Result := 0;

   // Query Create
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;
   wRc := begin_work(wADOQuery);

   with wADOQuery do
   begin
      for i := 0 to COUNT - 1 do
      begin
         // 금액
         o_MONY := TRUNC(StrToFloat(MONY[i]));

         // 분기
         if (StrToInt(Copy(ISSUE_DTE[i], 5, 2)) mod 3 = 0) then
            wQuarter := IntToStr(StrToInt(Copy(ISSUE_DTE[i], 5, 2)) div 3)
         else
            wQuarter := IntToStr(StrToInt(Copy(ISSUE_DTE[i], 5, 2)) div 3 + 1);

         try
            Close;
            Sql.Clear;
            SQL.Text := ' insert into GCTAXBLT '
               + '  ( HOSPI             '
               + '  , FIS_YR            '
               + '  , QUARTER           '
               + '  , SEQ               '
               + '  , BOOK_NO           '
               + '  , SEQNO             '
               + '  , ISSUE_DTE         '
               + '  , VENDOR_CD         '
               + '  , TEXT              '
               + '  , MONY              '
               + '  , COST_UNT          '
               + '  , REGDTE            '
               + '  , REG_USR           '
               + '  , SUP_MONY          '
               + '  , TAX               '
               + '  , BUY_YN            '
               + '  , VALID             '
               + '  )                   '
               + '  SELECT              '
               + '      ''1''           '
               + '    , SUBSTRING(rtrim(''' + ISSUE_DTE[i] + '''), 1, 4)    '
               + '    , ''' + wQuarter + '''                             '
               + '    , ISNULL(MAX(SEQ),0) + 1                           '
               + '    , 0                                                '
               + '    , 0                                                '
               + '    , rtrim(''' + ISSUE_DTE[i] + ''')                  '
               + '    , rtrim(''' + VENDOR_CD[i] + ''')                  '
               + '    , rtrim(''' + TEXT[i] + ''')                  '
               + '    , ' + FloatToStr(o_MONY)
               + '    , rtrim(''' + COST_UNT[i] + ''')                  '
               + '    , rtrim(''' + REGDTE[i] + ''')                  '
               + '    , rtrim(''' + REG_USR[i] + ''')                  '
               + '    , 0                                                '
               + '    , 0                                                '
               + '    , ''0''                                            '
               + '    , ''Y''                                            '
               + ' from GCTAXBLT                                         '
               + 'where HOSPI   = ''1''                                  '
               + '  and FIS_YR  = SUBSTRING(''' + ISSUE_DTE[i] + ''', 1, 4)  '
               + '  and QUARTER = ''' + wQuarter + '''                   ';

            SQLWriter(SQL);

            ExecSql;
         except
            on E : Exception do
            begin
               wRc := rollback_work(wADOQuery);
               wADOQuery.Destroy;
               MessageDlgTimer('세금계산서 정보 등록시 오류입니다...' + #13#10 + '[' + E.Message + ']');
               Exit;
            end;
         end;
      end;
   end;

   wRc := commit_work(wADOQuery);
   wADOQuery.Destroy;
   Result := 1;
end;

// 세금계산서등록 112

function gca_p_regGCTAXBLT(FLAG : Variant;
   NEW_HOSPI : Variant;
   NEW_FIS_YR : Variant;
   NEW_QUARTER : Variant;
   SEQ : Variant;
   ISSUE_DTE : Variant;
   REGDTE : Variant;
   REG_USR : Variant;
   VALID : Variant;
   BOOK_NO : Variant;
   SEQNO : Variant;
   MTR_CLS_CD : Variant;
   TAXBIL_CD : Variant;
   NEW_BUY_YN : Variant;
   VENDOR_CD : Variant;
   SUP_MONY : Variant;
   TAX : Variant;
   TEXT : Variant;
   COST_UNT : Variant;
   MONY : Variant;
   OLD_HOSPI : Variant;
   OLD_FIS_YR : Variant;
   OLD_QUARTER : Variant;
   OLD_BUY_YN : Variant;
   OLD_BOOK_NO : Variant;
   ACCT_CD : Variant;
   ACCT_NM : Variant;
   COUNT : Integer) : Integer;
var
   i, nCnt : Integer;
   o_BOOK_NO, o_SEQNO, nMOK : Integer;
   o_MONY, o_SUP_MONY, o_TAX : Double;
   wRc : Integer;
   wADOQuery : TADOQuery;
begin
   Result := 0;

   // Query Create
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;
   wRc := begin_work(wADOQuery);

   with wADOQuery do
   begin
      for i := 0 to COUNT - 1 do
      begin
         // 공급가액, 세액, 금액
         o_SUP_MONY := StrToFloat(SUP_MONY[i]);
         o_TAX := StrToFloat(TAX[i]);
         o_MONY := StrToFloat(MONY[i]);

         if (MTR_CLS_CD[i] = NULL) or (MTR_CLS_CD[i] = '') then
            MTR_CLS_CD[i] := '';
         if (SEQNO[i] = NULL) or (SEQNO[i] = '') then
            SEQNO[i] := '';

         // 자료구분없이 입력할 때 임시로 권번호와 권번호의 일련번호로 딴다.
         if (MTR_CLS_CD[i] = '') then
         begin
            o_BOOK_NO := 0;
            o_SEQNO := 0;
         end
         else
         begin
            // 권번호에 대한 일련번호가 없을 때 : 입력이나 수정시
            if ((SEQNO[i] = '0') or (SEQNO[i] = '')) then
            begin
               nCnt := 0;

               // 권번호에 대한 일련번호의 갯수를 구한다
               Close;
               Sql.Clear;
               SQL.Text := ' select BOOK_NO, ISNULL(max(SEQNO), 0)       '
                  + '   from GCTAXBLT                             '
                  + '  where HOSPI   = ''' + NEW_HOSPI[i] + ''' '
                  + '    and FIS_YR  = ''' + NEW_FIS_YR[i] + ''' '
                  + '    and QUARTER = ''' + NEW_QUARTER[i] + ''' '
                  + '    and BOOK_NO = (select max(BOOK_NO)       '
                  + '                     from GCTAXBLT           '
                  + '                    where HOSPI   = ''' + NEW_HOSPI[i] + ''' '
                  + '          	 	         and FIS_YR  = ''' + NEW_FIS_YR[i] + ''' '
                  + '           	 	       and QUARTER = ''' + NEW_QUARTER[i] + ''' ';

               if copy(BOOK_NO[i], 1, 2) = '99' then
               begin
                  SQL.Text := SQL.Text + ' and SUBSTRING(CONVERT(VARCHAR, BOOK_NO), 1, 3) = SUBSTRING(''' + BOOK_NO[i] + ''',1,3) ) ';
               end
               else
               begin
                  SQL.Text := SQL.Text + ' and SUBSTRING(CONVERT(VARCHAR, BOOK_NO), 1, 2) = SUBSTRING(''' + BOOK_NO[i] + ''',1,2) ) ';
               end;

               SQL.Text := SQL.Text + '  group by BOOK_NO  ';

               Open;
               o_BOOK_NO := FieldByName('BOOK_NO').AsInteger;
               nCnt := Fields[1].AsInteger;

               // 권번호에 대한 일련번호의 갯수가 500개가 되면 권번호를 바꿔준다.
               if (nCnt >= 500) then
               begin
                  nMOK := StrToInt(Copy(IntToStr(o_BOOK_NO), 3, 2));

                  // 각 권번호에 대한 최대치를 초과할 경우엔 초기값을 다시 세팅한다.
                  if (nMOK = 99) then
                  begin
                     o_BOOK_NO := StrToInt(BOOK_NO[i]);
                     o_SEQNO := 1;
                  end
                     // 권번호에 대한 갯수가 500개가 초과되었을 경우에는 +1을 해서 권번호를 딴다.
                  else
                  begin
                     o_BOOK_NO := o_BOOK_NO + 1;

                     // 일련번호를 딴다.
                     Close;
                     Sql.Clear;
                     SQL.Text := ' select ISNULL(max(SEQNO),0) + 1 '
                        + '   from GCTAXBLT                 '
                        + '  where HOSPI   = ''' + NEW_HOSPI[i] + ''' '
                        + '    and FIS_YR  = ''' + NEW_FIS_YR[i] + ''' '
                        + '    and QUARTER = ''' + NEW_QUARTER[i] + ''' '
                        + '    and BOOK_NO = ' + IntToStr(o_BOOK_NO)
                        + '    and BUY_YN  = ''' + NEW_BUY_YN[i] + ''' ';

                     Open;
                     o_SEQNO := Fields[0].AsInteger;
                  end;
               end
                  // 500개 미만이다 .
               else
               begin
                  // 회계년도와 분기에 해당하는 데이타가 하나도 없을 때
                  if (nCnt = 0) then
                  begin
                     o_BOOK_NO := StrToInt(BOOK_NO[i]);
                     o_SEQNO := 1;
                  end
                  else
                  begin
                     // 권번호에 대한 일련번호의 갯수를 구한다
                     Close;
                     Sql.Clear;
                     SQL.Text := ' select ISNULL(max(SEQNO),0) + 1 '
                        + '   from GCTAXBLT                 '
                        + '  where HOSPI   = ''' + NEW_HOSPI[i] + ''' '
                        + '    and FIS_YR  = ''' + NEW_FIS_YR[i] + ''' '
                        + '    and QUARTER = ''' + NEW_QUARTER[i] + ''' '
                        + '    and BOOK_NO = ' + IntToStr(o_BOOK_NO)
                        + '    and BUY_YN  = ''' + NEW_BUY_YN[i] + ''' ';
                     Open;
                     o_SEQNO := Fields[0].AsInteger;
                  end;
               end;
            end
            else
            begin
               // 권번호에 대한 일련번호가 있다
               o_BOOK_NO := StrToInt(BOOK_NO[i]);
               o_SEQNO := StrToInt(SEQNO[i]);
            end;
         end;

         // 세금계산서 입력
         if (FLAG[i] = 'I') then
         begin
            try
               Close;
               Sql.Clear;
               SQL.Text := ' insert into GCTAXBLT        '
                  + ' ( HOSPI,                    '
                  + '   FIS_YR,                   '
                  + ' 	QUARTER,                  '
                  + ' 	SEQ,                      '
                  + ' 	ISSUE_DTE,                '
                  + ' 	REGDTE,                   '
                  + '  	REG_USR,                  '
                  + ' 	VALID,                    '
                  + ' 	BOOK_NO,                  '
                  + ' 	SEQNO,                    '
                  + ' 	MTR_CLS_CD,               '
                  + ' 	TAXBIL_CD,                '
                  + ' 	BUY_YN,                   '
                  + ' 	VENDOR_CD,                '
                  + ' 	SUP_MONY,                 '
                  + ' 	TAX,                      '
                  + ' 	TEXT,                     '
                  + ' 	COST_UNT,                 '
                  + ' 	MONY,                     '
                  + ' 	ACCT_CD,                     '
                  + ' 	ACCT_NM                   '
                  + ' 	)                         '
                  + ' select                      '
/////////// 2008-10-14 (*)
//                  + '   ''1''   							    '      // 사업장
                  + '   rtrim(''' + NEW_HOSPI[i] + ''') ' // 사업장
////////////////////////////////////
                  + ' , rtrim(''' + NEW_FIS_YR[i] + ''') ' // 회계년도
                  + ' , rtrim(''' + NEW_QUARTER[i] + ''') ' // 분기
                  + ' , ISNULL(max(SEQ),0)+1        ' // 일련번호
                  + ' , rtrim(''' + ISSUE_DTE[i] + ''') ' // 검수일자
                  + ' , rtrim(''' + REGDTE[i] + ''') ' // 등록일자
                  + ' , rtrim(''' + REG_USR[i] + ''') ' // 등록자
                  + ' , ''Y''   '
                     + ' , ' + IntToStr(o_BOOK_NO)   // 권번호
                  + ' , ' + IntToStr(o_SEQNO)        // 일련번호
                  + ' , rtrim(''' + MTR_CLS_CD[i] + ''') ' // 자료구분
                  + ' , rtrim(''' + TAXBIL_CD[i] + ''') ' // 세금계산서
                  + ' , rtrim(''' + NEW_BUY_YN[i] + ''') ' // 계산서코드
                  + ' , rtrim(''' + VENDOR_CD[i] + ''') ' // 사업자번호
                  + ' , ' + FloatToStr(o_SUP_MONY)   // 공급가액
                  + ' , ' + FloatToStr(o_TAX)        // 세액
                  + ' , rtrim(' + QuotedStr(TEXT[i]) + ') ' // 품명
                  + ' , rtrim(''' + COST_UNT[i] + ''') ' // 입고부서
                  + ' , ' + FloatToStr(o_MONY)       // 금액
                  + ' , rtrim(''' + ACCT_CD[i] + ''') ' // 사업자번호
                  + ' , rtrim(''' + ACCT_NM[i] + ''') ' // 사업자번호
                  + '   from GCTAXBLT  '
                  + '  where HOSPI   = ''' + Trim(NEW_HOSPI[i]) + ''' '
                  + '    and FIS_YR  = ''' + Trim(NEW_FIS_YR[i]) + ''' '
                  + '    and QUARTER = ''' + Trim(NEW_QUARTER[i]) + ''' ';

               SQLWriter(SQL);

               ExecSql;
            except
               on E : Exception do
               begin
                  wRc := rollback_work(wADOQuery);
                  wADOQuery.Destroy;

                  if NEW_QUARTER[i] = '0' then
                     MessageDlgTimer('계산서 정보 입력시 오류입니다..' + #13#10 + '[' + E.Message + ']' + #13#10 + SQL.Text)
                  else
                     MessageDlgTimer('세금계산서 정보 입력시 오류입니다..' + #13#10 + '[' + E.Message + ']' + #13#10 + SQL.Text);

                  Exit;
               end;
            end;                                  // try
         end
         else
            if (FLAG[i] = 'U') then
         begin
            try
               Close;
               Sql.Clear;
               SQL.Text := ' update GCTAXBLT  '
                  + '    SET ISSUE_DTE   = rtrim(''' + ISSUE_DTE[i] + ''') '
                  + '      , VENDOR_CD   = rtrim(''' + VENDOR_CD[i] + ''') '
                  + '      , TEXT        = rtrim(' + QuotedStr(TEXT[i]) + ') '
                  + '      , SUP_MONY    = ' + FloatToStr(o_SUP_MONY)
                  + '      , TAX         = ' + FloatToStr(o_TAX)
                  + '      , MONY        = ' + FloatToStr(o_MONY)
                  + '      , COST_UNT    = rtrim(''' + COST_UNT[i] + ''') '
                  + '      , REGDTE      = rtrim(''' + REGDTE[i] + ''') '
                  + '      , BUY_YN      = rtrim(''' + NEW_BUY_YN[i] + ''') '
                  + '      , MTR_CLS_CD  = rtrim(''' + MTR_CLS_CD[i] + ''') '
                  + '      , SEQNO       = ' + IntToStr(o_SEQNO)
                  + '      , ACCT_CD   = rtrim(''' + ACCT_CD[i] + ''') '
                  + '      , ACCT_NM   = rtrim(''' + ACCT_NM[i] + ''') '
                  + ' where HOSPI     = rtrim(''' + OLD_HOSPI[i] + ''') '
                  + '   and FIS_YR    = rtrim(''' + OLD_FIS_YR[i] + ''') '
                  + '   and QUARTER   = rtrim(''' + OLD_QUARTER[i] + ''') '
                  + '   and BOOK_NO   = convert(int, ''' + OLD_BOOK_NO[i] + ''') '
                  + '   and BUY_YN   = rtrim(''' + OLD_BUY_YN[i] + ''') '
                  + '   and SEQ	      = ' + SEQ[i];

               SQLWriter(SQL);

               ExecSql;
            except
               on E : Exception do
               begin
                  wRc := rollback_work(wADOQuery);
                  wADOQuery.Destroy;
                  if NEW_QUARTER[i] = '0' then
                     MessageDlgTimer('계산서 정보 수정시 오류입니다..' + #13#10 + '[' + E.Message + ']')
                  else
                     MessageDlgTimer('세금계산서 정보 수정시 오류입니다..' + #13#10 + '[' + E.Message + ']');
                  Exit;
               end;
            end;                                  // try
         end
         else
            if (FLAG[i] = 'D') then
         begin
            try
               Close;
               SQl.Clear;
               SQL.Text := ' delete GCTAXBLT   '
                  + ' where HOSPI     = ''' + OLD_HOSPI[i] + ''' '
                  + '   and FIS_YR    = ''' + OLD_FIS_YR[i] + ''' '
                  + '   and QUARTER   = ''' + OLD_QUARTER[i] + ''' '
                  + '   and BOOK_NO   = convert(int, ''' + OLD_BOOK_NO[i] + ''') '
                  + '   and BUY_YN   = rtrim(''' + OLD_BUY_YN[i] + ''') '
                  + '   and SEQ	      = ' + SEQ[i];

               SQLWriter(SQL);

               ExecSql;
            except
               on E : Exception do
               begin
                  wRc := rollback_work(wADOQuery);
                  wADOQuery.Destroy;
                  if OLD_QUARTER[i] = '0' then
                     MessageDlgTimer('계산서 정보 삭제시 오류입니다..' + #13#10 + '[' + E.Message + ']')
                  else
                     MessageDlgTimer('세금계산서 정보 삭제시 오류입니다..' + #13#10 + '[' + E.Message + ']');
                  Exit;
               end;
            end;                                  // try
         end;
      end;
   end;

   Result := 1;
   wRc := commit_work(wADOQuery);
   wADOQuery.Destroy;
end;

function gca_p_regGCTAXBLT(FLAG : Variant;
   NEW_HOSPI : Variant;
   NEW_FIS_YR : Variant;
   NEW_QUARTER : Variant;
   SEQ : Variant;
   ISSUE_DTE : Variant;
   REGDTE : Variant;
   REG_USR : Variant;
   VALID : Variant;
   BOOK_NO : Variant;
   SEQNO : Variant;
   MTR_CLS_CD : Variant;
   TAXBIL_CD : Variant;
   NEW_BUY_YN : Variant;
   VENDOR_CD : Variant;
   SUP_MONY : Variant;
   TAX : Variant;
   TEXT : Variant;
   COST_UNT : Variant;
   MONY : Variant;
   OLD_HOSPI : Variant;
   OLD_FIS_YR : Variant;
   OLD_QUARTER : Variant;
   OLD_BUY_YN : Variant;
   OLD_BOOK_NO : Variant;
   ACCT_CD : Variant;
   ACCT_NM : Variant;
   SLIPFT_NO: Variant;
   COUNT : Integer) : Integer;
var
   i, nCnt : Integer;
   o_BOOK_NO, o_SEQNO, nMOK : Integer;
   o_MONY, o_SUP_MONY, o_TAX : Double;
   wRc : Integer;
   wADOQuery : TADOQuery;
begin
   Result := 0;

   // Query Create
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;
   wRc := begin_work(wADOQuery);

   with wADOQuery do
   begin
      for i := 0 to COUNT - 1 do
      begin
         // 공급가액, 세액, 금액
         o_SUP_MONY := StrToFloat(SUP_MONY[i]);
         o_TAX := StrToFloat(TAX[i]);
         o_MONY := StrToFloat(MONY[i]);

         if (MTR_CLS_CD[i] = NULL) or (MTR_CLS_CD[i] = '') then
            MTR_CLS_CD[i] := '';
         if (SEQNO[i] = NULL) or (SEQNO[i] = '') then
            SEQNO[i] := '';

         // 자료구분없이 입력할 때 임시로 권번호와 권번호의 일련번호로 딴다.
         if (MTR_CLS_CD[i] = '') then
         begin
            o_BOOK_NO := 0;
            o_SEQNO := 0;
         end
         else
         begin
            // 권번호에 대한 일련번호가 없을 때 : 입력이나 수정시
            if ((SEQNO[i] = '0') or (SEQNO[i] = '')) then
            begin
               nCnt := 0;

               // 권번호에 대한 일련번호의 갯수를 구한다
               Close;
               Sql.Clear;
               SQL.Text := ' select BOOK_NO, ISNULL(max(SEQNO), 0)       '
                  + '   from GCTAXBLT                             '
                  + '  where HOSPI   = ''' + NEW_HOSPI[i] + ''' '
                  + '    and FIS_YR  = ''' + NEW_FIS_YR[i] + ''' '
                  + '    and QUARTER = ''' + NEW_QUARTER[i] + ''' '
                  + '    and BOOK_NO = (select max(BOOK_NO)       '
                  + '                     from GCTAXBLT           '
                  + '                    where HOSPI   = ''' + NEW_HOSPI[i] + ''' '
                  + '          	 	         and FIS_YR  = ''' + NEW_FIS_YR[i] + ''' '
                  + '           	 	       and QUARTER = ''' + NEW_QUARTER[i] + ''' ';

               if copy(BOOK_NO[i], 1, 2) = '99' then
               begin
                  SQL.Text := SQL.Text + ' and SUBSTRING(CONVERT(VARCHAR, BOOK_NO), 1, 3) = SUBSTRING(''' + BOOK_NO[i] + ''',1,3) ) ';
               end
               else
               begin
                  SQL.Text := SQL.Text + ' and SUBSTRING(CONVERT(VARCHAR, BOOK_NO), 1, 2) = SUBSTRING(''' + BOOK_NO[i] + ''',1,2) ) ';
               end;

               SQL.Text := SQL.Text + '  group by BOOK_NO  ';

               Open;
               o_BOOK_NO := FieldByName('BOOK_NO').AsInteger;
               nCnt := Fields[1].AsInteger;

               // 권번호에 대한 일련번호의 갯수가 500개가 되면 권번호를 바꿔준다.
               if (nCnt >= 500) then
               begin
                  nMOK := StrToInt(Copy(IntToStr(o_BOOK_NO), 3, 2));

                  // 각 권번호에 대한 최대치를 초과할 경우엔 초기값을 다시 세팅한다.
                  if (nMOK = 99) then
                  begin
                     o_BOOK_NO := StrToInt(BOOK_NO[i]);
                     o_SEQNO := 1;
                  end
                     // 권번호에 대한 갯수가 500개가 초과되었을 경우에는 +1을 해서 권번호를 딴다.
                  else
                  begin
                     o_BOOK_NO := o_BOOK_NO + 1;

                     // 일련번호를 딴다.
                     Close;
                     Sql.Clear;
                     SQL.Text := ' select ISNULL(max(SEQNO),0) + 1 '
                        + '   from GCTAXBLT                 '
                        + '  where HOSPI   = ''' + NEW_HOSPI[i] + ''' '
                        + '    and FIS_YR  = ''' + NEW_FIS_YR[i] + ''' '
                        + '    and QUARTER = ''' + NEW_QUARTER[i] + ''' '
                        + '    and BOOK_NO = ' + IntToStr(o_BOOK_NO)
                        + '    and BUY_YN  = ''' + NEW_BUY_YN[i] + ''' ';

                     Open;
                     o_SEQNO := Fields[0].AsInteger;
                  end;
               end
                  // 500개 미만이다 .
               else
               begin
                  // 회계년도와 분기에 해당하는 데이타가 하나도 없을 때
                  if (nCnt = 0) then
                  begin
                     o_BOOK_NO := StrToInt(BOOK_NO[i]);
                     o_SEQNO := 1;
                  end
                  else
                  begin
                     // 권번호에 대한 일련번호의 갯수를 구한다
                     Close;
                     Sql.Clear;
                     SQL.Text := ' select ISNULL(max(SEQNO),0) + 1 '
                        + '   from GCTAXBLT                 '
                        + '  where HOSPI   = ''' + NEW_HOSPI[i] + ''' '
                        + '    and FIS_YR  = ''' + NEW_FIS_YR[i] + ''' '
                        + '    and QUARTER = ''' + NEW_QUARTER[i] + ''' '
                        + '    and BOOK_NO = ' + IntToStr(o_BOOK_NO)
                        + '    and BUY_YN  = ''' + NEW_BUY_YN[i] + ''' ';
                     Open;
                     o_SEQNO := Fields[0].AsInteger;
                  end;
               end;
            end
            else
            begin
               // 권번호에 대한 일련번호가 있다
               o_BOOK_NO := StrToInt(BOOK_NO[i]);
               o_SEQNO := StrToInt(SEQNO[i]);
            end;
         end;

         // 세금계산서 입력
         if (FLAG[i] = 'I') then
         begin
            try
               Close;
               Sql.Clear;
               SQL.Text := ' insert into GCTAXBLT        '
                  + ' ( HOSPI,                    '
                  + '   FIS_YR,                   '
                  + ' 	QUARTER,                  '
                  + ' 	SEQ,                      '
                  + ' 	ISSUE_DTE,                '
                  + ' 	REGDTE,                   '
                  + '  	REG_USR,                  '
                  + ' 	VALID,                    '
                  + ' 	BOOK_NO,                  '
                  + ' 	SEQNO,                    '
                  + ' 	MTR_CLS_CD,               '
                  + ' 	TAXBIL_CD,                '
                  + ' 	BUY_YN,                   '
                  + ' 	VENDOR_CD,                '
                  + ' 	SUP_MONY,                 '
                  + ' 	TAX,                      '
                  + ' 	TEXT,                     '
                  + ' 	COST_UNT,                 '
                  + ' 	MONY,                     '
                  + ' 	ACCT_CD,                  '
                  + ' 	ACCT_NM,                  '
                  + ' 	SLIPFT_NO                 '
                  + ' 	)                         '
                  + ' select                      '
                  + '   ''1''   							    '      // 사업장
               + ' , rtrim(''' + NEW_FIS_YR[i] + ''') ' // 회계년도
               + ' , rtrim(''' + NEW_QUARTER[i] + ''') ' // 분기
               + ' , ISNULL(max(SEQ),0)+1        ' // 일련번호
               + ' , rtrim(''' + ISSUE_DTE[i] + ''') ' // 검수일자
               + ' , rtrim(''' + REGDTE[i] + ''') ' // 등록일자
               + ' , rtrim(''' + REG_USR[i] + ''') ' // 등록자
               + ' , ''Y''   '
                  + ' , ' + IntToStr(o_BOOK_NO)   // 권번호
               + ' , ' + IntToStr(o_SEQNO)        // 일련번호
               + ' , rtrim(''' + MTR_CLS_CD[i] + ''') ' // 자료구분
               + ' , rtrim(''' + TAXBIL_CD[i] + ''') ' // 세금계산서
               + ' , rtrim(''' + NEW_BUY_YN[i] + ''') ' // 계산서코드
               + ' , rtrim(''' + VENDOR_CD[i] + ''') ' // 사업자번호
               + ' , ' + FloatToStr(o_SUP_MONY)   // 공급가액
               + ' , ' + FloatToStr(o_TAX)        // 세액
               + ' , rtrim(' + QuotedStr(TEXT[i]) + ') ' // 품명
               + ' , rtrim(''' + COST_UNT[i] + ''') ' // 입고부서
               + ' , ' + FloatToStr(o_MONY)       // 금액
               + ' , rtrim(''' + ACCT_CD[i] + ''') ' // 사업자번호
               + ' , rtrim(''' + ACCT_NM[i] + ''') ' // 사업자번호
               + ' , rtrim(''' + SLIPFT_NO[i] + ''') ' // 결의서 번호
               + '   from GCTAXBLT  '
                  + '  where HOSPI   = ''' + Trim(NEW_HOSPI[i]) + ''' '
                  + '    and FIS_YR  = ''' + Trim(NEW_FIS_YR[i]) + ''' '
                  + '    and QUARTER = ''' + Trim(NEW_QUARTER[i]) + ''' ';

               SQLWriter(SQL);

               ExecSql;
            except
               on E : Exception do
               begin
                  wRc := rollback_work(wADOQuery);
                  wADOQuery.Destroy;

                  if NEW_QUARTER[i] = '0' then
                     MessageDlgTimer('계산서 정보 입력시 오류입니다..' + #13#10 + '[' + E.Message + ']' + #13#10 + SQL.Text)
                  else
                     MessageDlgTimer('세금계산서 정보 입력시 오류입니다..' + #13#10 + '[' + E.Message + ']' + #13#10 + SQL.Text);

                  Exit;
               end;
            end;                                  // try
         end
         else
            if (FLAG[i] = 'U') then
         begin
            try
               Close;
               Sql.Clear;
               SQL.Text := ' update GCTAXBLT  '
                  + '    SET ISSUE_DTE   = rtrim(''' + ISSUE_DTE[i] + ''') '
                  + '      , VENDOR_CD   = rtrim(''' + VENDOR_CD[i] + ''') '
                  + '      , TEXT        = rtrim(' + QuotedStr(TEXT[i]) + ') '
                  + '      , SUP_MONY    = ' + FloatToStr(o_SUP_MONY)
                  + '      , TAX         = ' + FloatToStr(o_TAX)
                  + '      , MONY        = ' + FloatToStr(o_MONY)
                  + '      , COST_UNT    = rtrim(''' + COST_UNT[i] + ''') '
                  + '      , REGDTE      = rtrim(''' + REGDTE[i] + ''') '
                  + '      , BUY_YN      = rtrim(''' + NEW_BUY_YN[i] + ''') '
                  + '      , MTR_CLS_CD  = rtrim(''' + MTR_CLS_CD[i] + ''') '
                  + '      , SEQNO       = ' + IntToStr(o_SEQNO)
                  + '      , ACCT_CD   = rtrim(''' + ACCT_CD[i] + ''') '
                  + '      , ACCT_NM   = rtrim(''' + ACCT_NM[i] + ''') '
                  + ' where HOSPI     = rtrim(''' + OLD_HOSPI[i] + ''') '
                  + '   and FIS_YR    = rtrim(''' + OLD_FIS_YR[i] + ''') '
                  + '   and QUARTER   = rtrim(''' + OLD_QUARTER[i] + ''') '
                  + '   and BOOK_NO   = convert(int, ''' + OLD_BOOK_NO[i] + ''') '
                  + '   and BUY_YN   = rtrim(''' + OLD_BUY_YN[i] + ''') '
                  + '   and SEQ	      = ' + SEQ[i];

               SQLWriter(SQL);

               ExecSql;
            except
               on E : Exception do
               begin
                  wRc := rollback_work(wADOQuery);
                  wADOQuery.Destroy;
                  if NEW_QUARTER[i] = '0' then
                     MessageDlgTimer('계산서 정보 수정시 오류입니다..' + #13#10 + '[' + E.Message + ']')
                  else
                     MessageDlgTimer('세금계산서 정보 수정시 오류입니다..' + #13#10 + '[' + E.Message + ']');
                  Exit;
               end;
            end;                                  // try
         end
         else
            if (FLAG[i] = 'D') then
         begin
            try
               Close;
               SQl.Clear;
               SQL.Text := ' delete GCTAXBLT   '
                  + ' where HOSPI     = ''' + OLD_HOSPI[i] + ''' '
                  + '   and FIS_YR    = ''' + OLD_FIS_YR[i] + ''' '
                  + '   and QUARTER   = ''' + OLD_QUARTER[i] + ''' '
                  + '   and BOOK_NO   = convert(int, ''' + OLD_BOOK_NO[i] + ''') '
                  + '   and BUY_YN   = rtrim(''' + OLD_BUY_YN[i] + ''') '
                  + '   and SEQ	      = ' + SEQ[i];

               SQLWriter(SQL);

               ExecSql;
            except
               on E : Exception do
               begin
                  wRc := rollback_work(wADOQuery);
                  wADOQuery.Destroy;
                  if OLD_QUARTER[i] = '0' then
                     MessageDlgTimer('계산서 정보 삭제시 오류입니다..' + #13#10 + '[' + E.Message + ']')
                  else
                     MessageDlgTimer('세금계산서 정보 삭제시 오류입니다..' + #13#10 + '[' + E.Message + ']');
                  Exit;
               end;
            end;                                  // try
         end;
      end;
   end;

   Result := 1;
   wRc := commit_work(wADOQuery);
   wADOQuery.Destroy;
end;

// 권별세금계산서 수정

function gca_p_updGCTAXBLT(FLAG : Variant;
   NEW_HOSPI : Variant;
   NEW_FIS_YR : Variant;
   NEW_QUARTER : Variant;
   SEQ : Variant;
   ISSUE_DTE : Variant;
   REGDTE : Variant;
   REG_USR : Variant;
   VALID : Variant;
   BOOK_NO : Variant;
   SEQNO : Variant;
   MTR_CLS_CD : Variant;
   TAXBIL_CD : Variant;
   NEW_BUY_YN : Variant;
   VENDOR_CD : Variant;
   SUP_MONY : Variant;
   TAX : Variant;
   TEXT : Variant;
   COST_UNT : Variant;
   MONY : Variant;
   OLD_HOSPI : Variant;
   OLD_FIS_YR : Variant;
   OLD_QUARTER : Variant;
   OLD_BUY_YN : Variant;
   COUNT : Integer) : Integer;
var
   i, wRc : Integer;
   wADOQuery : TADOQuery;
begin
   Result := 0;

   // Query Create
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;
   wRc := begin_work(wADOQuery);

   for i := 0 to COUNT - 1 do
   begin
      if (MTR_CLS_CD[i] = NULL) or (MTR_CLS_CD[i] = '') then
         MTR_CLS_CD[i] := '';
      if (SEQNO[i] = NULL) or (SEQNO[i] = '') then
         SEQNO[i] := '';

      with wADOQuery do
      begin
         try
            Close;
            Sql.Clear;
            SQL.Text := ' update GCTAXBLT '
               + '    set ISSUE_DTE   = rtrim(''' + ISSUE_DTE[i] + ''') '
               + '      , VENDOR_CD   = rtrim(''' + VENDOR_CD[i] + ''') '
               + '      , TEXT        = rtrim(' + QuotedStr(TEXT[i]) + ') '
               + '      , SUP_MONY    = ' + SUP_MONY[i]
               + '      , TAX         = ' + TAX[i]
               + '      , MONY        = ' + MONY[i]
               + '      , COST_UNT    = rtrim(''' + COST_UNT[i] + ''') '
               + '      , REGDTE      = rtrim(''' + REGDTE[i] + ''') '
               + '      , BUY_YN      = rtrim(''' + NEW_BUY_YN[i] + ''') '
               + '      , MTR_CLS_CD  = rtrim(''' + MTR_CLS_CD[i] + ''') '
               + '      , SEQNO       = ' + SEQNO[i]
               + '  where HOSPI       = rtrim(''' + OLD_HOSPI[i] + ''') '
               + '    and FIS_YR      = rtrim(''' + OLD_FIS_YR[i] + ''') '
               + '    and QUARTER     = rtrim(''' + OLD_QUARTER[i] + ''') '
               + '    and SEQ	       = ' + SEQ[i]
               + '    and BOOK_NO     = ' + BOOK_NO[i];

            SQLWriter(SQL);

            ExecSql;
         except
            on E : Exception do
            begin
               wRc := rollback_work(wADOQuery);
               wADOQuery.Destroy;
               MessageDlgTimer('세금계산서 정보 수정시 오류입니다...' + #13#10 + '[' + E.Message + ']');
               Exit;
            end;
         end;
      end;
   end;

   wRc := commit_work(wADOQuery);
   wADOQuery.Destroy;
   Result := 1;
end;

// 지출내역에 대한 수수료 정보를 수수료 정보에 Insert함

function gca_p_saveGCSLNFEE(i_cnt : Integer;
   i_fis_dte : Variant;
   i_sheet_no : Variant;
   i_putin_no : Variant;
   i_cont_rn : Variant;
   i_acct_cd : Variant;
   i_fee : Variant;
   i_fee_mony : Variant;
   i_yn : Variant) : Integer;
var
   i, wRc : Integer;
   wADOQuery : TADOQuery;
   iLp, itotcnt, irt : Integer;
   w_sheet_no : string;
   w_putin_no : string;
   w_cont_rn : string;
   w_acct_cd : string;
   w_fee : string;
   w_fee_mony : string;
   w_yn : string;

   o_C_ACCT_CD : string;                          // 대변계정코드
   o_RPLC_SLPNO : string;                         // 대체전표번호
   o_BIL_NO : string;                             // BIL_NO
   o_VENDOR : string;                             // 사업자등록번호
   o_SEQ_NO : string;                             // SEQ_NO
   o_HOSPI : string;                              // 사업장
   t_ACCT_CD : string;                            // 임시계정코드
   o_BUD_CD : string;                             // 편성구분(05-01-11)

   d_fee_mony : double;

begin
   irt := 0;
   iLp := 0;
   itotcnt := 0;
   Result := 0;

   d_fee_mony := 0;
   for iLp := 0 to i_cnt - 1 do
   begin
      if not SameText(Trim(i_yn[iLp]), 'Y') then
         Continue;
      d_fee_mony := d_fee_mony + i_fee_mony[iLp];
   end;

   if d_fee_mony = 0 then
   begin
      MessageDlgTimer('처리를 선택하신 자료의 수수료 합계금액이 0원입니다.' + #13#10 + '처리를 계속할 수 없습니다.');
      Exit;
   end;

   // Query Create
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;
   wRc := begin_work(wADOQuery);

   with wADOQuery do
   begin
      for iLp := 0 to i_cnt - 1 do
      begin
         try

            Close;
            Sql.Clear;
            SQL.Text := ' DELETE FROM GCPSLPFT ' + #13
               + '  WHERE EXISTS (SELECT ''Y'' FROM GCSLNFET B ' + #13
               + '  WHERE GCPSLPFT.FIS_DTE  = SUBSTRING(B.AUTOSHEET_NO,1,8) ' + #13
               + '    AND GCPSLPFT.SLP_CD   = SUBSTRING(B.AUTOSHEET_NO,9,1) ' + #13
               + '    AND GCPSLPFT.SEQNO    = SUBSTRING(B.AUTOSHEET_NO,10,3) ' + #13
               + '    AND B.SHEET_NO = rtrim(''' + i_sheet_no[ilp] + ''')  ' + #13
               + '    AND B.PUTIN_NO = rtrim(''' + i_putin_no[ilp] + ''')  ' + #13
               + '    AND B.CONT_RN  = rtrim(''' + i_cont_rn[ilp] + ''')  ' + #13
               + '    AND B.ACCT_CD  = rtrim(''' + i_acct_cd[ilp] + ''')) ';

            ExecSql;
         except
            on E : Exception do
            begin
               SQLWriter(SQL);
               wRc := rollback_work(wADOQuery);
               wADOQuery.Destroy;
               MessageDlgTimer('기존 수수료 자동지출 결의서 삭제시 오류입니다...' + #13#10 + '[' + E.Message + ']');
               Exit;
            end;
         end;
         try

            Close;
            Sql.Clear;
            SQL.Text := ' DELETE FROM GCSLNFET '
               + '  WHERE SHEET_NO = rtrim(''' + i_sheet_no[ilp] + ''') ' + #13
               + '    AND PUTIN_NO = rtrim(''' + i_putin_no[ilp] + ''') ' + #13
               + '    AND CONT_RN  = rtrim(''' + i_cont_rn[ilp] + ''') ' + #13
               + '    AND ACCT_CD  = rtrim(''' + i_acct_cd[ilp] + ''') ';

            ExecSql;
         except
            on E : Exception do
            begin
               SQLWriter(SQL);
               wRc := rollback_work(wADOQuery);
               wADOQuery.Destroy;
               MessageDlgTimer('기존수수료정보 삭제시 오류입니다...' + #13#10 + '[' + E.Message + ']');
               Exit;
            end;
         end;
      end;
      ////////////////////////////////////////////////////////////////////

      o_C_ACCT_CD := '';
      o_HOSPI := '';
      t_ACCT_CD := '';

      o_BIL_NO := '';
      o_SEQ_NO := '';
      o_RPLC_SLPNO := '';

      // bil_no 조회, SEQ_NO 조회
      Close;
      Sql.Clear;
      SQL.Text := 'select ISNULL(MAX(BIL_NO), ''0'') BIL_NO, ISNULL(MAX(SEQNO), ''0'') SEQNO  ' + #13
         //+ '  from GCSLIPFT                      ' + #13
         + '  from GCPSLPFT                      ' + #13
         + ' where REGDTE = ''' + i_fis_dte[0] + '''' + #13
         + '   and SLP_CD  = ''2''               ';



      SQLWriter(SQL);
      Open;
      o_BIL_NO := Format('%3.3d', [StrToInt(Fields[0].AsString) + 1]);
      o_SEQ_NO := Format('%3.3d', [StrToInt(Fields[1].AsString) + 1]);

      // 대체전표번호 : 회계일자(8)+전표코드(2)+전표번호(3)
      o_RPLC_SLPNO := i_fis_dte[0] + '5' + o_BIL_NO;

      // 계정코드
      Close;
      Sql.Clear;
      SQL.Text := 'SELECT BUD_CD, ACCT_CD '
         + '  from GCCACCTT '
         + ' where ACCT_CD = ''51413'' ';
      Open;

      o_BUD_CD := Fields[0].AsString;
      o_C_ACCT_CD := Fields[1].AsString;

      // 계정코드가 없는 경우
      if (RecordCount = 0) or (o_C_ACCT_CD = '') then
      begin
         SQLWriter(SQL);
         wRc := rollback_work(wADOQuery);
         wADOQuery.Destroy;
         MessageDlgTimer('위탁계약수수료 계정[51413]이 존재하지 않습니다...');
         Exit;
      end;

      // 계정코드
      Close;
      Sql.Clear;
      SQL.Text :=
         'SELECT DISTINCT ' + #13 +
         '       A.BIZSNO                  AS VENDOR ' + #13 +
         //         '      ,ISNULL(B.ACCNO,A.ACCNO)   AS ACCNO ' + #13 +
//         '      ,ISNULL(B.BNK_CD,A.BNK_CD) AS BNK_CD ' + #13 +
      '  FROM GEVNDIFT A, GEVENCLT B ' + #13 +
         ' WHERE A.VENDOR_CD *= B.VENDOR_CD ' + #13 +
         '   AND A.BIZSNO = ' + QuotedStr('1018162216') +
         ' ORDER BY B.CHA_DTETM DESC ';
      Open;

      o_VENDOR := Fields[0].AsString;
      //      o_ACCNO := Fields[1].AsString;
      //      o_BNK_CD := Fields[2].AsString;

            // 이지병원정보에 대한 정보가 없는 경우
      if (RecordCount = 0) or (isEmpty) then
      begin
         SQLWriter(SQL);
         wRc := rollback_work(wADOQuery);
         wADOQuery.Destroy;
         MessageDlgTimer('이지병원정보 [1018162216]에 대한 자료가 존재하지 않습니다...');
         Exit;
      end;

      // 전표에 자기계정으로 입력
      try

         Close;
         Sql.Clear;
         SQL.Text := 'insert into GCPSLPFT ' + #13
            + ' (   FIS_DTE         ' + #13
            + '   , OCC_DTE         ' + #13
            + '   , SLP_CD          ' + #13
            + '   , SEQNO           ' + #13
            + '   , ROWNO           ' + #13
            + '   , HOSPI           ' + #13
            + '   , REGDTE          ' + #13
            + '   , DEPT_CD         ' + #13
            + '   , COST_UNT        ' + #13
            + '   , FUNDS_KND_CD    ' + #13
            + '   , FUNDS_CD        ' + #13
            + '   , ACCT_CD         ' + #13
            + '   , D_MONY          ' + #13
            + '   , C_MONY          ' + #13
            + '   , DET_REQ_NO      ' + #13
            + '   , SLP_ACT_CD      ' + #13
            + '   , TITLE           ' + #13
            + '   , BIL_CD          ' + #13
            + '   , BIL_NO          ' + #13
            + '   , VENDOR          ' + #13
            + '   , EXENM           ' + #13
            + '   , RPLC_SLPNO      ' + #13
            + '   , REG_USR   )     ' + #13
            + '  values             ' + #13
            + ' (   rtrim(''' + i_fis_dte[0] + ''')' + #13
            + '   , rtrim(''' + i_fis_dte[0] + ''')' + #13
            + '   , ''2''' + #13
            + '   , rtrim(''' + o_SEQ_NO + ''')' + #13
            + '   , 1 ' + #13
            + '   , rtrim(''1'')' + #13
            + '   , rtrim(''' + i_fis_dte[0] + ''')' + #13
            + '   , ''' + gsAC + '''' + #13
            + '   , rtrim(''' + gsAC + ''')' + #13
            + '   , rtrim(''1'')' + #13
            + '   , rtrim(''' + o_C_ACCT_CD + ''')' + #13
            + '   , rtrim(''' + o_C_ACCT_CD + ''')' + #13
            + '   , ' + floatTostr(d_fee_mony) + #13
            + '   , 0 ' + #13
            + '   , rtrim(''' + i_putin_no[0] + ''')' + #13
            + '   , ''1'' ' + #13
            + '   , rtrim(''이지메디컴 위탁계약 수수료'')' + #13
            + '   , ''1'' ' + #13
            + '   , rtrim(''' + o_BIL_NO + ''')' + #13
            + '   , rtrim(''' + o_VENDOR + ''')' + #13
            + '   , rtrim(''GC2'')' + #13
            + '   , ''' + o_RPLC_SLPNO + '0001' + ''' ' + #13
            + '   , rtrim(''' + s_UserID + ''') ) ';

         ExecSql;
      except
         on E : Exception do
         begin
            SQLWriter(SQL);
            wRc := rollback_work(wADOQuery);
            wADOQuery.Destroy;
            MessageDlgTimer('전표에 자기계정으로 입력시 오류가 발생했습니다...' + #13#10 + '[' + E.Message + ']');
            Exit;
         end;
      end;

      // 전표에 상대계정으로 입력
      try
         Close;
         Sql.Clear;
         SQL.Text := 'insert into GCPSLPFT ' + #13
            + ' (   FIS_DTE         ' + #13
            + '   , OCC_DTE         ' + #13
            + '   , SLP_CD          ' + #13
            + '   , SEQNO           ' + #13
            + '   , ROWNO           ' + #13
            + '   , HOSPI           ' + #13
            + '   , REGDTE          ' + #13
            + '   , DEPT_CD         ' + #13
            + '   , COST_UNT        ' + #13
            + '   , FUNDS_KND_CD    ' + #13
            + '   , ACCT_CD         ' + #13
            + '   , FUNDS_CD        ' + #13
            + '   , D_MONY          ' + #13
            + '   , C_MONY          ' + #13
            + '   , DET_REQ_NO      ' + #13
            + '   , SLP_ACT_CD      ' + #13
            + '   , TITLE           ' + #13
            + '   , BIL_CD          ' + #13
            + '   , BIL_NO          ' + #13
            + '   , VENDOR          ' + #13
            + '   , MGTNO           ' + #13
            + '   , SVG_TRS_CD      ' + #13
            + '   , MGTITEM1        ' + #13
            + '   , MGTITEM2        ' + #13
            + '   , MGTITEM3        ' + #13
            + '   , BNK_CD          ' + #13
            + '   , ACCNO           ' + #13
            + '   , EXENM           ' + #13
            + '   , RPLC_SLPNO      ' + #13
            + '   , REG_USR   )     ' + #13
            + '  values             ' + #13
            + ' (   rtrim(''' + i_fis_dte[0] + ''')' + #13
            + '   , rtrim(''' + i_fis_dte[0] + ''')' + #13
            + '   , ''2''' + #13
            + '   , rtrim(''' + o_SEQ_NO + ''')' + #13
            + '   , 2 ' + #13
            + '   , rtrim(''1'')' + #13
            + '   , rtrim(''' + i_fis_dte[0] + ''')' + #13
            + '   , ''' + gsAC + '''' + #13
            + '   , rtrim(''' + gsAC + ''')' + #13
            + '   , rtrim(''1'')' + #13
            + '   , rtrim(''' + gsGIACCT_CD + ''')' + #13
            + '   , rtrim(''' + gsGIACCT_CD + ''')' + #13 // gsGIACCNOFUNDS
         + '   , 0 ' + #13
            + '   , ' + floatTostr(d_fee_mony) + #13
            + '   , rtrim('''')' + #13
            + '   , ''1'' ' + #13
            + '   , rtrim(''이지메디컴 위탁계약 수수료'')' + #13
            + '   , ''1'' ' + #13
            + '   , rtrim(''' + o_BIL_NO + ''')' + #13
            + '   , rtrim(''' + o_VENDOR + ''')' + #13
            + '   , rtrim(''6'')' + #13
            + '   , rtrim(''1'')' + #13
            + '   , rtrim(''' + o_VENDOR + ''')' + #13
            + '   , rtrim(''' + gsGIACCNOBNKCD + ''')' + #13
            + '   , rtrim(''' + gsGIACCNO + ''') ' + #13
            + '   , rtrim(''' + gsGIACCNOBNKCD + ''')' + #13
            + '   , rtrim(''' + gsGIACCNO + ''') ' + #13
            + '   , rtrim(''GC2'') ' + #13
            + '   , ''' + o_RPLC_SLPNO + '0002' + ''' ' + #13
            + '   , rtrim(''' + s_UserID + ''') ) ';

         ExecSql;
      except
         on E : Exception do
         begin
            SQLWriter(SQL);
            wRc := rollback_work(wADOQuery);
            wADOQuery.Destroy;
            MessageDlgTimer('전표에 상대계정으로 입력시 오류가 발생했습니다...' + #13#10 + '[' + E.Message + ']');
            Exit;
         end;
      end;

      ///////////////////////////////////////////////////////////////////////////
      for iLp := 0 to i_cnt - 1 do
      begin
         w_sheet_no := i_sheet_no[iLp];
         w_putin_no := i_putin_no[iLp];
         w_cont_rn := i_cont_rn[iLp];
         w_acct_cd := i_acct_cd[iLp];
         w_fee := i_fee[iLp];
         w_fee_mony := i_fee_mony[iLp];
         w_yn := i_yn[iLp];

         try
            Close;
            Sql.Clear;
            SQL.Text :=
               'BEGIN                                                            ' + #13 +
               '    IF EXISTS (SELECT ''Y'' FROM GCSLNFET                       ' + #13 +
               '                WHERE SHEET_NO  = RTRIM(''' + w_sheet_no + ''') ' + #13 +
               '                  AND PUTIN_NO  = RTRIM(''' + w_putin_no + ''') ' + #13 +
               '                  AND CONT_RN   = RTRIM(''' + w_cont_rn + ''')  ' + #13 +
               '                  AND ACCT_CD   = RTRIM(''' + w_acct_cd + ''')) ' + #13 +
               '        BEGIN                                                   ' + #13 +
               '            UPDATE GCSLNFET                                     ' + #13 +
               '               SET FEE          = ' + w_fee + '                 ' + #13 +
               '                  ,FEE_MONY     = ' + w_fee_mony + '            ' + #13 +
               '                  ,YN           = RTRIM(''' + w_yn + ''')       ' + #13 +
               '                  ,PUTIN_DTE    = CONVERT(VARCHAR(8),GETDATE(),112) ' + #13 +
               '                  ,AUTOSHEET_NO = RTRIM(''' + i_fis_dte[0] + '5' + o_SEQ_NO + ''')' + #13 +
               '             WHERE SHEET_NO     = RTRIM(''' + w_sheet_no + ''') ' + #13 +
               '               AND PUTIN_NO     = RTRIM(''' + w_putin_no + ''') ' + #13 +
               '               AND CONT_RN      = RTRIM(''' + w_cont_rn + ''')  ' + #13 +
               '               AND ACCT_CD      = RTRIM(''' + w_acct_cd + ''')  ' + #13 +
               '        END                                                     ' + #13 +
               '    ELSE                                                        ' + #13 +
               '        BEGIN                                                   ' + #13 +
               '            INSERT INTO GCSLNFET                                ' + #13 +
               '             (  SHEET_NO                                        ' + #13 +
               '              , PUTIN_NO                                        ' + #13 +
               '              , CONT_RN                                         ' + #13 +
               '              , ACCT_CD                                         ' + #13 +
               '              , FEE                                             ' + #13 +
               '              , FEE_MONY                                        ' + #13 +
               '              , YN                                              ' + #13 +
               '              , PUTIN_DTE                                       ' + #13 +
               '              , AUTOSHEET_NO  )                                 ' + #13 +
               '             VALUES                                             ' + #13 +
               '             ( RTRIM(''' + w_sheet_no + ''')                    ' + #13 +
               '             , RTRIM(''' + w_putin_no + ''')                    ' + #13 +
               '             , RTRIM(''' + w_cont_rn + ''')                     ' + #13 +
               '             , RTRIM(''' + w_acct_cd + ''')                     ' + #13 +
               '             , ' + w_fee + '                                    ' + #13 +
               '             , ' + w_fee_mony + '                               ' + #13 +
               '             , RTRIM(''' + w_yn + ''')                          ' + #13 +
               '             , CONVERT(VARCHAR(8),GETDATE(),112)                ' + #13 +
               '             , RTRIM(''' + i_fis_dte[0] + '2' + o_SEQ_NO + ''') ' + #13 +
               '             )                                                  ' + #13 +
               '        END                                                     ' + #13 +
               'END ';

            ExecSql;
         except
            on E : Exception do
            begin
               SQLWriter(SQL);
               wRc := rollback_work(wADOQuery);
               wADOQuery.Destroy;
               MessageDlgTimer('신규수수료정보 등록시  오류입니다...' + #13#10 + '[' + E.Message + ']');
               Exit;
            end;
         end;

      end;

   end;

   wRc := commit_work(wADOQuery);
   wADOQuery.Destroy;
   Result := 1;
end;

end.

