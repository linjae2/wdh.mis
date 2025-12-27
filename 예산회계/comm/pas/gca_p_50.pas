unit gca_p_50;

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

function gca_p_updGCPSLPFT(iregdte: string;       // 가전표지출예정일자
   ifis_dte: string;                              // 가전표코드
   islp_cd: string;                               // 가전표일련번호
   iseqno: string;                                // 가전표처리단계
   islp_act_cd: string;                           // 수정자
   iuserid: string;                               // 실행프로그램
   iexenm: string): Integer;

// 리스청구내역등록시 지출전표처리
function gca_p_demGCPSLPFT(var SLP_NO: string;
   FLAG: string;
   CONTACT_NO: string;
   RPY_CNT: Integer;
   HOSPI: string;
   REGDTE: string;
   SEQNO: string;
   FIS_DTE: string;
   COST_UNT: string;
   ACCT_CD: Variant;
   C_MONY: Variant;
   D_MONY: Variant;
   DEPT_CD: string;
   TEXT: Variant;
   BIL_CD: string;
   VENDOR: string;
   BNK_CD: string;
   ACCNO: string;
   MGTNO: string;
   REG_USR: string;
   COUNT: Integer): LongInt;

// 비용계정등록
function gca_p_GCRPLCOT(DET_REQ_NO: Variant;
   S_SEQNO: Variant;
   R_SEQNO: Variant;
   ROWNO: Variant;
   HOSPI: Variant;
   FIS_DTE: Variant;
   REGDTE: Variant;
   BNK_CD: Variant;
   ACCNO: Variant;
   MGTNO: Variant;
   CONTACT_NO: Variant;
   VENDOR_CD: Variant;
   ACCT_CD: Variant;
   DEPT_CD: Variant;
   COST_UNT: Variant;
   CONT_SDTE: Variant;
   CONT_EDTE: Variant;
   CONT_MONY: Variant;
   SUBMIT_CD: Variant;
   SUBM_SDTE: Variant;
   SUBM_EDTE: Variant;
   SUBM_MONY: Variant;
   TEXT: Variant;
   REG_USR: Variant;
   FLAG: Variant;
   C_MONY: Variant;
   D_MONY: Variant;
   JAN_MONY: Variant;
   FEB_MONY: Variant;
   MAR_MONY: Variant;
   APR_MONY: Variant;
   MAY_MONY: Variant;
   JUN_MONY: Variant;
   JUL_MONY: Variant;
   AUG_MONY: Variant;
   SEP_MONY: Variant;
   OCT_MONY: Variant;
   NOV_MONY: Variant;
   DEC_MONY: Variant;
   LST_MONY: Variant;
   BASE_MONY: Variant;
   COUNT: Integer): Integer;

// 전표입력
function gca_p_INS_GCPSLPFT(DET_REQ_NO: string;
   HOSPI: string;
   FIS_DTE: string;
   REGDTE: string;
   BNK_CD: string;
   ACCNO: string;
   MGTNO: string;
   CONTACT_NO: string;
   VENDOR_CD: string;
   ACCT_CD: string;
   DEPT_CD: string;
   COST_UNT: string;
   CONT_SDTE: string;
   CONT_EDTE: string;
   CONT_MONY: Double;
   SUBMIT_CD: string;
   SUBM_SDTE: string;
   SUBM_EDTE: string;
   C_MONY: Double;
   D_MONY: Double;
   SUBM_MONY: Double;
   TEXT: string;
   JAN_MONY: Double;
   FEB_MONY: Double;
   MAR_MONY: Double;
   APR_MONY: Double;
   MAY_MONY: Double;
   JUN_MONY: Double;
   JUL_MONY: Double;
   AUG_MONY: Double;
   SEP_MONY: Double;
   OCT_MONY: Double;
   NOV_MONY: Double;
   DEC_MONY: Double;
   LST_MONY: Double;
   BASE_MONY: Double;
   REG_USR: string;
   sADOQuery: TADOQuery): Integer;

// 전표삭제
function gca_p_DEL_GCPSLPFT(HOSPI: string;
   REGDTE: string;
   S_SEQNO: string;
   R_SEQNO: string;
   ROWNO: string;
   ACCT_CD: string;
   VENDOR_CD: string;
   DET_REQ_NO: string;
   DEPT_CD: string;
   sADOQuery: TADOQuery): Integer;

// 전표수정
function gca_p_UPD_GCPSLPFT(DET_REQ_NO: string;
   S_SEQNO: string;
   R_SEQNO: string;
   ROWNO: string;
   HOSPI: string;
   REGDTE: string;
   FIS_DTE: string;
   BNK_CD: string;
   ACCNO: string;
   MGTNO: string;
   CONTACT_NO: string;
   VENDOR_CD: string;
   ACCT_CD: string;
   DEPT_CD: string;
   COST_UNT: string;
   CONT_SDTE: string;
   CONT_EDTE: string;
   CONT_MONY: Double;
   SUBMIT_CD: string;
   SUBM_SDTE: string;
   SUBM_EDTE: string;
   C_MONY: Double;
   D_MONY: Double;
   SUBM_MONY: Double;
   JAN_MONY: Double;
   FEB_MONY: Double;
   MAR_MONY: Double;
   APR_MONY: Double;
   MAY_MONY: Double;
   JUN_MONY: Double;
   JUL_MONY: Double;
   AUG_MONY: Double;
   SEP_MONY: Double;
   OCT_MONY: Double;
   NOV_MONY: Double;
   DEC_MONY: Double;
   LST_MONY: Double;
   BASE_MONY: Double;
   TEXT: string;
   REG_USR: string;
   sADOQuery: TADOQuery): Integer;

// 차입금미지급이자 및 정산내역을 대체처리한다.
function gca_p_borrGCSLIPFT(FIS_DTE: Variant;
   ACCT_CD: Variant;
   SEQNO: Variant;
   VENDOR_CD: Variant;
   CONT_SDTE: Variant;
   CONT_EDTE: Variant;
   COST_UNT: Variant;
   MONY: Variant;
   TEXT: Variant;
   ID: Variant;
   FIS_MONTH: Variant;
   COUNT: Integer): Integer;

implementation

uses GCCMNDMT,
   GCCommon,
   mUtils;

var
   iSEQNO: string;
   iREGDTE: string;
   iDET_REQ_NO: string;
   o_CMONY: Double;                               // 차변금액
   o_DMONY: Double;                               // 대변금액
   o_CONTMONY: Double;                            // 계약금액
   o_SUBMMONY: Double;                            // 납입금액
   o_JANMONY: Double;                             // 1월금액
   o_FEBMONY: Double;                             // 2월금액
   o_MARMONY: Double;                             // 3월금액
   o_APRMONY: Double;                             // 4월금액
   o_MAYMONY: Double;                             // 5월금액
   o_JUNMONY: Double;                             // 6월금액
   o_JULMONY: Double;                             // 7월금액
   o_AUGMONY: Double;                             // 8월금액
   o_SEPMONY: Double;                             // 9월금액
   o_OCTMONY: Double;                             // 10월금액
   o_NOVMONY: Double;                             // 11월금액
   o_DECMONY: Double;                             // 12월금액
   o_LSTMONY: Double;                             // 기말잔액
   o_BASEMONY: Double;                            // 기초잔액

   // 예산합의처리, 가전표처리단계수정.

function gca_p_updGCPSLPFT(iregdte: string;       // 가전표등록일자
   ifis_dte: string;                              // 가전표지출예정일자
   islp_cd: string;                               // 가전표코드
   iseqno: string;                                // 가전표일련번호
   islp_act_cd: string;                           // 가전표처리단계
   iuserid: string;                               // 수정자
   iexenm: string): Integer;                      // 실행프로그램
var
   wADOQuery: TADOQuery;
   wRc, wExist: Integer;
   wInExist: Integer;
   wBud_Agre_No: string;
begin
   Result := 0;
   wRc := 0;
   wExist := 0;
   wInExist := 0;
   wBud_Agre_No := '';

   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;
   wRc := begin_work(wADOQuery);

   with wADOQuery do
   begin
      if (iexenm = 'GC2') then
      begin
         // 결의서 계정중 예산합의계정이 존재하는지 체크
         Close;
         Sql.Clear;
         SQL.Text := 'select count(1) from GCPSLPFT                             '
            + ' where REGDTE = ISNULL(''' + iregdte + ''', ''' + gSysDate + ''' )'
            + '   and SLP_CD = ''' + islp_cd + '''                          '
            + '   and SEQNO  = ''' + iseqno + '''                           '
            + '   and ACCT_CD IN (select ACCT_CD FROM GCCACCTT           '
            + '                    where BUD_AGRE_YN = ''Y''             '
            + '                      and BUD_CD IN (''2'',''3'',''4''))  ';
         Open;
         wExist := Fields[0].AsInteger;
      end;

      // 수입전표일 경우 수익예산인 경우는 예산합의번호를 부여해야 한다. (2005-02-18)
      if (islp_cd = '1') then
      begin
         // 수익예산계정이 존재하는지 체크
         Close;
         Sql.Clear;
         SQL.Text := 'select count(1) from GCPSLPFT                             '
            + ' where REGDTE = ISNULL(''' + iregdte + ''', ''' + gSysDate + ''' )'
            + '   and SLP_CD = ''' + islp_cd + '''                          '
            + '   and SEQNO  = ''' + iseqno + '''                           '
            + '   and ACCT_CD IN ( select ACCT_CD FROM GCCACCTT          '
            + '                     where BUD_CD     = ''1''             '
            + '                       and IN_ACCT_YN = ''Y'' )           ';
         Open;
         wInExist := Fields[0].AsInteger;
      end;

      // 지출전표이고, 합의계정이 있고 (전표처리단계가 회계처리(7)이거나 지출완료(8)일경우 합의번호 설정
      // 수입전표이고, 수익예산인경우도 예산합의번호 부여해줘야 한다. (2005-02-18)
      if (((wExist > 0) and (islp_cd = '2')) or ((wInExist > 0) and (islp_cd = '1'))) and (islp_act_cd >= '7') then
      begin
         // 1. 전표번호에 대해 예산합의번호가 있는지 체크
         Close;
         Sql.Clear;
         SQL.Text := 'select ISNULL(MAX(BUD_AGRE_NO), '''')  '
            + '  from GCPSLPFT '
            + ' where REGDTE = ISNULL(''' + iregdte + ''', ''' + gSysDate + ''' ) '
            + '   and SLP_CD = ''' + islp_cd + '''        '
            + '   and SEQNO  = ''' + iseqno + '''         ';
         Open;
         wBud_Agre_No := Fields[0].AsString;
         Close;

         // 원무과일 경우엔 합의번호가 없기때문에 합의번호 채번로직이 필요함.
         if (Trim(wBud_Agre_No) = '') then
         begin
            // 2. 예산합의번호가 없을경우 합의번호 채번
            Close;
            Sql.Clear;
            SQL.Text := 'select ISNULL(MAX(AGRENO), 0)     '
               + '  from GCBGAGRT                   '
               + ' where BUD_DTE = ''' + ifis_dte + ''' ';
            Open;

            //  합의번호 채변을 다시해야하나?
            //  회계반려시 합의번호를 지웠다가 다시 회계처리시 합의번호를 다시 채번하고있는데..이유는?
            wBud_Agre_No := ifis_dte + Format('%4.4d', [Fields[0].AsInteger + 1]);

            if (RecordCount = 0) then
            begin
               wRc := rollback_work(wADOQuery);
               wADOQuery.Destroy;
               MessageDlgTimer('예산합의번호 오류발생했습니다.');
               Exit;
            end;
         end;
      end;
   end;                                           // with

   try
      // 가전표에 전표처리단계와 예산합의번호 수정
      with wADOQuery do
      begin
         Close;
         Sql.Clear;
         SQL.Text := 'update GCPSLPFT '
            // 예산합의 번호 (날짜 + 일련번호 4자리)가 있으면 기존번호 유지하고
            // 없을때만 새로 얻은 번호로 UPDATE한다.
         + '   set BUD_AGRE_NO = (CASE WHEN LEN(ISNULL(BUD_AGRE_NO,'''')) = 12 THEN BUD_AGRE_NO ELSE ''' + Trim(wBud_Agre_No) + ''' END), '
            + '       UPDTPS      = rtrim(''' + iuserid + '''), '
            + '       SLP_ACT_CD  = rtrim(''' + islp_act_cd + ''')  '
            + ' where REGDTE = ISNULL(''' + iregdte + ''', ''' + gSysDate + ''') '
            + '   and SLP_CD = ''' + islp_cd + ''''
            + '   and SEQNO  = ''' + iseqno + '''';

         SQLWriter(wADOQuery);

         ExecSql;

      end;
   except
      on E: Exception do
      begin
         MessageDlgTimer('가전표 처리단계 수정 중 오류가 발생했습니다..' + #13#10 + '[' + E.Message + ']');
         wRc := rollback_work(wADOQuery);
         wADOQuery.Destroy;
         Exit;
      end;
   end;

   try
      with wADOQuery do
      begin
         Close;
         Sql.Clear;
         SQL.Text := 'UPDATE GCATCHDC SET '
            + '   SLP_ACT_CD = rtrim(''' + islp_act_cd + '''),  '
            + '   SLIP_NO = ( '
            + '   SELECT D.FIS_DTE + ''-'' + D.SLP_CD + ''-'' + D.BIL_NO '
            + '   FROM GCSLIPFT D '
            + '   WHERE D.REGDTE = ISNULL(RTRIM(''' + iregdte + '''), ''' + gSysDate + ''') '
            + '   AND D.SLP_CD = ''' + islp_cd + ''''
            + '   AND D.SEQNO = ''' + iseqno + ''''
            + '   AND D.ROWNO = 1 ) '
            + '   WHERE REG_NO = ''' + iregdte + '-' + islp_cd + '-' + iseqno + '''';

         SQLWriter(wADOQuery);

         ExecSql;

      end;
   except
      on E: Exception do
      begin
         MessageDlgTimer('증빙 영수증정보에 결의서번호 지정중 오류가 발생했습니다..' + #13#10 + '[' + E.Message + ']');

         wRc := rollback_work(wADOQuery);
         wADOQuery.Destroy;
         Exit;

      end;
   end;

   wRc := commit_work(wADOQuery);
   wADOQuery.Destroy;
   Result := 1;
end;

// 리스청구내역등록시 지출전표처리

function gca_p_demGCPSLPFT(var SLP_NO: string;
   FLAG: string;
   CONTACT_NO: string;
   RPY_CNT: Integer;
   HOSPI: string;
   REGDTE: string;
   SEQNO: string;
   FIS_DTE: string;
   COST_UNT: string;
   ACCT_CD: Variant;
   C_MONY: Variant;
   D_MONY: Variant;
   DEPT_CD: string;
   TEXT: Variant;
   BIL_CD: string;
   VENDOR: string;
   BNK_CD: string;
   ACCNO: string;
   MGTNO: string;
   REG_USR: string;
   COUNT: Integer): LongInt;
var
   wADOQuery: TADOQuery;
   wRc: Integer;
   gACCNT_ACCT: string;
   gACCNT_BANK: string;
   gACCNT_NO: string;
   gACCNT_MGTNO: string;
   iSEQNO: string;
   wRowNo, i, iCnt: Integer;
   o_C_SUM: Double;
   o_D_SUM: Double;
   o_MONY: Double;
begin
   Result := 0;
   wRc := 0;
   wRowNo := 0;

   // Begin Tran
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;
   wRc := begin_work(wADOQuery);

   o_C_SUM := 0;
   o_D_SUM := 0;

   with wADOQuery do
   begin
      //  전표번호를 결정하는 logic  */
      if (SEQNO = '') then
      begin
         Close;
         Sql.Clear;
         SQL.Text := ' select ISNULL(max(SEQNO), ''0'')    '
            + '   from GCPSLPFT                     '
            + '  where REGDTE = ''' + gSysDate + '''  '
            + '    and SLP_CD = ''2''               ';

         SQLWriter(wADOQuery);
         Open;
         iSEQNO := Format('%3.3d', [StrToInt(Fields[0].AsString) + 1]);
      end
      else
         iSEQNO := SEQNO;

      // 조회된 건수만큼 입력한다.
      for i := 0 to COUNT - 1 do
      begin
         // 처리할 금액이 0인 경우는 Skip한다. (04-01-21)
         if (C_MONY[i] = 0) and (D_MONY[i] = 0) then
            Continue;

         if (FLAG = 'I') then
         begin
            // 지출전표인 경우
            try
               Close;
               Sql.Clear;
               SQL.Text := ' INSERT INTO GCPSLPFT ' + #13
                  + ' ( FIS_DTE            ' + #13
                  + ' , SLP_CD             ' + #13
                  + ' , SEQNO              ' + #13
                  + ' , ROWNO              ' + #13
                  + ' , HOSPI              ' + #13
                  + ' , REGDTE             ' + #13
                  + ' , DEPT_CD            ' + #13
                  + ' , COST_UNT           ' + #13
                  + ' , ACCT_CD            ' + #13
                  + ' , D_MONY             ' + #13
                  + ' , C_MONY             ' + #13
                  + ' , SLP_ACT_CD         ' + #13
                  + ' , TITLE              ' + #13
                  + ' , VENDOR             ' + #13
                  + ' , BIL_CD             ' + #13
                  + ' , BIL_NO             ' + #13
                  + ' , MGTITEM1           ' + #13
                  + ' , MGTITEM2           ' + #13
                  + ' , MGTITEM3           ' + #13
                  + ' , REG_USR            ' + #13
                  + ' , EXENM              ' + #13
                  + ' , FUNDS_KND_CD       ' + #13
                  + ' , BNK_CD             ' + #13
                  + ' , ACCNO              ' + #13
                  + ' , MGTNO              ' + #13
                  + ' )                    ' + #13
                  + ' SELECT               ' + #13
                  + '   rtrim(''' + FIS_DTE + ''') ' + #13
                  + ' , ''2''                         ' + #13
                  + ' , rtrim(''' + iSEQNO + ''') ' + #13
                  + ' , ISNULL(MAX(ROWNO),0) + 1    ' //  + #13 최대행번호로 수정한다. (05-01-21) + #13
               + ' , rtrim(''' + HOSPI + ''') ' + #13
                  + ' , rtrim(''' + gSysDate + ''') ' + #13
                  + ' , rtrim(''' + DEPT_CD + ''') ' + #13
                  + ' , rtrim(''' + COST_UNT + ''') ' + #13
                  + ' , rtrim(''' + ACCT_CD[i] + ''') ' + #13
                  + ' , ' + D_MONY[i] + #13
                  + ' , ' + C_MONY[i] + #13
                  + ' , ''1''                         ' + #13
                  + ' , rtrim(''' + TEXT[i] + ''') ' + #13
                  + ' , rtrim(''' + VENDOR + ''') ' + #13
                  + ' , ''3''                         ' + #13
                  + ' , rtrim(''' + iSEQNO + ''') ' + #13
                  + ' , CASE ''' + ACCT_CD[i] + ''' WHEN ''' + gsGIACCT_CD + ''' THEN rtrim(''' + VENDOR + ''') ELSE NULL END' + #13
                  + ' , CASE ''' + ACCT_CD[i] + ''' WHEN ''' + gsGIACCT_CD + ''' THEN rtrim(''' + gsGIACCNOBNKCD + ''') ELSE NULL END' + #13
                  + ' , CASE ''' + ACCT_CD[i] + ''' WHEN ''' + gsGIACCT_CD + ''' THEN rtrim(''' + gsGIACCNO + ''') ELSE NULL END' + #13
                  + ' , rtrim(''' + REG_USR + ''') ' + #13
                  + ' , ''GC2''                    '  + #13  // 지출결의요청서로 끊으므로 GC2로 넣는다.
               // 11113(보통계정)금액이 들어올 경우엔 계좌정보 처리해야 함 (05-01-18)
               + ' , rtrim(''' + gsGIACCNOFUNDS + ''') ' + #13
                  + ' , CASE ''' + ACCT_CD[i] + ''' WHEN ''' + gsGIACCT_CD + ''' THEN rtrim(''' + gsGIACCNOBNKCD + ''') ELSE NULL END' + #13
                  + ' , CASE ''' + ACCT_CD[i] + ''' WHEN ''' + gsGIACCT_CD + ''' THEN rtrim(''' + gsGIACCNO + ''') ELSE NULL END' + #13
                  + ' , CASE ''' + ACCT_CD[i] + ''' WHEN ''' + gsGIACCT_CD + ''' THEN rtrim(''' + gsGIACCNOSEQNO + ''') ELSE NULL END' + #13
                  + '   FROM GCPSLPFT                   ' + #13
                  + '  where REGDTE = ''' + gSysDate + '''' + #13
                  + '    and SLP_CD = ''2''             ' + #13
                  + '    and SEQNO  = ''' + iSEQNO + '''' + #13;
               ExecSql;
            except
               on E: Exception do
               begin
                  SQLWriter(wADOQuery);
                  wRc := rollback_work(wADOQuery);
                  wADOQuery.Destroy;
                  MessageDlgTimer('리스청구내역: 가전표생성시 오류가 발생했습니다...' + #13#10 + '[' + E.Message + ']');
                  Exit;
               end;
            end;
         end                                      // Insert
         else
            if (FLAG = 'U') then
         begin
            wRowNo := wRowNo + 1;
            try
               Close;
               Sql.Clear;
               SQL.Text := ' UPDATE GCPSLPFT ' + #13
                  + '    SET SLP_ACT_CD  = ''1'' ' + #13
                  + '      , FIS_DTE     = rtrim(''' + FIS_DTE + ''') ' + #13
                  + '      , HOSPI       = rtrim(''' + HOSPI + ''') ' + #13
                  + '      , DEPT_CD     = rtrim(''' + DEPT_CD + ''') ' + #13
                  + '      , COST_UNT    = rtrim(''' + COST_UNT + ''') ' + #13
                  + '      , C_MONY      = ' + C_MONY[i] + #13
                  + '      , D_MONY      = ' + D_MONY[i] + #13
                  + '      , TITLE       = rtrim(''' + TEXT[i] + ''') ' + #13
                  + '      , VENDOR      = rtrim(''' + VENDOR + ''') ' + #13
                  + '      , REG_USR     = rtrim(''' + REG_USR + ''') ' + #13
                  + '      , UPDTPS      = rtrim(''' + REG_USR + ''') ' + #13
                  + '      , EXENM       = ''GC2''                      ' + #13
                  // 11113(보통계정)금액이 들어올 경우엔 계좌정보 처리해야 함 (05-01-21) + #13
               + '      , MGTITEM1    = CASE ''' + ACCT_CD[i] + ''' WHEN ''' + gsGIACCT_CD + ''' THEN rtrim(''' + VENDOR + ''') ELSE NULL END'
                  + '      , MGTITEM2    = CASE ''' + ACCT_CD[i] + ''' WHEN ''' + gsGIACCT_CD + ''' THEN rtrim(''' + gsGIACCNOBNKCD + ''') ELSE NULL END' + #13
                  + '      , MGTITEM3    = CASE ''' + ACCT_CD[i] + ''' WHEN ''' + gsGIACCT_CD + ''' THEN rtrim(''' + gsGIACCNO + ''') ELSE NULL END' + #13
                  + '      , BNK_CD      = CASE ''' + ACCT_CD[i] + ''' WHEN ''' + gsGIACCT_CD + ''' THEN rtrim(''' + gsGIACCNOBNKCD + ''') ELSE NULL END' + #13
                  + '      , ACCNO       = CASE ''' + ACCT_CD[i] + ''' WHEN ''' + gsGIACCT_CD + ''' THEN rtrim(''' + gsGIACCNO + ''') ELSE NULL END' + #13
                  + '      , MGTNO       = CASE ''' + ACCT_CD[i] + ''' WHEN ''' + gsGIACCT_CD + ''' THEN rtrim(''' + gsGIACCNOSEQNO + ''') ELSE NULL END' + #13
                  + '  where REGDTE      = rtrim(''' + REGDTE + ''') ' + #13
                  + '    and SLP_CD      = ''2''                        ' + #13
                  + '    and SEQNO       = rtrim(''' + iSEQNO + ''') ' + #13
                  + '    and ACCT_CD     = rtrim(''' + ACCT_CD[i] + ''') ' + #13
                  + '    and ROWNO       = ' + IntToStr(wRowNo) + #13;
               ExecSql;
            except
               on E: Exception do
               begin
                  SQLWriter(wADOQuery);
                  wRc := rollback_work(wADOQuery);
                  wADOQuery.Destroy;
                  MessageDlgTimer('리스청구내역: 가전표수정시 오류가 발생했습니다...' + #13#10 + '[' + E.Message + ']');
                  Exit;
               end;
            end;
         end;
      end;
      {

          // 차변금액의 합계와 대변금액의 합계를 체크하여 보통예금계정을 입력해준다.
          Close;
          Sql.Clear;
          Sql.Text := ' SELECT ISNULL(SUM(C_MONY),0), ISNULL(SUM(D_MONY), 0) '
                    + '   FROM GCPSLPFT                                      '
                    + '  WHERE REGDTE = ''' + gSysDate + '''                 '
                    + '    AND SLP_CD = ''2''                                '
                    + '    AND SEQNO  = ''' + iSEQNO   + '''                 ';
          Open;

          o_C_SUM := Fields[0].AsFloat;
          o_D_SUM := Fields[1].AsFloat;

          // 차변금액이 대변금액보다 클경우 차변금액-대변금액만큼 보통계정으로 처리해준다.
          if (o_D_SUM > o_C_SUM) then begin
            Close;
            Sql.Clear;
            SQL.Text := ' SELECT COUNT(1)                         '
                      + '   FROM GCPSLPFT                         '
                      + '  WHERE REGDTE  = ''' + gSysDate    + ''''
                      + '    AND SLP_CD  = ''2''                  '
                      + '    AND SEQNO   = ''' + iSEQNO      + ''''
                      + '    AND ACCT_CD = ''' + gsGIACCT_CD + '''' ;
            Open;
            iCnt := Fields[0].AsInteger;

            if (iCnt > 0) then begin
              //  기존의 등록된 보통예금계정이 있는 경우 처리한다.
              try
                Close;
                Sql.Clear;
                SQL.Text := ' UPDATE GCPSLPFT '
                          + '    SET C_MONY = ISNULL(C_MONY,0) + ('+FloatToStr(o_D_SUM - o_C_SUM)+')'
                          + '  WHERE REGDTE  = ''' + gSysDate    + ''''
                          + '    AND SLP_CD  = ''2''                  '
                          + '    AND SEQNO   = ''' + iSEQNO      + ''''
                          + '    AND ACCT_CD = ''' + gsGIACCT_CD + '''';
                ExecSql;
              except
                  on E: Exception do
                  begin
                     wRc := rollback_work(wADOQuery);
                     wADOQuery.Destroy;
                     MessageDlgTimer('리스청구내역: 가전표 보통예금 금액 수정시 오류가 발생했습니다...' +#13#10+ '[' + E.Message + ']');
                     Exit;
                  end;
              end;
            end
            else if (iCnt = 0) then begin
              // 지출전표인 경우
              try
                Close;
                Sql.Clear;
                SQL.Text := ' INSERT INTO GCPSLPFT    '
                          + ' ( FIS_DTE               '
                         + ' , SLP_CD                '
                         + ' , SEQNO                 '
                         + ' , ROWNO                 '
                          + ' , HOSPI                 '
                          + ' , REGDTE                '
                         + ' , DEPT_CD               '
                         + ' , COST_UNT              '
                         + ' , ACCT_CD               '
                         + ' , D_MONY                '
                         + ' , C_MONY                '
                          + ' , SLP_ACT_CD            '
                         + ' , TITLE                 '
                         + ' , VENDOR                '
                         + ' , BIL_CD                '
                         + ' , BIL_NO                '
                         + ' , MGTITEM1              '
                         + ' , MGTITEM2              '
                         + ' , MGTITEM3              '
                         + ' , REG_USR               '
                         + ' , EXENM                 '
                         + ' , FUNDS_KND_CD          '
                          + ' , BNK_CD                '
                          + ' , ACCNO                 '
                          + ' , MGTNO                 '
                          + '  )                      '
                          + ' SELECT                  '
                          + '   rtrim(''' + FIS_DTE         + ''') '
                          + ' , ''2''                              '
                         + ' , rtrim(''' + iSEQNO          + ''') '
                         + ' , ISNULL(MAX(ROWNO),0) + 1           '
                         + ' , rtrim(''' + HOSPI           + ''') '
                          + ' , '''       + gSysDate        +  ''' '
                         + ' , rtrim(''' + DEPT_CD         + ''') '
                         + ' , rtrim(''' + COST_UNT        + ''') '
                          + ' , rtrim(''' + gsGIACCT_CD     + ''') '
                         + ' ,  0                                 '
                          + ' , '         + FloatToStr(o_D_SUM - o_C_SUM)
                         + ' , ''1''                         '
                         + ' , rtrim(''' + TEXT[COUNT-1]   + ''') '
                         + ' , rtrim(''' + VENDOR          + ''') '
                         + ' , ''3''                              '
                         + ' , rtrim(''' + iSEQNO          + ''') '
                          + ' , rtrim(''' + VENDOR          + ''') '   // 거래처
                          + ' , rtrim(''' + gsGIACCNOBNKCD  + ''') '   // 금융기관
                          + ' , rtrim(''' + gsGIACCNO       + ''') '   // 계좌번호
                         + ' , rtrim(''' + REG_USR         + ''') '
                         + ' , ''GC2''                            '
                          // 11113(보통계정)금액일 경우엔 계좌정보 처리해야 함 (05-01-18)
                         + ' , rtrim(''' + gsGIACCNOFUNDS  + ''') '
                         + ' , rtrim(''' + gsGIACCNOBNKCD  + ''') '
                         + ' , rtrim(''' + gsGIACCNO       + ''') '
                         + ' , rtrim(''' + gsGIACCNOSEQNO  + ''') '
                          + '   FROM GCPSLPFT                   '
                          + '  where REGDTE = ''' +gSysDate+ ''''
                          + '    and SLP_CD = ''2''             '
                          + '    and SEQNO  = ''' +iSEQNO  + '''';
                ExecSql;
              except
                  on E: Exception do
                  begin
                     wRc := rollback_work(wADOQuery);
                     wADOQuery.Destroy;
                     MessageDlgTimer('리스청구내역: 가전표 보통예금 금액 입력시 오류가 발생했습니다...' +#13#10+ '[' + E.Message + ']');
                     Exit;
                  end;
              end;
            end;
          end
          //  대변금액이 차변금액보다 클경우 대변금액-차변금액만큼 보통계정으로 처리해준다.
          else if (o_D_SUM < o_C_SUM) then begin
            Close;
            Sql.Clear;
            SQL.Text := ' SELECT COUNT(1)                         '
                      + '   FROM GCPSLPFT                         '
                      + '  WHERE REGDTE  = ''' + gSysDate    + ''''
                      + '    AND SLP_CD  = ''2''                  '
                      + '    AND SEQNO   = ''' + iSEQNO      + ''''
                      + '    AND ACCT_CD = ''' + gsGIACCT_CD + '''' ;
            Open;
            iCnt := Fields[0].AsInteger;

            // 보통예금계정 수정
            if (iCnt > 0) then begin
              Close;
              Sql.Clear;
              SQL.Text := ' SELECT C_MONY                            '
                        + '   FROM GCPSLPFT                          '
                        + '  WHERE REGDTE  = ''' + gSysDate    + ''' '
                        + '    AND SLP_CD  = ''2''                   '
                        + '    AND SEQNO   = ''' + iSEQNO      + ''' '
                        + '    AND ACCT_CD = ''' + gsGIACCT_CD + ''' ';
              Open;
              o_MONY := Fields[0].AsFloat;

              // 차변-대변금액이 보통예금금액이랑 같으면 보통예금자료를 삭제한다.
              if ( (o_C_SUM - o_D_SUM) = o_MONY ) then begin
                try
                  Close;
                  Sql.Clear;
                  SQL.Text := ' DELETE GCPSLPFT  '
                            + '  WHERE REGDTE  = ''' + gSysDate    + ''' '
                            + '    AND SLP_CD  = ''2''                   '
                            + '    AND SEQNO   = ''' + iSEQNO      + ''' '
                            + '    AND ACCT_CD = ''' + gsGIACCT_CD + ''' ';

                  ExecSql;
                except
                    on E: Exception do
                    begin
                       wRc := rollback_work(wADOQuery);
                       wADOQuery.Destroy;
                       MessageDlgTimer('리스청구내역: 가전표 보통예금 금액 삭제시 오류가 발생했습니다...' +#13#10+ '[' + E.Message + ']');
                       Exit;
                    end;
                end;
              end
              else if ( o_MONY > (o_C_SUM - o_D_SUM) ) then begin
                try
                  Close;
                  Sql.Clear;
                  SQL.Text := ' UPDATE GCPSLPFT '
                            + '    SET C_MONY = ISNULL(C_MONY,0) - ('+FloatToStr(o_C_SUM - o_D_SUM)+')'
                            + '  WHERE REGDTE  = ''' + gSysDate    + ''''
                            + '    AND SLP_CD  = ''2''                  '
                            + '    AND SEQNO   = ''' + iSEQNO      + ''''
                            + '    AND ACCT_CD = ''' + gsGIACCT_CD + '''';
                  ExecSql;
                except
                    on E: Exception do
                    begin
                       wRc := rollback_work(wADOQuery);
                       wADOQuery.Destroy;
                       MessageDlgTimer('리스청구내역: 가전표 보통예금 금액 수정시 오류가 발생했습니다...' +#13#10+ '[' + E.Message + ']');
                       Exit;
                    end;
                end;
              end
              else begin
                wRc := rollback_work(wADOQuery);
                wADOQuery.Destroy;
                MessageDlgTimer('차변금액의 합계와 대변금액의 합계가 일치하지 않습니다....');
                Exit;
              end;
            end
            else begin
              wRc := rollback_work(wADOQuery);
              wADOQuery.Destroy;
              MessageDlgTimer('차변금액의 합계와 대변금액의 합계가 일치하지 않습니다....');
              Exit;
            end;
          end;
      }
   end;

   // 최종 전표번호를 넘긴다.
   SLP_NO := gSysDate + '2' + iSEQNO;
   wRc := commit_work(wADOQuery);
   wADOQuery.Destroy;
   Result := 1;
end;

// 비용계정등록

function gca_p_GCRPLCOT(DET_REQ_NO: Variant;
   S_SEQNO: Variant;
   R_SEQNO: Variant;
   ROWNO: Variant;
   HOSPI: Variant;
   FIS_DTE: Variant;
   REGDTE: Variant;
   BNK_CD: Variant;
   ACCNO: Variant;
   MGTNO: Variant;
   CONTACT_NO: Variant;
   VENDOR_CD: Variant;
   ACCT_CD: Variant;
   DEPT_CD: Variant;
   COST_UNT: Variant;
   CONT_SDTE: Variant;
   CONT_EDTE: Variant;
   CONT_MONY: Variant;
   SUBMIT_CD: Variant;
   SUBM_SDTE: Variant;
   SUBM_EDTE: Variant;
   SUBM_MONY: Variant;
   TEXT: Variant;
   REG_USR: Variant;
   FLAG: Variant;
   C_MONY: Variant;
   D_MONY: Variant;
   JAN_MONY: Variant;
   FEB_MONY: Variant;
   MAR_MONY: Variant;
   APR_MONY: Variant;
   MAY_MONY: Variant;
   JUN_MONY: Variant;
   JUL_MONY: Variant;
   AUG_MONY: Variant;
   SEP_MONY: Variant;
   OCT_MONY: Variant;
   NOV_MONY: Variant;
   DEC_MONY: Variant;
   LST_MONY: Variant;
   BASE_MONY: Variant;
   COUNT: Integer): Integer;
var
   wADOQuery: TADOQuery;
   wRc: Integer;
   i, wRet: Integer;
begin
   Result := 0;
   wRc := 0;
   wRet := 0;

   // Begin Tran
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;
   wRc := begin_work(wADOQuery);

   with wADOQuery do
   begin
      // 조회된 건수만큼 입력한다.
      for i := 0 to COUNT - 1 do
      begin
         if (C_MONY[i] = '') then
            o_CMONY := 0
         else
            o_CMONY := StrToFloat(C_MONY[i]);
         if (D_MONY[i] = '') then
            o_DMONY := 0
         else
            o_DMONY := StrToFloat(D_MONY[i]);
         if (CONT_MONY[i] = '') then
            o_CONTMONY := 0
         else
            o_CONTMONY := StrToFloat(CONT_MONY[i]);
         if (SUBM_MONY[i] = '') then
            o_SUBMMONY := 0
         else
            o_SUBMMONY := StrToFloat(SUBM_MONY[i]);
         if (JAN_MONY[i] = '') then
            o_JANMONY := 0
         else
            o_JANMONY := StrToFloat(JAN_MONY[i]);
         if (FEB_MONY[i] = '') then
            o_FEBMONY := 0
         else
            o_FEBMONY := StrToFloat(FEB_MONY[i]);
         if (MAR_MONY[i] = '') then
            o_MARMONY := 0
         else
            o_MARMONY := StrToFloat(MAR_MONY[i]);
         if (APR_MONY[i] = '') then
            o_APRMONY := 0
         else
            o_APRMONY := StrToFloat(APR_MONY[i]);
         if (MAY_MONY[i] = '') then
            o_MAYMONY := 0
         else
            o_MAYMONY := StrToFloat(MAY_MONY[i]);
         if (JUN_MONY[i] = '') then
            o_JUNMONY := 0
         else
            o_JUNMONY := StrToFloat(JUN_MONY[i]);
         if (JUL_MONY[i] = '') then
            o_JULMONY := 0
         else
            o_JULMONY := StrToFloat(JUL_MONY[i]);
         if (AUG_MONY[i] = '') then
            o_AUGMONY := 0
         else
            o_AUGMONY := StrToFloat(AUG_MONY[i]);
         if (SEP_MONY[i] = '') then
            o_SEPMONY := 0
         else
            o_SEPMONY := StrToFloat(SEP_MONY[i]);
         if (OCT_MONY[i] = '') then
            o_OCTMONY := 0
         else
            o_OCTMONY := StrToFloat(OCT_MONY[i]);
         if (NOV_MONY[i] = '') then
            o_NOVMONY := 0
         else
            o_NOVMONY := StrToFloat(NOV_MONY[i]);
         if (DEC_MONY[i] = '') then
            o_DECMONY := 0
         else
            o_DECMONY := StrToFloat(DEC_MONY[i]);
         if (LST_MONY[i] = '') then
            o_LSTMONY := 0
         else
            o_LSTMONY := StrToFloat(LST_MONY[i]);
         if (BASE_MONY[i] = '') then
            o_BASEMONY := 0
         else
            o_BASEMONY := StrToFloat(BASE_MONY[i]);

         if i = 0 then
         begin
            // 기존의 입력된 전표번호가 존재하지 않으면 새로 생성한다.
            if (S_SEQNO[i] = '000') then
            begin
               // 전표번호를 결정하는 logic
               Close;
               Sql.Clear;
               SQL.Text := 'SELECT ISNULL(MAX(SEQNO), ''0'')       '
                  + '  FROM GCPSLPFT                        '
                  + ' WHERE FIS_DTE = ''' + FIS_DTE[i] + ''''
                  + '   AND SLP_CD  = ''2''                 ';
               Open;
               iSEQNO := Format('%3.3d', [StrToInt(Fields[0].AsString) + 1]);
               iREGDTE := gSysDate;
            end
            else
            begin
               iSEQNO := S_SEQNO[i];
               iREGDTE := REGDTE[i];
            end;
         end;

         // 조회 쿼리를 위해서 계약번호가 없는 값들은 NULL이 아닌 임시값으로 저장한다.
         if (CONTACT_NO[i] = '') then
            CONTACT_NO[i] := '*';

         // 삭제
         if (FLAG[i] = 'D') then
         begin
            wRet := gca_p_DEL_GCPSLPFT(HOSPI[i], REGDTE[i],
               S_SEQNO[i], R_SEQNO[i],
               ROWNO[i], ACCT_CD[i],
               VENDOR_CD[i], DET_REQ_NO[i],
               DEPT_CD[i], wADOQuery);
            if wRet = 0 then
            begin
               wRc := rollback_work(wADOQuery);
               wADOQuery.Destroy;
               Exit;
            end;
         end
            // 입력
         else
            if (FLAG[i] = 'I') then
         begin
            wRet := gca_p_INS_GCPSLPFT(DET_REQ_NO[i], HOSPI[i],
               FIS_DTE[i], iREGDTE,
               BNK_CD[i], ACCNO[i],
               MGTNO[i], CONTACT_NO[i],
               VENDOR_CD[i], ACCT_CD[i],
               DEPT_CD[i], COST_UNT[i],
               CONT_SDTE[i], CONT_EDTE[i],
               o_CONTMONY, SUBMIT_CD[i],
               SUBM_SDTE[i], SUBM_EDTE[i],
               o_CMONY, o_DMONY,
               o_SUBMMONY, TEXT[i],
               o_JANMONY, o_FEBMONY,
               o_MARMONY, o_APRMONY,
               o_MAYMONY, o_JUNMONY,
               o_JULMONY, o_AUGMONY,
               o_SEPMONY, o_OCTMONY,
               o_NOVMONY, o_DECMONY,
               o_LSTMONY, o_BASEMONY,
               REG_USR[i], wADOQuery);
            if wRet = 0 then
            begin
               wRc := rollback_work(wADOQuery);
               wADOQuery.Destroy;
               Exit;
            end;
         end
            // 수정
         else
            if (FLAG[i] = 'U') then
         begin
            wRet := gca_p_UPD_GCPSLPFT(DET_REQ_NO[i], S_SEQNO[i],
               R_SEQNO[i], ROWNO[i],
               HOSPI[i], REGDTE[i],
               FIS_DTE[i], BNK_CD[i],
               ACCNO[i], MGTNO[i],
               CONTACT_NO[i], VENDOR_CD[i],
               ACCT_CD[i], DEPT_CD[i],
               COST_UNT[i], CONT_SDTE[i],
               CONT_EDTE[i], o_CONTMONY,
               SUBMIT_CD[i], SUBM_SDTE[i],
               SUBM_EDTE[i],
               o_CMONY, o_DMONY,
               o_SUBMMONY,
               o_JANMONY, o_FEBMONY,
               o_MARMONY, o_APRMONY,
               o_MAYMONY, o_JUNMONY,
               o_JULMONY, o_AUGMONY,
               o_SEPMONY, o_OCTMONY,
               o_NOVMONY, o_DECMONY,
               o_LSTMONY, o_BASEMONY,
               TEXT[i], REG_USR[i],
               wADOQuery);
            if wRet = 0 then
            begin
               wRc := rollback_work(wADOQuery);
               wADOQuery.Destroy;
               Exit;
            end;
         end;
      end;                                        // for
   end;                                           // with

   wRc := commit_work(wADOQuery);
   wADOQuery.Destroy;
   Result := 1;
end;

// 신규등록시 전표 입력 - 비용계정입력

function gca_p_INS_GCPSLPFT(DET_REQ_NO: string;
   HOSPI: string;
   FIS_DTE: string;
   REGDTE: string;
   BNK_CD: string;
   ACCNO: string;
   MGTNO: string;
   CONTACT_NO: string;
   VENDOR_CD: string;
   ACCT_CD: string;
   DEPT_CD: string;
   COST_UNT: string;
   CONT_SDTE: string;
   CONT_EDTE: string;
   CONT_MONY: Double;
   SUBMIT_CD: string;
   SUBM_SDTE: string;
   SUBM_EDTE: string;
   C_MONY: Double;
   D_MONY: Double;
   SUBM_MONY: Double;
   TEXT: string;
   JAN_MONY: Double;
   FEB_MONY: Double;
   MAR_MONY: Double;
   APR_MONY: Double;
   MAY_MONY: Double;
   JUN_MONY: Double;
   JUL_MONY: Double;
   AUG_MONY: Double;
   SEP_MONY: Double;
   OCT_MONY: Double;
   NOV_MONY: Double;
   DEC_MONY: Double;
   LST_MONY: Double;
   BASE_MONY: Double;
   REG_USR: string;
   sADOQuery: TADOQuery): Integer;
var
   iRowNo: Integer;
begin
   Result := 0;

   with sADOQuery do
   begin
      // 바로전의 납입기간에 해당하는 기말잔액을 기초잔액에 입력해준다.
      Close;
      Sql.Clear;
      SQL.Text := ' SELECT LST_MONY   '
         + '   from GCRPLCOT   '
         + '  where HOSPI      = ''' + HOSPI + ''' '
         + '    and ACCT_CD    = ''' + ACCT_CD + ''' '
         + '    and VENDOR_CD  = ''' + VENDOR_CD + ''' '
         + '    and CONT_SDTE  = ''' + CONT_SDTE + ''' '
         + '    and CONT_EDTE  = ''' + CONT_EDTE + ''' '
         + '    and DEPT_CD    = ''' + DEPT_CD + ''' '
         + '    and LST_MONY  > 0                       '
         + '    and SEQNO = (SELECT MAX(SEQNO)          '
         + '                   from GCRPLCOT            '
         + '                  where HOSPI     = ''' + HOSPI + ''' '
         + '                    and ACCT_CD   = ''' + ACCT_CD + ''' '
         + '                    and VENDOR_CD = ''' + VENDOR_CD + ''' '
         + '                    and CONT_SDTE = ''' + CONT_SDTE + ''' '
         + '                    and CONT_EDTE = ''' + CONT_EDTE + ''' '
         + '                    and DEPT_CD   = ''' + DEPT_CD + ''' '
         + '                    and LST_MONY  > 0) ';
      Open;
      o_BASEMONY := FieldByName('LST_MONY').AsFloat;
      // 건수가 없는 경우
      if RecordCount = 0 then
         o_BASEMONY := 0;

      try
         Close;
         Sql.Clear;
         SQL.Text := ' INSERT INTO GCRPLCOT  '
            + ' ( ACCT_CD,            '
            + '   HOSPI,              '
            + '   CONTACT_NO,         '
            + '   VENDOR_CD,          '
            + '   SEQNO,              '
            + '   TEXT,               '
            + '   DEPT_CD,            '
            + '   COST_UNT,           '
            + '   CONT_SDTE,          '
            + '   CONT_EDTE,          '
            + '   CONT_MONY,          '
            + '   SUBMIT_CD,          '
            + '   SUBM_SDTE,          '
            + '   SUBM_EDTE,          '
            + '   SUBM_MONY,          '
            + '   BASE_MONY,          '
            + '   JAN_MONY,           '
            + '   FEB_MONY,           '
            + '   MAR_MONY,           '
            + '   APR_MONY,           '
            + '   MAY_MONY,           '
            + '   JUN_MONY,           '
            + '   JUL_MONY,           '
            + '   AUG_MONY,           '
            + '   SEP_MONY,           '
            + '   OCT_MONY,           '
            + '   NOV_MONY,           '
            + '   DEC_MONY,           '
            + '   LST_MONY,           '
            + '   DET_REQ_NO,         '
            + '   REGUSR,             '
            + '   REGDTE              '
            + ' )                     '
            + ' select                '
            + '   rtrim(''' + ACCT_CD + ''') '
            + ' , rtrim(''' + HOSPI + ''') '
            + ' , rtrim(''' + CONTACT_NO + ''') '
            + ' , rtrim(''' + VENDOR_CD + ''') '
            + ' , ISNULL(max(SEQNO), 0) + 1           '
            + ' , rtrim(''' + TEXT + ''') '
            + ' , rtrim(''' + DEPT_CD + ''') '
            + ' , rtrim(''' + COST_UNT + ''') '
            + ' , rtrim(''' + CONT_SDTE + ''') '
            + ' , rtrim(''' + CONT_EDTE + ''') '
            + ' , ' + FloatToStr(CONT_MONY)
            + ' , rtrim(''' + SUBMIT_CD + ''') '
            + ' , rtrim(''' + SUBM_SDTE + ''') '
            + ' , rtrim(''' + SUBM_EDTE + ''') '
            + ' , ' + FloatToStr(SUBM_MONY)
            + ' , ' + FloatToStr(o_BASEMONY)
            + ' , ' + FloatToStr(JAN_MONY)
            + ' , ' + FloatToStr(FEB_MONY)
            + ' , ' + FloatToStr(MAR_MONY)
            + ' , ' + FloatToStr(APR_MONY)
            + ' , ' + FloatToStr(MAY_MONY)
            + ' , ' + FloatToStr(JUN_MONY)
            + ' , ' + FloatToStr(JUL_MONY)
            + ' , ' + FloatToStr(AUG_MONY)
            + ' , ' + FloatToStr(SEP_MONY)
            + ' , ' + FloatToStr(OCT_MONY)
            + ' , ' + FloatToStr(NOV_MONY)
            + ' , ' + FloatToStr(DEC_MONY)
            + ' , ' + FloatToStr(LST_MONY)
            + ' , rtrim(''' + ACCT_CD + ''') + REPLICATE('' '', 6-LEN(''' + ACCT_CD + ''')) + ''' + CONT_SDTE + ''' + ''' + CONT_EDTE + ''' + REPLICATE(''0'', 3-LEN(CONVERT(VARCHAR, ISNULL(MAX(SEQNO),0)+1))) + CONVERT(VARCHAR, ISNULL(MAX(SEQNO), 0) + 1) '
            + ' , rtrim(''' + REG_USR + ''') '
            + ' ,       ''' + gSysDate + ''' '
            + '    from GCRPLCOT                            '
            + '   where HOSPI     = ''' + HOSPI + ''' '
            + '     and ACCT_CD   = ''' + ACCT_CD + ''' '
            + '     and VENDOR_CD = ''' + VENDOR_CD + ''' '
            + '     and CONT_SDTE = ''' + CONT_SDTE + ''' '
            + '     and CONT_EDTE = ''' + CONT_EDTE + ''' '
            + '     and DEPT_CD   = ''' + DEPT_CD + ''' ';
         ExecSql;
      except
         on E: Exception do
         begin
            MessageDlgTimer('비용계정입력시 오류가 발생했습니다...' + #13#10 + '[' + E.Message + ']');
            Exit;
         end;
      end;

      // 결의요구번호= 계정코드 + 계약시작일 + 계약만료일 + 일련번호
      Close;
      Sql.Clear;
      SQL.Text := ' SELECT ACCT_CD + REPLICATE('' '',  6-LEN(ACCT_CD)) + CONT_SDTE + CONT_EDTE + REPLICATE(''0'', 3-LEN(CONVERT(VARCHAR, SEQNO))) + CONVERT(VARCHAR, SEQNO) '
         + '   from GCRPLCOT '
         + '  where HOSPI     = ''' + HOSPI + ''' '
         + '    and ACCT_CD   = ''' + ACCT_CD + ''' '
         + '    and VENDOR_CD = ''' + VENDOR_CD + ''' '
         + '    and CONT_SDTE = ''' + CONT_SDTE + ''' '
         + '    and CONT_EDTE = ''' + CONT_EDTE + ''' '
         + '    and DEPT_CD   = ''' + DEPT_CD + ''' '
         + '    and SEQNO     = (SELECT MAX(SEQNO)      '
         + '                       from GCRPLCOT        '
         + '                      where HOSPI     = ''' + HOSPI + ''' '
         + '                        and ACCT_CD   = ''' + ACCT_CD + ''' '
         + '                        and VENDOR_CD = ''' + VENDOR_CD + ''' '
         + '                        and CONT_SDTE = ''' + CONT_SDTE + ''' '
         + '                        and CONT_EDTE = ''' + CONT_EDTE + ''' '
         + '                        and DEPT_CD   = ''' + DEPT_CD + ''' ) ';
      Open;
      iDET_REQ_NO := Fields[0].AsString;

      // 전표행번호를 딴다.
      Close;
      Sql.Clear;
      SQL.Text := ' select ISNULL(MAX(ROWNO), 0) + 1   '
         + '   from GCPSLPFT                    '
         + '  where REGDTE = ''' + REGDTE + ''' '
         + '    and SLP_CD = ''2''              '
         + '    and SEQNO  = ''' + iSEQNO + ''' ';
      Open;
      iROWNO := Fields[0].AsInteger;

      // 지출전표인 경우
      try
         Close;
         Sql.Clear;
         SQL.Text := ' INSERT INTO GCPSLPFT '
            + ' ( FIS_DTE,           '
            + '   SLP_CD,            '
            + '   SEQNO,             '
            + '   ROWNO,             '
            + '   HOSPI,             '
            + '   REGDTE,            '
            + '   DEPT_CD,           '
            + '   COST_UNT,          '
            + '   FUNDS_KND_CD,      '
            + '   ACCT_CD,           '
            + '   D_MONY,            '
            + '   C_MONY,            '
            + '   DET_REQ_NO,        '
            + '   SLP_ACT_CD,        '
            + '   TITLE,             '
            + '   VENDOR,            '
            + '   BIL_CD,            '
            + '   BIL_NO,            '
            + '   MGTITEM1,          '
            + '   MGTITEM2,          '
            + '   REG_USR,           '
            + '   BNK_CD,            '
            + '   ACCNO,             '
            + '   MGTNO,             '
            + '   EXENM              '
            + ' )                    '
            + ' VALUES               '
            + ' ( rtrim(''' + FIS_DTE + ''') '
            + ' , ''2''                      '
            + ' , rtrim(''' + iSEQNO + ''') '
            + ' , ' + IntToStr(iROWNO)
            + ' , rtrim(''' + HOSPI + ''') '
            + ' , rtrim(''' + REGDTE + ''') '
            + ' , rtrim(''' + DEPT_CD + ''') '
            + ' , rtrim(''' + COST_UNT + ''') '
            + ' , ''1''                      '
            + ' , rtrim(''' + ACCT_CD + ''') '
            + ' , ' + FloatToStr(D_MONY)
            + ' , ' + FloatToStr(C_MONY)
            + ' , rtrim(''' + iDET_REQ_NO + ''') '
            + ' , ''1''                      '
            + ' , rtrim(''' + TEXT + ''') '
            + ' , rtrim(''' + VENDOR_CD + ''') '
            + ' , ''1''                      '
            + ' , rtrim(''' + iSEQNO + ''') '
            + ' , rtrim(''' + VENDOR_CD + ''') '
            + ' , rtrim(''' + ACCT_CD + ''') '
            + ' , rtrim(''' + REG_USR + ''') '
            + ' , rtrim(''' + BNK_CD + ''') '
            + ' , rtrim(''' + ACCNO + ''') '
            + ' , rtrim(''' + MGTNO + ''') '
            + ' , ''GC2''                    '
            + ' )                            ';
         ExecSql;
      except
         on E: Exception do
         begin
            MessageDlgTimer('가전표 : 전표입력시 오류가 발생했습니다...' + #13#10 + '[' + E.Message + ']');
            Exit;
         end;
      end;
   end;

   Result := 1;
end;

// 전표삭제

function gca_p_DEL_GCPSLPFT(HOSPI: string;
   REGDTE: string;
   S_SEQNO: string;
   R_SEQNO: string;
   ROWNO: string;
   ACCT_CD: string;
   VENDOR_CD: string;
   DET_REQ_NO: string;
   DEPT_CD: string;
   sADOQuery: TADOQuery): Integer;
begin
   Result := 0;

   with sADOQuery do
   begin
      try
         Close;
         Sql.Clear;
         SQL.Text := ' DELETE GCPSLPFT                             '
            + '  where FIS_DTE    = ''' + REGDTE + ''' '
            + '    and SEQNO      = ''' + S_SEQNO + ''' '
            + '    and SLP_CD     = ''2''                   '
            + '    and ROWNO      = ' + ROWNO
            + '    and DET_REQ_NO = ''' + DET_REQ_NO + ''' '
            + '    and SLP_ACT_CD = ''1''                   '
            + '    and DEPT_CD    = ''' + DEPT_CD + ''' ';
         ExecSql;
      except
         on E: Exception do
         begin
            MessageDlgTimer('가전표 : 전표삭제시 오류가 발생했습니다...' + #13#10 + '[' + E.Message + ']');
            Exit;
         end;
      end;

      try
         Close;
         Sql.Clear;
         SQL.Text := ' DELETE GCRPLCOT '
            + '  where HOSPI      = ''' + HOSPI + ''' '
            + '    and ACCT_CD    = ''' + ACCT_CD + ''' '
            + '    and VENDOR_CD  = ''' + VENDOR_CD + ''' '
            + '    and SEQNO      = ' + R_SEQNO
            + '    and DET_REQ_NO = ''' + DET_REQ_NO + ''' '
            + '    and DEPT_CD    = ''' + DEPT_CD + ''' ';
         ExecSql;
      except
         on E: Exception do
         begin
            MessageDlgTimer('비용계정 : 비용계정삭제시 오류가 발생했습니다...' + #13#10 + '[' + E.Message + ']');
            Exit;
         end;
      end;
   end;

   Result := 1;
end;

// 전표수정

function gca_p_UPD_GCPSLPFT(DET_REQ_NO: string;
   S_SEQNO: string;
   R_SEQNO: string;
   ROWNO: string;
   HOSPI: string;
   REGDTE: string;
   FIS_DTE: string;
   BNK_CD: string;
   ACCNO: string;
   MGTNO: string;
   CONTACT_NO: string;
   VENDOR_CD: string;
   ACCT_CD: string;
   DEPT_CD: string;
   COST_UNT: string;
   CONT_SDTE: string;
   CONT_EDTE: string;
   CONT_MONY: Double;
   SUBMIT_CD: string;
   SUBM_SDTE: string;
   SUBM_EDTE: string;
   C_MONY: Double;
   D_MONY: Double;
   SUBM_MONY: Double;
   JAN_MONY: Double;
   FEB_MONY: Double;
   MAR_MONY: Double;
   APR_MONY: Double;
   MAY_MONY: Double;
   JUN_MONY: Double;
   JUL_MONY: Double;
   AUG_MONY: Double;
   SEP_MONY: Double;
   OCT_MONY: Double;
   NOV_MONY: Double;
   DEC_MONY: Double;
   LST_MONY: Double;
   BASE_MONY: Double;
   TEXT: string;
   REG_USR: string;
   sADOQuery: TADOQuery): Integer;
begin
   Result := 0;

   with sADOQuery do
   begin
      // 바로전의 납입기간에 해당하는 기말잔액을 기초잔액에 입력해준다.
      Close;
      Sql.Clear;
      SQL.Text := ' SELECT ISNULL(LST_MONY, 0) LST_MONY                       '
         + '   from GCRPLCOT                                           '
         + '  where HOSPI     = ''' + HOSPI + '''               '
         + '    and ACCT_CD   = ''' + ACCT_CD + '''               '
         + '    and VENDOR_CD = ''' + VENDOR_CD + '''               '
         + '    and CONT_SDTE = ''' + CONT_SDTE + '''               '
         + '    and CONT_EDTE = ''' + CONT_EDTE + '''               '
         + '    and DEPT_CD   = ''' + DEPT_CD + '''               '
         + '    and LST_MONY  > 0                                      '
         + '    and SEQNO = (SELECT MAX(SEQNO)                         '
         + '                   from GCRPLCOT                           '
         + '                  where HOSPI     = ''' + HOSPI + ''' '
         + '                    and ACCT_CD   = ''' + ACCT_CD + ''' '
         + '                    and VENDOR_CD = ''' + VENDOR_CD + ''' '
         + '                    and CONT_SDTE = ''' + CONT_SDTE + ''' '
         + '                    and CONT_EDTE = ''' + CONT_EDTE + ''' '
         + '                    and DEPT_CD   = ''' + DEPT_CD + ''' ) ';
      Open;
      o_BASEMONY := FieldByName('LST_MONY').AsFloat;
      if RecordCount = 0 then
         o_BASEMONY := 0;

      // 사업장,계정,계약회사,계약시작일,계약만료일(KEY)이 수정시에도 적용이 되야함.
      try
         Close;
         Sql.Clear;
         SQL.Text := '  UPDATE GCRPLCOT '
            + '     set HOSPI      = rtrim(''' + HOSPI + ''') '
            + '       , ACCT_CD    = rtrim(''' + ACCT_CD + ''') '
            + '       ,	VENDOR_CD  = rtrim(''' + VENDOR_CD + ''') '
            + '       ,	CONT_SDTE  = rtrim(''' + CONT_SDTE + ''') '
            + '       , CONT_EDTE  = rtrim(''' + CONT_EDTE + ''') '
            + '       , SEQNO      = (SELECT ISNULL(MAX(SEQNO),0) + 1                 '
            + '                         from GCRPLCOT                                 '
            + '                        where HOSPI     = rtrim(''' + HOSPI + ''') '
            + '                          and ACCT_CD   = rtrim(''' + ACCT_CD + ''') '
            + '                          and VENDOR_CD = rtrim(''' + VENDOR_CD + ''') '
            + '                          and CONT_SDTE = rtrim(''' + CONT_SDTE + ''') '
            + '                          and CONT_EDTE = rtrim(''' + CONT_EDTE + ''') '
            + '                          and DEPT_CD   = rtrim(''' + DEPT_CD + ''') ) '
            + '       , CONTACT_NO = rtrim(''' + CONTACT_NO + ''') '
            + '       , DEPT_CD    = rtrim(''' + DEPT_CD + ''') '
            + '       , COST_UNT   = rtrim(''' + COST_UNT + ''') '
            + '       , TEXT 	     = rtrim(''' + TEXT + ''') '
            + '       , CONT_MONY  = ' + FloatToStr(CONT_MONY)
            + '       , SUBMIT_CD  = rtrim(''' + SUBMIT_CD + ''') '
            + '       , SUBM_SDTE  = rtrim(''' + SUBM_SDTE + ''') '
            + '       , SUBM_EDTE  = rtrim(''' + SUBM_EDTE + ''') '
            + '       , SUBM_MONY  = ' + FloatToStr(SUBM_MONY)
            + '       , BASE_MONY  = ' + FloatToStr(o_BASEMONY)
            + '       , JAN_MONY   = ' + FloatToStr(JAN_MONY)
            + '       , FEB_MONY   = ' + FloatToStr(FEB_MONY)
            + '       , MAR_MONY   = ' + FloatToStr(MAR_MONY)
            + '       , APR_MONY   = ' + FloatToStr(APR_MONY)
            + '       , MAY_MONY   = ' + FloatToStr(MAY_MONY)
            + '       , JUN_MONY   = ' + FloatToStr(JUN_MONY)
            + '       , JUL_MONY   = ' + FloatToStr(JUL_MONY)
            + '       , AUG_MONY   = ' + FloatToStr(AUG_MONY)
            + '       , SEP_MONY   = ' + FloatToStr(SEP_MONY)
            + '       , OCT_MONY   = ' + FloatToStr(OCT_MONY)
            + '       , NOV_MONY   = ' + FloatToStr(NOV_MONY)
            + '       , DEC_MONY   = ' + FloatToStr(DEC_MONY)
            + '       , LST_MONY   = ' + FloatToStr(LST_MONY)
            + '   where DET_REQ_NO = rtrim(''' + DET_REQ_NO + ''') '
            + '     and SEQNO      = ' + R_SEQNO;
         ExecSql;
      except
         on E: Exception do
         begin
            MessageDlgTimer('비용계정 : 비용계정수정시 오류가 발생했습니다...' + #13#10 + '[' + E.Message + ']');
            Exit;
         end;
      end;

      // 결의요구번호= 계정코드 + 계약시작일 + 계약만료일 + 일련번호
      Close;
      Sql.Clear;
      SQL.Text := ' SELECT ACCT_CD + REPLICATE('' '', 6-LEN(ACCT_CD)) + CONT_SDTE + CONT_EDTE + REPLICATE(''0'',3-LEN(CONVERT(VARCHAR,SEQNO))) + CONVERT(VARCHAR, SEQNO) '
         + '   from GCRPLCOT                                           '
         + '  where HOSPI     = ''' + HOSPI + '''               '
         + '    and ACCT_CD   = ''' + ACCT_CD + '''               '
         + '    and VENDOR_CD = ''' + VENDOR_CD + '''               '
         + '    and CONT_SDTE = ''' + CONT_SDTE + '''               '
         + '    and CONT_EDTE = ''' + CONT_EDTE + '''               '
         + '    and DEPT_CD   = ''' + DEPT_CD + '''               '
         + '    and LST_MONY  > 0                                      '
         + '    and SEQNO = (SELECT MAX(SEQNO)                         '
         + '                   from GCRPLCOT                           '
         + '                  where HOSPI     = ''' + HOSPI + ''' '
         + '                    and ACCT_CD   = ''' + ACCT_CD + ''' '
         + '                    and VENDOR_CD = ''' + VENDOR_CD + ''' '
         + '                    and CONT_SDTE = ''' + CONT_SDTE + ''' '
         + '                    and CONT_EDTE = ''' + CONT_EDTE + ''' '
         + '                    and DEPT_CD   = ''' + DEPT_CD + ''' ) ';
      Open;
      iDET_REQ_NO := Fields[0].AsString;

      try
         Close;
         Sql.Clear;
         SQL.Text := ' UPDATE GCPSLPFT                                       '
            + '    SET FIS_DTE     = rtrim(''' + FIS_DTE + ''' ) '
            + '      , HOSPI       = rtrim(''' + HOSPI + ''' ) '
            + '      , DEPT_CD     = rtrim(''' + DEPT_CD + ''' ) '
            + '      , COST_UNT    = rtrim(''' + COST_UNT + ''' ) '
            + '      , ACCT_CD     = rtrim(''' + ACCT_CD + ''' ) '
            + '      , C_MONY      = ' + FloatToStr(C_MONY)
            + '      , D_MONY      = ' + FloatToStr(D_MONY)
            + '      , TITLE       = rtrim(''' + TEXT + ''' ) '
            + '      , VENDOR      = rtrim(''' + VENDOR_CD + ''' ) '
            + '      , MGTITEM1    = rtrim(''' + VENDOR_CD + ''' ) '
            + '      , MGTITEM2    = rtrim(''' + ACCT_CD + ''' ) '
            + '      , REG_USR     = rtrim(''' + REG_USR + ''' ) '
            + '      , BNK_CD      = rtrim(''' + BNK_CD + ''' ) '
            + '      , ACCNO       = rtrim(''' + ACCNO + ''' ) '
            + '      , MGTNO	     = rtrim(''' + MGTNO + ''' ) '
            + '      , UPDTPS      = rtrim(''' + REG_USR + ''' ) '
            + '      , EXENM       = ''GC2''                          '
            + '  where REGDTE      = rtrim(''' + REGDTE + ''' ) '
            + '    and SLP_CD      = ''2''                            '
            + '    and SEQNO       = rtrim(''' + S_SEQNO + ''' ) '
            + '    and ROWNO       = ' + ROWNO
            + '    and SLP_ACT_CD  = ''1''                            '
            + '    and DET_REQ_NO  = rtrim(''' + DET_REQ_NO + ''' ) '
            + '    and DEPT_CD     = rtrim(''' + DEPT_CD + ''' ) ';
         ExecSql;
      except
         on E: Exception do
         begin
            MessageDlgTimer('가전표 : 전표수정시 오류가 발생했습니다...' + #13#10 + '[' + E.Message + ']');
            Exit;
         end;
      end;
   end;

   Result := 1;
end;

// 차입금미지급이자 및 정산내역을 대체처리한다.

function gca_p_borrGCSLIPFT(FIS_DTE: Variant;
   ACCT_CD: Variant;
   SEQNO: Variant;
   VENDOR_CD: Variant;
   CONT_SDTE: Variant;
   CONT_EDTE: Variant;
   COST_UNT: Variant;
   MONY: Variant;
   TEXT: Variant;
   ID: Variant;
   FIS_MONTH: Variant;
   COUNT: Integer): Integer;
var
   o_C_ACCT_CD: string;                           // 대변계정코드
   o_RPLC_SLPNO: string;                          // 대체전표번호
   o_BIL_NO: string;                              // BIL_NO
   o_HOSPI: string;                               // 사업장
   t_ACCT_CD: string;                             // 임시계정코드
   t_MONY: Double;                                // 마이너스 금액 처리
   i: Integer;
   wADOQuery: TADOQuery;
   wRc, t_Row: Integer;
   t_RPLC_SLPNO: string;
begin
   Result := 0;
   wRc := 0;
   o_C_ACCT_CD := '';
   o_RPLC_SLPNO := '';
   o_BIL_NO := '';
   o_HOSPI := '';
   t_ACCT_CD := '';
   t_MONY := 0.0;

   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;
   wRc := begin_work(wADOQuery);

   // 조회된 건수만큼 입력한다.
   for i := 0 to COUNT - 1 do
   begin
      with wADOQUery do
      begin
         Close;
         Sql.Clear;
         SQL.Text := ' select ISNULL(max(BIL_NO), ''0'')      '
            + '   from GCSLIPFT                        '
            + '   where REGDTE = ''' + FIS_DTE[i] + ''''
            + ' 	  and SLP_CD = ''C''                 ';
         Open;
         o_BIL_NO := Format('%3.3d', [StrToInt(Fields[0].AsString) + 1]);

         // 대체전표번호== 회계일자(8)+전표코드(2)+전표번호(3)
         o_RPLC_SLPNO := FIS_DTE[i] + 'C' + o_BIL_NO;

         // 등록된 입고부서에 해당하는 사업장구분을 가져온다 99.9.15 수정
         Close;
         SQL.Clear;
         SQL.Text := ' SELECT HSP_CLS from CCDEPART where DEPT_CD = ''' + COST_UNT[i] + '''';
         Open;
         o_HOSPI := FieldByName('HSP_CLS').AsString;

         // 상대계정코드 Logic
         Close;
         Sql.Clear;
         SQL.Text := 'select C_ACCT_CD from GCCACCTT where ACCT_CD = ''' + ACCT_CD[i] + '''';
         Open;
         o_C_ACCT_CD := FieldByName('C_ACCT_CD').AsString;

         if (RecordCount = 0) then
         begin
            MessageDlgTimer('상대계정코드가 존재하지 않습니다.');
            wRc := rollback_work(wADOQuery);
            wADOQuery.Destroy;
            Exit;
         end;

         // 납입금액
         t_MONY := StrToFloat(MONY[i]);
         t_Row := (i * 2) + 1;
         t_RPLC_SLPNO := o_RPLC_SLPNO + Format('%4.4d', [t_Row]);

         // 전표에 자기계정으로 입력
         try
            Close;
            Sql.Clear;
            SQL.Text := 'insert into GCSLIPFT '
               + ' ( FIS_DTE,          '
               + '   SLP_CD,           '
               + '   SEQNO,            '
               + '   ROWNO,            '
               + '   HOSPI,            '
               + '   REGDTE,           '
               + '   DEPT_CD,          '
               + '   COST_UNT,         '
               + '   FUNDS_KND_CD,     '
               + '   ACCT_CD,          '
               + '   D_MONY,           '
               + '   C_MONY,           '
               + '   SLP_ACT_CD,       '
               + '   TITLE,            '
               + '   BIL_CD,           '
               + '   BIL_NO,           '
               + '   VENDOR,           '
               + '   MGTITEM1,         '
               + '   MGTITEM2,         '
               + '   RPLC_SLPNO,       '
               + '   REG_USR,          '
               + '   PRO_GUBN          '
               + ' )                   '
               + ' values              '
               + ' ( rtrim(''' + FIS_DTE[i] + ''') '
               + ' , ''C''                           '
               + ' , rtrim(''' + o_BIL_NO + ''') '
               + ' , ' + IntToStr(t_Row)
               + ' , rtrim(''' + o_HOSPI + ''') '
               + ' , rtrim(''' + FIS_DTE[i] + ''') '
               + ' , rtrim(''' + COST_UNT[i] + ''') '
               + ' , rtrim(''' + COST_UNT[i] + ''') '
               + ' , ''1''                           '
               + ' , rtrim(''' + ACCT_CD[i] + ''') '
               + ' , ' + t_MONY
               + ' ,  0                              '
               + ' ,  ''7''                          '
               + ' , rtrim(''' + TEXT[i] + ''') '
               + ' , ''1''                           '
               + ' , rtrim(''' + o_BIL_NO + ''') '
               + ' , rtrim(''' + VENDOR_CD[i] + ''') '
               + ' , rtrim(''' + VENDOR_CD[i] + ''') '
               + ' , rtrim(''' + ACCT_CD[i] + ''') '
               + ' , ''' + t_RPLC_SLPNO + '''  '
               + ' , rtrim(''' + gUserID + ''') '
               + ' , '''')                           ';
            ExecSql;
         except
            on E: Exception do
            begin
               MessageDlgTimer('차입금대체전표 자기계정으로 입력시 오류가 발생했습니다..' + #13#10 + '[' + E.Message + ']');
               wRc := rollback_work(wADOQuery);
               wADOQuery.Destroy;
               Exit;
            end;
         end;

         t_Row := (i * 2) + 2;
         t_RPLC_SLPNO := o_RPLC_SLPNO + Format('%4.4d', [t_Row]);
         // 전표에 상대계정으로 입력
         try
            Close;
            Sql.Clear;
            SQL.Text := 'insert into GCSLIPFT '
               + ' ( FIS_DTE,          '
               + '   SLP_CD,           '
               + '   SEQNO,            '
               + '   ROWNO,            '
               + '   HOSPI,            '
               + '   REGDTE,           '
               + '   DEPT_CD,          '
               + '   COST_UNT,         '
               + '   FUNDS_KND_CD,     '
               + '   ACCT_CD,          '
               + '   D_MONY,           '
               + '   C_MONY,           '
               + '   SLP_ACT_CD,       '
               + '   TITLE,            '
               + '   BIL_CD,           '
               + '   BIL_NO,           '
               + '   VENDOR,           '
               + '   MGTITEM1,         '
               + '   MGTITEM2,         '
               + '   RPLC_SLPNO,       '
               + '   REG_USR,          '
               + '   PRO_GUBN          '
               + ' )                   '
               + ' values              '
               + ' ( rtrim(''' + FIS_DTE[i] + ''') '
               + ' , ''C''                           '
               + ' , rtrim(''' + o_BIL_NO + ''') '
               + ' , ' + IntToStr(t_Row)
               + ' , rtrim(''' + o_HOSPI + ''') '
               + ' , rtrim(''' + FIS_DTE[i] + ''') '
               + ' , rtrim(''' + COST_UNT[i] + ''') '
               + ' , rtrim(''' + COST_UNT[i] + ''') '
               + ' , ''1''                           '
               + ' , rtrim(''' + o_C_ACCT_CD + ''') '
               + ' , ' + t_MONY
               + ' ,  0                              '
               + ' ,  ''7''                          '
               + ' , rtrim(''' + TEXT[i] + ''') '
               + ' , ''1''                           '
               + ' , rtrim(''' + o_BIL_NO + ''') '
               + ' , rtrim(''' + VENDOR_CD[i] + ''') '
               + ' , rtrim(''' + VENDOR_CD[i] + ''') '
               + ' , rtrim(''' + o_C_ACCT_CD + ''') '
               + ' , ''' + t_RPLC_SLPNO + ''''
               + ' , rtrim(''' + gUserID + ''') '
               + ' , '''')                           ';
            ExecSql;
         except
            on E: Exception do
            begin
               MessageDlgTimer('차입금대체전표 상대계정으로 입력시 오류가 발생했습니다..' + #13#10 + '[' + E.Message + ']');
               wRc := rollback_work(wADOQuery);
               wADOQuery.Destroy;
               Exit;
            end;
         end;

         // 차입금대체처리내역에 전표번호와 대체여부를 수정한다.
         try
            Close;
            Sql.Clear;
            SQL.Text := ' update GCBORRPC  '
               + '    set JAN_MARK   = CASE ''' + FIS_MONTH[i] + ''' WHEN ''01'' THEN ''' + o_RPLC_SLPNO + ''' ELSE JAN_MARK END '
               + '      , FEB_MARK   = CASE ''' + FIS_MONTH[i] + ''' WHEN ''02'' THEN ''' + o_RPLC_SLPNO + ''' ELSE FEB_MARK END '
               + '      , MAR_MARK   = CASE ''' + FIS_MONTH[i] + ''' WHEN ''03'' THEN ''' + o_RPLC_SLPNO + ''' ELSE MAR_MARK END '
               + '      , APR_MARK   = CASE ''' + FIS_MONTH[i] + ''' WHEN ''04'' THEN ''' + o_RPLC_SLPNO + ''' ELSE APR_MARK END '
               + '      , MAY_MARK   = CASE ''' + FIS_MONTH[i] + ''' WHEN ''05'' THEN ''' + o_RPLC_SLPNO + ''' ELSE MAY_MARK END '
               + '      , JUN_MARK   = CASE ''' + FIS_MONTH[i] + ''' WHEN ''06'' THEN ''' + o_RPLC_SLPNO + ''' ELSE JUN_MARK END '
               + '      , JUL_MARK   = CASE ''' + FIS_MONTH[i] + ''' WHEN ''07'' THEN ''' + o_RPLC_SLPNO + ''' ELSE JUL_MARK END '
               + '      , AUG_MARK   = CASE ''' + FIS_MONTH[i] + ''' WHEN ''08'' THEN ''' + o_RPLC_SLPNO + ''' ELSE AUG_MARK END '
               + '      , SEP_MARK   = CASE ''' + FIS_MONTH[i] + ''' WHEN ''09'' THEN ''' + o_RPLC_SLPNO + ''' ELSE SEP_MARK END '
               + '      , OCT_MARK   = CASE ''' + FIS_MONTH[i] + ''' WHEN ''10'' THEN ''' + o_RPLC_SLPNO + ''' ELSE OCT_MARK END '
               + '      , NOV_MARK   = CASE ''' + FIS_MONTH[i] + ''' WHEN ''11'' THEN ''' + o_RPLC_SLPNO + ''' ELSE NOV_MARK END '
               + '      , DEC_MARK   = CASE ''' + FIS_MONTH[i] + ''' WHEN ''12'' THEN ''' + o_RPLC_SLPNO + ''' ELSE DEC_MARK END '
               + '  where ACCT_CD    = ''' + ACCT_CD[i] + ''' '
               + '    and SEQNO      = ''' + SEQNO[i] + ''' '
               + '    and VENDOR_CD  = ''' + VENDOR_CD[i] + ''' '
               + '    and CONT_SDTE  = ''' + CONT_SDTE[i] + ''' '
               + '    and CONT_EDTE  = ''' + CONT_EDTE[i] + ''' '
               + '    and DEPT_CD    = ''' + COST_UNT[i] + ''' ';
            ExecSql;
         except
            on E: Exception do
            begin
               MessageDlgTimer('차입금정보 수정시 오류가 발생했습니다..' + #13#10 + '[' + E.Message + ']');
               wRc := rollback_work(wADOQuery);
               wADOQuery.Destroy;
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
