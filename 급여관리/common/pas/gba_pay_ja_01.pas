{*----------------------------------------------------------------------------*
     MAIN  MODULE - 일반직 급여계산  (gba_pay_ja_01)
     - 급여일 매달 25일
 *----------------------------------------------------------------------------*}

unit gba_pay_ja_01;

interface

uses
    Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, DateUtils,
    Grids, DBGrids, ComCtrls, StdCtrls, Buttons, ExtCtrls, Db, ComObj, ADODB,
    DBClient, DBCtrls, Mask, Clipbrd, Variants, GBDMT;

var
    mListBox: TListBox;

const
   NOR_WORKING_TIME   = 8;
   NOR_WORKING_DAYS   = 30;
// 2010.01.01 변경
//   WORKINGTIMEMONTH   = 209;
   WORKINGTIMEMONTH   = 184;
///////////
   MAX_FAMILY         = 5;
//   월근로기준 시간수 = 209
//   TVAC_BASE_MN = 650000; //* 2008-12-08 2008년도 임단협 설 효도휴가비의 기준금액 = 650,000원    */


function gba_pay_calc01_proc_ja(var oerrmsg: string;
                                    ipay_dt: string;
                                    ipay_cd: string;
                                    ijobtype1_cd: string;
                                    ROW_CNT: Variant;
                                    ITEM_LIST: Variant;
                                    ikita1: string;
                                    ikita2: string;
                                    iid_wk: string;
                                    iListBox: TListBox;
                                    MEMO1: TMEMO = nil): Integer;

function calc_month_pay_01_ja(MEMO1: TMEMO=nil): Integer;
function fn_get_holi_alw_ja(): Integer;  // 휴일근무수당
function fn_get_ot_alw_ja(): Integer;    // 시간외 근무수당
function fn_get_BONBONG_ja(): Integer;   // 본봉 : 기본급 + 직책수당 + 장애인진료수당(?)
function fn_get_tvac_bon1_ja(): Integer; // 명절휴가비
function fn_get_stvac_bon1_ja(): Integer;// 여름휴가비

function fn_get_ilhal_ja(aDays: Integer): Integer;      // 일할 본봉계산
function fn_get_ilhal_su_duty(aDays: Integer): Integer;               // 결근자 수당 계산
function fn_get_ilhal_su_family(aDays: Integer): Integer;             // 결근자 수당 계산
function fn_get_ilhal_su_oth5(aDays: Integer): Integer;               // 결근자 수당 계산
function fn_get_ilhal_su_bns(aDays: Integer): Integer;               // 결근자 수당 계산


function  fn_get_norsal(): Integer;      // 연봉테이블 조회
function  fn_get_family(): Integer;      // 가족수당

procedure calc_pay_in_all_ja();          // 급여지급항목계산

procedure calc_except_WorkDays();
procedure calc_retro_days();

procedure get_guntae_ja();               // 근태와 관련된 수당들

procedure fn_calc_gongje_ja();           // 공제사항 계산
procedure get_gETC_ja();

procedure Proce_calc_kita_ja();

procedure fn_calc_kita_ja();             // 감봉，대기자　급여처리

procedure fn_calc_ilhal1_ja();           // 1개월 미만 입사자 일할계산
procedure fn_calc_ilhal2_ja();           // 인사발령（파견，휴직，정직）에　따른　일할계산
procedure fn_calc_ilhal3_ja();           // 퇴직자 처리 일할계산

function  fn_calc_bonus_ja(): Integer;   // 상여금 계산

function  fn_get_bns_ago_ja(mon: string): Integer;  // 특정 개월전 상여기초액 구하기 (추후 소급계산 처리 완료시 소급파일 읽는 부분 염두에 두어야 함.*

procedure get_sagyi_ja();                // 직급코드로 일반직과 운영기능직을 구분하는 함수

function  fn_InternYn(): String;

function  fn_get_wfare_alw(): Integer;   // 선택적복지 수당(실수령에는 포함되지 않음)

//2014.04.산전후 휴가때문에 추가
function  fn_get_WK_OTH1_ago(mon: string): Integer;

function fn_get_buyang_a_ja(ID, PY_DT : string): String;

function fn_get_buyang_a_ja_bi(ID, PY_DT : string): Integer;



implementation

uses comfunc, pay, mUtils, Math,
   //급여 헤더파일
    GBPYNMMT,   // 급여항목금액
    GBSALBCT,   // 급여기본정보
    GBSPALHT,
    GBMOSALT,   // 월별급여
   //안사 헤더파일
    GAAPOINT;   // 발령정보


function gba_pay_calc01_proc_ja(var oerrmsg: string;
    ipay_dt: string;
    ipay_cd: string;
    ijobtype1_cd: string;
    ROW_CNT: Variant;
    ITEM_LIST: Variant;
    ikita1: string;
    ikita2: string;
    iid_wk: string;
    iListBox: TListBox;
    MEMO1: TMEMO=nil): Integer;
var
  i, count: Integer;
  wRc: Integer;
  fail_sum: Integer;
begin
  Result := 0;
  mListBox := iListBox;
  mListBox.Clear;
  i_CALC_CNT := 0;
  //* 부분계산인지 전체계산인지 건수를 확인하기 위해 초기화 */

   PAY_DT       := ipay_dt;          // 급여일자
   PAY_CD       := ipay_cd;          // 지급코드
   JOBTYPE1_CD  := ijobtype1_cd;     // 급여처리대상
   KITA1        := ikita1;           // 기타처리1
   KITA2        := ikita2;           // 기타처리2
   ID_WK        := iid_wk;           // 작성자

   //* 급여계산에 사용되는 변수를 모두 지운다 */
   clear_all_variables();

   // 급여작업/기준일, 근태기준일을 구한다.
   if (get_last_pay_working_day() = FAILURE) then
   begin
      Result := 99;
      oerrmsg := '급여작업/기준일, 근태기준일 구하기 오류입니다.';
      Exit;
   end;

   count := StrToInt(ROW_CNT);

   if (count > 0) then //*일부 급여계산**/
   begin
     // 개인번호 갯수 만큼 루프를 돌린다 */
     for i := 0 to count - 1 do
     begin
       ID_CALC := ''; //    개인번호 clear      */
       ID_CALC := Copy(ITEM_LIST[i], 1, 7); //작업할 개인번호*/
       if (Memo1 <> Nil) then begin
           Memo1.Lines.Add('=============================');
           Memo1.Lines.Add(Copy(ITEM_LIST[i], 1, 7));
       end;

       {  급여계산 MAIN 모듈                                             *
       *******************************************************************}
       i_CALC_CNT := count;     //부분계산이면 i_CALC_CNT가 0보다 커진다.*/
       fail_sum := calc_month_pay_01_ja(MEMO1);
     end;
   end else //*전체 급여계산**/
   begin
     ID_CALC := ''; //    개인번호 clear      */

     if clear_exist_total_data() = 0 then
         exit;

     fail_sum := calc_month_pay_01_ja(MEMO1);
   end;

   result := g_error;
end;

{*----------------------------------------------------------------------------*
 *    급여계산                                                                *
 *----------------------------------------------------------------------------*}
function calc_month_pay_01_ja(MEMO1: TMEMO=nil): Integer;
const
  PAY_B_DT = '24'; // 급여전일
var
  i_sum, fail_cnt: Integer;
  wADOQuery: TADOQuery;
  sSql: string;
  wRc: Integer;
begin
   Result   := 0;
   i_sum    := 0;
   fail_cnt := 0;

   i_sum := fn_get_workid_G(); // 급여대상자 선정
   if (i_sum = 0) then       // 급여계산 대상자가 없다면  */
   begin
       Exit;
   end;

   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GBDMS.ADOConnection1;
   with wADOQuery do
   begin
       try
           Sql.Clear;
        {*-----------------------------------------------------------------------
            급여기본정보 TABLE을 읽는다.
        -------------------------------------------------------------------------*}
           sSql := 'SELECT  /*+ rule */                                 ' + //
                   '        ID              ,                           ' + //P     개인번호                //
                   '        JOBTYPE_CD      ,                           ' + //      직종코드                //
                   '        NM              ,                           ' + //      성명                    //
                   '        SSN             ,                           ' + //      주민등록번호            //
                   '        JOBTYPE1_CD     ,                           ' + //      직종구분                //
                   '        POSRK_CD        ,                           ' + //      직급코드                //
                   '        NEW_PYSTEP      ,                           ' + //      최신호봉                //
                   '        OLD_PYSTEP      ,                           ' + //      구호봉                  //
                   '        CU_DUTY_CD      ,                           ' + //      현재직책코드            //
                   '        COST_UNT_CD     ,                           ' + //      책임회계단위코드        //
                   '        PYSTEP_DT       ,                           ' + //      현호봉승급기준일자      //
                   '        IN_HOSPI_DT     ,                           ' + //      입사일자                //
                   '        SUBSTRING(IN_HOSPI_DT,1,6) as IN_HOSPI_YM , ' + //      입사년월  YYYYMM   //
                   '        SUBSTRING(IN_HOSPI_DT,1,4) as IN_HOSPI_YY , ' + //      입사년    YYYY     //
                   '        SUBSTRING(IN_HOSPI_DT,5,2) as IN_HOSPI_MM , ' + //      입사월        MM   //
                   '        SUBSTRING(IN_HOSPI_DT,7,2) as IN_HOSPI_DD , ' + //      입사일자        DD //
                   '        ENTR_CLS_CD     ,                           ' + //      발령구분코드            //
                   '        OLD_ID          ,                           ' + //      이전개인번호            //
                   '        RINSU_CP        ,                           ' + //      단체퇴직보험가입회사    //
                   '        RINSU_NO        ,                           ' + //      단체퇴직보험가입번호    //
                   '        RET_PEN_CP      ,                           ' + //      퇴직연금가입회사        //
                   '        RET_PEN_NO      ,                           ' + //      퇴직연금가입번호        //
                   '        PYBON_CLS       ,                           ' + //      급상여처리구분          //
                   '        OTH_CLS         ,                           ' + //      기타처리구분            //
                   '        SPSE            ,                           ' + //      배우자                  //
                   '        DTAX_SPRT       ,                           ' + //      세공제부양가족          //
                   '        SPRT            ,                           ' + //      공제대상가족수(본인포함)2013.09.23             //
                   '        ROLD_SPRT       ,                           ' + //      다자녀자녀수2013.09.23               //
                   '        CRIPPLE         ,                           ' + //      장애자                  //
                   '        F_HUSEH         ,                           ' + //      여자세대주              //
                   '        NO_HOUSE        ,                           ' + //      무주택                  //
                   '        DINCME_D        ,                           ' + //      맞벌이공제구분          //
                   '        SPARE_1         ,                           ' + //      예비1                   //
                   '        SPARE_2         ,                           ' + //      예비2                   //
                   '        DUTY_ALWCD      ,                           ' + //      직책수당코드            //
                   '        TECH_ALWCD      ,                           ' + //      기술수당코드            //
                   '        JD_ALWCD        ,                           ' + //      전담수당코드            // 2008-01-14
                   '        MNTR_ALWCD      ,                           ' + //      출납수당코드            //
                   '        SPEC_ALWCD      ,                           ' + //      별정수당코드            //
                   '        SP_C_ALWCD      ,                           ' + //      별정직책수당코드        //
                   '        SP_P_ALWCD      ,                           ' + //      별정업무보조수당코드    //
                   '        SP_E_ALWCD      ,                           ' + //      별정전문직수당코드      //
                   '        AUDT_ALWCD      ,                           ' + //      감사수당코드            //
                   '        SEC_ALWCD       ,                           ' + //      비서수당코드            //
                   '        LDR_ALWCD       ,                           ' + //      반장수당코드            //
                   '        FXMN_ALWCD      ,                           ' + //      정액수당코드            //
                   '        DNGR_ALWCD      ,                           ' + //      위험수당코드            //
                   '        DWOO_ALWCD      ,                           ' + //      대우수당코드            //
                   '        PRMT_ALWCD      ,                           ' + //      업무보조비코드          //
                   '        OTH1_ALWCD      ,                           ' + //      기타수당코드1           //
                   '        OTH2_ALWCD      ,                           ' + //      기타수당코드2           //
                   '        OTH3_ALWCD      ,                           ' + //      기타수당코드3           //
                   '        OTH4_ALWCD      ,                           ' + //      기타수당코드4           //
                   '        OTH5_ALWCD      ,                           ' + //      기타수당코드5           //
                   '        BBNS_ALW        ,                           ' + //      상여수당                //
                   '        SDAY_ALWCD      ,                           ' + //      장애인의날 행사지원수당 //
                   '        UNFEE_DEDCD     ,                           ' + //      노조회비코드            //
                   '        DON_DEDCD       ,                           ' + //      기숙사비코드            //
                   '        LFUND_DEDCD     ,                           ' + //      장기발전기금코드        //
                   '        ASCN_DEDCD      ,                           ' + //      협회비코드              //
                   '        HAMSU_DEDCD     ,                           ' + //      함수회비코드            //
                   '        PARKI_DEDCD     ,                           ' + //      주차요금코드            //
                   '        BNKLN_DEDCD     ,                           ' + //      은행대출금코드          //
                   '        TENI_DEDCD      ,                           ' + //      테니스회비코드          //
                   '        DOCT_DEDCD      ,                           ' + //      의국회비코드            //
                   '        IMMI_DEDCD      ,                           ' + //      내과임상공제코드        //
                   '        OTH1_DEDCD      ,                           ' + //      기타공제코드1           //
                   '        OTH2_DEDCD      ,                           ' + //      기타공제코드2           //
                   '        OTH3_DEDCD      ,                           ' + //      기타공제코드3           //
                   '        OTH4_DEDCD      ,                           ' + //      기타공제코드4           //
                   '        OTH5_DEDCD      ,                           ' + //      기타공제코드5           //
                   '        MIDDLE_CLS      ,                           ' + //      중학학자금구분          //
                   '        HIGH_CLS        ,                           ' + //      고교학자금구분          //
                   '        UNIV_FEE        ,                           ' + //      대학학자금              //
                   '        WK_ABS_CLS      ,                           ' + //      근태예비(의료보험등급)                //
                   '        RTRIM(LTRIM(WK_CUT_CLS)) as WK_CUT_CLS,     ' + //      근태감봉구분            //
                   '        WK_CUT_FDT      ,                           ' + //      근태감봉시작일자        //
                   '        WK_CUT_TDT      ,                           ' + //      근태감봉종료일자        //
                   '        RTRIM(LTRIM(WK_SIC_CLS)) as WK_SIC_CLS,     ' + //      근태병가구분            //
                   '        WK_SIC_FDT      ,                           ' + //      근태병가시작일자        //
                   '        WK_SIC_TDT      ,                           ' + //      근태병가종료일자        //
                   '        RTRIM(LTRIM(WK_SUS_CLS)) as WK_SUS_CLS,     ' + //      근태휴직구분            //
                   '        WK_SUS_FDT      ,                           ' + //      근태휴직시작일자        //
                   '        WK_SUS_TDT      ,                           ' + //      근태휴직종료일자        //
                   '        RTRIM(LTRIM(WK_EDU_CLS)) as WK_EDU_CLS,     ' + //      근태연수구분            //
                   '        WK_EDU_FDT      ,                           ' + //      근태연수시작일자        //
                   '        WK_EDU_TDT      ,                           ' + //      근태연수종료일자        //
                   '        RTRIM(LTRIM(WK_PA_CLS)) as WK_PA_CLS,       ' + //      근태파견구분            //
                   '        WK_PA_FDT       ,                           ' + //      근태파견시작일자        //
                   '        WK_PA_TDT       ,                           ' + //      근태파견종료일자        //
                   '        PA_PL_CLS       ,                           ' + //      파견지구분              //
                   '        RTRIM(LTRIM(WK_SSP_CLS)) as WK_SSP_CLS,     ' + //      근태정직구분            //
                   '        WK_SSP_FDT      ,                           ' + //      근태정직시작일자        //
                   '        WK_SSP_TDT      ,                           ' + //      근태정직종료일자        //
                   '        WK_OTH1         ,                           ' + //      근태기타근태코드1       //
                   '        WK_OTH1_FDT     ,                           ' + //      근태기타1시작일자       //
                   '        WK_OTH1_TDT     ,                           ' + //      근태기타1종료일자       //
                   '        WK_OTH2         ,                           ' + //      근태기타근태코드2       //
                   '        WK_OTH3         ,                           ' + //      근태기타근태코드3       //
                   '        OT_HOL_WK       ,                           ' + //      특근휴근일수            //
                   '        OT_HOL_TM       ,                           ' + //      특근휴근근무시간        //
                   '        OT_OVR_TM       ,                           ' + //      특근시간외근무시간      //
                   '        OT_NGT_TM       ,                           ' + //      특근야간근무시간        //
                   '        OT_NORMAL       ,                           ' + //      특근통상야근            //
                   '        OT_PTM_WTM      ,                           ' + //      특근시간제근무시간      //
                   '        OT_PTM_OTM      ,                           ' + //      특근시간제시간외시간    //
                   '        OT_TM1          ,                           ' + //      특근명절근무시간        //
                   '        OT_TM2          ,                           ' + //      특근시간제주휴일시간    //
                   '        OT_TM3          ,                           ' + //      특근기타시간3           //
                   '        OT_TM4          ,                           ' + //      특근기타시간4           //
                   '        ABS_DAYS        ,                           ' + //      결근일수                //
                   '        UNPAY_DAYS      ,                           ' + //      무급휴가일수            //
                   '        RETRO_DAYS      ,                           ' + //      무급휴가일수            //
                   '        D_LAZY_DAYS     ,                           ' + //      무급휴가일수            //
                   '        OTH_PY1         ,                           ' + //      기타지급1               //
                   '        OTH_PY2         ,                           ' + //      기타지급2               //
                   '        TEEN_FEE        ,                           ' + //      중고학자금              //
                   '        TEACH_NO        ,                           ' + //      교원공제번호            //
                   '        TEACH_NUM       ,                           ' + //      교원공제구좌수          //
                   '        TEACH_MN        ,                           ' + //      교원공제금              //
                   '        TEACH_LND       ,                           ' + //      교원공제대출금          //
                   '        NPEN_MONY       ,                           ' + //      국민연금                //
                   '        NPEN_GRCD       ,                           ' + //      국민연금등급코드        //
                   '        NPEN_DCSN       ,                           ' + //      국민연금결정액          //
                   '        OTH_D_MN1       ,                           ' + //      기타공제금액1           //
                   '        OTH_D_MN2       ,                           ' + //      기타공제금액2           //
                   '        DEPOSIT         ,                           ' + //      정산예치금              //
                   '        CAREINS_NO      ,                           ' + //      의료보험증번호          //
                   '        PY_BNK_CD1      ,                           ' + //      지급은행코드1           //
                   '        PY_BOOK_1       ,                           ' + //      급여이체통장번호1       //
                   '        PY_BNK_CD2      ,                           ' + //      지급은행코드2           //
                   '        PY_BOOK_2       ,                           ' + //      급여이체통장번호2       //
                   '        B_RATE          ,                           ' + //      상여지급율              //
                   '        RET_M_NY        ,                           ' + //      퇴직금중간정산일자      //
                   '        RET_DT          ,                           ' + //      퇴직일자                //
                   '        HAMSU_DED       ,                           ' + //      함춘회비                //
                   '        WOBO_MN         ,                           ' + //      퇴직일자                //
                   '        isnull(EXEMPT,0) EXEMPT                     ' + //2019.07.11 급여마스터에 비과세 항목 추가
                   '  FROM  GBSALBCT                                    ' + //
                   ' WHERE  JOBTYPE1_CD = ''' + JOBTYPE1_CD + '''       ' +
                   '   AND  ID  =  ISNULL(LTRIM(RTRIM( '''    + ID_CALC + ''')), ID ) ' + //
                   '   AND  ISNULL( LTRIM(RTRIM(RET_DT)), ''' + PAY_DT  + ''' ) > '''   + Copy(FWORK_DT, 1, 6) + PAY_B_DT + ''' ' + //
                   '   AND  IN_HOSPI_DT < ''' + PAY_DT + '''   ' + //
                   '   AND  LEN(ID) = 7                        ' + //
                   ' ORDER BY ID                               ';
           Sql.Add(sSql);
           Open;
       except
           on E: Exception do
           begin
               wADOQuery.Destroy;
               ShowMessage('cursor PAYMAS error' + #13#10 + '[' + E.Message + ']');
               Exit;
           end;
       end;
       First;
       while not Eof do
       begin
        //* 급여계산에 사용되는 변수를 모두지운다. */
           clear_all_variables();

           tsa_ID          := FieldByName('ID').AsString;          // * P 개인번호 * /
           tsa_JOBTYPE_CD  := FieldByName('JOBTYPE_CD').AsString;  //*      직종코드                */
           tsa_NM          := FieldByName('NM').AsString;          //*      성명                    */
           tsa_SSN         := FieldByName('SSN').AsString;         //*      주민등록번호            */
           tsa_JOBTYPE1_CD := FieldByName('JOBTYPE1_CD').AsString; //*      직종구분                */
           tsa_POSRK_CD    := FieldByName('POSRK_CD').AsString;    //*      직급코드                */
           tsa_NEW_PYSTEP  := FieldByName('NEW_PYSTEP').AsString;  //*      최신호봉                */
           tsa_OLD_PYSTEP  := FieldByName('OLD_PYSTEP').AsString;  //*      구호봉                  */
           tsa_CU_DUTY_CD  := FieldByName('CU_DUTY_CD').AsString;  //*      현재직책코드            */
           tsa_COST_UNT_CD := FieldByName('COST_UNT_CD').AsString; //*      책임회계단위코드        */
           tsa_PYSTEP_DT   := FieldByName('PYSTEP_DT').AsString;   //*      현호봉승급기준일자      */
           tsa_IN_HOSPI_DT := FieldByName('IN_HOSPI_DT').AsString; //*      입사일자                */
           tem_IN_HOSPI_YM := FieldByName('IN_HOSPI_YM').AsString; //*      입사년월 YYYYMM         */
           tem_IN_HOSPI_YY := FieldByName('IN_HOSPI_YY').AsString; //*      입사년   YYYY           */
           tem_IN_HOSPI_MM := FieldByName('IN_HOSPI_MM').AsString; //*      입사월       MM         */
           tem_IN_HOSPI_DD := FieldByName('IN_HOSPI_DD').AsString; //*      입사 일자      DD       */
           tsa_ENTR_CLS_CD := FieldByName('ENTR_CLS_CD').AsString; //*      발령구분코드            */
           tsa_OLD_ID      := FieldByName('OLD_ID').AsString;      //*      이전개인번호            */
           tsa_RINSU_CP    := FieldByName('RINSU_CP').AsString;    //*      단체퇴직보험가입회사    */
           tsa_RINSU_NO    := FieldByName('RINSU_NO').AsString;    //*      단체퇴직보험가입번호    */
           tsa_RET_PEN_CP  := FieldByName('RET_PEN_CP').AsString;  //*      퇴직연금가입회사        */
           tsa_RET_PEN_NO  := FieldByName('RET_PEN_NO').AsString;  //*      퇴직연금가입번호        */
           tsa_PYBON_CLS   := FieldByName('PYBON_CLS').AsString;   //*      급상여처리구분          */
           tsa_OTH_CLS     := FieldByName('OTH_CLS').AsString;     //*      기타처리구분            */
           tsa_SPSE        := FieldByName('SPSE').AsString;        //*      배우자                  */
           tsa_DTAX_SPRT   := FieldByName('DTAX_SPRT').AsInteger;  //*      세공제부양가족          */
           tsa_SPRT        := FieldByName('SPRT').AsInteger;       //*      부양가족                */
           tsa_ROLD_SPRT   := FieldByName('ROLD_SPRT').AsInteger;  //*      경로부양                */
           tsa_CRIPPLE     := FieldByName('CRIPPLE').AsInteger;    //*      장애자                  */
           tsa_F_HUSEH     := FieldByName('F_HUSEH').AsString;     //*      여자세대주              */
           tsa_NO_HOUSE    := FieldByName('NO_HOUSE').AsString;    //*      무주택                  */
           tsa_DINCME_D    := FieldByName('DINCME_D').AsString;    //*      맞벌이공제구분          */
           tsa_SPARE_1     := FieldByName('SPARE_1').AsInteger;    //*      예비1                   */
           tsa_SPARE_2     := FieldByName('SPARE_2').AsInteger;    //*      예비2                   */
           tsa_DUTY_ALWCD  := FieldByName('DUTY_ALWCD').AsString;  //*      직책수당코드            */
           tsa_TECH_ALWCD  := FieldByName('TECH_ALWCD').AsString;  //*      기술수당코드            */
           tsa_JD_ALWCD    := FieldByName('JD_ALWCD').AsString;    //*      전담수당코드            */ // 2008-01-14
           tsa_MNTR_ALWCD  := FieldByName('MNTR_ALWCD').AsString;  //*      출납수당코드            */
           tsa_SPEC_ALWCD  := FieldByName('SPEC_ALWCD').AsString;  //*      별정수당코드            */
           tsa_SP_C_ALWCD  := FieldByName('SP_C_ALWCD').AsString;  //*      별정직책수당코드        */
           tsa_SP_P_ALWCD  := FieldByName('SP_P_ALWCD').AsString;  //*      별정업무보조수당코드    */
           tsa_SP_E_ALWCD  := FieldByName('SP_E_ALWCD').AsString;  //*      별정전문직수당코드      */
           tsa_AUDT_ALWCD  := FieldByName('AUDT_ALWCD').AsString;  //*      감사수당코드            */
           tsa_SEC_ALWCD   := FieldByName('SEC_ALWCD').AsString;   //*      비서수당코드            */
           tsa_LDR_ALWCD   := FieldByName('LDR_ALWCD').AsString;   //*      반장수당코드            */
           tsa_FXMN_ALWCD  := FieldByName('FXMN_ALWCD').AsString;  //*      정액수당코드            */
           tsa_DNGR_ALWCD  := FieldByName('DNGR_ALWCD').AsString;  //*      위험수당코드            */
           tsa_DWOO_ALWCD  := FieldByName('DWOO_ALWCD').AsString;  //*      대우수당코드            */
           tsa_PRMT_ALWCD  := FieldByName('PRMT_ALWCD').AsString;  //*      업무보조비코드          */
           tsa_OTH1_ALWCD  := FieldByName('OTH1_ALWCD').AsString;  //*      기타수당코드1           */
           tsa_OTH2_ALWCD  := FieldByName('OTH2_ALWCD').AsString;  //*      기타수당코드2           */
           tsa_OTH3_ALWCD  := FieldByName('OTH3_ALWCD').AsString;  //*      기타수당코드3           */
           tsa_OTH4_ALWCD  := FieldByName('OTH4_ALWCD').AsString;  //*      기타수당코드4           */
           tsa_OTH5_ALWCD  := FieldByName('OTH5_ALWCD').AsString;  //*      기타수당코드5           */
           tsa_BBNS_ALW    := FieldByName('BBNS_ALW').AsInteger;    //*      상여수당책정액           */
           tsa_SDAY_ALWCD  := FieldByName('SDAY_ALWCD').AsString;  //*      장애인의날행사지원수당코드*/
           tsa_UNFEE_DEDCD := FieldByName('UNFEE_DEDCD').AsString; //*      노조회비코드            */
           tsa_DON_DEDCD   := FieldByName('DON_DEDCD').AsString;   //*      기숙사비코드            */
           tsa_LFUND_DEDCD := FieldByName('LFUND_DEDCD').AsString; //*      장기발전기금코드        */
           tsa_ASCN_DEDCD  := FieldByName('ASCN_DEDCD').AsString;  //*      협회비코드              */
           tsa_HAMSU_DEDCD := FieldByName('HAMSU_DEDCD').AsString; //*      함수회비코드            */
           tsa_HAMSU_DED   := FieldByName('HAMSU_DED').AsInteger;  //*      함수회비            */
           tsa_PARKI_DEDCD := FieldByName('PARKI_DEDCD').AsString; //*      주차요금코드            */
           tsa_BNKLN_DEDCD := FieldByName('BNKLN_DEDCD').AsString; //*      은행대출금코드          */
           tsa_TENI_DEDCD  := FieldByName('TENI_DEDCD').AsString;  //*      테니스회비코드          */
           tsa_DOCT_DEDCD  := FieldByName('DOCT_DEDCD').AsString;  //*      의국회비코드            */
           tsa_IMMI_DEDCD  := FieldByName('IMMI_DEDCD').AsString;  //*      내과임상공제코드        */
           tsa_OTH1_DEDCD  := FieldByName('OTH1_DEDCD').AsString;  //*      기타공제코드1           */
           tsa_OTH2_DEDCD  := FieldByName('OTH2_DEDCD').AsString;  //*      기타공제코드2           */
           tsa_OTH3_DEDCD  := FieldByName('OTH3_DEDCD').AsString;  //*      기타공제코드3           */
           tsa_OTH4_DEDCD  := FieldByName('OTH4_DEDCD').AsString;  //*      기타공제코드4           */
           tsa_OTH5_DEDCD  := FieldByName('OTH5_DEDCD').AsString;  //*      기타공제코드5           */
           tsa_MIDDLE_CLS  := FieldByName('MIDDLE_CLS').AsString;  //*      중학학자금구분          */
           tsa_HIGH_CLS    := FieldByName('HIGH_CLS').AsString;    //*      고교학자금구분          */
           tsa_UNIV_FEE    := FieldByName('UNIV_FEE').AsInteger;   //*      대학학자금              */
           tsa_WK_ABS_CLS  := FieldByName('WK_ABS_CLS').AsString;  //*      근태예비(의료보험등급)  */
           tsa_WK_CUT_CLS  := FieldByName('WK_CUT_CLS').AsString;  //*      근태감봉구분            */
           tsa_WK_CUT_FDT  := FieldByName('WK_CUT_FDT').AsString;  //*      근태감봉시작일자        */
           tsa_WK_CUT_TDT  := FieldByName('WK_CUT_TDT').AsString;  //*      근태감봉종료일자        */
           tsa_WK_SIC_CLS  := FieldByName('WK_SIC_CLS').AsString;  //*      근태병가구분            */
           tsa_WK_SIC_FDT  := FieldByName('WK_SIC_FDT').AsString;  //*      근태병가시작일자        */
           tsa_WK_SIC_TDT  := FieldByName('WK_SIC_TDT').AsString;  //*      근태병가종료일자        */
           tsa_WK_SUS_CLS  := FieldByName('WK_SUS_CLS').AsString;  //*      근태휴직구분            */
           tsa_WK_SUS_FDT  := FieldByName('WK_SUS_FDT').AsString;  //*      근태휴직시작일자        */
           tsa_WK_SUS_TDT  := FieldByName('WK_SUS_TDT').AsString;  //*      근태휴직종료일자        */
           tsa_WK_EDU_CLS  := FieldByName('WK_EDU_CLS').AsString;  //*      근태연수구분            */
           tsa_WK_EDU_FDT  := FieldByName('WK_EDU_FDT').AsString;  //*      근태연수시작일자        */
           tsa_WK_EDU_TDT  := FieldByName('WK_EDU_TDT').AsString;  //*      근태연수종료일자        */
           tsa_WK_PA_CLS   := FieldByName('WK_PA_CLS').AsString;   //*      근태파견구분            */
           tsa_WK_PA_FDT   := FieldByName('WK_PA_FDT').AsString;   //*      근태파견시작일자        */
           tsa_WK_PA_TDT   := FieldByName('WK_PA_TDT').AsString;   //*      근태파견종료일자        */
           tsa_PA_PL_CLS   := FieldByName('PA_PL_CLS').AsString;   //*      파견지구분              */
           tsa_WK_SSP_CLS  := FieldByName('WK_SSP_CLS').AsString;  //*      근태정직구분            */
           tsa_WK_SSP_FDT  := FieldByName('WK_SSP_FDT').AsString;  //*      근태정직시작일자        */
           tsa_WK_SSP_TDT  := FieldByName('WK_SSP_TDT').AsString;  //*      근태정직종료일자        */
           tsa_WK_OTH1     := FieldByName('WK_OTH1').AsString;     //*      근태기타근태코드1       */
           tsa_WK_OTH1_FDT := FieldByName('WK_OTH1_FDT').AsString; //*      근태기타1시작일자       */
           tsa_WK_OTH1_TDT := FieldByName('WK_OTH1_TDT').AsString; //*      근태기타1종료일자       */
           tsa_WK_OTH2     := FieldByName('WK_OTH2').AsString;     //*      근태기타근태코드2       */
           tsa_WK_OTH3     := FieldByName('WK_OTH3').AsString;     //*      근태기타근태코드3       */
           tsa_OT_HOL_WK   := FieldByName('OT_HOL_WK').AsInteger;  //*      특근휴근일수            */
           tsa_OT_HOL_TM   := FieldByName('OT_HOL_TM').AsInteger;  //*      특근휴근근무시간        */
           tsa_OT_OVR_TM   := FieldByName('OT_OVR_TM').AsInteger;  //*      특근시간외근무시간      */
           tsa_OT_NGT_TM   := FieldByName('OT_NGT_TM').AsInteger;  //*      특근야간근무시간        */
           tsa_OT_NORMAL   := FieldByName('OT_NORMAL').AsInteger;  //*      특근통상야근            */
           tsa_OT_PTM_WTM  := FieldByName('OT_PTM_WTM').AsInteger; //*      특근시간제근무시간      */
           tsa_OT_PTM_OTM  := FieldByName('OT_PTM_OTM').AsInteger; //*      특근시간제시간외시간    */
           tsa_OT_TM1      := FieldByName('OT_TM1').AsInteger;     //*      특근명절근무시간        */
           tsa_OT_TM2      := FieldByName('OT_TM2').AsInteger;     //*      특근시간제주휴일시간    */
           tsa_OT_TM3      := FieldByName('OT_TM3').AsInteger;     //*      특근기타시간3           */
           tsa_OT_TM4      := FieldByName('OT_TM4').AsInteger;     //*      특근기타시간4           */
           tsa_ABS_DAYS    := FieldByName('ABS_DAYS').AsInteger;   //*      결근일수                */
           tsa_UNPAY_DAYS  := FieldByName('UNPAY_DAYS').AsInteger;   //*      결근일수                */
           tsa_RETRO_DAYS  := FieldByName('RETRO_DAYS').AsInteger;   //*      결근일수                */
           tsa_D_LAZY_DAYS := FieldByName('D_LAZY_DAYS').AsInteger;   //*      결근일수                */
           tsa_OTH_PY1     := FieldByName('OTH_PY1').AsInteger;    //*      기타지급1               */
           tsa_OTH_PY2     := FieldByName('OTH_PY2').AsInteger;    //*      기타지급2               */
           tsa_TEEN_FEE    := FieldByName('TEEN_FEE').AsInteger;   //*      중고학자금              */
           tsa_TEACH_NO    := FieldByName('TEACH_NO').AsString;    //*      교원공제번호            */
           tsa_TEACH_NUM   := FieldByName('TEACH_NUM').AsInteger;  //*      교원공제구좌수          */
           tsa_TEACH_MN    := FieldByName('TEACH_MN').AsInteger;   //*      교원공제금              */
           tsa_TEACH_LND   := FieldByName('TEACH_LND').AsInteger;  //*      교원공제대출금          */
           tsa_NPEN_MONY   := FieldByName('NPEN_MONY').AsInteger;  //*      국민연금                */
           tsa_NPEN_GRCD   := FieldByName('NPEN_GRCD').AsString;   //*      국민연금등급코드        */
           tsa_NPEN_DCSN   := FieldByName('NPEN_DCSN').AsInteger;  //*      국민연금결정액          */
           tsa_OTH_D_MN1   := FieldByName('OTH_D_MN1').AsInteger;  //*      기타공제금액1           */
           tsa_OTH_D_MN2   := FieldByName('OTH_D_MN2').AsInteger;  //*      기타공제금액2           */
           tsa_DEPOSIT     := FieldByName('DEPOSIT').AsInteger;    //*      정산예치금              */
           tsa_CAREINS_NO  := FieldByName('CAREINS_NO').AsString;  //*      의료보험증번호          */
           tsa_PY_BNK_CD1  := FieldByName('PY_BNK_CD1').AsString;  //*      지급은행코드1           */
           tsa_PY_BOOK_1   := FieldByName('PY_BOOK_1').AsString;   //*      급여이체통장번호1       */
           tsa_PY_BNK_CD2  := FieldByName('PY_BNK_CD2').AsString;  //*      지급은행코드2           */
           tsa_PY_BOOK_2   := FieldByName('PY_BOOK_2').AsString;   //*      급여이체통장번호2       */
           tsa_B_RATE      := FieldByName('B_RATE').AsFloat;       //*      상여지급율              */
           tsa_RET_M_NY    := FieldByName('RET_M_NY').AsString;    //*      퇴직금중간정산일자      */
           tsa_RET_DT      := FieldByName('RET_DT').AsString;      //*      퇴직일자                */
           tsa_WOBO_MN     := FieldByName('WOBO_MN').AsInteger;    //*      퇴직일자                */
           //2019.07.11  -급여마스터 등록한 비과세를 월급여 발생시 비과세로 발생시켜 줄것을 요청함 -start
           //식대가 연봉상에 분리되어 있지 않음으로 그에 해당하는 값을 급여마스터상에 비과세로 등록하겠다고 함
           tmo_EMP_CALC    := FieldByName('EXEMPT').AsInteger;
           //2019.07.11  -급여마스터 등록한 비과세를 월급여 발생시 비과세로 발생시켜 줄것을 요청함 -end

           //2021.01.04 - 오성진샘 요청...개인별금액변경 35번째 항목(비과세) 발생시켜야 하는사람에 대해서 입력하고 있는데,
           //기본적으로 10만원을 발생시켜주면, 필요없는사람들에 대해서 0으로 제외시키겠다고 함.
           //2021.01 급여부터 반영되도록 요청
           //2021.01.14 오전 비과세 항목을 일반직만 적용하면 되는거냐? 특수촉탁직, 단시간I(마취과), 단시간II, 희망근로는 상관 없냐고 오성진샘한테 물어봄..
           // -----> 현재, 일반직만 쓰고 있고 일반직만 하면 된다고 성진샘이 대답함.
           // -----> 그럼, 일반직만 일단 적용할테니 다른 직종에 대해서 비과세 적용이 필요한경우 다시 얘기해달라고 성진샘한테 얘기함...
           tmo_EXEMPT      := FieldByName('EXEMPT').AsInteger;


        //* 마감처리가 되었는지 여부판단 */
           if (find_end_cls(tsa_ID) = TRUE) then
           begin
               Next;
               continue;
           end;

           //* 당월 동일한 급상여실적이 있으면 db에 있는 자료를 지운다.*/
           if (i_CALC_CNT > 0) then
         //*부분계산시에만 개인별로 db에 있는 자료를 지운다.*/
           begin
               clear_exist_personal_data();
           end;

           if (KITA1 = '1') or ((KITA1 <> '1') and (KITA2 = '2')) then
           begin
              calc_pay_in_all_ja();   //* 급여 지급항목 계산               */
              fn_calc_gongje_ja();    //  기부금 및 결근사항 반영, 감봉대상자 , 1개월 미만자
              Proce_calc_kita_ja();   //  보험료 적용
           end;

           //2013.09.12 서울대파견직원은 25일자 급여에 직제수당과 장애인수당만 발생시키고
           //원장은 국민연금만 발생시키지않는다.
           // 그외 국민연금,건강보험,등은 발생시키지 않는다.(황세미쌤 확인) -start
           //사무직이면서 총무과장이거나 전산직이면
           IF (((tsa_JOBTYPE_CD ='31')  and  (tsa_CU_DUTY_CD ='2100')) OR (tsa_JOBTYPE_CD ='37')) and (copy(trim(tsa_OLD_ID),1,1) ='D')  THEN
           //IF copy(trim(tsa_OLD_ID),1,1) ='D'THEN
            BEGIN
            tmo_SPARE_1    := 0;          // 장기요양보험
            tmo_SPARE_2    := 0;          // 의료보험
            tsa_SPARE_1    := 0;
            tsa_SPARE_2    := 0;
            tmo_CAREINS_MN := 0;
            tmo_NPEN_MONY  := 0;          // 국민연금
            tmo_EMP_CALC   := 0;          // 장치비과세는 발생시키지 않는다.
            tmo_EXEMPT     := 0;          // 2021.01.04 개인별 금액변경에서 비과세는 장치비과세랑 동일하게 따라가므로 이또한 0원처리
            END
           ELSE IF tsa_JOBTYPE_CD ='01' THEN
            BEGIN
             tmo_NPEN_MONY  := 0;          // 국민연금
             tmo_EMP_CALC   := 0;          // 장치비과세는 발생시키지 않는다.
             tmo_EXEMPT     := 0;          // 2021.01.04 개인별 금액변경에서 비과세는 장치비과세랑 동일하게 따라가므로 이또한 0원처리
            END
           ELSE
            BEGIN
            {//2017.05.08 11:32 오성진쌤  block요청   2017.04.25에는 비과세 발생됐음 -start
            //기본급이 100만원 이상인 사람들만 대상으로 장치 비과세를 발생시킨다.급여담당자 요청-start
            //기본급에 식비가 포함되어 있다고 간주하여 10만원을 비과세로 처리한다 나중에 연말정산에 사용.
             if (tmo_PYMT_BON >= 1000000) and (copy(PAY_DT,7,2) ='25') then
              begin
               tmo_EMP_CALC :=100000 ;
               tmo_EXEMPT   :=100000 ;
              end;
           //2017.05.08 11:32 오성진쌤 block요청   2017.04.25에는 비과세 발생됐음 -end}
           //2019.07.11  -급여마스터 등록한 비과세를 월급여 발생시 비과세로 발생시켜 줄것을 요청함 -start
           //6세이하 비과세 가족수당이 있는경우 더한다.
           //tmo_EMP_CALC   :=tmo_EMP_CALC +tmo_FAMLY_ALW_EM ;
           //tmo_EXEMPT     :=tmo_EMP_CALC;
           //2019.07.11 -급여마스터 등록한 비과세를 월급여 발생시 비과세로 발생시켜 줄것을 요청함 -end

            END;
           //2013.09.12 서울대파견직원은 25일자 급여에 직제수당과 장애인수당만 발생시키고
           // 그외 국민연금,건강보험,등은 발생시키지 않는다.(황세미쌤 확인) -end



           if KITA1 = '2' then
              fn_calc_bonus_ja();   // 상여금 계산

           if KITA1 = '3' then
              tmo_STVAC_BON := fn_get_stvac_bon1_ja(); // 여름 휴가비

           if KITA1 = '4' then
              tmo_TVAC_BON := fn_get_tvac_bon1_ja();   // 명절 휴가비

           //if KITA1 = 5 then   // 연말정산 결정세액

           if KITA2 = '4' then   // 선택적복지 (tmo_WFARE_ALW, tmo_OTH_WFARE, tmo_EMP_INS)
              tmo_WFARE_ALW := fn_get_wfare_alw()
           else begin
              tmo_WFARE_ALW := 0;
              tmo_OTH_WFARE := 0;
           end;

         //2020.01.16  급여0원생성 오성진쌤요청 (KITA2 =7)-start
          if KITA2 = '7' then
          begin
            tmo_PYMT_HUND  := 0 ;
            tmo_PYMT_BON   := 0 ;
            tmo_DUTY_ALW   := 0 ;
            tmo_FAMLY_ALW  := 0 ;
            tmo_OTH5_ALW   := 0 ;
            tmo_BNS_ALW    := 0 ;
            tmo_SDAY_ALW   := 0 ;
            tmo_OTHER_PY3  := 0 ;
            tmo_TEEN_FEE   := 0 ;
            tmo_UNIV_SPRT  := 0 ;
            tmo_HOLI_ALW   := 0 ;
            tmo_OT_ALW     := 0 ;
            tmo_PTM_PTMPY  := 0 ;
            tmo_PTM_OTPY   := 0 ;
            tmo_BNS        := 0 ;
            tmo_NOREST_ALW := 0 ;
            tmo_TVAC_BON   := 0 ;
            tmo_STVAC_BON  := 0 ;
            tmo_LTERM_ALW  := 0 ;
            tmo_WFARE_ALW  := 0 ;
            tmo_NORMAL_SAL := 0 ;
            tmo_SPARE_1    := 0;
            tmo_SPARE_2    := 0;
            tsa_SPARE_1    := 0;
            tsa_SPARE_2    := 0;
            tmo_CAREINS_MN := 0;
            tmo_NPEN_MONY  := 0;
            tmo_EMP_INS    := 0;
            tmo_OTH_D_MN2  := 0;
            tmo_EMP_CALC   := 0; // 2021.01.14 비과세(장치) : 급여마스터에서 입력된값 따라가게 함에 따라 급여 0원 생성시에는 0으로 들어가게 수정
            tmo_EXEMPT     := 0; // 2021.01.14 비과세 : 급여마스터에서 입력된값 따라가게 함에 따라 급여 0원 생성시에는 0으로 들어가게 수정
          end;
         //2020.01.16  급여0원생성 오성진쌤요청 -start


           //*    급여총액계산  */
           tmo_PY_T_SUM := tmo_PYMT_BON      + //*본봉                  PY01-AMT(02)*/
                           tmo_DUTY_ALW      + //*직책수당              PY01-AMT(03)*/
                           tmo_FAMLY_ALW     + //*가족수당              PY01-AMT(18)*/
                           tmo_OTH5_ALW      + // 장애인진료수당
                           tmo_BNS_ALW       + // 상여수당
                           tmo_SDAY_ALW      + // 장애인날 행사지원 수당
                           tmo_OTHER_PY3     + // 급여조정액
                           tmo_TEEN_FEE      + //*중고학자금            PY01-AMT(25)*/
                           tmo_UNIV_SPRT     + //*대학학비보조          PY01-AMT(26)*/
                           tmo_HOLI_ALW      + //*휴일근무수당          PY01-AMT(28)*/
                           tmo_OT_ALW        + //*시간외수당            PY01-AMT(29)*/
                           tmo_PTM_PTMPY     + //*시간제시간급          PY01-AMT(32)*/
                           tmo_PTM_OTPY      + //*시간제ＯＴ수당        PY01-AMT(33)*/
                           tmo_BNS           + //*상여금                PY01-AMT(34)*/
                           tmo_NOREST_ALW    + //*연월차수당            PY01-AMT(39)*/
                           tmo_TVAC_BON      + //*명절휴가비            PY01-AMT(81)*/
                           tmo_STVAC_BON     + //*여름휴가비            PY01-AMT(81)*/
                           tmo_LTERM_ALW     + //장기근속수당 (2013.10.22 발생한 당해년도에만 생성 그이후해에는 연봉에 포함
                           tmo_MNTR_ALW      + // 출납수당 추가..(2021.05.07 김은성 선생님 요청) 
                           tmo_WFARE_ALW     + //*선택적복지 (이미 지급된 내역이므로 나중에 차감함).
                           tmo_SELF_DEVELOP  ; //자기개발비 추가(2023.11. 김수민 선생님 요청...)

           //tmo_EXEMPT := 0;
           MEMO1.Lines.Add('PY_T_SUM: ' + IntToStr(tmo_PY_T_SUM));

          ////2020.01.16  급여0원생성 오성진쌤요청 (KITA2 =7)
          // IF tmo_PY_T_SUM > 0 THEN
           IF (tmo_PY_T_SUM > 0) OR (KITA2 = '7' ) THEN
           BEGIN
               If (fn_update_pay_ja() <> SUCCESS) then
               Begin
                   Inc(fail_cnt);
                   mListBox.Refresh;
               End;
           END;
           mListBox.Refresh;
           Application.ProcessMessages;
           Next;
       end;
   end;
   wADOQuery.Destroy;

   Result := fail_cnt;
end;

{*----------------------------------------------------------------------------*
 *    일반직       월급여 계산                                        *
 *----------------------------------------------------------------------------*}

//2013.10.21-장기근속기간 계산-start
function get_lterm(): Integer;
var
    sTemp: string;
begin
    c_CTMP1 := ''; //*넘겨줄 값  */
    i_NTMP1 := 0; //*근속년수   */
    i_NTMP2 := 0; //*근속개월수 */
    i_NTMP3 := 0; //*근속년수 산정용 임시변수 */


    sTemp := '';
    sTemp := Copy(tsa_IN_HOSPI_DT, 1, 6);

{ 2020.07.20 Backup Start...
    if (StrToInt(Copy(PAY_DT, 7, 2)) - 1) < 10 then
    begin
        sTemp := sTemp + '0' + IntToStr(StrToInt(Copy(PAY_DT, 7, 2)) - 1);
    end
    else
    begin
        sTemp := sTemp + IntToStr(StrToInt(Copy(PAY_DT, 7, 2)) - 1);
    end;
} // 2020.07.20 Backup End...

// 2020.07.20....2007040(이은영) 2007년 2월 입사자로......PAY_DT 가 20200731일(특별급) 인 경우 -1 을 하면 20070230 일이 나옴...Start
    If (Copy(tsa_IN_HOSPI_DT, 5, 2) = '02') and ((Copy(PAY_DT, 7, 2) = '30') or (Copy(PAY_DT, 7, 2) = '31')) Then
    Begin
       sTemp := sTemp + Get_Calc_Month_Feb(tsa_IN_HOSPI_DT);
    End
    Else
    Begin
        if (StrToInt(Copy(PAY_DT, 7, 2)) - 1) < 10 then
        begin
            sTemp := sTemp + '0' + IntToStr(StrToInt(Copy(PAY_DT, 7, 2)) - 1);
        end
        else
        begin
            sTemp := sTemp + IntToStr(StrToInt(Copy(PAY_DT, 7, 2)) - 1);
        end;
    End;
// 2020.07.20....2007040(이은영) 2007년 2월 입사자로......PAY_DT 가 20200731일(특별급) 인 경우 -1 을 하면 20070230 일이 나옴...End..

    i_NTMP1 := Trunc(Get_Wrok_Month(sTemp, PAY_DT) / 12);

 //2013.10.21 장기근속금액추가  -start
 //단! 해당되는 년도에만 발생시키고 해당년이 지나면 발생시키지않는다
 //연봉에 장기근속금액이 포함되기 때문에 그렇게 된다고 함
 //그래서 근속이 발생하는 해당년에 차액분만 발생시킴
 // ５년이상１０년미만	50000 ,１０년이상１５년미만	10000,１５년이상２０년미만	20000
 // ２０년이상	20000,21년이상	10000,25년이상	20000
 //당해년도만 해야함으로 입사월보다는 같거나 크고 12월보다 작거나 같을때만 생성
  IF ( Copy(PAY_DT, 5, 2) >= Copy(tsa_IN_HOSPI_DT, 5, 2)) AND
     (Copy(PAY_DT, 5, 2)  <=  '12' )             THEN
  BEGIN
    if (i_NTMP1 < 5) then
        c_CTMP1 := ''
    else if (i_NTMP1 = 5)  then
        c_CTMP1 := '4'
    else if (i_NTMP1 = 10) then
        c_CTMP1 := '3'
    else if (i_NTMP1 = 15) then
        c_CTMP1 := '2'
    else if (i_NTMP1 = 20) then
        c_CTMP1 := '1'
    else if (i_NTMP1 = 21) then
        c_CTMP1 := '5'
    else if (i_NTMP1 = 25) then
        c_CTMP1 := '6';
  END;
    Result := 0;
 //2013.10.21 장기근속금액추가  -end


{//2013.10.21서울대 사용본
  //서울대는 기본급여에 장기근속이 포함되지않음으로 이공식을 사용할수 있지만
  //장치는 이공식을 사용할 수 없다.
    if (i_NTMP1 < 5) then
        c_CTMP1 := ''
    else if (i_NTMP1 >= 5) and (i_NTMP1 < 10) then
        c_CTMP1 := '4'
    else if (i_NTMP1 >= 10) and (i_NTMP1 < 15) then
        c_CTMP1 := '3'
    else if (i_NTMP1 >= 15) and (i_NTMP1 < 20) then
        c_CTMP1 := '2'
    else if (i_NTMP1 >= 20) and (i_NTMP1 < 21) then
        c_CTMP1 := '1'
    else if (i_NTMP1 >= 21) and (i_NTMP1 <= 24) then
        c_CTMP1 := '5'
    else if (i_NTMP1 >= 25) then
        c_CTMP1 := '6';
    Result := 0;

}
end;
//2013.10.21-장기근속기간 계산-end


procedure calc_pay_in_all_ja();
var
  sNum: Integer;
  sBoyoug : Integer;
  sGString,last_day: string;
  BEFORE_PYDT  :string;
  wADOQuery: TADOQuery;
  last_mon :String ;
  rQuery: TADOQuery;
  s_MN,s_dd: LongInt;
begin

  {
     -- 전월 퇴직자인경우 시간외근무,당직비가 있는경우만..지급하는걸로 하고..
     -- 퇴직원이 지급월인 경우는  일할 계산하는걸로..
   }

 //2013.10.21 장기근속금액추가  -start
 //단! 해당되는 년도에만 발생시키고 해당년이 지나면 발생시키지않는다
 //연봉에 장기근속금액이 포함되기 때문에 그렇게 된다고 함
 //그래서 차액분만 발생시킴
 // ５년이상１０년미만	50000 ,１０년이상１５년미만	10000,１５년이상２０년미만	20000
 // ２０년이상	20000,21년이상	10000,25년이상	20000
  get_lterm();
  if (Length(c_CTMP1) > 0) then
  begin
     tmo_LTERM_ALW := fn_get_pynmmt('EH', c_CTMP1);
  end;

 //2013.10.21 장기근속금액추가  -end

   tmo_PYMT_HUND := fn_get_BONBONG_ja();

   //2013.09.09 왜 본봉넣는데가 없냐?-start
   tmo_PYMT_BON  :=tmo_PYMT_HUND;
   //2013.09.09 왜 본봉넣는데가 없냐?-end

   tmo_FAMLY_ALW := fn_get_family();

   tmo_BNS_ALW   := tsa_BBNS_ALW;

   if (Length(tsa_OTH5_ALWCD) > 0) then  //*  장애인진료수당  **/
       tmo_OTH5_ALW := fn_get_pynmmt_n('SW', tsa_OTH5_ALWCD);

   if (Length(tsa_SDAY_ALWCD) > 0) then //* 장애인의날 행사지원수당코드 */
       tmo_SDAY_ALW := fn_get_pynmmt_n('SS', tsa_SDAY_ALWCD);

   if AnsiCompareText(fn_InternYn(), 'Y') = 0 then   // 인턴일 경우 80%만 적용
   begin
       tmo_PYMT_BON := trunc(tmo_PYMT_HUND * 0.8 * 0.1) * 10;        // 본봉
       tmo_OTH5_ALW := trunc(tmo_OTH5_ALW  * 0.8 * 0.1) * 10;
       tmo_BNS_ALW  := trunc(tmo_BNS_ALW   * 0.8 * 0.1) * 10;
   end;

   if (Length(tsa_DUTY_ALWCD) > 0) then  //*    직책수당        */
       tmo_DUTY_ALW := fn_get_pynmmt_n('SC', tsa_DUTY_ALWCD);

   // 2021.05.07 출납수당 신설....김은성 선생님.요청..
   if (Length(tsa_MNTR_ALWCD) > 0) then  //*    출납수당        */
       tmo_MNTR_ALW := fn_get_pynmmt_n('SU', tsa_MNTR_ALWCD);


  //2020.03.17 오성진선생님 요청 -start
  //가족돌봄공제되도록 -start  (기본급,장애인진료수당,직책수당) 1/30
   s_MN := 0;
   s_dd := 0;
    last_mon := Copy(getBeForeMonth('-1', PAY_DT), 1, 6) ;
    rQuery :=  TADOQuery.Create(Application);
    rQuery.Connection := GBDMS.ADOConnection1;
     With rQuery Do Begin
       Close;
       SQL.Clear;
       SQl.Add('SELECT A.ID,  (count(B.DTE)) co                         ');
       SQl.Add('FROM GAWRKSAT A, GAWRKSDT B                             ');
       SQl.Add('WHERE  A.ID = ''' + tsa_ID + '''                        ');
       SQl.Add('  AND  A.ID =B.ID                                       ');
       SQl.Add('  AND  A.SDTE = B.SDTE                                  ');
       SQl.Add('  AND  A.CLS_CD=B.CLS_CD                                ');
       SQl.Add('  AND  A.CLS_CD =''02''                                 ');
       SQl.Add('  AND  A.RSN_CD  =''0222''                              ');
       SQl.Add(' AND  substring(B.DTE,1,6)=''' + Trim(last_mon)+ '''    ');
       SQl.Add(' GROUP BY A.ID                                          ');
       OPEN ;
        If rQuery.RecordCount > 0 Then
         Begin
         s_dd  := rQuery.FieldByName('co').AsInteger ;
         s_MN  :=trunc((tmo_PYMT_BON/30) * s_dd );
         s_MN  :=cut_10(s_MN);
         tmo_PYMT_BON :=tmo_PYMT_BON - s_MN ;

         s_MN :=0;
         s_MN  :=trunc((tmo_OTH5_ALW/30) * s_dd );
         s_MN  :=cut_10(s_MN);
         tmo_OTH5_ALW :=tmo_OTH5_ALW - s_MN ;

         s_MN :=0;
         s_MN  :=trunc((tmo_DUTY_ALW/30)  * s_dd );
         s_MN  :=cut_10(s_MN);
         tmo_DUTY_ALW :=tmo_DUTY_ALW - s_MN ;
         End
        Else
        Begin
          tmo_PYMT_BON  :=tmo_PYMT_BON ;
          tmo_OTH5_ALW  :=tmo_OTH5_ALW ;
          tmo_DUTY_ALW  :=tmo_DUTY_ALW ;
        End;
     End;
    rQuery.Destroy;
  //2020.03.17 오성진선생님 요청 
  //가족돌봄공제되도록 -end  (기본급,장애인진료수당,직책수당) 1/30


   //*    통상임금   구해야 한다...!!!! 반드시!!!!*/
   tmo_NORMAL_SAL := tmo_PYMT_BON    + //* 100%본봉           */
                     tmo_DUTY_ALW    + //* 직책수당           */
                     //tmo_FAMLY_ALW   + //* 가족수당           */  2014년 가족수당제외
                     tmo_OTH5_ALW    + //* 장애인진료수당     */
                     tmo_LTERM_ALW   + //2013.10.22 장기근속수당추가 */
                     tmo_MNTR_ALW    + //2021.05.07 출납수당 신설....김은성 선생님.요청(통상임금에 포함해달라)
                     tmo_BNS_ALW     ; //* 상여수당           */

   get_guntae_ja();  // 시간외 수당

   last_day  := IntToStr(kcMonthDays(StrToInt(Copy(PAY_DT, 5,2 )),StrToInt(Copy(PAY_DT, 1, 4)))) ;
   if ((Trim(tsa_RET_DT) <> '') and (Copy(tsa_RET_DT, 1, 6) = Copy(FWORK_DT, 1, 6))) or
      ((Trim(tsa_WK_SUS_CLS) = '1301') and (tsa_WK_SUS_TDT > PAY_DT) and (Copy(tsa_WK_SUS_FDT, 1, 6) < Copy(PAY_DT, 1, 6))
        and (Copy(tsa_WK_SUS_TDT, 1, 8) > Copy(PAY_DT, 1, 6) +last_day)) or
      ((Trim(tsa_WK_SUS_CLS) = '1311') and (tsa_WK_SUS_TDT > PAY_DT) and (Copy(tsa_WK_SUS_TDT, 1, 8) > Copy(PAY_DT, 1, 6) + last_day)) then
   begin
      tmo_PYMT_BON  := 0;
      tmo_PYMT_HUND := 0;
      tmo_FAMLY_ALW := 0;
      tmo_OTH5_ALW  := 0;
      tmo_BNS_ALW   := 0;
      tmo_DUTY_ALW  := 0;
      tmo_LTERM_ALW := 0;
   end
   else begin

      if (Length(tsa_OTH3_ALWCD) > 0) then     //*    기타수당3   */
         tmo_OTH3_ALW := fn_get_pynmmt_n('E6', tsa_OTH3_ALWCD);

      if  (StrToIntDef(Trim(PAY_MM),0) in [3,5,8,11]) then   //*    중고학자금        */
         tmo_TEEN_FEE := get_SCHFREE('1');

      if (StrToIntDef(Trim(PAY_MM),0) in [3,9]) then    //*    대학학자금        */
         tmo_UNIV_SPRT := get_SCHFREE('2');

      tmo_OTHER_PY1 := tsa_OTH_PY1;     //** 기타지급금 **/
      tmo_OTHER_PY2 := tsa_OTH_PY2;

    end;
end;

{*----------------------------------------------------------------------------*
 *  인턴인지 확인                                                             *
 *----------------------------------------------------------------------------*}
function  fn_InternYn(): String;
var
  wADOQuery: TADOQuery;
begin
   Result := 'N';
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GBDMS.ADOConnection1;

   with wADOQuery do
   begin
      try

         Sql.Clear;
         Sql.Text := '  SELECT ID, INTERN_YN    '
                   + '    FROM GAINSAMT         '
                   + '   WHERE ID = :ID         ';

         Parameters.ParamByName('ID').Value   := tsa_ID;
         Open;

         if RecordCount < 1 then
         begin
            wADOQuery.Destroy;
            exit;
         end;

         Result := Trim(FieldByName('INTERN_YN').AsString);

         wADOQuery.Destroy;
      except
          on E: Exception do
          begin
              wADOQuery.Destroy;
              ShowMessage('인턴여부 조회 Error' + #13#10 + '[' + E.Message + ']');
              Exit;
          end;
      end;
   end;
end;

function  fn_get_wfare_alw(): Integer;   // 선택적복지 수당(실수령에는 포함되지 않음)
var
  wADOQuery: TADOQuery;
  YR: String;
begin
   Result := 0;
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GBDMS.ADOConnection1;

   with wADOQuery do
   begin
      try

         Sql.Clear;
         Sql.Text := ' SELECT USE_AMT,        '
                   + '        E_USE_AMT       '
                   + '   FROM GBPYWELM        '
                   + '  WHERE YR = :YR        '
                   + '    AND ID = :ID        '
                   + '    AND END_CLS = ''Y'' ';

         Parameters.ParamByName('ID').Value   := tsa_ID;

         if Copy(PAY_DT,5,2) = '01' then
            YR := IntToStr(StrToIntDef(Copy(PAY_DT,1,4), 0)-1)
         else
            YR := Copy(PAY_DT,1,4);

         Parameters.ParamByName('YR').Value   := YR;
         Open;

         if RecordCount < 1 then
         begin
            wADOQuery.Destroy;
            exit;
         end;

         Result := FieldByName('USE_AMT').AsInteger - FieldByName('E_USE_AMT').AsInteger;
         tmo_OTH_WFARE := FieldByName('E_USE_AMT').AsInteger;

         wADOQuery.Destroy;
      except
          on E: Exception do
          begin
              wADOQuery.Destroy;
              ShowMessage('선택적 복지 내역 조회 Error' + #13#10 + '[' + E.Message + ']');
              Exit;
          end;
      end;
   end;

end;
{*----------------------------------------------------------------------------*
 *    결근일과 무급 휴가 조회함                                                *
 *----------------------------------------------------------------------------*}
procedure calc_except_WorkDays();
const
//  STDAYS = 21;
  STDAYS = 16;
var
  i: Integer;
  wADOQuery: TADOQuery;
begin
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GBDMS.ADOConnection1;
   with wADOQuery do
   begin
      try
         Sql.Clear;
         Sql.Text := ' SELECT a.ID,                                   '
                   + '        a.CLS_CD,                               '
                   + '        COUNT(*) CNT                            '
                   + '   FROM GAWRKSAT a,                             '
                   + '        GAWRKSDT b                              '
                   + '  WHERE a.ID     = b.ID                         '
                   + '    AND a.CLS_CD = b.CLS_CD                     '
                   + '    AND a.SDTE   = b.SDTE                       '
//                   + '    AND a.CLS_CD IN (''19'', ''05'')    '  // 무급휴가 (19-무급휴가, 05-결근)
                   + '    AND a.CLS_CD IN (''19'', ''05'', ''09'')    '    // 2010.01.01 생휴포함
                   + '    AND a.YN     = ''Y''                        '  // 결재가 된 것만
                   + '    AND a.ID     = :ID                          '
                   + '    AND b.DTE BETWEEN :SDTE AND :EDTE           '  // 전월 21일- 금월 20일
                   + '  GROUP BY a.ID, a.CLS_CD                       ';

         Parameters.ParamByName('ID').Value   := tsa_ID;
         Parameters.ParamByName('SDTE').Value := PAY_YM_1 + IntToStr(STDAYS);
         Parameters.ParamByName('EDTE').Value := PAY_YM   + IntToStr(STDAYS-1);

         Open;

         if RecordCount < 1 then
         begin
            wADOQuery.Destroy;
            exit;
         end;

         First;
         for i:=0 to RecordCount-1 do
         begin
            if Trim(FieldByName('CLS_CD').AsString) = '19' then
               tmo_UNPAY_DAYS := FieldByName('CNT').AsInteger
            else
               tmo_ABS_DAYS   := FieldByName('CNT').AsInteger;
            Next;
         end;

         wADOQuery.Destroy;
      except
          on E: Exception do
          begin
              wADOQuery.Destroy;
              ShowMessage('근태사항 조회 ERROR' + #13#10 + '[' + E.Message + ']');
              Exit;
          end;
      end;
   end;

end;

{*----------------------------------------------------------------------------*
 *    결근일과 무급 휴가 조회함                                                *
 *----------------------------------------------------------------------------*}
procedure calc_retro_days();
const
//  STDAYS = 21;
  STDAYS = 16;
var
  i: Integer;
  InDate: String;
  wADOQuery: TADOQuery;
begin
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GBDMS.ADOConnection1;
   with wADOQuery do
   begin
      try

         Sql.Clear;
         Sql.Text := '  SELECT ID, IN_HOSPI_DT  '
                   + '    FROM GBSALBCT         '
                   + '   WHERE ID = :ID         ';

         Parameters.ParamByName('ID').Value   := tsa_ID;

         Open;

         if RecordCount < 1 then
         begin
            wADOQuery.Destroy;
            exit;
         end;

         if (Copy(Trim(FieldByName('IN_HOSPI_DT').AsString),1,6) = PAY_YM_1) and
            (Copy(Trim(FieldByName('IN_HOSPI_DT').AsString),7,2) > IntToStr(STDAYS-1)) then
         begin
            InDate := Trim(FieldByName('IN_HOSPI_DT').AsString);

            tmo_RETRO_DAYS := DayOf(EndOfTheMonth(StrToDate(Copy(InDate,1,4) + '-' + Copy(InDate,5,2) + '-' + Copy(InDate,7,2)))) - StrToIntDef(Copy(InDate,7,2),0) + 1;
         end;

         wADOQuery.Destroy;
      except
          on E: Exception do
          begin
              wADOQuery.Destroy;
              ShowMessage('소급일 조회 ERROR' + #13#10 + '[' + E.Message + ']');
              Exit;
          end;
      end;
   end;
end;

{*----------------------------------------------------------------------------*
 *    근태와 관련이 있는 수당항목들을 구한다.                                 *
 *----------------------------------------------------------------------------*}
procedure get_guntae_ja();
begin

//* 휴일근무 수당  */
   tmo_HOLI_ALW := fn_get_holi_alw_ja();

//* 시간외근무 수당  */
   tmo_OT_ALW := fn_get_ot_alw_ja();

///// 이전에 50%까지만 적용됐으나 2010.01.01 이후부터 폐지
//   if (tmo_NORMAL_SAL * 0.5) < (tmo_HOLI_ALW + tmo_OT_ALW) then
//   begin
//      tmo_HOLI_ALW := 0;
//      tmo_OT_ALW   := cut_10(trunc(tmo_NORMAL_SAL * 0.5));
//   end;
/////////
end;


// =$A$3*1.5/209*K3

{*----------------------------------------------------------------------------*
 *   휴일근무 수당 계산 - 시간외 수당과 동일함                                *
 *----------------------------------------------------------------------------*}
function fn_get_holi_alw_ja(): Integer;
var
   i_return: Integer;
begin
   i_return := 0;
   i_NTMP1  := 0;
   i_FTMP1  := 0.000;


  //2013.09.23까지 사용본서장치는 휴일근무를 일수 개념이 아닌 시간개념으로 처리함
  // if ( tsa_OT_HOL_WK > 0) then

   if (tsa_OT_HOL_TM > 0) then //* 휴일근무시간이 있다면 */
   begin
       // (본봉 + 직제수당 + 장애인진료수당 + 가족수당 + 상여수당) * 1.5 / 184* 시간
       i_NTMP1 := tmo_NORMAL_SAL;

       i_FTMP1 := (i_NTMP1 * 1.5 / WORKINGTIMEMONTH);
       //i_NTMP1 := Trunc(i_FTMP1 * tsa_OT_HOL_WK * 0.1) * 10;
       i_NTMP1 := Trunc(i_FTMP1 * tsa_OT_HOL_TM * 0.1) * 10;

   end;

   i_return := i_NTMP1;

   Result := i_return;
end;

{*----------------------------------------------------------------------------*
 *   시간외근무 수당 계산                                                     *
 *----------------------------------------------------------------------------*}
function fn_get_ot_alw_ja(): Integer;
var
   i_return: Integer;
begin
   i_return := 0;
   i_NTMP1  := 0;
   i_FTMP1  := 0.000;

   if (tsa_OT_OVR_TM > 0) then //* 시간외근무시간이 있다면 */
   begin
       i_NTMP1 := tmo_NORMAL_SAL;

       i_FTMP1 := (i_NTMP1 * 1.5 / WORKINGTIMEMONTH);
       i_NTMP1 := Trunc(i_FTMP1 * tsa_OT_OVR_TM * 0.1) * 10;

//       i_NTMP1 := KRound(i_NTMP1);
   end;

   i_return := i_NTMP1;

   Result := i_return;
end;

function fn_get_BONBONG_ja(): Integer;
begin
   Result := fn_get_norsal();
end;

function fn_get_norsal(): Integer;
var
  wADOQuery: TADOQuery;
begin
   Result := 0;

   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GBDMS.ADOConnection1;
   with wADOQuery do
   begin
      try
         Sql.Clear;
         Sql.Text := ' SELECT A.NORMAL_SAL                     ' +
                     '   FROM GBMOSALTJ_FIX A                  ' +
                     '  WHERE A.ID = :ID                       ' +
                     //2013.09.09 연봉마스터와 해당 급여월의 년도로 갖고오면 될것같음-start//
                     '    AND A.YR = ''' + copy(PAY_DT,1,4) + '''   ' ;
                     //2013.09.09 연봉마스터와 해당 급여월의 년도로 갖고오면 될것같음-end//
                 {//2013.09.09까지 사용본 -start
                     '    AND A.YR = (SELECT MAX(YR)       ' +
                     '                  FROM GBMOSALTJ_FIX ' +
                     '                 WHERE ID = A.ID)    ' ;
                 //2013.09.09까지 사용본 -end}
         Parameters.ParamByName('ID').Value := tsa_ID;
         Open;

         Result := Fields[0].AsInteger;

         wADOQuery.Destroy;
      except
          on E: Exception do
          begin
              wADOQuery.Destroy;
              ShowMessage('연봉조회 ERROR' + #13#10 + '[' + E.Message + ']');
              Exit;
          end;
      end;
   end;
end;

function  fn_get_family(): Integer;      // 가족수당
var
  sBaiuja, sBuyang,sJA1,sJA2,sJA3 : Integer;
  s_JA :string;
begin                                                              ;
   tmo_SPSE := '';
   tmo_SPRT := 0;

   sBaiuja := 0;
   sBaiuja := fn_get_baiuja(tsa_ID, PAY_DT);
   if (sBaiuja > 0) then //*배우자이 1이상이면 */
   begin
      // tmo_SPSE := '1';
       tmo_FAMLY_ALW := fn_get_pynmmt_n('EK', '2');
       tmo_FAMLY_ALW := (tmo_FAMLY_ALW * sBaiuja);
   end;


 IF PAY_DT < '20180101' THEN
 BEGIN
   sBuyang := 0;
   sBuyang  := sBuyang + fn_get_buyang_n(tsa_ID, PAY_DT);
   tmo_SPRT := sBuyang;
    if (sBuyang > 0) then //*부양가족이 1이상이면 */
        begin
            if ((sBaiuja + sBuyang) > 5) then
                tmo_FAMLY_ALW := (tmo_FAMLY_ALW * (20000 * (5 - sBuyang)))  //2013.01.08 2012년까지 20000
            else
                tmo_FAMLY_ALW := tmo_FAMLY_ALW + (20000 * sBuyang);
        end;
   // Result := tmo_FAMLY_ALW ;
   // 2010.01.01 공무원로직을 따른다고 함.자녀 3인이상 일때 추가수당 30,000
     Result := tmo_FAMLY_ALW + fn_get_pynmmt_n('EK', fn_get_buyang_a_n(tsa_ID, PAY_DT));
 END ELSE
 BEGIN
  //2017.12.05 10:00 총무팀 오성진 선생님 요청 <개정 2017.01.06> 2018년부터 적용한다고 함.
  //자녀 중 첫째 20,000원, 둘째 60,000원, 셋째이상  100,000원 - 만나이 19세미만
  //배우자 자녀를 제외한 부양 가족 1명당 20,000원
  //2017년분 수작업( 인사 담당자 개정고시 누락으로 인한 소급)
   sBuyang := 0;
   sBuyang  := sBuyang + fn_get_buyang_n(tsa_ID, PAY_DT);
   tmo_SPRT := sBuyang;
    if (sBuyang > 0) then //*부양가족이 1이상이면 */
     begin
        tmo_FAMLY_ALW := tmo_FAMLY_ALW + (20000 * sBuyang);
     end;

    sJA1 :=0 ;
    sJA2 :=0 ;
    sJA3 :=0 ;

    s_JA := fn_get_buyang_a_ja(tsa_ID, PAY_DT ) ;

    if  s_JA <> '' then
    begin
     sJA1 :=StrToInt(copy(s_JA,1,1));
     sJA2 :=StrToInt(copy(s_JA,2,1));
     sJA3 :=StrToInt(copy(s_JA,3,1));
    end;

  {  if PAY_DT >= '20230101' then
    begin
      // 2023년 자녀수당 10,000 씩 인상
      Result := tmo_FAMLY_ALW + ((sJA1 * 30000) + (sJA2 * 70000) + (sJA3 * 110000));
    end else
    begin
      Result := tmo_FAMLY_ALW + ((sJA1 * 20000) + (sJA2 * 60000) + (sJA3 * 100000));
    end;
 END;}

     if PAY_DT >= '20250101' then         //2025.01.14 자녀수당 변경 -총무팀 김수민 요청
    begin
      // 2023년 자녀수당 10,000 씩 인상
      Result := tmo_FAMLY_ALW + ((sJA1 * 50000) + (sJA2 * 80000) + (sJA3 * 120000));
    end else
    begin
      Result := tmo_FAMLY_ALW + ((sJA1 * 30000) + (sJA2 * 70000) + (sJA3 * 110000));
    end;
 END;


   //2019.07.11 비과세 가족수당 추가 -start
   tmo_FAMLY_ALW_EM := fn_get_buyang_a_ja_bi(tsa_ID, PAY_DT ) ;
   //2019.07.11 비과세 가족수당 추가 -end


   { //2013.09.09까지 사용본 -start
   if (sBuyang > 0) then //*부양가족이 1이상이면 */
   begin
      tmo_FAMLY_ALW := tmo_FAMLY_ALW + (fn_get_pynmmt_n('EK', '1') * sBuyang);
   end;

   // 2010.01.01 자녀 3인이상 일때 추가수당 30,000
   Result := tmo_FAMLY_ALW + fn_get_pynmmt_n('EK', fn_get_buyang_a_n(tsa_ID, PAY_DT));
  //2013.09.09까지 사용본 -end }

end;


{*----------------------------------------------------------------------------*
   명절휴가비 구하기 - 일반직
   무조건 지급함
 *----------------------------------------------------------------------------*}
function fn_get_tvac_bon1_ja(): Integer;
begin
   Result := 0;
   // '01', '03', '07','16'   원장, 부원장, 진료부장, 치과의사직
   if ((Trim(tsa_JOBTYPE_CD) = '01') or
       (Trim(tsa_JOBTYPE_CD) = '03') or
       (Trim(tsa_JOBTYPE_CD) = '07') or
       (Trim(tsa_JOBTYPE_CD) = '16')) then       // 치과의사직
      Result := fn_get_pynmmt_n('E8', 'D')
   else
      Result := fn_get_pynmmt_n('E8', 'G');
end;

{*----------------------------------------------------------------------------*
   여름휴가비 구하기 - 일반직
   무조건 지급함
 *----------------------------------------------------------------------------*}
function fn_get_stvac_bon1_ja(): Integer;
begin
{
   Result := 0;
   // '01', '03', '07','16'   원장, 부원장, 진료부장, 치과의사직
   if ((Trim(tsa_JOBTYPE_CD) = '01') or
       (Trim(tsa_JOBTYPE_CD) = '03') or
       (Trim(tsa_JOBTYPE_CD) = '07') or
       (Trim(tsa_JOBTYPE_CD) = '16')) then       // 치과의사직
      Result := fn_get_pynmmt_n('E9', 'D')
   else
      Result := fn_get_pynmmt_n('E9', 'G');
}
   Result := 0;
   // '01', '03', '07','16'   원장, 부원장, 진료부장, 치과의사직
   if (Trim(tsa_JOBTYPE_CD) = '01') then
      Result := fn_get_pynmmt_n('E9', 'P')
   else if ((Trim(tsa_JOBTYPE_CD) = '03') or
            (Trim(tsa_JOBTYPE_CD) = '07') or
            (Trim(tsa_JOBTYPE_CD) = '16') or
                                                   //2100, 3100, 3200, 3300, 3400 (총무과장, 총무팀장, 원무팀장, 보건팀장, 간호팀장)
            (Trim(tsa_CU_DUTY_CD) = '2100') or
            (Trim(tsa_CU_DUTY_CD) = '3100') or
            (Trim(tsa_CU_DUTY_CD) = '3200') or
            (Trim(tsa_CU_DUTY_CD) = '3300') or
            (Trim(tsa_CU_DUTY_CD) = '3400')

           ) then       // 치과의사직, 혹은 팀장급
      Result := fn_get_pynmmt_n('E9', 'D')
   else
      Result := fn_get_pynmmt_n('E9', 'G');
end;

{*----------------------------------------------------------------------------*
 *   각종　공제액　계산처리 SECTION                                           *                                                                            *
 *      기타공제금                                                            *
 *----------------------------------------------------------------------------*}

procedure fn_calc_gongje_ja();
var
  tmp_duty:   Integer;
  tmp_family: Integer;
  tmp_oth5:   Integer;
  tmp_bns:    Integer;
begin
   tmo_DONAT_MONY := get_gDONAT_ja(); //*  기부금　１％공제  */
   tmp_duty   := 0;
   tmp_family := 0;
   tmp_oth5   := 0;
   tmp_bns    := 0;


{//2013.12.23까지 사용본-사용하지 않아보여서 막음 -start
   calc_except_WorkDays(); // 결근 및 무급휴가일수 계산
   calc_retro_days();      // 전달 20일 이후 입사자

   tmo_D_LAZY_DAYS := tsa_D_LAZY_DAYS; // 근태공제일수


///////// 결근, 무급휴가 계산

   if (tmo_D_LAZY_DAYS > 0) then     // 근태근무일수 차감
   begin
      tmo_D_LAZY_ALW := fn_get_ilhal_ja(-tmo_D_LAZY_ALW);
      tmp_duty    := tmp_duty   + fn_get_ilhal_su_duty(-tmo_D_LAZY_ALW);
//      tmp_family  := tmp_family + fn_get_ilhal_su_family(-tmo_D_LAZY_ALW);
      tmp_oth5    := tmp_oth5   + fn_get_ilhal_su_oth5(-tmo_D_LAZY_ALW);
      tmp_bns     := tmp_bns    + fn_get_ilhal_su_bns(-tmo_D_LAZY_ALW);
   end;

   if (tmo_ABS_DAYS > 0) then     //*  결근
   begin
      tmo_ABS_ALW := fn_get_ilhal_ja(-tmo_ABS_DAYS);
      tmp_duty    := tmp_duty   + fn_get_ilhal_su_duty(-tmo_ABS_DAYS);
//      tmp_family  := tmp_family + fn_get_ilhal_su_family(-tmo_ABS_DAYS);
      tmp_oth5    := tmp_oth5   + fn_get_ilhal_su_oth5(-tmo_ABS_DAYS);
      tmp_bns     := tmp_bns    + fn_get_ilhal_su_bns(-tmo_ABS_DAYS);
   end;

   if (tmo_UNPAY_DAYS > 0) then  //* 무급휴가
   begin
      tmo_UNPAY_ALW := fn_get_ilhal_ja(-tmo_UNPAY_DAYS);
      tmp_duty      := tmp_duty   + fn_get_ilhal_su_duty(-tmo_UNPAY_DAYS);
//      tmp_family    := tmp_family + fn_get_ilhal_su_family(-tmo_UNPAY_DAYS);
      tmp_oth5      := tmp_oth5   + fn_get_ilhal_su_oth5(-tmo_UNPAY_DAYS);
      tmp_bns       := tmp_bns    + fn_get_ilhal_su_bns(-tmo_UNPAY_DAYS);
   end;


   if (tmo_RETRO_DAYS > 0 ) then  // 소급
   begin
      tmo_RETRO_ALW := fn_get_ilhal_ja(tmo_RETRO_DAYS);
      tmp_duty      := tmp_duty   + fn_get_ilhal_su_duty(tmo_RETRO_DAYS);
//      tmp_family    := tmp_family + fn_get_ilhal_su_family(tmo_RETRO_DAYS);
      tmp_oth5      := tmp_oth5   + fn_get_ilhal_su_oth5(tmo_RETRO_DAYS);
      tmp_bns       := tmp_bns    + fn_get_ilhal_su_bns(-tmo_RETRO_DAYS);
   end;
//2013.12.23까지 사용본-사용하지 않아보여서 막음 -end}

//*  입사1개월 미만자 일할계산 처리 */
   if (tem_IN_HOSPI_YM = PAY_YM) then
   begin
      if (tem_IN_HOSPI_DD <> '01') then
         fn_calc_ilhal1_ja();
   end;


//퇴직자처리 일할 계산
   fn_calc_ilhal3_ja();

   //* 기타계산처리 */
   fn_calc_kita_ja();


   //tmo_PYMT_BON  := tmo_PYMT_HUND + tmo_ABS_ALW + tmo_UNPAY_ALW + tmo_RETRO_ALW + tmo_D_LAZY_ALW;
   tmo_PYMT_BON  := tmo_PYMT_BON + tmo_ABS_ALW + tmo_UNPAY_ALW + tmo_RETRO_ALW + tmo_D_LAZY_ALW;
   tmo_DUTY_ALW  := tmo_DUTY_ALW  + tmp_duty;
   tmo_FAMLY_ALW := tmo_FAMLY_ALW + tmp_family;
   tmo_OTH5_ALW  := tmo_OTH5_ALW  + tmp_oth5;
   tmo_BNS_ALW   := tmo_BNS_ALW   + tmp_bns;
///////////////////////////////////

end;


{*----------------------------------------------------------------------------*
 *   개인별 공제사항을 공제한다.( 개인별 공제 )                               *
 *----------------------------------------------------------------------------*}

procedure get_gETC_ja();
begin

end;

{*----------------------------------------------------------------------------*
 *   결근자 본봉계산                                                          *
 *----------------------------------------------------------------------------*}

function fn_get_ilhal_ja(aDays: Integer): Integer;
begin
   i_NTMP1  := 0;

   i_NTMP1  := Trunc(tmo_PYMT_HUND / NOR_WORKING_DAYS);    //본봉/30 * 결근일수
   i_NTMP1  := (i_NTMP1 * aDays);
   Result   := cut_10(i_NTMP1);
end;

{*----------------------------------------------------------------------------*
 *   결근자 수당계산
 *----------------------------------------------------------------------------*}
function fn_get_ilhal_su_duty(aDays: Integer): Integer;
var
  tmpInt: Longint;
begin
   Result := 0;

   if tmo_DUTY_ALW > 0 then
   begin
   // 직책수당
      tmpInt := Trunc(tmo_DUTY_ALW / NOR_WORKING_DAYS);    //본봉/30 * 결근일수
      tmpInt := (tmpInt * aDays);
      Result := cut_10(tmpInt);
   end;
end;

function fn_get_ilhal_su_family(aDays: Integer): Integer;
var
  tmpInt: Longint;
begin
   Result := 0;

   if tmo_FAMLY_ALW > 0 then
   begin
   // 가족수당
      tmpInt  := Trunc(tmo_FAMLY_ALW / NOR_WORKING_DAYS);    //본봉/30 * 결근일수
      tmpInt  := (tmpInt * aDays);
      Result  := cut_10(tmpInt);
   end;
end;

function fn_get_ilhal_su_oth5(aDays: Integer): Integer;
var
  tmpInt: Longint;
begin
   Result := 0;

   if tmo_OTH5_ALW > 0 then
   begin
   // 장애인진료수당
      tmpInt  := Trunc(tmo_OTH5_ALW / NOR_WORKING_DAYS);    //본봉/30 * 결근일수
      tmpInt  := (tmpInt * aDays);
      Result  := cut_10(tmpInt);
   end;
end;

function fn_get_ilhal_su_bns(aDays: Integer): Integer;
var
  tmpInt: Longint;
begin
   Result := 0;

   if tmo_BNS_ALW > 0 then
   begin
   // 장애인진료수당
      tmpInt  := Trunc(tmo_BNS_ALW / NOR_WORKING_DAYS);    //본봉/30 * 결근일수
      tmpInt  := (tmpInt * aDays);
      Result  := cut_10(tmpInt);
   end;
end;

procedure fn_get_absent_su_ja();
var
  i_return: Integer;
  tmpInt: Longint;
begin
   i_return := 0;

   if tmo_DUTY_ALW > 0 then
   begin
   // 직책수당
      tmpInt  := Trunc(tmo_DUTY_ALW / NOR_WORKING_DAYS);    //본봉/30 * 결근일수
      tmpInt  := (tmpInt * (tmo_ABS_DAYS + tmo_UNPAY_DAYS));
      tmpInt  := cut_10(tmpInt);
      tmo_DUTY_ALW := tmo_DUTY_ALW - tmpInt;
   end;
{
   if tmo_FAMLY_ALW > 0 then
   begin
   // 가족수당
      tmpInt  := Trunc(tmo_FAMLY_ALW / NOR_WORKING_DAYS);    //본봉/30 * 결근일수
      tmpInt  := (tmpInt * (tmo_ABS_DAYS + tmo_UNPAY_DAYS));
      tmpInt  := cut_10(tmpInt);
      tmo_FAMLY_ALW := tmo_FAMLY_ALW - tmpInt;
   end;
}
   if tmo_OTH5_ALW > 0 then
   begin
   // 장애인진료수당
      tmpInt  := Trunc(tmo_OTH5_ALW / NOR_WORKING_DAYS);    //본봉/30 * 결근일수
      tmpInt  := (tmpInt * (tmo_ABS_DAYS + tmo_UNPAY_DAYS));
      tmpInt  := cut_10(tmpInt);
      tmo_OTH5_ALW := tmo_OTH5_ALW - tmpInt;
   end;

   if tmo_BNS_ALW > 0 then
   begin
   // 장애인진료수당
      tmpInt  := Trunc(tmo_BNS_ALW / NOR_WORKING_DAYS);    //본봉/30 * 결근일수
      tmpInt  := (tmpInt * (tmo_ABS_DAYS + tmo_UNPAY_DAYS));
      tmpInt  := cut_10(tmpInt);
      tmo_BNS_ALW := tmo_BNS_ALW - tmpInt;
   end;

end;

{*----------------------------------------------------------------------------*
 *      상여금 계산 - 장애인치과 병원에는 1년에 한번 상여 지급
 *----------------------------------------------------------------------------*}

function fn_calc_bonus_ja(): Integer;
const
  MonthInYear = 12;
var
  wADOQuery: TADOQuery;
  DestYr:     String;
  WorkedMonths: Integer;
  WorkingRateInYear: Double;
begin
   Result := 0;

   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GBDMS.ADOConnection1;
   with wADOQuery do
   begin
      try
         Sql.Clear;
         Sql.Text := ' SELECT A.YR, A.BNS                  ' +
                     '   FROM GBMOSALTJ_FIX A              ' +
                     '  WHERE A.ID = :ID                   ' +
                     '    AND A.YR = (SELECT MAX(YR)       ' +
                     '                  FROM GBMOSALTJ_FIX ' +
                     '                 WHERE ID = A.ID)    ' ;
         Parameters.ParamByName('ID').Value := tsa_ID;
         Open;

         Result := FieldByName('BNS').AsInteger;
         DestYr := Trim(FieldByName('YR').AsString);
         wADOQuery.Destroy;
      except
          on E: Exception do
          begin
              wADOQuery.Destroy;
              ShowMessage('상여금조회 ERROR' + #13#10 + '[' + E.Message + ']');
              Exit;
          end;
      end;
   end;

   tmo_BNS := Result;

   if (Copy(Trim(tsa_IN_HOSPI_DT),1,4) < DestYr) then exit;
   if (Trim(DestYr) = '') or (Trim(tsa_IN_HOSPI_DT) = '') then exit;
   WorkedMonths := MonthInYear - StrToIntDef(Copy(Trim(tsa_IN_HOSPI_DT),5,2),0) + 1;

   WorkingRateInYear := Ceil(WorkedMonths / MonthInYear);

   tmo_BNS := cut_10(Trunc(tmo_BNS * WorkingRateInYear));

   Result := tmo_BNS;
end;

procedure Proce_calc_kita_ja();
var
last_mon :String ;
rQuery: TADOQuery;
begin
    tmo_SPARE_1    := tsa_SPARE_1;          // 장기요양보험
    tmo_SPARE_2    := tsa_SPARE_2;          // 의료보험
    //2013.04.08 건보료전체 추가 -start
    tmo_CAREINS_MN :=   tsa_SPARE_1 +  tsa_SPARE_2 ;
    //2013.04.08 건보료전체 추가 -end
    tmo_NPEN_MONY  := tsa_NPEN_MONY;        // 국민연금

// 2021.05.07 오성진, 김은성샘 고용보험료 정액으로 넣겠다. 기존 고용보험료 계산 로직 안타게...0원으로 해달라..
//    tmo_EMP_INS    := fn_get_emp_ja();      // 고용보험료계산
    tmo_EMP_INS    := 0; // 고용보험료계산


  //생휴공제되도록 -start  통상임금의 1/30 차감
  //2020.01.10 오성진선생님 요청 기본급 1/30 차감 -start
  //제34조(휴가기간 중의 보수) 이 지침에 의한 휴가기간은 유급으로 한다.
  //다만, 제32조 제4호의 휴가는 무급으로 하고, 사용 시 월 기본급의 30분의 1에 해당하는 금액을 확정하여 공제한다.


    last_mon := Copy(getBeForeMonth('-1', PAY_DT), 1, 6) ;
    rQuery :=  TADOQuery.Create(Application);
    rQuery.Connection := GBDMS.ADOConnection1;
     With rQuery Do Begin
       Close;
       SQL.Clear;
       SQl.Add(' SELECT ID, (count(DTE)) co                           ');
       SQl.Add('  FROM GAWRKSDT                                       ');
       SQl.Add('  WHERE  ID = ''' + tsa_ID + '''                      ');
       SQl.Add('    AND  CLS_CD =''09''                               ');
       SQl.Add('    AND  substring(DTE,1,6)=''' + Trim(last_mon)+ ''' ');
       SQl.Add(' GROUP BY ID                                          ');
       OPEN ;
        If rQuery.RecordCount > 0 Then
         Begin
         //tmo_OTH_D_MN2  :=trunc((tmo_NORMAL_SAL/30)); //2020.01.10까지 사용분
         tmo_OTH_D_MN2  :=trunc((tmo_PYMT_BON/30));
         tmo_OTH_D_MN2  :=cut_10(tmo_OTH_D_MN2);
         End
        Else
          tmo_OTH_D_MN2 :=tmo_OTH_D_MN2 ;
     End;
    rQuery.Destroy;
    //생휴공제되도록 -end
    //2020.01.10 오성진선생님 요청 기본급 1/30 차감 -end

end;

procedure fn_calc_kita_ja();
var
    wk_day, tot_day: Integer;
    prate: Real;
    i_base_0, i_base_1 ,i_base_2 : Integer;
    last_day  :string;
begin
    i_base_0 := 0; //* i_base_0 -> 급여지급월 금액       */
    i_base_1 := 0; //* i_base_1 -> 급여 지급 전월 금액   */
    i_base_2 := 0;


   {*--------------------------------------------------------------------*
   * 감봉，대기자　급여처리                                              *
   *  １．고정급여，상여금，특별상여금，체력단련비 장기근속수당　９０％．*
   *　２．특근수당，복리후생적급여（급식，교통，학자금）１００％　　　   *
   *---------------------------------------------------------------------*}
    if ((Trim(tsa_WK_CUT_CLS) <> '') or //감봉
        (Trim(tsa_WK_SSP_CLS) <> '')) then //정직
    begin
      //* 상여,특별상여,체력단련비,정근수당,성과급의 90% */
        if ((Trim(tsa_WK_CUT_TDT) > PAY_DT) or
            (Trim(tsa_WK_SSP_TDT) > PAY_DT)) then
        begin
            tmo_PYMT_BON   := cut_10(Trunc(tmo_PYMT_BON  * 0.9) + 5);
            tmo_DUTY_ALW   := cut_10(Trunc(tmo_DUTY_ALW  * 0.9) + 5);
            tmo_JOB_ALW    := cut_10(Trunc(tmo_JOB_ALW   * 0.9) + 5);
            tmo_TRT_ALW    := cut_10(Trunc(tmo_TRT_ALW   * 0.9) + 5);
            tmo_PRTRT_ALW  := cut_10(Trunc(tmo_PRTRT_ALW * 0.9) + 5);
            tmo_TECH_ALW   := cut_10(Trunc(tmo_TECH_ALW  * 0.9) + 5);
            tmo_MNTR_ALW   := cut_10(Trunc(tmo_MNTR_ALW  * 0.9) + 5);
            tmo_SPEC_ALW   := cut_10(Trunc(tmo_SPEC_ALW  * 0.9) + 5);
            tmo_SP_C_ALW   := cut_10(Trunc(tmo_SP_C_ALW  * 0.9) + 5);
            tmo_SP_E_ALW   := cut_10(Trunc(tmo_SP_E_ALW  * 0.9) + 5);
            tmo_AUDT_ALW   := cut_10(Trunc(tmo_AUDT_ALW  * 0.9) + 5);
            tmo_SEC_ALW    := cut_10(Trunc(tmo_SEC_ALW   * 0.9) + 5);
            tmo_FXMN_ALW   := cut_10(Trunc(tmo_FXMN_ALW  * 0.9) + 5);
            tmo_LTERM_ALW  := cut_10(Trunc(tmo_LTERM_ALW * 0.9) + 5);
            tmo_LVSPRT_ALW := cut_10(Trunc(tmo_LVSPRT_ALW* 0.9) + 5);
            tmo_FAMLY_ALW  := cut_10(Trunc(tmo_FAMLY_ALW * 0.9) + 5);
            tmo_DNGR_ALW   := cut_10(Trunc(tmo_DNGR_ALW  * 0.9) + 5);
            tmo_DWOO_ALW   := cut_10(Trunc(tmo_DWOO_ALW  * 0.9) + 5);
            tmo_OTH3_ALW   := cut_10(Trunc(tmo_OTH3_ALW  * 0.9) + 5);
            tmo_OTHER_PY1  := cut_10(Trunc(tmo_OTHER_PY1 * 0.9) + 5);
            tmo_OTHER_PY2  := cut_10(Trunc(tmo_OTHER_PY2 * 0.9) + 5);
            tmo_BNS        := cut_10(Trunc(tmo_BNS       * 0.9) + 5);
            tmo_SPC_BNS    := cut_10(Trunc(tmo_SPC_BNS   * 0.9) + 5);
            tmo_PTRAIN_MN  := cut_10(Trunc(tmo_PTRAIN_MN * 0.9) + 5);
            tmo_ATT_ALW    := cut_10(Trunc(tmo_ATT_ALW   * 0.9) + 5);
            tmo_INCNTIV    := cut_10(Trunc(tmo_INCNTIV   * 0.9) + 5);
            tmo_PRMT_ALW   := 0; //*업무보조비    */
            tmo_SP_P_ALW   := 0; //*별정업무보조비*/
            tmo_PTM_OTPY   := 0; //*시간제ＯＴ수당*/
            tmo_NOREST_ALW := 0; //*연월차수당    */
        end;
    end;

  //2014.04.07 장치병원 산전후

    IF (Trim(tsa_WK_OTH1) = '0214') or (Trim(tsa_WK_OTH1) = '0241') THEN //*산전휴직.*/
    BEGIN
     If (copy(tsa_WK_OTH1_FDT,1,6) = copy(PAY_DT,1,6)) Or
        (copy(get_NextMonth(tsa_WK_OTH1_FDT, '1'),1,6) = copy(PAY_DT,1,6))   Or
        (copy(get_NextMonth(tsa_WK_OTH1_FDT, '2'),1,6) = copy(PAY_DT,1,6))   Or
        (copy(get_NextMonth(tsa_WK_OTH1_FDT, '3'),1,6) = copy(PAY_DT,1,6))   Then
       Begin
       i_base_0 := (tmo_PYMT_HUND);
       i_base_1 := fn_get_WK_OTH1_ago(get_BeForeMonth('1'));
       i_base_2 := fn_get_WK_OTH1_ago(get_BeForeMonth('2'));

         //전달과 전전달의 (기본월액 - 135만원 =기본급 =0)이란것은 2달치 월급이 다 나갔단 얘기임
         if (i_base_1 = 0) and (i_base_2 = 0) then
           begin
             tmo_PYMT_BON  := 0;
             tmo_PYMT_HUND := 0;
             tmo_FAMLY_ALW := 0;
             tmo_OTH5_ALW  := 0;
             tmo_BNS_ALW   := 0;
             tmo_DUTY_ALW  := 0;
             tmo_LTERM_ALW := 0;
           end
         else  if (i_base_1  = 1 ) then
           begin
           end
         else
           begin
             tmo_PYMT_BON := tmo_PYMT_BON -1350000 ;
           end;
       End;
    END;
{
   //*---------------------------------------------------------------------*
   //*     산전후휴가(0214)
   //*   　１．기본급,상여금,윽수급여 전액 지급
   //*   　２．복리후생비 전액 지급
   //*   　３．교통보조금 미지급
   //*---------------------------------------------------------------------*


    IF (Trim(tsa_WK_OTH1) = '0214') or (Trim(tsa_WK_OTH1) = '0241') THEN //*산전휴직.*/
    BEGIN
      //지급일자가 종료월

        tsa_WK_OTH1_MDT := get_NextDay(tsa_WK_OTH1_FDT, '59');

        if tsa_WK_OTH1_MDT > PAY_DT then
        Begin
            if PAY_DT > tsa_WK_OTH1_MDT then
            begin
                tmo_PYMT_BON    := 0; //*02*/
                tmo_DUTY_ALW    := 0; //*03*/
                tmo_JOB_ALW     := 0; //*04*/
                tmo_TRT_ALW     := 0; //*05*/
                tmo_PRTRT_ALW   := 0; //*06*/
                tmo_TECH_ALW    := 0; //*07*/
                tmo_MNTR_ALW    := 0; //*08*/
                tmo_SPEC_ALW    := 0; //*09*/
                tmo_SP_E_ALW    := 0; //**/
                tmo_AUDT_ALW    := 0; //*10*/
                tmo_SEC_ALW     := 0; //*11*/
                tmo_FXMN_ALW    := 0; //*13*/
                tmo_LTERM_ALW   := 0; //*14*/
                tmo_LVSPRT_ALW  := 0; //*15*/

                tmo_FAMLY_ALW   := 0; //*18*/
                tmo_DNGR_ALW    := 0; //*19*/
                tmo_DWOO_ALW    := 0; //*20*/
                tmo_OTH2_ALW    := 0; //*21*/
                tmo_OTH3_ALW    := 0; //*22*/
                tmo_OTHER_PY1   := 0; //*23*/
                tmo_OTHER_PY2   := 0; //*24*/
                tmo_OTHER_PY3   := 0;
                tmo_SP_P_ALW    := 0;

                tmo_INCNTIV     := 0; //*38*/

                tmo_MEAL_SPRT_M := 0; //*급식보조비    */
                tmo_TRAF_SPRT_M := 0; //*교통보조비    */
                tmo_TEEN_FEE    := 0; //*중고학자금
                tmo_UNIV_SPRT   := 0; //*대학학비보조
            end
            else if (Copy(tsa_WK_OTH1_MDT, 1, 6) = Copy(PAY_DT, 1, 6)) then
            begin
                    wk_day := StrToInt(Copy(tsa_WK_OTH1_MDT, 7, 2));
                    tot_day := NOR_WORKING_DAYS;
                    prate   := (wk_day / tot_day);

             //* 2번 방부터 26번 방까지 일할계산 */
                    tmo_PYMT_BON := cut_10(Trunc(tmo_PYMT_BON * prate) + 5);
             //*본봉                 */
                    tmo_DUTY_ALW := cut_10(Trunc(tmo_DUTY_ALW * prate) + 5);
             //*직책수당             */
                    tmo_JOB_ALW := cut_10(Trunc(tmo_JOB_ALW * prate) + 5);
             //*직무수당             */
                    tmo_TRT_ALW := cut_10(Trunc(tmo_TRT_ALW * prate) + 5);
             //*진료수당             */
                    tmo_PRTRT_ALW := cut_10(Trunc(tmo_PRTRT_ALW * prate) + 5);
             //*지정진료수당         */
                    tmo_TECH_ALW := cut_10(Trunc(tmo_TECH_ALW * prate) + 5);
             //*기술수당             */
                    tmo_MNTR_ALW := cut_10(Trunc(tmo_MNTR_ALW * prate) + 5);
             //*출납수당             */
                    tmo_SPEC_ALW := cut_10(Trunc(tmo_SPEC_ALW * prate) + 5);
             //*별정(직책    )수당   */
                    tmo_SP_P_ALW := cut_10(Trunc(tmo_SP_P_ALW * prate) + 5);
             //*별정(업무보조)수당   */
                    tmo_SP_E_ALW := cut_10(Trunc(tmo_SP_E_ALW * prate) + 5);
             //*별정(전문직  )수당   */
                    tmo_AUDT_ALW := cut_10(Trunc(tmo_AUDT_ALW * prate) + 5);
             //*감사수당             */
                    tmo_SEC_ALW := cut_10(Trunc(tmo_SEC_ALW * prate) + 5);
             //*비서수당             */
             //tmo_LDR_ALW      := cut_10( Trunc( tmo_LDR_ALW     * prate ) + 5 ) ;  //*반장수당             */
                    tmo_FXMN_ALW := cut_10(Trunc(tmo_FXMN_ALW * prate) + 5);
             //*정액수당             */
                    tmo_LTERM_ALW := cut_10(Trunc(tmo_LTERM_ALW * prate) + 5);
             //*장기근속수당         */
                    tmo_LVSPRT_ALW := cut_10(Trunc(tmo_LVSPRT_ALW * prate) + 5);
             //*가계보조수당         */
                    tmo_MEAL_SPRT_M := cut_10(Trunc(tmo_MEAL_SPRT_M * prate) + 5);
             //*급식보조비           */
                    tmo_TRAF_SPRT_M := cut_10(Trunc(tmo_TRAF_SPRT_M * prate) + 5);
             //*교통보조비           */
                    tmo_FAMLY_ALW := cut_10(Trunc(tmo_FAMLY_ALW * prate) + 5);
             //*가족수당             */
                    tmo_DNGR_ALW := cut_10(Trunc(tmo_DNGR_ALW * prate) + 5);
             //*위험수당             */
                    tmo_DWOO_ALW := cut_10(Trunc(tmo_DWOO_ALW * prate) + 5);
             //*대우수당             */
             //tmo_OTH1_ALW     := cut_10( Trunc( tmo_OTH1_ALW    * prate ) + 5 ) ;  //*대민업무지원비            */
             //tmo_OTH2_ALW := cut_10(Trunc(tmo_OTH2_ALW * prate) + 5);
             //*기타수당2 =>보건수당            */
                    tmo_OTH3_ALW := cut_10(Trunc(tmo_OTH3_ALW * prate) + 5);
             //*기타수당3            */
                    tmo_OTHER_PY1 := cut_10(Trunc(tmo_OTHER_PY1 * prate) + 5);
             //*기타지급1            */
                    tmo_OTHER_PY2 := cut_10(Trunc(tmo_OTHER_PY2 * prate) + 5);
             //*기타지급2            */
                    tmo_TEEN_FEE := cut_10(Trunc(tmo_TEEN_FEE * prate) + 5);
             //*중고학자금           */
                    tmo_UNIV_SPRT := cut_10(Trunc(tmo_UNIV_SPRT * prate) + 5);
             //*대학학비보조         */
                    tmo_PRMT_ALW := cut_10(Trunc(tmo_PRMT_ALW * prate) + 5);
             //*업무보조비           */
                    tmo_HOLI_ALW := cut_10(Trunc(tmo_HOLI_ALW * prate) + 5);
             //*휴일근무수당         */
                    tmo_OT_ALW := cut_10(Trunc(tmo_OT_ALW * prate) + 5);
             //*시간외수당           */
                    tmo_NGT_ALW := cut_10(Trunc(tmo_NGT_ALW * prate) + 5);
             //*야간근무수당         */
                    tmo_NNGT_ALW := cut_10(Trunc(tmo_NNGT_ALW * prate) + 5);
             //*통상야근수당         */
                    tmo_PTM_PTMPY := cut_10(Trunc(tmo_PTM_PTMPY * prate) + 5);
             //*시간제시간급         */
                    tmo_PTM_OTPY := cut_10(Trunc(tmo_PTM_OTPY * prate) + 5);

             //*보육수당 일할계산 항목으로 분류 2007-10-12 신정선         */
                tmo_HEALTH_ALW := cut_10(Trunc(tmo_HEALTH_ALW * prate) + 5);

             //*연월차수당           */
                    tmo_TVAC_WKALW := cut_10(Trunc(tmo_TVAC_WKALW * prate) + 5);
             //*명절근무수당         */
                    tmo_JD_ALW := cut_10(Trunc(tmo_JD_ALW * prate) + 5);   // 전담수당 일할계산 추가. 2009.03.12.

            end;
        End
        Else
        Begin
         // 급여지급일자가 종료일자 보다 크고 지급월 이전일경우만 지급을 한다.  2006-04-11
            if (Copy(tsa_WK_OTH1_TDT, 1, 6) = Copy(PAY_DT, 1, 6)) and (Copy(tsa_WK_OTH1_TDT, 7, 2) <> '31') then
            begin
                wk_day  := NOR_WORKING_DAYS - StrToInt(Copy(tsa_WK_OTH1_TDT, 7, 2));

                tot_day := NOR_WORKING_DAYS;
                prate   := (wk_day / tot_day);

             //* 2번 방부터 26번 방까지 일할계산 */
                tmo_PYMT_BON := cut_10(Trunc(tmo_PYMT_BON * prate) + 5);
             //*본봉                 */
                tmo_DUTY_ALW := cut_10(Trunc(tmo_DUTY_ALW * prate) + 5);
             //*직책수당             */
                tmo_JOB_ALW := cut_10(Trunc(tmo_JOB_ALW * prate) + 5);
             //*직무수당             */
                tmo_TRT_ALW := cut_10(Trunc(tmo_TRT_ALW * prate) + 5);
             //*진료수당             */
                tmo_PRTRT_ALW := cut_10(Trunc(tmo_PRTRT_ALW * prate) + 5);
             //*지정진료수당         */
                tmo_TECH_ALW := cut_10(Trunc(tmo_TECH_ALW * prate) + 5);
             //*기술수당             */
                tmo_MNTR_ALW := cut_10(Trunc(tmo_MNTR_ALW * prate) + 5);
             //*출납수당             */
                tmo_SPEC_ALW := cut_10(Trunc(tmo_SPEC_ALW * prate) + 5);
             //*업무지원비 350,000원 2006년도 9월 임단협 결정사항(2006.12.07 업무지원비 350,000원 일할계산항목이 아니다.)*/
             // tmo_SP_C_ALW := cut_10(Trunc(tmo_SP_C_ALW * prate) + 5);
             //*별정(직책    )수당   */
                tmo_SP_P_ALW := cut_10(Trunc(tmo_SP_P_ALW * prate) + 5);
             //*별정(업무보조)수당   */
                tmo_SP_E_ALW := cut_10(Trunc(tmo_SP_E_ALW * prate) + 5);
             //*별정(전문직  )수당   */
                tmo_AUDT_ALW := cut_10(Trunc(tmo_AUDT_ALW * prate) + 5);
             //*감사수당             */
                tmo_SEC_ALW := cut_10(Trunc(tmo_SEC_ALW * prate) + 5);
             //*비서수당             */
            //tmo_LDR_ALW      := cut_10( Trunc( tmo_LDR_ALW     * prate ) + 5 ) ;  //*반장수당             */
                tmo_FXMN_ALW := cut_10(Trunc(tmo_FXMN_ALW * prate) + 5);
             //*정액수당             */
                tmo_LTERM_ALW := cut_10(Trunc(tmo_LTERM_ALW * prate) + 5);
             //*장기근속수당         */
                tmo_LVSPRT_ALW := cut_10(Trunc(tmo_LVSPRT_ALW * prate) + 5);
             //*가계보조수당         */
                tmo_MEAL_SPRT_M := cut_10(Trunc(tmo_MEAL_SPRT_M * prate) + 5);
             //*급식보조비           */
                tmo_TRAF_SPRT_M := cut_10(Trunc(tmo_TRAF_SPRT_M * prate) + 5);
             //*교통보조비           */
                tmo_FAMLY_ALW := cut_10(Trunc(tmo_FAMLY_ALW * prate) + 5);
             //*가족수당             */
                tmo_DNGR_ALW := cut_10(Trunc(tmo_DNGR_ALW * prate) + 5);
             //*위험수당             */
                tmo_DWOO_ALW := cut_10(Trunc(tmo_DWOO_ALW * prate) + 5);
             //*대우수당             */
            //tmo_OTH1_ALW     := cut_10( Trunc( tmo_OTH1_ALW    * prate ) + 5 ) ;  //*대민업무지원비            */
             //tmo_OTH2_ALW := cut_10(Trunc(tmo_OTH2_ALW * prate) + 5);
             //*기타수당2 =>보건수당            */
                tmo_OTH3_ALW := cut_10(Trunc(tmo_OTH3_ALW * prate) + 5);
             //*기타수당3            */
                tmo_OTHER_PY1 := cut_10(Trunc(tmo_OTHER_PY1 * prate) + 5);
             //*기타지급1            */
                tmo_OTHER_PY2 := cut_10(Trunc(tmo_OTHER_PY2 * prate) + 5);
             //*기타지급2            */
                tmo_TEEN_FEE := cut_10(Trunc(tmo_TEEN_FEE * prate) + 5);
             //*중고학자금           */
                tmo_UNIV_SPRT := cut_10(Trunc(tmo_UNIV_SPRT * prate) + 5);
             //*대학학비보조         */
                tmo_PRMT_ALW := cut_10(Trunc(tmo_PRMT_ALW * prate) + 5);
             //*업무보조비           */
                tmo_HOLI_ALW := cut_10(Trunc(tmo_HOLI_ALW * prate) + 5);
             //*휴일근무수당         */
                tmo_OT_ALW := cut_10(Trunc(tmo_OT_ALW * prate) + 5);
             //*시간외수당           */
                tmo_NGT_ALW := cut_10(Trunc(tmo_NGT_ALW * prate) + 5);
             //*야간근무수당         */
                tmo_NNGT_ALW := cut_10(Trunc(tmo_NNGT_ALW * prate) + 5);
             //*통상야근수당         */
                tmo_PTM_PTMPY := cut_10(Trunc(tmo_PTM_PTMPY * prate) + 5);
             //*시간제시간급         */
                tmo_PTM_OTPY := cut_10(Trunc(tmo_PTM_OTPY * prate) + 5);

             //*보육수당 일할계산 항목으로 분류 2007-10-12 신정선         */
                if (Trim(tsa_WK_SUS_CLS) = '1301') and (Trim(tsa_WK_SUS_FDT) = get_NextDay(tsa_WK_OTH1_TDT, '1')) then
                begin
                    tmo_HEALTH_ALW := 0;
                end
                else
                begin
                    tmo_HEALTH_ALW := cut_10(Trunc(tmo_HEALTH_ALW * prate) + 5);
                end;

                tmo_TVAC_WKALW := cut_10(Trunc(tmo_TVAC_WKALW * prate) + 5);
             //*명절근무수당         */
                tmo_JD_ALW := cut_10(Trunc(tmo_JD_ALW * prate) + 5);   // 전담수당 일할계산 추가. 2009.03.12.
            end
            else
            if (Copy(tsa_WK_OTH1_MDT, 1, 6) = Copy(PAY_DT, 1, 6)) then
            begin
                    wk_day := StrToInt(Copy(tsa_WK_OTH1_MDT, 7, 2));
                //wk_day := day_between(DateToStr2(EndOfTheMonth(StrToDate2(PAY_DT))), tsa_WK_OTH1_TDT);

                    tot_day := NOR_WORKING_DAYS;
                    prate := (wk_day / tot_day);

             //* 2번 방부터 26번 방까지 일할계산 */
                    tmo_PYMT_BON := cut_10(Trunc(tmo_PYMT_BON * prate) + 5);
             //*본봉                 */
                    tmo_DUTY_ALW := cut_10(Trunc(tmo_DUTY_ALW * prate) + 5);
             //*직책수당             */
                    tmo_JOB_ALW := cut_10(Trunc(tmo_JOB_ALW * prate) + 5);
             //*직무수당             */
                    tmo_TRT_ALW := cut_10(Trunc(tmo_TRT_ALW * prate) + 5);
             //*진료수당             */
                    tmo_PRTRT_ALW := cut_10(Trunc(tmo_PRTRT_ALW * prate) + 5);
             //*지정진료수당         */
                    tmo_TECH_ALW := cut_10(Trunc(tmo_TECH_ALW * prate) + 5);
             //*기술수당             */
                    tmo_MNTR_ALW := cut_10(Trunc(tmo_MNTR_ALW * prate) + 5);
             //*출납수당             */
                    tmo_SPEC_ALW := cut_10(Trunc(tmo_SPEC_ALW * prate) + 5);
             //*업무지원비 350,000원 2006년도 9월 임단협 결정사항(2006.12.07 업무지원비 350,000원 일할계산항목이 아니다.)*/
//                    tmo_SP_C_ALW := cut_10(Trunc(tmo_SP_C_ALW * prate) + 5);
             //*별정(직책    )수당   */
                    tmo_SP_P_ALW := cut_10(Trunc(tmo_SP_P_ALW * prate) + 5);
             //*별정(업무보조)수당   */
                    tmo_SP_E_ALW := cut_10(Trunc(tmo_SP_E_ALW * prate) + 5);
             //*별정(전문직  )수당   */
                    tmo_AUDT_ALW := cut_10(Trunc(tmo_AUDT_ALW * prate) + 5);
             //*감사수당             */
                    tmo_SEC_ALW := cut_10(Trunc(tmo_SEC_ALW * prate) + 5);
             //*비서수당             */
           //tmo_LDR_ALW      := cut_10( Trunc( tmo_LDR_ALW     * prate ) + 5 ) ;  //*반장수당             */
                    tmo_FXMN_ALW := cut_10(Trunc(tmo_FXMN_ALW * prate) + 5);
             //*정액수당             */
                    tmo_LTERM_ALW := cut_10(Trunc(tmo_LTERM_ALW * prate) + 5);
             //*장기근속수당         */
                    tmo_LVSPRT_ALW := cut_10(Trunc(tmo_LVSPRT_ALW * prate) + 5);
             //*가계보조수당         */
                    tmo_MEAL_SPRT_M := cut_10(Trunc(tmo_MEAL_SPRT_M * prate) + 5);
             //*급식보조비           */
                    tmo_TRAF_SPRT_M := cut_10(Trunc(tmo_TRAF_SPRT_M * prate) + 5);
             //*교통보조비           */
                    tmo_FAMLY_ALW := cut_10(Trunc(tmo_FAMLY_ALW * prate) + 5);
             //*가족수당             */
                    tmo_DNGR_ALW := cut_10(Trunc(tmo_DNGR_ALW * prate) + 5);
             //*위험수당             */
                    tmo_DWOO_ALW := cut_10(Trunc(tmo_DWOO_ALW * prate) + 5);
             //*대우수당             */
           //tmo_OTH1_ALW     := cut_10( Trunc( tmo_OTH1_ALW    * prate ) + 5 ) ;  //*대민업무지원비            */
             //tmo_OTH2_ALW := cut_10(Trunc(tmo_OTH2_ALW * prate) + 5);
             //*기타수당2 =>보건수당            */
                    tmo_OTH3_ALW := cut_10(Trunc(tmo_OTH3_ALW * prate) + 5);
             //*기타수당3            */
                    tmo_OTHER_PY1 := cut_10(Trunc(tmo_OTHER_PY1 * prate) + 5);
             //*기타지급1            */
                    tmo_OTHER_PY2 := cut_10(Trunc(tmo_OTHER_PY2 * prate) + 5);
             //*기타지급2            */
                    tmo_TEEN_FEE := cut_10(Trunc(tmo_TEEN_FEE * prate) + 5);
             //*중고학자금           */
                    tmo_UNIV_SPRT := cut_10(Trunc(tmo_UNIV_SPRT * prate) + 5);
             //*대학학비보조         */
                    tmo_PRMT_ALW := cut_10(Trunc(tmo_PRMT_ALW * prate) + 5);
             //*업무보조비           */
                    tmo_HOLI_ALW := cut_10(Trunc(tmo_HOLI_ALW * prate) + 5);
             //*휴일근무수당         */
                    tmo_OT_ALW := cut_10(Trunc(tmo_OT_ALW * prate) + 5);
             //*시간외수당           */
                    tmo_NGT_ALW := cut_10(Trunc(tmo_NGT_ALW * prate) + 5);
             //*야간근무수당         */
                    tmo_NNGT_ALW := cut_10(Trunc(tmo_NNGT_ALW * prate) + 5);
             //*통상야근수당         */
                    tmo_PTM_PTMPY := cut_10(Trunc(tmo_PTM_PTMPY * prate) + 5);
             //*시간제시간급         */
                    tmo_PTM_OTPY := cut_10(Trunc(tmo_PTM_OTPY * prate) + 5);

             //*보육수당 일할계산 항목으로 분류 2007-10-12 신정선         */
                tmo_HEALTH_ALW := cut_10(Trunc(tmo_HEALTH_ALW * prate) + 5);

                tmo_JD_ALW := cut_10(Trunc(tmo_JD_ALW * prate) + 5);   // 전담수당 일할계산 추가. 2009.03.12.

            end;
        End;
    END;
}

    ///******************************************//
    //2013.12.23육아휴직을 계산한다 -start
    //******************************************//
    //급여월의 마지막날을 구한다.
    last_day  := IntToStr(kcMonthDays(StrToInt(Copy(PAY_DT, 5,2 )),StrToInt(Copy(PAY_DT, 1, 4)))) ;

      IF (Trim(tsa_WK_SUS_CLS) = '1301') and (Copy(tsa_WK_SUS_FDT, 1, 6) = Copy(PAY_DT, 1, 6))
          and  (Copy(tsa_WK_SUS_FDT, 7, 2) = '01') THEN
       BEGIN
          // If (Trim(tsa_WK_SUS_FDT) = get_NextDay(tsa_WK_OTH1_TDT, '1')) Then
          //1.육아휴직시작일이 01일 이면 급여는 생성되지 않는다.
                  tmo_PYMT_BON  := 0;
                  tmo_PYMT_HUND := 0;
                  tmo_FAMLY_ALW := 0;
                  tmo_OTH5_ALW  := 0;
                  tmo_BNS_ALW   := 0;
                  tmo_DUTY_ALW  := 0;
                  tmo_LTERM_ALW := 0;

                  tmo_JOB_ALW     := 0; //*04*/
                  tmo_TRT_ALW     := 0; //*05*/
                  tmo_PRTRT_ALW   := 0; //*06*/
                  tmo_TECH_ALW    := 0; //*07*/
                  tmo_MNTR_ALW    := 0; //*08*/
                  tmo_SPEC_ALW    := 0; //*09*/
                  tmo_SP_E_ALW    := 0; //**/
                  tmo_AUDT_ALW    := 0; //*10*/
                  tmo_SEC_ALW     := 0; //*11*/
                  tmo_FXMN_ALW    := 0; //*13*/
                  tmo_LVSPRT_ALW  := 0; //*15*/

                  tmo_DNGR_ALW    := 0; //*19*/
                  tmo_DWOO_ALW    := 0; //*20*/
                  tmo_OTH2_ALW    := 0; //*21*/
                  tmo_OTH3_ALW    := 0; //*22*/
                  tmo_OTHER_PY1   := 0; //*23*/
                  tmo_OTHER_PY2   := 0; //*24*/
                  tmo_SP_P_ALW    := 0;

                  tmo_INCNTIV     := 0; //*38*/

                  tmo_MEAL_SPRT_M := 0; //*급식보조비    */
                  tmo_TRAF_SPRT_M := 0; //*교통보조비    */
                  tmo_TEEN_FEE    := 0; //*중고학자금
                  tmo_UNIV_SPRT   := 0; //*대학학비보조
                  tmo_HEALTH_ALW  := 0;
                  tmo_OTH1_ALW    := 0; //*대민업무지원비 *//
       END
      ELSE IF  (Trim(tsa_WK_SUS_CLS) = '1301') and (Copy(tsa_WK_SUS_TDT, 1, 6) = Copy(PAY_DT, 1, 6))
                and (Copy(tsa_WK_SUS_TDT, 7, 2) = last_day )  THEN
          //2.육아휴직종료일이 급여월의 마지막날과 같으면 급여는 생성되지 않는다.
       BEGIN
                tmo_PYMT_BON  := 0;
                tmo_PYMT_HUND := 0;
                tmo_FAMLY_ALW := 0;
                tmo_OTH5_ALW  := 0;
                tmo_BNS_ALW   := 0;
                tmo_DUTY_ALW  := 0;
                tmo_LTERM_ALW := 0;

                tmo_JOB_ALW     := 0; //*04*/
                tmo_TRT_ALW     := 0; //*05*/
                tmo_PRTRT_ALW   := 0; //*06*/
                tmo_TECH_ALW    := 0; //*07*/
                tmo_MNTR_ALW    := 0; //*08*/
                tmo_SPEC_ALW    := 0; //*09*/
                tmo_SP_E_ALW    := 0; //**/
                tmo_AUDT_ALW    := 0; //*10*/
                tmo_SEC_ALW     := 0; //*11*/
                tmo_FXMN_ALW    := 0; //*13*/
                tmo_LVSPRT_ALW  := 0; //*15*/
                tmo_DNGR_ALW    := 0; //*19*/
                tmo_DWOO_ALW    := 0; //*20*/
                tmo_OTH2_ALW    := 0; //*21*/
                tmo_OTH3_ALW    := 0; //*22*/
                tmo_OTHER_PY1   := 0; //*23*/
                tmo_OTHER_PY2   := 0; //*24*/
                tmo_SP_P_ALW    := 0;
                tmo_INCNTIV     := 0; //*38*/
                tmo_MEAL_SPRT_M := 0; //*급식보조비    */
                tmo_TRAF_SPRT_M := 0; //*교통보조비    */
                tmo_TEEN_FEE    := 0; //*중고학자금
                tmo_UNIV_SPRT   := 0; //*대학학비보조
                tmo_HEALTH_ALW  := 0;
                tmo_PTRAIN_MN   := 0; // 가계지원비
       END
       //2014.04.08 산전후휴가종료일과 육아휴직시작일이 연달아이면 급여는 발생하지 않는다 -start
      ELSE IF (Trim(tsa_WK_SUS_CLS) = '1301') and (Copy(tsa_WK_SUS_FDT, 1, 6) = Copy(PAY_DT, 1, 6))  AND
              (Trim(tsa_WK_SUS_FDT) = get_NextDay(tsa_WK_OTH1_TDT, '1')) THEN
      BEGIN
                tmo_PYMT_BON  := 0;
                tmo_PYMT_HUND := 0;
                tmo_FAMLY_ALW := 0;
                tmo_OTH5_ALW  := 0;
                tmo_BNS_ALW   := 0;
                tmo_DUTY_ALW  := 0;
                tmo_LTERM_ALW := 0;
      END
       //2014.04.08 산전후휴가종료일과 육아휴직시작일이 연달아이면 급여는 발생하지 않는다 -end

      //육아휴직시작월과 급여월이 같고 시작일이 '01일'이 아니면 실제근무한 일수를 구해서 일할한다.
      ELSE IF (Trim(tsa_WK_SUS_CLS) = '1301') and (Copy(tsa_WK_SUS_FDT, 1, 6) = Copy(PAY_DT, 1, 6))
          and  (Copy(tsa_WK_SUS_FDT, 7, 2) <> '01') THEN
      BEGIN
             {//2013.12.24 사용본  근무일수를 30일로 봤을때 적용가능한 쿼리
               wk_day := StrToInt(Copy(tsa_WK_SUS_FDT, 7, 2)) - 1;
               tot_day := NOR_WORKING_DAYS;
               prate := (wk_day / tot_day);
              }

              tot_day:= StrToInt(last_day);  //해당월의 총 일수
              wk_day := StrToInt(Copy(tsa_WK_SUS_FDT, 7, 2)) - 1;
              prate  := (wk_day / tot_day);

            //* 2번 방부터 26번 방까지 일할계산 */
            //*본봉  기본급은......상여쪽에서 먼저 구해서...상여를 계산한 후 일할계산 부분에서는 따로 계산하지 않기로 한다.               */
              tmo_PYMT_BON   := cut_10(Trunc(tmo_PYMT_BON * prate) + 5);
              tmo_PYMT_HUND  := cut_10(Trunc(tmo_PYMT_HUND * prate) + 5);

            //*가족수당             */
               tmo_FAMLY_ALW := cut_10(Trunc(tmo_FAMLY_ALW * prate) + 5);
            //*장애인진료수당 */
               tmo_OTH5_ALW  := cut_10(Trunc(tmo_OTH5_ALW * prate) + 5);
            //*상여수당          */
                 tmo_BNS_ALW := cut_10(Trunc(tmo_BNS_ALW * prate) + 5);
            //*직책수당             */
               tmo_DUTY_ALW  := cut_10(Trunc(tmo_DUTY_ALW * prate) + 5);
            //*장기근속수당         */
               tmo_LTERM_ALW := cut_10(Trunc(tmo_LTERM_ALW * prate) + 5);
             //tmo_OTH2_ALW := cut_10(Trunc(tmo_OTH2_ALW * prate) + 5);
             //*기타수당2 =>보건수당            */
               tmo_OTH3_ALW  := cut_10(Trunc(tmo_OTH3_ALW * prate) + 5);
             //*기타수당3            */
               tmo_OTHER_PY1 := cut_10(Trunc(tmo_OTHER_PY1 * prate) + 5);
             //*기타지급1            */
               tmo_OTHER_PY2 := cut_10(Trunc(tmo_OTHER_PY2 * prate) + 5);
             //*기타지급2            */
               tmo_HOLI_ALW  := cut_10(Trunc(tmo_HOLI_ALW * prate) + 5);
             //*휴일근무수당         */
               tmo_OT_ALW    := cut_10(Trunc(tmo_OT_ALW * prate) + 5);
             //*시간외수당           */
               tmo_NGT_ALW   := cut_10(Trunc(tmo_NGT_ALW * prate) + 5);
             //*야간근무수당         */
               tmo_NNGT_ALW  := cut_10(Trunc(tmo_NNGT_ALW * prate) + 5);
             //*통상야근수당         */
               tmo_PTM_PTMPY := cut_10(Trunc(tmo_PTM_PTMPY * prate) + 5);
             //*시간제시간급         */
               tmo_PTM_OTPY  := cut_10(Trunc(tmo_PTM_OTPY * prate) + 5);
      END
      //육아휴직시작월과 급여월이 같고 시작일이 '01일'이 아니면 실제근무한 일수를 구해서 일할한다.
      ELSE IF  (Trim(tsa_WK_SUS_CLS) = '1301') and (Copy(tsa_WK_SUS_TDT, 1, 6) = Copy(PAY_DT, 1, 6))
                and (Copy(tsa_WK_SUS_TDT, 7, 2) <> last_day )  THEN
      BEGIN
             {//2013.12.24 사용본  근무일수를 30일로 봤을때 적용가능한 쿼리
               wk_day := StrToInt(Copy(tsa_WK_SUS_FDT, 7, 2)) - 1;
               tot_day := NOR_WORKING_DAYS;
               prate := (wk_day / tot_day);
              }
              tot_day:= StrToInt(last_day);  //해당월의 총 일수
              wk_day := tot_day-StrToInt(Copy(tsa_WK_SUS_TDT, 7, 2)) ;
              prate  := (wk_day / tot_day);

            //* 2번 방부터 26번 방까지 일할계산 */
            //*본봉  기본급은......상여쪽에서 먼저 구해서...상여를 계산한 후 일할계산 부분에서는 따로 계산하지 않기로 한다.               */
              tmo_PYMT_BON   := cut_10(Trunc(tmo_PYMT_BON * prate) + 5);
              tmo_PYMT_HUND  := cut_10(Trunc(tmo_PYMT_HUND * prate) + 5);

            //*가족수당             */
               tmo_FAMLY_ALW := cut_10(Trunc(tmo_FAMLY_ALW * prate) + 5);
            //*장애인진료수당 */
               tmo_OTH5_ALW  := cut_10(Trunc(tmo_OTH5_ALW * prate) + 5);
            //*상여수당          */
                 tmo_BNS_ALW := cut_10(Trunc(tmo_BNS_ALW * prate) + 5);
            //*직책수당             */
               tmo_DUTY_ALW  := cut_10(Trunc(tmo_DUTY_ALW * prate) + 5);
            //*장기근속수당         */
               tmo_LTERM_ALW := cut_10(Trunc(tmo_LTERM_ALW * prate) + 5);
             //tmo_OTH2_ALW := cut_10(Trunc(tmo_OTH2_ALW * prate) + 5);
             //*기타수당2 =>보건수당            */
               tmo_OTH3_ALW  := cut_10(Trunc(tmo_OTH3_ALW * prate) + 5);
             //*기타수당3            */
               tmo_OTHER_PY1 := cut_10(Trunc(tmo_OTHER_PY1 * prate) + 5);
             //*기타지급1            */
               tmo_OTHER_PY2 := cut_10(Trunc(tmo_OTHER_PY2 * prate) + 5);
             //*기타지급2            */
               tmo_HOLI_ALW  := cut_10(Trunc(tmo_HOLI_ALW * prate) + 5);
             //*휴일근무수당         */
               tmo_OT_ALW    := cut_10(Trunc(tmo_OT_ALW * prate) + 5);
             //*시간외수당           */
               tmo_NGT_ALW   := cut_10(Trunc(tmo_NGT_ALW * prate) + 5);
             //*야간근무수당         */
               tmo_NNGT_ALW  := cut_10(Trunc(tmo_NNGT_ALW * prate) + 5);
             //*통상야근수당         */
               tmo_PTM_PTMPY := cut_10(Trunc(tmo_PTM_PTMPY * prate) + 5);
             //*시간제시간급         */
               tmo_PTM_OTPY  := cut_10(Trunc(tmo_PTM_OTPY * prate) + 5);
      END ;


end;

{*----------------------------------------------------------------------------*
 *   입사일１개월기준미만자　급여일할계산                                     *
 *----------------------------------------------------------------------------*}

procedure fn_calc_ilhal1_ja();
var
  tot_day, wk_day: Integer;
  prate: Real;
begin

   //* 급여월 총 일수 */
   tot_day := DayOf(EndOfTheMonth(StrToDate(Copy(PAY_YM,1,4)+'-'+Copy(PAY_YM,5,2)+'-01')));
   //* 일한일수 =  급여월 마지막 일 -  입사일   */
   wk_day := (tot_day - StrToInt(tem_IN_HOSPI_DD) + 1);

   tmo_PYMT_BON  := cut_10(Trunc(tmo_PYMT_BON / NOR_WORKING_DAYS  * wk_day));
   //*본봉                 */
   if tmo_DUTY_ALW > 0 then
      tmo_DUTY_ALW  := cut_10(Trunc(tmo_DUTY_ALW / NOR_WORKING_DAYS  * wk_day));

   //*가족수당             */
   if tmo_FAMLY_ALW > 0 then
      tmo_FAMLY_ALW := cut_10(Trunc(tmo_FAMLY_ALW / NOR_WORKING_DAYS * wk_day));

   //*장애인수당             */
   if tmo_OTH5_ALW > 0 then
      tmo_OTH5_ALW  := cut_10(Trunc(tmo_OTH5_ALW / NOR_WORKING_DAYS  * wk_day));

   //*직책수당             */
   if tmo_DUTY_ALW > 0 then
      tmo_DUTY_ALW  := cut_10(Trunc(tmo_DUTY_ALW / NOR_WORKING_DAYS  * wk_day));

{
   //*상여수당             */
   if tmo_BNS_ALW > 0 then
      tmo_BNS_ALW  := cut_10(Trunc(tmo_BNS_ALW / NOR_WORKING_DAYS  * wk_day));
}
end;

{*----------------------------------------------------------------------------*
 *   인사발령（파견，휴직，정직）에　따른　일할계산                           *
 *   2 : 급여월 발령자는 일할계산처리(F)                                      *
 *   3 : 급여월에 종료되는 자 일할계산처리(T)                                 *
 *----------------------------------------------------------------------------*}

procedure fn_calc_ilhal2_ja();
var
    tdt: string; //* 발령종료일 저장용 변수 */
    rdt: string; //* 퇴직일 계산용 변수 */
    tot_day, wk_day: Integer;
    prate: Real;
begin
    tot_day := 0;
    wk_day := 0;
    i_NTMP1 := 0;

   //* 급여월 총 일수 */
    tot_day := NOR_WORKING_DAYS;

    if (Trim(tsa_RET_DT) = '') then //* 퇴직자는 아님 */
    begin
        if ((Trim(tsa_WK_PA_CLS) <> '') or
            (Trim(tsa_WK_SUS_CLS) <> '') or
            (Trim(tsa_WK_SSP_CLS) <> '')) then //*산전휴직.*/
        begin
            if (Trim(tsa_WK_SUS_CLS) <> '') then //*산전휴직.*/
                wk_day := day_between(FPAY_DT, tsa_WK_SUS_FDT)
            else if (Length(tsa_WK_SSP_CLS) > 0) then
            //* 정직구분에 값이 있으면 */
                wk_day := day_between(FPAY_DT, tsa_WK_SSP_FDT)
            else if (Length(tsa_WK_PA_CLS) > 0) then
            //* 파견구분에 값이 있으면 */
                wk_day := day_between(FPAY_DT, tsa_WK_PA_FDT);

            prate := (wk_day / tot_day);

         //* 2번 방부터 20번 방까지 일할계산 */
            tmo_PYMT_BON := cut_10(Trunc(tmo_PYMT_BON * prate) + 5); //*본봉                 */
            tmo_DUTY_ALW := cut_10(Trunc(tmo_DUTY_ALW * prate) + 5); //*직책수당             */
            tmo_OTH5_ALW := cut_10(Trunc(tmo_OTH5_ALW * prate) + 5); //*장애인진료수당       */
            tmo_BNS_ALW  := cut_10(Trunc(tmo_BNS_ALW * prate) + 5);  //*상여수당             */
            tmo_JOB_ALW := cut_10(Trunc(tmo_JOB_ALW * prate) + 5); //*직무수당             */
            tmo_TRT_ALW := cut_10(Trunc(tmo_TRT_ALW * prate) + 5); //*진료수당             */
            tmo_PRTRT_ALW := cut_10(Trunc(tmo_PRTRT_ALW * prate) + 5); //*지정진료수당         */
            tmo_TECH_ALW := cut_10(Trunc(tmo_TECH_ALW * prate) + 5); //*기술수당             */
            tmo_MNTR_ALW := cut_10(Trunc(tmo_MNTR_ALW * prate) + 5); //*출납수당             */
            tmo_SPEC_ALW := cut_10(Trunc(tmo_SPEC_ALW * prate) + 5); //*별정수당             */
//            tmo_SP_C_ALW := cut_10(Trunc(tmo_SP_C_ALW * prate) + 5);
//*업무지원비 350,000원 2006년도 9월 임단협 결정사항(2006.12.07 업무지원비 350,000원 일할계산항목이 아니다.)*/
            tmo_SP_E_ALW := cut_10(Trunc(tmo_SP_E_ALW * prate) + 5); //*별정(전문직  )수당   */
            tmo_AUDT_ALW := cut_10(Trunc(tmo_AUDT_ALW * prate) + 5); //*감사수당             */
            tmo_SEC_ALW := cut_10(Trunc(tmo_SEC_ALW * prate) + 5); //*비서수당             */
            //tmo_LDR_ALW      := cut_10( Trunc( tmo_LDR_ALW     * prate ) + 5 ) ;  //*반장수당             */
            tmo_FXMN_ALW := cut_10(Trunc(tmo_FXMN_ALW * prate) + 5); //*정액수당             */
            tmo_LTERM_ALW := cut_10(Trunc(tmo_LTERM_ALW * prate) + 5); //*장기근속수당         */
            tmo_LVSPRT_ALW := cut_10(Trunc(tmo_LVSPRT_ALW * prate) + 5); //*가계보조수당         */
            tmo_MEAL_SPRT_M := cut_10(Trunc(tmo_MEAL_SPRT_M * prate) + 5); //*급식보조비           */
            tmo_TRAF_SPRT_M := cut_10(Trunc(tmo_TRAF_SPRT_M * prate) + 5); //*교통보조비           */
            tmo_FAMLY_ALW := cut_10(Trunc(tmo_FAMLY_ALW * prate) + 5); //*가족수당             */
            tmo_DNGR_ALW := cut_10(Trunc(tmo_DNGR_ALW * prate) + 5); //*위험수당             */
            tmo_DWOO_ALW := cut_10(Trunc(tmo_DWOO_ALW * prate) + 5); //*대우수당             */
        end
        else //* 인사발령에 따른 일할계산 - 급여월에 종료되는 자 일할계산처리(T) */
        begin
            tdt := '';

            if (Length(tsa_WK_SUS_CLS) > 0) then //* 휴직구분에 값이 있으면 */
                tdt := Copy(tsa_WK_SUS_TDT, 7, 2)
            else if (Length(tsa_WK_SSP_CLS) > 0) then
            //* 정직구분에 값이 있으면 */
                tdt := Copy(tsa_WK_SSP_TDT, 7, 2)
            else if (Length(tsa_WK_PA_CLS) > 0) then
            //* 파견구분에 값이 있으면 */
                tdt := Copy(tsa_WK_PA_TDT, 7, 2);
            if Trim(tdt) = '' then
                tdt := '0';
            if (StrToInt(tdt) = 0) then
            //*휴,정,파견 구분에 코드값이 있으면서,종료일자가 없을 때*/
            begin
                prate := 0.0;
            end
            else
            begin
                wk_day := NOR_WORKING_DAYS - StrToInt(tdt);

                prate := (wk_day / tot_day);
            //* 지급율 = 일한일수 / 급여월 총 일 */
            end;

         //* 2번 방부터 27번 방까지 일할계산 */
            tmo_PYMT_BON := cut_10(Trunc(tmo_PYMT_BON * prate) + 5); //*본봉           2     */
            tmo_DUTY_ALW := cut_10(Trunc(tmo_DUTY_ALW * prate) + 5); //*직책수당       3     */

            tmo_OTH5_ALW := cut_10(Trunc(tmo_OTH5_ALW * prate) + 5); //*장애인진료수당       */
            tmo_BNS_ALW  := cut_10(Trunc(tmo_BNS_ALW * prate) + 5);  //*상여수당             */

            tmo_JOB_ALW := cut_10(Trunc(tmo_JOB_ALW * prate) + 5); //*직무수당       4     */
            tmo_TRT_ALW := cut_10(Trunc(tmo_TRT_ALW * prate) + 5); //*진료수당       5     */
            tmo_PRTRT_ALW := cut_10(Trunc(tmo_PRTRT_ALW * prate) + 5); //*지정진료수당   6     */
            tmo_TECH_ALW := cut_10(Trunc(tmo_TECH_ALW * prate) + 5); //*기술수당       7     */
            tmo_MNTR_ALW := cut_10(Trunc(tmo_MNTR_ALW * prate) + 5); //*출납수당       8     */
            tmo_SPEC_ALW := cut_10(Trunc(tmo_SPEC_ALW * prate) + 5); //*별정수당       9     */
//            tmo_SP_C_ALW := cut_10(Trunc(tmo_SP_C_ALW * prate) + 5);
             //*업무지원비 350,000원 2006년도 9월 임단협 결정사항(2006.12.07 업무지원비 350,000원 일할계산항목이 아니다.)*/
            tmo_SP_P_ALW := cut_10(Trunc(tmo_SP_P_ALW * prate) + 5); //*별정(업무보조)수당   */
            tmo_SP_E_ALW := cut_10(Trunc(tmo_SP_E_ALW * prate) + 5); //*별정(전문직  )수당   */
            tmo_AUDT_ALW := cut_10(Trunc(tmo_AUDT_ALW * prate) + 5); //*감사수당       10    */
            tmo_SEC_ALW := cut_10(Trunc(tmo_SEC_ALW * prate) + 5); //*비서수당       11    */
            //tmo_LDR_ALW      := cut_10( Trunc( tmo_LDR_ALW     * prate ) + 5 ) ;  //*반장수당       12    */
            tmo_FXMN_ALW := cut_10(Trunc(tmo_FXMN_ALW * prate) + 5); //*정액수당       13    */
            tmo_LTERM_ALW := cut_10(Trunc(tmo_LTERM_ALW * prate) + 5); //*장기근속수당   14    */
            tmo_LVSPRT_ALW := cut_10(Trunc(tmo_LVSPRT_ALW * prate) + 5); //*가계보조수당   15    */
            tmo_MEAL_SPRT_M := cut_10(Trunc(tmo_MEAL_SPRT_M * prate) + 5); //*급식보조비     16    */
            tmo_TRAF_SPRT_M := cut_10(Trunc(tmo_TRAF_SPRT_M * prate) + 5); //*교통보조비     17    */
            tmo_FAMLY_ALW := cut_10(Trunc(tmo_FAMLY_ALW * prate) + 5); //*가족수당       18    */
            tmo_DNGR_ALW := cut_10(Trunc(tmo_DNGR_ALW * prate) + 5); //*위험수당       19    */
            tmo_DWOO_ALW := cut_10(Trunc(tmo_DWOO_ALW * prate) + 5); //*대우수당             */
            // 보건수당은 일할계산항목이 아니다. 하루라도 근무 했으면 전액 다 나가야 한다.(2007-06-11) 신정선 요청.
            tmo_OTH3_ALW := cut_10(Trunc(tmo_OTH3_ALW * prate) + 5); //*기타수당3      22    */
            tmo_OTHER_PY1 := cut_10(Trunc(tmo_OTHER_PY1 * prate) + 5); //*기타지급1      23    */
            tmo_OTHER_PY2 := cut_10(Trunc(tmo_OTHER_PY2 * prate) + 5); //*기타지급2      24    */
            tmo_TEEN_FEE := cut_10(Trunc(tmo_TEEN_FEE * prate) + 5); //*중고학자금     25    */
            tmo_UNIV_SPRT := cut_10(Trunc(tmo_UNIV_SPRT * prate) + 5); //*대학학비보조   26    */
            tmo_PRMT_ALW := cut_10(Trunc(tmo_PRMT_ALW * prate) + 5); //*업무보조비     27    */
            tmo_TVAC_WKALW := cut_10(Trunc(tmo_TVAC_WKALW * prate) + 5); //*명절근무수당         */
            //* 34번 방부터 38번 방까지 일할계산 */
            tmo_BNS := cut_10(Trunc(tmo_BNS * prate) + 5); //*상여금         34    */
            tmo_SPC_BNS := cut_10(Trunc(tmo_SPC_BNS * prate) + 5); //*특별상여금     35    */
            tmo_PTRAIN_MN := cut_10(Trunc(tmo_PTRAIN_MN * prate) + 5); //*가계지원비     36    */
            tmo_ATT_ALW := cut_10(Trunc(tmo_ATT_ALW * prate) + 5); //*정근수당       37    */
            tmo_INCNTIV := cut_10(Trunc(tmo_INCNTIV * prate) + 5); //*성과급         38    */
        end;
    end
    else //* 이번달 퇴직자 이면 <퇴직자　일할계산> */
    begin
        rdt := '';
        rdt := Copy(tsa_RET_DT, 1, 4);

      //* 퇴직년에서 1을 뺀다. */
        i_NTMP1 := StrToInt(rdt);
        Dec(i_NTMP1);

      //* 퇴직일자에서 1년을 뺀 효과*/
        rdt := IntToStr(i_NTMP1);
        rdt := rdt + Copy(tsa_RET_DT, 5, 4);
      //* 퇴직년에다가 퇴직월일을 붙인다. */

         //*◆ 입사한지１년미만자 　일할계산   ◆*/
        if (Copy(tsa_IN_HOSPI_DT, 1, 8) > Copy(rdt, 1, 8)) then
        begin
            if (Copy(PAY_DT, 1, 8) > Copy(tsa_RET_DT, 1, 8)) then
            //* 급여지급일이전　퇴직　일할계산 */
            begin
                wk_day := day_between(FPAY_DT, tsa_RET_DT);
                //* 일한일수 =  급여월 1 일 -  퇴직일 */

                prate := (wk_day / tot_day);

                //* 2번 방부터 26번 방까지 일할계산 */
                tmo_PYMT_BON := cut_10(Trunc(tmo_PYMT_BON * prate) + 5); //*본봉           2     */
                tmo_DUTY_ALW := cut_10(Trunc(tmo_DUTY_ALW * prate) + 5); //*직책수당       3     */

                tmo_OTH5_ALW := cut_10(Trunc(tmo_OTH5_ALW * prate) + 5); //*장애인진료수당       */
                tmo_BNS_ALW  := cut_10(Trunc(tmo_BNS_ALW * prate) + 5);  //*상여수당             */

                tmo_JOB_ALW := cut_10(Trunc(tmo_JOB_ALW * prate) + 5); //*직무수당       4     */
                tmo_TRT_ALW := cut_10(Trunc(tmo_TRT_ALW * prate) + 5); //*진료수당       5     */
                tmo_PRTRT_ALW := cut_10(Trunc(tmo_PRTRT_ALW * prate) + 5); //*지정진료수당   6     */
                tmo_TECH_ALW := cut_10(Trunc(tmo_TECH_ALW * prate) + 5); //*기술수당       7     */
                tmo_MNTR_ALW := cut_10(Trunc(tmo_MNTR_ALW * prate) + 5); //*출납수당       8     */
                tmo_SPEC_ALW := cut_10(Trunc(tmo_SPEC_ALW * prate) + 5); //*별정수당       9     */
//                tmo_SP_C_ALW := cut_10(Trunc(tmo_SP_C_ALW * prate) + 5);
//*업무지원비 350,000원 2006년도 9월 임단협 결정사항(2006.12.07 업무지원비 350,000원 일할계산항목이 아니다.)*/
                tmo_SP_E_ALW := cut_10(Trunc(tmo_SP_E_ALW * prate) + 5); //*별정(전문직  )수당   */
                tmo_AUDT_ALW := cut_10(Trunc(tmo_AUDT_ALW * prate) + 5); //*감사수당       10    */
                tmo_SEC_ALW := cut_10(Trunc(tmo_SEC_ALW * prate) + 5); //*비서수당       11    */
                //tmo_LDR_ALW      := cut_10( Trunc( tmo_LDR_ALW     * prate ) + 5 ) ;  //*반장수당       12    */
                tmo_FXMN_ALW := cut_10(Trunc(tmo_FXMN_ALW * prate) + 5); //*정액수당       13    */
                tmo_LTERM_ALW := cut_10(Trunc(tmo_LTERM_ALW * prate) + 5); //*장기근속수당   14    */
                tmo_LVSPRT_ALW := cut_10(Trunc(tmo_LVSPRT_ALW * prate) + 5); //*가계보조수당   15    */
                tmo_MEAL_SPRT_M := cut_10(Trunc(tmo_MEAL_SPRT_M * prate) + 5); //*급식보조비     16    */
                tmo_TRAF_SPRT_M := cut_10(Trunc(tmo_TRAF_SPRT_M * prate) + 5); //*교통보조비     17    */
                tmo_FAMLY_ALW := cut_10(Trunc(tmo_FAMLY_ALW * prate) + 5); //*가족수당       18    */
                tmo_DNGR_ALW := cut_10(Trunc(tmo_DNGR_ALW * prate) + 5); //*위험수당       19    */
                tmo_DWOO_ALW := cut_10(Trunc(tmo_DWOO_ALW * prate) + 5); //*대우수당             */
                //tmo_OTH1_ALW     := cut_10( Trunc( tmo_OTH1_ALW    * prate ) + 5 ) ;  //*대민업무지원비      20    */
               //tmo_OTH2_ALW := cut_10(Trunc(tmo_OTH2_ALW * prate) + 5); //*기타수당2 =>보건수당      21    */
               // 보건수당은 일할계산항목이 아니다. 하루라도 근무 했으면 전액 다 나가야 한다.(2007-06-11) 신정선 요청.
                tmo_OTH3_ALW := cut_10(Trunc(tmo_OTH3_ALW * prate) + 5); //*기타수당3      22    */
                tmo_OTHER_PY1 := cut_10(Trunc(tmo_OTHER_PY1 * prate) + 5); //*기타지급1      23    */
                tmo_OTHER_PY2 := cut_10(Trunc(tmo_OTHER_PY2 * prate) + 5); //*기타지급2      24    */
                tmo_TEEN_FEE := cut_10(Trunc(tmo_TEEN_FEE * prate) + 5); //*중고학자금     25    */
                tmo_UNIV_SPRT := cut_10(Trunc(tmo_UNIV_SPRT * prate) + 5); //*대학학비보조   26    */
            end;
        end
        else //* １년이상　정상처리(식대，교통　일할처리) */
        begin //* 일한일수 =  급여월 1 일 -  퇴직일 */
            wk_day := day_between(FPAY_DT, tsa_RET_DT) + 1;

            prate := (wk_day / tot_day);
            tmo_MEAL_SPRT_M := cut_10(Trunc(tmo_MEAL_SPRT_M * prate) + 5); //*급식보조비     16    */
            tmo_TRAF_SPRT_M := cut_10(Trunc(tmo_TRAF_SPRT_M * prate) + 5); //*교통보조비     17    */
        end;
    end;
end;

//2017.12.05 부양가족 수당 변경에 따른 - start
function fn_get_buyang_a_ja(ID, PY_DT : string): String;
var
    wADOQuery: TADOQuery;
    wRc: Integer;
begin
   result := '';
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    with wADOQuery do
    begin
    try
    Sql.Clear;
    Sql.Add('  SELECT SUM(CASE WHEN C.TRT_AREA  = ''1''  THEN 1 ELSE 0 END) BCNT1                                      ' );
    Sql.Add('        ,SUM(CASE WHEN C.TRT_AREA  = ''2''  THEN 1 ELSE 0 END) BCNT2                                      ' );
    Sql.Add('        ,SUM(CASE WHEN C.TRT_AREA >= ''3''  THEN 1 ELSE 0 END) BCNT3                                      ' );
    Sql.Add('   FROM                                                                                                   ' );
    Sql.Add('       (                                                                                                  ' );
    Sql.Add('       SELECT A.REL_CD,isnull(A.TRT_AREA,'''') TRT_AREA,                                                  ' );
    Sql.Add('              B.*,                                                                                        ' );
    Sql.Add('              CASE WHEN SUBSTRING(' + Quotedstr(Trim(PY_DT)) + ', 5,4) < B.MONTH                          ' );
    Sql.Add('                        THEN DATEDIFF(year, B.YY, SUBSTRING(' + Quotedstr(Trim(PY_DT)) + ', 1,4))-1       ' );
    Sql.Add('                        ELSE DATEDIFF(year, B.YY, SUBSTRING(' + Quotedstr(Trim(PY_DT)) + ', 1,4)) END AGE ' );
    Sql.Add('                                                                                                          ' );
    Sql.Add('         FROM GBCAREFT A,                                                                                 ' );
    Sql.Add('             (                                                                                            ' );
    Sql.Add('                SELECT ID,                                                                                ' );
    Sql.Add('                       SSN,                                                                               ' );
    Sql.Add('                       CASE SUBSTRING(SSN,7,1) WHEN ''3'' THEN ''20'' || SUBSTRING(SSN,1,2)               ' );
    Sql.Add('                                               WHEN ''4'' THEN ''20'' || SUBSTRING(SSN,1,2)               ' );
    Sql.Add('                                               WHEN ''7'' THEN ''20'' || SUBSTRING(SSN,1,2)               ' );
    Sql.Add('                                               WHEN ''8'' THEN ''20'' || SUBSTRING(SSN,1,2)               ' );
    Sql.Add('                                                          ELSE ''19'' || SUBSTRING(SSN,1,2) END YY,       ' );
    Sql.Add('                       SUBSTRING(SSN,3,4) MONTH                                                           ' );
    Sql.Add('                                                                                                          ' );
    Sql.Add('                 FROM  GBCAREFT                                                                           ' );
    Sql.Add('                WHERE ID = ' + Quotedstr(Trim(tsa_ID)) + ' ) B                                            ' );
    Sql.Add('          WHERE A.ID = B.ID                                                                               ' );
    Sql.Add('            AND A.SSN = B.SSN                                                                             ' );
    Sql.Add('            AND A.FM_ALW_CLS = ''Y''                                                                      ' );
    Sql.Add('            AND isnull(A.TRT_AREA,'''') <> ''''                                                           ' );
    Sql.Add('        ) C                                                                                               ' );
    Sql.Add('   WHERE C.REL_CD = ''05''                                                                                ' );
    Sql.Add('     AND C.AGE <= 19                                                                                      ' );

    Open;
    //wADOQuery.SQL.SaveToFile('C:\GBMOSALT.TXT');

    Result := IntToStr(Fields[0].AsInteger) +IntToStr(Fields[1].AsInteger) +IntToStr(Fields[2].AsInteger) ;

     except
            on E: Exception do
            begin
                g_error := TRUE;
                wADOQuery.Destroy;

                Exit;
            end;
        end;
    end;
    wADOQuery.Destroy;
end;
//2017.12.05 부양가족 수당 변경에 따른 반영- end

//2019.07.11 비과세 가족수당 분리를 위해 - -start
function fn_get_buyang_a_ja_bi(ID, PY_DT : string): Integer;
var
    wADOQuery: TADOQuery;
    wRc: Integer;
begin
    result := 0;
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    with wADOQuery do
    begin
    try
    Sql.Clear;
    Sql.Add('  SELECT SUM(CASE WHEN (C.TRT_AREA  = ''1'') AND  (C.AGE <=6) THEN 1 ELSE 0 END) BCNT1                    ' );
    Sql.Add('        ,SUM(CASE WHEN (C.TRT_AREA  = ''2'') AND  (C.AGE <=6) THEN 1 ELSE 0 END) BCNT2                    ' );
    Sql.Add('        ,SUM(CASE WHEN (C.TRT_AREA >= ''3'') AND  (C.AGE <=6) THEN 1 ELSE 0 END) BCNT3                    ' );
    Sql.Add('   FROM                                                                                                   ' );
    Sql.Add('       (                                                                                                  ' );
    Sql.Add('       SELECT A.REL_CD,isnull(A.TRT_AREA,'''') TRT_AREA,                                                  ' );
    Sql.Add('              B.*,                                                                                        ' );
    Sql.Add('              CASE WHEN SUBSTRING(' + Quotedstr(Trim(PY_DT)) + ', 5,4) < B.MONTH                          ' );
    Sql.Add('                        THEN DATEDIFF(year, B.YY, SUBSTRING(' + Quotedstr(Trim(PY_DT)) + ', 1,4))-1       ' );
    Sql.Add('                        ELSE DATEDIFF(year, B.YY, SUBSTRING(' + Quotedstr(Trim(PY_DT)) + ', 1,4)) END AGE ' );
    Sql.Add('                                                                                                          ' );
    Sql.Add('         FROM GBCAREFT A,                                                                                 ' );
    Sql.Add('             (                                                                                            ' );
    Sql.Add('                SELECT ID,                                                                                ' );
    Sql.Add('                       SSN,                                                                               ' );
    Sql.Add('                       CASE SUBSTRING(SSN,7,1) WHEN ''3'' THEN ''20'' || SUBSTRING(SSN,1,2)               ' );
    Sql.Add('                                               WHEN ''4'' THEN ''20'' || SUBSTRING(SSN,1,2)               ' );
    Sql.Add('                                               WHEN ''7'' THEN ''20'' || SUBSTRING(SSN,1,2)               ' );
    Sql.Add('                                               WHEN ''8'' THEN ''20'' || SUBSTRING(SSN,1,2)               ' );
    Sql.Add('                                                          ELSE ''19'' || SUBSTRING(SSN,1,2) END YY,       ' );
    Sql.Add('                       SUBSTRING(SSN,3,4) MONTH                                                           ' );
    Sql.Add('                                                                                                          ' );
    Sql.Add('                 FROM  GBCAREFT                                                                           ' );
    Sql.Add('                WHERE ID = ' + Quotedstr(Trim(tsa_ID)) + ' ) B                                            ' );
    Sql.Add('          WHERE A.ID = B.ID                                                                               ' );
    Sql.Add('            AND A.SSN = B.SSN                                                                             ' );
    Sql.Add('            AND A.FM_ALW_CLS = ''Y''                                                                      ' );
    Sql.Add('            AND isnull(A.TRT_AREA,'''') <> ''''                                                           ' );
    Sql.Add('        ) C                                                                                               ' );
    Sql.Add('   WHERE C.REL_CD = ''05''                                                                                ' );
    Sql.Add('     AND C.AGE <= 19                                                                                      ' );

    Open;
    //wADOQuery.SQL.SaveToFile('C:\GBMOSALT.TXT');

    Result := (Fields[0].AsInteger) +(Fields[1].AsInteger) +(Fields[2].AsInteger) ;
    //6세이하 10만원까지만 비과세
    IF  Result > 0 THEN
    BEGIN
     Result := ((Fields[0].AsInteger)  * 20000) + ((Fields[1].AsInteger)  * 60000) + ((Fields[2].AsInteger)  * 100000);
     if Result >= 100000 then
     begin
        Result := 100000 ;
     end
     else
     begin
       Result :=Result;
     end;
    END ;

     except
            on E: Exception do
            begin
                g_error := TRUE;
                wADOQuery.Destroy;

                Exit;
            end;
        end;
    end;
    wADOQuery.Destroy;
end;
//2019.07.11 비과세 가족수당 분리를 위해 - -end



procedure fn_calc_ilhal3_ja();
var
    tdt: string; //* 발령종료일 저장용 변수 */
    rdt: string; //* 퇴직일 계산용 변수 */
    tot_day, wk_day: Integer;
    prate: Real;
begin
    tot_day := 0;
    wk_day := 0;
    i_NTMP1 := 0;

   //* 급여월 총 일수 */
    tot_day := NOR_WORKING_DAYS;

    if (Trim(tsa_RET_DT) <> '') then //* 이번달 퇴직자 이면 <퇴직자　일할계산> */
    begin
        rdt := '';
        rdt := Copy(tsa_RET_DT, 1, 4);

        //* 퇴직년에서 1을 뺀다. */
        i_NTMP1 := StrToInt(rdt);
        Dec(i_NTMP1);

        //* 퇴직일자에서 1년을 뺀 효과*/
        rdt := IntToStr(i_NTMP1);
        rdt := rdt + Copy(tsa_RET_DT, 5, 4);
        //* 퇴직년에다가 퇴직월일을 붙인다. */

         //*◆ 입사한지１년미만자 　일할계산   ◆*/
        if (Copy(tsa_IN_HOSPI_DT, 1, 8) > Copy(rdt, 1, 8)) then
        begin
            if (Copy(PAY_DT, 1, 8) > Copy(tsa_RET_DT, 1, 8)) then
            //* 급여지급일이전　퇴직　일할계산 */
            begin
                wk_day := day_between(FPAY_DT, tsa_RET_DT) + 1;
                //* 일한일수 =  급여월 1 일 -  퇴직일 */

                prate := (wk_day / tot_day);

                //* 2번 방부터 26번 방까지 일할계산 */
                tmo_PYMT_BON    := cut_10(Trunc(tmo_PYMT_BON * prate) + 5);     //*본봉           2     */
                tmo_DUTY_ALW    := cut_10(Trunc(tmo_DUTY_ALW * prate) + 5);     //*직책수당       3     */
                tmo_OTH5_ALW    := cut_10(Trunc(tmo_OTH5_ALW * prate) + 5);     //*장애인진료수당       */
                tmo_BNS_ALW     := cut_10(Trunc(tmo_BNS_ALW * prate) + 5);      //*상여수당             */
                tmo_JOB_ALW     := cut_10(Trunc(tmo_JOB_ALW * prate) + 5);      //*직무수당       4     */
                tmo_TRT_ALW     := cut_10(Trunc(tmo_TRT_ALW * prate) + 5);      //*진료수당       5     */
                tmo_PRTRT_ALW   := cut_10(Trunc(tmo_PRTRT_ALW * prate) + 5);    //*지정진료수당   6     */
                tmo_TECH_ALW    := cut_10(Trunc(tmo_TECH_ALW * prate) + 5);     //*기술수당       7     */
                tmo_MNTR_ALW    := cut_10(Trunc(tmo_MNTR_ALW * prate) + 5);     //*출납수당       8     */
                tmo_SPEC_ALW    := cut_10(Trunc(tmo_SPEC_ALW * prate) + 5);     //*별정수당       9     */
                tmo_SP_E_ALW    := cut_10(Trunc(tmo_SP_E_ALW * prate) + 5);     //*별정(전문직  )수당   */
                tmo_SP_P_ALW    := cut_10(Trunc(tmo_SP_P_ALW * prate) + 5);     //*업무연구수당 55,000원 */
                tmo_AUDT_ALW    := cut_10(Trunc(tmo_AUDT_ALW * prate) + 5);     //*감사수당       10    */
                tmo_SEC_ALW     := cut_10(Trunc(tmo_SEC_ALW * prate) + 5);      //*비서수당       11    */
                tmo_FXMN_ALW    := cut_10(Trunc(tmo_FXMN_ALW * prate) + 5);     //*정액수당       13    */
                tmo_LTERM_ALW   := cut_10(Trunc(tmo_LTERM_ALW * prate) + 5);    //*장기근속수당   14    */
                tmo_LVSPRT_ALW  := cut_10(Trunc(tmo_LVSPRT_ALW * prate) + 5);   //*가계보조수당   15    */
                tmo_MEAL_SPRT_M := cut_10(Trunc(tmo_MEAL_SPRT_M * prate) + 5);  //*급식보조비     16    */
                tmo_TRAF_SPRT_M := cut_10(Trunc(tmo_TRAF_SPRT_M * prate) + 5);  //*교통보조비     17    */
                tmo_FAMLY_ALW   := cut_10(Trunc(tmo_FAMLY_ALW * prate) + 5);    //*가족수당       18    */
                tmo_DNGR_ALW    := cut_10(Trunc(tmo_DNGR_ALW * prate) + 5);     //*위험수당       19    */
                tmo_DWOO_ALW    := cut_10(Trunc(tmo_DWOO_ALW * prate) + 5);     //*대우수당             */
                //tmo_OTH2_ALW := cut_10(Trunc(tmo_OTH2_ALW * prate) + 5);      //*기타수당2 =>보건수당      21    */
                // 보건수당은 일할계산항목이 아니다. 하루라도 근무 했으면 전액 다 나가야 한다.(2007-06-11) 신정선 요청.
                tmo_OTH3_ALW    := cut_10(Trunc(tmo_OTH3_ALW * prate) + 5);     //*기타수당3      22    */
                tmo_OTHER_PY1   := cut_10(Trunc(tmo_OTHER_PY1 * prate) + 5);    //*기타지급1      23    */
                tmo_OTHER_PY2   := cut_10(Trunc(tmo_OTHER_PY2 * prate) + 5);    //*기타지급2      24    */
                tmo_TEEN_FEE    := cut_10(Trunc(tmo_TEEN_FEE * prate) + 5);     //*중고학자금     25    */
                tmo_UNIV_SPRT   := cut_10(Trunc(tmo_UNIV_SPRT * prate) + 5);    //*대학학비보조   26    */

                //*보육수당 일할계산 항목으로 분류 2009-04-14 신정선         */
                tmo_HEALTH_ALW := cut_10(Trunc(tmo_HEALTH_ALW * prate) + 5);
            end;
        end
        else //* １년이상　정상처리(식대，교통　일할처리) */
        begin //* 일한일수 =  급여월 1 일 -  퇴직일 */
            wk_day := day_between(FPAY_DT, tsa_RET_DT) + 1;

            prate := (wk_day / tot_day);
            tmo_MEAL_SPRT_M := cut_10(Trunc(tmo_MEAL_SPRT_M * prate) + 5); //*급식보조비     16    */
            tmo_TRAF_SPRT_M := cut_10(Trunc(tmo_TRAF_SPRT_M * prate) + 5); //*교통보조비     17    */
        end;
    end ;
end;

{*------------------------------------------------------------------------------------------------*
 *   특정 개월전 상여기초액 구하기 (추후 소급계산 처리 완료시 소급파일 읽는 부분 염두에 두어야 함.*
 *------------------------------------------------------------------------------------------------*}

function fn_get_bns_ago_ja(mon: string): Integer;
var
    i_return: Integer;
    wADOQuery: TADOQuery;
begin
    Result := 0;
    i_return := 0; //* 넘겨줄 금액 = 전월 상여기초액 */

    i_NTMP1 := 0;
    i_NTMP2 := 0;

    tem_YM := ''; //* 년월     */

    tem_YM := mon;

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    with wADOQuery do
    begin
        try
            Sql.Clear;
            Sql.BeginUpdate;
         //---------------------------------------------------------------------------------------------------//
         //  급여 소급이 지급 된 경우 소급이 적용된 본봉을 기준으로 상여를 계산하도록 한다.                   //
         //  2005-10-12 16:16 분 적용
         //---------------------------------------------------------------------------------------------------//
         // (1) 소급 적용된 내역 체그하여 존재할 경우 적용한다.
         //* 전월 월별급여에서 상여기초금액을 찾는다. */
//            Sql.Add('select    SUM( CASE ISNULL( ABS_DAYS, 0 ) WHEN 0 THEN PYMT_HUND ELSE PYMT_HUND END ),  ');
            if ( (Trim(tsa_WK_OTH1) = '0214') and (Copy(tsa_WK_OTH1_TDT, 1, 4) = Copy(PAY_DT, 1, 4)) and (Trim(tsa_WK_SUS_CLS) = '') )
                or ( (Trim(tsa_WK_SUS_CLS) = '1301') and (Copy(tsa_WK_SUS_TDT, 1, 6) = tem_YM) )
                or ( (Trim(tsa_WK_SUS_CLS) = '1301') and (Copy(tsa_WK_SUS_FDT, 1, 6) = tem_YM) )
                or  ( (Trim(tsa_WK_OTH1) = '0214') and (Copy(tsa_WK_OTH1_MDT, 1, 6) = tem_YM) ) then
            // 산전후 휴가자들은 본봉 100% 를 가져가서 휴가 때문에 상여가 피해를 봐서는 안된댜...2007-10-26 신정선
            // 연도만 비교한 이유는 상여의 경우 직전 삼개월을 가지고 적용하기 때문. (3, 6, 9, 10, 12 월)
            begin
                Sql.Add('select    SUM( CASE ISNULL( ABS_DAYS, 0 ) WHEN 0 THEN PYMT_HUND ELSE PYMT_HUND END ),  ');
            end
            else
            begin
                Sql.Add('select    SUM( CASE ISNULL( ABS_DAYS, 0 ) WHEN 0 THEN PYMT_BON ELSE PYMT_BON END ),  ');
            end;

            Sql.Add('           SUM( DUTY_ALW)                                                  ');
            Sql.Add('    from   GBSASOCT                                                        ');
            Sql.Add('   where   PY_DT  LIKE  :tem_YM || ''%''                                   ');
            Sql.Add('     and   ID      =    :tsa_ID                                            ');
            Sql.EndUpdate;
            Parameters.ParamByName('tem_YM').Value := tem_YM;
            Parameters.ParamByName('tsa_ID').Value := tsa_ID;
            Open;
            if Fields[0].AsInteger = 0 then
            begin
                Sql.Clear;
                Sql.BeginUpdate;
                if ( (Trim(tsa_WK_OTH1) = '0214') and (Copy(tsa_WK_OTH1_TDT, 1, 4) = Copy(PAY_DT, 1, 4)) and (Trim(tsa_WK_SUS_CLS) = '') )
                   or ( (Trim(tsa_WK_SUS_CLS) = '1301') and (Copy(tsa_WK_SUS_TDT, 1, 6) = tem_YM) )
                   or ( (Trim(tsa_WK_SUS_CLS) = '1301') and (Copy(tsa_WK_SUS_FDT, 1, 6) = tem_YM) )
                   or  ( (Trim(tsa_WK_OTH1) = '0214') and (Copy(tsa_WK_OTH1_MDT, 1, 6) = tem_YM) ) then
                    Sql.Add('select    SUM( PYMT_HUND),  ') // 본봉 100%
                else
                    Sql.Add('select    SUM( PYMT_BON),  '); // 2007-09-11 신정선 상여 계산시...본봉100% 가 아니라 본봉으로 해야 한다.
                //Sql.Add('select    SUM( CASE ISNULL( ABS_DAYS, 0 ) WHEN 0 THEN PYMT_BON ELSE PYMT_BON END ),  ');
                Sql.Add('           SUM( DUTY_ALW)                                                  ');
                ///20050315 별정은 배기로 결정이 남..
                //'           SUM( DUTY_ALW) + SUM(SPEC_ALW)                                  '+
                Sql.Add('    from   GBMOSALT                                                        ');
                Sql.Add('   where   PY_DT  LIKE  :tem_YM || ''%''                                   ');
                //Sql.Add('     and   ID      =    :tsa_ID                                            ');
                Sql.Add('     and   ID      in   (:tsa_ID, :tsa_OLD_ID )                           ');
                if ( (Trim(tsa_WK_OTH1) = '0214') and (Copy(tsa_WK_OTH1_TDT, 1, 4) = Copy(PAY_DT, 1, 4)) and (Trim(tsa_WK_SUS_CLS) = '') )
                   or ( (Trim(tsa_WK_SUS_CLS) = '1301') and (Copy(tsa_WK_SUS_TDT, 1, 6) = tem_YM) )
                   or ( (Trim(tsa_WK_SUS_CLS) = '1301') and (Copy(tsa_WK_SUS_FDT, 1, 6) = tem_YM) )
                   or  ( (Trim(tsa_WK_OTH1) = '0214') and (Copy(tsa_WK_OTH1_MDT, 1, 6) = tem_YM) ) then
//                    Sql.Add('     and   SUBSTRING(PY_DT, 7, 2) >= ''11'' AND SUBSTRING(PY_DT, 7, 2) <= ''17''     ');
                    Sql.Add('     and   PYMT_BON > 0                                              ');
                    // 9월 효도휴가비만 지급하는 경우를 제외하기 위하여.... 
                Sql.Add('     and   PY_CD   =    ''1'' ');
                Sql.EndUpdate;
                Parameters.ParamByName('tem_YM').Value := tem_YM;
                Parameters.ParamByName('tsa_ID').Value := tsa_ID;
                Parameters.ParamByName('tsa_OLD_ID').Value := tsa_OLD_ID;
                Open;
            end;
            i_NTMP1 := Fields[0].AsInteger;
            i_NTMP2 := Fields[1].AsInteger;
            wADOQuery.Destroy;
        except
            on E: Exception do
            begin
                g_error := TRUE;
                wADOQuery.Destroy;
                ShowMessage('전월금액읽기 오류' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;

    i_return := i_NTMP1 + i_NTMP2;
    Result := i_return;
end;

{*----------------------------------------------------------------------------*
 *  직급코드로 일반직과 운영기능직을 구분하는 함수                            *
 *----------------------------------------------------------------------------*}

procedure get_sagyi_ja();
begin
    c_CTMP_JIK := '';

    if ((tsa_JOBTYPE_CD = '01') or
        (tsa_JOBTYPE_CD = '02') or
        (tsa_JOBTYPE_CD = '03') or
        (tsa_JOBTYPE_CD = '04') or
        (tsa_JOBTYPE_CD = '31') or
        (tsa_JOBTYPE_CD = '32') or
        (tsa_JOBTYPE_CD = '33') or
        (tsa_JOBTYPE_CD = '34') or
        (tsa_JOBTYPE_CD = '35') or
        (tsa_JOBTYPE_CD = '36') or
        (tsa_JOBTYPE_CD = '37') or
        (tsa_JOBTYPE_CD = '38') or
        (tsa_JOBTYPE_CD = '47') or
        (tsa_JOBTYPE_CD = '48') or
        (tsa_JOBTYPE_CD = '49') or
        (tsa_JOBTYPE_CD = '50') or // 연구기술직 신규 직종추가.(D4618 김인경)
        (tsa_JOBTYPE_CD = '53') or // 촉탁연구기술직 신규 직종추가.(2007-12-14)
        (tsa_JOBTYPE_CD = '54') or // 연구작 신규 직종추가.(D4604 박신애 2007-12-14)
        (tsa_JOBTYPE_CD = '71') or
        (tsa_JOBTYPE_CD = '72') or
        (tsa_JOBTYPE_CD = '73') or
        (tsa_JOBTYPE_CD = '74') or
        (tsa_JOBTYPE_CD = '75') or
        (tsa_JOBTYPE_CD = '76') or
        (tsa_JOBTYPE_CD = '44') or
        (tsa_JOBTYPE_CD = '45') or
        (tsa_JOBTYPE_CD = '77')) then
    begin
        c_CTMP_JIK := '1'; //*일반직종인 경우*/
    end
    else if ((tsa_JOBTYPE_CD = '40') or
        (tsa_JOBTYPE_CD = '43') or
        (tsa_JOBTYPE_CD = '46') or
        (tsa_JOBTYPE_CD = '81') or
        (tsa_JOBTYPE_CD = '51') or
        (tsa_JOBTYPE_CD = '52') or
        (tsa_JOBTYPE_CD = '55')) then
    begin
        c_CTMP_JIK := '2'; //*운영기능 직종인 경우*/
    end
    else if (tsa_JOBTYPE_CD = '16') then
        c_CTMP_JIK := '3';

end;

function fn_get_WK_OTH1_ago(mon: string): Integer;
var
    i_return: Integer;
    wADOQuery,rQuery : TADOQuery;
    sSql: string;
    wRc: Integer;
    last_mon,sa_guntae,sa_paydt :String ;
begin
 //산전후 휴가 국가지원금 발생
     Result := 0;
    i_return := 0;

    i_NTMP1 := 0;
    i_NTMP2 := 0;
    i_NTMP3 := 0;

    tem_YM := '';
    tem_YM := mon;
    sa_paydt :='';
    sa_paydt := mon +'25' ;

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    with wADOQuery do
    begin
      try
      Sql.Clear;
      SQl.Add('select B.NORMAL_SAL , A.PYMT_BON ,A.PY_T_SUM   ');
      SQl.Add('from GBMOSALT A, GBMOSALTJ_FIX B               ');
      SQl.Add('where A.PY_DT =:sa_paydt                       ');
      SQl.Add('and   A.ID    =:tsa_ID                         ');
      SQl.Add('and   A.ID    = B.ID                           ');
      SQl.Add('and   SUBSTRING(A.PY_DT,1,4) = B.YR            ');
//      SQl.Add('and   A.PY_T_SUM > 0                           ');

      Sql.EndUpdate;
      Parameters.ParamByName('sa_paydt').Value := sa_paydt;
      Parameters.ParamByName('tsa_ID').Value := tsa_ID;
     Open;
     i_NTMP1 := Fields[0].AsInteger;
     i_NTMP2 := Fields[1].AsInteger;
     i_NTMP3 := Fields[2].AsInteger;

     wADOQuery.Destroy;
     except
         on E: Exception do
         begin
             g_error := TRUE;
             wADOQuery.Destroy;
             Exit;
         end;
     end;
    end;
     //2014년 현재 한도치가 1,350,000
    //해당월에 급여총액이 0이면 다 발생했다고 본다.i_NTMP3 했으나
    //다른수당으로 급여총액이 0이 아닐수도 있다고 봐서 기본급 i_NTMP2 0이 아닌값으로
    if  (i_NTMP2 = 0 ) then
       i_return := 1
    else
    begin
    i_return := i_NTMP1 -(1350000 + i_NTMP2);
    end;
    Result := i_return;
end;

end.
