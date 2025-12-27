unit gca_p_80;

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

// 가전표등록
function gca_p_GCPSLPFT(Rows: string;
   US: Variant;
   FIS_DTE: Variant;
   SLP_CD: Variant;
   SEQNO: Variant;
   ROWNO: Variant;
   HOSPI: Variant;
   VALID: Variant;
   OCC_DTE: Variant;
   REGDTE: Variant;
   REG_USR: Variant;
   UPDT_DTE: Variant;
   UPDTPS: Variant;
   DEPT_CD: Variant;
   COST_UNT: Variant;
   FUNDS_KND_CD: Variant;
   ACCT_CD: Variant;
   D_MONY: Variant;
   C_MONY: Variant;
   FUNDS_CD: Variant;
   BUD_AGRE_NO: Variant;
   DET_REQ_NO: Variant;
   RPLC_SLPNO: Variant;
   SLP_ACT_CD: Variant;
   TITLE: Variant;
   VENDOR: Variant;
   BNK_CD: Variant;
   ACCNO: Variant;
   MGTNO: Variant;
   BIL_CD: Variant;
   BIL_NO: Variant;
   CUR_CD: Variant;
   EXC_RAT: Variant;
   SDTE: Variant;
   EDTE: Variant;
   COMMENTS: Variant;
   SVG_TRS_CD: Variant;
   MGTITEM1: Variant;
   MGTITEM2: Variant;
   MGTITEM3: Variant;
   CHECK_NO: Variant;
   EXENM: Variant;
   BUD_SEQNO: Variant;
   GUBUN: Variant;
   GUBUN1: Variant;
   P_VENDOR_CD: Variant;
   ACCEPT_DTE: string;
   var o_SEQNO: Variant): Integer;

// 의료발전회계 대체결의서 등록.
function gca_p_GCMDSLIP(Rows: string;
   US: Variant;
   FIS_DTE: Variant;
   SLP_CD: Variant;
   SEQNO: Variant;
   ROWNO: Variant;
   HOSPI: Variant;
   VALID: Variant;
   OCC_DTE: Variant;
   REGDTE: Variant;
   REG_USR: Variant;
   UPDT_DTE: Variant;
   UPDTPS: Variant;
   DEPT_CD: Variant;
   COST_UNT: Variant;
   FUNDS_KND_CD: Variant;
   ACCT_CD: Variant;
   D_MONY: Variant;
   C_MONY: Variant;
   FUNDS_CD: Variant;
   BUD_AGRE_NO: Variant;
   DET_REQ_NO: Variant;
   RPLC_SLPNO: Variant;
   SLP_ACT_CD: Variant;
   TITLE: Variant;
   VENDOR: Variant;
   BNK_CD: Variant;
   ACCNO: Variant;
   MGTNO: Variant;
   BIL_CD: Variant;
   BIL_NO: Variant;
   CUR_CD: Variant;
   EXC_RAT: Variant;
   SDTE: Variant;
   EDTE: Variant;
   COMMENTS: Variant;
   SVG_TRS_CD: Variant;
   MGTITEM1: Variant;
   MGTITEM2: Variant;
   MGTITEM3: Variant;
   CHECK_NO: Variant;
   EXENM: Variant;
   BUD_SEQNO: Variant;
   GUBUN: Variant;
   GUBUN1: Variant;
   ACCEPT_DTE: string;
   var o_SEQNO: Variant): Integer;

// 물품 명세서 등록시 처리
function gca_t_GCGOODES(Rows: string;
   US: Variant;
   FIS_DTE: Variant;
   SLP_CD: Variant;
   SEQNO: Variant;
   ROWNO: Variant;
   HOSPI: Variant;
   ACCT_CD: Variant;
   DEPT_CD: Variant;
   TITLE: Variant;
   SZ: Variant;
   UNT: Variant;
   QTY: Variant;
   PRICE: Variant;
   AMT: Variant;
   SLP_ACT_CD: Variant;
   COMMEMT: Variant;
   var o_SEQNO: Variant): Integer;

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

// 가전표등록
function insertGCPSLPFT26(): Integer;

// 가전표수정
function updateGCPSLPFT26(): Integer;

// 가전표, 수입내역삭제
function gca_p_delGCSLPWNT(ifis_dte: string;
   ihospi: string;
   islpno: string;
   islp_regdte: string): Integer;

function gca_p_ins_GCAUTOMT(i_fisdate: string): Integer;

implementation

uses GCCMNDMT,
   GCCommon,
   mUtils;

var
   w_hospi: string;
   w_userid: string;
   w_dept_cd: string;
   w_cost_unt: string;
   w_fis_dte: string;
   w_regdte: string;
   w_slpno: string;
   w_state: string;
   w_worktype: string;
   w_gubun: string;
   w_accutype: string;
   w_itemtype: string;
   w_acct_cd: string;
   w_cd_yn: string;
   w_amount: string;
   w_rowno: string;
   w_title: string;
   w_accno: string;
   w_mgtno: string;
   w_slp_act_cd: string;

   // 가전표 등록처리

function gca_p_GCPSLPFT(Rows: string;
   US          : Variant;
   FIS_DTE     : Variant;
   SLP_CD      : Variant;
   SEQNO       : Variant;
   ROWNO       : Variant;
   HOSPI       : Variant;
   VALID       : Variant;
   OCC_DTE     : Variant;
   REGDTE      : Variant;
   REG_USR     : Variant;
   UPDT_DTE    : Variant;
   UPDTPS      : Variant;
   DEPT_CD     : Variant;
   COST_UNT    : Variant;
   FUNDS_KND_CD: Variant;
   ACCT_CD     : Variant;
   D_MONY      : Variant;
   C_MONY      : Variant;
   FUNDS_CD    : Variant;
   BUD_AGRE_NO : Variant;
   DET_REQ_NO  : Variant;
   RPLC_SLPNO  : Variant;
   SLP_ACT_CD  : Variant;
   TITLE       : Variant;
   VENDOR      : Variant;
   BNK_CD      : Variant;
   ACCNO       : Variant;
   MGTNO       : Variant;
   BIL_CD      : Variant;
   BIL_NO      : Variant;
   CUR_CD      : Variant;
   EXC_RAT     : Variant;
   SDTE        : Variant;
   EDTE        : Variant;
   COMMENTS    : Variant;
   SVG_TRS_CD  : Variant;
   MGTITEM1    : Variant;
   MGTITEM2    : Variant;
   MGTITEM3    : Variant;
   CHECK_NO    : Variant;
   EXENM       : Variant;
   BUD_SEQNO   : Variant;
   GUBUN       : Variant;
   GUBUN1      : Variant;
   P_VENDOR_CD : Variant;
   ACCEPT_DTE  : string;
   var o_SEQNO : Variant): Integer;
var
   wADOQuery     : TADOQuery;
   i, wRc        : Integer;
   w_US          : string; // 전표상태
   w_FIS_DTE     : string; // 회계일자
   w_SLP_CD      : string; // 결의구분
   w_BUD_SLP_CD  : string; // 전도금 예산합의처리용 결의구분
   w_SEQNO       : string; // 일련번호
   w_ROWNO       : string; // 행번호
   w_HOSPI       : string; // 사업장
   w_VALID       : string; // 유효여부
   w_OCC_DTE     : string; // 발생일자
   w_REGDTE      : string; // 등록일자
   w_REG_USR     : string; // 등록자
   w_UPDT_DTE    : string; // 수정일자
   w_UPDTPS      : string; // 수 정 자
   w_DEPT_CD     : string; // 작성부서
   w_COST_UNT    : string; // 신청부서
   w_FUNDS_KND_CD: string; // 자금종류
   w_ACCT_CD     : string; // 계정코드
   w_D_MONY      : string; // 차변금액
   w_C_MONY      : string; // 대변금액
   w_FUNDS_CD    : string; // 최초계정
   w_BUD_AGRE_NO : string; // 예산합의번호
   w_DET_REQ_NO  : string; // 결의요구번호
   w_RPLC_SLPNO  : string; // 대체전표번호
   w_SLP_ACT_CD  : string; // 예금처리단계
   w_TITLE       : string; // 품명
   w_VENDOR      : string; // 거래처
   w_BNK_CD      : string; // 금융기관
   w_ACCNO       : string; // 계좌번호
   w_MGTNO       : string; // 관리번호
   w_BIL_CD      : string; // 증빙코드
   w_BIL_NO      : string; // 증빙번호
   w_CUR_CD      : string; // 화폐코드
   w_EXC_RAT     : string; // 환율
   w_SDTE        : string; // 시작일자
   w_EDTE        : string; // 종료일자
   w_COMMENTS    : string; // 적요
   w_SVG_TRS_CD  : string; // 예금처리구분
   w_MGTITEM1    : string; // 관리항목1
   w_MGTITEM2    : string; // 관리항목2
   w_MGTITEM3    : string; // 관리항목3
   w_CHECK_NO    : string; // 수표번호
   w_EXENM       : string; // 등록프로그램
   w_BUD_SEQNO   : string; // 예산구분
   w_GUBUN       : string; // 입력구분
   w_GUBUN1      : string; // 입력구분1
   w_P_VENDOR_CD : String; //거래처원장용 거래처코드
   w_ACCEPT_DTE  : string; // 전도금수령일자
begin
   Result         := 0;
   w_US           := '';
   w_FIS_DTE      := '';
   w_ROWNO        := '';
   w_HOSPI        := '';
   w_VALID        := '';
   w_OCC_DTE      := '';
   w_REGDTE       := '';
   w_REG_USR      := '';
   w_UPDT_DTE     := '';
   w_UPDTPS       := '';
   w_DEPT_CD      := '';
   w_COST_UNT     := '';
   w_FUNDS_KND_CD := '';
   w_ACCT_CD      := '';
   w_D_MONY       := '';
   w_C_MONY       := '';
   w_FUNDS_CD     := '';
   w_BUD_AGRE_NO  := '';
   w_DET_REQ_NO   := '';
   w_RPLC_SLPNO   := '';
   w_SLP_ACT_CD   := '';
   w_TITLE        := '';
   w_VENDOR       := '';
   w_BNK_CD       := '';
   w_ACCNO        := '';
   w_MGTNO        := '';
   w_BIL_CD       := '';
   w_BIL_NO       := '';
   w_CUR_CD       := '';
   w_EXC_RAT      := '';
   w_SDTE         := '';
   w_EDTE         := '';
   w_COMMENTS     := '';
   w_SVG_TRS_CD   := '';
   w_MGTITEM1     := '';
   w_MGTITEM2     := '';
   w_MGTITEM3     := '';
   w_CHECK_NO     := '';
   w_EXENM        := '';
   w_BUD_SEQNO    := '';
   w_GUBUN        := '';
   w_GUBUN1       := '';
   w_P_VENDOR_CD  := '';
   w_ACCEPT_DTE   := '';

   // Temp ADOQuery Create
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;

   // 입력한 전표번호를 work변수에 넘김
   if (SEQNO[0] = NULL) then
      w_SEQNO := ''
   else
      w_SEQNO := SEQNO[0];
   // 입력한 전표구분를; work변수에 넘김
   if (SLP_CD[0] = NULL) then
      w_SLP_CD := ''
   else
      w_SLP_CD := SLP_CD[0];

   w_BUD_SLP_CD := '0';
   for i := 0 to StrToInt(Rows) - 1 do begin
      if SameText(Trim(VarToStr(ACCT_CD[i])), '11291') then begin
         w_BUD_SLP_CD := '9';
         Break;
      end;
   end;

   // 전표번호가 없는 경우 채번하기 위함..
   if ((w_SEQNO = '000') or (w_SEQNO = '')) then begin
      with wADOQuery do begin
         Close;
         Sql.Clear;
         SQL.Text := 'select ISNULL(MAX(SEQNO),''0'') SEQNO '
                   + '  from GCPSLPFT                       '
                   + ' where REGDTE = ''' + gSysDate + '''      '
                   + '   and SLP_CD = ''' + w_SLP_CD + '''      ';
         Open;
         w_SEQNO := Format('%3.3d', [StrToInt(FieldByName('SEQNO').AsString) +
            1]);
         Close;
      end;
   end;

   // BIL_NO가 없는 경우 채번하기 위함..
   // 결의요청서 번호로 사용한다.
   if ((w_BIL_NO = '000') or (w_BIL_NO = '')) then begin
      with wADOQuery do begin

         // 전표번호가 없는 경우 채번하기 위함..
         if ((w_SEQNO = '000') or (w_SEQNO = '')) then begin
            // 일련번호가 1번이면 같은날짜 결의서를 조회해서 최대번호 다음번호를 채번한다.
            Close;
            Sql.Clear;
            SQL.Text := 'select ISNULL(MAX(BIL_NO),''0'') AS BIL_NO '
                      + '  from GCPSLPFT                       '
                      + ' where FIS_DTE = ''' + varTostr(FIS_DTE[0]) + '''      '
                      + '   and SLP_CD = ''' + w_SLP_CD + '''      ';

            Open;

            w_BIL_NO := Format('%3.3d', [StrToInt(FieldByName('BIL_NO').AsString)
               + 1]);

            Close;
         end
         else begin
            Close;
            Sql.Clear;
            SQL.Text := 'BEGIN '
               + ' IF EXISTS (select 1 '
               + '   from GCPSLPFT     '
               + '  where FIS_DTE = ''' + varTostr(FIS_DTE[0]) + '''      '
               + '    and SLP_CD  = ''' + w_SLP_CD + '''      '
               + '    and SEQNO   = ''' + w_SEQNO + '''  )    '
               + ' BEGIN '
               + '    select ISNULL(MAX(BIL_NO),''0'') AS BIL_NO '
               + '      from GCPSLPFT                       '
               + '     where FIS_DTE = ''' + varTostr(FIS_DTE[0]) + '''      '
               + '       and SLP_CD  = ''' + w_SLP_CD + '''      '
               + '       and SEQNO   = ''' + w_SEQNO  + '''      '
               + ' END ELSE BEGIN '
               + '    select CONVERT(INT,ISNULL(MAX(BIL_NO),''1'')) + 1 AS BIL_NO '
               + '      from GCPSLPFT                       '
               + '     where FIS_DTE = ''' + varTostr(FIS_DTE[0]) + '''      '
               + '       and SLP_CD  = ''' + w_SLP_CD + '''       '
               + ' END '
               + 'END ';

            Open;

            w_BIL_NO := Format('%3.3d',
               [StrToInt(FieldByName('BIL_NO').AsString)]);

            Close;
         end;

      end;
   end;

   try
      // Start Transaction...
      wRc := begin_work(wADOQuery);

      with wADOQuery do begin

         // 2020.07.27, 김민우(2020210)...지난 전표를 자꾸 삭제하고...심지어 기억도 못함....Start
         // 불안해하는 문팀장님을 위해 특별히? 삭제 전표 HISTORY 테이블 인서트 되도록 생성....
         IF pos('GC1', Application.ExeName) > 0 Then
         Begin
            Close;
            Sql.Clear;
            SQL.Text := ' INSERT INTO GCPSLPFT_HIS                          '
                      + ' SELECT * , ''' + gUserID + ''', getdate() FROM GCPSLPFT  '
                      + '  where REGDTE = ''' + varTostr(REGDTE[0]) + ''' '
                      + '    and SLP_CD = ''' + w_SLP_CD + ''' '
                      + '    and SEQNO  = ''' + w_SEQNO + '''  ';
            ExecSql;
            Close;
         End;
         // 2020.07.27, 김민우(2020210)...지난 전표를 자꾸 삭제하고...심지어 기억도 못함....End..
         // 불안해하는 문팀장님을 위해 특별히? 삭제 전표 HISTORY 테이블 인서트 되도록 생성....

         // 전표번호를 가지고 전표의 각 행에 대한 처리를 하는 루틴
         for i := 0 to StrToInt(Rows) - 1 do begin
            if (US[i] = NULL) or (US[i] = '') then
               w_US := ''
            else
               w_US := US[i]; // 전표상태

            if (FIS_DTE[i] = NULL) or (FIS_DTE[i] = '') then
               w_FIS_DTE := ''
            else
               w_FIS_DTE := FIS_DTE[i]; // 회계일자

            if (ROWNO[i] = NULL) or (ROWNO[i] = '') then
               w_ROWNO := '0'
            else
               w_ROWNO := ROWNO[i]; // 행번호
            if (HOSPI[i] = NULL) or (HOSPI[i] = '') then
               w_HOSPI := ''
            else
               w_HOSPI := HOSPI[i]; // 사업장
            if (VALID[i] = NULL) or (VALID[i] = '') then
               w_VALID := ''
            else
               w_VALID := VALID[i]; // 유효여부
            if (OCC_DTE[i] = NULL) or (OCC_DTE[i] = '') then
               w_OCC_DTE := ''
            else
               w_OCC_DTE := OCC_DTE[i]; // 발생일자
            if (REGDTE[i] = NULL) or (REGDTE[i] = '') then
               w_REGDTE := ''
            else
               w_REGDTE := REGDTE[i]; // 등록일자
            if (REG_USR[i] = NULL) or (REG_USR[i] = '') then
               w_REG_USR := ''
            else
               w_REG_USR := REG_USR[i]; // 등록자
            if (UPDT_DTE[i] = NULL) or (UPDT_DTE[i] = '') then
               w_UPDT_DTE := ''
            else
               w_UPDT_DTE := UPDT_DTE[i]; // 수정일자
            if (UPDTPS[i] = NULL) or (UPDTPS[i] = '') then
               w_UPDTPS := ''
            else
               w_UPDTPS := UPDTPS[i]; // 수 정 자
            if (DEPT_CD[i] = NULL) or (DEPT_CD[i] = '') then
               w_DEPT_CD := ''
            else
               w_DEPT_CD := DEPT_CD[i]; // 작성부서
            if (COST_UNT[i] = NULL) or (COST_UNT[i] = '') then
               w_COST_UNT := ''
            else
               w_COST_UNT := COST_UNT[i]; // 신청부서
            if (FUNDS_KND_CD[i] = NULL) or (FUNDS_KND_CD[i] = '') then
               w_FUNDS_KND_CD := ''
            else
               w_FUNDS_KND_CD := FUNDS_KND_CD[i]; // 자금종류
            if (ACCT_CD[i] = NULL) or (ACCT_CD[i] = '') then
               w_ACCT_CD := ''
            else
               w_ACCT_CD := ACCT_CD[i]; // 계정코드

            if (P_VENDOR_CD[i] = NULL) or (P_VENDOR_CD[i] = '') then
               w_P_VENDOR_CD := ''
            else
               w_P_VENDOR_CD := P_VENDOR_CD[i]; // 원장용 거래처코드


            if (D_MONY[i] = NULL) or (D_MONY[i] = '') then
               w_D_MONY := '0'
            else
               w_D_MONY := D_MONY[i]; // 차변금액
            if (C_MONY[i] = NULL) or (C_MONY[i] = '') then
               w_C_MONY := '0'
            else
               w_C_MONY := C_MONY[i]; // 대변금액
            if (FUNDS_CD[i] = NULL) or (FUNDS_CD[i] = '') then
               w_FUNDS_CD := ''
            else
               w_FUNDS_CD := FUNDS_CD[i]; // 최초계정
            if (BUD_AGRE_NO[i] = NULL) or (BUD_AGRE_NO[i] = '') then
               w_BUD_AGRE_NO := ''
            else
               w_BUD_AGRE_NO := BUD_AGRE_NO[i]; // 예산합의번호
            if (DET_REQ_NO[i] = NULL) or (DET_REQ_NO[i] = '') then
               w_DET_REQ_NO := ''
            else
               w_DET_REQ_NO := DET_REQ_NO[i]; // 결의요구번호
            if (RPLC_SLPNO[i] = NULL) or (RPLC_SLPNO[i] = '') then
               w_RPLC_SLPNO := ''
            else
               w_RPLC_SLPNO := RPLC_SLPNO[i]; // 대체전표번호
            if (SLP_ACT_CD[i] = NULL) or (SLP_ACT_CD[i] = '') then
               w_SLP_ACT_CD := ''
            else
               w_SLP_ACT_CD := SLP_ACT_CD[i]; // 예금처리단계
            if (TITLE[i] = NULL) or (TITLE[i] = '') then
               w_TITLE := ''
            else
               w_TITLE := TITLE[i]; // 품명
            if (VENDOR[i] = NULL) or (VENDOR[i] = '') then
               w_VENDOR := ''
            else
               w_VENDOR := VENDOR[i]; // 거래처
            if (BNK_CD[i] = NULL) or (BNK_CD[i] = '') then
               w_BNK_CD := ''
            else
               w_BNK_CD := BNK_CD[i]; // 금융기관
            if (ACCNO[i] = NULL) or (ACCNO[i] = '') then
               w_ACCNO := ''
            else
               w_ACCNO := ACCNO[i]; // 계좌번호
            if (MGTNO[i] = NULL) or (MGTNO[i] = '') then
               w_MGTNO := ''
            else
               w_MGTNO := MGTNO[i]; // 관리번호
            if (BIL_CD[i] = NULL) or (BIL_CD[i] = '') then
               w_BIL_CD := ''
            else
               w_BIL_CD := BIL_CD[i]; // 증빙코드

            {
                        if (BIL_NO[i] = NULL) or (BIL_NO[i] = '') then
                           w_BIL_NO := ''
                        else
                           w_BIL_NO := BIL_NO[i];             // 증빙번호
            }

            if (CUR_CD[i] = NULL) or (CUR_CD[i] = '') then
               w_CUR_CD := ''
            else
               w_CUR_CD := CUR_CD[i]; // 화폐코드
            if (EXC_RAT[i] = NULL) or (EXC_RAT[i] = '') then
               w_EXC_RAT := '0'
            else
               w_EXC_RAT := EXC_RAT[i]; // 환율
            if (SDTE[i] = NULL) or (SDTE[i] = '') then
               w_SDTE := ''
            else
               w_SDTE := SDTE[i]; // 시작일자
            if (EDTE[i] = NULL) or (EDTE[i] = '') then
               w_EDTE := ''
            else
               w_EDTE := EDTE[i]; // 종료일자
            if (COMMENTS[i] = NULL) or (COMMENTS[i] = '') then
               w_COMMENTS := ''
            else
               w_COMMENTS := COMMENTS[i]; // 적요
            if (SVG_TRS_CD[i] = NULL) or (SVG_TRS_CD[i] = '') then
               w_SVG_TRS_CD := ''
            else
               w_SVG_TRS_CD := SVG_TRS_CD[i]; // 예금거래구분
            if (MGTITEM1[i] = NULL) or (MGTITEM1[i] = '') then
               w_MGTITEM1 := ''
            else
               w_MGTITEM1 := MGTITEM1[i]; // 관리항목1
            if (MGTITEM2[i] = NULL) or (MGTITEM2[i] = '') then
               w_MGTITEM2 := ''
            else
               w_MGTITEM2 := MGTITEM2[i]; // 관리항목2
            if (MGTITEM3[i] = NULL) or (MGTITEM3[i] = '') then
               w_MGTITEM3 := ''
            else
               w_MGTITEM3 := MGTITEM3[i]; // 관리항목3
            if (CHECK_NO[i] = NULL) or (CHECK_NO[i] = '') then
               w_CHECK_NO := ''
            else
               w_CHECK_NO := CHECK_NO[i]; // 수표번호
            if (EXENM[i] = NULL) or (EXENM[i] = '') then
               w_EXENM := ''
            else
               w_EXENM := EXENM[i]; // 등록프로그램
            if (BUD_SEQNO[i] = NULL) or (BUD_SEQNO[i] = '') then
               w_BUD_SEQNO := '0'
            else
               w_BUD_SEQNO := BUD_SEQNO[i]; // 등록프로그램
            if (GUBUN[i] = NULL) or (GUBUN[i] = '') then
               w_GUBUN := ''
            else
               w_GUBUN := GUBUN[i]; // 입력구분
            if (GUBUN1[i] = NULL) or (GUBUN1[i] = '') then
               w_GUBUN1 := ''
            else
               w_GUBUN1 := GUBUN1[i]; // 입력구분1
            if (ACCEPT_DTE = NULL) or (ACCEPT_DTE = '') then
               w_ACCEPT_DTE := ''
            else
               w_ACCEPT_DTE := ACCEPT_DTE; // 전도금수령일자

            // 삭제
            if (w_US = 'D') then begin
               Close;
               Sql.Clear;
               SQL.Text := ' delete GCPSLPFT '
                        + '  where REGDTE = ''' + w_REGDTE + ''' '
                        + '    and SLP_CD = ''' + w_SLP_CD + ''' '
                        + '    and SEQNO  = ''' + w_SEQNO + '''  '
                        + '    and ROWNO  = ' + w_ROWNO;
               ExecSql;
               Close;
            end
               // 수정
            else if (w_US = 'U') then begin
               Close;
               Sql.Clear;
               SQL.Text := ' update GCPSLPFT  '
                  + '    SET             '
                  + '       HOSPI         = rtrim(''' + w_HOSPI + ''')   '
                  + '     , VALID         = rtrim(''' + w_VALID + ''')   '
                  + '     , FIS_DTE       = rtrim(''' + w_FIS_DTE + ''') '
                  + '     , REG_USR       = rtrim(''' + w_REG_USR + ''') '
                  + '     , UPDT_DTE      = ''' + gSysDate + '''         '
                  + '     , UPDTPS  	    = rtrim(''' + w_UPDTPS + ''')  '
                  + '     , DEPT_CD	      = rtrim(''' + w_DEPT_CD + ''') '
                  + '  	  , COST_UNT      = rtrim(''' + w_COST_UNT + ''')'
                  + '	    , FUNDS_KND_CD	= rtrim(''' + w_FUNDS_KND_CD + ''') '
                  + '	    , ACCT_CD     	= rtrim(''' + w_ACCT_CD + ''') '
                  + '	    , D_MONY        = ' + w_D_MONY
                  + '     , C_MONY 	      = ' + w_C_MONY
                  + '     , FUNDS_CD	    = rtrim(''' + w_FUNDS_CD + ''')    '
                  + '     , BUD_AGRE_NO 	= rtrim(''' + w_BUD_AGRE_NO + ''') '
                  + '     , DET_REQ_NO  	= rtrim(''' + w_DET_REQ_NO + ''')  '
                  + '     , RPLC_SLPNO  	= rtrim(''' + w_RPLC_SLPNO + ''')  '
                  + '  	  , SLP_ACT_CD  	= rtrim(''' + w_SLP_ACT_CD + ''')  '
                  + '	    , TITLE        	= rtrim(''' + w_TITLE + ''')  '
                  + '     , VENDOR		    = rtrim(''' + w_VENDOR + ''') '
                  + '     , BNK_CD		    = rtrim(''' + w_BNK_CD + ''') '
                  + '     , ACCNO		      = rtrim(''' + w_ACCNO + ''')  '
                  + '     , MGTNO		      = rtrim(''' + w_MGTNO + ''')  '
                  + '     , BIL_CD		    = rtrim(''' + w_BIL_CD + ''') '
                  //+ '     , BIL_NO		  = rtrim(''' + w_BIL_NO + ''') '
                  + '     , CUR_CD	  	  = rtrim(''' + w_CUR_CD + ''') '
                  + '     , EXC_RAT	      = ' + w_EXC_RAT
                  + '     , SDTE		      = rtrim(''' + w_SDTE + ''') '
                  + '     , EDTE		      = rtrim(''' + w_EDTE + ''') '
                  + '     , COMMENTS    	= rtrim(''' + w_COMMENTS + ''')   '
                  + '     , SVG_TRS_CD	  = rtrim(''' + w_SVG_TRS_CD + ''') '
                  + '     , MGTITEM1	    = rtrim(''' + w_MGTITEM1 + ''') '
                  + '     , MGTITEM2	    = rtrim(''' + w_MGTITEM2 + ''') '
                  + '     , MGTITEM3	    = rtrim(''' + w_MGTITEM3 + ''') '
                  + '     , CHECK_NO	    = rtrim(''' + w_CHECK_NO + ''') '
                  + '     , EXENM         = rtrim(''' + w_EXENM + ''')    '
                  + '     , BUD_SEQNO     = ' + w_BUD_SEQNO
                  + '     , GUBUN         = rtrim(''' + w_GUBUN + ''')  '
                  + '     , GUBUN1        = rtrim(''' + w_GUBUN1 + ''') '
                  + '     , P_VENDOR_CD   = rtrim(''' + w_P_VENDOR_CD + ''') '
                  + '     , ACCEPT_DTE    = rtrim(''' + w_ACCEPT_DTE + ''')  '
                  + '     , SLP_CD        = rtrim(''' + w_SLP_CD + ''') '
                  + '     , BUD_SLP_CD    = rtrim(''' + w_BUD_SLP_CD + ''') '
                  + ' where REGDTE	      = rtrim(''' + w_REGDTE + ''') '
                  + '   and SLP_CD	      = rtrim(''' + w_SLP_CD + ''') '
                  + '   and SEQNO 	      = rtrim(''' + w_SEQNO + ''')  '
                  + '   and ROWNO         = ' + w_ROWNO;
               ExecSql;
               Close;

               // 지출예정일자가 수정될경우 증빙영수증의 지출결의 요청서 번호도 함께 바꿔준다.
               if I = 1 then begin
                  Sql.Clear;
                  // 등록일자 + 결의서종류 + 순번값은 사업장 구분에 관계없이 유일한 값이므로
                  // 키값을 그냥 UPDATE 한다.
                  SQL.Text := ' update GCATCHDC '
                     + '    SET REQ_NO = RTRIM(''' + w_FIS_DTE + '-' + w_SLP_CD  +  '-' + w_BIL_NO + ''') '
                     + '      , HOSPI  = ' + QuotedStr(w_HOSPI)
                     + '  where REG_NO = RTRIM(''' + w_REGDTE  + '-' + w_SLP_CD  + '-' + w_SEQNO + ''') ';

                  ExecSql;
                  Close;
               end;

            end
               // 입력
            else if (w_US = 'I') then begin
               // 전표행번호를 딴다.
               Close;
               Sql.Clear;
               SQL.Text := ' select (ISNULL(MAX(ROWNO),0) + 1) ROWNO'
                         + '   from GCPSLPFT                   '
                         + '  where REGDTE = CASE ''' + w_REGDTE +
                           ''' WHEN '''' THEN ''' + gSysDate + ''' ELSE ''' + w_REGDTE +
                           ''' END'
                         + '    and SLP_CD = ''' + w_SLP_CD + '''  '
                         + '    and SEQNO  = ''' + w_SEQNO + '''   ';
               Open;
               w_ROWNO := FieldByName('ROWNO').AsString;

               Close;
               Sql.Clear;
               SQL.Text := ' insert into GCPSLPFT    '
                  + ' (    FIS_DTE	          '
                  + '   ,  SLP_CD	            '
                  + '   ,  SEQNO	            '
                  + '   ,  ROWNO	            '
                  + '   ,  HOSPI	            '
                  + '   ,  VALID	            '
                  + '   ,  OCC_DTE	          '
                  + '   ,  REGDTE             '
                  + '   ,  REG_USR	          '
                  + '   ,  UPDT_DTE           '
                  + '   ,  UPDTPS	            '
                  + '   ,  DEPT_CD	          '
                  + '   ,  COST_UNT	          '
                  + '   ,  FUNDS_KND_CD	      '
                  + '   ,  ACCT_CD	          '
                  + '   ,  P_VENDOR_CD        '
                  + '   ,  D_MONY	            '
                  + '   ,  C_MONY	            '
                  + '   ,  FUNDS_CD	          '
                  + '   ,  BUD_AGRE_NO        '
                  + '   ,  DET_REQ_NO         '
                  + '   ,  RPLC_SLPNO         '
                  + '   ,  SLP_ACT_CD         '
                  + '   ,  TITLE              '
                  + '   ,  VENDOR             '
                  + '   ,  BNK_CD             '
                  + '   ,  ACCNO	            '
                  + '   ,  MGTNO	            '
                  + '   ,  BIL_CD	            '
                  + '   ,  BIL_NO	            '
                  + '   ,  CUR_CD	            '
                  + '   ,  EXC_RAT	          '
                  + '   ,  SDTE	              '
                  + '   ,  EDTE	              '
                  + '   ,  COMMENTS           '
                  + '   ,  SVG_TRS_CD         '
                  + '   ,  MGTITEM1           '
                  + '   ,  MGTITEM2           '
                  + '   ,  MGTITEM3           '
                  + '   ,  CHECK_NO           '
                  + '   ,  EXENM              '
                  + '   ,  BUD_SEQNO          '
                  + '   ,  GUBUN              '
                  + '   ,  GUBUN1             '
                  + '   ,  ACCEPT_DTE         '
                  + '   ,  BUD_SLP_CD )       '
                  + ' values                  '
                  + ' (   rtrim(''' + w_FIS_DTE + ''') '                                  
                  + '   , rtrim(''' + w_SLP_CD + ''') '                                   
                  + '   , rtrim(''' + w_SEQNO + ''') '                                    
                  + '   , ' + w_ROWNO                                                     
                  + '   , rtrim(''' + w_HOSPI + ''') '                                    
                  + '   , rtrim(''' + w_VALID + ''') '                                    
                  + '   , ''' + gSysDate + ''''                                           
                  + '   , CASE ''' + w_REGDTE + ''' WHEN '''' THEN ''' + gSysDate         
                  + ''' ELSE ''' + w_REGDTE + ''' END '                                   
                  + '   , rtrim(''' + w_REG_USR + ''') '                                  
                  + '   , rtrim(''' + w_UPDT_DTE + ''') '                                 
                  + '   , rtrim(''' + w_UPDTPS + ''') '                                   
                  + '   , rtrim(''' + w_DEPT_CD + ''') '                                  
                  + '   , rtrim(''' + w_COST_UNT + ''') '                                 
                  + '   , rtrim(''' + w_FUNDS_KND_CD + ''') '
                  + '   , rtrim(''' + w_ACCT_CD + ''') '                                  
                  + '   , rtrim(''' + w_P_VENDOR_CD + ''') '                              
                  + '   , ' + w_D_MONY                                                    
                  + '   , ' + w_C_MONY                                                    
                  + '   , rtrim(''' + w_FUNDS_CD + ''') '                                 
                  + '   , rtrim(''' + w_BUD_AGRE_NO + ''') '                              
                  + '   , rtrim(''' + w_DET_REQ_NO + ''') '                               
                  + '   , rtrim(''' + w_RPLC_SLPNO + ''') '                               
                  + '   , rtrim(''' + w_SLP_ACT_CD + ''') '                               
                  + '   , rtrim(''' + w_TITLE + ''') '                                    
                  + '   , rtrim(''' + w_VENDOR + ''') '                                   
                  + '   , rtrim(''' + w_BNK_CD + ''') '                                   
                  + '   , rtrim(''' + w_ACCNO + ''') '                                    
                  + '   , rtrim(''' + w_MGTNO + ''') '                                    
                  + '   , rtrim(''' + w_BIL_CD + ''') '                                   
                  + '   , rtrim(''' + w_BIL_NO + ''') '                                   
                  + '   , rtrim(''' + w_CUR_CD + ''') '                                   
                  + '   , ' + w_EXC_RAT                                                   
                  + '   , rtrim(''' + w_SDTE + ''') '                                     
                  + '   , rtrim(''' + w_EDTE + ''') '                                     
                  + '   , rtrim(''' + w_COMMENTS + ''') '                                 
                  + '   , rtrim(''' + w_SVG_TRS_CD + ''') '                               
                  + '   , rtrim(''' + w_MGTITEM1 + ''') '                                 
                  + '   , rtrim(''' + w_MGTITEM2 + ''') '                                 
                  + '   , rtrim(''' + w_MGTITEM3 + ''') '                                 
                  + '   , rtrim(''' + w_CHECK_NO + ''') '                                 
                  + '   , rtrim(''' + w_EXENM + ''') '                                    
                  + '   , ' + w_BUD_SEQNO                                                 
                  + '   , rtrim(''' + w_GUBUN + ''') '                                    
                  + '   , rtrim(''' + w_GUBUN1 + ''') '                                   
                  + '   , rtrim(''' + w_ACCEPT_DTE + ''')'                                
                  + '   , rtrim(''' + w_BUD_SLP_CD + '''))';

               ExecSql;
            end;
         end;
      end;
   except
      on E: Exception do begin
         SQLWriter(wADOQuery);
         wRc := rollback_work(wADOQuery);
         wADOQuery.Destroy;
         MessageDlgTimer('전표처리 중 오류가 발생했습니다..' + #13#10 + '[' +
            E.Message + ']');
         Exit;
      end;
   end;

   o_SEQNO[0] := w_SEQNO;
   // Commit Transaction...
   wRc := commit_work(wADOQuery);
   wADOQuery.Destroy;
   Result := 1;
end;

// 의료발전회계 결의서 저장.

function gca_p_GCMDSLIP(Rows: string;
   US: Variant;
   FIS_DTE: Variant;
   SLP_CD: Variant;
   SEQNO: Variant;
   ROWNO: Variant;
   HOSPI: Variant;
   VALID: Variant;
   OCC_DTE: Variant;
   REGDTE: Variant;
   REG_USR: Variant;
   UPDT_DTE: Variant;
   UPDTPS: Variant;
   DEPT_CD: Variant;
   COST_UNT: Variant;
   FUNDS_KND_CD: Variant;
   ACCT_CD: Variant;
   D_MONY: Variant;
   C_MONY: Variant;
   FUNDS_CD: Variant;
   BUD_AGRE_NO: Variant;
   DET_REQ_NO: Variant;
   RPLC_SLPNO: Variant;
   SLP_ACT_CD: Variant;
   TITLE: Variant;
   VENDOR: Variant;
   BNK_CD: Variant;
   ACCNO: Variant;
   MGTNO: Variant;
   BIL_CD: Variant;
   BIL_NO: Variant;
   CUR_CD: Variant;
   EXC_RAT: Variant;
   SDTE: Variant;
   EDTE: Variant;
   COMMENTS: Variant;
   SVG_TRS_CD: Variant;
   MGTITEM1: Variant;
   MGTITEM2: Variant;
   MGTITEM3: Variant;
   CHECK_NO: Variant;
   EXENM: Variant;
   BUD_SEQNO: Variant;
   GUBUN: Variant;
   GUBUN1: Variant;
   ACCEPT_DTE: string;
   var o_SEQNO: Variant): Integer;
var
   wADOQuery: TADOQuery;
   i, wRc: Integer;
   w_US: string; // 전표상태
   w_FIS_DTE: string; // 회계일자
   w_SLP_CD: string; // 결의구분
   w_BUD_SLP_CD: string; // 전도금 예산합의처리용 결의구분
   w_SEQNO: string; // 일련번호
   w_ROWNO: string; // 행번호
   w_HOSPI: string; // 사업장
   w_VALID: string; // 유효여부
   w_OCC_DTE: string; // 발생일자
   w_REGDTE: string; // 등록일자
   w_REG_USR: string; // 등록자
   w_UPDT_DTE: string; // 수정일자
   w_UPDTPS: string; // 수 정 자
   w_DEPT_CD: string; // 작성부서
   w_COST_UNT: string; // 신청부서
   w_FUNDS_KND_CD: string; // 자금종류
   w_ACCT_CD: string; // 계정코드
   w_D_MONY: string; // 차변금액
   w_C_MONY: string; // 대변금액
   w_FUNDS_CD: string; // 최초계정
   w_BUD_AGRE_NO: string; // 예산합의번호
   w_DET_REQ_NO: string; // 결의요구번호
   w_RPLC_SLPNO: string; // 대체전표번호
   w_SLP_ACT_CD: string; // 예금처리단계
   w_TITLE: string; // 품명
   w_VENDOR: string; // 거래처
   w_BNK_CD: string; // 금융기관
   w_ACCNO: string; // 계좌번호
   w_MGTNO: string; // 관리번호
   w_BIL_CD: string; // 증빙코드
   w_BIL_NO: string; // 증빙번호
   w_CUR_CD: string; // 화폐코드
   w_EXC_RAT: string; // 환율
   w_SDTE: string; // 시작일자
   w_EDTE: string; // 종료일자
   w_COMMENTS: string; // 적요
   w_SVG_TRS_CD: string; // 예금처리구분
   w_MGTITEM1: string; // 관리항목1
   w_MGTITEM2: string; // 관리항목2
   w_MGTITEM3: string; // 관리항목3
   w_CHECK_NO: string; // 수표번호
   w_EXENM: string; // 등록프로그램
   w_BUD_SEQNO: string; // 예산구분
   w_GUBUN: string; // 입력구분
   w_GUBUN1: string; // 입력구분1
   w_ACCEPT_DTE: string; // 전도금수령일자
begin
   Result := 0;
   w_US := '';
   w_FIS_DTE := '';
   w_ROWNO := '';
   w_HOSPI := '';
   w_VALID := '';
   w_OCC_DTE := '';
   w_REGDTE := '';
   w_REG_USR := '';
   w_UPDT_DTE := '';
   w_UPDTPS := '';
   w_DEPT_CD := '';
   w_COST_UNT := '';
   w_FUNDS_KND_CD := '';
   w_ACCT_CD := '';
   w_D_MONY := '';
   w_C_MONY := '';
   w_FUNDS_CD := '';
   w_BUD_AGRE_NO := '';
   w_DET_REQ_NO := '';
   w_RPLC_SLPNO := '';
   w_SLP_ACT_CD := '';
   w_TITLE := '';
   w_VENDOR := '';
   w_BNK_CD := '';
   w_ACCNO := '';
   w_MGTNO := '';
   w_BIL_CD := '';
   w_BIL_NO := '';
   w_CUR_CD := '';
   w_EXC_RAT := '';
   w_SDTE := '';
   w_EDTE := '';
   w_COMMENTS := '';
   w_SVG_TRS_CD := '';
   w_MGTITEM1 := '';
   w_MGTITEM2 := '';
   w_MGTITEM3 := '';
   w_CHECK_NO := '';
   w_EXENM := '';
   w_BUD_SEQNO := '';
   w_GUBUN := '';
   w_GUBUN1 := '';
   w_ACCEPT_DTE := '';

   // Temp ADOQuery Create
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;

   // 입력한 전표번호를 work변수에 넘김
   if (SEQNO[0] = NULL) then
      w_SEQNO := ''
   else
      w_SEQNO := SEQNO[0];
   // 입력한 전표구분를; work변수에 넘김
   if (SLP_CD[0] = NULL) then
      w_SLP_CD := ''
   else
      w_SLP_CD := SLP_CD[0];

   w_BUD_SLP_CD := '0';
   for i := 0 to StrToInt(Rows) - 1 do begin
      if SameText(Trim(VarToStr(ACCT_CD[i])), '11291') then begin
         w_BUD_SLP_CD := '9';
         Break;
      end;
   end;

   // 전표번호가 없는 경우 채번하기 위함..
   if ((w_SEQNO = '000') or (w_SEQNO = '')) then begin
      with wADOQuery do begin
         Close;
         Sql.Clear;
         SQL.Text := 'select ISNULL(MAX(SEQNO),''0'') SEQNO '
            + '  from GCMDSLIP                       '
            + ' where REGDTE = ''' + gSysDate + '''      '
            + '   and SLP_CD = ''' + w_SLP_CD + '''      ';
         Open;
         w_SEQNO := Format('%3.3d', [StrToInt(FieldByName('SEQNO').AsString) +
            1]);
         Close;
      end;
   end;

   // BIL_NO가 없는 경우 채번하기 위함..
   // 결의요청서 번호로 사용한다.
   if ((w_BIL_NO = '000') or (w_BIL_NO = '')) then begin
      with wADOQuery do begin

         // 전표번호가 없는 경우 채번하기 위함..
         if ((w_SEQNO = '000') or (w_SEQNO = '')) then begin
            // 일련번호가 1번이면 같은날짜 결의서를 조회해서 최대번호 다음번호를 채번한다.
            Close;
            Sql.Clear;
            SQL.Text := 'selectE ISNULL(MAX(BIL_NO),''0'') AS BIL_NO '
               + '  from GCMDSLIP                       '
               + ' where FIS_DTE = ''' + varTostr(FIS_DTE[0]) + '''      '
               + '   and SLP_CD = ''' + w_SLP_CD + '''      ';

            Open;

            w_BIL_NO := Format('%3.3d', [StrToInt(FieldByName('BIL_NO').AsString)
               + 1]);

            Close;
         end
         else begin
            Close;
            Sql.Clear;
            SQL.Text := 'BEGIN '
               + ' IF EXISTS (select 1 '
               + '   from GCMDSLIP                       '
               + '  where FIS_DTE = ''' + varTostr(FIS_DTE[0]) + '''      '
               + '    and SLP_CD = ''' + w_SLP_CD + '''      '
               + '    and SEQNO = ''' + w_SEQNO + '''  )    '
               + ' BEGIN '
               + '    select ISNULL(MAX(BIL_NO),''0'') AS BIL_NO '
               + '      from GCMDSLIP                       '
               + '     where FIS_DTE = ''' + varTostr(FIS_DTE[0]) + '''      '
               + '       and SLP_CD = ''' + w_SLP_CD + '''      '
               + '       and SEQNO = ''' + w_SEQNO + '''      '
               + ' END ELSE BEGIN '
               + '    select CONVERT(INT,ISNULL(MAX(BIL_NO),''1'')) + 1 AS BIL_NO '
               + '      from GCMDSLIP                       '
               + '     where FIS_DTE = ''' + varTostr(FIS_DTE[0]) + '''      '
               + '       and SLP_CD = ''' + w_SLP_CD + '''      '
               + ' END '
               + 'END ';

            Open;

            w_BIL_NO := Format('%3.3d',
               [StrToInt(FieldByName('BIL_NO').AsString)]);

            Close;
         end;

      end;
   end;

   try
      // Start Transaction...
      wRc := begin_work(wADOQuery);

      with wADOQuery do begin
         // 전표번호를 가지고 전표의 각 행에 대한 처리를 하는 루틴
         for i := 0 to StrToInt(Rows) - 1 do begin
            if (US[i] = NULL) or (US[i] = '') then
               w_US := ''
            else
               w_US := US[i]; // 전표상태

            if (FIS_DTE[i] = NULL) or (FIS_DTE[i] = '') then
               w_FIS_DTE := ''
            else
               w_FIS_DTE := FIS_DTE[i]; // 회계일자

            if (ROWNO[i] = NULL) or (ROWNO[i] = '') then
               w_ROWNO := '0'
            else
               w_ROWNO := ROWNO[i]; // 행번호
            if (HOSPI[i] = NULL) or (HOSPI[i] = '') then
               w_HOSPI := ''
            else
               w_HOSPI := HOSPI[i]; // 사업장
            if (VALID[i] = NULL) or (VALID[i] = '') then
               w_VALID := ''
            else
               w_VALID := VALID[i]; // 유효여부
            if (OCC_DTE[i] = NULL) or (OCC_DTE[i] = '') then
               w_OCC_DTE := ''
            else
               w_OCC_DTE := OCC_DTE[i]; // 발생일자
            if (REGDTE[i] = NULL) or (REGDTE[i] = '') then
               w_REGDTE := ''
            else
               w_REGDTE := REGDTE[i]; // 등록일자
            if (REG_USR[i] = NULL) or (REG_USR[i] = '') then
               w_REG_USR := ''
            else
               w_REG_USR := REG_USR[i]; // 등록자
            if (UPDT_DTE[i] = NULL) or (UPDT_DTE[i] = '') then
               w_UPDT_DTE := ''
            else
               w_UPDT_DTE := UPDT_DTE[i]; // 수정일자
            if (UPDTPS[i] = NULL) or (UPDTPS[i] = '') then
               w_UPDTPS := ''
            else
               w_UPDTPS := UPDTPS[i]; // 수 정 자
            if (DEPT_CD[i] = NULL) or (DEPT_CD[i] = '') then
               w_DEPT_CD := ''
            else
               w_DEPT_CD := DEPT_CD[i]; // 작성부서
            if (COST_UNT[i] = NULL) or (COST_UNT[i] = '') then
               w_COST_UNT := ''
            else
               w_COST_UNT := COST_UNT[i]; // 신청부서
            if (FUNDS_KND_CD[i] = NULL) or (FUNDS_KND_CD[i] = '') then
               w_FUNDS_KND_CD := ''
            else
               w_FUNDS_KND_CD := FUNDS_KND_CD[i]; // 자금종류
            if (ACCT_CD[i] = NULL) or (ACCT_CD[i] = '') then
               w_ACCT_CD := ''
            else
               w_ACCT_CD := ACCT_CD[i]; // 계정코드
            if (D_MONY[i] = NULL) or (D_MONY[i] = '') then
               w_D_MONY := '0'
            else
               w_D_MONY := D_MONY[i]; // 차변금액
            if (C_MONY[i] = NULL) or (C_MONY[i] = '') then
               w_C_MONY := '0'
            else
               w_C_MONY := C_MONY[i]; // 대변금액
            if (FUNDS_CD[i] = NULL) or (FUNDS_CD[i] = '') then
               w_FUNDS_CD := ''
            else
               w_FUNDS_CD := FUNDS_CD[i]; // 최초계정
            if (BUD_AGRE_NO[i] = NULL) or (BUD_AGRE_NO[i] = '') then
               w_BUD_AGRE_NO := ''
            else
               w_BUD_AGRE_NO := BUD_AGRE_NO[i]; // 예산합의번호
            if (DET_REQ_NO[i] = NULL) or (DET_REQ_NO[i] = '') then
               w_DET_REQ_NO := ''
            else
               w_DET_REQ_NO := DET_REQ_NO[i]; // 결의요구번호
            if (RPLC_SLPNO[i] = NULL) or (RPLC_SLPNO[i] = '') then
               w_RPLC_SLPNO := ''
            else
               w_RPLC_SLPNO := RPLC_SLPNO[i]; // 대체전표번호
            if (SLP_ACT_CD[i] = NULL) or (SLP_ACT_CD[i] = '') then
               w_SLP_ACT_CD := ''
            else
               w_SLP_ACT_CD := SLP_ACT_CD[i]; // 예금처리단계
            if (TITLE[i] = NULL) or (TITLE[i] = '') then
               w_TITLE := ''
            else
               w_TITLE := TITLE[i]; // 품명
            if (VENDOR[i] = NULL) or (VENDOR[i] = '') then
               w_VENDOR := ''
            else
               w_VENDOR := VENDOR[i]; // 거래처
            if (BNK_CD[i] = NULL) or (BNK_CD[i] = '') then
               w_BNK_CD := ''
            else
               w_BNK_CD := BNK_CD[i]; // 금융기관
            if (ACCNO[i] = NULL) or (ACCNO[i] = '') then
               w_ACCNO := ''
            else
               w_ACCNO := ACCNO[i]; // 계좌번호
            if (MGTNO[i] = NULL) or (MGTNO[i] = '') then
               w_MGTNO := ''
            else
               w_MGTNO := MGTNO[i]; // 관리번호
            if (BIL_CD[i] = NULL) or (BIL_CD[i] = '') then
               w_BIL_CD := ''
            else
               w_BIL_CD := BIL_CD[i]; // 증빙코드

            {
                        if (BIL_NO[i] = NULL) or (BIL_NO[i] = '') then
                           w_BIL_NO := ''
                        else
                           w_BIL_NO := BIL_NO[i];             // 증빙번호
            }

            if (CUR_CD[i] = NULL) or (CUR_CD[i] = '') then
               w_CUR_CD := ''
            else
               w_CUR_CD := CUR_CD[i]; // 화폐코드
            if (EXC_RAT[i] = NULL) or (EXC_RAT[i] = '') then
               w_EXC_RAT := '0'
            else
               w_EXC_RAT := EXC_RAT[i]; // 환율
            if (SDTE[i] = NULL) or (SDTE[i] = '') then
               w_SDTE := ''
            else
               w_SDTE := SDTE[i]; // 시작일자
            if (EDTE[i] = NULL) or (EDTE[i] = '') then
               w_EDTE := ''
            else
               w_EDTE := EDTE[i]; // 종료일자
            if (COMMENTS[i] = NULL) or (COMMENTS[i] = '') then
               w_COMMENTS := ''
            else
               w_COMMENTS := COMMENTS[i]; // 적요
            if (SVG_TRS_CD[i] = NULL) or (SVG_TRS_CD[i] = '') then
               w_SVG_TRS_CD := ''
            else
               w_SVG_TRS_CD := SVG_TRS_CD[i]; // 예금거래구분
            if (MGTITEM1[i] = NULL) or (MGTITEM1[i] = '') then
               w_MGTITEM1 := ''
            else
               w_MGTITEM1 := MGTITEM1[i]; // 관리항목1
            if (MGTITEM2[i] = NULL) or (MGTITEM2[i] = '') then
               w_MGTITEM2 := ''
            else
               w_MGTITEM2 := MGTITEM2[i]; // 관리항목2
            if (MGTITEM3[i] = NULL) or (MGTITEM3[i] = '') then
               w_MGTITEM3 := ''
            else
               w_MGTITEM3 := MGTITEM3[i]; // 관리항목3
            if (CHECK_NO[i] = NULL) or (CHECK_NO[i] = '') then
               w_CHECK_NO := ''
            else
               w_CHECK_NO := CHECK_NO[i]; // 수표번호
            if (EXENM[i] = NULL) or (EXENM[i] = '') then
               w_EXENM := ''
            else
               w_EXENM := EXENM[i]; // 등록프로그램
            if (BUD_SEQNO[i] = NULL) or (BUD_SEQNO[i] = '') then
               w_BUD_SEQNO := '0'
            else
               w_BUD_SEQNO := BUD_SEQNO[i]; // 등록프로그램
            if (GUBUN[i] = NULL) or (GUBUN[i] = '') then
               w_GUBUN := ''
            else
               w_GUBUN := GUBUN[i]; // 입력구분
            if (GUBUN1[i] = NULL) or (GUBUN1[i] = '') then
               w_GUBUN1 := ''
            else
               w_GUBUN1 := GUBUN1[i]; // 입력구분1
            if (ACCEPT_DTE = NULL) or (ACCEPT_DTE = '') then
               w_ACCEPT_DTE := ''
            else
               w_ACCEPT_DTE := ACCEPT_DTE; // 전도금수령일자

            // 삭제
            if (w_US = 'D') then begin
               Close;
               Sql.Clear;
               SQL.Text := ' delete GCMDSLIP '
                  + '  where REGDTE = ''' + w_REGDTE + ''' '
                  + '    and SLP_CD = ''' + w_SLP_CD + ''' '
                  + '    and SEQNO  = ''' + w_SEQNO + '''  '
                  + '    and ROWNO  = ' + w_ROWNO;
               ExecSql;
               Close;
            end
               // 수정
            else if (w_US = 'U') then begin
               Close;
               Sql.Clear;
               SQL.Text := ' update GCMDSLIP  '
                  + '    SET             '
                  + '       HOSPI         = rtrim(''' + w_HOSPI + ''') '
                  + '     , VALID         = rtrim(''' + w_VALID + ''') '
                  + '     , FIS_DTE       = rtrim(''' + w_FIS_DTE + ''') '
                  + '     , REG_USR       = rtrim(''' + w_REG_USR + ''') '
                  + '     , UPDT_DTE      = ''' + gSysDate + ''''
                  + '     , UPDTPS  	   = rtrim(''' + w_UPDTPS + ''') '
                  + '     , DEPT_CD	      = rtrim(''' + w_DEPT_CD + ''') '
                  + '  	  , COST_UNT      = rtrim(''' + w_COST_UNT + ''') '
                  + '	  , FUNDS_KND_CD	= rtrim(''' + w_FUNDS_KND_CD + ''') '
                  + '	  , ACCT_CD    	= rtrim(''' + w_ACCT_CD + ''') '
                  + '	  , D_MONY        = ' + w_D_MONY
                  + '     , C_MONY 	      = ' + w_C_MONY
                  + '     , FUNDS_CD	   = rtrim(''' + w_FUNDS_CD + ''') '
                  + '     , BUD_AGRE_NO 	= rtrim(''' + w_BUD_AGRE_NO + ''') '
                  + '     , DET_REQ_NO  	= rtrim(''' + w_DET_REQ_NO + ''') '
                  + '     , RPLC_SLPNO  	= rtrim(''' + w_RPLC_SLPNO + ''') '
                  + '  	  , SLP_ACT_CD  	= rtrim(''' + w_SLP_ACT_CD + ''') '
                  + '	  , TITLE        	= rtrim(''' + w_TITLE + ''') '
                  + '     , VENDOR		   = rtrim(''' + w_VENDOR + ''') '
                  + '     , BNK_CD		   = rtrim(''' + w_BNK_CD + ''') '
                  + '     , ACCNO		   = rtrim(''' + w_ACCNO + ''') '
                  + '     , MGTNO		   = rtrim(''' + w_MGTNO + ''') '
                  + '     , BIL_CD		   = rtrim(''' + w_BIL_CD + ''') '
                  + '     , CUR_CD		   = rtrim(''' + w_CUR_CD + ''') '
                  + '     , EXC_RAT	      = ' + w_EXC_RAT
                  + '     , SDTE		      = rtrim(''' + w_SDTE + ''') '
                  + '     , EDTE		      = rtrim(''' + w_EDTE + ''') '
                  + '     , COMMENTS    	= rtrim(''' + w_COMMENTS + ''') '
                  + '     , SVG_TRS_CD	   = rtrim(''' + w_SVG_TRS_CD + ''') '
                  + '     , MGTITEM1	   = rtrim(''' + w_MGTITEM1 + ''') '
                  + '     , MGTITEM2	   = rtrim(''' + w_MGTITEM2 + ''') '
                  + '     , MGTITEM3	   = rtrim(''' + w_MGTITEM3 + ''') '
                  + '     , CHECK_NO	   = rtrim(''' + w_CHECK_NO + ''') '
                  + '     , BUD_SEQNO     = ' + w_BUD_SEQNO
                  + '     , SLP_CD        = rtrim(''' + w_SLP_CD + ''') '
                  + ' where REGDTE	      = rtrim(''' + w_REGDTE + ''') '
                  + '   and SLP_CD	      = rtrim(''' + w_SLP_CD + ''') '
                  + '   and SEQNO 	      = rtrim(''' + w_SEQNO + ''') '
                  + '   and ROWNO         = ' + w_ROWNO;
               ExecSql;
               Close;

            end
               // 입력
            else if (w_US = 'I') then begin
               // 전표행번호를 딴다.
               Close;
               Sql.Clear;
               SQL.Text := ' select (ISNULL(MAX(ROWNO),0) + 1) ROWNO'
                  + '   from GCMDSLIP                   '
                  + '  where REGDTE = CASE ''' + w_REGDTE +
                  ''' WHEN '''' THEN ''' + gSysDate + ''' ELSE ''' + w_REGDTE +
                  ''' END'
                  + '    and SLP_CD = ''' + w_SLP_CD + '''  '
                  + '    and SEQNO  = ''' + w_SEQNO + '''   ';
               Open;
               w_ROWNO := FieldByName('ROWNO').AsString;

               Close;
               Sql.Clear;
               SQL.Text := ' insert into GCMDSLIP    '
                  + ' (    FIS_DTE	          '
                  + '   ,  SLP_CD	            '
                  + '   ,  SEQNO	            '
                  + '   ,  ROWNO	            '
                  + '   ,  HOSPI	            '
                  + '   ,  VALID	            '
                  + '   ,  OCC_DTE	          '
                  + '   ,  REGDTE             '
                  + '   ,  REG_USR	          '
                  + '   ,  UPDT_DTE           '
                  + '   ,  UPDTPS	            '
                  + '   ,  DEPT_CD	          '
                  + '   ,  COST_UNT	          '
                  + '   ,  FUNDS_KND_CD	      '
                  + '   ,  ACCT_CD	          '
                  + '   ,  D_MONY	            '
                  + '   ,  C_MONY	            '
                  + '   ,  FUNDS_CD	          '
                  + '   ,  BUD_AGRE_NO        '
                  + '   ,  DET_REQ_NO         '
                  + '   ,  RPLC_SLPNO         '
                  + '   ,  SLP_ACT_CD         '
                  + '   ,  TITLE              '
                  + '   ,  VENDOR             '
                  + '   ,  BNK_CD             '
                  + '   ,  ACCNO	            '
                  + '   ,  MGTNO	            '
                  + '   ,  BIL_CD	            '
                  + '   ,  BIL_NO	            '
                  + '   ,  CUR_CD	            '
                  + '   ,  EXC_RAT	          '
                  + '   ,  SDTE	              '
                  + '   ,  EDTE	              '
                  + '   ,  COMMENTS           '
                  + '   ,  SVG_TRS_CD         '
                  + '   ,  MGTITEM1           '
                  + '   ,  MGTITEM2           '
                  + '   ,  MGTITEM3           '
                  + '   ,  CHECK_NO           '
                  + '   ,  BUD_SEQNO    )     '
                  + ' values                  '
                  + ' (   rtrim(''' + w_FIS_DTE + ''') '
                  + '   , rtrim(''' + w_SLP_CD + ''') '
                  + '   , rtrim(''' + w_SEQNO + ''') '
                  + '   , ' + w_ROWNO
                  + '   , rtrim(''' + w_HOSPI + ''') '
                  + '   , rtrim(''' + w_VALID + ''') '
                  + '   , ''' + gSysDate + ''''
                  + '   , CASE ''' + w_REGDTE + ''' WHEN '''' THEN ''' + gSysDate
                  + ''' ELSE ''' + w_REGDTE + ''' END '
                  + '   , rtrim(''' + w_REG_USR + ''') '
                  + '   , rtrim(''' + w_UPDT_DTE + ''') '
                  + '   , rtrim(''' + w_UPDTPS + ''') '
                  + '   , rtrim(''' + w_DEPT_CD + ''') '
                  + '   , rtrim(''' + w_COST_UNT + ''') '
                  + '   , rtrim(''' + w_FUNDS_KND_CD + ''') '
                  + '   , rtrim(''' + w_ACCT_CD + ''') '
                  + '   , ' + w_D_MONY
                  + '   , ' + w_C_MONY
                  + '   , rtrim(''' + w_FUNDS_CD + ''') '
                  + '   , rtrim(''' + w_BUD_AGRE_NO + ''') '
                  + '   , rtrim(''' + w_DET_REQ_NO + ''') '
                  + '   , rtrim(''' + w_RPLC_SLPNO + ''') '
                  + '   , rtrim(''' + w_SLP_ACT_CD + ''') '
                  + '   , rtrim(''' + w_TITLE + ''') '
                  + '   , rtrim(''' + w_VENDOR + ''') '
                  + '   , rtrim(''' + w_BNK_CD + ''') '
                  + '   , rtrim(''' + w_ACCNO + ''') '
                  + '   , rtrim(''' + w_MGTNO + ''') '
                  + '   , rtrim(''' + w_BIL_CD + ''') '
                  + '   , rtrim(''' + w_BIL_NO + ''') '
                  + '   , rtrim(''' + w_CUR_CD + ''') '
                  + '   , ' + w_EXC_RAT
                  + '   , rtrim(''' + w_SDTE + ''') '
                  + '   , rtrim(''' + w_EDTE + ''') '
                  + '   , rtrim(''' + w_COMMENTS + ''') '
                  + '   , rtrim(''' + w_SVG_TRS_CD + ''') '
                  + '   , rtrim(''' + w_MGTITEM1 + ''') '
                  + '   , rtrim(''' + w_MGTITEM2 + ''') '
                  + '   , rtrim(''' + w_MGTITEM3 + ''') '
                  + '   , rtrim(''' + w_CHECK_NO + ''') '
                  + '   , ' + w_BUD_SEQNO + '   )';

               ExecSql;
            end;
         end; // for
      end; // with
   except
      on E: Exception do begin
         SQLWriter(wADOQuery);
         wRc := rollback_work(wADOQuery);
         wADOQuery.Destroy;
         MessageDlgTimer('전표처리 중 오류가 발생했습니다..' + #13#10 + '[' +
            E.Message + ']');
         Exit;
      end;
   end; // try

   o_SEQNO[0] := w_SEQNO;
   // Commit Transaction...
   wRc := commit_work(wADOQuery);
   wADOQuery.Destroy;
   Result := 1;
end;

// 물품 명세서 등록시 처리

function gca_t_GCGOODES(Rows: string;
   US: Variant;
   FIS_DTE: Variant;
   SLP_CD: Variant;
   SEQNO: Variant;
   ROWNO: Variant;
   HOSPI: Variant;
   ACCT_CD: Variant;
   DEPT_CD: Variant;
   TITLE: Variant;
   SZ: Variant;
   UNT: Variant;
   QTY: Variant;
   PRICE: Variant;
   AMT: Variant;
   SLP_ACT_CD: Variant;
   COMMEMT: Variant;
   var o_SEQNO: Variant): Integer;
var
   wADOQuery: TADOQuery;
   i, wRc, iRows: Integer;
   w_US: string; // 전표상태
   w_FIS_DTE: string; // 회계일자
   w_SLP_CD: string; // 결의구분
   w_SEQNO: string; // 일련번호
   w_ROWNO: string; // 행번호
   w_HOSPI: string; // 사업장
   w_ACCT_CD: string; // 계정코드
   w_DEPT_CD: string; // 작성부서
   w_TITLE: string; // 품명
   w_SZ: string; // 규격
   w_UNT: string; // 단위
   w_QTY: string; // 수량
   w_PRICE: string; // 단가
   w_AMT: string; // 금액
   w_SLP_ACT_CD: string; // 전표처리단계
   w_COMMEMT: string; // 적요
begin
   Result := 0;

   if (SEQNO[0] = NULL) or (SEQNO[0] = '') then
      w_SEQNO := ''
   else
      w_SEQNO := SEQNO[0];
   if (SLP_CD[0] = NULL) or (SLP_CD[0] = '') then
      w_SLP_CD := ''
   else
      w_SLP_CD := SLP_CD[0];

   // Temp ADOQuery Create
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;
   // Start Transaction...
   wRc := begin_work(wADOQuery);

   with wADOQuery do begin
      // 전표번호를 체크하는 루틴.
      if (w_SEQNO = '000') or (w_SEQNO = '') then begin
         // 신규전표
         Close;
         Sql.Clear;
         Sql.Text := 'select ISNULL(MAX(SEQNO),''000'')    '
            + '  from GCGOODES                      '
            + ' where FIS_DTE = ''' + gSysDate + ''''
            + '   and	SLP_CD  = ''' + w_SLP_CD + '''';
         Open;
         w_SEQNO := Format('%3.3d', [StrToInt(Fields[0].AsString) + 1]);
      end;

      iRows := StrToInt(Rows);

      // 전표번호를 가지고 전표의 각 행에 대한 처리를 하는 루틴
      for i := 0 to (iRows - 1) do begin
         if (US[i] = NULL) or (US[i] = '') then
            w_US := ''
         else
            w_US := US[i]; // 전표상태
         if (FIS_DTE[i] = NULL) or (FIS_DTE[i] = '') then
            w_FIS_DTE := ''
         else
            w_FIS_DTE := FIS_DTE[i]; // 회계일자
         if (ROWNO[i] = NULL) or (ROWNO[i] = '') then
            w_ROWNO := ''
         else
            w_ROWNO := ROWNO[i]; // 행번호
         if (HOSPI[i] = NULL) or (HOSPI[i] = '') then
            w_HOSPI := ''
         else
            w_HOSPI := HOSPI[i]; // 사업장
         if (ACCT_CD[i] = NULL) or (ACCT_CD[i] = '') then
            w_ACCT_CD := ''
         else
            w_ACCT_CD := ACCT_CD[i]; // 계정코드
         if (DEPT_CD[i] = NULL) or (DEPT_CD[i] = '') then
            w_DEPT_CD := ''
         else
            w_DEPT_CD := DEPT_CD[i]; // 작성부서
         if (TITLE[i] = NULL) or (TITLE[i] = '') then
            w_TITLE := ''
         else
            w_TITLE := TITLE[i]; // 품명
         if (SZ[i] = NULL) or (SZ[i] = '') then
            w_SZ := ''
         else
            w_SZ := SZ[i]; // 규격
         if (UNT[i] = NULL) or (UNT[i] = '') then
            w_UNT := ''
         else
            w_UNT := UNT[i]; // 단위
         if (QTY[i] = NULL) or (QTY[i] = '') then
            w_QTY := '0'
         else
            w_QTY := QTY[i]; // 수량
         if (PRICE[i] = NULL) or (PRICE[i] = '') then
            w_PRICE := '0'
         else
            w_PRICE := PRICE[i]; // 단가
         if (AMT[i] = NULL) or (AMT[i] = '') then
            w_AMT := '0'
         else
            w_AMT := AMT[i]; // 금액
         if (SLP_ACT_CD[i] = NULL) or (SLP_ACT_CD[i] = '') then
            w_SLP_ACT_CD := ''
         else
            w_SLP_ACT_CD := SLP_ACT_CD[i]; // 전표처리단계
         if (COMMEMT[i] = NULL) or (COMMEMT[i] = '') then
            w_COMMEMT := ''
         else
            w_COMMEMT := COMMEMT[i]; // 적요

         // 삭제
         if (w_US = 'D') then begin
            // 물품명세서 삭제입니다
            try
               Close;
               Sql.Clear;
               Sql.Text := ' delete GCGOODES                       '
                  + '  where FIS_DTE = ''' + w_FIS_DTE + ''''
                  + '    and SLP_CD  = ''' + w_SLP_CD + ''''
                  + '    and SEQNO   = ''' + w_SEQNO + ''''
                  + '    and ROWNO   = ' + w_ROWNO;
               ExecSql;
            except
               on E: Exception do begin
                  wRc := rollback_work(wADOQuery);
                  wADOQuery.Destroy;
                  MessageDlgTimer('물품명세서 삭제시 오류...' + #13#10 + '[' +
                     E.Message + ']');
                  Exit;
               end;
            end;
         end
         else if (w_US = 'U') then begin
            // 물품명세서 수정입니다.
            try
               Close;
               Sql.Clear;
               Sql.Text := ' update GCGOODES                                    '
                  + '    set HOSPI		  = rtrim(''' + w_HOSPI + ''')'
                  + '  	   , DEPT_CD	  = rtrim(''' + w_DEPT_CD + ''')'
                  + '  	   , ACCT_CD 	  = rtrim(''' + w_ACCT_CD + ''')'
                  + '  	   , QTY     	  = ' + w_QTY
                  + '  	   , PRICE   	  = ' + w_PRICE
                  + '  	   , AMT    	  = ' + w_AMT
                  + '  	   , SZ     	  = rtrim(''' + w_SZ + ''')'
                  + '  	   , UNT    	  = rtrim(''' + w_UNT + ''')'
                  + '  	   , TITLE      = rtrim(''' + w_TITLE + ''')'
                  + '  	   , SLP_ACT_CD = rtrim(''' + w_SLP_ACT_CD + ''')'
                  + '  	   , COMMEMT    = rtrim(''' + w_COMMEMT + ''')'
                  + '  where FIS_DTE	  = ''' + w_FIS_DTE + ''' '
                  + '    and SLP_CD	    = ''' + w_SLP_CD + ''' '
                  + '    and SEQNO 	    = ''' + w_SEQNO + ''' '
                  + '    and ROWNO      = ' + w_ROWNO;
               ExecSql;
            except
               on E: Exception do begin
                  wRc := rollback_work(wADOQuery);
                  wADOQuery.Destroy;
                  MessageDlgTimer('물품명세서 수정시오류 ...' + #13#10 + '[' +
                     E.Message + ']');
                  Exit;
               end;
            end;
         end
         else if (w_US = 'I') then begin
            // 물품명세서 입력
           // 전표행번호를 딴다.
            Close;
            Sql.Clear;
            Sql.Text := ' select ISNULL(MAX(ROWNO), 0) + 1      '
               + '   from GCGOODES                       '
               + '  where FIS_DTE = CASE ''' + w_FIS_DTE + ''' WHEN '''' THEN '''
               + gSysDate + ''' ELSE ''' + w_FIS_DTE + ''' END '
               + '    and SLP_CD  = ''' + w_SLP_CD + ''''
               + '    and SEQNO   = ''' + w_SEQNO + '''';
            Open;
            w_ROWNO := Fields[0].AsString;

            try
               Close;
               Sql.Clear;
               Sql.Text := ' insert into GCGOODES          '
                  + '   (  FIS_DTE                  '
                  + '    , SLP_CD                   '
                  + '    , SEQNO                    '
                  + '    , ROWNO                    '
                  + '    , HOSPI                    '
                  + '    , ACCT_CD                  '
                  + '    , DEPT_CD                  '
                  + '    , QTY                      '
                  + '    , PRICE                    '
                  + '    , AMT                      '
                  + '    , TITLE                    '
                  + '    , SZ                       '
                  + '    , UNT                      '
                  + '    , SLP_ACT_CD               '
                  + '    , COMMEMT                  '
                  + '   )                           '
                  + '  values                       '
                  + '   (  rtrim(''' + w_FIS_DTE + ''') '
                  + '    , rtrim(''' + w_SLP_CD + ''') '
                  + '    , rtrim(''' + w_SEQNO + ''') '
                  + '    , ' + w_ROWNO
                  + '    , rtrim(''' + w_HOSPI + ''') '
                  + '    , rtrim(''' + w_ACCT_CD + ''') '
                  + '    , rtrim(''' + w_DEPT_CD + ''') '
                  + '    , ' + w_QTY
                  + '    , ' + w_PRICE
                  + '    , ' + w_AMT
                  + '    , rtrim(''' + w_TITLE + ''') '
                  + '    , rtrim(''' + w_SZ + ''') '
                  + '    , rtrim(''' + w_UNT + ''') '
                  + '    , rtrim(''' + w_SLP_ACT_CD + ''') '
                  + '    , rtrim(''' + w_COMMEMT + ''') '
                  + '   )                           ';
               ExecSql;
            except
               on E: Exception do begin
                  wRc := rollback_work(wADOQuery);
                  wADOQuery.Destroy;
                  MessageDlgTimer('물품명세서 신규등록시오류 ...' + #13#10 + '['
                     + E.Message + ']');
                  Exit;
               end;
            end;
         end; // end
      end; // for
   end; // with

   o_SEQNO[0] := w_SEQNO;
   // Commit Transaction...
   wRc := commit_work(wADOQuery);
   wADOQuery.Destroy;
   Result := 1;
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
   ilp, iRecCnt, subRtn: Integer;
   wADOQuery: TADOQuery;
   i, wRc, iRows: Integer;
   o_slpno: string;
begin
   ilp := 0;
   iRecCnt := 0;
   subRtn := 0;
   iRecCnt := StrToInt(icnt);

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
   if (iregdte = NULL) or (iregdte = '') then
      w_regdte := ''
   else
      w_regdte := iregdte;
   if (islpno = NULL) or (islpno = '') then
      w_slpno := ''
   else
      w_slpno := islpno;

   // Temp ADOQuery Create
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;
   // Start Transaction...
   wRc := begin_work(wADOQuery);

   with wADOQuery do begin
      if (w_slpno = '') then begin
         // 신규전표번호 채번
         Close;
         Sql.Clear;
         SQL.Text := ' SELECT ISNULL(MAX(SEQNO,0)+1) SEQNO '
            + '   FROM GCPSLPFT                     '
            + '  WHERE REGDTE = ''' + gSysDate + ''' '
            + '    AND SLP_CD = ''1''               ';
         Open;
         w_slpno := ifis_dte + '1' + Format('%3.3d',
            [FieldByName('SEQNO').AsInteger]);
      end;

      try
         Close;
         Sql.Clear;
         SQL.Text := ' UPDATE GCSLPWNT '
            + '    SET SLP_NO   = ''' + w_slpno + ''''
            + '      , REGDTE   = CASE ''' + w_regdte + ''' WHEN '''' THEN ''' +
            gSysDate + ''' ELSE ''' + w_regdte + ''' END '
            + '      , REG_USR  = ''' + w_userid + ''''
            + '  WHERE FIS_DTE  = ''' + w_fis_dte + ''''
            + '    AND HOSPI    = ''' + w_hospi + ''''
            + '    AND WORKTYPE = ''01'' ';
         ExecSql;
      except
         on E: Exception do begin
            wRc := rollback_work(wADOQuery);
            wADOQuery.Destroy;
            MessageDlgTimer('일일의료수입결의 테이블 전표번호,행번호 수정시 오류발생했습니다...'
               + #13#10 + '[' + E.Message + ']');
            Exit;
         end;
      end;

      for ilp := 0 to iRecCnt - 1 do begin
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

         (*-------------------------------------------------------------------------------*/
         /* 카드관련항목(  '31' <= accutype <= '40' )은 개별로 분개처리하지 않는다        */
         /* 따라서 분개대상항목은 accutype가 '31'보다작거나 '40'보다는 큰것들만 해당된다. */
         /*-------------------------------------------------------------------------------*)
         if ((StrToInt(w_accutype) < 31) or (StrToInt(w_accutype) > 40)) then
            begin
            // 신규등록일경우
            if (w_state = 'I') then begin
               // 0이상일경우만
               if (StrToFloat(w_amount) <> 0) then begin
                  subRtn := insertGCPSLPFT26();
                  // 행번호 재설정
                  w_rowno := IntToStr(subRtn);

                  if (subRtn <= 0) then begin
                     wRc := rollback_work(wADOQuery);
                     wADOQuery.Destroy;
                     Exit;
                  end;
               end;
            end
            else if (w_state = 'U') then begin
               subRtn := updateGCPSLPFT26();
               if (subRtn <= 0) then begin
                  wRc := rollback_work(wADOQuery);
                  wADOQuery.Destroy;
                  Exit;
               end;

               if (w_amount = '0') then
                  w_rowno := '';
            end; // 작업상태별 처리
         end; // 분개대상항목에 대한 처리

         Close;
         Sql.Clear;
         SQL.Text := 'SELECT COUNT(1) FROM GCSLPWNT '
            + ' WHERE FIS_DTE  = ''' + w_fis_dte + ''' '
            + '   AND HOSPI    = ''' + w_hospi + ''' '
            + '   AND WORKTYPE = ''' + w_worktype + ''' '
            + '   AND GUBUN    = ''' + w_gubun + ''' '
            + '   AND ACCUTYPE = ''' + w_accutype + ''' '
            + '   AND ITEMTYPE = ''' + w_itemtype + ''' ';
         Open;
         if Fields[0].AsInteger = 0 then begin
            try
               Close;
               Sql.Clear;
               SQL.Text := ' INSERT INTO GCSLPWNT '
                  + ' ( FIS_DTE            '
                  + ' , HOSPI              '
                  + ' , WORKTYPE           '
                  + ' , GUBUN              '
                  + ' , ACCUTYPE           '
                  + ' , ITEMTYPE           '
                  + ' , AMOUNT             '
                  + ' , SLPNO              '
                  + ' , ROWNO              '
                  + ' , REGDTE             '
                  + ' , REG_USR )          '
                  + ' values               '
                  + ' ( rtrim(''' + w_fis_dte + ''') '
                  + ', rtrim(''' + w_hospi + ''') '
                  + ', rtrim(''' + w_worktype + ''') '
                  + ', rtrim(''' + w_gubun + ''') '
                  + ', rtrim(''' + w_accutype + ''') '
                  + ', rtrim(''' + w_itemtype + ''') '
                  + ', ' + w_amount
                  + ', rtrim(''' + w_slpno + ''') '
                  + ', ' + w_rowno
                  + ', CASE ''' + w_regdte + ''' WHEN '''' THEN ''' + gSysDate +
                  ''' ELSE ''' + w_regdte + ''' END '
                  + ', rtrim(''' + w_userid + '''))';
               ExecSql;
            except
               on E: Exception do begin
                  wRc := rollback_work(wADOQuery);
                  wADOQuery.Destroy;
                  MessageDlgTimer('일일의료수입결의 카드수입 직접입력데이터 신규등록시 오류발생했습니다...'
                     + #13#10 + '[' + E.Message + ']');
                  Exit;
               end;
            end;
         end
         else begin
            try
               Close;
               Sql.Clear;
               SQL.Text := 'UPDATE GCSLPWNT '
                  + '   SET SLPNO    = ''' + w_slpno + ''' '
                  + '     , ROWNO    = ' + w_rowno
                  + '     , AMOUNT   = ' + w_amount
                  + '     , REGDTE   = CASE ''' + w_regdte +
                  ''' WHEN ''''  THEN ''' + gSysDate + ''' ELSE ''' + w_regdte +
                  ''' END '
                  + '     , REG_USR  = CASE ''' + w_state +
                  '''  WHEN ''U'' THEN REG_USR ELSE ''' + w_userid +
                  ''' END          '
                  + '     , UPDT_DTE = CASE ''' + w_state +
                  '''  WHEN ''U'' THEN ''' + gSysDate +
                  ''' ELSE ''''             END '
                  + '     , UPDTPS   = CASE ''' + w_state +
                  '''  WHEN ''U'' THEN ''' + w_userid +
                  ''' ELSE UPDTPS           END '
                  + ' WHERE FIS_DTE  = ''' + w_fis_dte + ''' '
                  + '   AND HOSPI    = ''' + w_hospi + ''' '
                  + '   AND WORKTYPE = ''' + w_worktype + ''' '
                  + '   AND GUBUN    = ''' + w_gubun + ''' '
                  + '   AND ACCUTYPE = ''' + w_accutype + ''' '
                  + '   AND ITEMTYPE = ''' + w_itemtype + ''' ';
               ExecSql;
            except
               on E: Exception do begin
                  wRc := rollback_work(wADOQuery);
                  wADOQuery.Destroy;
                  MessageDlgTimer('일일의료수입결의 테이블 전표번호,행번호 수정시 오류발생했습니다...'
                     + #13#10 + '[' + E.Message + ']');
                  Exit;
               end;
            end;
         end;
      end; // for
   end; // with

   // 전표번호 리턴
   o_slpno := w_slpno;

   // Commit Transaction...
   wRc := commit_work(wADOQuery);
   wADOQuery.Destroy;
   Result := 1;
end;

{**************************************************************/
/* sub_function : insertGCPSLPFT26                            */
/* 개요         : 가전표테이블에 신규등록                     */
/* 리턴값       : 정상: 등록 행번호                           */
/*                오류: sql error번호 *(-1)                   */
/**************************************************************}

function insertGCPSLPFT26(): Integer;
var
   iRowNo: Integer;
   Amount: Double;
   sRevCD: string;
   wADOQuery: TADOQuery;
   wRc: Integer;
begin
   Result := 0;

   iRowNo := 0;
   Amount := 0;
   sRevCD := w_cd_yn;
   Amount := StrToFloat(w_amount);

   if (Amount < 0) then begin
      Amount := Amount * (-1);
      if sRevCD = 'C' then
         sRevCD := 'D'
      else
         sRevCD := 'C';
   end;

   // Temp ADOQuery Create
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;

   // 회계처리코드 default = '7'로 설정합니다.
   with wADOQuery do begin
      Close;
      Sql.Clear;
      SQL.Text := ' SELECT ISNULL(MAX(ROWNO), 0) + 1       ROWNO,     '
         + '        ISNULL(MAX(SLP_ACT_CD), ''7'')) SLP_ACT_CD '
         + '   FROM GCPSLPFT '
         + '  WHERE REGDTE = CASE ''' + w_regdte + ''' WHEN '''' THEN ''' +
         gSysDate + ''' ELSE ''' + w_regdte + ''' END '
         + '    AND SLP_CD = SUBSTRING(''' + w_slpno + ''', 9, 1)  '
         + '    AND SEQNO  = SUBSTRING(''' + w_slpno + ''',10, 3)  ';
      Open;
      iRowNo := FieldByName('ROWNO').AsInteger;
      w_slp_act_cd := FieldByName('SLP_ACT_CD').AsString;

      try
         Close;
         Sql.Clear;
         Sql.Text := ' INSERT INTO GCPSLPFT '
            + ' ( FIS_DTE            '
            + ' , SLP_CD             '
            + ' , SEQNO              '
            + ' , ROWNO              '
            + ' , HOSPI              '
            + ' , REGDTE             '
            + ' , REG_USR            '
            + ' , DEPT_CD            '
            + ' , COST_UNT           '
            + ' , FUNDS_KND_CD       '
            + ' , ACCT_CD            '
            + ' , D_MONY             '
            + ' , C_MONY             '
            + ' , FUNDS_CD           '
            + ' , SLP_ACT_CD         '
            + ' , TITLE              '
            + ' , VENDOR             '
            + ' , BNK_CD             '
            + ' , ACCNO              '
            + ' , MGTNO              '
            + ' , BIL_CD             '
            + ' , COMMENTS           '
            + ' , SVG_TRS_CD         '
            + ' , MGTITEM1           '
            + ' , MGTITEM2           '
            + ' , MGTITEM3           '
            + ' , EXENM   )          '
            + '  values              '
            + ' ( rtrim(''' + w_fis_dte + ''')    ' // 지출예정일자
         + ' , ''1''                            ' // 전표구분 -수입전표
         + ' , SUBSTRING(''' + w_slpno + ''',10,3) ' // 전표SEQNO
         + ' , ' + IntToStr(iRowNo) // ROWNO
         + ' , rtrim(''' + w_hospi + ''')     ' // 사업장
         + ' , CASE ''' + w_regdte + ''' WHEN '''' THEN ''' + gSysDate +
            ''' ELSE ''' + w_regdte + ''' END ' // regdte등록일자
         + ' , rtrim(''' + w_userid + ''')     ' // 등록자
         + ' , rtrim(''' + w_dept_cd + ''')     ' // 작성부서
         + ' , rtrim(''' + w_cost_unt + ''')     ' // 신청부서
         + ' , ''1''                            ' // 자금종류-자체자금
         + ' , rtrim(''' + w_acct_cd + ''')     ' // 계정과목
         + ' , CASE ''' + sRevCD + ''' WHEN ''D'' THEN ' + FloatToStr(Amount) +
            ' ELSE NULL END ' // 차변금액
         + ' , CASE ''' + sRevCD + ''' WHEN ''C'' THEN ' + FloatToStr(Amount) +
            ' ELSE NULL END ' // 대변금액
         + ' , rtrim(''' + w_acct_cd + ''')    ' // 최초계정-계정과목
         + ' , rtrim(''' + w_slp_act_cd + ''')   ' // 전표처리단계
         + ' , rtrim(''' + w_title + ''')    ' // 품명
         + ' , CASE ''' + w_hospi + w_itemtype + ''' WHEN ''101'' THEN ''PAC'' '
            // 본원입원(원무과    )
         + '                                   WHEN ''102'' THEN ''PAC'' ' // 본원외래(원무과    )
         + '                                   WHEN ''103'' THEN ''AER'' ' // 본원응급(본원응급실)
         + '                                   WHEN ''201'' THEN ''PAS'' ' // 소아입원(소아행정과)
         + '                                   WHEN ''202'' THEN ''PAS'' ' // 소아외래(소아행정과)
         + '                                   WHEN ''203'' THEN ''PDER''' // 소아응급(소아응급실)
         + '                                   WHEN ''301'' THEN ''DG''  ' // 치과입원(치과행정과)
         + '                                   WHEN ''302'' THEN ''DG''  ' // 치과외래(치과행정과)
         + '                                   WHEN ''303'' THEN ''DG''  ' // 치과응급(치과행정과)
         + '                                  ELSE ''' + w_cost_unt + ''' END'
            // 기타 - 경리과(AC)
         + ' , CASE ''' + w_acct_cd +
            ''' WHEN ''11113'' THEN ''A'' WHEN ''11111'' THEN ''*'' ELSE null END' // 은행코드
         + ' , rtrim(''' + w_accno + ''')    ' // 계좌번호
         + ' , rtrim(''' + w_mgtno + ''')    ' // 관리번호
         + ' , ''2'' ' // 거래처구분(부서)
         + ' , rtrim(''' + w_title + ''')    ' // 적요
         + ' , CASE ''' + w_acct_cd +
            ''' WHEN ''11113'' THEN ''0'' WHEN ''11111'' THEN ''0'' ELSE null END ' // 예금처리코드
         + ' , rtrim(''' + w_mgtno + ''')    ' // 관리항목1
         + ' , null ' // 관리항목2
         + ' , null ' // 관리항목3
         + ' , ''GC1'' ) '; // 등록프로그램(재무회계)
         ExecSql;
      except
         on E: Exception do begin
            wADOQuery.Destroy;
            MessageDlgTimer('계정[ ' + w_acct_cd +
               ' ] 전표등록시 오류발생했습니다...' + #13#10 + '[' + E.Message +
               ']');
            Exit;
         end;
      end;
   end; // with

   wADOQuery.Destroy;
   // 행번호 리턴
   Result := iRowNo;
end;

{**************************************************************/
/* sub_function : updateGCPSLPFT26                            */
/* 개요         : 가전표테이블수정                            */
/* 리턴값       : 정상 :SUCCESS                               */
/*                오류 :sql error번호 *(-1)                   */
/**************************************************************}

function updateGCPSLPFT26(): Integer;
var
   iRowNo: Integer;
   Amount: Double;
   sRevCD: string;
   wRc: Integer;
   wADOQuery: TADOQuery;
begin
   Result := 0;

   iRowNo := 0;
   Amount := 0;
   sRevCD := w_cd_yn;
   Amount := StrToFloat(w_amount);

   if (Amount < 0) then begin
      Amount := Amount * (-1);
      if sRevCD = 'C' then
         sRevCD := 'D'
      else
         sRevCD := 'C';
   end;

   // Temp ADOQuery Create
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;

   with wADOQuery do begin
      // 금액이 0일경우
      if (w_amount = '0') then begin
         try
            Close;
            Sql.Clear;
            SQL.Text := ' DELETE FROM GCPSLPFT '
               + '  WHERE REGDTE = ''' + w_regdte + ''' '
               + '    AND SLP_CD = ''1'' '
               + '    AND SEQNO  = SUBSTRING(''' + w_slpno + ''', 10, 3) '
               + '    AND ROWNO  = ' + w_rowno;
            ExecSql;
         except
            on E: Exception do begin
               wADOQuery.Destroy;
               MessageDlgTimer('계정[ ' + w_acct_cd +
                  ' ] 전표삭제시 오류발생했습니다...' + #13#10 + '[' + E.Message
                     +
                  ']');
               Exit;
            end;
         end;
      end
      else if (w_rowno <> '') then begin
         try
            Close;
            Sql.Clear;
            SQL.Text := ' UPDATE GCPSLPFT '
               + '    SET ACCT_CD    = rtrim(''' + w_acct_cd + ''') ' // 계정과목
            + '      , UPDT_DTE   = rtrim(''' + gSysDate + ''') ' // 수정일자
            + '      , UPDTPS     = rtrim(''' + w_userid + ''') ' // 수정자
            + '      , D_MONY     = CASE ''' + sRevCD + ''' WHEN ''D'' THEN '''
               + FloatToStr(Amount) + ''' ELSE null END ' // 차변금액
            + '      , C_MONY     = CASE ''' + sRevCD + ''' WHEN ''C'' THEN '''
               + FloatToStr(Amount) + ''' ELSE null END ' // 대변금액
            + '      , FUNDS_CD   = rtrim(''' + w_acct_cd + ''') '
               // 최초계정-계정과목
            + '      , BNK_CD     = CASE ''' + w_acct_cd +
               ''' WHEN ''11113'' THEN ''A'' WHEN ''11111'' THEN ''*'' ELSE null END' // 은행코드
            + '      , ACCNO      = rtrim(''' + w_accno + ''') ' // 계좌번호
            + '      , MGTNO      = rtrim(''' + w_mgtno + ''') ' // 관리번호
            + '      , SVG_TRS_CD = CASE ''' + w_acct_cd +
               ''' WHEN ''11113'' THEN ''0'' WHEN ''11111'' THEN ''0'' ELSE SVG_TRS_CD END ' // 예금처리코드
            + '  WHERE REGDTE     = ''' + w_regdte + ''' '
               + '    AND SLP_CD     = ''1'' '
               + '    AND SEQNO      = SUBSTRING(''' + w_slpno + ''', 10, 3) '
               + '    AND ROWNO      = ' + w_rowno;
            ExecSql;
         except
            on E: Exception do begin
               wADOQuery.Destroy;
               MessageDlgTimer('계정[ ' + w_acct_cd +
                  ' ] 전표수정시 오류발생했습니다...' + #13#10 + '[' + E.Message
                     +
                  ']');
               Exit;
            end;
         end;
      end;
   end;

   wADOQuery.Destroy;
   // 행번호 리턴
   Result := 1;
end;

{*------------------------------------------------------------------*/
/* RPC name   : 3. gca_p_delGCSLWNT                                 */
/* Description: 일일의료수입결의를 삭제처리                         */
/*------------------------------------------------------------------*}

function gca_p_delGCSLPWNT(ifis_dte: string;
   ihospi: string;
   islpno: string;
   islp_regdte: string): Integer;
var
   wRc: Integer;
   wADOQuery: TADOQuery;
begin
   Result := 0;

   // Temp ADOQuery Create
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;
   // Start Transaction...
   wRc := begin_work(wADOQuery);

   with wADOQuery do begin
      try
         Close;
         Sql.Clear;
         SQL.Text := ' DELETE FROM GCSLPWNT '
            + '  WHERE FIS_DTE  = ''' + ifis_dte + '''   '
            + '    AND HOSPI LIKE ''' + ihospi + ''' + ''%'' '
            + '    AND WORKTYPE = ''01'' ';
         ExecSql;
      except
         on E: Exception do begin
            wRc := rollback_work(wADOQuery);
            wADOQuery.Destroy;
            MessageDlgTimer('일일의료수입정보 삭제시 오류발생했습니다...' +
               #13#10 + '[' + E.Message + ']');
            Exit;
         end;
      end;

      try
         Close;
         Sql.Clear;
         SQL.Text := ' DELETE FROM GCPSLPFT '
            + '  WHERE REGDTE = ''' + islp_regdte + ''' '
            + '    AND SLP_CD = SUBSTRING(''' + w_slpno + ''',  9, 1) '
            + '    AND SEQNO  = SUBSTRING(''' + w_slpno + ''', 10, 3) ';
         ExecSql;
      except
         on E: Exception do begin
            wRc := rollback_work(wADOQuery);
            wADOQuery.Destroy;
            MessageDlgTimer('가전표 삭제시 오류발생했습니다...' + #13#10 + '[' +
               E.Message + ']');
            Exit;
         end;
      end;
   end;

   wRc := commit_work(wADOQuery);
   Result := 1;
end;

function gca_p_ins_GCAUTOMT(i_fisdate: string): Integer;
var
   wRc: Integer;
   wADOQuery: TADOQuery;
begin
     Result := 0;

     wADOQuery := TADOQuery.Create(Application);
     wADOQuery.Connection := GCCmnDMS.ADOConnection1;

     with wADOQuery do begin
          try
             Close;
             Sql.Clear;
             SQL.Text := 'INSERT INTO GCAUTOMT (FISDATE, PROCESS) '
                       + 'VALUES (''' + i_fisdate + ''', ''Y'') ';

             ExecSql;
          except on E: Exception do begin
                    wADOQuery.Destroy;
                    MessageDlgTimer('자동 수익 발생 여부 저장 실패.' + #13#10 + '[' + E.Message + ']');
                    Result := -1;
                    Exit;
                 end;
          end;
     end;

     Result := 1;
end;

end.

