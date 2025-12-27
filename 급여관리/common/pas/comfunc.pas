unit comfunc;

interface

uses
    Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
    Grids, DBGrids, ComCtrls, StdCtrls, Buttons, ExtCtrls, Db, ComObj, ADODB,
    DBClient, DBCtrls, Mask, Clipbrd, Variants, DateUtils; //, gba_p_04, gba_p_01;

const
    IYUL = 10; //* 마을금고 대출금의 상환시 이자 => 10% */
   //FAILURE = False;
   //SUCCESS = True;
    PAY_DT_B = '19';

var
   use_primary_tax: Boolean;  //갑근세 계산 여부

    i_EXCEPT_YN: Integer; //*  급여예외자 체크용 변수           */
    tmp_EXCEPT: string; //*  예외자 확인용 코드    */

    apay_dt: string;
    epay_dt: string;
    apay_cd: string;
    ajobtype1_cd: string;
    aid_calc: string;
    aspc_rate: string;
    abns_kind: string;
    akita1: string;
    akita2: string;
    aid_wk: string;
    aText_rsrch: Integer;

    PAY_YYYY: string; //*  급여작업년    YYYY               */
    PAY_YM: string; //*  급여작업년월  YYYYMM             */
    PAY_MM: string; //*  급여작업월    MM                 */
    TPAY_DT: string; //*  급여 계산기준일 TO    금월 말일  */
    FPAY_DT: string; //*  급여 계산기준일 FROM  금월 1일   */
    TWORK_DT: string; //*  급여 근로기준일 TO    전월 말일  */
    FWORK_DT: string; //*  급여 근로기준일 FROM  전월 1일   */
    TNEPAY_DT: string; //*  급여 계산기준일 TO    다음달 말일*/
    FNEPAY_DT: string; //*  급여 계산기준일 FROM  다음달 1일 */
    PAY_YM_1: string; //*  급여작업전월  YYYYMM             */
    PAY_YM_2: string; //*  급여작업전전월YYYYMM             */
    PPAY_DT: string; //*  급여지급 전월일자 YYYYMMDD       */

    PAY_DT: string; //*  급여지급일                       */
    PAY_CD: string; //*  지급코드 '1'로 확정              */
    JOBTYPE1_CD: string; //*  파트구분                         */
    ID_CALC: string; //*  급여계산자 개인번호              */
    SPC_RATE: string; //*  비정규상여율                     */
    BNS_KIND: string; //*  상여종류                         */
    GIVEN_KIND: string; //*  상여종류                         */
    SP_C_KIND: string; //*  상여종류                         */
    CON_TRT_CHECK: string; //일괄공제 여부..
    TEXT_RSRCH: string; //교자비 여부
    KITA1: string; //*  기타지급코드1                    */
    KITA2: string; //*  기타지급코드2                    */
    ID_WK: string; //*  급여작업자 개인번호              */



    tem_IN_HOSPI_YM: string; //*  입사년월  YYYYMM                 */
    tem_IN_HOSPI_YY: string; //*  입사년      YYYY                 */
    tem_IN_HOSPI_MM: string; //*  입사월        MM                 */
    tem_IN_HOSPI_DD: string; //*  입사일자      DD                 */
    tem_YM: string; //*  임시 년월   YYYYMM               */
    tem_YY: string; //*  임시 년   YYYY               */    
    temp_ID: string; //*  확정처리 확인용 임시 개인번호    */
    temp_BNS_MONTH: string; //*  확정처리 확인용 임시 개인번호    */

    c_CTMP1: string; //* TEMP VARIABLE 1                   */
    c_CTMP2: string; //* TEMP VARIABLE 2                   */
    c_CTMP_JIK: string; //* 직종판단용 변수                   */

    i_NTMP1: LongInt; //*  : Integererger temp                    */
    i_NTMP2: LongInt; //*  : Integererger temp                    */
    i_NTMP3: LongInt; //*  : Integererger temp                    */
    i_NTMP4: LongInt; //*  : Integererger temp                    */

    i_NTMP_TOTBONG: LongInt; //*  급여소득 산정용 변수             */
    i_NORMAL_SAL1: LongInt; //*  통상임금 계산용 변수             */
    i_TOTAL_SANG: LongInt; //*  상여소득 산정용 변수             */

    i_yp_sang: LongInt; //* 상여 세금계산용 */
    i_gn_sang: LongInt; //* 상여 세금계산용 */
    i_gwapyo_sang: LongInt; //* 상여 세금계산용 */
    g_Con_trt_alw: LongInt;

    WK_COMP1: LongInt; //*  : Integererger temp                    */
    WK_COMP2: LongInt; //*  : Integererger temp                    */

    WOK_KUN: LongInt; //*  근속개월 산정용 변수             */
    WOK_KUNYY: LongInt; //*  근속개월 산정용 변수  (년수용)   */
    WOK_KUNYY_1: LongInt; //*  근속개월 산정용 변수  (년수용)   */
    WOK_KUNMM: LongInt; //*  근속개월 산정용 변수  (개월용)   */
    KUN_DD: LongInt; //*  근속개월 산정용 변수  (일자용)   */
    WOK_ENDIL: LongInt; //*  근속개월 산정용 변수             */

    JUG_DD: Integer; //* 정직기간(일자) 계산용 변수        */
    GAM_DD: Integer; //* 감봉기간(일자) 계산용 변수        */
    HAE_MM: Integer; //* 직위해제기간(개월) 계산용 변수    */
    HAE_DD: Integer; //* 직위해제기간(일자) 계산용 변수    */
    YOU_DD: Integer; //* 유학기간(일자) 계산용 변수        */
    HYU_DD: Integer; //* 휴직기간(일자) 계산용 변수        */

    BOK_DD: Integer; //* 복직일수 계산용 변수              */

    i_CALC_CNT: Integer; //* 급여계산작업 인원체크 변수 - 전체삭제,부분삭제시 필요 */

    i_FTMP1: Real; //*  float temp                       */

    i_pay_condition: Integer; //*  급여지급 종류여부 결정    */

    g_error: Integer; //*  sql error                 */

   //gba_p_02
    FTMP1: Real; //*  float temp                       */

   //gba_p_03
    ajiyul: string; //* 지급율                                         */
    aWOK_OFAYY: string; //*  인사발령계산시 임시변수 YYYY     */
    aWOK_OFAMM: string; //*  인사발령계산시 임시변수 MM       */
    aWOK_OFADD: string; //*  인사발령계산시 임시변수 DD       */
    aFR_YY: string; //*  인사발령계산시 임시변수 YYYY     */
    aFR_MM: string; //*  인사발령계산시 임시변수 MM       */
    aFR_DD: string; //*  인사발령계산시 임시변수 DD       */
    PAY_LAST_YEAR: string; //*  급여작업년전년도    YYYY         */
    JIYUL: string; //*  지급율                           */
    c_POSRK_CD: string; //* 전월 직급 체크용 변수             */
    i_temp: LongInt; //*  : Integererger temp                    */
    WOK_OFAYY: Integer; //*  인사발령계산시 임시변수 YYYY     */
    WOK_OFAMM: Integer; //*  인사발령계산시 임시변수 MM       */
    WOK_OFADD: Integer; //*  인사발령계산시 임시변수 DD       */
    FR_YY: Integer; //*  인사발령계산시 임시변수 YYYY     */
    FR_MM: Integer; //*  인사발령계산시 임시변수 MM       */
    FR_DD: Integer; //*  인사발령계산시 임시변수 DD       */
    LAST_OFAFLG: Integer; //*  인사발령계산시 임시변수 CLS_CD   */
    WOK_29: LongInt; //*  인사발령(질병휴직)      기간               */
    WOK_31: LongInt; //*  인사발령(유학휴직)      기간               */
    WOK_35: LongInt; //*  인사발령  정직기간               */
    WOK_37: LongInt; //*  인사발령(견책)      기간               */
    WOK_62: LongInt; //*  인사발령(결핵휴직)      기간               */
    WOK_69: LongInt; //*  인사발령      기간               */
    WOK_71: LongInt; //*  인사발령(직위해제)      기간               */
    WOK_81_86: LongInt; //*  인사발령  감봉기간               */
    TMP_YY: LongInt; //*  장기근속수당 계산시 임시변수 YY       */
    TMP_MM: LongInt; //*  장기근속수당 계산시 임시변수 MM       */
    TMP_KUN: LongInt; //*  장기근속수당 계산시 임시변수        */

   //gba_p_04
    arow_cnt: string;
    ROW_CNT: string; //*  급여계산자 해당 인원수           */

   //gbx_p_01
    aoption_cls: string;
    OPTION_CLS: string; //*  옵션 선택 구분            */
    TAX_BASE: array[0..7] of LongInt;

   //gbe_p_01
    close_cnt: LongInt; //* 월별급여테이블 마감 자료건수        */
    error_cnt: LongInt; //* 월별급여테이블 마감 'Y' setting 실패 자료건수 */
    deb_success: LongInt; //* 채무공제내역 테이블 생성 성공 자료건수        */
    deb_error: LongInt; //* 채무공제내역 테이블 생성 실패 자료건수        */

   //gby_p_07
    ADJMT_DT: string; //*  근로소득정산일                   */
    BEF_ADJMT_DT: string; //*  이전 근로소득정산일                   */
    BEF_ID_CALC: string; //*  급여계산자 개인번호                   */
    i_SEQ: Integer; //*  전근무지 순번용 변수                   */



function GetUserNameRetrun(ID: string): string;
function begin_work(aQuery: TADOQuery): Integer;
function commit_work(aQuery: TADOQuery): Integer;
function rollback_work(aQuery: TADOQuery): Integer;

procedure clear_all_variables();
function get_last_pay_working_day(): Integer;
function fn_get_workid(): Integer;
function fn_get_workid1(): Integer;

function fn_get_workid_G(): Integer;
function fn_get_workid_S(): Integer;
function fn_get_workid_T(): Integer;
function fn_get_workid_P(): Integer;
function fn_get_workid_H(): Integer;

function fn_chk_condition(): Integer;
function clear_exist_total_data(): Integer;
function clear_exist_personal_data(): Integer;
function clear_exist_total_sasodata(): Integer;
function clear_exist_personal_sasodata(): Integer;
function find_end_cls(code1: string): Integer;
function fn_gbexcept_cls(code1: string): Integer;
function fn_calc_work_mon(): Integer;
function fn_calc_work_mon_so(): Integer;
function fn_get_pynmmt(code1, code2: string): Integer; //일반
function fn_get_pynmmt_n(code1, code2: string): Integer;
function fn_get_gbcodet_n(code1, code2: string): String;
function fn_get_pynmmt_f(code1, code2: string): Double;
function fn_get_sopynmmt(code1, code2: string): Integer; //소급
function get_DANGJIK(): Integer;
function get_DANGJIK2(): Integer;
function fn_get_teacher(): Integer;
function get_gDONAT(): Integer;
function get_gDONAT_ja(): Integer;
function fn_get_gugmin(): Integer;
function fn_get_jen_gugmin(): Integer;
function fn_get_gugmin_prof(): Integer;
function fn_get_care(): Integer;
function fn_get_jen_care(): Integer;
function fn_get_care_prof(): Integer;
function fn_get_emp(): Integer;
function fn_get_emp_s(): Integer;
function fn_get_soemp(): Integer;
function fn_get_empinsu4470(): Integer;
function fn_get_soempinsu4470(): Integer;
function fn_get_empinsu_jen(): Integer;
function fn_get_emp_prof(): Integer;
function fn_get_emp_soprof(): Integer;
function get_mawul_master(): Integer;
function fn_get_mawul(i_ILGAN: Integer): Integer;
function fn_get_mawul_prof(i_ILGAN: Integer): Integer;
function is_debt_yn(): Integer;
function fn_update_pay(): Integer;
function fn_update_pay_ja(): Integer;
function update_gbmosalt(): Integer;
function update_gbmosalt_n(): Integer;
function update_gbsasoct(): Integer;
function update_gbsasoct_n(): Integer;
function update_gbmawult(): Integer;
function get_BOGUNSUDANG(GUBN: string): Integer;
function KRound(X: Integer): Integer;
function KDRound(X: Double): Double;
function RRound(X: Integer): Integer;
function URound(X: Integer): Integer;
function fn_get_PYS_OT(SID, PDAT: string): string;
function get_OldBnsPay(): Integer;
function get_SCHFREE(nValue: string): Integer;
function PaCalc_Return_Value: string;

function fn_get_gugmin_ja(): Integer;
function fn_get_emp_ja(): Integer;
function fn_get_emp_ja_c(PY_DT, PY_CD, ID: String): Integer;
function fn_get_emp_ja_sa(amt: Integer): Integer;
function fn_get_emp_ja_s(): Integer;
function fn_get_Tax_Rate(sTaxType: String; amt: Integer): Integer;
function fn_get_Tax_V_Rate(sTaxType: String; RType: String): Double; // 0: 개인, 1: 사업자
function fn_get_care_ja(): Integer;

function Get_PayEndCls_Return(aDate, sjobtypecd: string): string;

//paylib.c
function day_between(d1, d2: string): Integer;

function Return_Year_Larst_Date(Year: string): string;

function Return_Gibu_Org(ID, YEAR: string): LongInt;

function Get_BeForeMonth(KValue: string): string;
function getBeForeMonth(bfMonth, sDate: string): string;
function Get_Pay_Next_Month(PAY_DTE: string): string;
function Get_Pay_Before_Month(PAY_DTE: string): string;
function Return_PartTime_Pay(ID: string): LongInt;

function Return_YearPay(ID, YEAR, CValue: string): LongInt; ///연말정산 결정세액 가져오는부분
{위험수당 코드 Retrun}
function Return_Denger_Code(DEPT_CD, JOBTYPE_CD: string): string;

function Get_Wrok_Year(INDTE, PAY_DTE: string): string;
function Get_Wroking_DAY(INDTE, PAY_DTE: string): string;
function Get_Wrok_Year1(INDTE, PAY_DTE: string): string;

function Get_Pay_Befor_Year(PAY_DTE: string): string;

function get_NextMonth(CurDate, UpDown_Value: string): string;
function get_NextDay(CurDate, UpDown_Value: string): string;

procedure Delete_GBSALBCT_Other_JeaSuDang(JOBTYPE1_CD: string);

function Return_Pay_BoPay(ID, ADT, JOBTYPE1_CD, nValue: string): LongInt;
function Calc_Return_Rex(ID, jobtype1_cd, ADT, nValue: string): LongInt;

function Return_NOREST_ALW(ID, YEAR: string): LongInt;

function Get_Wrok_Month(FINDTE, LINDTE: string): Integer;

// 2020.07.20....2007040(이은영) 2007년 2월 입사자로......PAY_DT 가 20200731일(특별급) 인 경우 -1 을 하면 20070230 일이 나옴...
function Get_Calc_Month_Feb(IN_HOSPI_DT: string): String;
// 2020.07.20....2007040(이은영) 2007년 2월 입사자로......PAY_DT 가 20200731일(특별급) 인 경우 -1 을 하면 20070230 일이 나옴...

function Get_Wrok_Day(INDTE: string): string;

function Return_Basic_ALW(ID, PY_DT: string): LongInt;
function Return_BNS_ALW(ID, PY_DT: string): LongInt;
function Return_BNS_ALW1(ID, PY_DT: string): LongInt;
function Return_TPay_ALW1(ID: string): LongInt;
function Return_WONMAN_ALW1(ID, PY_DT: string): LongInt;

//후원회비 가져온다...
//20060801
function Get_Givenvalue_Return(aid, spaydte: string): LongInt;

function fn_get_baiuja(ID, PY_DT: string): Integer;   // 배우자 가족수당 수량을 가져온다. 2007-01-18
function fn_get_buyang(ID, PY_DT: string): Integer;   // 만 20세 이하 자녀 및 자녀와 부인 또는 남편을 제외한 나머지 가족들의 수량을 가져온다. 2007-01-18
function fn_get_buyang_n(ID, PY_DT: string): Integer; // 만 20세 이하 자녀와 부모, 시부모, 장인장모 여자는 55세이상, 남자는 60세이상 가족 수량을 가져온다.
function fn_get_buyang_a_n(ID, PY_DT: string): String;
function fn_get_buyang_n_tax(ID: String; var FTYPE: String): Integer;
function fn_get_sBoyoug(ID, PY_DT: string): Integer; // 만 2세(24개월) 에서 6세(72)까지 자녀에 대해서 1인당 보육수당 10만원 지급. 2007-01-18

function Select_DeptCode_Return(
    var Dept_cd: Variant;
    var Dept_nm: Variant): Integer;



function kclsLeapYear(nYear:Integer):Boolean;export;
function kcMonthDays(nMonth,nYear :Integer):Integer;export;

//#+----------------------------------------------------------------------------+
//#|      RPC Name        :                                     |
//#|      Description     : 퇴직내역테이블을 삭제한다.                          |
//#|      Relational Table: GBRETIRT                                            |
//#+----------------------------------------------------------------------------+
function FGBRETIRT_INSERT1(ID,
    RET_DT,
    ADJMT_DT,
    MID_RET_DT,
    JOBTYPE_CD,
    NM,
    SSN,
    JOBTYPE1_CD,
    POSRK_CD,
    COST_UNT_CD,
    CU_DUTY_CD,
    PYSTEP,
    IN_HOSPI_DT,
    TELEPHONE,
    ADDR,
    RET_RSN,
    RET_ALW,
    RET_INCM_D,
    RET_INCM_T,
    AVR_TAXST,
    EXP_WORKAT,
    COMPUT_TAX,
    TAXD,
    GATAX,
    RES_TAX,
    DB_MON_CNT,
    PA_MON_CNT,
    ACCU_MON,
    ACCU_YR,
    RETMN_APP,
    YEAR_YN,
    HRET_YN,
    HRET_ALW,
    RINSU_MONY,
    YMVAC,
    AVR_SALARY,
    RET_MONY,
    B_OTH_PY,
    HOLI_PY,
    OT_PY,
    NGT_PY,
    NPEN_BON,
    NPEN_PA,
    MEAL_SPRT_RET,
    TRAF_SPRT_RET,
    NOREST_RET,
    CAREINS_MN,
    PY_RET,
    TAX_RET: Variant): Integer;

//#+----------------------------------------------------------------------------+
//#|      RPC Name        :                                     |
//#|      Description     : 퇴직금세부내역테이블을 삭제한다.                         |
//#|      Relational Table: GBRETDTT                                            |
//#+----------------------------------------------------------------------------+
function FGBRETDTT_INSERT1(ID,
    RET_DT,
    ADJMT_DT,
    PY_YM,
    BASIC_PY,
    DUTY_ALW,
    JOB_ALW,
    TECH_ALW,
    LTERM_ALW,
    SPEC_ALW,
    DNGR_ALW,
    TRAF_SPRT_M,
    TRT_ALW,
    PRTRT_ALW,
    MEAL_SPRT_M,
    LVSPRT_ALW,
    FXMN_ALW,
    HOLI_ALW,
    OT_ALW,
    NGT_ALW,
    BNS,
    NOREST_ALW,
    SPC_BNS,
    PTRAIN_MN,
    ATT_ALW,
    TVAC_BON,
    FX_EDU_S,
    TEXT_RSRCH: Variant): integer;

implementation

uses GBDMT, pay,
   //급여 헤더파일
    GBNPENCT, GBCARECT, GBJAEHYT, GBPYNMMT, GBSALBCT, GBSPALHT, GBTAXRAT, GBMAWULT, GBMOSALT, GBPYWELM,
   //안사 헤더파일
    GAAPOINT, GBSASOCT,
    mUtils;

function KRound(X: Integer): Integer;
var
    Temp: Integer;

begin
    Temp := Cut_10(Trunc(X));

    if (X - Temp) >= 5 then
        Result := X + 10 - (X - Temp)
    else if (X - Temp) < 5 then
        Result := X - (X - Temp);
end;

function KDRound(X: Double): Double;
var
    Temp: Integer;

begin
    Temp := Cut_10(Trunc(X));

    if (X - Temp) >= 5 then
        Result := X + 10 - (X - Temp)
    else if (X - Temp) < 5 then
        Result := X - (X - Temp);
end;

function RRound(X: Integer): Integer;
var
    Temp: Integer;

begin
    Temp := (X mod 10);
    Result := X - Temp;
end;

function URound(X: Integer): Integer;
var
    Temp: Integer;

begin
    Temp := (X mod 10);
    if Temp >= 5 then
        Result := X - Temp + 10
    else
        Result := X;
end;

{*----------------------------------------------------------------------------*
 *    급여계산에 사용되는 변수를 모두지운다                                   *
 *----------------------------------------------------------------------------*}

procedure clear_all_variables();
begin
    i_FTMP1 := 0.000; //  지급율                        */
    g_error := FALSE; //*  sql error                     */

    c_CTMP1 := '';
    c_CTMP2 := '';
    i_NTMP1 := 0;
    i_NTMP2 := 0;
    i_NTMP3 := 0;
    i_NTMP4 := 0;

    i_EXCEPT_YN := 0;

    WOK_KUN := 0;      //  근속개월 산정용 변수  (계산용)   */
    WOK_KUNYY := 0;    //  근속개월 산정용 변수  (년수용)   */
    WOK_KUNYY_1 := 0;
    WOK_KUNMM := 0;    //  근속개월 산정용 변수  (개월용)   */
    KUN_DD := 0;       //  근속개월 산정용 변수  (일자용)   */
    WOK_ENDIL := 0;

    i_NTMP_TOTBONG := 0;
    i_NORMAL_SAL1 := 0;
    i_TOTAL_SANG := 0;

    i_yp_sang := 0;     // 상여 세금계산용 */
    i_gn_sang := 0;     // 상여 세금계산용 */
    i_gwapyo_sang := 0; // 상여 세금계산용 */

    WK_COMP1 := 0;
    WK_COMP2 := 0;

    JUG_DD := 0;        // 정직기간(일자) 계산용 변수 */
    GAM_DD := 0;        // 감봉기간(일자) 계산용 변수 */
    HAE_MM := 0;        // 직위해제기간(개월) 계산용 변수 */
    HAE_DD := 0;        // 직위해제기간(일자) 계산용 변수 */
    YOU_DD := 0;        // 유학기간(일자) 계산용 변수 */
    HYU_DD := 0;        // 휴직기간(일자) 계산용 변수 */

    BOK_DD := 0;        // 복직일수 계산용 변수       */

    tem_IN_HOSPI_YY := ''; //     입사년            */
    tem_IN_HOSPI_YM := ''; //     입사년월          */
    tem_IN_HOSPI_MM := ''; //     입사월            */
    tem_IN_HOSPI_DD := ''; //     입사일자          */

   // 의료보험 등급표 */
    tca_CARE_GRCD := ''; // 등급                         */
    tca_STD_MONY := 0;   // 표준보수월액                 */
    tca_FR_MONY := 0;    // 보수월액 (FROM)              */
    tca_TO_MONY := 0;    // 보수월액 (TO)                */
    tca_CARE_MONY := 0;  // 보험료(사용자)               */

   // 국민연금 테이블 */
    tnp_NPEN_GRCD := ''; // 등급                         */
    tnp_STD_MONY := 0;   // 표준보수월액                 */
    tnp_FR_MONY := 0;    // 보수월액 (FROM)              */
    tnp_TO_MONY := 0;    // 보수월액 (TO)                */
    tnp_NPEN_MONY := 0;  // 국민연금(결정금액)           */

   // 급여항목별 금액테이블 */
    tpm_ITM_LAR_CD := '';   //    급여항목대분코드대분코드  */
    tpm_ITM_SMA_CD := '';   //    급여항목대분코드대분코드  */
    tpm_ITM_MN := 0;        //    급여항목 금액             */

   // 지정진료상하한선 테이블 */
    tlh_POSRK_CD := '';     //    직급코드                  */
    tlh_MAX_VALUE := 0;     //    상한선(금액)              */
    tlh_MIN_VALUE := 0;     //    하한선(금액)              */

   // 재형저축 테이블 */
    tja_SEQ_NO := '';      //    순번                  */
    tja_ID := '';          //    개인번호              */
    tja_SVG_CLS := '';     //    저축구분              */
    tja_BNK_CD := '';      //    은행보험회사코드      */
    tja_ACCNO := '';       //    구좌번호              */
    tja_PY_YR := 0;        //    불입년수              */
    tja_PY_SDT := '';      //    불입개시일자          */
    tja_EDT := '';         //    불입종료일자          */
    tja_CANCEL_DT := '';   //    취소일자              */
    tja_YR_PY_MONY := 0;   //    년간 불입액           */
    tja_MN_PY_MONY := 0;   //    월간 불입액           */
    tja_BOS_SUPP := 0;     //    지원금                */
    tja_END_CLS := '';     //    종료구분              */
    tja_EDIT_DT := '';     //    수정일자              */
    tja_EDIT_ID := '';     //    수정자                */

   // 마을금고 테이블 */
    tmw_ID := '';          //    개인번호                  */
    tmw_LND_DT := '';      //    대출일자                  */
    tmw_LND_EDT := '';     //    대출만기일자              */
    tmw_LND_TERM := 0;     //    대출기간                  */
    tmw_LND_MONY := 0;     //    대출금액                  */
    tmw_TMON_MONY := 0;    //    금월상환금액              */
    tmw_TMON_IJA := 0;     //    금월상환이자              */
    tmw_RMAINDR := 0;      //    상환후 잔액               */

   // 발령사항 테이블 */
    taa_ID := '';         //    개인번호                  */
    taa_DTE := '';        //    발령일자                  */
    taa_CLS_CD := '';     //    발령구분코드              */
    taa_JOBTYPE_CD := ''; //    발령직종코드              */
    taa_POSRK_CD := '';   //    발령직급코드              */
    taa_DUTY_CD := '';    //    발령직책코드              */
    taa_PYSTEP := '';     //    발령호봉                  */
    taa_BLN_CD := '';     //    발령소속코드              */
    taa_WKAT_CD := '';    //    근무지코드                */
    taa_CTNT := '';       //    발령내역                  */
    taa_EDTE := '';       //    발령종료일자              */
    taa_JOB_CD := '';     //    발령직무코드              */

   // 월별급여  */
    tsa_ID := '';          //    개인번호                  */
   // 급여기본정보  */
    tss_ID := '';          //P     개인번호            */
    tsa_JOBTYPE_CD := '';  //      직종코드            */
    tsa_NM := '';          //      성명                */
    tsa_SSN := '';         //      주민등록번호        */
    tsa_JOBTYPE1_CD := ''; //      직종구분            */
    tsa_POSRK_CD := '';    //      직급코드            */
    tsa_NEW_PYSTEP := '';  //      최신호봉            */
    tsa_OLD_PYSTEP := '';  //      구호봉              */
    tsa_CU_DUTY_CD := '';  //      현재직책코드        */
    tsa_COST_UNT_CD := ''; //      책임회계단위코드    */
    tsa_PYSTEP_DT := '';   //      현호봉승급기준일자  */
    tsa_IN_HOSPI_DT := ''; //      입사일자            */
    tsa_ENTR_CLS_CD := ''; //      발령구분코드        */
    tsa_OLD_ID := '';      //      이전개인번호        */
    tsa_RINSU_CP := '';    //      단체퇴직보험가입회사*/
    tsa_RINSU_NO := '';    //      단체퇴직보험가입번호*/
    tsa_RET_PEN_CP := '';  //      퇴직연금가입회사    */
    tsa_RET_PEN_NO := '';  //      퇴직연금가입번호    */
    tsa_PYBON_CLS := '';   //      급상여처리구분      */
    tsa_OTH_CLS := '';     //      기타처리구분        */
    tsa_SPSE := '';        //      배우자              */
    tsa_DTAX_SPRT := 0;    //      세공제부양가족      */
    tsa_SPRT := 0;         //      부양가족            */
    tsa_ROLD_SPRT := 0;    //      경로부양            */
    tsa_CRIPPLE := 0;      //      장애자              */
    tsa_F_HUSEH := '';     //      여자세대주          */
    tsa_NO_HOUSE := '';    //      무주택              */
    tsa_DINCME_D := '';    //      맞벌이공제구분      */
    tsa_SPARE_1 := 0;      //      예비1               */
    tsa_SPARE_2 := 0;      //      의료보험결정              */
    tsa_DUTY_ALWCD := '';  //      직책수당코드        */
    tsa_TECH_ALWCD := '';  //      기술수당코드        */
    tsa_JD_ALWCD := '';    //      전담수당코드        */
    tsa_MNTR_ALWCD := '';  //      출납수당코드        */
    tsa_SPEC_ALWCD := '';  //      별정수당코드        */
    tsa_SP_C_ALWCD := '';  //      별정직책수당코드    */
    tsa_SP_P_ALWCD := '';  //      별정업무보조수당코드*/
    tsa_SP_E_ALWCD := '';  //      별정전문직수당코드  */
    tsa_AUDT_ALWCD := '';  //      감사수당코드        */
    tsa_SEC_ALWCD := '';   //      비서수당코드        */
    tsa_LDR_ALWCD := '';   //      반장수당코드        */
    tsa_FXMN_ALWCD := '';  //      정액수당코드        */
    tsa_DNGR_ALWCD := '';  //      위험수당코드        */
    tsa_DWOO_ALWCD := '';  //      대우수당코드        */
    tsa_PRMT_ALWCD := '';  //      업무보조비코드      */
    tsa_OTH1_ALWCD := '';  //      기타수당코드1       */
    tsa_OTH2_ALWCD := '';  //      기타수당코드2       */
    tsa_OTH3_ALWCD := '';  //      기타수당코드3       */
    tsa_OTH4_ALWCD := '';  //      기타수당코드4       */
    tsa_OTH5_ALWCD := '';  //      기타수당코드5       */
    tsa_SDAY_ALWCD := '';  //      장애인의날 행사지원수당코드 */
    tsa_UNFEE_DEDCD := ''; //      노조회비코드        */
    tsa_DON_DEDCD := '';   //      기숙사비코드        */
    tsa_LFUND_DEDCD := ''; //      장기발전기금코드    */
    tsa_ASCN_DEDCD := '';  //      협회비코드          */
    tsa_HAMSU_DEDCD := ''; //      함수회비코드        */
    tsa_HAMSU_DED := 0;    //      함수회비            */
    tsa_PARKI_DEDCD := ''; //      주차요금코드        */
    tsa_BNKLN_DEDCD := ''; //      은행대출금코드      */
    tsa_TENI_DEDCD := '';  //      테니스회비코드      */
    tsa_DOCT_DEDCD := '';  //      의국회비코드        */
    tsa_IMMI_DEDCD := '';  //      내과임상공제코드    */
    tsa_OTH1_DEDCD := '';  //      기타공제코드1       */
    tsa_OTH2_DEDCD := '';  //      기타공제코드2       */
    tsa_OTH3_DEDCD := '';  //      기타공제코드3       */
    tsa_OTH4_DEDCD := '';  //      기타공제코드4       */
    tsa_OTH5_DEDCD := '';  //      기타공제코드5       */
    tsa_MIDDLE_CLS := '';  //      중학학자금구분      */
    tsa_HIGH_CLS := '';    //      고교학자금구분      */
    tsa_UNIV_FEE := 0;     //      대학학자금          */
    tsa_WK_ABS_CLS := '';  //      근태예비            */
    tsa_WK_CUT_CLS := '';  //      근태감봉구분        */
    tsa_WK_CUT_FDT := '';  //      근태감봉시작일자    */
    tsa_WK_CUT_TDT := '';  //      근태감봉종료일자    */
    tsa_WK_SIC_CLS := '';  //      근태병가구분        */
    tsa_WK_SIC_FDT := '';  //      근태병가시작일자    */
    tsa_WK_SIC_TDT := '';  //      근태병가종료일자    */
    tsa_WK_SUS_CLS := '';  //      근태휴직구분        */
    tsa_WK_SUS_FDT := '';  //      근태휴직시작일자    */
    tsa_WK_SUS_TDT := '';  //      근태휴직종료일자    */
    tsa_WK_EDU_CLS := '';  //      근태연수구분        */
    tsa_WK_EDU_FDT := '';  //      근태연수시작일자    */
    tsa_WK_EDU_TDT := '';  //      근태연수종료일자    */
    tsa_WK_PA_CLS := '';   //      근태파견구분        */
    tsa_WK_PA_FDT := '';   //      근태파견시작일자    */
    tsa_WK_PA_TDT := '';   //      근태파견종료일자    */
    tsa_PA_PL_CLS := '';   //      파견지구분          */
    tsa_WK_SSP_CLS := '';  //      근태정직구분        */
    tsa_WK_SSP_FDT := '';  //      근태정직시작일자    */
    tsa_WK_SSP_TDT := '';  //      근태정직종료일자    */
    tsa_WK_OTH1 := '';     //      산전후휴가 0214   */
    tsa_WK_OTH1_FDT := ''; //      근태시작일자   */
    tsa_WK_OTH1_MDT := ''; //      근태일자(60일)   */
    tsa_WK_OTH1_TDT := ''; //      근태종료일자   */
    tsa_WK_OTH2 := '';     //      근태기타근태코드2   */
    tsa_WK_OTH3 := '';     //      근태기타근태코드3   */
    tsa_OT_HOL_WK := 0;    //      특근휴근일수        */
    tsa_OT_HOL_TM := 0;    //      특근휴근근무시간    */
    tsa_OT_OVR_TM := 0;    //      특근시간외근무시간  */
    tsa_OT_NGT_TM := 0;    //      특근야간근무시간    */
    tsa_OT_NORMAL := 0;    //      특근통상야근        */
    tsa_OT_PTM_WTM := 0;   //      특근시간제근무시간  */
    tsa_OT_PTM_OTM := 0;   //      특근시간제시간외시간*/
    tsa_OT_TM1 := 0;       //      특근명절근무시간    */
    tsa_OT_TM2 := 0;       //      특근시간제주휴일시간*/
    tsa_OT_TM3 := 0;       //      특근기타시간3       */
    tsa_OT_TM4 := 0;       //      특근기타시간4       */
    tsa_ABS_DAYS := 0;     //      결근일수            */
    tsa_UNPAY_DAYS := 0;   //      무급휴가일수        */
    tsa_RETRO_DAYS := 0;   //      소급일수
    tsa_D_LAZY_DAYS := 0;
    tsa_OTH_PY1 := 0;      //      기타지급1           */
    tsa_OTH_PY2 := 0;      //      기타지급2           */
    tsa_TEEN_FEE := 0;     //      중고학자금          */
    tsa_TEACH_NO := '';    //      교원공제번호        */
    tsa_TEACH_NUM := 0;    //      교원공제구좌수      */
    tsa_TEACH_MN := 0;     //      교원공제금          */
    tsa_TEACH_LND := 0;    //      교원공제대출금      */
    tsa_NPEN_MONY := 0;    //      국민연금            */
    tsa_NPEN_GRCD := '';   //      국민연금등급코드    */
    tsa_NPEN_DCSN := 0;    //      국민연금결정액      */
    tsa_OTH_D_MN1 := 0;    //      기타공제금액1       */
    tsa_OTH_D_MN2 := 0;    //      기타공제금액2       */
    tsa_DEPOSIT := 0;      //      정산예치금          */
    tsa_CAREINS_NO := '';  //      의료보험증번호      */
    tsa_PY_BNK_CD1 := '';  //      지급은행코드1       */
    tsa_PY_BOOK_1 := '';   //      급여이체통장번호1   */
    tsa_PY_BNK_CD2 := '';  //      지급은행코드2       */
    tsa_PY_BOOK_2 := '';   //      급여이체통장번호2   */
    tsa_B_RATE := 0.0;     //      상여지급율          */
    tsa_RET_M_NY := '';    //      퇴직금중간정산일자  */
    tsa_RET_DT := '';      //      퇴직일자            */

    tsa_ABS_DAYS   := 0;     //      결근일수            */
    tsa_UNPAY_DAYS := 0;   //      무급휴가일수        */
    tsa_RETRO_DAYS := 0;   //      소급일수
    tsa_D_LAZY_DAYS := 0;


    tmo_ABS_DAYS := 0;     //      결근일수            */
    tmo_UNPAY_DAYS := 0;   //      무급휴가일수        */
    tmo_RETRO_DAYS := 0;   //      소급일수
    tmo_D_LAZY_DAYS := 0;


    tmo_JOBTYPE_CD := '';  //      직종코드            */
    tmo_POSRK_CD := '';    //      직급코드            */
    tmo_PYMT_HUND := 0;    //      본봉100%        */

    tmo_ABS_ALW   := 0;    //*결근일수             */
    tmo_UNPAY_ALW := 0;    //*무급휴가일수             */
    tmo_RETRO_ALW := 0;    //*소급일일수             */
    tmo_D_LAZY_ALW := 0;

    tmo_PYMT_HUND := 0;    // 임시 (본봉 + 장애인진료수당 + 직책수당 + 가족수당)

    tmo_PYMT_BON := 0;     //      본봉            */
    tmo_DUTY_ALW := 0;     //      직책수당        */
    tmo_JOB_ALW := 0;      //      직무수당        */
    tmo_TRT_ALW := 0;      //      진료수당        */
    tmo_PRTRT_ALW := 0;    //      지정진료수당    */
    tmo_TECH_ALW := 0;     //      기술수당        */
    tmo_JD_ALW := 0;       //      전담수당        */   2008-01-14
    tmo_MNTR_ALW := 0;     //      출납수당        */
    tmo_SPEC_ALW := 0;     //      별정수당        */
    tmo_AUDT_ALW := 0;     //      감사수당        */
    tmo_SEC_ALW := 0;      //      비서수당        */
    tmo_LDR_ALW := 0;      //      반장수당        */
    tmo_FXMN_ALW := 0;     //      정액수당        */
    tmo_LTERM_ALW       := 0;    //      장기근속수당    */
    tmo_LVSPRT_ALW      := 0;   //      가계보조수당    */
    tmo_MEAL_SPRT_M := 0;  //      급식보조비      */
    tmo_TRAF_SPRT_M := 0;  //      교통보조비      */
    tmo_FAMLY_ALW := 0;    //      가족수당        */
   //2019.07.11 비과세 가족수당 추가 -start
    tmo_FAMLY_ALW_EM := 0 ;
   //2019.07.11 비과세 가족수당 추가 -end

    tmo_DNGR_ALW := 0;     //      위험수당        */
    tmo_DWOO_ALW := 0;     //      대우수당        */
    tmo_OTH1_ALW := 0;     //      기타수당1       */
    tmo_OTH2_ALW := 0;     //      기타수당2       */
    tmo_OTH3_ALW := 0;     //      기타수당3       */
    tmo_OTH4_ALW := 0;     //      기타수당4       */
    tmo_OTH5_ALW := 0;     //      기타수당5       */
    tmo_BBNS_ALW := 0;     //      상여수당책정액
    tmo_BNS_ALW  := 0;     //      상여수당지급액
    tmo_SDAY_ALW := 0;     //      장애인의날 행사지원수당 */
    tmo_OTHER_PY1 := 0;    //      기타지급1       */
    tmo_OTHER_PY2 := 0;    //      기타지급2       */
    tmo_OTHER_PY3 := 0;    //      기타지급2       */
    tmo_TEEN_FEE := 0;     //      중고학자금      */
    tmo_UNIV_SPRT := 0;    //      대학학비보조    */
    tmo_PRMT_ALW := 0;     //      업무보조비      */
    tmo_HOLI_ALW := 0;     //      휴일근무수당    */
    tmo_OT_ALW := 0;       //      시간외수당      */
    tmo_NGT_ALW := 0;      //      야간근무수당    */
    tmo_NNGT_ALW := 0;     //      통상야근수당    */
    tmo_PTM_PTMPY := 0;    //      시간제시간급    */
    tmo_PTM_PMMPY := 0;    //
    tmo_PTM_OTPY := 0;     //      시간제ＯＴ수당  */
    tmo_BNS := 0;          //      상여금          */
    tmo_SPC_BNS := 0;      //      특별상여금      */
    tmo_PTRAIN_MN := 0;    //      체력단련비      */
    tmo_ATT_ALW := 0;      //      정근수당        */
    tmo_INCNTIV := 0;      //      성과급          */
    tmo_NOREST_ALW := 0;   //      연월차수당      */
    tmo_WFARE_ALW := 0;    //      선택적복지수당  */
    tmo_PY_GATAX := 0;     //      급여갑근세      */
    tmo_PY_TAX_D := 0;     //      급여세액공제    */
    tmo_PY_FUND_MN := 0;   //      급여기금출연금  */
    tmo_PY_GATAX_C := 0;   //      갑근세징수액    */
    tmo_PY_RES_TAX := 0;   //      급여주민세      */
    tmo_BNS_GATAX := 0;    //      상여갑근세      */
    tmo_BNS_TAX_D := 0;    //      상여세액공제    */
    tmo_BNS_FUND_MN := 0;  //      상여기금출연    */
    tmo_BNS_GATAX_C := 0;  //      상여갑근세징수  */
    tmo_BNS_RES_TAX := 0;  //      상여주민세      */
    tmo_JAEH_SVG := 0;     //      재형저축        */
    tmo_WKER_SVG := 0;     //      근로자장기저축  */
    tmo_RURAL_TAX := 0;    //      농어촌특별세    */
    tmo_EXEMPT := 0;       //      비과세          */   //2021.01.04 부터 사용...
    tmo_TEACH_MN := 0;     //      교원공제금      */
    tmo_TEACH_LND := 0;    //      교원공제대출    */
    tmo_NPEN_MONY := 0;    //      국민연금        */
    tmo_CAREINS_MN := 0;   //      의료보험료      */
    tmo_VILBNK_RPY := 0;   //      마을금고상환    */
    tmo_UNFEE_DED := 0;    //      노조회비        */
    tmo_DON_DED := 0;      //      기숙사비        */
    tmo_LFUND_DED := 0;    //      장기발전기금    */
    tmo_ASCN_DED := 0;     //      간호협회비      */
    tmo_HAMSU_DED := 0;    //      함수회비        */
    tmo_PARKI_DED := 0;    //      주차요금        */
    tmo_BNKLN_DED := 0;    //      은행대출상환    */
    tmo_DONAT_MONY := 0;   //      기부금          */
    tmo_OTH_TENNIS := 0;   //      기타테니스      */
    tmo_OTH_DR := 0;       //      기타의국        */
    tmo_OTH_INLAB := 0;    //      기타내과임상    */
    tmo_OTH_D_MN1 := 0;    //      기타공제금액1   */
    tmo_OTH_D_MN2 := 0;    //      기타공제금액2   */
    tmo_OTH_WFARE := 0;    //      선택적복지초과금*/
    tmo_DEPOSIT := 0;      //      정산예치금      */
    tmo_BOOK_MAGA := 0;    //      도서잡지대      */
    tmo_EMP_INS := 0;      //      고용보험        */
    tmo_INDI_INS := 0;     //      산재보험        */
    tmo_D_MONY_SUM := 0;   //      공제액계        */
    tmo_PY_T_SUM := 0;     //      급여총액        */
    tmo_NETINCOM := 0;     //      실수령액        */
    tmo_CREDIT_FS := 0;    //      채권가압류      */
    tmo_ONWTCH_MN := 0;    //      당직비          */
    tmo_TVAC_BON := 0;     //      명절휴가비      */
    tmo_STVAC_BON := 0;    //      여름휴가비      */
    tmo_RCV_AMT := 0;      //      수납액          */
    tmo_RSRCH_ALW := 0;    //      연구보조비      */
    tmo_NT_TEACH_S := 0;   //      국고교원보조    */
    tmo_FX_EDU_S := 0;     //      정액교육지원비  */
    tmo_TEXT_RSRCH := 0;   //      교재연구비      */
    tmo_PROF_RSRCH := 0;   //      교수직연구비    */
    tmo_PROF_DENBN := 0;   //      교수직치과성과급*/
    tmo_TVAC_WKALW := 0;   //      명절근무수당    */
    tmo_SP_C_ALW := 0;     //      별정직책수당    */
    tmo_SP_P_ALW := 0;     //      별정업무보조수당*/
    tmo_SP_E_ALW := 0;     //      별정전문직수당  */
    tmo_NORMAL_SAL := 0;   //      통상임금        */
    tmo_TRA_SPRT_ALW := 0; //      교통보조금        */
    tmo_COO_TRT_ALW := 0;
    tmo_RETCOM_D_MN := 0;  //      연말정산 결정세액
    tmo_RETCOM_ALW := 0;
    tmo_UNFEE_MN := 0;
    tmo_CON_TRT_ALW := 0;
    tmo_COMMENT := '';
    //2015.01.26 비과세금액 생성 -start
    tmo_EMP_CALC:= 0;
    //2015.01.26 비과세금액 생성 -end

   // 소급기본정보  */
    tss_ID := '';          //P     개인번호            */
    tss_JOBTYPE_CD := '';  //      직종코드            */
    tss_NM := '';          //      성명                */
    tss_SSN := '';         //      주민등록번호        */
    tss_JOBTYPE1_CD := ''; //      직종구분            */
    tss_POSRK_CD := '';    //      직급코드            */
    tss_NEW_PYSTEP := '';  //      최신호봉            */
    tss_OLD_PYSTEP := '';  //      구호봉              */
    tss_CU_DUTY_CD := '';  //      현재직책코드        */
    tss_COST_UNT_CD := ''; //      책임회계단위코드    */
    tss_PYSTEP_DT := '';   //      현호봉승급기준일자  */
    tss_IN_HOSPI_DT := ''; //      입사일자            */
    tss_ENTR_CLS_CD := ''; //      발령구분코드        */
    tss_OLD_ID := '';      //      이전개인번호        */
    tss_RINSU_CP := '';    //      단체퇴직보험가입회사*/
    tss_RINSU_NO := '';    //      단체퇴직보험가입번호*/
    tss_RET_PEN_CP := '';  //      퇴직연금가입회사    */
    tss_RET_PEN_NO := '';  //      퇴직연금가입번호    */
    tss_PYBON_CLS := '';   //      급상여처리구분      */
    tss_OTH_CLS := '';     //      기타처리구분        */
    tss_SPSE := '';        //      배우자              */
    tss_DTAX_SPRT := 0;    //      세공제부양가족      */
    tss_SPRT := 0;         //      부양가족            */
    tss_ROLD_SPRT := 0;    //      경로부양            */
    tss_CRIPPLE := 0;      //      장애자              */
    tss_F_HUSEH := '';     //      여자세대주          */
    tss_NO_HOUSE := '';    //      무주택              */
   //  tss_DINCME_D      := ''       ;       //      맞벌이공제구분      */
    tss_SPARE_1 := 0;      //      예비1               */
    tss_SPARE_2 := 0;      //      의료보험결정              */
    tss_DUTY_ALWCD := '';  //      직책수당코드        */
    tss_TECH_ALWCD := '';  //      기술수당코드        */
    tss_MNTR_ALWCD := '';  //      출납수당코드        */
    tss_SPEC_ALWCD := '';  //      별정수당코드        */
    tss_SP_C_ALWCD := '';  //      별정직책수당코드    */
    tss_SP_P_ALWCD := '';  //      별정업무보조수당코드*/
    tss_SP_E_ALWCD := '';  //      별정전문직수당코드  */
    tss_AUDT_ALWCD := '';  //      감사수당코드        */
    tss_SEC_ALWCD := '';   //      비서수당코드        */
    tss_LDR_ALWCD := '';   //      반장수당코드        */
    tss_FXMN_ALWCD := '';  //      정액수당코드        */
    tss_DNGR_ALWCD := '';  //      위험수당코드        */
    tss_DWOO_ALWCD := '';  //      대우수당코드        */
    tss_PRMT_ALWCD := '';  //      업무보조비코드      */
    tss_OTH1_ALWCD := '';  //      기타수당코드1       */
    tss_OTH2_ALWCD := '';  //      기타수당코드2       */
    tss_OTH3_ALWCD := '';  //      기타수당코드3       */
    tss_OTH4_ALWCD := '';  //      기타수당코드4       */
    tss_OTH5_ALWCD := '';  //      기타수당코드5       */
    tss_UNFEE_DEDCD := ''; //      노조회비코드        */
    tss_DON_DEDCD := '';   //      기숙사비코드        */
    tss_LFUND_DEDCD := ''; //      장기발전기금코드    */
    tss_ASCN_DEDCD := '';  //      협회비코드          */
    tss_HAMSU_DEDCD := ''; //      함수회비코드        */
    tss_HAMSU_DED := 0;    //      함수회비            */
    tss_PARKI_DEDCD := ''; //      주차요금코드        */
    tss_BNKLN_DEDCD := ''; //      은행대출금코드      */
    tss_TENI_DEDCD := '';  //      테니스회비코드      */
    tss_DOCT_DEDCD := '';  //      의국회비코드        */
    tss_IMMI_DEDCD := '';  //      내과임상공제코드    */
    tss_OTH1_DEDCD := '';  //      기타공제코드1       */
    tss_OTH2_DEDCD := '';  //      기타공제코드2       */
    tss_OTH3_DEDCD := '';  //      기타공제코드3       */
    tss_OTH4_DEDCD := '';  //      기타공제코드4       */
    tss_OTH5_DEDCD := '';  //      기타공제코드5       */
    tss_MIDDLE_CLS := '';  //      중학학자금구분      */
    tss_HIGH_CLS := '';    //      고교학자금구분      */
    tss_UNIV_FEE := 0;     //      대학학자금          */
    tss_WK_ABS_CLS := '';  //      근태예비            */
    tss_WK_CUT_CLS := '';  //      근태감봉구분        */
    tss_WK_CUT_FDT := '';  //      근태감봉시작일자    */
    tss_WK_CUT_TDT := '';  //      근태감봉종료일자    */
    tss_WK_SIC_CLS := '';  //      근태병가구분        */
    tss_WK_SIC_FDT := '';  //      근태병가시작일자    */
    tss_WK_SIC_TDT := '';  //      근태병가종료일자    */
    tss_WK_SUS_CLS := '';  //      근태휴직구분        */
    tss_WK_SUS_FDT := '';  //      근태휴직시작일자    */
    tss_WK_SUS_TDT := '';  //      근태휴직종료일자    */
    tss_WK_EDU_CLS := '';  //      근태연수구분        */
    tss_WK_EDU_FDT := '';  //      근태연수시작일자    */
    tss_WK_EDU_TDT := '';  //      근태연수종료일자    */
    tss_WK_PA_CLS := '';   //      근태파견구분        */
    tss_WK_PA_FDT := '';   //      근태파견시작일자    */
    tss_WK_PA_TDT := '';   //      근태파견종료일자    */
    tss_PA_PL_CLS := '';   //      파견지구분          */
    tss_WK_SSP_CLS := '';  //      근태정직구분        */
    tss_WK_SSP_FDT := '';  //      근태정직시작일자    */
    tss_WK_SSP_TDT := '';  //      근태정직종료일자    */
    tss_WK_OTH1 := '';     //      근태기타근태코드1   */
    tss_WK_OTH1_FDT := ''; //      근태기타1시작일자   */
    tss_WK_OTH1_TDT := ''; //      근태기타1종료일자   */
    tss_WK_OTH2 := '';     //      근태기타근태코드2   */
    tss_WK_OTH3 := '';     //      근태기타근태코드3   */
    tss_OT_HOL_WK := 0;    //      특근휴근일수        */
    tss_OT_HOL_TM := 0;    //      특근휴근일수        */
    tss_OT_OVR_TM := 0;    //      특근시간외근무시간  */
    tss_OT_NGT_TM := 0;    //      특근야간근무시간    */
    tss_OT_NORMAL := 0;    //      특근통상야근        */
    tss_OT_PTM_WTM := 0;   //      특근시간제근무시간  */
    tss_OT_PTM_OTM := 0;   //      특근시간제시간외시간*/
    tss_OT_TM1 := 0;       //      특근명절근무시간    */
    tss_OT_TM2 := 0;       //      특근시간제주휴일시간*/
    tss_OT_TM3 := 0;       //      특근기타시간3       */
    tss_OT_TM4 := 0;       //      특근기타시간4       */
    tss_ABS_DAYS   := 0;     //      결근일수            */
    tss_UNPAY_DAYS := 0;
    tss_RETRO_DAYS := 0;
    tss_D_LAZY_DAYS := 0;

    tss_OTH_PY1 := 0;      //      기타지급1           */
    tss_OTH_PY2 := 0;      //      기타지급2           */
    tss_TEEN_FEE := 0;     //      중고학자금          */
    tss_TEACH_NO := '';    //      교원공제번호        */
    tss_TEACH_NUM := 0;    //      교원공제구좌수      */
    tss_TEACH_MN := 0;     //      교원공제금          */
    tss_TEACH_LND := 0;    //      교원공제대출금      */
    tss_NPEN_MONY := 0;    //      국민연금            */
    tss_NPEN_GRCD := '';   //      국민연금등급코드    */
    tss_NPEN_DCSN := 0;    //      국민연금결정액      */
    tss_OTH_D_MN1 := 0;    //      기타공제금액1       */
    tss_OTH_D_MN2 := 0;    //      기타공제금액2       */
    tss_DEPOSIT := 0;      //      정산예치금          */
    tss_CAREINS_NO := '';  //      의료보험증번호      */
    tss_PY_BNK_CD1 := '';  //      지급은행코드1       */
    tss_PY_BOOK_1 := '';   //      급여이체통장번호1   */
    tss_PY_BNK_CD2 := '';  //      지급은행코드2       */
    tss_PY_BOOK_2 := '';   //      급여이체통장번호2   */
    tss_B_RATE := 0.0;     //      상여지급율          */
    tss_RET_M_NY := '';    //      퇴직금중간정산일자  */
    tss_RET_DT := '';      //      퇴직일자            */

    tss_JOBTYPE_CD := ''; //      직종코드            */
    tss_POSRK_CD := '';   //      직급코드            */

    tss_ABS_ALW   := 0;    //*결근일수             */
    tss_UNPAY_ALW := 0;    //*무급휴가일수             */
    tss_RETRO_ALW := 0;    //*소급일일수             */
    tss_D_LAZY_ALW := 0;

    tss_PYMT_HUND := 0;   //      본봉100%        */
    tss_PYMT_BON := 0;    //      본봉            */
    tss_DUTY_ALW := 0;    //      직책수당        */
    tss_JOB_ALW := 0;     //      직무수당        */
    tss_TRT_ALW := 0;     //      진료수당        */
    tss_PRTRT_ALW := 0;   //      지정진료수당    */
    tss_TECH_ALW := 0;    //      기술수당        */
    tss_MNTR_ALW := 0;    //      출납수당        */
    tss_SPEC_ALW := 0;    //      별정수당        */
    tss_AUDT_ALW := 0;    //      감사수당        */
    tss_SEC_ALW := 0;     //      비서수당        */
    tss_LDR_ALW := 0;     //      반장수당        */
    tss_FXMN_ALW := 0;    //      정액수당        */
    tss_LTERM_ALW := 0;   //      장기근속수당    */
    tss_LVSPRT_ALW := 0;  //      가계보조수당    */
    tss_MEAL_SPRT_M := 0; //      급식보조비      */
    tss_TRAF_SPRT_M := 0; //      교통보조비      */
    tss_FAMLY_ALW := 0;   //      가족수당        */
    tss_DNGR_ALW := 0;    //      위험수당        */
    tss_DWOO_ALW := 0;    //      대우수당        */
    tss_OTH1_ALW := 0;    //      기타수당1       */
    tss_OTH2_ALW := 0;    //      기타수당2       */
    tss_OTH3_ALW := 0;    //      기타수당3       */
    tss_OTH4_ALW := 0;    //      기타수당3       */
    tss_OTH5_ALW := 0;    //      기타수당3       */
    tss_BNS_ALW  := 0;    //      상여수당        */
    tss_OTHER_PY1 := 0;   //      기타지급1       */
    tss_OTHER_PY2 := 0;   //      기타지급2       */
    tss_TEEN_FEE := 0;    //      중고학자금      */
    tss_UNIV_SPRT := 0;   //      대학학비보조    */
    tss_PRMT_ALW := 0;    //      업무보조비      */
    tss_HOLI_ALW := 0;    //      휴일근무수당    */
    tss_OT_ALW := 0;      //      시간외수당      */
    tss_NGT_ALW := 0;     //      야간근무수당    */
    tss_NNGT_ALW := 0;    //      통상야근수당    */
    tss_PTM_PTMPY := 0;   //      시간제시간급    */
    tss_PTM_PMMPY := 0;   //      시간제시간급    */
    tss_PTM_OTPY := 0;    //      시간제ＯＴ수당  */
    tss_BNS := 0;         //      상여금          */
    tss_SPC_BNS := 0;     //      특별상여금      */
    tss_PTRAIN_MN := 0;   //      체력단련비      */
    tss_ATT_ALW := 0;     //      정근수당        */
    tss_INCNTIV := 0;     //      성과급          */
    tss_NOREST_ALW := 0;  //      연월차수당      */
    tss_PY_GATAX := 0;    //      급여갑근세      */
    tss_PY_TAX_D := 0;    //      급여세액공제    */
    tss_PY_FUND_MN := 0;  //      급여기금출연금  */
    tss_PY_GATAX_C := 0;  //      갑근세징수액    */
    tss_PY_RES_TAX := 0;  //      급여주민세      */
    tss_BNS_GATAX := 0;   //      상여갑근세      */
    tss_BNS_TAX_D := 0;   //      상여세액공제    */
    tss_BNS_FUND_MN := 0; //      상여기금출연    */
    tss_BNS_GATAX_C := 0; //      상여갑근세징수  */
    tss_BNS_RES_TAX := 0; //      상여주민세      */
    tss_JAEH_SVG := 0;    //      재형저축        */
    tss_WKER_SVG := 0;    //      근로자장기저축  */
    tss_RURAL_TAX := 0;   //      농어촌특별세    */
    tss_EXEMPT := 0;      //      비과세          */
    tss_TEACH_MN := 0;    //      교원공제금      */
    tss_TEACH_LND := 0;   //      교원공제대출    */
    tss_NPEN_MONY := 0;   //      국민연금        */
    tss_CAREINS_MN := 0;  //      의료보험료      */
    tss_VILBNK_RPY := 0;  //      마을금고상환    */
    tss_UNFEE_DED := 0;   //      노조회비        */
    tss_DON_DED := 0;     //      기숙사비        */
    tss_LFUND_DED := 0;   //      장기발전기금    */
    tss_ASCN_DED := 0;    //      간호협회비      */
    tss_HAMSU_DED := 0;   //      함수회비        */
    tss_PARKI_DED := 0;   //      주차요금        */
    tss_BNKLN_DED := 0;   //      은행대출상환    */
    tss_DONAT_MONY := 0;  //      기부금          */
    tss_OTH_TENNIS := 0;  //      기타테니스      */
    tss_OTH_DR := 0;      //      기타의국        */
    tss_OTH_INLAB := 0;   //      기타내과임상    */
    tss_OTH_D_MN1 := 0;   //      기타공제금액1   */
    tss_OTH_D_MN2 := 0;   //      기타공제금액2   */
    tss_DEPOSIT := 0;     //      정산예치금      */
    tss_BOOK_MAGA := 0;   //      도서잡지대      */
    tss_EMP_INS := 0;     //      고용보험        */
    tss_INDI_INS := 0;    //      산재보험        */
    tss_D_MONY_SUM := 0;  //      공제액계        */
    tss_PY_T_SUM := 0;    //      급여총액        */
    tss_NETINCOM := 0;    //      실수령액        */
    tss_CREDIT_FS := 0;   //      채권가압류      */
    tss_ONWTCH_MN := 0;   //      당직비          */
    tss_TVAC_BON := 0;    //      명절휴가비      */
    tss_RSRCH_ALW := 0;   //      연구보조비      */
    tss_NT_TEACH_S := 0;  //      국고교원보조    */
    tss_FX_EDU_S := 0;    //      정액교육지원비  */
    tss_TEXT_RSRCH := 0;  //      교재연구비      */
    tss_PROF_RSRCH := 0;  //      교수직연구비    */
    tss_PROF_DENBN := 0;  //      교수직치과성과급*/
    tss_TVAC_WKALW := 0;  //      명절근무수당    */
    tss_SP_C_ALW := 0;    //      별정직책수당    */
    tss_SP_P_ALW := 0;    //      별정업무보조수당*/
    tss_SP_E_ALW := 0;    //      별정전문직수당  */
    tss_NORMAL_SAL := 0;  //      통상임금        */
    tss_TRA_SPRT_ALW := 0;//      교통보조금        */
    tss_COO_TRT_ALW := 0;
    tmo_EM_DANG_ALW := 0;
    tmo_HEALTH_ALW := 0;
    tmo_IM_DANG_ALW := 0;
    tss_RETCOM_D_MN := 0;
    tss_RETCOM_ALW := 0;
    tss_HEALTH_ALW := 0;
    tss_JD_ALW := 0;
    tss_JD_ALWCD := '';

    tsb_ID        := '';  //*개인번호*/
    tsb_YR        := '';  //*작업년도*/
    tsb_IN_DTE    := '';  //*입사일*/
    tsb_AMT_B     := 0;   //*기본금*/
    tsb_AMT_A     := 0;   //*추가금*/
    tsb_USE_AMT   := 0;   //*사용액*/
    tsb_E_USE_AMT := 0;   //*초과금액*/
    tsb_GTAX      := 0;   //*갑근세*/
    tsb_JTAX      := 0;   //*주민세*/
    tsb_EMP_INS   := 0;   //*고용보험*/
    tsb_C_DTE     := '';  //*작업기준일*/
    tsb_END_CLS   := '';
end;


{*----------------------------------------------------------------------------*
 *    급여대상자수를 구한다.                                                  *
*----------------------------------------------------------------------------*}

function fn_get_workid1(): Integer;
var
    wADOQuery: TADOQuery;
    sSql, FDate: string;
begin
    result := 0;

    i_NTMP1 := 0;

    FDate := Get_Pay_Before_Month(FPAY_DT);

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    with wADOQuery do
    begin
        Sql.Clear;
        sSql := 'select   /*+ rule */ ' +
            '          count(ID)  ' +
            '   from   GBSALBCT   ' +
            '  where   JOBTYPE1_CD  = :JOBTYPE1_CD ' +
            '    and   ID = ISNULL( LTRIM(RTRIM(:ID_CALC)), ID )    ' +
         //            '    and   COST_UNT_CD != ''BOH''      '+
        '    and   (RET_DT IS NULL   ' +
            '           or   (RET_DT >= ' + '''' + Trim(FDate) + ''' and RET_DT <= ' + '''' + Trim(PAY_DT) + ''')) ';
         //'           or   (RET_DT >= ' + '''' + Trim(FDate) + ''' and RET_DT <= ' + '''' + Trim(FPAY_DT) + ''')) ';

      //'    and   ISNULL(LTRIM(RTRIM(RET_DT)), :PAY_DT ) <= :FPAY_DT ';
        Sql.Add(sSql);

        Parameters.ParamByName('JOBTYPE1_CD').Value := JOBTYPE1_CD;
        Parameters.ParamByName('ID_CALC').Value := ID_CALC;
      //Parameters.ParamByName('PAY_DT').Value := PAY_DT;
      //Parameters.ParamByName('FPAY_DT').Value := FPAY_DT;
        Open;
        i_NTMP1 := Fields[0].AsInteger;

        if (i_NTMP1 = 0) then
        begin
            wADOQuery.Destroy;
            Exit;
         //  dce_dbgwrite (DCE_LOG_ERROR,"<%04d>. 급여작업 해당작업자가 없다. \n",8);
        end;
    end;
    wADOQuery.Destroy;
    result := i_NTMP1;
end;

function fn_get_workid_G(): Integer;
var
  wADOQuery: TADOQuery;
  sSql: string;
const
  CPYBDAY = '24';  // 급여전일
begin
   result := 0;

   i_NTMP1 := 0;

   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GBDMS.ADOConnection1;
   with wADOQuery do
   begin
       Sql.Clear;
       sSql := ' SELECT /*+ rule */                                  ' +
               '        COUNT(ID)                                    ' +
               '   FROM GBSALBCT                                     ' +
               '  WHERE JOBTYPE1_CD  = :JOBTYPE1_CD                  ' +
               '    AND ID = ISNULL( LTRIM(RTRIM(:ID_CALC)), ID )    ' +
               '    AND ISNULL( LTRIM(RTRIM(RET_DT)), ''' + PAY_DT + ''' ) > ''' + Copy(FWORK_DT, 1, 6) + CPYBDAY + ''' ';
       Sql.Add(sSql);

       Parameters.ParamByName('JOBTYPE1_CD').Value := JOBTYPE1_CD;
       Parameters.ParamByName('ID_CALC').Value := ID_CALC;

       Open;
       i_NTMP1 := Fields[0].AsInteger;

       if (i_NTMP1 = 0) then
       begin
           wADOQuery.Destroy;
           Exit;
       end;
   end;
   wADOQuery.Destroy;
   result := i_NTMP1;
end;

function fn_get_workid_S(): Integer;
var
  wADOQuery: TADOQuery;
  sSql: string;
const
  CPYBDAY = '09';  // 급여전일
begin
   result := 0;

   i_NTMP1 := 0;

   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GBDMS.ADOConnection1;
   with wADOQuery do
   begin
       Sql.Clear;
       sSql := ' SELECT /*+ rule */                                  ' +
               '        COUNT(ID)                                    ' +
               '   FROM GBSALBCT                                     ' +
               '  WHERE JOBTYPE1_CD  = :JOBTYPE1_CD                  ' +
               '    AND ID = ISNULL( LTRIM(RTRIM(:ID_CALC)), ID )    ' +
               '    AND ISNULL( LTRIM(RTRIM(RET_DT)), ''' + PAY_DT + ''' ) >= ''' + FWORK_DT + ''' ';
       Sql.Add(sSql);

       Parameters.ParamByName('JOBTYPE1_CD').Value := JOBTYPE1_CD;
       Parameters.ParamByName('ID_CALC').Value := ID_CALC;

       Open;
       i_NTMP1 := Fields[0].AsInteger;

       if (i_NTMP1 = 0) then
       begin
           wADOQuery.Destroy;
           Exit;
       end;
   end;
   wADOQuery.Destroy;
   result := i_NTMP1;
end;

function fn_get_workid_T(): Integer;
const
  PAY_B_DT = '20';
var
  wADOQuery: TADOQuery;
  sSql: string;
  aTmpDAY: String;
begin
   result := 0;

   i_NTMP1 := 0;


   if Copy(PAY_DT, 7,2) = PAY_B_DT then //(1-15) 20일 지급
      aTmpDAY := FPAY_DT
   else
      aTmpDAY := PAY_YM_1 + '15'; //(16-말일) 5일 지급

   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GBDMS.ADOConnection1;
   with wADOQuery do
   begin
       Sql.Clear;
       sSql := ' SELECT /*+ rule */                                  ' +
               '        COUNT(ID)                                    ' +
               '   FROM GBSALBCT                                     ' +
               '  WHERE JOBTYPE1_CD  = :JOBTYPE1_CD                  ' +
               '    AND JOBTYPE_CD   = ''61''                        ' +
               '    AND ID = ISNULL( LTRIM(RTRIM(:ID_CALC)), ID )    ' +
               '    AND ISNULL( LTRIM(RTRIM(RET_DT)), ''' + PAY_DT + ''' ) >= ''' + aTmpDAY + ''' ';
       Sql.Add(sSql);

       Parameters.ParamByName('JOBTYPE1_CD').Value := JOBTYPE1_CD;
       Parameters.ParamByName('ID_CALC').Value := ID_CALC;

       Open;
       i_NTMP1 := Fields[0].AsInteger;

       if (i_NTMP1 = 0) then
       begin
           wADOQuery.Destroy;
           Exit;
       end;
   end;
   wADOQuery.Destroy;
   result := i_NTMP1;
end;

function fn_get_workid_P(): Integer;
var
  wADOQuery: TADOQuery;
  sSql: string;
const
  CPYBDAY = '19';  // 급여전일
begin
   result := 0;

   i_NTMP1 := 0;

   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GBDMS.ADOConnection1;
   with wADOQuery do
   begin
       Sql.Clear;
       sSql := ' SELECT /*+ rule */                                  ' +
               '        COUNT(ID)                                    ' +
               '   FROM GBSALBCT                                     ' +
               '  WHERE JOBTYPE1_CD  = :JOBTYPE1_CD                  ' +
               '    AND ID = ISNULL( LTRIM(RTRIM(:ID_CALC)), ID )    ' +
               '    AND ISNULL( LTRIM(RTRIM(RET_DT)), ''' + PAY_DT + ''' ) > ''' + Copy(FWORK_DT, 1, 6) + CPYBDAY + ''' ';
       Sql.Add(sSql);

       Parameters.ParamByName('JOBTYPE1_CD').Value := JOBTYPE1_CD;
       Parameters.ParamByName('ID_CALC').Value := ID_CALC;

       Open;
       i_NTMP1 := Fields[0].AsInteger;

       if (i_NTMP1 = 0) then
       begin
           wADOQuery.Destroy;
           Exit;
       end;
   end;
   wADOQuery.Destroy;
   result := i_NTMP1;
end;

function fn_get_workid_H(): Integer;
var
  wADOQuery: TADOQuery;
  sSql: string;
const
  CPYBDAY = '04';  // 급여전일
begin
   result := 0;

   i_NTMP1 := 0;

   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GBDMS.ADOConnection1;
   with wADOQuery do
   begin
       Sql.Clear;
       sSql := ' SELECT /*+ rule */                                  ' +
               '        COUNT(ID)                                    ' +
               '   FROM GBSALBCT                                     ' +
               '  WHERE JOBTYPE1_CD  = :JOBTYPE1_CD                  ' +
               '    AND ID = ISNULL( LTRIM(RTRIM(:ID_CALC)), ID )    ' +
               '    AND ISNULL( LTRIM(RTRIM(RET_DT)), ''' + PAY_DT + ''' ) > ''' + Copy(FWORK_DT, 1, 6) + CPYBDAY + ''' ';
       Sql.Add(sSql);

       Parameters.ParamByName('JOBTYPE1_CD').Value := JOBTYPE1_CD;
       Parameters.ParamByName('ID_CALC').Value := ID_CALC;

       Open;
       i_NTMP1 := Fields[0].AsInteger;

       if (i_NTMP1 = 0) then
       begin
           wADOQuery.Destroy;
           Exit;
       end;
   end;
   wADOQuery.Destroy;
   result := i_NTMP1;
end;


{*----------------------------------------------------------------------------*
 *    급여대상자수를 구한다.                                                  *
*----------------------------------------------------------------------------*}

function fn_get_workid(): Integer;
var
   wADOQuery: TADOQuery;
   sSql: string;
const
     CPYBDAY = '19';  // 급여전일
begin
     result := 0;

     i_NTMP1 := 0;

     wADOQuery := TADOQuery.Create(Application);
     wADOQuery.Connection := GBDMS.ADOConnection1;

     with wADOQuery do begin
          Sql.Clear;
          sSql := ' SELECT /*+ rule */                                  ' +
                  '        COUNT(ID)                                    ' +
                  '   FROM GBSALBCT                                     ' +
                  '  WHERE JOBTYPE1_CD  = :JOBTYPE1_CD                  ' +
                  '    AND ID = ISNULL( LTRIM(RTRIM(:ID_CALC)), ID )    ' +
                  '    AND ISNULL( LTRIM(RTRIM(RET_DT)), ''' + PAY_DT + ''' ) > ''' + Copy(FWORK_DT, 1, 6) + PAY_DT_B + ''' ';
          Sql.Add(sSql);

          Parameters.ParamByName('JOBTYPE1_CD').Value := JOBTYPE1_CD;
          Parameters.ParamByName('ID_CALC').Value := ID_CALC;

          Open;

          i_NTMP1 := Fields[0].AsInteger;

          if (i_NTMP1 = 0) then begin
              wADOQuery.Destroy;
              Exit;
          end;
      end;
      
      wADOQuery.Destroy;

      result := i_NTMP1;
end;

{*----------------------------------------------------------------------------*
 *   지급종류를 판단한다                                                      *
 *   0 : 정상 처리                                                            *
 *   1 : SKIP 처리                                                            *
 *   2 : 급여월 발령자는 일할계산처리(F)                                      *
 *   3 : 급여월에 종료되는 자 일할계산처리(T)                                 *
 *----------------------------------------------------------------------------*}

function fn_chk_condition(): Integer;
begin
    Result := 0;

   //---------파견，휴，정，퇴직이　급여월이후에　발령된　자는　정상처리-----*/
    if (Copy(tsa_WK_PA_FDT, 1, 6) > Copy(PAY_YM, 1, 6)) or
        (Copy(tsa_WK_SUS_FDT, 1, 6) > Copy(PAY_YM, 1, 6)) or
        (Copy(tsa_WK_SSP_FDT, 1, 6) > Copy(PAY_YM, 1, 6)) or
        (Copy(tsa_RET_DT, 1, 6) > Copy(PAY_YM, 1, 6)) then
    begin
        Exit;
    end;

   //*---------휴직，퇴직일　이　１일자는　SKIP처리-----*/
    if (tsa_WK_SUS_FDT = FPAY_DT) or
        (tsa_RET_DT = FPAY_DT) then
    begin
        Result := 1;
    end;

   //*---------급여월발령자는　일할계산처리-------------*/
    if (Copy(tsa_WK_PA_FDT, 1, 6) = PAY_YM) or
        (Copy(tsa_WK_SUS_FDT, 1, 6) = PAY_YM) or
        (Copy(tsa_WK_SSP_FDT, 1, 6) = PAY_YM) or
        (Copy(tsa_RET_DT, 1, 6) = PAY_YM) then
    begin
        Result := 2;
    end;

   //*---------급여월이전　퇴직자는 ＳＫＩＰ------------*/
    if (Length(tsa_RET_DT) > 0) and
        (Copy(tsa_RET_DT, 1, 6) < PAY_YM) then
    begin
        Result := 1;
    end;

   //*---------휴직，파견，정직이 급여월이전에　종료된　자는　정상처리-----*/
    if (Length(tsa_WK_PA_TDT) > 0) and
        (Copy(tsa_WK_PA_TDT, 1, 6) < PAY_YM) then
    begin
      //dce_dbgwrite (DCE_LOG_ERROR,"<0041 처리> : PAY_YM = %s, tsa_WK_PA_TDT = %s, i_return = %d \n",
      //                                           PAY_YM.arr,  tsa_WK_PA_TDT.arr,  i_return);
      //    i_return = 0 ;
        Result := 0;
    end;

    if (Length(tsa_WK_SUS_TDT) > 0) and
        (Copy(tsa_WK_SUS_TDT, 1, 6) < PAY_YM) then
    begin
        Result := 0;
    end;

    if (Length(tsa_WK_SSP_TDT) > 0) and
        (Copy(tsa_WK_SSP_TDT, 1, 6) < PAY_YM) then
    begin
        Result := 0;
    end;

   //*---------휴직，파견，정직이 급여월이후에　종료될　자는　SKIP처리-----*/
    if (Copy(tsa_WK_PA_TDT, 1, 6) > PAY_YM) or
        (Copy(tsa_WK_SUS_TDT, 1, 6) > PAY_YM) or
        (Copy(tsa_WK_SSP_TDT, 1, 6) > PAY_YM) then
    begin
        Result := 1;
    end;

   //*---------휴직，파견，정직이 급여월에　종료될　자는　일할계산 처리-----*/
    if (Copy(tsa_WK_PA_TDT, 1, 6) = PAY_YM) or
        (Copy(tsa_WK_SUS_TDT, 1, 6) = PAY_YM) or
        (Copy(tsa_WK_SSP_TDT, 1, 6) = PAY_YM) then
    begin
        Result := 3;
    end;

end;

{*----------------------------------------------------------------------------*
 *  개인별로 당월 실적이 있으면 db에 있는 자료를 지운다.                      *
 *----------------------------------------------------------------------------*}

function clear_exist_personal_data(): Integer;
var
    wADOQuery: TADOQuery;
    sSql: string;
    wRc: Integer;
begin
    Result := 0;

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    wRc := begin_work(wADOQuery);
    with wADOQuery do
    begin
        try
            Sql.Clear;
            sSql := ' DELETE   GBMOSALT  ' + //* 월별급여  */
                '     where   PY_DT    =  :PAY_DT ' +
                '       and   PY_CD    =  :PAY_CD ' +
                '       and   ID       =  :tsa_ID ' +
                '       and   END_CLS  !=  ''Y''   ';

            Sql.Add(sSql);

            Parameters.ParamByName('PAY_DT').Value := PAY_DT;
            Parameters.ParamByName('PAY_CD').Value := PAY_CD;
            Parameters.ParamByName('tsa_ID').Value := tsa_ID;

            ExecSql;
        except
            on E: Exception do
            begin
                wRc := rollback_work(wADOQuery);
                wADOQuery.Destroy;
                ShowMessage('GBMOSALT DELETE ERROR' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;

    wRc := commit_work(wADOQuery);

    if wRc = 0 then
    begin
        ShowMessage('GBMOSALT DELETE COMMIT ERROR tsa_ID = ' + tsa_ID);
        wADOQuery.Destroy;
        Exit;
    end;

    wADOQuery.Destroy;
    Result := 1;
end;

{*----------------------------------------------------------------------------*
 *  개인별로 소급 실적이 있으면 db에 있는 자료를 지운다.                      *
 *----------------------------------------------------------------------------*}

function clear_exist_personal_sasodata(): Integer;
var
    wADOQuery: TADOQuery;
    sSql: string;
    wRc: Integer;
begin
    Result := 0;

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    wRc := begin_work(wADOQuery);

    with wADOQuery do
    begin
        try
            Sql.Clear;
            sSql := ' DELETE   GBSASOCT  ' + //* 급여소급  */
                '     where   PY_DT    =  :PAY_DT ' +
                '       and   PY_CD    =  :PAY_CD ' +
                '       and   ID       =  :tss_ID ' +
                '       and   END_CLS  !=  ''Y''   ';

            Sql.Add(sSql);

            Parameters.ParamByName('PAY_DT').Value := PAY_DT;
            Parameters.ParamByName('PAY_CD').Value := PAY_CD;
            Parameters.ParamByName('tss_ID').Value := tsa_ID;

            ExecSql;
        except
            on E: Exception do
            begin
                wRc := rollback_work(wADOQuery);
                wADOQuery.Destroy;
                ShowMessage('GBSASOCT DELETE ERROR' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;

    wRc := commit_work(wADOQuery);

    if wRc = 0 then
    begin
        ShowMessage('GBSASOCT DELETE COMMIT ERROR tss_ID = ' + tss_ID);
        wADOQuery.Destroy;
        Exit;
    end;

    wADOQuery.Destroy;
    Result := 1;

end;

{*----------------------------------------------------------------------------*
 *  해당 지급일 전체의  db 자료를 지운다.                                     *
 *----------------------------------------------------------------------------*}

function clear_exist_total_data(): Integer;
var
    wADOQuery: TADOQuery;
    sSql: string;
    wRc: Integer;
begin
    result := 0;

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    wRc := begin_work(wADOQuery);

    with wADOQuery do
    begin
        try
            Sql.Clear;
            sSql := 'DELETE GBMOSALT                      ' +
                    ' WHERE PY_DT    =  :PAY_DT           ' +
                    '   AND PY_CD    =  :PAY_CD           ' +
                    '   AND JOBTYPE1_CD = :JOBTYPE1_CD    ' +
                    '   AND ISNULL(LTRIM(RTRIM(END_CLS)),''N'')  !=  ''Y''    ';

            Sql.Add(sSql);
            Parameters.ParamByName('PAY_DT').Value := PAY_DT;
            Parameters.ParamByName('PAY_CD').Value := PAY_CD;
            Parameters.ParamByName('JOBTYPE1_CD').Value := JOBTYPE1_CD;

            ExecSql;
        except
            on E: Exception do
            begin
                wRc := rollback_work(wADOQuery);
                wADOQuery.Destroy;
                ShowMessage('전체 GBMOSALT DELETE ERROR' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;

    wRc := commit_work(wADOQuery);

    if wRc = 0 then
    begin
        ShowMessage('전체 GBMOSALT DELETE COMMIT ERROR');
        wADOQuery.Destroy;
        Exit;
    end;

    wADOQuery.Destroy;
    Result := 1;
end;

{*----------------------------------------------------------------------------*
 *  해당 지급일 전체의  소급db 자료를 지운다.                                 *
 *----------------------------------------------------------------------------*}

function clear_exist_total_sasodata(): Integer;
var
    wADOQuery: TADOQuery;
    sSql: string;
    wRc: Integer;
begin
    result := 0;

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    wRc := begin_work(wADOQuery);

    with wADOQuery do
    begin
        try
            Sql.Clear;

            sSql := 'delete   GBSASOCT    ' + //* 급여소급  */
                ' where   PY_DT    =  :PAY_DT ' +
                '   and   PY_CD    =  :PAY_CD ' +
                '   and   JOBTYPE1_CD = :JOBTYPE1_CD ' +
                '   and   ISNULL(LTRIM(RTRIM(END_CLS)),''N'')  !=  ''Y'' ';

            Sql.Add(sSql);
            Parameters.ParamByName('PAY_DT').Value := PAY_DT;
            Parameters.ParamByName('PAY_CD').Value := PAY_CD;
            Parameters.ParamByName('JOBTYPE1_CD').Value := JOBTYPE1_CD;

            ExecSql;
        except
            on E: Exception do
            begin
                wRc := rollback_work(wADOQuery);
                wADOQuery.Destroy;
                ShowMessage('전체 GBSASOCT DELETE ERROR' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;

    wRc := commit_work(wADOQuery);

    if wRc = 0 then
    begin
        ShowMessage('전체 GBSASOCT DELETE COMMIT ERROR');
        wADOQuery.Destroy;
        Exit;
    end;

    wADOQuery.Destroy;
    Result := 1;
end;

{*----------------------------------------------------------------------------*
 *  마감처리가 되었는지 여부판단                                              *
 *----------------------------------------------------------------------------*}

function find_end_cls(code1: string): Integer;
var
    wADOQuery: TADOQuery;
    sSql: string;
begin
    result := 0;

    temp_ID := '';
    temp_ID := code1;
    i_NTMP1 := 0;

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    with wADOQuery do
    begin
        try
            Sql.Clear;

            sSql := 'select   count(*)    ' +
                ' from   GBMOSALT     ' +
                'where   PY_DT     = :PAY_DT ' +
                '  and   PY_CD     = :PAY_CD ' +
                '  and   HOSPI_CLS = ''1''     ' +
                '  and   ID        = :temp_ID ' +
                '  and   ISNULL(LTRIM(RTRIM(END_CLS)),''N'')   = ''Y'' ';

            Sql.Add(sSql);
            Parameters.ParamByName('PAY_DT').Value := PAY_DT;
            Parameters.ParamByName('PAY_CD').Value := PAY_CD;
            Parameters.ParamByName('temp_ID').Value := temp_ID;

            Open;
            i_NTMP1 := Fields[0].AsInteger;
            wADOQuery.Destroy;
        except
            on E: Exception do
            begin
                g_error := TRUE;
                wADOQuery.Destroy;
                ShowMessage('find_end_cls selecet ERROR' + #13#10 + '[' + E.Message + '], temp_ID = ' + temp_ID);
                Exit;
            end;
        end;
    end;

    if (i_NTMP1 >= 1) then
    begin
        Result := 1;
    end
    else
    begin
        Result := 0;
    end;
end;

{*----------------------------------------------------------------------------*
 *     최종 급여작업일, 급여작업일을 구한다. ( 전역변수에 보관 )              *
 *----------------------------------------------------------------------------*}

function get_last_pay_working_day(): Integer;
var
   wADOQuery: TADOQuery;
   sSql: string;
begin
     Result := 0;

                      //EX)                        "20080820"
     PAY_YYYY := '';  //급여지급 년                 2008
     PAY_YM := '';    //급여지급 년월               200808
     PAY_MM := '';    //급여지급 월                 08

     FPAY_DT := '';   //급여지급월 1일              20080801
     TPAY_DT := '';   //급여지급월 마지막 일        20080831

     FWORK_DT := '';  //급여지급전월 1일            20080701
     TWORK_DT := '';  //급여지급전월 마지막 일      20080731

     FNEPAY_DT := ''; //급여지급다음월 1일          20080901
     TNEPAY_DT := ''; //급여지급다음월 마지막 일    20080930

     PAY_YM_1 := '';  //급여 전월                   200807
     PAY_YM_2 := '';  //급여 전전월                 200806

     wADOQuery := TADOQuery.Create(Application);
     wADOQuery.Connection := GBDMS.ADOConnection1;

     with wADOQuery do begin
          Sql.Clear;
          sSql := 'SELECT SUBSTRING(CONVERT(CHAR(8),CONVERT(DATE, ''' + PAY_DT + '''),112),1,4),                            ' +
                          // 급여지급 년           PAY_YYYY
                  '       SUBSTRING(CONVERT(CHAR(8),CONVERT(DATE, ''' + PAY_DT + '''),112),1,6),                            ' +
                          // 급여지급 년월         PAY_YM
                  '       SUBSTRING(CONVERT(CHAR(8),CONVERT(DATE, ''' + PAY_DT + '''),112),5,2),                            ' +
                          // 급여지급 월           PAY_MM
                  '       SUBSTRING(CONVERT(CHAR(8),CONVERT(DATE, ''' + PAY_DT + '''),112),1,6) ||  ''01'',                 ' +
                          // 급여지급월 1일        FPAY_DT
                  '       CONVERT(CHAR(8),dateadd(day,-1,convert(char(8),dateadd(month,1,                                   ' +
                  '                              convert(char(8),CONVERT(DATE,SUBSTRING(CONVERT(CHAR(8),                    ' +
                  '                               CONVERT(DATE, ''' + PAY_DT + '''),112),1,6) ||  ''01''),112)),112)),112), ' +
                          // 급여지급월 마지막 일  TPAY_DT
                  '       SUBSTRING(CONVERT(CHAR(8),dateadd(month,-1,                                                       ' +
                  '                               ''' + PAY_DT + '''),112),1,6) ||  ''01'',                                 ' +
                          // 급여지급전월 1일      FWORK_DT
                  '       CONVERT(CHAR(8),DATEADD(DAY,-1,SUBSTRING(''' + PAY_DT + ''',1,6) ||  ''01''),112),                ' +
                          // 급여지급전월 마지막 일 TWORK_DT
                  '       SUBSTRING(CONVERT(CHAR(8),dateadd(month,1,                                                        ' +
                  '                               ''' + PAY_DT + '''),112),1,6) ||  ''01'',                                 ' +
                          // 급여지급다음월 1일      FNEPAY_DT
                  '       CONVERT(CHAR(8),dateadd(day,-1,convert(char(8),dateadd(month,2,                                   ' +
                  '                               convert(char(8),CONVERT(DATE,SUBSTRING(CONVERT(CHAR(8),                   ' +
                  '                               CONVERT(DATE, ''' + PAY_DT + '''),112),1,6) ||  ''01''),112)),112)),112), ' +
                          // 급여지급다음월 마지막 일 TNEPAY_DT
                  '       SUBSTRING(CONVERT(CHAR(8),DATEADD(MONTH,-1,                                                       ' +
                  '                               SUBSTRING(''' + PAY_DT + ''',1,6) ||  ''01''),112),1,6),                  ' +
                          // 급여 전월             PAY_YM_1
                  '       SUBSTRING(CONVERT(CHAR(8),DATEADD(MONTH,-2,                                                       ' +
                  '                               SUBSTRING(''' + PAY_DT + ''',1,6) ||  ''01''),112),1,6)                   ';
          // 급여 전전월           PAY_YM_2
          Sql.Add(sSql);

          try
             Open;
          except on E: Exception do begin
                    wADOQuery.Destroy;
                    ShowMessage('최종 급여작업일, 급여작업일구하기 오류입니다.' + #13#10 + '[' + E.Message + ']');
                    Exit;
                 end;
          end;

          PAY_YYYY  := Fields[0].AsString;
          PAY_YM    := Fields[1].AsString;
          PAY_MM    := Fields[2].AsString;
          
          FPAY_DT   := Fields[3].AsString;
          TPAY_DT   := Fields[4].AsString;

          FWORK_DT  := Fields[5].AsString;
          TWORK_DT  := Fields[6].AsString;
          
          FNEPAY_DT := Fields[7].AsString;
          TNEPAY_DT := Fields[8].AsString;

          PAY_YM_1  := Fields[9].AsString;
          PAY_YM_2  := Fields[10].AsString;

          wADOQuery.Destroy;

          Result := 1;
     end;
end;

{*------------------------------------------------------
   급여예외자 여부 확인
   구분코드가 0 : 근로자의 날 미근무
              1 : 진료수당 미지급 교수
              2 : 지정진료수당 하한선 지급교수
              3 : 지정진료수당 상한선 지급교수
 ------------------------------------------------------*}

function fn_gbexcept_cls(code1: string): Integer;
var
   wADOQuery: TADOQuery;
   sSql: string;
begin
    result := 0;

    tmp_EXCEPT := ''; //* 급여항목대분코드대분코드 - 여기선 예외구분용    */
    i_EXCEPT_YN := 0;

    tmp_EXCEPT := code1;

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    with wADOQuery do
    begin
        try
            Sql.Clear;

            sSql := 'select count(ID)    ' +
                ' from GBEXCEPT     ' +
                'where YEAR = :PAY_YYYY ' +
                '  and CLS  = :tmp_EXCEPT ' +
                '  and ID    =  :tsa_ID     ';

            Sql.Add(sSql);
            Parameters.ParamByName('PAY_YYYY').Value := PAY_YYYY;
            Parameters.ParamByName('tmp_EXCEPT').Value := tmp_EXCEPT;
            Parameters.ParamByName('tsa_ID').Value := tsa_ID;

            Open;
            i_EXCEPT_YN := Fields[0].AsInteger;
            wADOQuery.Destroy;

        except
            on E: Exception do
            begin
                wADOQuery.Destroy;
                ShowMessage('급여예외자 체크 selecet ERROR' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;

    if i_EXCEPT_YN = 0 then
    begin
        Result := 0;
    end
    else
    begin

      //    return( i_EXCEPT_YN  );
        Result := i_EXCEPT_YN;
    end;
end;

{*-------------------------------------------------------------------------------------*
  근속개월 산정용 함수 -- 특별상여와 비정규상여금에서만 일자산정에 '17'을 setting하도록
 *-------------------------------------------------------------------------------------*}

function fn_calc_work_mon(): Integer;
var
    wADOQuery: TADOQuery;
    sSql: string;
    wRc, WOK_KUNMM: Integer;
begin
    result := 0;

    WOK_KUNMM := 0;

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    with wADOQuery do
    begin
        try
            Sql.Clear;

            sSql :=
                'SELECT DATEDIFF(MM, CONVERT(DATE, :tsa_IN_HOSPI_DT), CONVERT(DATE, SUBSTRING(:PAY_DT,1,6) ||  ''17'')) ';
         //sSql := 'SELECT DATEDIFF(DAY, CONVERT(DATE, :tsa_IN_HOSPI_DT), CONVERT(DATE, SUBSTRING(:PAY_DT,1,6) ||  ''17'')) ';

            Sql.Add(sSql);
            Parameters.ParamByName('tsa_IN_HOSPI_DT').Value := tsa_IN_HOSPI_DT;
            Parameters.ParamByName('PAY_DT').Value := PAY_DT;
            Open;
            WOK_KUNMM := Fields[0].AsInteger;
            if (WOK_KUNMM = 0) then
                WOK_KUNMM := 1;
         //20050713 확인...
         //else WOK_KUNMM := WOK_KUNMM + 1;
        except
            on E: Exception do
            begin
                wADOQuery.Destroy;
                ShowMessage('근속 개월 구하기 ERROR' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;
    wADOQuery.Destroy;

    Result := WOK_KUNMM;
end;

{*-------------------------------------------------------------------------------------*
  근속개월 산정용 함수 -- 특별상여와 비정규상여금에서만 일자산정에 '17'을 setting하도록
 *-------------------------------------------------------------------------------------*}

function fn_calc_work_mon_so(): Integer;
var
    wADOQuery: TADOQuery;
    sSql: string;
    wRc, WOK_KUNMM: Integer;
begin
    result := 0;

    WOK_KUNMM := 0;

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    with wADOQuery do
    begin
        try
            Sql.Clear;

            sSql :=
                'SELECT DATEDIFF(MM, CONVERT(DATE, :tss_IN_HOSPI_DT), CONVERT(DATE, SUBSTRING(:PAY_DT,1,6) ||  ''17'')) ';
         //sSql := 'SELECT DATEDIFF(DAY, CONVERT(DATE, :tss_IN_HOSPI_DT), CONVERT(DATE, SUBSTRING(:PAY_DT,1,6) ||  ''17'')) ';

            Sql.Add(sSql);
            Parameters.ParamByName('tss_IN_HOSPI_DT').Value := tss_IN_HOSPI_DT;
            Parameters.ParamByName('PAY_DT').Value := PAY_DT;
            Open;
            WOK_KUNMM := Fields[0].AsInteger;
            if (WOK_KUNMM = 0) then
                WOK_KUNMM := 1;
         //20050713 확인...
         //else WOK_KUNMM := WOK_KUNMM + 1;
        except
            on E: Exception do
            begin
                wADOQuery.Destroy;
                ShowMessage('근속 개월 구하기 ERROR' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;
    wADOQuery.Destroy;

    Result := WOK_KUNMM;
end;

{*----------------------------------------------------------------------------*
 *    각종 급여항목 금액 Table 읽기                                           *
 *----------------------------------------------------------------------------*}

function fn_get_pynmmt(code1, code2: string): Integer;
var
    wADOQuery: TADOQuery;
    sSql: string;
    wRc: Integer;
begin
    result := 0;

    tpm_ITM_LAR_CD := ''; //* 급여항목대분코드대분코드     */
    tpm_ITM_SMA_CD := ''; //* 급여항목대분코드대분코드     */
    tpm_ITM_MN := 0; //* 급여항목 금액                */

    tpm_ITM_LAR_CD := code1;
    tpm_ITM_SMA_CD := code2;

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    with wADOQuery do
    begin
        try
            Sql.Clear;

            sSql := 'select ITM_MN    ' +
                    ' from  GBPYNMMT     ' +
                    'where  ITM_LAR_CD = :tpm_ITM_LAR_CD ' +
                    '  and  ITM_SMA_CD = :tpm_ITM_SMA_CD ';

            Sql.Add(sSql);
            Parameters.ParamByName('tpm_ITM_LAR_CD').Value := tpm_ITM_LAR_CD;
            Parameters.ParamByName('tpm_ITM_SMA_CD').Value := tpm_ITM_SMA_CD;

            Open;
            tpm_ITM_MN := Fields[0].AsInteger;
        except
            on E: Exception do
            begin
                g_error := TRUE;
                wADOQuery.Destroy;
                ShowMessage('급여항목금액 table error' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;
    wADOQuery.Destroy;
    Result := tpm_ITM_MN;
end;

function fn_get_pynmmt_n(code1, code2: string): Integer;
var
    wADOQuery: TADOQuery;
    sSql: string;
    wRc: Integer;
begin
    result := 0;

    if (Trim(code1) = '') or (Trim(code2) = '') then exit;

    tpm_ITM_LAR_CD := ''; //* 급여항목대분코드대분코드     */
    tpm_ITM_SMA_CD := ''; //* 급여항목대분코드대분코드     */
    tpm_ITM_MN := 0;      //* 급여항목 금액                */

    tpm_ITM_LAR_CD := code1;
    tpm_ITM_SMA_CD := code2;

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    with wADOQuery do
    begin
        try
            Sql.Clear;

            sSql := 'SELECT ITM_MN                       ' +
                    '  FROM GBPYNMMT                     ' +
                    ' WHERE ITM_LAR_CD = :tpm_ITM_LAR_CD ' +
                    '   AND ITM_SMA_CD = :tpm_ITM_SMA_CD ' +
                    '   AND USE_YN = ''Y''';

            Sql.Add(sSql);
            Parameters.ParamByName('tpm_ITM_LAR_CD').Value := tpm_ITM_LAR_CD;
            Parameters.ParamByName('tpm_ITM_SMA_CD').Value := tpm_ITM_SMA_CD;

            Open;
            tpm_ITM_MN := Fields[0].AsInteger;
        except
            on E: Exception do
            begin
                g_error := TRUE;
                wADOQuery.Destroy;
                ShowMessage('급여항목금액 table error' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;
    wADOQuery.Destroy;
    Result := tpm_ITM_MN;
end;

function fn_get_gbcodet_n(code1, code2: string): String;
var
    wADOQuery: TADOQuery;
    sSql: string;
    wRc: Integer;
begin
    result := '';

    if (Trim(code1) = '') or (Trim(code2) = '') then exit;


    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    with wADOQuery do
    begin
        try
            Sql.Clear;

            sSql := 'SELECT KOR_NM                       ' +
                    '  FROM GBCCODET                     ' +
                    ' WHERE LARGRP_CD = :LARGRP_CD       ' +
                    '   AND SMAGRP_CD = :SMAGRP_CD       ' +
                    '   AND USE_YN = ''Y''';

            Sql.Add(sSql);
            Parameters.ParamByName('LARGRP_CD').Value := code1;
            Parameters.ParamByName('SMAGRP_CD').Value := code2;

            Open;
            Result := Fields[0].AsString;
        except
            on E: Exception do
            begin
                g_error := TRUE;
                wADOQuery.Destroy;
                ShowMessage('급여코드 table error' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;
    wADOQuery.Destroy;
end;

function fn_get_pynmmt_f(code1, code2: string): Double;
var
    wADOQuery: TADOQuery;
    sSql: string;
    wRc: Integer;
begin
    result := 0;

    if (Trim(code1) = '') or (Trim(code2) = '') then exit;

    tpm_ITM_LAR_CD := ''; //* 급여항목대분코드대분코드     */
    tpm_ITM_SMA_CD := ''; //* 급여항목대분코드대분코드     */
    tpm_ITM_MN := 0;      //* 급여항목 금액                */

    tpm_ITM_LAR_CD := code1;
    tpm_ITM_SMA_CD := code2;

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    with wADOQuery do
    begin
        try
            Sql.Clear;

            sSql := 'SELECT ITM_MN                       ' +
                    '  FROM GBPYNMMT                     ' +
                    ' WHERE ITM_LAR_CD = :tpm_ITM_LAR_CD ' +
                    '   AND ITM_SMA_CD = :tpm_ITM_SMA_CD ' +
                    '   AND USE_YN = ''Y''';

            Sql.Add(sSql);
            Parameters.ParamByName('tpm_ITM_LAR_CD').Value := tpm_ITM_LAR_CD;
            Parameters.ParamByName('tpm_ITM_SMA_CD').Value := tpm_ITM_SMA_CD;

            Open;
            Result := Fields[0].AsFloat;
        except
            on E: Exception do
            begin
                g_error := TRUE;
                wADOQuery.Destroy;
                ShowMessage('급여항목금액 table error' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;
    wADOQuery.Destroy;
end;

{*----------------------------------------------------------------------------*
 *    각종 급여항목 금액 Table 읽기                                           *
 *----------------------------------------------------------------------------*}

function fn_get_sopynmmt(code1, code2: string): Integer;
var
    wADOQuery: TADOQuery;
    sSql: string;
    wRc: Integer;
begin
    result := 0;

    tpm_ITM_LAR_CD := ''; //* 급여항목대분코드대분코드     */
    tpm_ITM_SMA_CD := ''; //* 급여항목대분코드대분코드     */
    tpm_ITM_MN := 0; //* 급여항목 금액                */

    tpm_ITM_LAR_CD := code1;
    tpm_ITM_SMA_CD := code2;

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    with wADOQuery do
    begin
        try
            Sql.Clear;

            sSql := 'select  ITM_MN    ' +
                ' from GBSOPYNMMT     ' +
                'where  ITM_LAR_CD = :tpm_ITM_LAR_CD ' +
                '  and  ITM_SMA_CD = :tpm_ITM_SMA_CD ';

            Sql.Add(sSql);
            Parameters.ParamByName('tpm_ITM_LAR_CD').Value := tpm_ITM_LAR_CD;
            Parameters.ParamByName('tpm_ITM_SMA_CD').Value := tpm_ITM_SMA_CD;

            Open;
            tpm_ITM_MN := Fields[0].AsInteger;
        except
            on E: Exception do
            begin
                g_error := TRUE;
                wADOQuery.Destroy;
                ShowMessage('급여항목금액 table error' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;
    wADOQuery.Destroy;
    Result := tpm_ITM_MN;
end;

{*----------------------------------------------------------------------------*
 *    생리 휴가 여부 체크                                           *
 *----------------------------------------------------------------------------*}

function fn_get_PYS_OT(SID, PDAT: string): string;
var
    wADOQuery: TADOQuery;
    wRc, NPY_MON: string;
begin
    result := '';

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

   (*
     if StrToInt(Copy(PAY_YM,5,2)) = 1 then
       NPY_MON := IntToStr(StrToInt(Copy(PAY_YM,1,4)) - 1) + '12'
     else
     begin
       if StrToInt(Copy(PAY_YM,5,2)) <= 10 then
         NPY_MON := Copy(PAY_YM,1,4)  + '0' + IntToStr(StrToInt(Copy(PAY_YM,5,2)) - 1)
       else
         NPY_MON := Copy(PAY_YM,1,4)  + IntToStr(StrToInt(Copy(PAY_YM,5,2)) - 1);
     end;
   *)

    NPY_MON := Copy(get_BeForeMonth('1'), 1, 6);

    with wADOQuery do
    begin
        try
            Sql.Clear;

            Sql.Add(' SELECT DISTINCT ID  FROM GAWRKSAT  ');
            Sql.Add(' WHERE  SDTE LIKE ' + '''' + Trim(NPY_MON) + '%' + ''' ');
            Sql.Add('   AND  ID = ' + '''' + Trim(tsa_ID) + ''' ');
            Sql.Add('   AND  YN = ''Y'' ');
            Sql.Add('   AND  CLS_CD = ''09'' ');
            Open;
            wRc := Fields[0].AsString;
        except
            on E: Exception do
            begin
                g_error := TRUE;
                wADOQuery.Destroy;
                ShowMessage('생휴사용여부 table error' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;
    wADOQuery.Destroy;
    Result := wRc;
end;

{*----------------------------------------------------------------------------*
    당직비
------------------------------------------------------------------------------*}

function get_DANGJIK(): Integer;
var
    wADOQuery: TADOQuery;
    sSql, NPY_MON: string;
    wRc, i_NTMP5, i_NTMP6: Integer;
begin
    result := 0;

    i_NTMP1 := 0; //* 일직 갯수 산정용 변수 */
    i_NTMP2 := 0; //* 숙직 갯수 산정용 변수 */
    i_NTMP3 := 0; //* 1회당 일직비 QUERY용 변수 */
    i_NTMP4 := 0; //* 1회당 숙직비 QUERY용 변수 */
    i_NTMP5 := 0; //* 1회당 일직비 QUERY용 변수 */
    i_NTMP6 := 0; //* 1회당 숙직비 QUERY용 변수 */
    NPY_MON := '';

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    NPY_MON := Copy(get_BeForeMonth('1'), 1, 6);
   (*
     if StrToInt(Copy(PAY_YM,5,2)) = 1 then
       NPY_MON := IntToStr(StrToInt(Copy(PAY_YM,1,4)) - 1) + '12'
     else
     begin
       if StrToInt(Copy(PAY_YM,5,2)) <= 10 then
         NPY_MON := Copy(PAY_YM,1,4)  + '0' + IntToStr(StrToInt(Copy(PAY_YM,5,2)) - 1)
       else
         NPY_MON := Copy(PAY_YM,1,4)  + IntToStr(StrToInt(Copy(PAY_YM,5,2)) - 1);
     end;
   *)
    with wADOQuery do
    begin
        try
            Sql.Clear;

            sSql := 'select SUM(ISNULL(ONWATCH1,0)),   ' + //* 일직 */
                '       SUM(ISNULL(ONWATCH2,0)),   ' + //* 숙직 */
                '       SUM(ISNULL(ONWATCH3,0))    ' + //* 토요 */
                ' from GBONWATT     ' +
                'where YR_MON = :PAY_YM ' +
                '  and APPR_YN = ''Y''  ' +
                '  and ID     = :tsa_ID ';
            Sql.Add(sSql);
            Parameters.ParamByName('PAY_YM').Value := NPY_MON;
            Parameters.ParamByName('tsa_ID').Value := tsa_ID;
            Open;
            {
            // 2007-03-21 신정선 요청(02-28일자로 퇴직후 새로운 직종으로 직제변경자에 대해서는 이전 사원번호에 대한 당직비를 끌어온다.)
            // 상여만 끌고오게 하였으나, 당직비도 가져올수 있게 해달라는 요청.
            if Fields[0].AsInteger <= 0 then
            begin
                sSql := 'select SUM(ISNULL(ONWATCH1,0)),   ' + //* 일직 */
                    '       SUM(ISNULL(ONWATCH2,0)),   ' + //* 숙직 */
                    '       SUM(ISNULL(ONWATCH3,0))    ' + //* 토요 */
                    ' from GBONWATT     ' +
                    'where YR_MON = :PAY_YM ' +
                    '     and   ID      in   (:tsa_ID, :tsa_OLD_ID ) ';

                Sql.Add(sSql);
                Parameters.ParamByName('PAY_YM').Value := NPY_MON;
                Parameters.ParamByName('tsa_ID').Value := tsa_ID;
                Parameters.ParamByName('tsa_OLD_ID').Value := tsa_OLD_ID;
            end;
            }
            i_NTMP1 := Fields[0].AsInteger;
            i_NTMP2 := Fields[1].AsInteger;
            i_NTMP3 := Fields[2].AsInteger;
        except
            on E: Exception do
            begin
                wADOQuery.Destroy;
                ShowMessage('당직비 에러.' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;

    i_NTMP4 := fn_get_pynmmt('EG', 'IL');
    i_NTMP5 := fn_get_pynmmt('EG', 'SUK');
    i_NTMP6 := fn_get_pynmmt('EG', 'SAIL');
    wADOQuery.Destroy;

    Result := (i_NTMP1 * i_NTMP4) + //* 일직비 */
        (i_NTMP2 * i_NTMP5) + //* 일직비 */
        (i_NTMP3 * i_NTMP6);

end;


function get_DANGJIK2(): Integer;
var
    wADOQuery: TADOQuery;
    sSql, NPY_MON: string;
    wRc, i_NTMP5, i_NTMP6: Integer;
begin
    result := 0;

    i_NTMP1 := 0; //* 일직 갯수 산정용 변수 */
    i_NTMP2 := 0; //* 숙직 갯수 산정용 변수 */
    i_NTMP3 := 0; //* 1회당 일직비 QUERY용 변수 */
    i_NTMP4 := 0; //* 1회당 숙직비 QUERY용 변수 */
    i_NTMP5 := 0; //* 1회당 일직비 QUERY용 변수 */
    i_NTMP6 := 0; //* 1회당 숙직비 QUERY용 변수 */
    NPY_MON := '';

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    NPY_MON := Copy(get_BeForeMonth('1'), 1, 6);

    with wADOQuery do
    begin
        try
            Sql.Clear;

            sSql := 'select SUM(ISNULL(ONWATCH1,0)),   ' + //* 일직 */
                '       SUM(ISNULL(ONWATCH2,0)),   ' + //* 숙직 */
                '       SUM(ISNULL(ONWATCH3,0))    ' + //* 토요 */
                ' from GBONWATT     ' +
                'where YR_MON = :PAY_YM ' +
                '  and APPR_YN = ''Y''  ' +
                '  and ID IN (:tsa_ID,:tsa_OLDID) ' ;


            Sql.Add(sSql);
            Parameters.ParamByName('PAY_YM').Value := NPY_MON;
            Parameters.ParamByName('tsa_ID').Value := tsa_ID;
            Parameters.ParamByName('tsa_OLDID').Value := tsa_OLD_ID;
            Open;
{            if RecordCount <= 0 then
            begin
                Sql.Clear;
                Sql.BeginUpdate;
                sSql := 'select SUM(ISNULL(ONWATCH1,0)),   ' + //* 일직 */
                    '       SUM(ISNULL(ONWATCH2,0)),   ' + //* 숙직 */
                    '       SUM(ISNULL(ONWATCH3,0))    ' + //* 토요 */
                    ' from GBONWATT     ' +
                    'where YR_MON = :PAY_YM ' +
                    '  and ID     = :tsa_ID ';
                Sql.EndUpdate;
                Parameters.ParamByName('PAY_YM').Value := NPY_MON;
                Parameters.ParamByName('tsa_ID').Value := tsa_OLD_ID;
                Open;
            end;
}
            i_NTMP1 := Fields[0].AsInteger;
            i_NTMP2 := Fields[1].AsInteger;
            i_NTMP3 := Fields[2].AsInteger;
        except
            on E: Exception do
            begin
                wADOQuery.Destroy;
                ShowMessage('당직비 에러.' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;

    i_NTMP4 := fn_get_pynmmt('EG', 'IL');
    i_NTMP5 := fn_get_pynmmt('EG', 'SUK');
    i_NTMP6 := fn_get_pynmmt('EG', 'SAIL');
    wADOQuery.Destroy;

    Result := (i_NTMP1 * i_NTMP4) + //* 일직비 */
        (i_NTMP2 * i_NTMP5) + //* 일직비 */
        (i_NTMP3 * i_NTMP6);

end;

{*----------------------------------------------------------------------------*
    학자금
------------------------------------------------------------------------------*}

function get_SCHFREE(nValue: string): Integer;
var
    wADOQuery: TADOQuery;
    i_NTMP1: LongInt;
    n_TempString: string;
begin
    result := 0;

    i_NTMP1 := 0;
    n_TempString := '';

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    with wADOQuery do
    begin
        try
            i_NTMP1 := 0;
            if Trim(nValue) = '1' then //중고 = 전액
            begin
            //Sql.Add(' SELECT CH_YM,SUM(CH_AMT1 + CH_AMT2 + CH_AMT3 + CH_AMT4 + CH_AMT5) SUMPAY   FROM GBHAKMTT')
                if (Copy(PAY_YM, 5, 2) = '03') then
                    Sql.Add(' SELECT SUBSTRING(CH_YM,1,4) CH_YM, SUM(CH_AMT1 + CH_AMT2 + CH_AMT3 + CH_AMT4 + CH_AMT5) SUMPAY   FROM GBHAKMTT')
                else
                    Sql.Add(' SELECT SUBSTRING(CH_YM,1,4) CH_YM ,SUM(CH_AMT2 + CH_AMT3 + CH_AMT5)  SUMPAY   FROM GBHAKMTT');
            end
            else
            begin
                if (Copy(PAY_YM, 5, 2) = '03') then
                    Sql.Add(' SELECT SUBSTRING(CH_YM,1,4) CH_YM ,SUM(CH_AMT1 + CH_AMT2 + CH_AMT3 + CH_AMT5) SUMPAY, SUM(CH_AMT4) CH_AMT4   FROM GBHAKMTT')
                else
                    Sql.Add(' SELECT SUBSTRING(CH_YM,1,4) CH_YM ,SUM(CH_AMT2 + CH_AMT3 + CH_AMT5)  SUMPAY, SUM(0) CH_AMT4   FROM GBHAKMTT');

            //Sql.Add(' SELECT CH_YM,SUM(CH_AMT1 + CH_AMT2 + CH_AMT3 + CH_AMT5) SUMPAY, SUM(CH_AMT4) CH_AMT4 FROM GBHAKMTT');
            end;

         //Sql.Add('  WHERE CH_YM LIKE ' + '''' + Trim(PAY_YM) + '%'' ');  //20050517년 확인....
            Sql.Add('  WHERE CH_YM LIKE ' + '''' + Trim(Copy(PAY_YM, 1, 4)) + '%'' ');
            Sql.Add('    AND ID     = ' + '''' + Trim(tsa_ID) + ''' ');
            Sql.Add('    AND GB     = ' + '''' + Trim(nValue) + ''' ');
            Sql.Add('    GROUP BY SUBSTRING(CH_YM,1,4) ');
            Open;
            if Trim(nValue) = '1' then //중고 = 전액
                i_NTMP1 := wADOQuery.Fields[1].AsInteger
            else
                i_NTMP1 := Trunc(wADOQuery.Fields[1].AsInteger / 2) + wADOQuery.Fields[2].AsInteger;
        except
            on E: Exception do
            begin
                wADOQuery.Destroy;
                ShowMessage('학자금 에러.' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;
    wADOQuery.Destroy;
    Result := i_NTMP1;
end;

{*----------------------------------------------------------------------------*
 *   교원공제금액을  계산                                                     *
 *----------------------------------------------------------------------------*}

function fn_get_teacher(): Integer;
var
    i_return: Integer;
begin
    i_NTMP1 := 0;

    i_return := tsa_TEACH_NUM * 600; //*교원공제 구좌당 600원임*/

    if (Copy(tsa_WK_SUS_CLS, 1, 1) = 'H') and
        (Copy(tsa_WK_SUS_FDT, 1, 6) = Copy(PAY_DT, 1, 6)) then //***급여월 휴직자는 교원공제 안한다.***/
    begin
        i_return := 0;
    end;

    if (//**strncmp( tsa_WK_PA_CLS.arr, "T", 1 ) == 0 &&***/
        Copy(tsa_RET_DT, 1, 6) = Copy(PAY_DT, 1, 6)) then //***급여월 퇴직자는 교원공제 안한다.***/
    begin
        i_return := 0;
    end;
    Result := i_return;
end;

{*----------------------------------------------------------------------------*
    기부금 1% 공제
*-----------------------------------------------------------------------------*}

function get_gDONAT(): Integer;
var
    i_return: Integer;
begin
    i_return := 0;

   //* 기타지급 코드에 1로 입력면 모든 직원은 본봉100%의 0.01%를 공제함 */
    if (Copy(KITA1, 1, 1) = '1') then
    begin
        i_return := cut_10(Trunc(tmo_PYMT_HUND * 0.01));
    end;

    result := i_return;
end;

function get_gDONAT_ja(): Integer;
var
    i_return: Integer;
begin
    i_return := 0;

   //* 기타지급 코드에 1로 입력면 모든 직원은 본봉100%의 0.01%를 공제함 */
    if (Copy(KITA2, 1, 1) = '3') then
    begin
        i_return := cut_10(Trunc(tmo_PYMT_HUND * 0.01));
    end;

    result := i_return;
end;


{*----------------------------------------------------------------------------*
 *★   국민연금공제금액을  계산                                             ★*
 *----------------------------------------------------------------------------*}

function fn_get_gugmin(): Integer;
var
    i_return: Integer;
    wADOQuery: TADOQuery;
    sSql: string;
    wRc: Integer;
begin
    Result := 0;
    i_return := 0;

   {* 급여월　퇴직자이면서　퇴직일이　말일이　아닌경우는　공제안함
   if ( Copy( tsa_RET_DT,1,6) = Copy(PAY_DT,1,6)) and
      ( tsa_RET_DT != TPAY_DT) then
   begin
     Exit;
   end; ****}

   //* 급여월　휴직자이면서　휴직일이　１일인　경우는　공제안함 */
    if (Copy(tsa_WK_SUS_CLS, 1, 1) = 'H') and
        (tsa_WK_SUS_FDT = FPAY_DT) then
    begin
        Exit;
    end
    else
    begin
        if Trim(tsa_NPEN_GRCD) = '' then
        begin
            Result := i_return;
        end
        else
        begin

            wADOQuery := TADOQuery.Create(Application);
            wADOQuery.Connection := GBDMS.ADOConnection1;

            with wADOQuery do
            begin
                try
                    Sql.Clear;
               //*  등급별 국민연금보험 table에서 금액계산 */
                    sSql := 'SELECT  NPEN_MONY FROM  GBNPENCT   '; //* 국민연금 결정금액   */
                    if Trim(tsa_NPEN_GRCD) <> '' then
                        sSql := sSql + ' where  NPEN_GRCD = :tsa_NPEN_GRCD '
                    else
                    begin
                        sSql := sSql + '  where  FR_MONY <= ' + IntToStr(tmo_PY_T_SUM) +
                            '    and  TO_MONY >  ' + IntToStr(tmo_PY_T_SUM);
                    end;

                    Sql.Add(sSql);
                    if Trim(tsa_NPEN_GRCD) <> '' then
                        Parameters.ParamByName('tsa_NPEN_GRCD').Value := tsa_NPEN_GRCD;

                    Open;
                    tnp_NPEN_MONY := Fields[0].AsInteger;

               //* 국민연금 금액을 리턴한다. */
                    if (not IsEmpty) then
                    begin
                        i_return := tnp_NPEN_MONY;
                    end;
                except
                    on E: Exception do
                    begin
                        g_error := TRUE;
                        wADOQuery.Destroy;
                        ShowMessage('국민연금 table 읽기 error' + #13#10 + '[' + E.Message + ']');
                        Exit;
                    end;
                end;
                wADOQuery.Destroy;
            end;
        end;
    end;
    Result := i_return;
end;

{*----------------------------------------------------------------------------*
 *  전공의 국민연금공제금액을  계산                                           *
 *----------------------------------------------------------------------------*}

function fn_get_jen_gugmin(): Integer;
var
    i_return: Integer;
    wADOQuery: TADOQuery;
    sSql: string;
    wRc: Integer;
begin
    Result := 0;
    i_return := 0;

   {****** 급여월　퇴직자이면서　퇴직일이　말일이　아닌경우는　공제안함
   if ( Copy( tsa_RET_DT,1,6) = Copy(PAY_DT,1,6)) and
      ( Copy( tsa_RET_DT,1,6) != Copy(TPAY_DT,1,6) ) then
   begin
     Exit;
   end;
   - FACOM에서 comment처리되어 있음  ******}

   //* 급여월　휴직자이면서　휴직일이　１일인　경우는　공제안함 */
    if (Copy(tsa_WK_SUS_CLS, 1, 1) = 'H') and
        (Copy(tsa_WK_SUS_FDT, 1, 6) = Copy(FPAY_DT, 1, 6)) then
    begin
        Exit;
    end
    else
    begin
        wADOQuery := TADOQuery.Create(Application);
        wADOQuery.Connection := GBDMS.ADOConnection1;

        with wADOQuery do
        begin
            try
                Sql.Clear;
            //*  등급별 국민연금보험 table에서 금액계산 */
                sSql := 'SELECT  NPEN_MONY FROM  GBNPENCT   '; //* 국민연금 결정금액   */
                if Trim(tsa_NPEN_GRCD) <> '' then
                    sSql := sSql + ' where  NPEN_GRCD = :tsa_NPEN_GRCD '
                else
                begin
                    sSql := sSql + '  where  FR_MONY <= ' + IntToStr(tmo_PY_T_SUM) +
                        '    and  TO_MONY >  ' + IntToStr(tmo_PY_T_SUM);
                end;

                Sql.Add(sSql);
                if Trim(tsa_NPEN_GRCD) <> '' then
                    Parameters.ParamByName('tsa_NPEN_GRCD').Value := tsa_NPEN_GRCD;

                Open;
                tnp_NPEN_MONY := Fields[0].AsInteger;

            //* 의료보험 금액을 리턴한다. */
                if (not IsEmpty) then
                begin
                    i_return := tnp_NPEN_MONY;
                end;
            except
                on E: Exception do
                begin
                    g_error := TRUE;
                    wADOQuery.Destroy;
                    ShowMessage('국민연금 table 읽기 error' + #13#10 + '[' + E.Message + ']');
                    Exit;
                end;
            end;
            wADOQuery.Destroy;
        end;
    end;
    Result := i_return;
end;

{*----------------------------------------------------------------------------*
 *   교수직 국민연금공제금액을  계산                                          *
 *----------------------------------------------------------------------------*}

function fn_get_gugmin_prof(): Integer;
var
    i_return: Integer;
    wADOQuery: TADOQuery;
    sSql: string;
    wRc: Integer;
begin
    Result := 0;
    i_return := 0;

    if (Copy(tsa_JOBTYPE_CD, 1, 2) <> '13') and
        (Copy(tsa_JOBTYPE_CD, 1, 2) <> '23') and
        (Copy(tsa_JOBTYPE_CD, 1, 2) <> '80') then
    begin
        Exit;
    end;
   {**
       if ( Copy( tsa_WK_SSP_CLS,1,1) = 'T') then
       begin
           if ( strncmp( tsa_WK_SSP_FDT.arr, TPAY_DT.arr, 8 ) == 0 )
           begin
               i_return = 0;
               return( i_return ) ;
           end
       end
       else **********}

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    with wADOQuery do
    begin
        try
            Sql.Clear;
         //*  등급별 국민연금보험 table에서 금액계산 */
            sSql := 'SELECT  NPEN_MONY FROM  GBNPENCT   '; //* 국민연금 결정금액   */
            if Trim(tsa_NPEN_GRCD) <> '' then
                sSql := sSql + ' where  NPEN_GRCD = :tsa_NPEN_GRCD '
            else
            begin
                sSql := sSql + '  where  FR_MONY <= ' + IntToStr(tmo_PY_T_SUM) +
                    '    and  TO_MONY >  ' + IntToStr(tmo_PY_T_SUM);
            end;

            Sql.Add(sSql);
            if Trim(tsa_NPEN_GRCD) <> '' then
                Parameters.ParamByName('tsa_NPEN_GRCD').Value := tsa_NPEN_GRCD;

            Open;
            tnp_NPEN_MONY := Fields[0].AsInteger;

         //* 의료보험 금액을 리턴한다. */
            if (not IsEmpty) then
            begin
                i_return := tnp_NPEN_MONY;
            end;
        except
            on E: Exception do
            begin
                g_error := TRUE;
                wADOQuery.Destroy;
                ShowMessage('국민연금 table 읽기 error' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;
    wADOQuery.Destroy;
    Result := i_return;
end;

{*----------------------------------------------------------------------------*
 *★   의료보험료  계산                                                     ★*
 *----------------------------------------------------------------------------*}

function fn_get_care(): Integer;
var
    i_return: Integer;
    wADOQuery: TADOQuery;
    sSql: string;
    wRc: Integer;
begin
    Result := 0;
    i_return := 0;

    i_NTMP1 := 0;
    tmo_PY_T_SUM := 0;

   //*    급여총액계산  */
    tmo_PY_T_SUM := tmo_PYMT_BON     + //*본봉             PY01-AMT(02)*/
                    tmo_DUTY_ALW     + //*직책수당         PY01-AMT(03)*/
                    tmo_JOB_ALW      + //*직무수당         PY01-AMT(04)*/
                    tmo_TRT_ALW      + //*진료수당         PY01-AMT(05)*/
                    tmo_PRTRT_ALW    + //*지정진료수당     PY01-AMT(06)*/
                    tmo_TECH_ALW     + //*기술수당         PY01-AMT(07)*/
                    tmo_JD_ALW       + //*전담수당         PY01-AMT(07)*/ // 2008-01-14
                    tmo_MNTR_ALW     + //*출납수당         PY01-AMT(08)*/
                    tmo_SPEC_ALW     + //*별정수당         PY01-AMT(09)*/
                    tmo_AUDT_ALW     + //*감사수당         PY01-AMT(10)*/
                    tmo_SEC_ALW      + //*비서수당         PY01-AMT(11)*/
                    tmo_LDR_ALW      + //*봉급조정수당         PY01-AMT(12)*/
                    tmo_FXMN_ALW     + //*정액수당         PY01-AMT(13)*/
                    tmo_LTERM_ALW    + //*장기근속수당     PY01-AMT(14)*/
                    tmo_LVSPRT_ALW   + //*가계보조수당     PY01-AMT(15)*/
                    tmo_MEAL_SPRT_M  + //*급식보조비       PY01-AMT(16)*/
                    tmo_TRAF_SPRT_M  + //*교통보조비       PY01-AMT(17)*/
                    tmo_FAMLY_ALW    + //*가족수당         PY01-AMT(18)*/
                    tmo_DNGR_ALW     + //*위험수당         PY01-AMT(19)*/
                    tmo_DWOO_ALW     + //*대우수당                     */
                    tmo_OTH1_ALW     + //*대민업무지원비        PY01-AMT(20)*/
                    tmo_OTH2_ALW     + //*기타수당2 =>보건수당        PY01-AMT(21)*/
                    tmo_OTH3_ALW     + //*기타수당3        PY01-AMT(22)*/
                    tmo_OTH4_ALW     + //*기타수당4
                    tmo_OTH5_ALW     + //*기타수당5=>장애인진료수당
                    tmo_OTHER_PY1    + //*기타지급1        PY01-AMT(23)*/
                    tmo_OTHER_PY2    + //*기타지급2        PY01-AMT(24)*/
                    tmo_TEEN_FEE     + //*중고학자금       PY01-AMT(25)*/
                    tmo_UNIV_SPRT    + //*대학학비보조     PY01-AMT(26)*/
                    tmo_PRMT_ALW     + //*업무보조비       PY01-AMT(27)*/
                    tmo_HOLI_ALW     + //*휴일근무수당     PY01-AMT(28)*/
                    tmo_OT_ALW       + //*시간외수당       PY01-AMT(29)*/
                    tmo_NGT_ALW      + //*야간근무수당     PY01-AMT(30)*/
                    tmo_NNGT_ALW     + //*통상야근수당     PY01-AMT(31)*/
                    tmo_PTM_PTMPY    + //*시간제시간급     PY01-AMT(32)*/
                    tmo_PTM_PMMPY    + //*시간제시간급     PY01-AMT(32)*/
                    tmo_PTM_OTPY     + //*시간제ＯＴ수당   PY01-AMT(33)*/
                    tmo_BNS          + //*상여금        PY01-AMT(34)*/
                    tmo_SPC_BNS      + //*특별상여금    PY01-AMT(35)*/
                    tmo_PTRAIN_MN    + //*체력단련비    PY01-AMT(36)*/
                    tmo_ATT_ALW      + //*정근수당      PY01-AMT(37)*/
                    tmo_INCNTIV      + //*성과급        PY01-AMT(38)*/
                    tmo_NOREST_ALW   + //*연월차수당    PY01-AMT(39)*/
                    tmo_TVAC_BON     + //*명절휴가비       PY01-AMT(81)*/
                    tmo_STVAC_BON    + //*여름휴가비       PY01-AMT(81)*/
                    tmo_RSRCH_ALW    + //*연구보조비       PY01-AMT(82)*/
                    tmo_NT_TEACH_S   + //*국고교원보조     PY01-AMT(83)*/
                    tmo_FX_EDU_S     + //*정액교육지원비   PY01-AMT(84)*/
                    tmo_TEXT_RSRCH   + //*교재연구비       PY01-AMT(85)*/
                    tmo_PROF_RSRCH   + //*교수직연구비                 */
                    tmo_PROF_DENBN   + //*교수직치과성과급             */
                    tmo_BOOK_MAGA    + //*도서잡지대*/
                    tmo_TVAC_WKALW   + //*명절근무수당                 */
                    tmo_SP_C_ALW     + //*별정직책수당                 */
                    tmo_SP_P_ALW     + //*별정업무보조수당             */
                    tmo_ONWTCH_MN    + //*당직비
                    tmo_TRA_SPRT_ALW +
                    tmo_UNFEE_MN     + //교수 토요진료 수당
                    tmo_HEALTH_ALW   + //보육수당
                    tmo_COO_TRT_ALW  + //* 야간가산금
                    tmo_SP_E_ALW -
                    tmo_OTH_D_MN2; //*별정전문직수당               */
   {
     tmo_PY_T_SUM := ( tmo_PYMT_BON     +     //*본봉                 */
                      tmo_DUTY_ALW      +     //*직책수당             */
                      tmo_JOB_ALW       +     //*직무수당             */
                      tmo_TRT_ALW       +     //*진료수당             */
                      tmo_PRTRT_ALW     +     //*지정진료수당         */
                      tmo_TECH_ALW      +     //*기술수당             */
                      tmo_MNTR_ALW      +     //*출납수당             */
                      tmo_SPEC_ALW      +     //*별정수당             */
                      tmo_SP_C_ALW      +     //*별정(직책    )수당    */
                      tmo_SP_P_ALW      +     //*별정(업무보조)수당    */
                      tmo_SP_E_ALW      +     //*별정(전문직  )수당    */
                      tmo_AUDT_ALW      +     //*감사수당             */
                      tmo_SEC_ALW       +     //*비서수당             */
                      tmo_LDR_ALW       +     //*반장수당             */
                      tmo_FXMN_ALW      +     //*정액수당             */
                      tmo_LTERM_ALW     +     //*장기근속수당         */
                      tmo_LVSPRT_ALW    +     //*가계보조수당         */
                      tmo_MEAL_SPRT_M   +     //*급식보조비           */
                      tmo_TRAF_SPRT_M   +     //*교통보조비           */
                      tmo_FAMLY_ALW     +     //*가족수당             */
                      tmo_DNGR_ALW      +     //*위험수당             */
                      tmo_DWOO_ALW      +     //*대우수당             */
                      tmo_OTH1_ALW      +     //*기타수당1            */
                      tmo_OTH2_ALW      +     //*기타수당2            */
                      tmo_OTH3_ALW      +     //*기타수당3            */
                      tmo_OTH4_ALW      +     //*기타수당4            */
                      tmo_OTH5_ALW      +     //*기타수당5            */
                      tmo_OTHER_PY1     +     //*기타지급1            */
                      tmo_OTHER_PY2     +     //*기타지급2            */
                      tmo_TEEN_FEE      +     //*중고학자금           */
                      tmo_UNIV_SPRT     +     //*대학학비보조         */
                      tmo_PRMT_ALW      +     //*업무보조비           */
                      tmo_HOLI_ALW      +     //*휴일근무수당         */
                      tmo_OT_ALW        +     //*시간외수당           */
                      tmo_NGT_ALW       +     //*야간근무수당         */
                      tmo_NNGT_ALW      +     //*통상야근수당         */
                      tmo_PTM_PTMPY     +     //*시간제시간급         */
                      tmo_PTM_OTPY      +     //*시간제ＯＴ수당       */
                      tmo_BNS           +     //*상여금               */
                      tmo_SPC_BNS       +     //*특별상여금           */
                      tmo_PTRAIN_MN     +     //*체력단련비           */
                      tmo_ATT_ALW       +     //*정근수당             */
                      tmo_INCNTIV       +     //*성과급               */
                      tmo_NOREST_ALW    +     //*연월차수당           */
                      tmo_OTH_DR         +   //*차액보전금 추가  */
                      tmo_TVAC_WKALW    ) -   //*명절근무수당         */
                      tmo_OTH_D_MN2    ;
                     }

    i_NTMP1 := 0;
   (*    moon
     i_NTMP1   :=  ( tmo_MEAL_SPRT_M +   //* 급식보조비     PY01-AMT(16)  */
                     tmo_TRAF_SPRT_M +   //* 교통보조비     PY01-AMT(17)  */
                     tmo_OTHER_PY1   +   //* 기타지급1      PY01-AMT(23)  */
                     tmo_TEEN_FEE    +   //* 중고학자금     PY01-AMT(25)  */
                     tmo_UNIV_SPRT   +   //* 대학학비보조   PY01-AMT(26)  */
                     tmo_HOLI_ALW    +   //* 휴일근무수당   PY01-AMT(28)  */
                     tmo_OT_ALW      +   //* 시간외수당     PY01-AMT(29)  */
                     tmo_NGT_ALW     +   //* 야간근무수당   PY01-AMT(30)  */
                     tmo_NNGT_ALW    +   //* 통상야근수당   PY01-AMT(31)  */
                     tmo_TVAC_WKALW  +   //* 시간제시간급?  PY01-AMT(32) → 명절근무수당으로 변경 */
                     tmo_BNS         +   //* 상여금         PY01-AMT(34)  */
                     tmo_SPC_BNS     +   //* 특별상여금     PY01-AMT(35)  */
                     tmo_PTRAIN_MN   +   //* 체력단련비     PY01-AMT(36)  */
                     tmo_ATT_ALW     +   //* 정근수당       PY01-AMT(37)  */
                     tmo_INCNTIV     +   //* 성과급         PY01-AMT(38)  */
                     tmo_NOREST_ALW  );  //* 연월차수당     PY01-AMT(39)  */
   *)
    i_NTMP1 := (tmo_PY_T_SUM - i_NTMP1);

    if Trim(tsa_WK_ABS_CLS) = '' then
    begin
        i_return := 0;
        Result := i_return;
    end;

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    with wADOQuery do
    begin
        try
            Sql.Clear;
         //*  등급별 의료보험 table에서 보수월액으로 금액계산 */
            sSql := 'select  CARE_GRCD     ,  ' + //* 등급                           */
                '         STD_MONY      , ' + //* 표준보수월액                   */
                '         FR_MONY       , ' + //* 보수월액 (FROM)                */
                '         TO_MONY       , ' + //* 보수월액 (TO)                  */
                '         CARE_MONY       ' + //* 보험료(본인)                   */
                '   from  GBCARECT        ';
            if Trim(tsa_WK_ABS_CLS) <> '' then
                sSql := sSql + ' WHERE  CARE_GRCD = ' + '''' + Trim(tsa_WK_ABS_CLS) + ''' '
            else
            begin
            //// 급여기본의 등급으로 변경 ...20040812
                sSql := sSql + '  where  FR_MONY <= ' + IntToStr(i_NTMP1) +
                    '    and  TO_MONY >  ' + IntToStr(i_NTMP1);
            end;
            Sql.Add(sSql);
            Open;

            tca_CARE_GRCD := Fields[0].AsString;
            tca_STD_MONY := Fields[1].AsInteger;
            tca_FR_MONY := Fields[2].AsInteger;
            tca_TO_MONY := Fields[3].AsInteger;
            tca_CARE_MONY := Fields[4].AsInteger;

         //* 의료보험 금액을 리턴한다. */
            if (not IsEmpty) then
            begin
                i_return := tca_CARE_MONY;
            end;
        except
            on E: Exception do
            begin
                g_error := TRUE;
                wADOQuery.Destroy;
                ShowMessage('국민연금 table 읽기 error' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;
    wADOQuery.Destroy;
    Result := i_return;
end;

{*----------------------------------------------------------------------------*
 *   의료보험료  계산                                                         *
 *----------------------------------------------------------------------------*}

function fn_get_jen_care(): Integer;
var
    i_return: Integer;
    wADOQuery: TADOQuery;
    sSql: string;
    wRc: Integer;
begin
    Result := 0;
    i_return := 0;

    i_NTMP1 := 0;
    tmo_PY_T_SUM := 0;
   //*    급여총액계산  */
    tmo_PY_T_SUM := tmo_PYMT_BON     + //*본봉             PY01-AMT(02)*/
                    tmo_DUTY_ALW     + //*직책수당         PY01-AMT(03)*/
                    tmo_JOB_ALW      + //*직무수당         PY01-AMT(04)*/
                    tmo_TRT_ALW      + //*진료수당         PY01-AMT(05)*/
                    tmo_PRTRT_ALW    + //*지정진료수당     PY01-AMT(06)*/
                    tmo_TECH_ALW     + //*기술수당         PY01-AMT(07)*/
                    tmo_JD_ALW       + //*전담수당         PY01-AMT(07)*/ // 2008-01-14
                    tmo_MNTR_ALW     + //*출납수당         PY01-AMT(08)*/
                    tmo_SPEC_ALW     + //*별정수당         PY01-AMT(09)*/
                    tmo_AUDT_ALW     + //*감사수당         PY01-AMT(10)*/
                    tmo_SEC_ALW      + //*비서수당         PY01-AMT(11)*/
                    tmo_LDR_ALW      + //*봉급조정수당         PY01-AMT(12)*/
                    tmo_FXMN_ALW     + //*정액수당         PY01-AMT(13)*/
                    tmo_LTERM_ALW    + //*장기근속수당     PY01-AMT(14)*/
                    tmo_LVSPRT_ALW   + //*가계보조수당     PY01-AMT(15)*/
                    tmo_MEAL_SPRT_M  + //*급식보조비       PY01-AMT(16)*/
                    tmo_TRAF_SPRT_M  + //*교통보조비       PY01-AMT(17)*/
                    tmo_FAMLY_ALW    + //*가족수당         PY01-AMT(18)*/
                    tmo_DNGR_ALW     + //*위험수당         PY01-AMT(19)*/
                    tmo_DWOO_ALW     + //*대우수당                     */
                    tmo_OTH1_ALW     + //*대민업무지원비        PY01-AMT(20)*/
                    tmo_OTH2_ALW     + //*기타수당2 =>보건수당        PY01-AMT(21)*/
                    tmo_OTH3_ALW     + //*기타수당3        PY01-AMT(22)*/
                    tmo_OTH4_ALW     + //*기타수당4        PY01-AMT(22)*/
                    tmo_OTH5_ALW     + //*기타수당5=> 장애인진료수당        PY01-AMT(22)*/
                    tmo_OTHER_PY1    + //*기타지급1        PY01-AMT(23)*/
                    tmo_OTHER_PY2    + //*기타지급2        PY01-AMT(24)*/
                    tmo_TEEN_FEE     + //*중고학자금       PY01-AMT(25)*/
                    tmo_UNIV_SPRT    + //*대학학비보조     PY01-AMT(26)*/
                    tmo_PRMT_ALW     + //*업무보조비       PY01-AMT(27)*/
                    tmo_HOLI_ALW     + //*휴일근무수당     PY01-AMT(28)*/
                    tmo_OT_ALW       + //*시간외수당       PY01-AMT(29)*/
                    tmo_NGT_ALW      + //*야간근무수당     PY01-AMT(30)*/
                    tmo_NNGT_ALW     + //*통상야근수당     PY01-AMT(31)*/
                    tmo_PTM_PTMPY    + //*시간제시간급     PY01-AMT(32)*/
                    tmo_PTM_PMMPY    + //*시간제시간급     PY01-AMT(32)*/
                    tmo_PTM_OTPY     + //*시간제ＯＴ수당   PY01-AMT(33)*/
                    tmo_BNS          + //*상여금        PY01-AMT(34)*/
                    tmo_SPC_BNS      + //*특별상여금    PY01-AMT(35)*/
                    tmo_PTRAIN_MN    + //*체력단련비    PY01-AMT(36)*/
                    tmo_ATT_ALW      + //*정근수당      PY01-AMT(37)*/
                    tmo_INCNTIV      + //*성과급        PY01-AMT(38)*/
                    tmo_NOREST_ALW   + //*연월차수당    PY01-AMT(39)*/
                    tmo_TVAC_BON     + //*명절휴가비       PY01-AMT(81)*/
                    tmo_STVAC_BON    + //*여름휴가비       PY01-AMT(81)*/
                    tmo_RSRCH_ALW    + //*연구보조비       PY01-AMT(82)*/
                    tmo_NT_TEACH_S   + //*국고교원보조     PY01-AMT(83)*/
                    tmo_FX_EDU_S     + //*정액교육지원비   PY01-AMT(84)*/
                    tmo_TEXT_RSRCH   + //*교재연구비       PY01-AMT(85)*/
                    tmo_PROF_RSRCH   + //*교수직연구비                 */
                    tmo_PROF_DENBN   + //*교수직치과성과급             */
                    tmo_TVAC_WKALW   + //*명절근무수당                 */
                    tmo_SP_C_ALW     + //*별정직책수당                 */
                    tmo_SP_P_ALW     + //*별정업무보조수당             */
                    tmo_ONWTCH_MN    + //*당직비
                    tmo_BOOK_MAGA    + //*도서잡지대*/
                    tmo_TRA_SPRT_ALW +
                    tmo_UNFEE_MN     + //교수 토요진료 수당
                    tmo_COO_TRT_ALW  + //* 야간가산금
                    tmo_HEALTH_ALW   + //보육수당
                    tmo_SP_E_ALW     -
                    tmo_OTH_D_MN2; //*별정전문직수당               */
   {
     tmo_PY_T_SUM := ( tmo_PYMT_BON     +     //*본봉                 */
                      tmo_DUTY_ALW      +     //*직책수당             */
                      tmo_JOB_ALW       +     //*직무수당             */
                      tmo_TRT_ALW       +     //*진료수당             */
                      tmo_PRTRT_ALW     +     //*지정진료수당         */
                      tmo_TECH_ALW      +     //*기술수당             */
                      tmo_MNTR_ALW      +     //*출납수당             */
                      tmo_SPEC_ALW      +     //*별정수당             */
                      tmo_SP_C_ALW      +     //*별정(직책    )수당             */
                      tmo_SP_P_ALW      +     //*별정(업무보조)수당             */
                      tmo_SP_E_ALW      +     //*별정(전문직  )수당             */
                      tmo_AUDT_ALW      +     //*감사수당             */
                      tmo_SEC_ALW       +     //*비서수당             */
                      tmo_LDR_ALW       +     //*반장수당             */
                      tmo_FXMN_ALW      +     //*정액수당             */
                      tmo_LTERM_ALW     +     //*장기근속수당         */
                      tmo_LVSPRT_ALW    +     //*가계보조수당         */
                      tmo_MEAL_SPRT_M   +     //*급식보조비           */
                      tmo_TRAF_SPRT_M   +     //*교통보조비           */
                      tmo_FAMLY_ALW     +     //*가족수당             */
                      tmo_DNGR_ALW      +     //*위험수당             */
                      tmo_DWOO_ALW      +     //*대우수당             */
                      tmo_OTH1_ALW      +     //*기타수당1            */
                      tmo_OTH2_ALW      +     //*기타수당2            */
                      tmo_OTH3_ALW      +     //*기타수당3            */
                      tmo_OTH4_ALW      +     //*기타수당4            */
                      tmo_OTH5_ALW      +     //*기타수당5            */
                      tmo_OTHER_PY1     +     //*기타지급1            */
                      tmo_OTHER_PY2     +     //*기타지급2            */
                      tmo_TEEN_FEE      +     //*중고학자금           */
                      tmo_UNIV_SPRT     +     //*대학학비보조         */
                      tmo_PRMT_ALW      +     //*업무보조비           */
                      tmo_HOLI_ALW      +     //*휴일근무수당         */
                      tmo_OT_ALW        +     //*시간외수당           */
                      tmo_NGT_ALW       +     //*야간근무수당         */
                      tmo_NNGT_ALW      +     //*통상야근수당         */
                      tmo_PTM_PTMPY     +     //*시간제시간급         */
                      tmo_PTM_OTPY      +     //*시간제ＯＴ수당       */
                      tmo_BNS           +     //*상여금               */
                      tmo_SPC_BNS       +     //*특별상여금           */
                      tmo_PTRAIN_MN     +     //*체력단련비           */
                      tmo_ATT_ALW       +     //*정근수당             */
                      tmo_INCNTIV       +     //*성과급               */
                      tmo_OTH_DR         +   //*차액보전금 추가  */
                      tmo_NOREST_ALW  ) -     //*연월차수당           */
                      tmo_OTH_D_MN2     ;
   }

    i_NTMP1 := 0;
   (*  moon
     i_NTMP1   :=  ( tmo_MEAL_SPRT_M +   //* 급식보조비     PY01-AMT(16)  */
                     tmo_TRAF_SPRT_M +   //* 교통보조비     PY01-AMT(17)  */
                     tmo_OTHER_PY1   +   //* 기타지급1      PY01-AMT(23)  */
                     tmo_TEEN_FEE    +   //* 중고학자금     PY01-AMT(25)  */
                     tmo_UNIV_SPRT   +   //* 대학학비보조   PY01-AMT(26)  */
                     tmo_HOLI_ALW    +   //* 휴일근무수당   PY01-AMT(28)  */
                     tmo_OT_ALW      +   //* 시간외수당     PY01-AMT(29)  */
                     tmo_NGT_ALW     +   //* 야간근무수당   PY01-AMT(30)  */
                     tmo_NNGT_ALW    +   //* 통상야근수당   PY01-AMT(31)  */
                     tmo_BNS         +   //* 상여금         PY01-AMT(34)  */
                     tmo_SPC_BNS     +   //* 특별상여금     PY01-AMT(35)  */
                     tmo_PTRAIN_MN   +   //* 체력단련비     PY01-AMT(36)  */
                     tmo_ATT_ALW     +   //* 정근수당       PY01-AMT(37)  */
                     tmo_INCNTIV     +   //* 성과급         PY01-AMT(38)  */
                     tmo_NOREST_ALW  );  //* 연월차수당     PY01-AMT(39)  */
   *)
    i_NTMP1 := (tmo_PY_T_SUM - i_NTMP1);

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    with wADOQuery do
    begin
        try
            Sql.Clear;
         //*  등급별 의료보험 table에서 보수월액으로 금액계산 */
            sSql := 'select  CARE_GRCD     ,  ' + //* 등급                           */
                '         STD_MONY      , ' + //* 표준보수월액                   */
                '         FR_MONY       , ' + //* 보수월액 (FROM)                */
                '         TO_MONY       , ' + //* 보수월액 (TO)                  */
                '         CARE_MONY       ' + //* 보험료(본인)                   */
                '   from  GBCARECT        ';
         (*
                       ' WHERE  CARE_GRCD = ' + '''' + Trim(tsa_WK_ABS_CLS) + ''' ';
                       //'  where  FR_MONY <= '+IntToStr(i_NTMP1)+
                       //'    and  TO_MONY >  '+IntToStr(i_NTMP1);

               Sql.Add(sSql);
               Open;
         *)
            if Trim(tsa_WK_ABS_CLS) <> '' then
                sSql := sSql + ' WHERE  CARE_GRCD = ' + '''' + Trim(tsa_WK_ABS_CLS) + ''' '
            else
            begin
            //// 급여기본의 등급으로 변경 ...20040812
                sSql := sSql + '  where  FR_MONY <= ' + IntToStr(i_NTMP1) +
                    '    and  TO_MONY >  ' + IntToStr(i_NTMP1);
            end;
            Sql.Add(sSql);
            Open;

            tca_CARE_GRCD := Fields[0].AsString;
            tca_STD_MONY := Fields[1].AsInteger;
            tca_FR_MONY := Fields[2].AsInteger;
            tca_TO_MONY := Fields[3].AsInteger;
            tca_CARE_MONY := Fields[4].AsInteger;

         //* 의료보험 금액을 리턴한다. */
            if (not IsEmpty) then
            begin
                i_return := tca_CARE_MONY;
            end;
        except
            on E: Exception do
            begin
                g_error := TRUE;
                wADOQuery.Destroy;
                ShowMessage('공의 등급별 의료보험 table 읽기 error' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;
    wADOQuery.Destroy;
    Result := i_return;
end;

{*----------------------------------------------------------------------------*
 *   교수직 의료보험료  계산                                                  *
 *----------------------------------------------------------------------------*}

function fn_get_care_prof(): Integer;
var
    i_return: Integer;
    wADOQuery: TADOQuery;
    sSql: string;
    wRc: Integer;
begin
    Result := 0;
    i_return := 0;

    i_NTMP1 := 0;

   //if ( Copy( tsa_JOBTYPE_CD,1,2) <> '13') and
   //   ( Copy( tsa_JOBTYPE_CD,1,2) <> '23') and
   //   ( Copy( tsa_JOBTYPE_CD,1,2) <> '80') then
   //begin
   //  Exit;
   //end;

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

   ///등급단위가 없을경우 테이블에 금액을 가져오고
   ///등급단위가 있을경우 등급에 해당하는 금액을 가져온다.

    if Trim(tsa_WK_ABS_CLS) = '' then
    begin
        i_return := tsa_SPARE_2;
    end
    else
    begin

        with wADOQuery do
        begin
            try
                Sql.Clear;
            //*  등급별 의료보험 table에서 보수월액으로 금액계산 */
                sSql := 'select  CARE_GRCD     ,  ' + //* 등급                           */
                    '         STD_MONY      , ' + //* 표준보수월액                   */
                    '         FR_MONY       , ' + //* 보수월액 (FROM)                */
                    '         TO_MONY       , ' + //* 보수월액 (TO)                  */
                    '         CARE_MONY       ' + //* 보험료(본인)                   */
                    '   from  GBCARECT        ';
                if Trim(tsa_WK_ABS_CLS) <> '' then
                    sSql := sSql + ' WHERE  CARE_GRCD = ' + '''' + Trim(tsa_WK_ABS_CLS) + ''' '
                else
                begin
               //// 급여기본의 등급으로 변경 ...20040812
                    sSql := sSql + '  where  FR_MONY <= ' + IntToStr(i_NTMP1) +
                        '    and  TO_MONY >  ' + IntToStr(i_NTMP1);
                end;
                Sql.Add(sSql);
                Open;

                tca_CARE_GRCD := Fields[0].AsString;
                tca_STD_MONY := Fields[1].AsInteger;
                tca_FR_MONY := Fields[2].AsInteger;
                tca_TO_MONY := Fields[3].AsInteger;
                tca_CARE_MONY := Fields[4].AsInteger;

            //* 의료보험 금액을 리턴한다. */
                if (not IsEmpty) then
                begin
                    i_return := tca_CARE_MONY;
                end;
            except
                on E: Exception do
                begin
                    wADOQuery.Destroy;
                    ShowMessage('공의 등급별 의료보험 table 읽기 error' + #13#10 + '[' + E.Message + ']');
                    Exit;
                end;
            end;
        end;
        wADOQuery.Destroy;
    end;
    Result := i_return;
end;

{*----------------------------------------------------------------------------*
 *   고용보험료  계산                                                         *
 *----------------------------------------------------------------------------*}

function fn_get_empinsu4470(): Integer;
var
    i_return: Integer;
begin
    i_return := 0;
    i_NTMP1  := 0;
    i_NTMP2  := 0;
    tmo_PY_T_SUM := 0;

    tmo_PY_T_SUM := tmo_PYMT_BON     + //*본봉             PY01-AMT(02)*/
                    tmo_DUTY_ALW     + //*직책수당         PY01-AMT(03)*/
                    tmo_JOB_ALW      + //*직무수당         PY01-AMT(04)*/
                    tmo_TRT_ALW      + //*진료수당         PY01-AMT(05)*/
                    tmo_PRTRT_ALW    + //*지정진료수당     PY01-AMT(06)*/
                    tmo_TECH_ALW     + //*기술수당         PY01-AMT(07)*/
                    tmo_JD_ALW       + //*전담수당         PY01-AMT(07)*/ // 2008-01-14
                    tmo_MNTR_ALW     + //*출납수당         PY01-AMT(08)*/
                    tmo_SPEC_ALW     + //*별정수당         PY01-AMT(09)*/
                    tmo_AUDT_ALW     + //*감사수당         PY01-AMT(10)*/
                    tmo_SEC_ALW      + //*비서수당         PY01-AMT(11)*/
                    tmo_LDR_ALW      + //*봉급조정수당         PY01-AMT(12)*/
                    tmo_FXMN_ALW     + //*정액수당         PY01-AMT(13)*/
                    tmo_LTERM_ALW    + //*장기근속수당     PY01-AMT(14)*/
                    tmo_LVSPRT_ALW   + //*가계보조수당     PY01-AMT(15)*/
                    tmo_MEAL_SPRT_M  + //*급식보조비       PY01-AMT(16)*/
                    tmo_TRAF_SPRT_M  + //*교통보조비       PY01-AMT(17)*/
                    tmo_FAMLY_ALW    + //*가족수당         PY01-AMT(18)*/
                    tmo_DNGR_ALW     + //*위험수당         PY01-AMT(19)*/
                    tmo_DWOO_ALW     + //*대우수당                     */
                    tmo_OTH1_ALW     + //*대민업무지원비        PY01-AMT(20)*/
                    tmo_OTH2_ALW     + //*기타수당2 =>보건수당        PY01-AMT(21)*/
                    tmo_OTH3_ALW     + //*기타수당3        PY01-AMT(22)*/
                    tmo_OTH4_ALW     + //*기타수당4        PY01-AMT(21)*/
                    tmo_OTH5_ALW     + //*기타수당5=>장애인진료수당        PY01-AMT(22)*/
                    tmo_OTHER_PY1    + //*기타지급1        PY01-AMT(23)*/
                    tmo_OTHER_PY2    + //*기타지급2        PY01-AMT(24)*/
                    tmo_TEEN_FEE     + //*중고학자금       PY01-AMT(25)*/
                    tmo_UNIV_SPRT    + //*대학학비보조     PY01-AMT(26)*/
                    tmo_PRMT_ALW     + //*업무보조비       PY01-AMT(27)*/
                    tmo_HOLI_ALW     + //*휴일근무수당     PY01-AMT(28)*/
                    tmo_OT_ALW       + //*시간외수당       PY01-AMT(29)*/
                    tmo_NGT_ALW      + //*야간근무수당     PY01-AMT(30)*/
                    tmo_NNGT_ALW     + //*통상야근수당     PY01-AMT(31)*/
                    tmo_PTM_PTMPY    + //*시간제시간급     PY01-AMT(32)*/
                    tmo_PTM_PMMPY    + //*시간제시간급     PY01-AMT(32)*/
                    tmo_PTM_OTPY     + //*시간제ＯＴ수당   PY01-AMT(33)*/
                    tmo_BNS          + //*상여금        PY01-AMT(34)*/
                    tmo_SPC_BNS      + //*특별상여금    PY01-AMT(35)*/
                    tmo_PTRAIN_MN    + //*체력단련비    PY01-AMT(36)*/
                    tmo_ATT_ALW      + //*정근수당      PY01-AMT(37)*/
                    tmo_INCNTIV      + //*성과급        PY01-AMT(38)*/
                    tmo_NOREST_ALW   + //*연월차수당    PY01-AMT(39)*/
                    tmo_TVAC_BON     + //*명절휴가비       PY01-AMT(81)*/
                    tmo_STVAC_BON    + //*여름휴가비       PY01-AMT(81)*/
                    tmo_RSRCH_ALW    + //*연구보조비       PY01-AMT(82)*/
                    tmo_NT_TEACH_S   + //*국고교원보조     PY01-AMT(83)*/
                    tmo_FX_EDU_S     + //*정액교육지원비   PY01-AMT(84)*/
                    tmo_TEXT_RSRCH   + //*교재연구비       PY01-AMT(85)*/
                    tmo_PROF_RSRCH   + //*교수직연구비                 */
                    tmo_PROF_DENBN   + //*교수직치과성과급             */
                    tmo_TVAC_WKALW   + //*명절근무수당                 */
                    tmo_SP_C_ALW     + //*별정직책수당                 */
                    tmo_SP_P_ALW     + //*별정업무보조수당             */
                    tmo_ONWTCH_MN    + //*당직비
                    tmo_BOOK_MAGA    + //*도서잡지대*/
                    tmo_TRA_SPRT_ALW +
                    tmo_UNFEE_MN     + //교수 토요진료 수당
                    tmo_NPEN_DCSN    +
                    tmo_OTH_DR       + //*차액보전금 추가  */
                    tmo_HEALTH_ALW   + //보육수당
                    tmo_SP_E_ALW     - //*별정전문직수당               */
                    tmo_OTH_D_MN2;



    i_NTMP2 := (tmo_FAMLY_ALW + //* 가족수당       PY01-AMT(18)  */
                tmo_TEEN_FEE  + //* 중고학자금     PY01-AMT(25)  */
                tmo_UNIV_SPRT + //* 대학학비보조   PY01-AMT(26)  */
                tmo_BOOK_MAGA + //강당사용 인건비...
                tmo_INCNTIV); //* 성과급         PY01-AMT(38)  */

    //전공의 무급자는 당직비는 제외 항목으로 변경...
    // 2006-07-31 적용...
    //전공의 무급자는 당직비는 다시 포함시키기로 함.. 2006-08-24  15:00 신정선
//    if ((tsa_JOBTYPE1_CD = '2') and (tsa_JOBTYPE_CD = '94')) then
//        i_NTMP2 := i_NTMP2 + tmo_ONWTCH_MN; //*당직비



    if (Copy(tsa_POSRK_CD, 1, 2) = '26') or
        (Copy(tsa_POSRK_CD, 1, 2) = '27') or
        (Copy(tsa_POSRK_CD, 1, 2) = '28') or
        (Copy(tsa_POSRK_CD, 1, 2) = '29') then
    begin
      //dce_dbgwrite (DCE_LOG_ERROR,"<고용보험료 산정003-4470>. tmo_PY_T_SUM = %d, i_NTMP2 = %d, i_return = %d \n",
      //                                                        tmo_PY_T_SUM,      i_NTMP2,      i_return );

        Result := i_return;
        Exit;
    end
    else
    begin
        i_NTMP1 := tmo_PY_T_SUM - i_NTMP2 - tmo_HEALTH_ALW; //* 급여총액  PY01-AMT(77) - 비산정 금액*/
        //보육수당  (2008.12.02 소급분 계산시 일단 보육수당은 고용보험 계산 항목에서 제외 시키기로 한다.)
        i_NTMP1 := Trunc(i_NTMP1 * 0.0045);
      //i_NTMP1   :=   Trunc(i_NTMP1 * 0.005) ;
        i_return := cut_10(i_NTMP1);
      //i_return     :=   cut_10 ( i_NTMP1 + 5 );
    end;
   //dce_dbgwrite (DCE_LOG_ERROR,"<고용보험료 산정-4470>. tmo_PY_T_SUM = %d, i_NTMP2 = %d, i_return = %d \n",
   //                                                     tmo_PY_T_SUM,      i_NTMP2,      i_return );
    Result := i_return;
end;

{*----------------------------------------------------------------------------*
 *   고용보험료  계산                                                         *
 *----------------------------------------------------------------------------*}

function fn_get_soempinsu4470(): Integer;
var
    i_return: Integer;
begin
    i_return := 0;
    i_NTMP1 := 0;
    i_NTMP2 := 0;
    tss_PY_T_SUM := 0;

    tss_PY_T_SUM := tss_PYMT_BON + //*본봉             PY01-AMT(02)*/
        tss_DUTY_ALW + //*직책수당         PY01-AMT(03)*/
        tss_JOB_ALW + //*직무수당         PY01-AMT(04)*/
        tss_TRT_ALW + //*진료수당         PY01-AMT(05)*/
        tss_PRTRT_ALW + //*지정진료수당     PY01-AMT(06)*/
        tss_TECH_ALW + //*기술수당         PY01-AMT(07)*/
        tss_MNTR_ALW + //*출납수당         PY01-AMT(08)*/
        tss_SPEC_ALW + //*별정수당         PY01-AMT(09)*/
        tss_AUDT_ALW + //*감사수당         PY01-AMT(10)*/
        tss_SEC_ALW + //*비서수당         PY01-AMT(11)*/
        tss_LDR_ALW + //*봉급조정수당         PY01-AMT(12)*/
        tss_FXMN_ALW + //*정액수당         PY01-AMT(13)*/
        tss_LTERM_ALW + //*장기근속수당     PY01-AMT(14)*/
        tss_LVSPRT_ALW + //*가계보조수당     PY01-AMT(15)*/
        tss_MEAL_SPRT_M + //*급식보조비       PY01-AMT(16)*/
        tss_TRAF_SPRT_M + //*교통보조비       PY01-AMT(17)*/
        tss_FAMLY_ALW + //*가족수당         PY01-AMT(18)*/
        tss_DNGR_ALW + //*위험수당         PY01-AMT(19)*/
        tss_DWOO_ALW + //*대우수당                     */
        tss_OTH1_ALW + //*대민업무지원비        PY01-AMT(20)*/
        tss_OTH2_ALW + //*기타수당2 =>보건수당        PY01-AMT(21)*/
        tss_OTH3_ALW + //*기타수당3        PY01-AMT(22)*/
        tss_OTHER_PY1 + //*기타지급1        PY01-AMT(23)*/
        tss_OTHER_PY2 + //*기타지급2        PY01-AMT(24)*/
        tss_TEEN_FEE + //*중고학자금       PY01-AMT(25)*/
        tss_UNIV_SPRT + //*대학학비보조     PY01-AMT(26)*/
        tss_PRMT_ALW + //*업무보조비       PY01-AMT(27)*/
        tss_HOLI_ALW + //*휴일근무수당     PY01-AMT(28)*/
        tss_OT_ALW + //*시간외수당       PY01-AMT(29)*/
        tss_NGT_ALW + //*야간근무수당     PY01-AMT(30)*/
        tss_NNGT_ALW + //*통상야근수당     PY01-AMT(31)*/
        tss_PTM_PTMPY + //*시간제시간급     PY01-AMT(32)*/
        tss_PTM_OTPY + //*시간제ＯＴ수당   PY01-AMT(33)*/
        tss_BNS + //*상여금        PY01-AMT(34)*/
        tss_SPC_BNS + //*특별상여금    PY01-AMT(35)*/
        tss_PTRAIN_MN + //*체력단련비    PY01-AMT(36)*/
        tss_ATT_ALW + //*정근수당      PY01-AMT(37)*/
        tss_INCNTIV + //*성과급        PY01-AMT(38)*/
        tss_NOREST_ALW + //*연월차수당    PY01-AMT(39)*/
        tss_TVAC_BON + //*명절휴가비       PY01-AMT(81)*/
        tss_RSRCH_ALW + //*연구보조비       PY01-AMT(82)*/
        tss_NT_TEACH_S + //*국고교원보조     PY01-AMT(83)*/
        tss_FX_EDU_S + //*정액교육지원비   PY01-AMT(84)*/
        tss_TEXT_RSRCH + //*교재연구비       PY01-AMT(85)*/
        tss_PROF_RSRCH + //*교수직연구비                 */
        tss_PROF_DENBN + //*교수직치과성과급             */
        tss_TVAC_WKALW + //*명절근무수당                 */
        tss_SP_C_ALW + //*별정직책수당                 */
        tss_SP_P_ALW + //*별정업무보조수당             */
        tss_ONWTCH_MN + //*당직비
        tmo_BOOK_MAGA + //*도서잡지대*/
        tss_TRA_SPRT_ALW +
        tss_OTH_DR + //*차액보전금 추가  */
        tmo_UNFEE_MN +
        tss_SP_E_ALW - //*별정전문직수당               */
        tmo_HEALTH_ALW +
        tss_OTH_D_MN2;

    i_NTMP2 := (tss_FAMLY_ALW + //* 가족수당       PY01-AMT(18)  */
        tss_TEEN_FEE + //* 중고학자금     PY01-AMT(25)  */
        tss_UNIV_SPRT + //* 대학학비보조   PY01-AMT(26)  */
        tmo_BOOK_MAGA + //강당사용 인건비...
        tss_INCNTIV); //* 성과급         PY01-AMT(38)  */

    if (Copy(tsa_POSRK_CD, 1, 2) = '26') or
        (Copy(tsa_POSRK_CD, 1, 2) = '27') or
        (Copy(tsa_POSRK_CD, 1, 2) = '28') or
        (Copy(tsa_POSRK_CD, 1, 2) = '29') then
    begin
      //dce_dbgwrite (DCE_LOG_ERROR,"<고용보험료 산정003-4470>. tmo_PY_T_SUM = %d, i_NTMP2 = %d, i_return = %d \n",
      //                                                        tmo_PY_T_SUM,      i_NTMP2,      i_return );

        Result := i_return;
        Exit;
    end
    else
    begin
        i_NTMP1 := tss_PY_T_SUM - i_NTMP2; //* 급여총액  PY01-AMT(77) - 비산정 금액*/
        i_NTMP1 := Trunc(i_NTMP1 * 0.0045);
      //i_NTMP1   :=   Trunc(i_NTMP1 * 0.005) ;
        i_return := cut_10(i_NTMP1);
      //i_return     :=   cut_10 ( i_NTMP1 + 5 );
    end;
   //dce_dbgwrite (DCE_LOG_ERROR,"<고용보험료 산정-4470>. tmo_PY_T_SUM = %d, i_NTMP2 = %d, i_return = %d \n",
   //                                                     tmo_PY_T_SUM,      i_NTMP2,      i_return );
    Result := i_return;
end;

{*----------------------------------------------------------------------------*
 *   고용보험료  계산                                                         *
 *----------------------------------------------------------------------------*}

function fn_get_emp(): Integer;
var
   i_return: Integer;
begin
     Result := 0;
     i_return := 0;

     i_NTMP1 := 0;
     i_NTMP2 := 0;
     tmo_PY_T_SUM := 0;

     tmo_PY_T_SUM := tmo_PYMT_BON     + //*본봉             PY01-AMT(02)*/
                     tmo_DUTY_ALW     + //*직책수당         PY01-AMT(03)*/
                     tmo_JOB_ALW      + //*직무수당         PY01-AMT(04)*/
                     tmo_TRT_ALW      + //*진료수당         PY01-AMT(05)*/
                     tmo_PRTRT_ALW    + //*지정진료수당     PY01-AMT(06)*/
                     tmo_TECH_ALW     + //*기술수당         PY01-AMT(07)*/
                     tmo_JD_ALW       + //*전담수당         PY01-AMT(07)*/ // 2008-01-14
                     tmo_MNTR_ALW     + //*출납수당         PY01-AMT(08)*/
                     tmo_SPEC_ALW     + //*별정수당         PY01-AMT(09)*/
                     tmo_AUDT_ALW     + //*감사수당         PY01-AMT(10)*/
                     tmo_SEC_ALW      + //*비서수당         PY01-AMT(11)*/
                     tmo_LDR_ALW      + //*봉급조정수당         PY01-AMT(12)*/
                     tmo_FXMN_ALW     + //*정액수당         PY01-AMT(13)*/
                     tmo_LTERM_ALW    + //*장기근속수당     PY01-AMT(14)*/
                     tmo_LVSPRT_ALW   + //*가계보조수당     PY01-AMT(15)*/
                     tmo_MEAL_SPRT_M  + //*급식보조비       PY01-AMT(16)*/
                     tmo_TRAF_SPRT_M  + //*교통보조비       PY01-AMT(17)*/
                     tmo_FAMLY_ALW    + //*가족수당         PY01-AMT(18)*/
                     tmo_DNGR_ALW     + //*위험수당         PY01-AMT(19)*/
                     tmo_DWOO_ALW     + //*대우수당                     */
                     tmo_OTH1_ALW     + //*대민업무지원비        PY01-AMT(20)*/
                     tmo_OTH2_ALW     + //*기타수당2 =>보건수당        PY01-AMT(21)*/
                     tmo_OTH3_ALW     + //*기타수당3        PY01-AMT(22)*/
                     tmo_OTH4_ALW     + //*기타수당4        PY01-AMT(21)*/
                     tmo_OTH5_ALW     + //*기타수당5 => 장애인진료수당       PY01-AMT(22)*/

                     tmo_OTHER_PY1    + //*기타지급1        PY01-AMT(23)*/
                     tmo_OTHER_PY2    + //*기타지급2        PY01-AMT(24)*/
                     tmo_TEEN_FEE     + //*중고학자금       PY01-AMT(25)*/
                     tmo_UNIV_SPRT    + //*대학학비보조     PY01-AMT(26)*/
                     tmo_PRMT_ALW     + //*업무보조비       PY01-AMT(27)*/
                     tmo_HOLI_ALW     + //*휴일근무수당     PY01-AMT(28)*/
                     tmo_OT_ALW       + //*시간외수당       PY01-AMT(29)*/
                     tmo_NGT_ALW      + //*야간근무수당     PY01-AMT(30)*/
                     tmo_NNGT_ALW     + //*통상야근수당     PY01-AMT(31)*/
                     tmo_PTM_PTMPY    + //*시간제시간급     PY01-AMT(32)*/
                     tmo_PTM_PMMPY    + //*시간제시간급     PY01-AMT(32)*/
                     tmo_PTM_OTPY     + //*시간제ＯＴ수당   PY01-AMT(33)*/
                     tmo_BNS          + //*상여금        PY01-AMT(34)*/
                     tmo_SPC_BNS      + //*특별상여금    PY01-AMT(35)*/
                     tmo_PTRAIN_MN    + //*체력단련비    PY01-AMT(36)*/
                     tmo_ATT_ALW      + //*정근수당      PY01-AMT(37)*/
                     tmo_INCNTIV      + //*성과급        PY01-AMT(38)*/
                     tmo_NOREST_ALW   + //*연월차수당    PY01-AMT(39)*/
                     tmo_TVAC_BON     + //*명절휴가비       PY01-AMT(81)*/
                     tmo_STVAC_BON    + //*명절휴가비       PY01-AMT(81)*/
                     tmo_RSRCH_ALW    + //*연구보조비       PY01-AMT(82)*/
                     tmo_NT_TEACH_S   + //*국고교원보조     PY01-AMT(83)*/
                     tmo_FX_EDU_S     + //*정액교육지원비   PY01-AMT(84)*/
                     tmo_TEXT_RSRCH   + //*교재연구비       PY01-AMT(85)*/
                     tmo_PROF_RSRCH   + //*교수직연구비                 */
                     tmo_PROF_DENBN   + //*교수직치과성과급             */
                     tmo_TVAC_WKALW   + //*명절근무수당                 */
                     tmo_SP_C_ALW     + //*별정직책수당                 */
                     tmo_SP_P_ALW     + //*별정업무보조수당             */
                     tmo_ONWTCH_MN    + //*당직비
                     tmo_BOOK_MAGA    + //*도서잡지대*/
                     tmo_TRA_SPRT_ALW +
                     tmo_UNFEE_MN     + //교수 토요진료 수당
                     tmo_OTH_DR       + //*차액보전금 추가  */
                     tmo_NPEN_DCSN    +
                     tmo_HEALTH_ALW   +
                     tmo_COO_TRT_ALW  + //* 야간가산금
                     tmo_SP_E_ALW     - //*별정전문직수당               */
                     tmo_OTH_D_MN2;

     //* 고용주라서 고용보험을 안떼는가? ▶ ※직종 '01'은 원장 */
     if (Copy(tsa_JOBTYPE_CD, 1, 2) = '01') or (Trim(tsa_POSRK_CD) = '01') then begin
        Exit;
     end

     else begin // 0.0045로 변경 20040812 moon
          //*-- 시간제는 무조건 급여총액의 0.5%임 --*/
          if (Copy(tsa_JOBTYPE1_CD, 1, 1) = '4') then begin
             i_NTMP1 := Trunc(tmo_PY_T_SUM * 0.0045); //* 급여총액  PY01-AMT(77) - 비산정 금액*/
             i_return := cut_10(i_NTMP1);
          end

          else begin
               i_NTMP2 := (tmo_TEEN_FEE  + //* 중고학자금     */
                           tmo_UNIV_SPRT + //* 대학학비보조   */
                           tmo_TVAC_BON  +
                           tmo_STVAC_BON);

               i_NTMP1 := tmo_PY_T_SUM - i_NTMP2 - tmo_HEALTH_ALW; //* 급여총액  PY01-AMT(77) - 비산정 금액*/
               //보육수당  (2008.12.02 소급분 계산시 일단 보육수당은 고용보험 계산 항목에서 제외 시키기로 한다.)
               //i_NTMP1   :=   Trunc(i_NTMP1 * 0.005) ;
               i_NTMP1 := Trunc(i_NTMP1 * 0.0045);
               i_return := cut_10(i_NTMP1);
               //i_return  :=   cut_10 ( i_NTMP1 + 5 );
          end;
     end;

     Result := i_return;
end;

function fn_get_emp_s(): Integer;
var
    i_return: Integer;
begin
    Result := 0;
    i_return := 0;

    i_NTMP1 := 0;
    i_NTMP2 := 0;
    tss_PY_T_SUM := 0;

    tss_PY_T_SUM := tss_PYMT_BON     + //*본봉             PY01-AMT(02)*/
                    tss_DUTY_ALW     + //*직책수당         PY01-AMT(03)*/
                    tss_JOB_ALW      + //*직무수당         PY01-AMT(04)*/
                    tss_TRT_ALW      + //*진료수당         PY01-AMT(05)*/
                    tss_PRTRT_ALW    + //*지정진료수당     PY01-AMT(06)*/
                    tss_TECH_ALW     + //*기술수당         PY01-AMT(07)*/
                    tss_JD_ALW       + //*전담수당         PY01-AMT(07)*/ // 2008-01-14
                    tss_MNTR_ALW     + //*출납수당         PY01-AMT(08)*/
                    tss_SPEC_ALW     + //*별정수당         PY01-AMT(09)*/
                    tss_AUDT_ALW     + //*감사수당         PY01-AMT(10)*/
                    tss_SEC_ALW      + //*비서수당         PY01-AMT(11)*/
                    tss_LDR_ALW      + //*봉급조정수당         PY01-AMT(12)*/
                    tss_FXMN_ALW     + //*정액수당         PY01-AMT(13)*/
                    tss_LTERM_ALW    + //*장기근속수당     PY01-AMT(14)*/
                    tss_LVSPRT_ALW   + //*가계보조수당     PY01-AMT(15)*/
                    tss_MEAL_SPRT_M  + //*급식보조비       PY01-AMT(16)*/
                    tss_TRAF_SPRT_M  + //*교통보조비       PY01-AMT(17)*/
                    tss_FAMLY_ALW    + //*가족수당         PY01-AMT(18)*/
                    tss_DNGR_ALW     + //*위험수당         PY01-AMT(19)*/
                    tss_DWOO_ALW     + //*대우수당                     */
                    tss_OTH1_ALW     + //*대민업무지원비        PY01-AMT(20)*/
                    tss_OTH2_ALW     + //*기타수당2 =>보건수당        PY01-AMT(21)*/
                    tss_OTH3_ALW     + //*기타수당3        PY01-AMT(22)*/
                    tss_OTH4_ALW     + //*기타수당4        PY01-AMT(21)*/
                    tss_OTH5_ALW     + //*기타수당5 => 장애인진료수당       PY01-AMT(22)*/
                    tss_BNS_ALW      + // 상여수당
                    tss_OTHER_PY1    + //*기타지급1        PY01-AMT(23)*/
                    tss_OTHER_PY2    + //*기타지급2        PY01-AMT(24)*/
                    tss_TEEN_FEE     + //*중고학자금       PY01-AMT(25)*/
                    tss_UNIV_SPRT    + //*대학학비보조     PY01-AMT(26)*/
                    tss_PRMT_ALW     + //*업무보조비       PY01-AMT(27)*/
                    tss_HOLI_ALW     + //*휴일근무수당     PY01-AMT(28)*/
                    tss_OT_ALW       + //*시간외수당       PY01-AMT(29)*/
                    tss_NGT_ALW      + //*야간근무수당     PY01-AMT(30)*/
                    tss_NNGT_ALW     + //*통상야근수당     PY01-AMT(31)*/
                    tss_PTM_PTMPY    + //*시간제시간급     PY01-AMT(32)*/
                    tss_PTM_PMMPY    + //*시간제시간급     PY01-AMT(32)*/
                    tss_PTM_OTPY     + //*시간제ＯＴ수당   PY01-AMT(33)*/
                    tss_BNS          + //*상여금        PY01-AMT(34)*/
                    tss_SPC_BNS      + //*특별상여금    PY01-AMT(35)*/
                    tss_PTRAIN_MN    + //*체력단련비    PY01-AMT(36)*/
                    tss_ATT_ALW      + //*정근수당      PY01-AMT(37)*/
                    tss_INCNTIV      + //*성과급        PY01-AMT(38)*/
                    tss_NOREST_ALW   + //*연월차수당    PY01-AMT(39)*/
                    tss_TVAC_BON     + //*명절휴가비       PY01-AMT(81)*/
                    tss_STVAC_BON    + //*명절휴가비       PY01-AMT(81)*/
                    tss_RSRCH_ALW    + //*연구보조비       PY01-AMT(82)*/
                    tss_NT_TEACH_S   + //*국고교원보조     PY01-AMT(83)*/
                    tss_FX_EDU_S     + //*정액교육지원비   PY01-AMT(84)*/
                    tss_TEXT_RSRCH   + //*교재연구비       PY01-AMT(85)*/
                    tss_PROF_RSRCH   + //*교수직연구비                 */
                    tss_PROF_DENBN   + //*교수직치과성과급             */
                    tss_TVAC_WKALW   + //*명절근무수당                 */
                    tss_SP_C_ALW     + //*별정직책수당                 */
                    tss_SP_P_ALW     + //*별정업무보조수당             */
                    tss_ONWTCH_MN    + //*당직비
                    tss_BOOK_MAGA    + //*도서잡지대*/
                    tss_TRA_SPRT_ALW +
//                    tss_UNFEE_MN     + //교수 토요진료 수당
                    tss_OTH_DR       + //*차액보전금 추가  */
                    tss_NPEN_DCSN    +
                    tss_HEALTH_ALW   +
                    tss_COO_TRT_ALW  + //* 야간가산금
                    tss_SP_E_ALW     - //*별정전문직수당               */
                    tss_OTH_D_MN2;

   //* 고용주라서 고용보험을 안떼는가? ▶ ※직종 '01'은 원장 */
    if (Copy(tsa_JOBTYPE_CD, 1, 2) = '01') or (Trim(tsa_POSRK_CD) = '01') then
    begin
        Exit;
    end
    else
    begin // 0.0045로 변경 20040812 moon
        if (Copy(tsa_JOBTYPE1_CD, 1, 1) = '4') then //*-- 시간제는 무조건 급여총액의 0.5%임 --*/
        begin
            i_NTMP1 := Trunc(tss_PY_T_SUM * 0.0045); //* 급여총액  PY01-AMT(77) - 비산정 금액*/
         //i_NTMP1   :=   Trunc(tss_PY_T_SUM * 0.005 );  //* 급여총액  PY01-AMT(77) - 비산정 금액*/
            i_return := cut_10(i_NTMP1);
        end
        else
        begin
{
            i_NTMP2 := (tmo_FAMLY_ALW + //*가족수당       */
                        tmo_OTHER_PY1 + //감정
                    //tmo_OTH_D_MN2   +   //생휴   20041115  신정선 확인 딴말하믄 죽음이다.
                        tmo_TEEN_FEE + //* 중고학자금     */
                        tmo_UNIV_SPRT + //* 대학학비보조   */
                    //tmo_PROF_RSRCH  +   //* 교수직연구비    */
                        tmo_PROF_DENBN + //* 교수직치과성과급*/
                        tmo_BOOK_MAGA + //강당사용 인건비...
                        tmo_INCNTIV); //* 성과급         */
}
            i_NTMP2 := (tss_TEEN_FEE  + //* 중고학자금     */
                        tss_UNIV_SPRT + //* 대학학비보조   */
                        tss_TVAC_BON  +
                        tss_STVAC_BON
                        );

            i_NTMP1 := tss_PY_T_SUM - i_NTMP2 - tss_HEALTH_ALW; //* 급여총액  PY01-AMT(77) - 비산정 금액*/
            //보육수당  (2008.12.02 소급분 계산시 일단 보육수당은 고용보험 계산 항목에서 제외 시키기로 한다.)
         //i_NTMP1   :=   Trunc(i_NTMP1 * 0.005) ;
            i_NTMP1 := Trunc(i_NTMP1 * 0.0045);
            i_return := cut_10(i_NTMP1);
         //i_return  :=   cut_10 ( i_NTMP1 + 5 );
        end;
    end;
    Result := i_return;
end;


{*----------------------------------------------------------------------------*
 *   고용보험료  계산                                                         *
 *----------------------------------------------------------------------------*}

function fn_get_soemp(): Integer;
var
    i_return: Integer;
begin
    Result := 0;
    i_return := 0;

    i_NTMP1 := 0;
    i_NTMP2 := 0;
    tss_PY_T_SUM := 0;

    tss_PY_T_SUM := tss_PYMT_BON + //*본봉             PY01-AMT(02)*/
        tss_DUTY_ALW + //*직책수당         PY01-AMT(03)*/
        tss_JOB_ALW + //*직무수당         PY01-AMT(04)*/
        tss_TRT_ALW + //*진료수당         PY01-AMT(05)*/
        tss_PRTRT_ALW + //*지정진료수당     PY01-AMT(06)*/
        tss_TECH_ALW + //*기술수당         PY01-AMT(07)*/
        tss_MNTR_ALW + //*출납수당         PY01-AMT(08)*/
        tss_SPEC_ALW + //*별정수당         PY01-AMT(09)*/
        tss_AUDT_ALW + //*감사수당         PY01-AMT(10)*/
        tss_SEC_ALW + //*비서수당         PY01-AMT(11)*/
        tss_LDR_ALW + //*봉급조정수당         PY01-AMT(12)*/
        tss_FXMN_ALW + //*정액수당         PY01-AMT(13)*/
        tss_LTERM_ALW + //*장기근속수당     PY01-AMT(14)*/
        tss_LVSPRT_ALW + //*가계보조수당     PY01-AMT(15)*/
        tss_MEAL_SPRT_M + //*급식보조비       PY01-AMT(16)*/
        tss_TRAF_SPRT_M + //*교통보조비       PY01-AMT(17)*/
        tss_FAMLY_ALW + //*가족수당         PY01-AMT(18)*/
        tss_DNGR_ALW + //*위험수당         PY01-AMT(19)*/
        tss_DWOO_ALW + //*대우수당                     */
        tss_OTH1_ALW + //*대민업무지원비        PY01-AMT(20)*/
        tss_OTH2_ALW + //*기타수당2 =>보건수당        PY01-AMT(21)*/
        tss_OTH3_ALW + //*기타수당3        PY01-AMT(22)*/
        tss_OTHER_PY1 + //*기타지급1        PY01-AMT(23)*/
        tss_OTHER_PY2 + //*기타지급2        PY01-AMT(24)*/
        tss_TEEN_FEE + //*중고학자금       PY01-AMT(25)*/
        tss_UNIV_SPRT + //*대학학비보조     PY01-AMT(26)*/
        tss_PRMT_ALW + //*업무보조비       PY01-AMT(27)*/
        tss_HOLI_ALW + //*휴일근무수당     PY01-AMT(28)*/
        tss_OT_ALW + //*시간외수당       PY01-AMT(29)*/
        tss_NGT_ALW + //*야간근무수당     PY01-AMT(30)*/
        tss_NNGT_ALW + //*통상야근수당     PY01-AMT(31)*/
        tss_PTM_PTMPY + //*시간제시간급     PY01-AMT(32)*/
        tss_PTM_OTPY + //*시간제ＯＴ수당   PY01-AMT(33)*/
        tss_BNS + //*상여금        PY01-AMT(34)*/
        tss_SPC_BNS + //*특별상여금    PY01-AMT(35)*/
        tss_PTRAIN_MN + //*체력단련비    PY01-AMT(36)*/
        tss_ATT_ALW + //*정근수당      PY01-AMT(37)*/
        tss_INCNTIV + //*성과급        PY01-AMT(38)*/
        tss_NOREST_ALW + //*연월차수당    PY01-AMT(39)*/
        tss_TVAC_BON + //*명절휴가비       PY01-AMT(81)*/
        tss_RSRCH_ALW + //*연구보조비       PY01-AMT(82)*/
        tss_NT_TEACH_S + //*국고교원보조     PY01-AMT(83)*/
        tss_FX_EDU_S + //*정액교육지원비   PY01-AMT(84)*/
        tss_TEXT_RSRCH + //*교재연구비       PY01-AMT(85)*/
        tss_PROF_RSRCH + //*교수직연구비                 */
        tss_PROF_DENBN + //*교수직치과성과급             */
        tss_TVAC_WKALW + //*명절근무수당                 */
        tss_SP_C_ALW + //*별정직책수당                 */
        tss_SP_P_ALW + //*별정업무보조수당             */
        tss_ONWTCH_MN + //*당직비
        tmo_BOOK_MAGA + //*도서잡지대*/
        tss_TRA_SPRT_ALW +
        tss_OTH_DR + //*차액보전금 추가  */
        tss_COO_TRT_ALW + //* 야간가산금
        tss_SP_E_ALW - //*별정전문직수당               */
        tmo_HEALTH_ALW +
        tss_OTH_D_MN2;

   //* 고용주라서 고용보험을 안떼는가? ▶ ※직종 '01'은 원장 */
    if (Copy(tsa_JOBTYPE_CD, 1, 2) = '01') then
    begin
        Exit;
    end
    else
    begin // 0.0045로 변경 20040812 moon
        if (Copy(tsa_JOBTYPE1_CD, 1, 1) = '4') then //*-- 시간제는 무조건 급여총액의 0.5%임 --*/
        begin
            i_NTMP1 := Trunc(tss_PY_T_SUM * 0.0045); //* 급여총액  PY01-AMT(77) - 비산정 금액*/
         //i_NTMP1   :=   Trunc(tss_PY_T_SUM * 0.005 );  //* 급여총액  PY01-AMT(77) - 비산정 금액*/
            i_return := cut_10(i_NTMP1);
        end
        else
        begin
            i_NTMP2 := (tss_FAMLY_ALW + //*가족수당       */
                tss_OTHER_PY1 + //감정
            //tss_OTH_D_MN2   +   //생휴   20041115  신정선 확인 딴말하믄 죽음이다.
                tss_TEEN_FEE + //* 중고학자금     */
                tss_UNIV_SPRT + //* 대학학비보조   */
            //tss_PROF_RSRCH  +   //* 교수직연구비    */
                tmo_BOOK_MAGA + //강당사용 인건비...
                tss_PROF_DENBN + //* 교수직치과성과급*/
                tss_INCNTIV); //* 성과급         */

            i_NTMP1 := tss_PY_T_SUM - i_NTMP2; //* 급여총액  PY01-AMT(77) - 비산정 금액*/
         //i_NTMP1   :=   Trunc(i_NTMP1 * 0.005) ;
            i_NTMP1 := Trunc(i_NTMP1 * 0.0045);
            i_return := cut_10(i_NTMP1);
         //i_return  :=   cut_10 ( i_NTMP1 + 5 );
        end;
    end;
    Result := i_return;
end;

{*----------------------------------------------------------------------------*
 *   고용보험료  계산(전공의)                                                         *
 *----------------------------------------------------------------------------*}

function fn_get_empinsu_jen(): Integer;
var
    i_return: Integer;
begin
    Result := 0;

    i_return := 0;
    i_NTMP1 := 0;
    i_NTMP2 := 0;
    tmo_PY_T_SUM := 0;
   //*    급여총액계산  */
    tmo_PY_T_SUM := tmo_PYMT_BON + //*본봉             PY01-AMT(02)*/
        tmo_DUTY_ALW + //*직책수당         PY01-AMT(03)*/
        tmo_JOB_ALW + //*직무수당         PY01-AMT(04)*/
        tmo_TRT_ALW + //*진료수당         PY01-AMT(05)*/
        tmo_PRTRT_ALW + //*지정진료수당     PY01-AMT(06)*/
        tmo_TECH_ALW + //*기술수당         PY01-AMT(07)*/
        tmo_MNTR_ALW + //*출납수당         PY01-AMT(08)*/
        tmo_SPEC_ALW + //*별정수당         PY01-AMT(09)*/
        tmo_AUDT_ALW + //*감사수당         PY01-AMT(10)*/
        tmo_SEC_ALW + //*비서수당         PY01-AMT(11)*/
        tmo_LDR_ALW + //*봉급조정수당         PY01-AMT(12)*/
        tmo_FXMN_ALW + //*정액수당         PY01-AMT(13)*/
        tmo_LTERM_ALW + //*장기근속수당     PY01-AMT(14)*/
        tmo_LVSPRT_ALW + //*가계보조수당     PY01-AMT(15)*/
        tmo_MEAL_SPRT_M + //*급식보조비       PY01-AMT(16)*/
        tmo_TRAF_SPRT_M + //*교통보조비       PY01-AMT(17)*/
        tmo_FAMLY_ALW + //*가족수당         PY01-AMT(18)*/
        tmo_DNGR_ALW + //*위험수당         PY01-AMT(19)*/
        tmo_DWOO_ALW + //*대우수당                     */
        tmo_OTH1_ALW + //*대민업무지원비        PY01-AMT(20)*/
        tmo_OTH2_ALW + //*기타수당2 =>보건수당        PY01-AMT(21)*/
        tmo_OTH3_ALW + //*기타수당3        PY01-AMT(22)*/
        tmo_OTH4_ALW + //*기타수당4
        tmo_OTH5_ALW + //*기타수당5 => 장애인진료수당        PY01-AMT(22)*/
        tmo_OTHER_PY1 + //*기타지급1        PY01-AMT(23)*/
        tmo_OTHER_PY2 + //*기타지급2        PY01-AMT(24)*/
        tmo_TEEN_FEE + //*중고학자금       PY01-AMT(25)*/
        tmo_UNIV_SPRT + //*대학학비보조     PY01-AMT(26)*/
        tmo_PRMT_ALW + //*업무보조비       PY01-AMT(27)*/
        tmo_HOLI_ALW + //*휴일근무수당     PY01-AMT(28)*/
        tmo_OT_ALW + //*시간외수당       PY01-AMT(29)*/
        tmo_NGT_ALW + //*야간근무수당     PY01-AMT(30)*/
        tmo_NNGT_ALW + //*통상야근수당     PY01-AMT(31)*/
        tmo_PTM_PTMPY + //*시간제시간급     PY01-AMT(32)*/
        tmo_PTM_PMMPY + //*시간제시간급     PY01-AMT(32)*/
        tmo_PTM_OTPY + //*시간제ＯＴ수당   PY01-AMT(33)*/
        tmo_BNS + //*상여금        PY01-AMT(34)*/
        tmo_SPC_BNS + //*특별상여금    PY01-AMT(35)*/
        tmo_PTRAIN_MN + //*체력단련비    PY01-AMT(36)*/
        tmo_ATT_ALW + //*정근수당      PY01-AMT(37)*/
        tmo_INCNTIV + //*성과급        PY01-AMT(38)*/
        tmo_NOREST_ALW + //*연월차수당    PY01-AMT(39)*/
        tmo_TVAC_BON + //*명절휴가비       PY01-AMT(81)*/
        tmo_STVAC_BON + //*명절휴가비       PY01-AMT(81)*/
        tmo_RSRCH_ALW + //*연구보조비       PY01-AMT(82)*/
        tmo_NT_TEACH_S + //*국고교원보조     PY01-AMT(83)*/
        tmo_FX_EDU_S + //*정액교육지원비   PY01-AMT(84)*/
        tmo_TEXT_RSRCH + //*교재연구비       PY01-AMT(85)*/
        tmo_PROF_RSRCH + //*교수직연구비                 */
        tmo_PROF_DENBN + //*교수직치과성과급             */
        tmo_TVAC_WKALW + //*명절근무수당                 */
        tmo_SP_C_ALW + //*별정직책수당                 */
        tmo_SP_P_ALW + //*별정업무보조수당             */
        tmo_ONWTCH_MN + //*당직비
        tmo_BOOK_MAGA + //*도서잡지대*/
        tmo_TRA_SPRT_ALW +
        tmo_UNFEE_MN + //교수 토요진료 수당
        tmo_COO_TRT_ALW + //* 야간가산금
        tmo_HEALTH_ALW + //보육수당
        tmo_SP_E_ALW -
        tmo_OTH_D_MN2; //*별정전문직수당               */

    i_NTMP2 := (tmo_FAMLY_ALW + //* 가족수당       PY01-AMT(18)  */
        tmo_TEEN_FEE + //* 중고학자금     PY01-AMT(25)  */
        tmo_UNIV_SPRT + //* 대학학비보조   PY01-AMT(26)  */
        tmo_PTM_PTMPY + //* 시간제시간급?  PY01-AMT(32)  */
        tmo_BOOK_MAGA + //강당사용 인건비...
        tmo_INCNTIV); //* 성과급         PY01-AMT(38)  */

    if (Copy(tsa_POSRK_CD, 1, 2) = '26') or
        (Copy(tsa_POSRK_CD, 1, 2) = '27') or
        (Copy(tsa_POSRK_CD, 1, 2) = '28') or
        (Copy(tsa_POSRK_CD, 1, 2) = '29') then
    begin
        Exit;
    end
    else
    begin
        i_NTMP1 := tmo_PY_T_SUM - i_NTMP2; //* 급여총액  PY01-AMT(77) - 비산정 금액*/
        i_NTMP1 := Trunc(i_NTMP1 * 0.0045);
      //i_NTMP1   :=   Trunc(i_NTMP1 * 0.005) ;
        i_return := cut_10(i_NTMP1);
      //i_return  :=   cut_10 ( i_NTMP1 + 5 );
    end;
    Result := i_return;
end;

{*----------------------------------------------------------------------------*
 *   교수직  고용보험료  계산(교수직)                                                 *
 *----------------------------------------------------------------------------*}

function fn_get_emp_prof(): Integer;
var
    i_return: Integer;
begin
    Result := 0;

    i_return := 0;
    i_NTMP1 := 0;
    i_NTMP2 := 0;

    if (Copy(tsa_JOBTYPE_CD, 1, 2) = '13') or
        (Copy(tsa_JOBTYPE_CD, 1, 2) = '23') or
        (Copy(tsa_JOBTYPE_CD, 1, 2) = '24') or // 2006-05-23 촉탁교수직(P6001 서광석) 직종코드 추가
        (Copy(tsa_JOBTYPE_CD, 1, 2) = '80') then
    begin
        i_NTMP2 := (
            tmo_PROF_RSRCH + //* 선택진료연구 --2006-07-31 요청에 의해 제외 항목으로 추가...  */
            tmo_FAMLY_ALW + //* 가족수당       PY01-AMT(18)  */
            tmo_OTHER_PY1 + // 감정...
            tmo_TEEN_FEE + //* 중고학자금     PY01-AMT(25)  */
            tmo_BOOK_MAGA + //강당사용 인건비...
            tmo_UNIV_SPRT); //   +   //* 대학학비보조   PY01-AMT(26)  */
      //tmo_OTH_D_MN2   ); //+   //생휴   20041115  신정선 확인 .
      //tmo_PROF_DENBN );   //* 치과교수성과급         PY01-AMT(38)  */  //20050120 신정선 확인

        i_NTMP1 := tmo_PY_T_SUM - i_NTMP2; //* 급여총액  PY01-AMT(77) - 비산정 금액*/

        i_NTMP1 := Trunc(i_NTMP1 * 0.0045);

        i_return := cut_10(i_NTMP1);
      //i_return  :=   cut_10 ( i_NTMP1 + 5 );
    end;
    Result := i_return;
end;

{*----------------------------------------------------------------------------*
 *   교수직  고용보험료  계산(교수직)                                                 *
 *----------------------------------------------------------------------------*}

function fn_get_emp_soprof(): Integer;
var
    i_return: Integer;
begin
    Result := 0;

    i_return := 0;
    i_NTMP1 := 0;
    i_NTMP2 := 0;

    if (Copy(tss_JOBTYPE_CD, 1, 2) = '13') or
        (Copy(tss_JOBTYPE_CD, 1, 2) = '23') or
        (Copy(tsa_JOBTYPE_CD, 1, 2) = '24') or // 2006-05-23 촉탁교수직(P6001 서광석) 직종코드 추가
        (Copy(tss_JOBTYPE_CD, 1, 2) = '80') then
    begin
        i_NTMP2 := (
            tss_PROF_RSRCH + //* 선택진료연구       PY01-AMT(07)  */
            tss_FAMLY_ALW + //* 가족수당       PY01-AMT(18)  */
            tss_OTHER_PY1 + // 감정...
            tmo_BOOK_MAGA + //강당사용 인건비...
            tss_TEEN_FEE + //* 중고학자금     PY01-AMT(25)  */
            tss_UNIV_SPRT); //   +   //* 대학학비보조   PY01-AMT(26)  */
      //tss_OTH_D_MN2   ); //+   //생휴   20041115  신정선 확인 .
      //tss_PROF_DENBN );   //* 치과교수성과급         PY01-AMT(38)  */  //20050120 신정선 확인

        i_NTMP1 := tss_PY_T_SUM - i_NTMP2; //* 급여총액  PY01-AMT(77) - 비산정 금액*/

        i_NTMP1 := Trunc(i_NTMP1 * 0.0045);

        i_return := cut_10(i_NTMP1);
      //i_return  :=   cut_10 ( i_NTMP1 + 5 );
    end;
    Result := i_return;
end;

{*----------------------------------------------------------------------------*
 *   마을금고 master의 존재여부와 종료됐는지 여부를 확인                      *
 *   - 대출만기일(월)이 급f여지급일(월)보다 커야지 SUCCESS return.             *
 *----------------------------------------------------------------------------*}

function get_mawul_master(): Integer;
var
    wADOQuery: TADOQuery;
    sSql: string;
    wRc: Integer;
begin
    Result := 0;

    i_NTMP1 := 0;

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    with wADOQuery do
    begin
        try
            Sql.Clear;

            sSql := 'select   count(*)    ' +
                ' from   GBMAWULT     ' +
                'where  ID = :tsa_ID ' +
                '  and  substring(LND_EDT,1,6) >= substring(:PAY_DT,1,6) ';

            Sql.Add(sSql);
            Parameters.ParamByName('tsa_ID').Value := tsa_ID;
            Parameters.ParamByName('PAY_DT').Value := PAY_DT;

            Open;
            i_NTMP1 := Fields[0].AsInteger;

            if (i_NTMP1 > 0) then
            begin
                Result := SUCCESS;
            end
            else
            begin
                Result := FAILURE;
            end;
            wADOQuery.Destroy;
        except
            on E: Exception do
            begin
                wADOQuery.Destroy;
                ShowMessage('마을금고 master의 존재여부와 종료됐는지 여부를 확인 ERROR' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;
end;

{*----------------------------------------------------------------------------*
 *   마을금고상환금액을  계산  - 대출사항이 2개이상이면 안된다.               *
 *----------------------------------------------------------------------------*}

function fn_get_mawul(i_ILGAN: Integer): Integer;
var
    i_return, ilsu, iPayYy, iPayMn, iPayDd, iDaeYy, iDaeMn, iDaeDd, iPreMn, iPreDd, iTemMn, iJanDae: Integer;
    wADOQuery: TADOQuery;
    sSql: string;
    cPayYy, cPayMn, cPayDd, cDaeYy, cDaeMn, cDaeDd, cPreMn, cPreDd: string;
    wRc: Integer;
begin
    Result := 0;

    i_return := 0; //* 대출상환원금과 대출상환이자의 합을 return */
    ilsu := 0; //* 상환이자를 산출하기 위한 대출한 일수      */
    cPayYy := '';
    cPayMn := '';
    cPayDd := ''; //* 급여지급 일자를 받기위한 변수 */
    cDaeYy := '';
    cDaeMn := '';
    cDaeDd := ''; //* 대출한 일자를 받기위한 변수 */
    cPreMn := '';
    cPreDd := ''; //* 대출기간을 계산하기 위한 전월일 변수*/
    iPayYy := 0;
    iPayMn := 0;
    iPayDd := 0;
    iDaeYy := 0;
    iDaeMn := 0;
    iDaeDd := 0;
    iPreMn := 0;
    iPreDd := 0;
    iTemMn := 0;
    iJanDae := 0;

   //* 마을금고 master가 없으면 계산안함 */
   //if ( get_mawul_master() = FAILURE ) then
   //begin
   //  Exit;
   //end;

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    with wADOQuery do
    begin
        try
            Sql.Clear;
            sSql := 'SELECT   LND_MONY           ' + //*상환금          */
                '   FROM  GBMAWULT            ' +
                '  WHERE  ID      = :tsa_ID   ' +
                '    AND  PROC_DT  = :PAY_DT   ';

            Sql.Add(sSql);
            Parameters.ParamByName('tsa_ID').Value := tsa_ID;
            Parameters.ParamByName('PAY_DT').Value := PAY_YM;
            Open;
            i_return := Fields[0].AsInteger;
        except
            on E: Exception do
            begin
                g_error := TRUE;
                wADOQuery.Destroy;
                ShowMessage('마을금고 대출 table 읽기 error' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;
    wADOQuery.Destroy;

   (*
     With wADOQuery do
     begin
       try
         Sql.Clear;
         sSql := 'select   LND_DT          ,   '+    //*대출일자          */
                 '         LND_EDT          ,  '+     //*대출만기일자      */
                 '         LND_TERM         ,  '+     //*대출기간          */
                 '         LND_MONY         ,  '+     //*대출금액          */
                 '         RMAINDR             '+     //*상환후 잔액       */
                 '   from  GBMAWULT            '+
                 '  where  ID      = :tsa_ID   '+
                 '    and  LND_DT  < :PAY_DT   '+
                 '    and  LND_EDT > :TWORK_DT '; {/*  급여 근로기준일 TO 전월 말일보다 큰 경우
                                 -> 대출만기일자가 '19990700'처럼 이상하게 들어간 경우때문에 변경함. 1999.08.09 *}

         Sql.Add(sSql);
         Parameters.ParamByName('tsa_ID').Value := tsa_ID;
         Parameters.ParamByName('PAY_DT').Value := PAY_DT;
         Parameters.ParamByName('TWORK_DT').Value := TWORK_DT;

         Open;

         tmw_LND_DT := Fields[0].AsString;
         tmw_LND_EDT := Fields[1].AsString;
         tmw_LND_TERM := Fields[2].AsInteger;
         tmw_LND_MONY := Fields[3].AsInteger;
         tmw_RMAINDR := Fields[4].AsInteger;
       except
           on E: Exception do
           begin
              g_error := TRUE;
              wADOQuery.Destroy;
              ShowMessage('마을금고 대출 table 읽기 error' +#13#10+ '[' + E.Message + ']');
              Exit;
           end;
       end;
     end;
     wADOQuery.Destroy;

     cPayYy := Copy(PAY_DT,1,4 );
     cPayMn := Copy(PAY_DT,5,2 );
     cPayDd := Copy(PAY_DT,7,2 );

     if Trim(tmw_LND_DT) <> '' then
     begin
     cDaeYy := Copy(tmw_LND_DT,1,4 );
     cDaeMn := Copy(tmw_LND_DT,5,2 );
     cDaeDd := Copy(tmw_LND_DT,7,2 );
     end;
     cPreMn := Copy(TWORK_DT,5,2 );
     cPreDd := Copy(TWORK_DT,7,2 );

     iPayYy := StrToInt( cPayYy );
     iPayMn := StrToInt( cPayMn );
     iPayDd := StrToInt( cPayDd );
     if Trim(tmw_LND_DT) <> '' then
     begin
     iDaeYy := StrToInt( cDaeYy );
     iDaeMn := StrToInt( cDaeMn );
     iDaeDd := StrToInt( cDaeDd );
     end;
     iPreMn := StrToInt( cPreMn );
     iPreDd := StrToInt( cPreDd );

     //*--- 당월 대출자 계산 처리 ---*/
     if ( Copy( tmw_LND_DT,1,6) = Copy(PAY_DT,1,6 )) then
     begin
       ilsu := ( i_ILGAN - iDaeDd ) + 2 ;

       tmw_TMON_IJA := Trunc( tmw_LND_MONY * IYUL / 100 );
       tmw_TMON_IJA := Trunc( Trunc( tmw_TMON_IJA * ilsu ) /365 );
       i_return := tmw_TMON_IJA ;

       Result := i_return;
       Exit;
     end;

     //*--- 전월 대출자 계산 처리 ---*/
     if ( Copy( tmw_LND_DT,1,6) = Copy(PAY_YM_1,1,6) ) then
     begin
       ilsu := ( iPreDd - iDaeDd + i_ILGAN + 2 );

       if ( ilsu >= iPreDd ) then
       begin
         //* 금월 상환 원금 계산 */
         tmw_TMON_MONY := Trunc( tmw_LND_MONY / tmw_LND_TERM );
         //* 금월 상환 이자 계산 */
         tmw_TMON_IJA := Trunc( tmw_LND_MONY * IYUL / 100 * iPreDd / 365 ) ;
       end
       else
       begin
         //* 금월 상환 이자 계산 */
         tmw_TMON_IJA := Trunc( tmw_LND_MONY * IYUL  / 100 ) ;
         tmw_TMON_IJA := Trunc( tmw_TMON_IJA * ilsu  / 365 ) ;
       end;
       i_return := tmw_TMON_MONY + tmw_TMON_IJA ;

       Result := i_return;
       Exit;
     end;

     //*--- 진행중인　대출　계산처리 ---*/
     if ( Copy( PAY_MM,1,2) = '01' ) then
     begin
       if ( Copy( PAY_DT,1,4) > Copy(tmw_LND_DT,1,4 ) ) then
       begin
         if ( Copy( PAY_MM,1,2) = '01' ) then
         begin
           if ( ( iDaeMn = 12 ) ) then
           begin
             ilsu := iPreDd - iDaeDd + i_ILGAN + 2 ;
             if ( ilsu >= iPreDd ) then
             begin
               if ( tmw_LND_TERM > 0 ) then
               begin
                   tmw_TMON_MONY := Trunc(tmw_LND_MONY / tmw_LND_TERM) ;
               end;
             end;
             tmw_TMON_IJA := Trunc( tmw_LND_MONY * IYUL / 100 );
             tmw_TMON_IJA := Trunc( tmw_TMON_IJA * iPreDd / 365 );
           end;
         end;
       end;
     end;

     //*--- 기불입월수　계산처리 ---*/
     if ( tmw_LND_TERM > 0 ) then
     begin
         tmw_TMON_MONY := Trunc( tmw_LND_MONY / tmw_LND_TERM ) ;
     end;

     if ( Copy( PAY_DT,1,4) > Copy(tmw_LND_DT,1,4 ) ) then
     begin
       iTemMn := ( iPayYy - iDaeYy ) * 12 ;
       iTemMn := ( iTemMn + iPayMn - iDaeMn );
     end
     else
     begin
       iTemMn := iPayMn - iDaeMn ;
     end;

     if ( Copy( tmw_LND_DT,1,8) > '19890309' ) then
     begin
       if ( iDaeDd > 18 ) then
       begin
         iTemMn := iTemMn - 2;
       end
       else
       begin
         iTemMn := iTemMn - 1;
       end;
     end
     else
     begin
       if ( Copy( tsa_JOBTYPE_CD,1,2) = '32' ) or
          ( COPY( tsa_JOBTYPE_CD,1,2) = '72' ) then
       begin
         if ( iDaeDd > 19 ) then
         begin
           iTemMn := iTemMn - 2 ;
         end
         else
         begin
           iTemMn := iTemMn - 1 ;
         end;
       end
       else
       begin
         if ( iDaeDd > 18 ) then
         begin
           iTemMn := iTemMn - 2;
         end
         else
         begin
           iTemMn := iTemMn - 1 ;
         end;
       end;
     end;

     iJanDae := tmw_TMON_MONY * iTemMn ;
     iJanDae := ( tmw_LND_MONY - iJanDae );
     tmw_TMON_IJA := Trunc( iJanDae * IYUL / 100 );
     tmw_TMON_IJA := Trunc( tmw_TMON_IJA * iPreDd / 365 );
     i_return := tmw_TMON_MONY + tmw_TMON_IJA ;
     tmw_RMAINDR  := ( iJanDae - tmw_TMON_MONY );
   *)
    Result := i_return;
end;

{*----------------------------------------------------------------------------*
 *   마을금고상환금액을  계산  - 교수직 용*
 *----------------------------------------------------------------------------*}

function fn_get_mawul_prof(i_ILGAN: Integer): Integer;
var
    i_return, ilsu, iPayYy, iPayMn, iPayDd, iDaeYy, iDaeMn, iDaeDd, iPreMn, iPreDd, iTemMn, iJanDae: Integer;
    wADOQuery: TADOQuery;
    sSql: string;
    cPayYy, cPayMn, cPayDd, cDaeYy, cDaeMn, cDaeDd, cPreMn, cPreDd: string;
    wRc: Integer;
begin
    Result := 0;

    i_return := 0; //* 대출상환원금과 대출상환이자의 합을 return */
    ilsu := 0; //* 상환이자를 산출하기 위한 대출한 일수      */
    cPayYy := '';
    cPayMn := '';
    cPayDd := ''; //* 급여지급 일자를 받기위한 변수 */
    cDaeYy := '';
    cDaeMn := '';
    cDaeDd := ''; //* 대출한 일자를 받기위한 변수 */
    cPreMn := '';
    cPreDd := ''; //* 대출기간을 계산하기 위한 전월일 변수*/
    iPayYy := 0;
    iPayMn := 0;
    iPayDd := 0;
    iDaeYy := 0;
    iDaeMn := 0;
    iDaeDd := 0;
    iPreMn := 0;
    iPreDd := 0;
    iTemMn := 0;
    iJanDae := 0;

   //* 마을금고 master가 없으면 계산안함 */
    if (get_mawul_master() = FAILURE) then
    begin
        Exit;
    end;

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    with wADOQuery do
    begin
        try
            Sql.Clear;

            sSql := 'select   LND_DT          ,   ' + //*대출일자          */
                '         LND_EDT          ,  ' + //*대출만기일자      */
                '         LND_TERM         ,  ' + //*대출기간          */
                '         LND_MONY         ,  ' + //*대출금액          */
                '         RMAINDR             ' + //*상환후 잔액       */
                '   from  GBMAWULT            ' +
                '  where  ID      = :tsa_ID   ' +
                '    and  LND_DT  < :PAY_DT   ' +
                '    and  LND_EDT > :TWORK_DT '; {/*  급여 근로기준일 TO 전월 말일보다 큰 경우
         -> 대출만기일자가 '19990700'처럼 이상하게 들어간 경우때문에 변경함. 1999.08.09 *}

            Sql.Add(sSql);
            Parameters.ParamByName('tsa_ID').Value := tsa_ID;
            Parameters.ParamByName('PAY_DT').Value := PAY_DT;
            Parameters.ParamByName('TWORK_DT').Value := TWORK_DT;

            Open;

            tmw_LND_DT := Fields[0].AsString;
            tmw_LND_EDT := Fields[1].AsString;
            tmw_LND_TERM := Fields[2].AsInteger;
            tmw_LND_MONY := Fields[3].AsInteger;
            tmw_RMAINDR := Fields[4].AsInteger;
        except
            on E: Exception do
            begin
                g_error := TRUE;
                wADOQuery.Destroy;
                ShowMessage('마을금고 대출 table 읽기 error' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;
    wADOQuery.Destroy;

    cPayYy := Copy(PAY_DT, 1, 4);
    cPayMn := Copy(PAY_DT, 5, 2);
    cPayDd := Copy(PAY_DT, 7, 2);

    cDaeYy := Copy(tmw_LND_DT, 1, 4);
    cDaeMn := Copy(tmw_LND_DT, 5, 2);
    cDaeDd := Copy(tmw_LND_DT, 7, 2);

    cPreMn := Copy(TWORK_DT, 5, 2);
    cPreDd := Copy(TWORK_DT, 7, 2);

    iPayYy := StrToInt(cPayYy);
    iPayMn := StrToInt(cPayMn);
    iPayDd := StrToInt(cPayDd);
    iDaeYy := StrToInt(cDaeYy);
    iDaeMn := StrToInt(cDaeMn);
    iDaeDd := StrToInt(cDaeDd);
    iPreMn := StrToInt(cPreMn);
    iPreDd := StrToInt(cPreDd);

   //*--- 당월 대출자 계산 처리 ---*/
    if (Copy(tmw_LND_DT, 1, 6) = Copy(PAY_DT, 1, 6)) then
    begin
        ilsu := (i_ILGAN - iDaeDd) + 2;

        tmw_TMON_IJA := Trunc(tmw_LND_MONY * IYUL / 100);
        tmw_TMON_IJA := Trunc(Trunc(tmw_TMON_IJA * ilsu) / 365);
        i_return := tmw_TMON_IJA;

        Result := i_return;
        Exit;
    end;

   //*--- 전월 대출자 계산 처리 ---*/
    if (Copy(tmw_LND_DT, 1, 6) = Copy(PAY_YM_1, 1, 6)) then
    begin
        ilsu := (iPreDd - iDaeDd + i_ILGAN + 2);

        if (ilsu >= iPreDd) then
        begin
         //* 금월 상환 원금 계산 */
            tmw_TMON_MONY := Trunc(tmw_LND_MONY / tmw_LND_TERM);
         //* 금월 상환 이자 계산 */
            tmw_TMON_IJA := Trunc(tmw_LND_MONY * IYUL / 100 * iPreDd / 365);
        end
        else
        begin
         //* 금월 상환 이자 계산 */
            tmw_TMON_IJA := Trunc(tmw_LND_MONY * IYUL / 100);
            tmw_TMON_IJA := Trunc(tmw_TMON_IJA * ilsu / 365);
        end;
        i_return := tmw_TMON_MONY + tmw_TMON_IJA;

        Result := i_return;
        Exit;
    end;

   //*--- 진행중인　대출　계산처리 ---*/
    if (Copy(PAY_MM, 1, 2) <> '01') then
    begin
      //*--- 기불입월수　계산처리 ---*/
        if (tmw_LND_TERM > 0) then
        begin
            tmw_TMON_MONY := Trunc(tmw_LND_MONY / tmw_LND_TERM);
        end;

        if (Copy(PAY_DT, 1, 4) > Copy(tmw_LND_DT, 1, 4)) then
        begin
            iTemMn := (iPayYy - iDaeYy) * 12;
            iTemMn := (iTemMn + iPayMn - iDaeMn);
        end
        else
        begin
            iTemMn := iPayMn - iDaeMn;
        end;

        if (Copy(tmw_LND_DT, 1, 8) > '19890309') then
        begin
            if (iDaeDd > 26) then
            begin
                iTemMn := iTemMn - 2;
            end
            else
            begin
                iTemMn := iTemMn - 1;
            end;
        end;

        iJanDae := tmw_TMON_MONY * iTemMn;
        iJanDae := (tmw_LND_MONY - iJanDae);
        tmw_TMON_IJA := Trunc(iJanDae * IYUL / 100);
        tmw_TMON_IJA := Trunc(tmw_TMON_IJA * iPreDd / 365);
    end;

    if (Copy(PAY_DT, 1, 4) > Copy(tmw_LND_DT, 1, 4)) then
    begin
        iTemMn := (iPayYy - iDaeYy);

        if (iTemMn = 1) and (iDaeMn = 12) then
        begin
            ilsu := iPreDd - iDaeDd + i_ILGAN + 2;

            if (ilsu >= iPreDd) then
            begin
                tmw_TMON_IJA := Trunc(tmw_LND_MONY * IYUL / 100);
                tmw_TMON_IJA := Trunc(tmw_TMON_IJA * ilsu / 365);

                if (tmw_LND_TERM > 0) then
                begin
                    tmw_TMON_MONY := Trunc(tmw_LND_MONY / tmw_LND_TERM);
                end;
            end
            else
            begin
                tmw_TMON_IJA := Trunc(tmw_LND_MONY * IYUL / 100);
                tmw_TMON_IJA := Trunc(tmw_TMON_IJA * iPreDd / 365);
            end;
        end;
    end;

    i_return := tmw_TMON_MONY + tmw_TMON_IJA;
    tmw_RMAINDR := (iJanDae - tmw_TMON_MONY);
    Result := i_return;
end;

{*------------------------------------------------------------------------*
 * 채권가압류자 여부 체크(채권가압류자이면 TRUE를 return한다)             *

 *****  채무진행 코드값에 따라 채권자로 볼것인지 여부를 정해야 함.*********
 *****  예를 들어 해제인 'H'이면 채무자가 아닌 것으로 보게 하듯이..********
 *****  1999.07.13 ********************************************************
 *****  채무진행코드가 'B':본압류로 전이  'H' : 해제, 'M' : 결정경정
 *****                 'P':포기 ,         'U' : 취하, 'T' : 공제완료
 *------------------------------------------------------------------------*}

function is_debt_yn(): Integer;
var
    i_return: Integer;
    wADOQuery: TADOQuery;
    sSql: string;
    wRc: Integer;
begin
    Result := 0;
    i_return := 0;

    i_NTMP1 := 0;

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    with wADOQuery do
    begin
        try
            Sql.Clear;
         //* 채무자정보테이블에 등록되어 있는지 여부를 체크한다 */
            sSql := ' select   sum( CASE A.DEBT_CLS WHEN ''B'' THEN -1        ' +
                '	                              WHEN ''H'' THEN -1        ' +
                ' 	                            WHEN ''U'' THEN -1        ' +
                '	                              WHEN ''P'' THEN -1        ' +
                '	                              WHEN ''T'' THEN -1        ' +
                '	                              WHEN ''M'' THEN  0        ' +
                '	                              ELSE 1 END ) ' +
                '   from   GBDEBTMT A                             ' +
                '  where   A.ID = :tsa_ID                         ' +
                ' and   ISNULL(LTRIM(RTRIM(A.GJ_CLS)),''N'') != ''Y'' '; //공제구분에 Y로 들어가면 공제완료된 것임 공제완료코드를 넣었기 때문에 뺐음.*/

            Sql.Add(sSql);
            Parameters.ParamByName('tsa_ID').Value := tsa_ID;
            Open;
            i_NTMP1 := Fields[0].AsInteger;
        except
            on E: Exception do
            begin
                g_error := TRUE;
                wADOQuery.Destroy;
                ShowMessage('채권가압류자 여부 체크 error' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;
    wADOQuery.Destroy;

    if (i_NTMP1 > 0) then
    begin
        Result := TRUE;
    end
    else
    begin
        Result := FALSE;
    end;
end;

{*----------------------------------------------------------------------------*
 *                급여계산 실적 저장                                          *
 *----------------------------------------------------------------------------*}

function fn_update_pay(): Integer;
var
   i_return: Integer;
   wADOQuery: TADOQuery;
   sSql: string;
   wRc: Integer;
begin
     wADOQuery := TADOQuery.Create(Application);
     wADOQuery.Connection := GBDMS.ADOConnection1;

     wRc := begin_work(wADOQuery);

     //??
     if (JOBTYPE1_CD = '2') then begin
        if (Trim(tsa_RET_DT) > '') then begin
           if (Copy(tsa_RET_DT, 1, 6) < PAY_YM) then begin
              if (tmo_ONWTCH_MN > 0) or (tmo_UNFEE_MN > 0) or (tmo_bns > 0) then begin
                 update_gbmosalt(); //* 월별급여/상여 table  */
              end;
           end
           else begin
                update_gbmosalt(); //* 월별급여/상여 table  */
           end;
        end

        else begin
             update_gbmosalt(); //* 월별급여/상여 table  */
        end;
     end

     else begin
          update_gbmosalt(); //* 월별급여/상여 table  */
     end;

     //*마을금고 마스터에 있으면*/
     if (get_mawul_master() = SUCCESS) then begin
        update_gbmawult(); //* 마을금고 table       */
     end;

     if (g_error = TRUE) then begin
        rollback_work(wADOQuery);
        wADOQuery.Destroy;
        Result := FAILURE;
     end

     else begin
          commit_work(wADOQuery);
          wADOQuery.Destroy;
          Result := SUCCESS;
     end;
end;

function fn_update_pay_ja(): Integer;
var
    i_return: Integer;
    wADOQuery: TADOQuery;
    sSql: string;
    wRc: Integer;
begin

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    wRc := begin_work(wADOQuery);

   if (JOBTYPE1_CD = '2') then
   begin
      if (Trim(tsa_RET_DT) > '') then
      begin
        if (Copy(tsa_RET_DT, 1, 6) < PAY_YM) then
        begin
           if (tmo_ONWTCH_MN > 0) or (tmo_UNFEE_MN > 0) or (tmo_bns > 0) then
           begin
              update_gbmosalt_n(); //* 월별급여/상여 table  */
           end;
        end
        else
        begin
           update_gbmosalt_n(); //* 월별급여/상여 table  */
        end;
      end
      else
      begin
          update_gbmosalt_n(); //* 월별급여/상여 table  */
      end;
   end
   else
   begin
      update_gbmosalt_n(); //* 월별급여/상여 table  */
   end;


    if (g_error = TRUE) then
    begin
        rollback_work(wADOQuery);
        wADOQuery.Destroy;
        Result := FAILURE;
    end
    else
    begin
        commit_work(wADOQuery);
        wADOQuery.Destroy;
        Result := SUCCESS;
    end;
end;

{*----------------------------------------------------------------------------*
 *                급여소급계산 실적 저장                                      *
 *----------------------------------------------------------------------------*}

function fn_update_saso(): Integer;
var
    i_return: Integer;
    wADOQuery: TADOQuery;
    sSql: string;
    wRc: Integer;
begin
    if (tss_PY_T_SUM > 0) then
    begin
        update_gbsasoct(); //* 급여/상여 소급 table  */
    end;

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    if (g_error = TRUE) then
    begin
        rollback_work(wADOQuery);
        wADOQuery.Destroy;
        Result := FAILURE;
    end
    else
    begin
        commit_work(wADOQuery);
        wADOQuery.Destroy;
        Result := SUCCESS;
    end;
end;

{*----------------------------------------------------------------------------*
 *     월급여 실적                                                            *
 *----------------------------------------------------------------------------*}

function update_gbmosalt(): Integer;
var
    i_return: Integer;
    wADOQuery: TADOQuery;
    sSql: string;
    wRc: Integer;
begin
    Result := 0;
    i_return := 0;

    i_NTMP1 := 0;

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    wRc := begin_work(wADOQuery);
    sSql := 'insert into  GBMOSALT ' +

        '(   PY_DT,                      ' + //*[CHAR]        지급일자                */
        '    PY_CD,                      ' + //*[CHAR]        지급코드                */
        '    HOSPI_CLS,                  ' + //*[CHAR]        병원구분                */
        '    ID,                         ' + //*[CHAR]        개인번호                */
        '    END_CLS,                    ' + //*[CHAR]        마감여부                */

        '    JOBTYPE_CD,                 ' + //*[CHAR]        직종코드                */
        '    NM,                         ' + //*[CHAR]        성명                    */
        '    SSN,                        ' + //*[CHAR]        주민등록번호            */
        '    JOBTYPE1_CD,                ' + //*[CHAR]        직종구분                */
        '    POSRK_CD,                   ' + //*[CHAR]        직급코드                */

        '    NEW_PYSTEP,                 ' + //*[CHAR]        최신호봉                */
        '    OLD_PYSTEP,                 ' + //*[CHAR]        구호봉                  */
        '    CU_DUTY_CD,                 ' + //*[CHAR]        현재직책코드            */
        '    COST_UNT_CD,                ' + //*[CHAR]        책임회계단위코드        */
        '    PYSTEP_DT,                  ' + //*[CHAR]        현호봉승급기준일자      */

        '    IN_HOSPI_DT,                ' + //*[CHAR]        입사일자                */
        '    ENTR_CLS_CD,                ' + //*[CHAR]        발령구분코드            */
        '    OLD_ID,                     ' + //*[CHAR]        이전개인번호            */
        '    RINSU_CP,                   ' + //*[CHAR]        단체퇴직보험가입회사    */
        '    RINSU_NO,                   ' + //*[CHAR]        단체퇴직보험가입번호    */

        '    RET_PEN_CP,                 ' + //*[CHAR]        퇴직연금가입회사        */
        '    RET_PEN_NO,                 ' + //*[CHAR]        퇴직연금가입번호        */
        '    PYBON_CLS,                  ' + //*[CHAR]        급상여처리구분          */
        '    OTH_CLS,                    ' + //*[CHAR]        기타처리구분            */
        '    SPSE,                       ' + //*[CHAR]        배우자                  */

        '    DTAX_SPRT,                  ' + //*[INT]         세공제부양가족          */
        '    SPRT,                       ' + //*[INT]         부양가족                */
        '    ROLD_SPRT,                  ' + //*[INT]         경로부양                */
        '    CRIPPLE,                    ' + //*[INT]         장애자                  */
        '    F_HUSEH,                    ' + //*[CHAR]        여자세대주              */

        '    NO_HOUSE,                   ' + //*[CHAR]        무주택                  */
        '    DINCM_D,                    ' + //*[CHAR]        맞벌이공제구분          */
        '    SPARE_1,                    ' + //*[FLOAT]       예비1                   */
        '    SPARE_2,                    ' + //*[FLOAT]       의료보험결정액          */
        '    DUTY_ALWCD,                 ' + //*[CHAR]        직책수당코드            */

        '    TECH_ALWCD,                 ' + //*[CHAR]        기술수당코드            */
        '    JD_ALWCD,                   ' + //*[CHAR]        전담수당코드            */
        '    MNTR_ALWCD,                 ' + //*[CHAR]        출납수당코드            */
        '    SPEC_ALWCD,                 ' + //*[CHAR]        별정수당코드            */
        '    SP_C_ALWCD,                 ' + //*[CHAR]        별정직책수당코드        */

        '    SP_P_ALWCD,                 ' + //*[CHAR]        별정업무보조수당코드    */
        '    SP_E_ALWCD,                 ' + //*[CHAR]        별정전문직수당코드      */
        '    AUDT_ALWCD,                 ' + //*[CHAR]        감사수당코드            */
        '    SEC_ALWCD,                  ' + //*[CHAR]        비서수당코드            */
        '    LDR_ALWCD,                  ' + //*[CHAR]        반장수당코드            */

        '    FXMN_ALWCD,                 ' + //*[CHAR]        정액수당코드            */
        '    DNGR_ALWCD,                 ' + //*[CHAR]        위험수당코드            */
        '    DWOO_ALWCD,                 ' + //*[CHAR]        대우수당코드            */
        '    PRMT_ALWCD,                 ' + //*[CHAR]        업무보조비코드          */
        '    OTH1_ALWCD,                 ' + //*[CHAR]        기타수당코드1           */

        '    OTH2_ALWCD,                 ' + //*[CHAR]        기타수당코드2           */
        '    OTH3_ALWCD,                 ' + //*[CHAR]        기타수당코드3           */
        '    OTH4_ALWCD,                 ' + //*[CHAR]        기타수당코드4           */
        '    OTH5_ALWCD,                 ' + //*[CHAR]        기타수당코드5           */
        '    UNFEE_DEDCD,                ' + //*[CHAR]        노조회비코드            */

        '    DON_DEDCD,                  ' + //*[CHAR]        기숙사비코드            */
        '    LFUND_DEDCD,                ' + //*[CHAR]        장기발전기금코드        */
        '    ASCN_DEDCD,                 ' + //*[CHAR]        협회비코드              */
        '    HAMSU_DEDCD,                ' + //*[CHAR]        함수회비코드            */
        '    PARKI_DEDCD,                ' + //*[CHAR]        주차요금코드            */

        '    BNKLN_DEDCD,                ' + //*[CHAR]        은행대출금코드          */
        '    TENI_DEDCD,                 ' + //*[CHAR]        테니스회비코드          */
        '    DOCT_DEDCD,                 ' + //*[CHAR]        의국회비코드            */
        '    IMMI_DEDCD,                 ' + //*[CHAR]        내과,임상코드           */
        '    OTH1_DEDCD,                 ' + //*[CHAR]        기타공제코드1           */

        '    OTH2_DEDCD,                 ' + //*[CHAR]        기타공제코드2           */
        '    OTH3_DEDCD,                 ' + //*[CHAR]        기타공제코드3           */
        '    OTH4_DEDCD,                 ' + //*[CHAR]        기타공제코드4           */
        '    OTH5_DEDCD,                 ' + //*[CHAR]        기타공제코드5           */
        '    MIDDLE_CLS,                 ' + //*[CHAR]        중학학자금구분          */

        '    HIGH_CLS,                   ' + //*[CHAR]        고교학자금구분          */
        '    UNIV_FEE,                   ' + //*[FLOAT]       대학학자금              */
        '    WK_ABS_CLS,                 ' + //*[CHAR]        근태예비                */
        '    WK_CUT_CLS,                 ' + //*[CHAR]        근태감봉구분            */
        '    WK_CUT_FDT,                 ' + //*[CHAR]        근태감봉시작일자        */

        '    WK_CUT_TDT,                 ' + //*[CHAR]        근태감봉종료일자        */
        '    WK_SIC_CLS,                 ' + //*[CHAR]        근태병가구분            */
        '    WK_SIC_FDT,                 ' + //*[CHAR]        근태병가시작일자        */
        '    WK_SIC_TDT,                 ' + //*[CHAR]        근태병가종료일자        */
        '    WK_SUS_CLS,                 ' + //*[CHAR]        근태휴직구분            */

        '    WK_SUS_FDT,                 ' + //*[CHAR]        근태휴직시작일자        */
        '    WK_SUS_TDT,                 ' + //*[CHAR]        근태휴직종료일자        */
        '    WK_EDU_CLS,                 ' + //*[CHAR]        근태연수구분            */
        '    WK_EDU_FDT,                 ' + //*[CHAR]        근태연수시작일자        */
        '    WK_EDU_TDT,                 ' + //*[CHAR]        근태연수종료일자        */

        '    WK_PA_CLS,                  ' + //*[CHAR]        근태파견구분            */
        '    WK_PA_FDT,                  ' + //*[CHAR]        근태파견시작일자        */
        '    WK_PA_TDT,                  ' + //*[CHAR]        근태파견종료일자        */
        '    PA_PL_CLS,                  ' + //*[CHAR]        파견지구분              */
        '    WK_SSP_CLS,                 ' + //*[CHAR]        근태정직구분            */

        '    WK_SSP_FDT,                 ' + //*[CHAR]        근태정직시작일자        */
        '    WK_SSP_TDT,                 ' + //*[CHAR]        근태정직종료일자        */
        '    WK_OTH1,                    ' + //*[CHAR]        근태기타근태코드1       */
        '    WK_OTH1_FDT,                ' + //*[CHAR]        근태기타1시작일자       */
        '    WK_OTH1_TDT,                ' + //*[CHAR]        근태기타1종료일자       */

        '    WK_OTH2,                    ' + //*[CHAR]        근태기타근태코드2       */
        '    WK_OTH3,                    ' + //*[CHAR]        근태기타근태코드3       */
        '    OT_HOL_WK,                  ' + //*[INT]         특근휴근일수            */
        '    OT_HOL_TM, ' +
        '    OT_OVR_TM,                  ' + //*[INT]         특근시간외근무시간      */

        '    OT_NGT_TM,                  ' + //*[INT]         특근야간근무시간        */
        '    OT_NORMAL,                  ' + //*[INT]         특근통상야근            */
        '    OT_PTM_WTM,                 ' + //*[INT]         특근시간제근무시간      */
        '    OT_PTM_OTM,                 ' + //*[INT]         특근시간제시간외시간    */
        '    OT_TM1,                     ' + //*[INT]         특근기타시간1           */

        '    OT_TM2,                     ' + //*[INT]         특근기타시간2           */
        '    OT_TM3,                     ' + //*[INT]         특근기타시간3           */
        '    OT_TM4,                     ' + //*[INT]         특근기타시간4           */
        '    ABS_DAYS,                   ' + //*[INT]         결근일수                */
        '    UNPAY_DAYS,                 ' + //*[INT]         무급휴가일수            */

        '    RETRO_DAYS,                 ' + //*[INT]         무급휴가일수            */
        '    D_LAZY_DAYS,                ' +
        '    PYMT_HUND,                  ' + //*[FLOAT]       본봉100%                */
        '    PYMT_BON,                   ' + //*[FLOAT]       본봉                    */
        '    DUTY_ALW,                   ' + //*[FLOAT]       직책수당                */

        '    JOB_ALW,                    ' + //*[FLOAT]       직무수당                */
        '    TRT_ALW,                    ' + //*[FLOAT]       진료수당                */
        '    PRTRT_ALW,                  ' + //*[FLOAT]       지정진료수당            */
        '    TECH_ALW,                   ' + //*[FLOAT]       기술수당                */
        '    JD_ALW,                     ' + //*[FLOAT]       전담수당                */ // 2008-01-14

        '    MNTR_ALW,                   ' + //*[FLOAT]       출납수당                */
        '    SPEC_ALW,                   ' + //*[FLOAT]       별정수당                */
        '    AUDT_ALW,                   ' + //*[FLOAT]       감사수당                */
        '    SEC_ALW,                    ' + //*[FLOAT]       비서수당                */
        '    LDR_ALW,                    ' + //*[FLOAT]       반장수당                */

        '    FXMN_ALW,                   ' + //*[FLOAT]       정액수당                */
        '    LTERM_ALW,                  ' + //*[FLOAT]       장기근속수당            */
        '    LVSPRT_ALW,                 ' + //*[FLOAT]       가계보조수당            */
        '    MEAL_SPRT_M,                ' + //*[FLOAT]       급식보조비              */
        '    TRAF_SPRT_M,                ' + //*[FLOAT]       교통보조비              */

        '    FAMLY_ALW,                  ' + //*[FLOAT]       가족수당                */
        '    DNGR_ALW,                   ' + //*[FLOAT]       위험수당                */
        '    DWOO_ALW,                   ' + //*[FLOAT]       대우수당                */
        '    OTH1_ALW,                   ' + //*[FLOAT]       기타수당1               */
        '    OTH2_ALW,                   ' + //*[FLOAT]       기타수당2               */

        '    OTH3_ALW,                   ' + //*[FLOAT]       기타수당3               */
        '    OTH4_ALW,                   ' + //*[FLOAT]       기타수당4               */
        '    OTH5_ALW,                   ' + //*[FLOAT]       기타수당5               */
        '    OTHER_PY1,                  ' + //*[FLOAT]       기타지급1               */
        '    OTHER_PY2,                  ' + //*[FLOAT]       기타지급2               */

        '    TEEN_FEE,                   ' + //*[FLOAT]       중고학자금              */
        '    UNIV_SPRT,                  ' + //*[FLOAT]       대학학비보조            */
        '    PRMT_ALW,                   ' + //*[FLOAT]       업무보조비              */
        '    HOLI_ALW,                   ' + //*[FLOAT]       휴일근무수당            */
        '    OT_ALW,                     ' + //*[FLOAT]       시간외수당              */

        '    NGT_ALW,                    ' + //*[FLOAT]       야간근무수당            */
        '    NNGT_ALW,                   ' + //*[FLOAT]       통상야근수당            */
        '    PTM_PTMPY,                  ' + //*[FLOAT]       시간제시간급            */
        '    PTM_PMMPY, ' +        
        '    PTM_OTPY,                   ' + //*[FLOAT]       시간제ＯＴ수당          */

        '    BNS,                        ' + //*[FLOAT]       상여금                  */
        '    SPC_BNS,                    ' + //*[FLOAT]       특별상여금              */
        '    PTRAIN_MN,                  ' + //*[FLOAT]       체력단련비              */
        '    ATT_ALW,                    ' + //*[FLOAT]       정근수당                */
        '    INCNTIV,                    ' + //*[FLOAT]       성과급                  */
        
        '    NOREST_ALW,                 ' + //*[FLOAT]       연월차수당              */
        '    PY_GATAX,                   ' + //*[FLOAT]       급여갑근세              */
        '    PY_TAX_D,                   ' + //*[FLOAT]       급여세액공제            */
        '    PY_FUND_MN,                 ' + //*[FLOAT]       급여기금출연금          */
        '    PY_GATAX_C,                 ' + //*[FLOAT]       갑근세징수액            */
        
        '    PY_RES_TAX,                 ' + //*[FLOAT]       급여주민세              */
        '    BNS_GATAX,                  ' + //*[FLOAT]       상여갑근세              */
        '    BNS_TAX_D,                  ' + //*[FLOAT]       상여세액공제            */
        '    BNS_FUND_MN,                ' + //*[FLOAT]       상여기금출연            */
        '    BNS_GATAX_C,                ' + //*[FLOAT]       상여갑근세징수          */

        '    BNS_RES_TAX,                ' + //*[FLOAT]       상여주민세              */
        '    JAEH_SVG,                   ' + //*[FLOAT]       재형저축                */
        '    WKER_SVG,                   ' + //*[FLOAT]       근로자장기저축          */
        '    RURAL_TAX,                  ' + //*[FLOAT]       농어촌특별세            */
        '    EXEMPT,                     ' + //*[FLOAT]       비과세                  */

        '    TEACH_MN,                   ' + //*[FLOAT]       교원공제금              */
        '    TEACH_LND,                  ' + //*[FLOAT]       교원공제대출            */
        '    NPEN_MONY,                  ' + //*[FLOAT]       국민연금                */
        '    CAREINS_MN,                 ' + //*[FLOAT]       의료보험료              */
        '    VILBNK_RPY,                 ' + //*[FLOAT]       마을금고상환            */

        '    UNFEE_DED,                  ' + //*[FLOAT]       노조회비                */
        '    DON_DED,                    ' + //*[FLOAT]       기숙사비                */
        '    LFUND_DED,                  ' + //*[FLOAT]       장기발전기금            */
        '    ASCN_DED,                   ' + //*[FLOAT]       간호협회비              */
        '    HAMSU_DED,                  ' + //*[FLOAT]       함수회비                */

        '    PARKI_DED,                  ' + //*[FLOAT]       주차요금                */
        '    BNKLN_DED,                  ' + //*[FLOAT]       은행대출상환            */
        '    DONAT_MONY,                 ' + //*[FLOAT]       기부금                  */
        '    OTH_TENNIS,                 ' + //*[FLOAT]       기타테니스              */
        '    OTH_DR,                     ' + //*[FLOAT]       기타의국                */

        '    OTH_INLAB,                  ' + //*[FLOAT]       기타내과임상            */
        '    OTH_D_MN1,                  ' + //*[FLOAT]       기타공제금액1           */
        '    OTH_D_MN2,                  ' + //*[FLOAT]       기타공제금액2           */
        '    DEPOSIT,                    ' + //*[FLOAT]       정산예치금              */
        '    BOOK_MAGA,                  ' + //*[FLOAT]       도서잡지대              */
        
        '    EMP_INS,                    ' + //*[FLOAT]       고용보험                */
        '    INDI_INS,                   ' + //*[FLOAT]       산재보험                */
        '    D_MONY_SUM,                 ' + //*[FLOAT]       공제액계                */
        '    PY_T_SUM,                   ' + //*[FLOAT]       급여총액                */
        '    NETINCOM,                   ' + //*[FLOAT]       실수령액                */

        '    CREDIT_FS,                  ' + //*[FLOAT]       채권가압류              */
        '    ONWTCH_MN,                  ' + //*[FLOAT]       당직비                  */
        '    TVAC_BON,                   ' + //*[FLOAT]       명절휴가비              */
        '    STVAC_BON, ' +                
        '    RSRCH_ALW,                  ' + //*[FLOAT]       연구보조비              */

        '    NT_TEACH_S,                 ' + //*[FLOAT]       국고교원보조            */
        '    FX_EDU_S,                   ' + //*[FLOAT]       정액교육지원비          */
        '    TEXT_RSRCH,                 ' + //*[FLOAT]       교재연구비              */
        '    PROF_RSRCH,                 ' + //*[FLOAT]       교수직연구비            */
        '    PROF_DENBN,                 ' + //*[FLOAT]       교수직치과성과급        */

        '    TVAC_WKALW,                 ' + //*[FLOAT]       명절근무수당            */
        '    SP_C_ALW,                   ' + //*[FLOAT]       별정직책수당            */
        '    SP_P_ALW,                   ' + //*[FLOAT]       별정업무보조수당        */
        '    SP_E_ALW,                   ' + //*[FLOAT]       별정전문직수당          */
        '    NORMAL_SAL,                 ' + //*[FLOAT]       통상임금                */

        '    CAREINS_NO,                 ' + //*[CHAR]        의료보험증번호          */
        '    NPEN_GRCD,                  ' + //*[CHAR]        국민연금등급코드        */
        '    NPEN_DCSN,                  ' + //*[FLOAT]       국민연금결정액          */
        '    TEACH_NUM,                  ' + //*[INT]         교원공제구좌수          */
        '    PY_BNK_CD1,                 ' + //*[CHAR]        지급은행코드1           */

        '    PY_BOOK_1,                  ' + //*[CHAR]        급여이체통장번호1       */
        '    PY_BNK_CD2,                 ' + //*[CHAR]        지급은행코드2           */
        '    PY_BOOK_2,                  ' + //*[CHAR]        급여이체통장번호2       */
        '    TRA_SPRT_ALW,               ' +
        '    COO_TRT_ALW,                ' +

        '    UNFEE_MN,                   ' +
        '    B_RATE,                     ' + //*[FLOAT]       상여지급율              */
        '    HEALTH_ALW,                 ' + //*[FLOAT]       상여지급율              */
        '    EDIT_DT,                    ' + //*[CHAR]        수정일                  */
        '    EDIT_ID                     ' + //*[CHAR]        수정자                  */

        ') VALUES ( ' +
        
        '    ''' + PAY_DT + '''      ,   ' + //*P  급여 지급 년월일           */                 지급일자            
        '    ''' + PAY_CD + '''      ,   ' + //*P  급/상여 구분               */                 지급코드            
        '    ''1''                   ,   ' + //*P     급여 지급 병원          */                 병원구분            
        '    ''' + tsa_ID + '''      ,   ' + //*P     개인번호                */                 개인번호
        '    ''N''                   ,   ' + //*      마감여부                */                 마감여부

        '    ''' + tsa_JOBTYPE_CD + '''      ,   ' +  //*      직종코드                */        직종코드
        '    ''' + tsa_NM + '''      ,   ' +          //*      성명                    */        성명                
        '    ''' + tsa_SSN + '''      ,   ' +         //*      주민등록번호            */        주민등록번호        
        '    ''' + tsa_JOBTYPE1_CD + '''      ,   ' + //*      직종구분                */        직종구분
        '    ''' + tsa_POSRK_CD + '''      ,   ' +    //*      직급코드                */        직급코드            

        '    ''' + tsa_NEW_PYSTEP + '''      ,   ' +  //*      최신호봉                */        최신호봉            
        '    ''' + tsa_OLD_PYSTEP + '''      ,   ' +  //*      구호봉                  */        구호봉
        '    ''' + tsa_CU_DUTY_CD + '''      ,   ' +  //*      현재직책코드            */        현재직책코드        
        '    ''' + tsa_COST_UNT_CD + '''      ,   ' + //*      책임회계단위코드        */        책임회계단위코드    
        '    ''' + tsa_PYSTEP_DT + '''      ,   ' +   //*      현호봉승급기준일자      */        현호봉승급기준일자  

        '    ''' + tsa_IN_HOSPI_DT + '''      ,   ' + //*      입사일자                */        입사일자
        '    ''' + tsa_ENTR_CLS_CD + '''      ,   ' + //*      발령구분코드            */        발령구분코드        
        '    ''' + tsa_OLD_ID + '''      ,   ' +      //*      이전개인번호            */        이전개인번호        
        '    ''' + tsa_RINSU_CP + '''      ,   ' +    //*      단체퇴직보험가입회사    */        단체퇴직보험가입회사
        '    ''' + tsa_RINSU_NO + '''      ,   ' +    //*      단체퇴직보험가입번호    */        단체퇴직보험가입번호

        '    ''' + tsa_RET_PEN_CP + '''      ,   ' +  //*      퇴직연금가입회사        */        퇴직연금가입회사    
        '    ''' + tsa_RET_PEN_NO + '''      ,   ' +  //*      퇴직연금가입번호        */        퇴직연금가입번호    
        '    ''' + tsa_PYBON_CLS + '''      ,   ' +   //*      급상여처리구분          */        급상여처리구분      
        '    ''' + tsa_OTH_CLS + '''      ,   ' +     //*      기타처리구분            */        기타처리구분        
        '    ''' + tmo_SPSE + '''      ,   ' +        //*      배우자                  */        배우자              

        IntToStr(tsa_DTAX_SPRT) + '        ,   ' +    //*      세공제부양가족          */        세공제부양가족      
        IntToStr(tmo_SPRT) + '        ,   ' +         //*      부양가족                */        부양가족            
        IntToStr(tsa_ROLD_SPRT) + '        ,   ' +    //*      경로부양                */        경로부양            
        IntToStr(tsa_CRIPPLE) + '        ,   ' +      //*      장애자                  */        장애자              
        '    ''' + tsa_F_HUSEH + '''      ,   ' +     //*      여자세대주              */        여자세대주          
        
        '    ''' + tsa_NO_HOUSE + '''      ,   ' +    //*      무주택                  */        무주택
        '    ''' + tsa_DINCME_D + '''      ,   ' +    //*      맞벌이공제구분          */        맞벌이공제구분      
        IntToStr(tsa_SPARE_1) + '        ,   ' +      //*      예비1                   */        예비1               
        IntToStr(tsa_SPARE_2) + '        ,   ' +      //*      의료보험결정액          */        의료보험결정액      
        '    ''' + tsa_DUTY_ALWCD + '''      ,   ' +  //*      직책수당코드            */        직책수당코드        

        '    ''' + tsa_TECH_ALWCD + '''      ,   ' +  //*      기술수당코드            */        기술수당코드        
        '    ''' + tsa_JD_ALWCD + '''      ,   ' +    //*      전담수당코드            */        전담수당코드        
        '    ''' + tsa_MNTR_ALWCD + '''      ,   ' +  //*      출납수당코드            */        출납수당코드        
        '    ''' + tsa_SPEC_ALWCD + '''      ,   ' +  //*      별정수당코드            */        별정수당코드        
        '    ''' + tsa_SP_C_ALWCD + '''      ,   ' +  //*      별정직책수당코드        */        별정직책수당코드    

        '    ''' + tsa_SP_P_ALWCD + '''      ,   ' +  //*      별정업무보조수당코드    */        별정업무보조수당코드
        '    ''' + tsa_SP_E_ALWCD + '''      ,   ' +  //*      별정전문직수당코드      */        별정전문직수당코드  
        '    ''' + tsa_AUDT_ALWCD + '''      ,   ' +  //*      감사수당코드            */        감사수당코드        
        '    ''' + tsa_SEC_ALWCD + '''      ,   ' +   //*      비서수당코드            */        비서수당코드        
        '    ''' + tsa_LDR_ALWCD + '''      ,   ' +   //*      반장수당코드            */        반장수당코드        

        '    ''' + tsa_FXMN_ALWCD + '''      ,   ' +  //*      정액수당코드            */        정액수당코드        
        '    ''' + tsa_DNGR_ALWCD + '''      ,   ' +  //*      위험수당코드            */        위험수당코드        
        '    ''' + tsa_DWOO_ALWCD + '''      ,   ' +  //*      대우수당코드            */        대우수당코드        
        '    ''' + tsa_PRMT_ALWCD + '''      ,   ' +  //*      업무보조비코드          */        업무보조비코드      
        '    ''' + tsa_OTH1_ALWCD + '''      ,   ' +  //*      기타수당코드1           */        기타수당코드1       

        '    ''' + tsa_OTH2_ALWCD + '''      ,   ' +  //*      기타수당코드2           */        기타수당코드2       
        '    ''' + tsa_OTH3_ALWCD + '''      ,   ' +  //*      기타수당코드3           */        기타수당코드3       
        '    ''' + tsa_OTH4_ALWCD + '''      ,   ' +  //*      기타수당코드4           */        기타수당코드4       
        '    ''' + tsa_OTH5_ALWCD + '''      ,   ' +  //*      기타수당코드5           */        기타수당코드5
        '    ''' + tsa_UNFEE_DEDCD + '''      ,   ' + //*      노조회비코드            */        노조회비코드        

        '    ''' + tsa_DON_DEDCD + '''      ,   ' +   //*      기숙사비코드            */        기숙사비코드
        '    ''' + tsa_LFUND_DEDCD + '''      ,   ' + //*      장기발전기금코드        */        장기발전기금코드
        '    ''' + tsa_ASCN_DEDCD + '''      ,   ' +  //*      협회비코드              */        협회비코드          
        '    ''' + tsa_HAMSU_DEDCD + '''      ,   ' + //*      함수회비코드            */        함수회비코드        
        '    ''' + tsa_PARKI_DEDCD + '''      ,   ' + //*      주차요금코드            */        주차요금코드        

        '    ''' + tsa_BNKLN_DEDCD + '''      ,   ' + //*      은행대출금코드          */        은행대출금코드      
        '    ''' + tsa_TENI_DEDCD + '''      ,   ' +  //*      테니스회비코드          */        테니스회비코드      
        '    ''' + tsa_DOCT_DEDCD + '''      ,   ' +  //*      의국회비코드            */        의국회비코드        
        '    ''' + tsa_IMMI_DEDCD + '''      ,   ' +  //*      내과임상공제코드        */        내과,임상코드       
        '    ''' + tsa_OTH1_DEDCD + '''      ,   ' +  //*      기타공제코드1           */        기타공제코드1       

        '    ''' + tsa_OTH2_DEDCD + '''      ,   ' +  //*      기타공제코드2           */        기타공제코드2       
        '    ''' + tsa_OTH3_DEDCD + '''      ,   ' +  //*      기타공제코드3           */        기타공제코드3       
        '    ''' + tsa_OTH4_DEDCD + '''      ,   ' +  //*      기타공제코드4           */        기타공제코드4       
        '    ''' + tsa_OTH5_DEDCD + '''      ,   ' +  //*      기타공제코드5           */        기타공제코드5       
        '    ''' + tsa_MIDDLE_CLS + '''      ,   ' +  //*      중학학자금구분          */        중학학자금구분      

        '    ''' + tsa_HIGH_CLS + '''      ,   ' +    //*      고교학자금구분          */        고교학자금구분
        IntToStr(tsa_UNIV_FEE) + '        ,   ' +     //*      대학학자금              */        대학학자금          
        '    ''' + tsa_WK_ABS_CLS + '''      ,   ' +  //*      근태예비                */        근태예비            
        '    ''' + tsa_WK_CUT_CLS + '''      ,   ' +  //*      근태감봉구분            */        근태감봉구분        
        '    ''' + tsa_WK_CUT_FDT + '''      ,   ' +  //*      근태감봉시작일자        */        근태감봉시작일자    

        '    ''' + tsa_WK_CUT_TDT + '''      ,   ' +  //*      근태감봉종료일자        */        근태감봉종료일자    
        '    ''' + tsa_WK_SIC_CLS + '''      ,   ' +  //*      근태병가구분            */        근태병가구분        
        '    ''' + tsa_WK_SIC_FDT + '''      ,   ' +  //*      근태병가시작일자        */        근태병가시작일자    
        '    ''' + tsa_WK_SIC_TDT + '''      ,   ' +  //*      근태병가종료일자        */        근태병가종료일자    
        '    ''' + tsa_WK_SUS_CLS + '''      ,   ' +  //*      근태휴직구분            */        근태휴직구분        

        '    ''' + tsa_WK_SUS_FDT + '''      ,   ' +  //*      근태휴직시작일자        */        근태휴직시작일자    
        '    ''' + tsa_WK_SUS_TDT + '''      ,   ' +  //*      근태휴직종료일자        */        근태휴직종료일자    
        '    ''' + tsa_WK_EDU_CLS + '''      ,   ' +  //*      근태연수구분            */        근태연수구분        
        '    ''' + tsa_WK_EDU_FDT + '''      ,   ' +  //*      근태연수시작일자        */        근태연수시작일자
        '    ''' + tsa_WK_EDU_TDT + '''      ,   ' +  //*      근태연수종료일자        */        근태연수종료일자    

        '    ''' + tsa_WK_PA_CLS + '''      ,   ' +   //*      근태파견구분            */        근태파견구분        
        '    ''' + tsa_WK_PA_FDT + '''      ,   ' +   //*      근태파견시작일자        */        근태파견시작일자    
        '    ''' + tsa_WK_PA_TDT + '''      ,   ' +   //*      근태파견종료일자        */        근태파견종료일자    
        '    ''' + tsa_PA_PL_CLS + '''      ,   ' +   //*      파견지구분              */        파견지구분          
        '    ''' + tsa_WK_SSP_CLS + '''      ,   ' +  //*      근태정직구분            */        근태정직구분        

        '    ''' + tsa_WK_SSP_FDT + '''      ,   ' +  //*      근태정직시작일자        */        근태정직시작일자
        '    ''' + tsa_WK_SSP_TDT + '''      ,   ' +  //*      근태정직종료일자        */        근태정직종료일자    
        '    ''' + tsa_WK_OTH1 + '''      ,   ' +     //*      근태기타근태코드1       */        근태기타근태코드1   
        '    ''' + tsa_WK_OTH1_FDT + '''      ,   ' + //*      근태기타1시작일자       */        근태기타1시작일자   
        '    ''' + tsa_WK_OTH1_TDT + '''      ,   ' + //*      근태기타1종료일자       */        근태기타1종료일자   

        '    ''' + tsa_WK_OTH2 + '''      ,   ' +     //*      근태기타근태코드2       */        근태기타근태코드2   
        '    ''' + tsa_WK_OTH3 + '''      ,   ' +     //*      근태기타근태코드3       */        근태기타근태코드3   
        IntToStr(tsa_OT_HOL_WK) + '      ,   ' +      //*      특근휴근일수            */        특근휴근일수        
        IntToStr(tsa_OT_HOL_TM) + '      ,   ' +      //*      특근휴근근무시간            */    **********************************
        IntToStr(tsa_OT_OVR_TM) + '      ,   ' +      //*      특근시간외근무시간      */        특근시간외근무시간

        IntToStr(tsa_OT_NGT_TM) + '      ,   ' +      //*      특근야간근무시간        */        특근야간근무시간
        IntToStr(tsa_OT_NORMAL) + '      ,   ' +      //*      특근통상야근            */        특근통상야근
        FloatToStr(tsa_OT_PTM_WTM) + '      ,   ' +   //*      특근시간제근무시간      */        특근시간제근무시간
        IntToStr(tsa_OT_PTM_OTM) + '      ,   ' +     //*      특근시간제시간외시간    */        특근시간제시간외시간
        IntToStr(tsa_OT_TM1) + '      ,   ' +         //*      특근명절근무시간        */        특근기타시간1

        IntToStr(tsa_OT_TM2) + '      ,   ' +         //*      특근시간제주휴일시간    */        특근기타시간2
        IntToStr(tsa_OT_TM3) + '      ,   ' +         //*      특근기타시간3           */        특근기타시간3
        IntToStr(tsa_OT_TM4) + '      ,   ' +         //*      특근기타시간4           */        특근기타시간4
        IntToStr(tmo_ABS_DAYS) + '      ,   ' +       //*      결근일수                */        결근일수
        IntToStr(tmo_UNPAY_DAYS) + '      ,   ' +     //*    무급휴가일수                */      무급휴가일수

        IntToStr(tmo_RETRO_DAYS) + '      ,   ' +     //*    소급일수                */          무급휴가일수
        IntToStr(tmo_D_LAZY_DAYS) + '      ,   ' +    //*    소급일수                */          ***********************************
        IntToStr(tmo_PYMT_HUND) + '      ,   ' +      //*      본봉100%                */        본봉100%
        IntToStr(tmo_PYMT_BON) + '      ,   ' +       //*      본봉                    */        본봉
        IntToStr(tmo_DUTY_ALW) + '      ,   ' +       //*      직책수당                */        직책수당 

        IntToStr(tmo_JOB_ALW) + '      ,   ' +        //*      직무수당                */        직무수당            
        IntToStr(tmo_TRT_ALW) + '      ,   ' +        //*      진료수당                */        진료수당
        IntToStr(tmo_PRTRT_ALW) + '      ,   ' +      //*      지정진료수당            */        지정진료수당
        IntToStr(tmo_TECH_ALW) + '      ,   ' +       //*      기술수당                */        기술수당
        IntToStr(tmo_JD_ALW) + '      ,   ' +         //*      전담수당                */        전담수당     

        IntToStr(tmo_MNTR_ALW) + '      ,   ' +       //*      출납수당                */        출납수당
        IntToStr(tmo_SPEC_ALW) + '      ,   ' +       //*      별정수당                */        별정수당
        IntToStr(tmo_AUDT_ALW) + '      ,   ' +       //*      감사수당                */        감사수당
        IntToStr(tmo_SEC_ALW) + '      ,   ' +        //*      비서수당                */        비서수당
        IntToStr(tmo_LDR_ALW) + '      ,   ' +        //*      반장수당                */        반장수당

        IntToStr(tmo_FXMN_ALW) + '      ,   ' +       //*      정액수당                */        정액수당            
        IntToStr(tmo_LTERM_ALW) + '      ,   ' +      //*      장기근속수당            */        장기근속수당
        IntToStr(tmo_LVSPRT_ALW) + '      ,   ' +     //*      가계보조수당            */        가계보조수당
        IntToStr(tmo_MEAL_SPRT_M) + '      ,   ' +    //*      급식보조비              */        급식보조비
        IntToStr(tmo_TRAF_SPRT_M) + '      ,   ' +    //*      교통보조비              */        교통보조비  

        IntToStr(tmo_FAMLY_ALW) + '      ,   ' +      //*      가족수당                */        가족수당
        IntToStr(tmo_DNGR_ALW) + '      ,   ' +       //*      위험수당                */        위험수당
        IntToStr(tmo_DWOO_ALW) + '      ,   ' +       //*      대우수당                */        대우수당
        IntToStr(tmo_OTH1_ALW) + '      ,   ' +       //*      기타수당1               */        기타수당1
        IntToStr(tmo_OTH2_ALW) + '      ,   ' +       //*      기타수당2               */        기타수당2

        IntToStr(tmo_OTH3_ALW) + '      ,   ' +       //*      기타수당3               */        기타수당3
        IntToStr(tmo_OTH4_ALW) + '      ,   ' +       //*      기타수당4               */        *******************************
        IntToStr(tmo_OTH5_ALW) + '      ,   ' +       //*      기타수당5               */        *******************************
        IntToStr(tmo_OTHER_PY1) + '      ,   ' +      //*      기타지급1               */        기타지급1           
        IntToStr(tmo_OTHER_PY2) + '      ,   ' +      //*      기타지급2               */        기타지급2

        IntToStr(tmo_TEEN_FEE) + '      ,   ' +       //*      중고학자금              */        중고학자금
        IntToStr(tmo_UNIV_SPRT) + '      ,   ' +      //*      대학학비보조            */        대학학비보조
        IntToStr(tmo_PRMT_ALW) + '      ,   ' +       //*      업무보조비              */        업무보조비    
        IntToStr(tmo_HOLI_ALW) + '      ,   ' +       //*      휴일근무수당            */        휴일근무수당
        IntToStr(tmo_OT_ALW) + '      ,   ' +         //*      시간외수당              */        시간외수당

        IntToStr(tmo_NGT_ALW) + '      ,   ' +        //*      야간근무수당            */        야간근무수당                       
        IntToStr(tmo_NNGT_ALW) + '      ,   ' +       //*      통상야근수당            */        통상야근수당
        IntToStr(tmo_PTM_PTMPY) + '      ,   ' +      //*      시간제시간급            */        시간제시간급                       
        IntToStr(tmo_PTM_PMMPY) + '      ,   ' +      //*      시간제시간급            */        ********************************
        IntToStr(tmo_PTM_OTPY) + '      ,   ' +       //*      시간제ＯＴ수당          */        시간제ＯＴ수당

        IntToStr(tmo_BNS) + '      ,   ' +            //*      상여금                  */        상여금
        IntToStr(tmo_SPC_BNS) + '      ,   ' +        //*      특별상여금              */        특별상여금
        IntToStr(tmo_PTRAIN_MN) + '      ,   ' +      //*      체력단련비              */        체력단련비
        IntToStr(tmo_ATT_ALW) + '      ,   ' +        //*      정근수당                */        정근수당  
        IntToStr(tmo_INCNTIV) + '      ,   ' +        //*      성과급                  */        성과급

        IntToStr(tmo_NOREST_ALW) + '      ,   ' +     //*      연월차수당              */        연월차수당
        IntToStr(tmo_PY_GATAX) + '      ,   ' +       //*      급여갑근세              */        급여갑근세
        IntToStr(tmo_PY_TAX_D) + '      ,   ' +       //*      급여세액공제            */        급여세액공제
        IntToStr(tmo_PY_FUND_MN) + '      ,   ' +     //*      급여기금출연금          */        급여기금출연금
        IntToStr(tmo_PY_GATAX_C) + '      ,   ' +     //*      갑근세징수액            */        갑근세징수액
                                                                                                 
        IntToStr(tmo_PY_RES_TAX) + '      ,   ' +     //*      급여주민세              */        급여주민세       
        IntToStr(tmo_BNS_GATAX) + '      ,   ' +      //*      상여갑근세              */        상여갑근세
        IntToStr(tmo_BNS_TAX_D) + '      ,   ' +      //*      상여세액공제            */        상여세액공제
        IntToStr(tmo_BNS_FUND_MN) + '      ,   ' +    //*      상여기금출연            */        상여기금출연 
        IntToStr(tmo_BNS_GATAX_C) + '      ,   ' +    //*      상여갑근세징수          */        상여갑근세징수

        IntToStr(tmo_BNS_RES_TAX) + '      ,   ' +    //*      상여주민세              */        상여주민세
        IntToStr(tmo_JAEH_SVG) + '      ,   ' +       //*      재형저축                */        재형저축
        IntToStr(tmo_WKER_SVG) + '      ,   ' +       //*      근로자장기저축          */        근로자장기저축
        IntToStr(tmo_RURAL_TAX) + '      ,   ' +      //*      농어촌특별세            */        농어촌특별세   
        IntToStr(tmo_EXEMPT) + '      ,   ' +         //*      비과세                  */        비과세
                                                                                                
        IntToStr(tmo_TEACH_MN) + '      ,   ' +       //*      교원공제금              */        교원공제금         
        IntToStr(tmo_TEACH_LND) + '      ,   ' +      //*      교원공제대출            */        교원공제대출 
        IntToStr(tmo_NPEN_MONY) + '      ,   ' +      //*      국민연금                */        국민연금
        IntToStr(tmo_CAREINS_MN) + '      ,   ' +     //*      의료보험료              */        의료보험료  
        IntToStr(tmo_VILBNK_RPY) + '      ,   ' +     //*      마을금고상환            */        마을금고상환
                                                                                                 
        IntToStr(tmo_UNFEE_DED) + '      ,   ' +      //*      노조회비                */        노조회비
        IntToStr(tmo_DON_DED) + '      ,   ' +        //*      기숙사비                */        기숙사비
        IntToStr(tmo_LFUND_DED) + '      ,   ' +      //*      장기발전기금            */        장기발전기금
        IntToStr(tmo_ASCN_DED) + '      ,   ' +       //*      간호협회비              */        간호협회비
        IntToStr(tmo_HAMSU_DED) + '      ,   ' +      //*      함수회비                */        함수회비

        IntToStr(tmo_PARKI_DED) + '      ,   ' +      //*      주차요금                */        주차요금
        IntToStr(tmo_BNKLN_DED) + '      ,   ' +      //*      은행대출상환            */        은행대출상환
        IntToStr(tmo_DONAT_MONY) + '      ,   ' +     //*      기부금                  */        기부금
        IntToStr(tmo_OTH_TENNIS) + '      ,   ' +     //*      기타테니스              */        기타테니스
        IntToStr(tmo_OTH_DR) + '      ,   ' +         //*      기타의국                */        기타의국

        IntToStr(tmo_OTH_INLAB) + '      ,   ' +      //*      기타내과임상            */        기타내과임상       
        IntToStr(tmo_OTH_D_MN1) + '      ,   ' +      //*      기타공제금액1           */        기타공제금액1
        IntToStr(tmo_OTH_D_MN2) + '      ,   ' +      //*      기타공제금액2           */        기타공제금액2
        IntToStr(tmo_DEPOSIT) + '      ,   ' +        //*      정산예치금              */        정산예치금   
        IntToStr(tmo_BOOK_MAGA) + '      ,   ' +      //*      도서잡지대              */        도서잡지대

        IntToStr(tmo_EMP_INS) + '      ,   ' +        //*      고용보험                */        고용보험
        IntToStr(tmo_INDI_INS) + '      ,   ' +       //*      산재보험                */        산재보험
        IntToStr(tmo_D_MONY_SUM) + '      ,   ' +     //*      공제액계                */        공제액계
        IntToStr(tmo_PY_T_SUM) + '      ,   ' +       //*      급여총액                */        급여총액
        IntToStr(tmo_NETINCOM) + '      ,   ' +       //*      실수령액                */        실수령액
                                                                                                 
        IntToStr(tmo_CREDIT_FS) + '      ,   ' +      //*      채권가압류              */        채권가압류         
        IntToStr(tmo_ONWTCH_MN) + '      ,   ' +      //*      당직비                  */        당직비
        IntToStr(tmo_TVAC_BON) + '      ,   ' +       //*      명절휴가비              */        명절휴가비
        IntToStr(tmo_STVAC_BON) + '      ,   ' +      //*      여름휴가비              */
        IntToStr(tmo_RSRCH_ALW) + '      ,   ' +      //*      연구보조비              */        연구보조비

        IntToStr(tmo_NT_TEACH_S) + '      ,   ' +     //*      국고교원보조            */        국고교원보조
        IntToStr(tmo_FX_EDU_S) + '      ,   ' +       //*      정액교육지원비          */        정액교육지원비
        IntToStr(tmo_TEXT_RSRCH) + '      ,   ' +     //*      교재연구비              */        교재연구비
        IntToStr(tmo_PROF_RSRCH) + '      ,   ' +     //*      교수직연구비            */        교수직연구비
        IntToStr(tmo_PROF_DENBN) + '      ,   ' +     //*      교수직치과성과급        */        교수직치과성과급

        IntToStr(tmo_TVAC_WKALW) + '      ,   ' +     //*      명절근무수당            */        명절근무수당    
        IntToStr(tmo_SP_C_ALW) + '      ,   ' +       //*      별정직책수당            */        별정직책수당
        IntToStr(tmo_SP_P_ALW) + '      ,   ' +       //*      별정업무보조수당        */        별정업무보조수당
        IntToStr(tmo_SP_E_ALW) + '      ,   ' +       //*      별정전문직수당          */        별정전문직수당
        IntToStr(tmo_NORMAL_SAL) + '      ,   ' +     //*      통상임금                */        통상임금        

        '    ''' + tsa_CAREINS_NO + '''     ,   ' +   //*      의료보험증번호          */        의료보험증번호     
        '    ''' + tsa_NPEN_GRCD + '''     ,   ' +    //*      국민연금등급코드        */        국민연금등급코드
        IntToStr(tsa_NPEN_DCSN) + '       ,   ' +     //*      국민연금결정액          */        국민연금결정액
        IntToStr(tsa_TEACH_NUM) + '       ,   ' +     //*      교원공제구좌수          */        교원공제구좌수
        '    ''' + tsa_PY_BNK_CD1 + '''     ,   ' +   //*      지급은행코드1           */        지급은행코드1  

        '    ''' + tsa_PY_BOOK_1 + '''     ,   ' +    //*      급여이체통장번호1       */        급여이체통장번호1
        '    ''' + tsa_PY_BNK_CD2 + '''     ,   ' +   //*      지급은행코드2           */        지급은행코드2
        '    ''' + tsa_PY_BOOK_2 + '''     ,   ' +    //*      급여이체통장번호2       */        급여이체통장번호2
        IntToStr(tmo_TRA_SPRT_ALW) + '       ,   ' +  //
        IntToStr(tmo_COO_TRT_ALW) + '       ,   ' +   //                                         
                                                                                                 
        IntToStr(tmo_UNFEE_MN) + '       ,   ' +      //
        FloatToStr(tmo_B_RATE) + '       ,   ' +      //*      상여지급율              */        상여지급율
        IntToStr(tmo_HEALTH_ALW) + '       ,   ' +    //                                         상여지급율
        '    CONVERT(CHAR(8),GETDATE(),112),   ' +    //*      수정일                  */        수정일
        '    ''' + ID_WK + '''          ' +           //*      수정자                  */        수정자     
        ')                               ';

   //GB2100S.Memo2.Lines.Add(ssql);
    with wADOQuery do
    begin
        try
            Sql.Clear;
            Sql.Add(sSql);
            ExecSql;
            commit_work(wADOQuery);
            wADOQuery.Destroy;

        except
            on E: Exception do
            begin
                g_error := TRUE;
                wRc := rollback_work(wADOQuery);
                wADOQuery.Destroy;
                ShowMessage('월별급여/상여 실적 DB저장 error' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;
end;


function update_gbmosalt_n(): Integer;
var
    i_return: Integer;
    wADOQuery: TADOQuery;
    sSql: string;
    wRc: Integer;
begin
    Result := 0;
    i_return := 0;

    i_NTMP1 := 0;

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    wRc := begin_work(wADOQuery);
    sSql := 'insert into  GBMOSALT ' +
            '(   PY_DT,                      ' + //*[CHAR]        지급일자                */      ''' + PAY_DT + '''                          
            '    PY_CD,                      ' + //*[CHAR]        지급코드                */      ''' + PAY_CD + '''                        
            '    HOSPI_CLS,                  ' + //*[CHAR]        병원구분                */      ''1''                                     
            '    ID,                         ' + //*[CHAR]        개인번호                */      ''' + tsa_ID + '''                        
            '    END_CLS,                    ' + //*[CHAR]        마감여부                */      ''N''                                     
            '    JOBTYPE_CD,                 ' + //*[CHAR]        직종코드                */      ''' + tsa_JOBTYPE_CD + '''                
            '    NM,                         ' + //*[CHAR]        성명                    */      ''' + tsa_NM + '''                        
            '    SSN,                        ' + //*[CHAR]        주민등록번호            */      ''' + tsa_SSN + '''                       
            '    JOBTYPE1_CD,                ' + //*[CHAR]        직종구분                */      ''' + tsa_JOBTYPE1_CD + '''               
            '    POSRK_CD,                   ' + //*[CHAR]        직급코드                */      ''' + tsa_POSRK_CD + '''                  
            '    NEW_PYSTEP,                 ' + //*[CHAR]        최신호봉                */      ''' + tsa_NEW_PYSTEP + '''                
            '    OLD_PYSTEP,                 ' + //*[CHAR]        구호봉                  */      ''' + tsa_OLD_PYSTEP + '''                
            '    CU_DUTY_CD,                 ' + //*[CHAR]        현재직책코드            */      ''' + tsa_CU_DUTY_CD + '''                
            '    COST_UNT_CD,                ' + //*[CHAR]        책임회계단위코드        */      ''' + tsa_COST_UNT_CD + '''               
            '    PYSTEP_DT,                  ' + //*[CHAR]        현호봉승급기준일자      */      ''' + tsa_PYSTEP_DT + '''                 
            '    IN_HOSPI_DT,                ' + //*[CHAR]        입사일자                */      ''' + tsa_IN_HOSPI_DT + '''               
            '    ENTR_CLS_CD,                ' + //*[CHAR]        발령구분코드            */      ''' + tsa_ENTR_CLS_CD + '''               
            '    OLD_ID,                     ' + //*[CHAR]        이전개인번호            */      ''' + tsa_OLD_ID + '''                    
            '    RINSU_CP,                   ' + //*[CHAR]        단체퇴직보험가입회사    */      ''' + tsa_RINSU_CP + '''                  
            '    RINSU_NO,                   ' + //*[CHAR]        단체퇴직보험가입번호    */      ''' + tsa_RINSU_NO + '''                  
            '    RET_PEN_CP,                 ' + //*[CHAR]        퇴직연금가입회사        */      ''' + tsa_RET_PEN_CP + '''                
            '    RET_PEN_NO,                 ' + //*[CHAR]        퇴직연금가입번호        */      ''' + tsa_RET_PEN_NO + '''                
            '    PYBON_CLS,                  ' + //*[CHAR]        급상여처리구분          */      ''' + tsa_PYBON_CLS + '''                 
            '    OTH_CLS,                    ' + //*[CHAR]        기타처리구분            */      ''' + tsa_OTH_CLS + '''                   
            '    SPSE,                       ' + //*[CHAR]        배우자                  */      ''' + tsa_SPSE + '''                      
            '    DTAX_SPRT,                  ' + //*[INT]         세공제부양가족          */  ntToStr(tsa_DTAX_SPRT) + '                    
            '    SPRT,                       ' + //*[INT]         부양가족                */  ntToStr(tsa_SPRT) + '                         
            '    ROLD_SPRT,                  ' + //*[INT]         경로부양                */  ntToStr(tsa_ROLD_SPRT) + '                    
            '    CRIPPLE,                    ' + //*[INT]         장애자                  */  ntToStr(tsa_CRIPPLE) + '                      
            '    F_HUSEH,                    ' + //*[CHAR]        여자세대주              */      ''' + tsa_F_HUSEH + '''                   
            '    NO_HOUSE,                   ' + //*[CHAR]        무주택                  */      ''' + tsa_NO_HOUSE + '''                  
            '    DINCM_D,                    ' + //*[CHAR]        맞벌이공제구분          */      ''' + tsa_DINCME_D + '''                  
            '    SPARE_1,                    ' + //*[FLOAT]       예비1                   */  ntToStr(tsa_SPARE_1) + '                      
            '    SPARE_2,                    ' + //*[FLOAT]       의료보험결정액          */  ntToStr(tsa_SPARE_2) + '                      
            '    DUTY_ALWCD,                 ' + //*[CHAR]        직책수당코드            */      ''' + tsa_DUTY_ALWCD + '''                
            '    TECH_ALWCD,                 ' + //*[CHAR]        기술수당코드            */      ''' + tsa_TECH_ALWCD + '''  
            '    JD_ALWCD,                   ' + //*[CHAR]        전담수당코드            */      ''' + tsa_JD_ALWCD + '''            
            '    MNTR_ALWCD,                 ' + //*[CHAR]        출납수당코드            */      ''' + tsa_MNTR_ALWCD + '''
            '    SPEC_ALWCD,                 ' + //*[CHAR]        별정수당코드            */      ''' + tsa_SPEC_ALWCD + '''                
            '    SP_C_ALWCD,                 ' + //*[CHAR]        별정직책수당코드        */      ''' + tsa_SP_C_ALWCD + '''                
            '    SP_P_ALWCD,                 ' + //*[CHAR]        별정업무보조수당코드    */      ''' + tsa_SP_P_ALWCD + '''                
            '    SP_E_ALWCD,                 ' + //*[CHAR]        별정전문직수당코드      */      ''' + tsa_SP_E_ALWCD + '''                
            '    AUDT_ALWCD,                 ' + //*[CHAR]        감사수당코드            */      ''' + tsa_AUDT_ALWCD + '''                
            '    SEC_ALWCD,                  ' + //*[CHAR]        비서수당코드            */      ''' + tsa_SEC_ALWCD + '''                 
            '    LDR_ALWCD,                  ' + //*[CHAR]        반장수당코드            */      ''' + tsa_LDR_ALWCD + '''                 
            '    FXMN_ALWCD,                 ' + //*[CHAR]        정액수당코드            */      ''' + tsa_FXMN_ALWCD + '''                
            '    DNGR_ALWCD,                 ' + //*[CHAR]        위험수당코드            */      ''' + tsa_DNGR_ALWCD + '''                
            '    DWOO_ALWCD,                 ' + //*[CHAR]        대우수당코드            */      ''' + tsa_DWOO_ALWCD + '''                
            '    PRMT_ALWCD,                 ' + //*[CHAR]        업무보조비코드          */      ''' + tsa_PRMT_ALWCD + '''                
            '    OTH1_ALWCD,                 ' + //*[CHAR]        기타수당코드1           */      ''' + tsa_OTH1_ALWCD + '''                
            '    OTH2_ALWCD,                 ' + //*[CHAR]        기타수당코드2           */      ''' + tsa_OTH2_ALWCD + '''                
            '    OTH3_ALWCD,                 ' + //*[CHAR]        기타수당코드3           */      ''' + tsa_OTH3_ALWCD + '''                
            '    OTH4_ALWCD,                 ' + //*[CHAR]        기타수당코드4           */      ''' + tsa_OTH4_ALWCD + '''                
            '    OTH5_ALWCD,                 ' + //*[CHAR]        기타수당코드5           */      ''' + tsa_OTH5_ALWCD + '''
            '    BBNS_ALW,                   ' + //*[CHAR]        상여수당책정액          */      ''' + tsa_OTH5_ALWCD + '''
            '    SDAY_ALWCD,                 ' + //*[CHAR]        기타수당코드5           */      ''' + tsa_OTH5_ALWCD + '''
            '    UNFEE_DEDCD,                ' + //*[CHAR]        노조회비코드            */      ''' + tsa_UNFEE_DEDCD + '''               
            '    DON_DEDCD,                  ' + //*[CHAR]        기숙사비코드            */      ''' + tsa_DON_DEDCD + '''                 
            '    LFUND_DEDCD,                ' + //*[CHAR]        장기발전기금코드        */      ''' + tsa_LFUND_DEDCD + '''               
            '    ASCN_DEDCD,                 ' + //*[CHAR]        협회비코드              */      ''' + tsa_ASCN_DEDCD + '''                
            '    HAMSU_DEDCD,                ' + //*[CHAR]        함수회비코드            */      ''' + tsa_HAMSU_DEDCD + '''               
            '    PARKI_DEDCD,                ' + //*[CHAR]        주차요금코드            */      ''' + tsa_PARKI_DEDCD + '''               
            '    BNKLN_DEDCD,                ' + //*[CHAR]        은행대출금코드          */      ''' + tsa_BNKLN_DEDCD + '''               
            '    TENI_DEDCD,                 ' + //*[CHAR]        테니스회비코드          */      ''' + tsa_TENI_DEDCD + '''                
            '    DOCT_DEDCD,                 ' + //*[CHAR]        의국회비코드            */      ''' + tsa_DOCT_DEDCD + '''                
            '    IMMI_DEDCD,                 ' + //*[CHAR]        내과,임상코드           */      ''' + tsa_IMMI_DEDCD + '''                
            '    OTH1_DEDCD,                 ' + //*[CHAR]        기타공제코드1           */      ''' + tsa_OTH1_DEDCD + '''                
            '    OTH2_DEDCD,                 ' + //*[CHAR]        기타공제코드2           */      ''' + tsa_OTH2_DEDCD + '''                
            '    OTH3_DEDCD,                 ' + //*[CHAR]        기타공제코드3           */      ''' + tsa_OTH3_DEDCD + '''                
            '    OTH4_DEDCD,                 ' + //*[CHAR]        기타공제코드4           */      ''' + tsa_OTH4_DEDCD + '''                
            '    OTH5_DEDCD,                 ' + //*[CHAR]        기타공제코드5           */      ''' + tsa_OTH5_DEDCD + '''
            '    MIDDLE_CLS,                 ' + //*[CHAR]        중학학자금구분          */      ''' + tsa_MIDDLE_CLS + '''                
            '    HIGH_CLS,                   ' + //*[CHAR]        고교학자금구분          */      ''' + tsa_HIGH_CLS + '''                  
            '    UNIV_FEE,                   ' + //*[FLOAT]       대학학자금              */  ntToStr(tsa_UNIV_FEE) + '                     
            '    WK_ABS_CLS,                 ' + //*[CHAR]        근태예비                */      ''' + tsa_WK_ABS_CLS + '''                
            '    WK_CUT_CLS,                 ' + //*[CHAR]        근태감봉구분            */      ''' + tsa_WK_CUT_CLS + '''                
            '    WK_CUT_FDT,                 ' + //*[CHAR]        근태감봉시작일자        */      ''' + tsa_WK_CUT_FDT + '''                
            '    WK_CUT_TDT,                 ' + //*[CHAR]        근태감봉종료일자        */      ''' + tsa_WK_CUT_TDT + '''                
            '    WK_SIC_CLS,                 ' + //*[CHAR]        근태병가구분            */      ''' + tsa_WK_SIC_CLS + '''                
            '    WK_SIC_FDT,                 ' + //*[CHAR]        근태병가시작일자        */      ''' + tsa_WK_SIC_FDT + '''                
            '    WK_SIC_TDT,                 ' + //*[CHAR]        근태병가종료일자        */      ''' + tsa_WK_SIC_TDT + '''                
            '    WK_SUS_CLS,                 ' + //*[CHAR]        근태휴직구분            */      ''' + tsa_WK_SUS_CLS + '''                
            '    WK_SUS_FDT,                 ' + //*[CHAR]        근태휴직시작일자        */      ''' + tsa_WK_SUS_FDT + '''
            '    WK_SUS_TDT,                 ' + //*[CHAR]        근태휴직종료일자        */      ''' + tsa_WK_SUS_TDT + '''                
            '    WK_EDU_CLS,                 ' + //*[CHAR]        근태연수구분            */      ''' + tsa_WK_EDU_CLS + '''                
            '    WK_EDU_FDT,                 ' + //*[CHAR]        근태연수시작일자        */      ''' + tsa_WK_EDU_FDT + '''                
            '    WK_EDU_TDT,                 ' + //*[CHAR]        근태연수종료일자        */      ''' + tsa_WK_EDU_TDT + '''                
            '    WK_PA_CLS,                  ' + //*[CHAR]        근태파견구분            */      ''' + tsa_WK_PA_CLS + '''                 
            '    WK_PA_FDT,                  ' + //*[CHAR]        근태파견시작일자        */      ''' + tsa_WK_PA_FDT + '''                 
            '    WK_PA_TDT,                  ' + //*[CHAR]        근태파견종료일자        */      ''' + tsa_WK_PA_TDT + '''                 
            '    PA_PL_CLS,                  ' + //*[CHAR]        파견지구분              */      ''' + tsa_PA_PL_CLS + '''                 
            '    WK_SSP_CLS,                 ' + //*[CHAR]        근태정직구분            */      ''' + tsa_WK_SSP_CLS + '''                
            '    WK_SSP_FDT,                 ' + //*[CHAR]        근태정직시작일자        */      ''' + tsa_WK_SSP_FDT + '''                
            '    WK_SSP_TDT,                 ' + //*[CHAR]        근태정직종료일자        */      ''' + tsa_WK_SSP_TDT + '''                
            '    WK_OTH1,                    ' + //*[CHAR]        근태기타근태코드1       */      ''' + tsa_WK_OTH1 + '''                   
            '    WK_OTH1_FDT,                ' + //*[CHAR]        근태기타1시작일자       */      ''' + tsa_WK_OTH1_FDT + '''               
            '    WK_OTH1_TDT,                ' + //*[CHAR]        근태기타1종료일자       */      ''' + tsa_WK_OTH1_TDT + '''               
            '    WK_OTH2,                    ' + //*[CHAR]        근태기타근태코드2       */      ''' + tsa_WK_OTH2 + '''                   
            '    WK_OTH3,                    ' + //*[CHAR]        근태기타근태코드3       */      ''' + tsa_WK_OTH3 + '''                   
            '    OT_HOL_WK,                  ' + //*[INT]         특근휴근일수            */  ntToStr(tsa_OT_HOL_WK) + '
            '    OT_HOL_TM,                  ' + //*[INT]         특근휴근시간            */  ntToStr(tsa_OT_HOL_TM) + '
            '    OT_OVR_TM,                  ' + //*[INT]         특근시간외근무시간      */  ntToStr(tsa_OT_OVR_TM) + '
            '    OT_NGT_TM,                  ' + //*[INT]         특근야간근무시간        */  ntToStr(tsa_OT_NGT_TM) + '
            '    OT_NORMAL,                  ' + //*[INT]         특근통상야근            */  ntToStr(tsa_OT_NORMAL) + '                    
            '    OT_PTM_WTM,                 ' + //*[INT]         특근시간제근무시간      */  ntToStr(tsa_OT_PTM_WTM) + '                   
            '    OT_PTM_OTM,                 ' + //*[INT]         특근시간제시간외시간    */  ntToStr(tsa_OT_PTM_OTM) + '                   
            '    OT_TM1,                     ' + //*[INT]         특근기타시간1           */  ntToStr(tsa_OT_TM1) + '                       
            '    OT_TM2,                     ' + //*[INT]         특근기타시간2           */  ntToStr(tsa_OT_TM2) + '                       
            '    OT_TM3,                     ' + //*[INT]         특근기타시간3           */  ntToStr(tsa_OT_TM3) + '                       
            '    OT_TM4,                     ' + //*[INT]         특근기타시간4           */  ntToStr(tsa_OT_TM4) + '                       
            '    ABS_DAYS,                   ' + //*[INT]         결근일수                */  ntToStr(tsa_ABS_DAYS) + '
            '    UNPAY_DAYS,                 ' + //*[INT]         무급휴가일수                */  ntToStr(tsa_ABS_DAYS) + '
            '    RETRO_DAYS,                 ' + //*[INT]         소급일수                */  ntToStr(tsa_ABS_DAYS) + '
            '    D_LAZY_DAYS,                 ' + //*[INT]         소급일수                */  ntToStr(tsa_ABS_DAYS) + '
            '    ABS_ALW,                    ' + //*[FLOAT]
            '    UNPAY_ALW,                  ' + //*[FLOAT]
            '    RETRO_ALW,                  ' + //*[FLOAT]
            '    D_LAZY_ALW,                  ' + //*[FLOAT]
            '    RCV_AMT,                    ' +
            '    PYMT_HUND,                  ' + //*[FLOAT]       본봉100%                */  ntToStr(tmo_PYMT_HUND) + '
            '    PYMT_BON,                   ' + //*[FLOAT]       본봉                    */  ntToStr(tmo_PYMT_BON) + '                     
            '    DUTY_ALW,                   ' + //*[FLOAT]       직책수당                */  ntToStr(tmo_DUTY_ALW) + '                     
            '    JOB_ALW,                    ' + //*[FLOAT]       직무수당                */  ntToStr(tmo_JOB_ALW) + '                      
            '    TRT_ALW,                    ' + //*[FLOAT]       진료수당                */  ntToStr(tmo_TRT_ALW) + '                      
            '    PRTRT_ALW,                  ' + //*[FLOAT]       지정진료수당            */  ntToStr(tmo_PRTRT_ALW) + '
            '    TECH_ALW,                   ' + //*[FLOAT]       기술수당                */  ntToStr(tmo_TECH_ALW) + '                     
            '    JD_ALW,                     ' + //*[FLOAT]       전담수당                */ /ntToStr(tmo_JD_ALW) + '         / 2008-01-14  // 20
            '    MNTR_ALW,                   ' + //*[FLOAT]       출납수당                */  ntToStr(tmo_MNTR_ALW) + '                     
            '    SPEC_ALW,                   ' + //*[FLOAT]       별정수당                */  ntToStr(tmo_SPEC_ALW) + '                     
            '    AUDT_ALW,                   ' + //*[FLOAT]       감사수당                */  ntToStr(tmo_AUDT_ALW) + '                     
            '    SEC_ALW,                    ' + //*[FLOAT]       비서수당                */  ntToStr(tmo_SEC_ALW) + '                      
            '    LDR_ALW,                    ' + //*[FLOAT]       반장수당                */  ntToStr(tmo_LDR_ALW) + '                      
            '    FXMN_ALW,                   ' + //*[FLOAT]       정액수당                */  ntToStr(tmo_FXMN_ALW) + '                     
            '    LTERM_ALW,                  ' + //*[FLOAT]       장기근속수당            */  ntToStr(tmo_LTERM_ALW) + '
            '    LVSPRT_ALW,                 ' + //*[FLOAT]       가계보조수당            */  ntToStr(tmo_LVSPRT_ALW) + '                   
            '    MEAL_SPRT_M,                ' + //*[FLOAT]       급식보조비              */  ntToStr(tmo_MEAL_SPRT_M) + '                  
            '    TRAF_SPRT_M,                ' + //*[FLOAT]       교통보조비              */  ntToStr(tmo_TRAF_SPRT_M) + '                  
            '    FAMLY_ALW,                  ' + //*[FLOAT]       가족수당                */  ntToStr(tmo_FAMLY_ALW) + '                    
            '    FAMLY_ALW_EM,               ' + //*[FLOAT]      2019.07.11 비과세가족수당 오성진쌤요청
            '    DNGR_ALW,                   ' + //*[FLOAT]       위험수당                */  ntToStr(tmo_DNGR_ALW) + '
            '    DWOO_ALW,                   ' + //*[FLOAT]       대우수당                */  ntToStr(tmo_DWOO_ALW) + '                     
            '    OTH1_ALW,                   ' + //*[FLOAT]       기타수당1               */  ntToStr(tmo_OTH1_ALW) + '
            '    OTH2_ALW,                   ' + //*[FLOAT]       기타수당2               */  ntToStr(tmo_OTH2_ALW) + '
            '    OTH3_ALW,                   ' + //*[FLOAT]       기타수당3               */  ntToStr(tmo_OTH3_ALW) + '                     
            '    OTH4_ALW,                   ' + //*[FLOAT]       기타수당4               */  ntToStr(tmo_OTH4_ALW) + '
            '    OTH5_ALW,                   ' + //*[FLOAT]       기타수당5               */  ntToStr(tmo_OTH5_ALW) + '
            '    BNS_ALW,                    ' + //*[FLOAT]       사여수당               */  ntToStr(tmo_OTH5_ALW) + '
            '    SDAY_ALW,                   ' + //*[FLOAT]       기타수당5               */  ntToStr(tmo_OTH5_ALW) + '
            '    OTHER_PY1,                  ' + //*[FLOAT]       기타지급1               */  ntToStr(tmo_OTHER_PY1) + '
            '    OTHER_PY2,                  ' + //*[FLOAT]       기타지급2               */  ntToStr(tmo_OTHER_PY2) + '
            '    OTHER_PY3,                  ' + //*[FLOAT]       기타지급2               */  ntToStr(tmo_OTHER_PY3) + '
            '    TEEN_FEE,                   ' + //*[FLOAT]       중고학자금              */  ntToStr(tmo_TEEN_FEE) + '                     
            '    UNIV_SPRT,                  ' + //*[FLOAT]       대학학비보조            */  ntToStr(tmo_UNIV_SPRT) + '
            '    PRMT_ALW,                   ' + //*[FLOAT]       업무보조비              */  ntToStr(tmo_PRMT_ALW) + '                     
            '    HOLI_ALW,                   ' + //*[FLOAT]       휴일근무수당            */  ntToStr(tmo_HOLI_ALW) + '                     
            '    OT_ALW,                     ' + //*[FLOAT]       시간외수당              */  ntToStr(tmo_OT_ALW) + '                       
            '    NGT_ALW,                    ' + //*[FLOAT]       야간근무수당            */  ntToStr(tmo_NGT_ALW) + '                      
            '    NNGT_ALW,                   ' + //*[FLOAT]       통상야근수당            */  ntToStr(tmo_NNGT_ALW) + '                     
            '    PTM_PTMPY,                  ' + //*[FLOAT]       시간제시간급            */  ntToStr(tmo_PTM_PTMPY) + '
            '    PTM_PMMPY,                  ' + //*[FLOAT]       시간제시간급            */  ntToStr(tmo_PTM_PTMPY) + '
            '    PTM_OTPY,                   ' + //*[FLOAT]       시간제ＯＴ수당          */  ntToStr(tmo_PTM_OTPY) + '
            '    BNS,                        ' + //*[FLOAT]       상여금                  */  ntToStr(tmo_BNS) + '                          
            '    SPC_BNS,                    ' + //*[FLOAT]       특별상여금              */  ntToStr(tmo_SPC_BNS) + '                      
            '    PTRAIN_MN,                  ' + //*[FLOAT]       체력단련비              */  ntToStr(tmo_PTRAIN_MN) + '                    
            '    ATT_ALW,                    ' + //*[FLOAT]       정근수당                */  ntToStr(tmo_ATT_ALW) + '                      
            '    INCNTIV,                    ' + //*[FLOAT]       성과급                  */  ntToStr(tmo_INCNTIV) + '                      
            '    NOREST_ALW,                 ' + //*[FLOAT]       연월차수당              */  ntToStr(tmo_NOREST_ALW) + '
            '    WFARE_ALW,                  ' + //*[FLOAT]       선택적복지수당          */  ntToStr(tmo_WARE_ALW) + '
            '    PY_GATAX,                   ' + //*[FLOAT]       급여갑근세              */  ntToStr(tmo_PY_GATAX) + '
            '    PY_TAX_D,                   ' + //*[FLOAT]       급여세액공제            */  ntToStr(tmo_PY_TAX_D) + '                     
            '    PY_FUND_MN,                 ' + //*[FLOAT]       급여기금출연금          */  ntToStr(tmo_PY_FUND_MN) + '                   
            '    PY_GATAX_C,                 ' + //*[FLOAT]       갑근세징수액            */  ntToStr(tmo_PY_GATAX_C) + '                   
            '    PY_RES_TAX,                 ' + //*[FLOAT]       급여주민세              */  ntToStr(tmo_PY_RES_TAX) + '                   
            '    BNS_GATAX,                  ' + //*[FLOAT]       상여갑근세              */  ntToStr(tmo_BNS_GATAX) + '                    
            '    BNS_TAX_D,                  ' + //*[FLOAT]       상여세액공제            */  ntToStr(tmo_BNS_TAX_D) + '                    
            '    BNS_FUND_MN,                ' + //*[FLOAT]       상여기금출연            */  ntToStr(tmo_BNS_FUND_MN) + '                  
            '    BNS_GATAX_C,                ' + //*[FLOAT]       상여갑근세징수          */  ntToStr(tmo_BNS_GATAX_C) + '    
            '    BNS_RES_TAX,                ' + //*[FLOAT]       상여주민세              */  ntToStr(tmo_BNS_RES_TAX) + '                
            '    JAEH_SVG,                   ' + //*[FLOAT]       재형저축                */  ntToStr(tmo_JAEH_SVG) + '                   
            '    WKER_SVG,                   ' + //*[FLOAT]       근로자장기저축          */  ntToStr(tmo_WKER_SVG) + '       
            '    RURAL_TAX,                  ' + //*[FLOAT]       농어촌특별세            */  ntToStr(tmo_RURAL_TAX) + '                    
            '    EXEMPT,                     ' + //*[FLOAT]       비과세                  */  ntToStr(tmo_EXEMPT) + '    
            '    TEACH_MN,                   ' + //*[FLOAT]       교원공제금              */  ntToStr(tmo_TEACH_MN) + '
            '    TEACH_LND,                  ' + //*[FLOAT]       교원공제대출            */  ntToStr(tmo_TEACH_LND) + '
            '    NPEN_MONY,                  ' + //*[FLOAT]       국민연금                */  ntToStr(tmo_NPEN_MONY) + '                    
            '    CAREINS_MN,                 ' + //*[FLOAT]       의료보험료              */  ntToStr(tmo_CAREINS_MN) + '                   
            '    VILBNK_RPY,                 ' + //*[FLOAT]       마을금고상환            */  ntToStr(tmo_VILBNK_RPY) + '                   
            '    UNFEE_DED,                  ' + //*[FLOAT]       노조회비                */  ntToStr(tmo_UNFEE_DED) + '                    
            '    DON_DED,                    ' + //*[FLOAT]       기숙사비                */  ntToStr(tmo_DON_DED) + '                      
            '    LFUND_DED,                  ' + //*[FLOAT]       장기발전기금            */  ntToStr(tmo_LFUND_DED) + '                    
            '    ASCN_DED,                   ' + //*[FLOAT]       간호협회비              */  ntToStr(tmo_ASCN_DED) + '                     
            '    HAMSU_DED,                  ' + //*[FLOAT]       함수회비                */  ntToStr(tmo_HAMSU_DED) + '                    
            '    PARKI_DED,                  ' + //*[FLOAT]       주차요금                */  ntToStr(tmo_PARKI_DED) + '                    
            '    BNKLN_DED,                  ' + //*[FLOAT]       은행대출상환            */  ntToStr(tmo_BNKLN_DED) + '                    
            '    DONAT_MONY,                 ' + //*[FLOAT]       기부금                  */  ntToStr(tmo_DONAT_MONY) + '                   
            '    OTH_TENNIS,                 ' + //*[FLOAT]       기타테니스              */  ntToStr(tmo_OTH_TENNIS) + '                   
            '    OTH_DR,                     ' + //*[FLOAT]       기타의국                */  ntToStr(tmo_OTH_DR) + '                       
            '    OTH_INLAB,                  ' + //*[FLOAT]       기타내과임상            */  ntToStr(tmo_OTH_INLAB) + '                    
            '    OTH_D_MN1,                  ' + //*[FLOAT]       기타공제금액1           */  ntToStr(tmo_OTH_D_MN1) + '                    
            '    OTH_D_MN2,                  ' + //*[FLOAT]       기타공제금액2           */  ntToStr(tmo_OTH_D_MN2) + '
            '    OTH_WFARE,                  ' + //*[FLOAT]       선택적복지초과금        */  ntToStr(tmo_OTH_WFARE) + '
            '    DEPOSIT,                    ' + //*[FLOAT]       정산예치금              */  ntToStr(tmo_DEPOSIT) + '
            '    BOOK_MAGA,                  ' + //*[FLOAT]       도서잡지대              */  ntToStr(tmo_BOOK_MAGA) + '                    
            '    EMP_INS,                    ' + //*[FLOAT]       고용보험                */  ntToStr(tmo_EMP_INS) + '
            '    INDI_INS,                   ' + //*[FLOAT]       산재보험                */  ntToStr(tmo_INDI_INS) + '                     
            '    D_MONY_SUM,                 ' + //*[FLOAT]       공제액계                */  ntToStr(tmo_D_MONY_SUM) + '
            '    PY_T_SUM,                   ' + //*[FLOAT]       급여총액                */  ntToStr(tmo_PY_T_SUM) + '
            '    NETINCOM,                   ' + //*[FLOAT]       실수령액                */  ntToStr(tmo_NETINCOM) + '                     
            '    CREDIT_FS,                  ' + //*[FLOAT]       채권가압류              */  ntToStr(tmo_CREDIT_FS) + '                    
            '    ONWTCH_MN,                  ' + //*[FLOAT]       당직비                  */  ntToStr(tmo_ONWTCH_MN) + '                    
            '    TVAC_BON,                   ' + //*[FLOAT]       명절휴가비              */  ntToStr(tmo_TVAC_BON) + '                     
            '    STVAC_BON,                  ' + //*[FLOAT]       여름휴가비              */  ntToStr(tmo_STVAC_BON) + '      
            '    RSRCH_ALW,                  ' + //*[FLOAT]       연구보조비              */  ntToStr(tmo_RSRCH_ALW) + '                    
            '    NT_TEACH_S,                 ' + //*[FLOAT]       국고교원보조            */  ntToStr(tmo_NT_TEACH_S) + '                   
            '    FX_EDU_S,                   ' + //*[FLOAT]       정액교육지원비          */  ntToStr(tmo_FX_EDU_S) + '                     
            '    TEXT_RSRCH,                 ' + //*[FLOAT]       교재연구비              */  ntToStr(tmo_TEXT_RSRCH) + '                   
            '    PROF_RSRCH,                 ' + //*[FLOAT]       교수직연구비            */  ntToStr(tmo_PROF_RSRCH) + '                   
            '    PROF_DENBN,                 ' + //*[FLOAT]       교수직치과성과급        */  ntToStr(tmo_PROF_DENBN) + '                   
            '    TVAC_WKALW,                 ' + //*[FLOAT]       명절근무수당            */  ntToStr(tmo_TVAC_WKALW) + '                   
            '    SP_C_ALW,                   ' + //*[FLOAT]       별정직책수당            */  ntToStr(tmo_SP_C_ALW) + '                     
            '    SP_P_ALW,                   ' + //*[FLOAT]       별정업무보조수당        */  ntToStr(tmo_SP_P_ALW) + '                     
            '    SP_E_ALW,                   ' + //*[FLOAT]       별정전문직수당          */  ntToStr(tmo_SP_E_ALW) + '                     
            '    NORMAL_SAL,                 ' + //*[FLOAT]       통상임금                */  ntToStr(tmo_NORMAL_SAL) + '                   
            '    CAREINS_NO,                 ' + //*[CHAR]        의료보험증번호          */      ''' + tsa_CAREINS_NO + '''                
            '    NPEN_GRCD,                  ' + //*[CHAR]        국민연금등급코드        */      ''' + tsa_NPEN_GRCD + '''                 
            '    NPEN_DCSN,                  ' + //*[FLOAT]       국민연금결정액          */  ntToStr(tsa_NPEN_DCSN) + '                    
            '    TEACH_NUM,                  ' + //*[INT]         교원공제구좌수          */  ntToStr(tsa_TEACH_NUM) + '                 
            '    PY_BNK_CD1,                 ' + //*[CHAR]        지급은행코드1           */      ''' + tsa_PY_BNK_CD1 + '''             
            '    PY_BOOK_1,                  ' + //*[CHAR]        급여이체통장번호1       */      ''' + tsa_PY_BOOK_1 + '''   
            '    PY_BNK_CD2,                 ' + //*[CHAR]        지급은행코드2           */      ''' + tsa_PY_BNK_CD2 + '''  
            '    PY_BOOK_2,                  ' + //*[CHAR]        급여이체통장번호2       */      ''' + tsa_PY_BOOK_2 + '''              
            '    TRA_SPRT_ALW,               ' +                                              //ntToStr(tmo_TRA_SPRT_ALW) + '
            '    COO_TRT_ALW,                ' +                                              //ntToStr(tmo_COO_TRT_ALW) + '
            '    UNFEE_MN,                   ' +                                              //ntToStr(tmo_UNFEE_MN) + '
            '    B_RATE,                     ' + //*[FLOAT]       상여지급율              */  loatToStr(tmo_B_RATE) + '
            '    HEALTH_ALW,                 ' + //*[FLOAT]       상여지급율              */  ntToStr(tmo_HEALTH_ALW) + '                   
            '    EMP_CALC,                   ' + //*[FLOAT]       장치비과세              */  ntToStr(tmo_EMP_CALC) + '
            '    EDIT_DT,                    ' + //*[CHAR]        수정일                  */    CONVERT(CHAR(8),GETDATE(),112)
            '    EDIT_ID                     ' + //*[CHAR]        수정자                  */      ''' + ID_WK + '''
            ')                               ' +
            'VALUES                          ' +
            '(                               ' +
            '    ''' + PAY_DT + '''          ,   ' + //*P  급여 지급 년월일           */
            '    ''' + PAY_CD + '''          ,   ' + //*P  급/상여 구분               */
            '    ''1''                       ,   ' + //*P     급여 지급 병원          */
            '    ''' + tsa_ID + '''          ,   ' + //*P     개인번호                */
            '    ''N''                       ,   ' + //*      마감여부                */
            '    ''' + tsa_JOBTYPE_CD + '''  ,   ' + //*      직종코드                */
            '    ''' + tsa_NM + '''          ,   ' + //*      성명                    */
            '    ''' + tsa_SSN + '''         ,   ' + //*      주민등록번호            */
            '    ''' + tsa_JOBTYPE1_CD + ''' ,   ' + //*      직종구분                */
            '    ''' + tsa_POSRK_CD + '''    ,   ' + //*      직급코드                */
            '    ''' + tsa_NEW_PYSTEP + '''  ,   ' + //*      최신호봉                */
            '    ''' + tsa_OLD_PYSTEP + '''  ,   ' + //*      구호봉                  */
            '    ''' + tsa_CU_DUTY_CD + '''  ,   ' + //*      현재직책코드            */
            '    ''' + tsa_COST_UNT_CD + ''' ,   ' + //*      책임회계단위코드        */
            '    ''' + tsa_PYSTEP_DT + '''   ,   ' + //*      현호봉승급기준일자      */
            '    ''' + tsa_IN_HOSPI_DT + ''' ,   ' + //*      입사일자                */
            '    ''' + tsa_ENTR_CLS_CD + ''' ,   ' + //*      발령구분코드            */
            '    ''' + tsa_OLD_ID + '''      ,   ' + //*      이전개인번호            */
            '    ''' + tsa_RINSU_CP + '''    ,   ' + //*      단체퇴직보험가입회사    */
            '    ''' + tsa_RINSU_NO + '''    ,   ' + //*      단체퇴직보험가입번호    */
            '    ''' + tsa_RET_PEN_CP + '''  ,   ' + //*      퇴직연금가입회사        */
            '    ''' + tsa_RET_PEN_NO + '''  ,   ' + //*      퇴직연금가입번호        */
            '    ''' + tsa_PYBON_CLS + '''   ,   ' + //*      급상여처리구분          */
            '    ''' + tsa_OTH_CLS + '''     ,   ' + //*      기타처리구분            */
//            '    ''' + tsa_SPSE + '''        ,   ' + //*      배우자                  */
            '    ''' + tmo_SPSE + '''        ,   ' + //*      배우자                  */
            IntToStr(tsa_DTAX_SPRT) + '      ,   ' + //*      세공제부양가족          */
//            IntToStr(tsa_SPRT) + '           ,   ' + //*      부양가족                */
            IntToStr(tsa_SPRT) + '           ,   ' + //*      부양가족                */
            IntToStr(tsa_ROLD_SPRT) + '      ,   ' + //*      경로부양                */
            IntToStr(tsa_CRIPPLE) + '        ,   ' + //*      장애자                  */
            '    ''' + tsa_F_HUSEH + '''     ,   ' + //*      여자세대주              */
            '    ''' + tsa_NO_HOUSE + '''    ,   ' + //*      무주택                  */
            '    ''' + tsa_DINCME_D + '''    ,   ' + //*      맞벌이공제구분          */
            IntToStr(tsa_SPARE_1) + '        ,   ' + //*      예비1                   */
            IntToStr(tsa_SPARE_2) + '        ,   ' + //*      의료보험결정액                   */
            '    ''' + tsa_DUTY_ALWCD + '''  ,   ' + //*      직책수당코드            */
            '    ''' + tsa_TECH_ALWCD + '''  ,   ' + //*      기술수당코드            */
            '    ''' + tsa_JD_ALWCD + '''    ,   ' + //*      전담수당코드            */ // 2008-01-14
            '    ''' + tsa_MNTR_ALWCD + '''  ,   ' + //*      출납수당코드            */
            '    ''' + tsa_SPEC_ALWCD + '''  ,   ' + //*      별정수당코드            */
            '    ''' + tsa_SP_C_ALWCD + '''  ,   ' + //*      별정직책수당코드        */
            '    ''' + tsa_SP_P_ALWCD + '''  ,   ' + //*      별정업무보조수당코드    */
            '    ''' + tsa_SP_E_ALWCD + '''  ,   ' + //*      별정전문직수당코드      */
            '    ''' + tsa_AUDT_ALWCD + '''  ,   ' + //*      감사수당코드            */
            '    ''' + tsa_SEC_ALWCD + '''   ,   ' + //*      비서수당코드            */
            '    ''' + tsa_LDR_ALWCD + '''   ,   ' + //*      반장수당코드            */
            '    ''' + tsa_FXMN_ALWCD + '''  ,   ' + //*      정액수당코드            */
            '    ''' + tsa_DNGR_ALWCD + '''  ,   ' + //*      위험수당코드            */
            '    ''' + tsa_DWOO_ALWCD + '''  ,   ' + //*      대우수당코드            */
            '    ''' + tsa_PRMT_ALWCD + '''  ,   ' + //*      업무보조비코드          */
            '    ''' + tsa_OTH1_ALWCD + '''  ,   ' + //*      기타수당코드1           */
            '    ''' + tsa_OTH2_ALWCD + '''  ,   ' + //*      기타수당코드2           */
            '    ''' + tsa_OTH3_ALWCD + '''  ,   ' + //*      기타수당코드3           */
            '    ''' + tsa_OTH4_ALWCD + '''  ,   ' + //*      기타수당코드4           */
            '    ''' + tsa_OTH5_ALWCD + '''  ,   ' + //*      기타수당코드5           */
            '    '+ IntToStr(tsa_BBNS_ALW)+' ,   ' + //*      상여수당책정액          */
            '    ''' + tsa_SDAY_ALWCD + '''  ,   ' + //*      기타수당코드5           */
            '    ''' + tsa_UNFEE_DEDCD + ''' ,   ' + //*      노조회비코드            */
            '    ''' + tsa_DON_DEDCD + '''   ,   ' + //*      기숙사비코드            */
            '    ''' + tsa_LFUND_DEDCD + ''' ,   ' + //*      장기발전기금코드        */
            '    ''' + tsa_ASCN_DEDCD + '''  ,   ' + //*      협회비코드              */
            '    ''' + tsa_HAMSU_DEDCD + ''' ,   ' + //*      함수회비코드            */
            '    ''' + tsa_PARKI_DEDCD + ''' ,   ' + //*      주차요금코드            */
            '    ''' + tsa_BNKLN_DEDCD + ''' ,   ' + //*      은행대출금코드          */
            '    ''' + tsa_TENI_DEDCD + '''  ,   ' + //*      테니스회비코드          */
            '    ''' + tsa_DOCT_DEDCD + '''  ,   ' + //*      의국회비코드            */
            '    ''' + tsa_IMMI_DEDCD + '''  ,   ' + //*      내과임상공제코드        */
            '    ''' + tsa_OTH1_DEDCD + '''  ,   ' + //*      기타공제코드1           */
            '    ''' + tsa_OTH2_DEDCD + '''  ,   ' + //*      기타공제코드2           */
            '    ''' + tsa_OTH3_DEDCD + '''  ,   ' + //*      기타공제코드3           */
            '    ''' + tsa_OTH4_DEDCD + '''  ,   ' + //*      기타공제코드4           */
            '    ''' + tsa_OTH5_DEDCD + '''  ,   ' + //*      기타공제코드5           */
            '    ''' + tsa_MIDDLE_CLS + '''  ,   ' + //*      중학학자금구분          */
            '    ''' + tsa_HIGH_CLS + '''    ,   ' + //*      고교학자금구분          */
            IntToStr(tsa_UNIV_FEE) + '       ,   ' + //*      대학학자금              */
            '    ''' + tsa_WK_ABS_CLS + '''  ,   ' + //*      근태예비                */
            '    ''' + tsa_WK_CUT_CLS + '''  ,   ' + //*      근태감봉구분            */
            '    ''' + tsa_WK_CUT_FDT + '''  ,   ' + //*      근태감봉시작일자        */
            '    ''' + tsa_WK_CUT_TDT + '''  ,   ' + //*      근태감봉종료일자        */
            '    ''' + tsa_WK_SIC_CLS + '''  ,   ' + //*      근태병가구분            */
            '    ''' + tsa_WK_SIC_FDT + '''  ,   ' + //*      근태병가시작일자        */
            '    ''' + tsa_WK_SIC_TDT + '''  ,   ' + //*      근태병가종료일자        */
            '    ''' + tsa_WK_SUS_CLS + '''  ,   ' + //*      근태휴직구분            */
            '    ''' + tsa_WK_SUS_FDT + '''  ,   ' + //*      근태휴직시작일자        */
            '    ''' + tsa_WK_SUS_TDT + '''  ,   ' + //*      근태휴직종료일자        */
            '    ''' + tsa_WK_EDU_CLS + '''  ,   ' + //*      근태연수구분            */
            '    ''' + tsa_WK_EDU_FDT + '''  ,   ' + //*      근태연수시작일자        */
            '    ''' + tsa_WK_EDU_TDT + '''  ,   ' + //*      근태연수종료일자        */
            '    ''' + tsa_WK_PA_CLS + '''   ,   ' + //*      근태파견구분            */
            '    ''' + tsa_WK_PA_FDT + '''   ,   ' + //*      근태파견시작일자        */
            '    ''' + tsa_WK_PA_TDT + '''   ,   ' + //*      근태파견종료일자        */
            '    ''' + tsa_PA_PL_CLS + '''   ,   ' + //*      파견지구분              */
            '    ''' + tsa_WK_SSP_CLS + '''  ,   ' + //*      근태정직구분            */
            '    ''' + tsa_WK_SSP_FDT + '''  ,   ' + //*      근태정직시작일자        */
            '    ''' + tsa_WK_SSP_TDT + '''  ,   ' + //*      근태정직종료일자        */
            '    ''' + tsa_WK_OTH1 + '''     ,   ' + //*      근태기타근태코드1       */
            '    ''' + tsa_WK_OTH1_FDT + ''' ,   ' + //*      근태기타1시작일자       */
            '    ''' + tsa_WK_OTH1_TDT + ''' ,   ' + //*      근태기타1종료일자       */
            '    ''' + tsa_WK_OTH2 + '''     ,   ' + //*      근태기타근태코드2       */
            '    ''' + tsa_WK_OTH3 + '''     ,   ' + //*      근태기타근태코드3       */
            IntToStr(tsa_OT_HOL_WK) + '      ,   ' + //*      특근휴근일수            */
            IntToStr(tsa_OT_HOL_TM) + '      ,   ' + //*      특근휴근근무시간            */
            IntToStr(tsa_OT_OVR_TM) + '      ,   ' + //*      특근시간외근무시간      */
            IntToStr(tsa_OT_NGT_TM) + '      ,   ' + //*      특근야간근무시간        */
            IntToStr(tsa_OT_NORMAL) + '      ,   ' + //*      특근통상야근            */
            FloatToStr(tsa_OT_PTM_WTM) + '     ,   ' + //*      특근시간제근무시간      */
            IntToStr(tsa_OT_PTM_OTM) + '     ,   ' + //*      특근시간제시간외시간    */
            IntToStr(tsa_OT_TM1) + '         ,   ' + //*      특근명절근무시간        */
            IntToStr(tsa_OT_TM2) + '         ,   ' + //*      특근시간제주휴일시간    */
            IntToStr(tsa_OT_TM3) + '         ,   ' + //*      특근기타시간3           */
            IntToStr(tsa_OT_TM4) + '         ,   ' + //*      특근기타시간4           */
            IntToStr(tmo_ABS_DAYS) + '       ,   ' + //*      결근일수                */
            IntToStr(tmo_UNPAY_DAYS) + '     ,   ' + //*      무급휴가일수                */
            IntToStr(tmo_RETRO_DAYS) + '     ,   ' + //*      소급일수                */
            IntToStr(tmo_D_LAZY_DAYS) + '     ,   ' + //*      소급일수                */
            IntToStr(tmo_ABS_ALW)   + '      ,   ' +
            IntToStr(tmo_UNPAY_ALW) + '      ,   ' +
            IntToStr(tmo_RETRO_ALW) + '      ,   ' +
            IntToStr(tmo_D_LAZY_ALW) + '      ,   ' +
            IntToStr(tmo_RCV_AMT)   + '      ,   ' +
            IntToStr(tmo_PYMT_HUND) + '      ,   ' + //*      본봉100%                */
            IntToStr(tmo_PYMT_BON) + '       ,   ' + //*      본봉                    */
            IntToStr(tmo_DUTY_ALW) + '       ,   ' + //*      직책수당                */
            IntToStr(tmo_JOB_ALW) + '        ,   ' + //*      직무수당                */
            IntToStr(tmo_TRT_ALW) + '        ,   ' + //*      진료수당                */
            IntToStr(tmo_PRTRT_ALW) + '      ,   ' + //*      지정진료수당            */
            IntToStr(tmo_TECH_ALW) + '       ,   ' + //*      기술수당                */
            IntToStr(tmo_JD_ALW) + '         ,   ' + //*      전담수당                */ // 2008-01-14
            IntToStr(tmo_MNTR_ALW) + '       ,   ' + //*      출납수당                */
            IntToStr(tmo_SPEC_ALW) + '       ,   ' + //*      별정수당                */
            IntToStr(tmo_AUDT_ALW) + '       ,   ' + //*      감사수당                */
            IntToStr(tmo_SEC_ALW) + '        ,   ' + //*      비서수당                */
            IntToStr(tmo_LDR_ALW) + '        ,   ' + //*      반장수당                */
            IntToStr(tmo_FXMN_ALW) + '       ,   ' + //*      정액수당                */
            IntToStr(tmo_LTERM_ALW) + '      ,   ' + //*      장기근속수당            */
            IntToStr(tmo_LVSPRT_ALW) + '     ,   ' + //*      가계보조수당            */
            IntToStr(tmo_MEAL_SPRT_M) + '    ,   ' + //*      급식보조비              */
            IntToStr(tmo_TRAF_SPRT_M) + '    ,   ' + //*      교통보조비              */
            IntToStr(tmo_FAMLY_ALW) + '      ,   ' + //*      가족수당                */
            IntToStr(tmo_FAMLY_ALW_EM) + '   ,   ' + //*      비과세가족수당 2019.07.11*/
            IntToStr(tmo_DNGR_ALW) + '       ,   ' + //*      위험수당                */
            IntToStr(tmo_DWOO_ALW) + '       ,   ' + //*      대우수당                */
            IntToStr(tmo_OTH1_ALW) + '       ,   ' + //*      기타수당1               */
            IntToStr(tmo_OTH2_ALW) + '       ,   ' + //*      기타수당2               */
            IntToStr(tmo_OTH3_ALW) + '       ,   ' + //*      기타수당3               */
            IntToStr(tmo_OTH4_ALW) + '       ,   ' + //*      기타수당4               */
            IntToStr(tmo_OTH5_ALW) + '       ,   ' + //*      기타수당5               */
            IntToStr(tmo_BNS_ALW)  + '       ,   ' + //*      상여수당                */
            IntToStr(tmo_SDAY_ALW) + '       ,   ' + //*      기타수당5               */
            IntToStr(tmo_OTHER_PY1) + '      ,   ' + //*      기타지급1               */
            IntToStr(tmo_OTHER_PY2) + '      ,   ' + //*      기타지급2               */
            IntToStr(tmo_OTHER_PY3) + '      ,   ' + //*      기타지급2               */
            IntToStr(tmo_TEEN_FEE) + '       ,   ' + //*      중고학자금              */
            IntToStr(tmo_UNIV_SPRT) + '      ,   ' + //*      대학학비보조            */
            IntToStr(tmo_PRMT_ALW) + '       ,   ' + //*      업무보조비              */
            IntToStr(tmo_HOLI_ALW) + '       ,   ' + //*      휴일근무수당            */
            IntToStr(tmo_OT_ALW) + '         ,   ' + //*      시간외수당              */
            IntToStr(tmo_NGT_ALW) + '        ,   ' + //*      야간근무수당            */
            IntToStr(tmo_NNGT_ALW) + '       ,   ' + //*      통상야근수당            */
            IntToStr(tmo_PTM_PTMPY) + '      ,   ' + //*      시간제시간급            */
            IntToStr(tmo_PTM_PMMPY) + '      ,   ' + //*      시간제시간급            */
            IntToStr(tmo_PTM_OTPY) + '       ,   ' + //*      시간제ＯＴ수당          */
            IntToStr(tmo_BNS) + '            ,   ' + //*      상여금                  */
            IntToStr(tmo_SPC_BNS) + '        ,   ' + //*      특별상여금              */
            IntToStr(tmo_PTRAIN_MN) + '      ,   ' + //*      체력단련비              */
            IntToStr(tmo_ATT_ALW) + '        ,   ' + //*      정근수당                */
            IntToStr(tmo_INCNTIV) + '        ,   ' + //*      성과급                  */
            IntToStr(tmo_NOREST_ALW) + '     ,   ' + //*      연월차수당              */
            IntToStr(tmo_WFARE_ALW) + '      ,   ' + //*      선택적복지수당          */
            IntToStr(tmo_PY_GATAX) + '       ,   ' + //*      급여갑근세              */
            IntToStr(tmo_PY_TAX_D) + '       ,   ' + //*      급여세액공제            */
            IntToStr(tmo_PY_FUND_MN) + '     ,   ' + //*      급여기금출연금          */
            IntToStr(tmo_PY_GATAX_C) + '     ,   ' + //*      갑근세징수액            */
            IntToStr(tmo_PY_RES_TAX) + '     ,   ' + //*      급여주민세              */
            IntToStr(tmo_BNS_GATAX) + '      ,   ' + //*      상여갑근세              */
            IntToStr(tmo_BNS_TAX_D) + '      ,   ' + //*      상여세액공제            */
            IntToStr(tmo_BNS_FUND_MN) + '    ,   ' + //*      상여기금출연            */
            IntToStr(tmo_BNS_GATAX_C) + '    ,   ' + //*      상여갑근세징수          */
            IntToStr(tmo_BNS_RES_TAX) + '    ,   ' + //*      상여주민세              */
            IntToStr(tmo_JAEH_SVG) + '       ,   ' + //*      재형저축                */
            IntToStr(tmo_WKER_SVG) + '       ,   ' + //*      근로자장기저축          */
            IntToStr(tmo_RURAL_TAX) + '      ,   ' + //*      농어촌특별세            */
            IntToStr(tmo_EXEMPT) + '         ,   ' + //*      비과세                  */
            IntToStr(tmo_TEACH_MN) + '       ,   ' + //*      교원공제금              */
            IntToStr(tmo_TEACH_LND) + '      ,   ' + //*      교원공제대출            */
            IntToStr(tmo_NPEN_MONY) + '      ,   ' + //*      국민연금                */
            IntToStr(tmo_CAREINS_MN) + '     ,   ' + //*      의료보험료              */
            IntToStr(tmo_VILBNK_RPY) + '     ,   ' + //*      마을금고상환            */
            IntToStr(tmo_UNFEE_DED) + '      ,   ' + //*      노조회비                */
            IntToStr(tmo_DON_DED) + '        ,   ' + //*      기숙사비                */
            IntToStr(tmo_LFUND_DED) + '      ,   ' + //*      장기발전기금            */
            IntToStr(tmo_ASCN_DED) + '       ,   ' + //*      간호협회비              */
            IntToStr(tmo_HAMSU_DED) + '      ,   ' + //*      함수회비                */
            IntToStr(tmo_PARKI_DED) + '      ,   ' + //*      주차요금                */
            IntToStr(tmo_BNKLN_DED) + '      ,   ' + //*      은행대출상환            */
            IntToStr(tmo_DONAT_MONY) + '     ,   ' + //*      기부금                  */
            IntToStr(tmo_OTH_TENNIS) + '     ,   ' + //*      기타테니스              */
            IntToStr(tmo_OTH_DR) + '         ,   ' + //*      기타의국                */
            IntToStr(tmo_OTH_INLAB) + '      ,   ' + //*      기타내과임상            */
            IntToStr(tmo_OTH_D_MN1) + '      ,   ' + //*      기타공제금액1           */
            IntToStr(tmo_OTH_D_MN2) + '      ,   ' + //*      기타공제금액2           */
            IntToStr(tmo_OTH_WFARE) + '      ,   ' + //*      기타공제금액2           */
            IntToStr(tmo_DEPOSIT) + '        ,   ' + //*      정산예치금              */
            IntToStr(tmo_BOOK_MAGA) + '      ,   ' + //*      도서잡지대              */
            IntToStr(tmo_EMP_INS) + '        ,   ' + //*      고용보험                */
            IntToStr(tmo_INDI_INS) + '       ,   ' + //*      산재보험                */
            IntToStr(tmo_D_MONY_SUM) + '     ,   ' + //*      공제액계                */
            IntToStr(tmo_PY_T_SUM) + '       ,   ' + //*      급여총액                */
            IntToStr(tmo_NETINCOM) + '       ,   ' + //*      실수령액                */
            IntToStr(tmo_CREDIT_FS) + '      ,   ' + //*      채권가압류              */
            IntToStr(tmo_ONWTCH_MN) + '      ,   ' + //*      당직비                  */
            IntToStr(tmo_TVAC_BON) + '       ,   ' + //*      명절휴가비              */
            IntToStr(tmo_STVAC_BON) + '      ,   ' + //*      여름휴가비              */
            IntToStr(tmo_RSRCH_ALW) + '      ,   ' + //*      연구보조비              */
            IntToStr(tmo_NT_TEACH_S) + '     ,   ' + //*      국고교원보조            */
            IntToStr(tmo_FX_EDU_S) + '       ,   ' + //*      정액교육지원비          */
            IntToStr(tmo_TEXT_RSRCH) + '     ,   ' + //*      교재연구비              */
            IntToStr(tmo_PROF_RSRCH) + '     ,   ' + //*      교수직연구비            */
            IntToStr(tmo_PROF_DENBN) + '     ,   ' + //*      교수직치과성과급        */
            IntToStr(tmo_TVAC_WKALW) + '     ,   ' + //*      명절근무수당            */
            IntToStr(tmo_SP_C_ALW) + '       ,   ' + //*      별정직책수당            */
            IntToStr(tmo_SP_P_ALW) + '       ,   ' + //*      별정업무보조수당        */
            IntToStr(tmo_SP_E_ALW) + '       ,   ' + //*      별정전문직수당          */
            IntToStr(tmo_NORMAL_SAL) + '     ,   ' + //*      통상임금                */
            '    ''' + tsa_CAREINS_NO + '''  ,   ' + //*      의료보험증번호          */
            '    ''' + tsa_NPEN_GRCD + '''   ,   ' + //*      국민연금등급코드        */
            IntToStr(tsa_NPEN_DCSN) + '      ,   ' + //*      국민연금결정액          */
            IntToStr(tsa_TEACH_NUM) + '      ,   ' + //*      교원공제구좌수          */
            '    ''' + tsa_PY_BNK_CD1 + '''  ,   ' + //*      지급은행코드1           */
            '    ''' + tsa_PY_BOOK_1 + '''   ,   ' + //*      급여이체통장번호1       */
            '    ''' + tsa_PY_BNK_CD2 + '''  ,   ' + //*      지급은행코드2           */
            '    ''' + tsa_PY_BOOK_2 + '''   ,   ' + //*      급여이체통장번호2       */
            IntToStr(tmo_TRA_SPRT_ALW) + '   ,   ' +
            IntToStr(tmo_COO_TRT_ALW) + '    ,   ' +
            IntToStr(tmo_UNFEE_MN) + '       ,   ' +
            FloatToStr(tmo_B_RATE) + '       ,   ' + //*      상여지급율              */
            IntToStr(tmo_HEALTH_ALW) + '     ,   ' +
            IntToStr(tmo_EMP_CALC) + '       ,   ' +
            '  CONVERT(CHAR(8),GETDATE(),112),   ' + //*      수정일                  */
            '    ''' + ID_WK + '''               ' + //*      수정자                  */
            ')                               ';

   //GB2100S.Memo2.Lines.Add(ssql);
    with wADOQuery do
    begin
        try
            Sql.Clear;
            Sql.Add(sSql);
            ExecSql;
            commit_work(wADOQuery);
            wADOQuery.Destroy;

        except
            on E: Exception do
            begin
                g_error := TRUE;
                wRc := rollback_work(wADOQuery);
                wADOQuery.Destroy;
                ShowMessage('월별급여/상여 실적 DB저장 error' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;
end;
{*----------------------------------------------------------------------------*
 *     급여소급 실적                                                            *
 *----------------------------------------------------------------------------*}

function update_gbsasoct(): Integer;
var
    i_return: Integer;
    wADOQuery: TADOQuery;
    sSql: string;
    wRc: Integer;
begin
    Result := 0;
    i_return := 0;

    i_NTMP1 := 0;

   //printf("\n급여/상여소급 실적 DB저장 시작 = %d, g_error = %d", sqlca.sqlcode, g_error );
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    wRc := begin_work(wADOQuery);

    with wADOQuery do
    begin
        try
            Close;
            Sql.Clear;
            Sql.Add('INSERT INTO  GBSASOCT             ');
            Sql.Add('  (                               ');
            Sql.Add('      PY_DT,                      '); //*[CHAR]        지급일자                */
            Sql.Add('      PY_CD,                      '); //*[CHAR]        지급코드                */
            Sql.Add('      HOSPI_CLS,                  '); //*[CHAR]        병원구분                */
            Sql.Add('      ID,                         '); //*[CHAR]        개인번호                */
            Sql.Add('      END_CLS,                    '); //*[CHAR]        마감여부                */
            Sql.Add('      JOBTYPE_CD,                 '); //*[CHAR]        직종코드                */
            Sql.Add('      NM,                         '); //*[CHAR]        성명                    */
            Sql.Add('      SSN,                        '); //*[CHAR]        주민등록번호            */
            Sql.Add('      JOBTYPE1_CD,                '); //*[CHAR]        직종구분                */
            Sql.Add('      POSRK_CD,                   '); //*[CHAR]        직급코드                */
            Sql.Add('      NEW_PYSTEP,                 '); //*[CHAR]        최신호봉                */
            Sql.Add('      OLD_PYSTEP,                 '); //*[CHAR]        구호봉                  */
            Sql.Add('      CU_DUTY_CD,                 '); //*[CHAR]        현재직책코드            */
            Sql.Add('      COST_UNT_CD,                '); //*[CHAR]        책임회계단위코드        */
            Sql.Add('      PYSTEP_DT,                  '); //*[CHAR]        현호봉승급기준일자      */
            Sql.Add('      IN_HOSPI_DT,                '); //*[CHAR]        입사일자                */
            Sql.Add('      ENTR_CLS_CD,                '); //*[CHAR]        발령구분코드            */
            Sql.Add('      OLD_ID,                     '); //*[CHAR]        이전개인번호            */
            Sql.Add('      RINSU_CP,                   '); //*[CHAR]        단체퇴직보험가입회사    */
            Sql.Add('      RINSU_NO,                   '); //*[CHAR]        단체퇴직보험가입번호    */
            Sql.Add('      RET_PEN_CP,                 '); //*[CHAR]        퇴직연금가입회사        */
            Sql.Add('      RET_PEN_NO,                 '); //*[CHAR]        퇴직연금가입번호        */
            Sql.Add('      PYBON_CLS,                  '); //*[CHAR]        급상여처리구분          */
            Sql.Add('      OTH_CLS,                    '); //*[CHAR]        기타처리구분            */
            Sql.Add('      SPSE,                       '); //*[CHAR]        배우자                  */
            Sql.Add('      DTAX_SPRT,                  '); //*[INT]         세공제부양가족          */
            Sql.Add('      SPRT,                       '); //*[INT]         부양가족                */
            Sql.Add('      ROLD_SPRT,                  '); //*[INT]         경로부양                */
            Sql.Add('      CRIPPLE,                    '); //*[INT]         장애자                  */
            Sql.Add('      F_HUSEH,                    '); //*[CHAR]        여자세대주              */
            Sql.Add('      NO_HOUSE,                   '); //*[CHAR]        무주택                  */
            Sql.Add('      DINCM_D,                    '); //*[CHAR]        맞벌이공제구분          */
            Sql.Add('      SPARE_1,                    '); //*[FLOAT]       예비1                   */
            Sql.Add('      SPARE_2,                    '); //*[FLOAT]       의료보험결정액                   */
            Sql.Add('      DUTY_ALWCD,                 '); //*[CHAR]        직책수당코드            */
            Sql.Add('      TECH_ALWCD,                 '); //*[CHAR]        기술수당코드            */
            Sql.Add('      JD_ALWCD,                   '); //*[CHAR]        전담수당코드            */   //2008-11-17
            Sql.Add('      MNTR_ALWCD,                 '); //*[CHAR]        출납수당코드            */
            Sql.Add('      SPEC_ALWCD,                 '); //*[CHAR]        별정수당코드            */
            Sql.Add('      SP_C_ALWCD,                 '); //*[CHAR]        별정직책수당코드        */
            Sql.Add('      SP_P_ALWCD,                 '); //*[CHAR]        별정업무보조수당코드    */
            Sql.Add('      SP_E_ALWCD,                 '); //*[CHAR]        별정전문직수당코드      */
            Sql.Add('      AUDT_ALWCD,                 '); //*[CHAR]        감사수당코드            */
            Sql.Add('      SEC_ALWCD,                  '); //*[CHAR]        비서수당코드            */
            Sql.Add('      LDR_ALWCD,                  '); //*[CHAR]        반장수당코드            */
            Sql.Add('      FXMN_ALWCD,                 '); //*[CHAR]        정액수당코드            */
            Sql.Add('      DNGR_ALWCD,                 '); //*[CHAR]        위험수당코드            */
            Sql.Add('      DWOO_ALWCD,                 '); //*[CHAR]        대우수당코드            */
            Sql.Add('      PRMT_ALWCD,                 '); //*[CHAR]        업무보조비코드          */
            Sql.Add('      OTH1_ALWCD,                 '); //*[CHAR]        기타수당코드1           */
            Sql.Add('      OTH2_ALWCD,                 '); //*[CHAR]        기타수당코드2           */
            Sql.Add('      OTH3_ALWCD,                 '); //*[CHAR]        기타수당코드3           */
            Sql.Add('      OTH4_ALWCD,                 '); //*[CHAR]        기타수당코드4           */
            Sql.Add('      OTH5_ALWCD,                 '); //*[CHAR]        기타수당코드5           */
            Sql.Add('      UNFEE_DEDCD,                '); //*[CHAR]        노조회비코드            */
            Sql.Add('      DON_DEDCD,                  '); //*[CHAR]        기숙사비코드            */
            Sql.Add('      LFUND_DEDCD,                '); //*[CHAR]        장기발전기금코드        */
            Sql.Add('      ASCN_DEDCD,                 '); //*[CHAR]        협회비코드              */
            Sql.Add('      HAMSU_DEDCD,                '); //*[CHAR]        함수회비코드            */
            Sql.Add('      PARKI_DEDCD,                '); //*[CHAR]        주차요금코드            */
            Sql.Add('      BNKLN_DEDCD,                '); //*[CHAR]        은행대출금코드          */
            Sql.Add('      TENI_DEDCD,                 '); //*[CHAR]        테니스회비코드          */
            Sql.Add('      DOCT_DEDCD,                 '); //*[CHAR]        의국회비코드            */
            Sql.Add('      IMMI_DEDCD,                 '); //*[CHAR]        내과,임상코드           */
            Sql.Add('      OTH1_DEDCD,                 '); //*[CHAR]        기타공제코드1           */
            Sql.Add('      OTH2_DEDCD,                 '); //*[CHAR]        기타공제코드2           */
            Sql.Add('      OTH3_DEDCD,                 '); //*[CHAR]        기타공제코드3           */
            Sql.Add('      OTH4_DEDCD,                 '); //*[CHAR]        기타공제코드4           */
            Sql.Add('      OTH5_DEDCD,                 '); //*[CHAR]        기타공제코드5           */
            Sql.Add('      MIDDLE_CLS,                 '); //*[CHAR]        중학학자금구분          */
            Sql.Add('      HIGH_CLS,                   '); //*[CHAR]        고교학자금구분          */
            Sql.Add('      UNIV_FEE,                   '); //*[FLOAT]       대학학자금              */
            Sql.Add('      WK_ABS_CLS,                 '); //*[CHAR]        근태예비                */
            Sql.Add('      WK_CUT_CLS,                 '); //*[CHAR]        근태감봉구분            */
            Sql.Add('      WK_CUT_FDT,                 '); //*[CHAR]        근태감봉시작일자        */
            Sql.Add('      WK_CUT_TDT,                 '); //*[CHAR]        근태감봉종료일자        */
            Sql.Add('      WK_SIC_CLS,                 '); //*[CHAR]        근태병가구분            */
            Sql.Add('      WK_SIC_FDT,                 '); //*[CHAR]        근태병가시작일자        */
            Sql.Add('      WK_SIC_TDT,                 '); //*[CHAR]        근태병가종료일자        */
            Sql.Add('      WK_SUS_CLS,                 '); //*[CHAR]        근태휴직구분            */
            Sql.Add('      WK_SUS_FDT,                 '); //*[CHAR]        근태휴직시작일자        */
            Sql.Add('      WK_SUS_TDT,                 '); //*[CHAR]        근태휴직종료일자        */
            Sql.Add('      WK_EDU_CLS,                 '); //*[CHAR]        근태연수구분            */
            Sql.Add('      WK_EDU_FDT,                 '); //*[CHAR]        근태연수시작일자        */
            Sql.Add('      WK_EDU_TDT,                 '); //*[CHAR]        근태연수종료일자        */
            Sql.Add('      WK_PA_CLS,                  '); //*[CHAR]        근태파견구분            */
            Sql.Add('      WK_PA_FDT,                  '); //*[CHAR]        근태파견시작일자        */
            Sql.Add('      WK_PA_TDT,                  '); //*[CHAR]        근태파견종료일자        */
            Sql.Add('      PA_PL_CLS,                  '); //*[CHAR]        파견지구분              */
            Sql.Add('      WK_SSP_CLS,                 '); //*[CHAR]        근태정직구분            */
            Sql.Add('      WK_SSP_FDT,                 '); //*[CHAR]        근태정직시작일자        */
            Sql.Add('      WK_SSP_TDT,                 '); //*[CHAR]        근태정직종료일자        */
            Sql.Add('      WK_OTH1,                    '); //*[CHAR]        근태기타근태코드1       */
            Sql.Add('      WK_OTH1_FDT,                '); //*[CHAR]        근태기타1시작일자       */
            Sql.Add('      WK_OTH1_TDT,                '); //*[CHAR]        근태기타1종료일자       */
            Sql.Add('      WK_OTH2,                    '); //*[CHAR]        근태기타근태코드2       */
            Sql.Add('      WK_OTH3,                    '); //*[CHAR]        근태기타근태코드3       */
            Sql.Add('      OT_HOL_WK,                  '); //*[INT]         특근휴근일수            */
            Sql.Add('      OT_OVR_TM,                  '); //*[INT]         특근시간외근무시간      */
            Sql.Add('      OT_NGT_TM,                  '); //*[INT]         특근야간근무시간        */
            Sql.Add('      OT_NORMAL,                  '); //*[INT]         특근통상야근            */
            Sql.Add('      OT_PTM_WTM,                 '); //*[INT]         특근시간제근무시간      */
            Sql.Add('      OT_PTM_OTM,                 '); //*[INT]         특근시간제시간외시간    */
            Sql.Add('      OT_TM1,                     '); //*[INT]         특근기타시간1           */
            Sql.Add('      OT_TM2,                     '); //*[INT]         특근기타시간2           */
            Sql.Add('      OT_TM3,                     '); //*[INT]         특근기타시간3           */
            Sql.Add('      OT_TM4,                     '); //*[INT]         특근기타시간4           */
            Sql.Add('      ABS_DAYS,                   '); //*[INT]         결근일수                */
            Sql.Add('      UNPAY_DAYS,                 '); //*[INT]         무급휴가일수                */
            Sql.Add('      RETRO_DAYS,                 '); //*[INT]         무급휴가일수                */
            Sql.Add('      D_LAZY_DAYS,                 '); //*[INT]         무급휴가일수                */
            Sql.Add('      PYMT_HUND,                  '); //*[FLOAT]       본봉100%                */
            Sql.Add('      PYMT_BON,                   '); //*[FLOAT]       본봉                    */
            Sql.Add('      DUTY_ALW,                   '); //*[FLOAT]       직책수당                */
            Sql.Add('      JOB_ALW,                    '); //*[FLOAT]       직무수당                */
            Sql.Add('      TRT_ALW,                    '); //*[FLOAT]       진료수당                */
            Sql.Add('      PRTRT_ALW,                  '); //*[FLOAT]       지정진료수당            */
            Sql.Add('      TECH_ALW,                   '); //*[FLOAT]       기술수당                */
            Sql.Add('      JD_ALW,                     '); //*[FLOAT]       전담수당                */ // 2008-11-17
            Sql.Add('      MNTR_ALW,                   '); //*[FLOAT]       출납수당                */
            Sql.Add('      SPEC_ALW,                   '); //*[FLOAT]       별정수당                */
            Sql.Add('      AUDT_ALW,                   '); //*[FLOAT]       감사수당                */
            Sql.Add('      SEC_ALW,                    '); //*[FLOAT]       비서수당                */
            Sql.Add('      LDR_ALW,                    '); //*[FLOAT]       반장수당                */
            Sql.Add('      FXMN_ALW,                   '); //*[FLOAT]       정액수당                */
            Sql.Add('      LTERM_ALW,                  '); //*[FLOAT]       장기근속수당            */
            Sql.Add('      LVSPRT_ALW,                 '); //*[FLOAT]       가계보조수당            */
            Sql.Add('      MEAL_SPRT_M,                '); //*[FLOAT]       급식보조비              */
            Sql.Add('      TRAF_SPRT_M,                '); //*[FLOAT]       교통보조비              */
            Sql.Add('      FAMLY_ALW,                  '); //*[FLOAT]       가족수당                */
            Sql.Add('      DNGR_ALW,                   '); //*[FLOAT]       위험수당                */
            Sql.Add('      DWOO_ALW,                   '); //*[FLOAT]       대우수당                */
            Sql.Add('      OTH1_ALW,                   '); //*[FLOAT]       기타수당1               */
            Sql.Add('      OTH2_ALW,                   '); //*[FLOAT]       기타수당2               */
            Sql.Add('      OTH3_ALW,                   '); //*[FLOAT]       기타수당3               */
            Sql.Add('      OTHER_PY1,                  '); //*[FLOAT]       기타지급1               */
            Sql.Add('      OTHER_PY2,                  '); //*[FLOAT]       기타지급2               */
            Sql.Add('      TEEN_FEE,                   '); //*[FLOAT]       중고학자금              */
            Sql.Add('      UNIV_SPRT,                  '); //*[FLOAT]       대학학비보조            */
            Sql.Add('      PRMT_ALW,                   '); //*[FLOAT]       업무보조비              */
            Sql.Add('      HOLI_ALW,                   '); //*[FLOAT]       휴일근무수당            */
            Sql.Add('      OT_ALW,                     '); //*[FLOAT]       시간외수당              */
            Sql.Add('      NGT_ALW,                    '); //*[FLOAT]       야간근무수당            */
            Sql.Add('      NNGT_ALW,                   '); //*[FLOAT]       통상야근수당            */
            Sql.Add('      PTM_PTMPY,                  '); //*[FLOAT]       시간제시간급            */
            Sql.Add('      PTM_OTPY,                   '); //*[FLOAT]       시간제ＯＴ수당          */
            Sql.Add('      BNS,                        '); //*[FLOAT]       상여금                  */
            Sql.Add('      SPC_BNS,                    '); //*[FLOAT]       특별상여금              */
            Sql.Add('      PTRAIN_MN,                  '); //*[FLOAT]       체력단련비              */
            Sql.Add('      ATT_ALW,                    '); //*[FLOAT]       정근수당                */
            Sql.Add('      INCNTIV,                    '); //*[FLOAT]       성과급                  */
            Sql.Add('      NOREST_ALW,                 '); //*[FLOAT]       연월차수당              */
            Sql.Add('      PY_GATAX,                   '); //*[FLOAT]       급여갑근세              */
            Sql.Add('      PY_TAX_D,                   '); //*[FLOAT]       급여세액공제            */
            Sql.Add('      PY_FUND_MN,                 '); //*[FLOAT]       급여기금출연금          */
            Sql.Add('      PY_GATAX_C,                 '); //*[FLOAT]       갑근세징수액            */
            Sql.Add('      PY_RES_TAX,                 '); //*[FLOAT]       급여주민세              */
            Sql.Add('      BNS_GATAX,                  '); //*[FLOAT]       상여갑근세              */
            Sql.Add('      BNS_TAX_D,                  '); //*[FLOAT]       상여세액공제            */
            Sql.Add('      BNS_FUND_MN,                '); //*[FLOAT]       상여기금출연            */
            Sql.Add('      BNS_GATAX_C,                '); //*[FLOAT]       상여갑근세징수          */
            Sql.Add('      BNS_RES_TAX,                '); //*[FLOAT]       상여주민세              */
            Sql.Add('      JAEH_SVG,                   '); //*[FLOAT]       재형저축                */
            Sql.Add('      WKER_SVG,                   '); //*[FLOAT]       근로자장기저축          */
            Sql.Add('      RURAL_TAX,                  '); //*[FLOAT]       농어촌특별세            */
            Sql.Add('      EXEMPT,                     '); //*[FLOAT]       비과세                  */
            Sql.Add('      TEACH_MN,                   '); //*[FLOAT]       교원공제금              */
            Sql.Add('      TEACH_LND,                  '); //*[FLOAT]       교원공제대출            */
            Sql.Add('      NPEN_MONY,                  '); //*[FLOAT]       국민연금                */
            Sql.Add('      CAREINS_MN,                 '); //*[FLOAT]       의료보험료              */
            Sql.Add('      VILBNK_RPY,                 '); //*[FLOAT]       마을금고상환            */
            Sql.Add('      UNFEE_DED,                  '); //*[FLOAT]       노조회비                */
            Sql.Add('      DON_DED,                    '); //*[FLOAT]       기숙사비                */
            Sql.Add('      LFUND_DED,                  '); //*[FLOAT]       장기발전기금            */
            Sql.Add('      ASCN_DED,                   '); //*[FLOAT]       간호협회비              */
            Sql.Add('      HAMSU_DED,                  '); //*[FLOAT]       함수회비                */
            Sql.Add('      PARKI_DED,                  '); //*[FLOAT]       주차요금                */
            Sql.Add('      BNKLN_DED,                  '); //*[FLOAT]       은행대출상환            */
            Sql.Add('      DONAT_MONY,                 '); //*[FLOAT]       기부금                  */
            Sql.Add('      OTH_TENNIS,                 '); //*[FLOAT]       기타테니스              */
            Sql.Add('      OTH_DR,                     '); //*[FLOAT]       기타의국                */
            Sql.Add('      OTH_INLAB,                  '); //*[FLOAT]       기타내과임상            */
            Sql.Add('      OTH_D_MN1,                  '); //*[FLOAT]       기타공제금액1           */
            Sql.Add('      OTH_D_MN2,                  '); //*[FLOAT]       기타공제금액2           */
            Sql.Add('      DEPOSIT,                    '); //*[FLOAT]       정산예치금              */
            Sql.Add('      BOOK_MAGA,                  '); //*[FLOAT]       도서잡지대              */
            Sql.Add('      EMP_INS,                    '); //*[FLOAT]       고용보험                */
            Sql.Add('      INDI_INS,                   '); //*[FLOAT]       산재보험                */
            Sql.Add('      D_MONY_SUM,                 '); //*[FLOAT]       공제액계                */
            Sql.Add('      PY_T_SUM,                   '); //*[FLOAT]       급여총액                */
            Sql.Add('      NETINCOM,                   '); //*[FLOAT]       실수령액                */
            Sql.Add('      CREDIT_FS,                  '); //*[FLOAT]       채권가압류              */
            Sql.Add('      ONWTCH_MN,                  '); //*[FLOAT]       당직비                  */
            Sql.Add('      TVAC_BON,                   '); //*[FLOAT]       명절휴가비              */
            Sql.Add('      RSRCH_ALW,                  '); //*[FLOAT]       연구보조비              */
            Sql.Add('      NT_TEACH_S,                 '); //*[FLOAT]       국고교원보조            */
            Sql.Add('      FX_EDU_S,                   '); //*[FLOAT]       정액교육지원비          */
            Sql.Add('      TEXT_RSRCH,                 '); //*[FLOAT]       교재연구비              */
            Sql.Add('      PROF_RSRCH,                 '); //*[FLOAT]       교수직연구비            */
            Sql.Add('      PROF_DENBN,                 '); //*[FLOAT]       교수직치과성과급        */
            Sql.Add('      TVAC_WKALW,                 '); //*[FLOAT]       명절근무수당            */
            Sql.Add('      SP_C_ALW,                   '); //*[FLOAT]       별정직책수당            */
            Sql.Add('      SP_P_ALW,                   '); //*[FLOAT]       별정업무보조수당        */
            Sql.Add('      SP_E_ALW,                   '); //*[FLOAT]       별정전문직수당          */
            Sql.Add('      HEALTH_ALW,                   '); //*[FLOAT]       별정전문직수당          */
            Sql.Add('      NORMAL_SAL,                 '); //*[FLOAT]       통상임금                */
            Sql.Add('      CAREINS_NO,                 '); //*[CHAR]        의료보험증번호          */
            Sql.Add('      NPEN_GRCD,                  '); //*[CHAR]        국민연금등급코드        */
            Sql.Add('      NPEN_DCSN,                  '); //*[FLOAT]       국민연금결정액          */
            Sql.Add('      TEACH_NUM,                  '); //*[INT]         교원공제구좌수          */
            Sql.Add('      PY_BNK_CD1,                 '); //*[CHAR]        지급은행코드1           */
            Sql.Add('      PY_BOOK_1,                  '); //*[CHAR]        급여이체통장번호1       */
            Sql.Add('      PY_BNK_CD2,                 '); //*[CHAR]        지급은행코드2           */
            Sql.Add('      PY_BOOK_2,                  '); //*[CHAR]        급여이체통장번호2       */
            Sql.Add('      B_RATE,                     '); //*[FLOAT]       상여지급율              */
            Sql.Add('      EDIT_DT,                    '); //*[CHAR]        수정일                  */
            Sql.Add('      EDIT_ID                     '); //*[CHAR]        수정자                  */
            Sql.Add('  )                               ');
            Sql.Add('  VALUES                          ');
            Sql.Add('  (                               ');
            Sql.Add('      ' + '''' + Trim(PAY_DT) + '''               ,   '); //*P  급여 지급 년월일           */
            Sql.Add('      ' + '''' + Trim(PAY_CD) + '''               ,   '); //*P  급/상여 구분               */
            Sql.Add('      ''1''                   ,   '); //*P     급여 지급 병원          */
            Sql.Add('      ' + '''' + Trim(tsa_ID) + '''               ,   '); //*P     개인번호                */
            Sql.Add('      ''N''                   ,   '); //*      마감여부                */
            Sql.Add('      ' + '''' + Trim(tsa_JOBTYPE_CD) + '''       ,   '); //*      직종코드                */
            Sql.Add('      ' + '''' + Trim(tsa_NM) + '''       ,   '); //*      성명                    */
            Sql.Add('      ' + '''' + Trim(tsa_SSN) + '''       ,   '); //*      주민등록번호            */
            Sql.Add('      ' + '''' + Trim(tsa_JOBTYPE1_CD) + '''       ,   '); //*      직종구분                */
            Sql.Add('      ' + '''' + Trim(tsa_POSRK_CD) + '''       ,   '); //*      직급코드                */
            Sql.Add('      ' + '''' + Trim(tsa_NEW_PYSTEP) + '''       ,   '); //*      최신호봉                */
            Sql.Add('      ' + '''' + Trim(tsa_OLD_PYSTEP) + '''       ,   '); //*      구호봉                  */
            Sql.Add('      ' + '''' + Trim(tsa_CU_DUTY_CD) + '''       ,   '); //*      현재직책코드            */
            Sql.Add('      ' + '''' + Trim(tsa_COST_UNT_CD) + '''       ,   '); //*      책임회계단위코드        */
            Sql.Add('      ' + '''' + Trim(tsa_PYSTEP_DT) + '''       ,   '); //*      현호봉승급기준일자      */
            Sql.Add('      ' + '''' + Trim(tsa_IN_HOSPI_DT) + '''       ,   '); //*      입사일자                */
            Sql.Add('      ' + '''' + Trim(tsa_ENTR_CLS_CD) + '''       ,   '); //*      발령구분코드            */
            Sql.Add('      ' + '''' + Trim(tsa_OLD_ID) + '''       ,   '); //*      이전개인번호            */
            Sql.Add('      ' + '''' + Trim(tsa_RINSU_CP) + '''       ,   '); //*      단체퇴직보험가입회사    */
            Sql.Add('      ' + '''' + Trim(tsa_RINSU_NO) + '''       ,   '); //*      단체퇴직보험가입번호    */
            Sql.Add('      ' + '''' + Trim(tsa_RET_PEN_CP) + '''       ,   '); //*      퇴직연금가입회사        */
            Sql.Add('      ' + '''' + Trim(tsa_RET_PEN_NO) + '''       ,   '); //*      퇴직연금가입번호        */
            Sql.Add('      ' + '''' + Trim(tsa_PYBON_CLS) + '''       ,   '); //*      급상여처리구분          */
            Sql.Add('      ' + '''' + Trim(tsa_OTH_CLS) + '''       ,   '); //*      기타처리구분            */
//            Sql.Add('      ' + '''' + Trim(tsa_SPSE) + '''       ,   '); //*      배우자                  */
            Sql.Add('      ' + '''' + Trim(tmo_SPSE) + '''       ,   '); //*      배우자                  */
            Sql.Add('      ' + IntToStr(tsa_DTAX_SPRT) + '       ,   '); //*      세공제부양가족          */
//            Sql.Add('      ' + IntToStr(tsa_SPRT) + '       ,   '); //*      부양가족                */
            Sql.Add('      ' + IntToStr(tmo_SPRT) + '       ,   '); //*      부양가족                */
            Sql.Add('      ' + IntToStr(tsa_ROLD_SPRT) + '       ,   '); //*      경로부양                */
            Sql.Add('      ' + IntToStr(tsa_CRIPPLE) + '       ,   '); //*      장애자                  */
            Sql.Add('      ' + '''' + Trim(tsa_F_HUSEH) + '''       ,   '); //*      여자세대주              */
            Sql.Add('      ' + '''' + Trim(tsa_NO_HOUSE) + '''       ,   '); //*      무주택                  */
            Sql.Add('      ' + '''' + Trim(tsa_DINCME_D) + '''       ,   '); //*      맞벌이공제구분          */
            Sql.Add('      ' + IntToStr(tsa_SPARE_1) + '       ,   '); //*      예비1                   */
            Sql.Add('      ' + IntToStr(tsa_SPARE_2) + '       ,   '); //*      의료보험결정액                   */
            Sql.Add('      ' + '''' + Trim(tsa_DUTY_ALWCD) + '''       ,   '); //*      직책수당코드            */
            Sql.Add('      ' + '''' + Trim(tsa_TECH_ALWCD) + '''       ,   '); //*      기술수당코드            */
            Sql.Add('      ' + '''' + Trim(tsa_JD_ALWCD) + '''       ,   '); //*      전담수당코드            */
            Sql.Add('      ' + '''' + Trim(tsa_MNTR_ALWCD) + '''       ,   '); //*      출납수당코드            */
            Sql.Add('      ' + '''' + Trim(tsa_SPEC_ALWCD) + '''       ,   '); //*      별정수당코드            */
            Sql.Add('      ' + '''' + Trim(tsa_SP_C_ALWCD) + '''       ,   '); //*      별정직책수당코드        */
            Sql.Add('      ' + '''' + Trim(tsa_SP_P_ALWCD) + '''       ,   '); //*      별정업무보조수당코드    */
            Sql.Add('      ' + '''' + Trim(tsa_SP_E_ALWCD) + '''       ,   '); //*      별정전문직수당코드      */
            Sql.Add('      ' + '''' + Trim(tsa_AUDT_ALWCD) + '''       ,   '); //*      감사수당코드            */
            Sql.Add('      ' + '''' + Trim(tsa_SEC_ALWCD) + '''       ,   '); //*      비서수당코드            */
            Sql.Add('      ' + '''' + Trim(tsa_LDR_ALWCD) + '''       ,   '); //*      반장수당코드            */
            Sql.Add('      ' + '''' + Trim(tsa_FXMN_ALWCD) + '''       ,   '); //*      정액수당코드            */
            Sql.Add('      ' + '''' + Trim(tsa_DNGR_ALWCD) + '''       ,   '); //*      위험수당코드            */
            Sql.Add('      ' + '''' + Trim(tsa_DWOO_ALWCD) + '''       ,   '); //*      대우수당코드            */
            Sql.Add('      ' + '''' + Trim(tsa_PRMT_ALWCD) + '''       ,   '); //*      업무보조비코드          */
            Sql.Add('      ' + '''' + Trim(tsa_OTH1_ALWCD) + '''       ,   '); //*      기타수당코드1           */
            Sql.Add('      ' + '''' + Trim(tsa_OTH2_ALWCD) + '''       ,   '); //*      기타수당코드2           */
            Sql.Add('      ' + '''' + Trim(tsa_OTH3_ALWCD) + '''       ,   '); //*      기타수당코드3           */
            Sql.Add('      ' + '''' + Trim(tsa_OTH4_ALWCD) + '''       ,   '); //*      기타수당코드4           */
            Sql.Add('      ' + '''' + Trim(tsa_OTH5_ALWCD) + '''       ,   '); //*      기타수당코드5           */
            Sql.Add('      ' + '''' + Trim(tsa_UNFEE_DEDCD) + '''       ,   '); //*      노조회비코드            */
            Sql.Add('      ' + '''' + Trim(tsa_DON_DEDCD) + '''       ,   '); //*      기숙사비코드            */
            Sql.Add('      ' + '''' + Trim(tsa_LFUND_DEDCD) + '''       ,   '); //*      장기발전기금코드        */
            Sql.Add('      ' + '''' + Trim(tsa_ASCN_DEDCD) + '''       ,   '); //*      협회비코드              */
            Sql.Add('      ' + '''' + Trim(tsa_HAMSU_DEDCD) + '''       ,   '); //*      함수회비코드            */
            Sql.Add('      ' + '''' + Trim(tsa_PARKI_DEDCD) + '''       ,   '); //*      주차요금코드            */
            Sql.Add('      ' + '''' + Trim(tsa_BNKLN_DEDCD) + '''       ,   '); //*      은행대출금코드          */
            Sql.Add('      ' + '''' + Trim(tsa_TENI_DEDCD) + '''       ,   '); //*      테니스회비코드          */
            Sql.Add('      ' + '''' + Trim(tsa_DOCT_DEDCD) + '''       ,   '); //*      의국회비코드            */
            Sql.Add('      ' + '''' + Trim(tsa_IMMI_DEDCD) + '''       ,   '); //*      내과임상공제코드        */
            Sql.Add('      ' + '''' + Trim(tsa_OTH1_DEDCD) + '''       ,   '); //*      기타공제코드1           */
            Sql.Add('      ' + '''' + Trim(tsa_OTH2_DEDCD) + '''       ,   '); //*      기타공제코드2           */
            Sql.Add('      ' + '''' + Trim(tsa_OTH3_DEDCD) + '''       ,   '); //*      기타공제코드3           */
            Sql.Add('      ' + '''' + Trim(tsa_OTH4_DEDCD) + '''       ,   '); //*      기타공제코드4           */
            Sql.Add('      ' + '''' + Trim(tsa_OTH5_DEDCD) + '''       ,   '); //*      기타공제코드5           */
            Sql.Add('      ' + '''' + Trim(tsa_MIDDLE_CLS) + '''       ,   '); //*      중학학자금구분          */
            Sql.Add('      ' + '''' + Trim(tsa_HIGH_CLS) + '''       ,   '); //*      고교학자금구분          */
            Sql.Add('      ' + IntToStr(tsa_UNIV_FEE) + '       ,   '); //*      대학학자금              */
            Sql.Add('      ' + '''' + Trim(tsa_WK_ABS_CLS) + '''       ,   '); //*      근태예비                */
            Sql.Add('      ' + '''' + Trim(tsa_WK_CUT_CLS) + '''       ,   '); //*      근태감봉구분            */
            Sql.Add('      ' + '''' + Trim(tsa_WK_CUT_FDT) + '''       ,   '); //*      근태감봉시작일자        */
            Sql.Add('      ' + '''' + Trim(tsa_WK_CUT_TDT) + '''       ,   '); //*      근태감봉종료일자        */
            Sql.Add('      ' + '''' + Trim(tsa_WK_SIC_CLS) + '''       ,   '); //*      근태병가구분            */
            Sql.Add('      ' + '''' + Trim(tsa_WK_SIC_FDT) + '''       ,   '); //*      근태병가시작일자        */
            Sql.Add('      ' + '''' + Trim(tsa_WK_SIC_TDT) + '''       ,   '); //*      근태병가종료일자        */
            Sql.Add('      ' + '''' + Trim(tsa_WK_SUS_CLS) + '''       ,   '); //*      근태휴직구분            */
            Sql.Add('      ' + '''' + Trim(tsa_WK_SUS_FDT) + '''       ,   '); //*      근태휴직시작일자        */
            Sql.Add('      ' + '''' + Trim(tsa_WK_SUS_TDT) + '''       ,   '); //*      근태휴직종료일자        */
            Sql.Add('      ' + '''' + Trim(tsa_WK_EDU_CLS) + '''       ,   '); //*      근태연수구분            */
            Sql.Add('      ' + '''' + Trim(tsa_WK_EDU_FDT) + '''       ,   '); //*      근태연수시작일자        */
            Sql.Add('      ' + '''' + Trim(tsa_WK_EDU_TDT) + '''       ,   '); //*      근태연수종료일자        */
            Sql.Add('      ' + '''' + Trim(tsa_WK_PA_CLS) + '''       ,   '); //*      근태파견구분            */
            Sql.Add('      ' + '''' + Trim(tsa_WK_PA_FDT) + '''       ,   '); //*      근태파견시작일자        */
            Sql.Add('      ' + '''' + Trim(tsa_WK_PA_TDT) + '''       ,   '); //*      근태파견종료일자        */
            Sql.Add('      ' + '''' + Trim(tsa_PA_PL_CLS) + '''       ,   '); //*      파견지구분              */
            Sql.Add('      ' + '''' + Trim(tsa_WK_SSP_CLS) + '''       ,   '); //*      근태정직구분            */
            Sql.Add('      ' + '''' + Trim(tsa_WK_SSP_FDT) + '''       ,   '); //*      근태정직시작일자        */
            Sql.Add('      ' + '''' + Trim(tsa_WK_SSP_TDT) + '''       ,   '); //*      근태정직종료일자        */
            Sql.Add('      ' + '''' + Trim(tsa_WK_OTH1) + '''       ,   '); //*      근태기타근태코드1       */
            Sql.Add('      ' + '''' + Trim(tsa_WK_OTH1_FDT) + '''       ,   '); //*      근태기타1시작일자       */
            Sql.Add('      ' + '''' + Trim(tsa_WK_OTH1_TDT) + '''       ,   '); //*      근태기타1종료일자       */
            Sql.Add('      ' + '''' + Trim(tsa_WK_OTH2) + '''       ,   '); //*      근태기타근태코드2       */
            Sql.Add('      ' + '''' + Trim(tsa_WK_OTH3) + '''       ,   '); //*      근태기타근태코드3       */
            Sql.Add('      ' + IntToStr(tsa_OT_HOL_WK) + '       ,   '); //*      특근휴근일수            */
            Sql.Add('      ' + IntToStr(tsa_OT_HOL_TM) + '       ,   '); //*      특근휴근근무시간            */            
            Sql.Add('      ' + IntToStr(tsa_OT_OVR_TM) + '       ,   '); //*      특근시간외근무시간      */
            Sql.Add('      ' + IntToStr(tsa_OT_NGT_TM) + '       ,   '); //*      특근야간근무시간        */
            Sql.Add('      ' + IntToStr(tsa_OT_NORMAL) + '       ,   '); //*      특근통상야근            */
            Sql.Add('      ' + FloatToStr(tsa_OT_PTM_WTM) + '       ,   '); //*      특근시간제근무시간      */
            Sql.Add('      ' + IntToStr(tsa_OT_PTM_OTM) + '       ,   '); //*      특근시간제시간외시간    */
            Sql.Add('      ' + IntToStr(tsa_OT_TM1) + '       ,   '); //*      특근명절근무시간        */
            Sql.Add('      ' + IntToStr(tsa_OT_TM2) + '       ,   '); //*      특근시간제주휴일시간    */
            Sql.Add('      ' + IntToStr(tsa_OT_TM3) + '       ,   '); //*      특근기타시간3           */
            Sql.Add('      ' + IntToStr(tsa_OT_TM4) + '       ,   '); //*      특근기타시간4           */
            Sql.Add('      ' + IntToStr(tsa_ABS_DAYS) + '       ,   '); //*      결근일수                */
            Sql.Add('      ' + IntToStr(tsa_UNPAY_DAYS) + '     ,   '); //*      무급휴가일수                */
            Sql.Add('      ' + IntToStr(tsa_RETRO_DAYS) + '     ,   '); //*      무급휴가일수                */
            Sql.Add('      ' + IntToStr(tsa_D_LAZY_DAYS) + '     ,   '); //*      무급휴가일수                */
            Sql.Add('      ' + IntToStr(tss_PYMT_HUND) + '       ,   '); //*      본봉100%                */
            Sql.Add('      ' + IntToStr(tss_PYMT_BON) + '       ,   '); //*      본봉                    */
            Sql.Add('      ' + IntToStr(tss_DUTY_ALW) + '       ,   '); //*      직책수당                */
            Sql.Add('      ' + IntToStr(tss_JOB_ALW) + '       ,   '); //*      직무수당                */
            Sql.Add('      ' + IntToStr(tss_TRT_ALW) + '       ,   '); //*      진료수당                */
            Sql.Add('      ' + IntToStr(tss_PRTRT_ALW) + '       ,   '); //*      지정진료수당            */
            Sql.Add('      ' + IntToStr(tss_TECH_ALW) + '       ,   '); //*      기술수당                */
            Sql.Add('      ' + IntToStr(tss_JD_ALW) + '       ,   '); //*      전담수당                */ // 2008-11-17
            Sql.Add('      ' + IntToStr(tss_MNTR_ALW) + '       ,   '); //*      출납수당                */
            Sql.Add('      ' + IntToStr(tss_SPEC_ALW) + '       ,   '); //*      별정수당                */
            Sql.Add('      ' + IntToStr(tss_AUDT_ALW) + '       ,   '); //*      감사수당                */
            Sql.Add('      ' + IntToStr(tss_SEC_ALW) + '       ,   '); //*      비서수당                */
            Sql.Add('      ' + IntToStr(tss_LDR_ALW) + '       ,   '); //*      반장수당                */
            Sql.Add('      ' + IntToStr(tss_FXMN_ALW) + '       ,   '); //*      정액수당                */
            Sql.Add('      ' + IntToStr(tss_LTERM_ALW) + '       ,   '); //*      장기근속수당            */
            Sql.Add('      ' + IntToStr(tss_LVSPRT_ALW) + '       ,   '); //*      가계보조수당            */
            Sql.Add('      ' + IntToStr(tss_MEAL_SPRT_M) + '       ,   '); //*      급식보조비              */
            Sql.Add('      ' + IntToStr(tss_TRAF_SPRT_M) + '       ,   '); //*      교통보조비              */
            Sql.Add('      ' + IntToStr(tss_FAMLY_ALW) + '       ,   '); //*      가족수당                */
            Sql.Add('      ' + IntToStr(tss_DNGR_ALW) + '       ,   '); //*      위험수당                */
            Sql.Add('      ' + IntToStr(tss_DWOO_ALW) + '       ,   '); //*      대우수당                */
            Sql.Add('      ' + IntToStr(tss_OTH1_ALW) + '       ,   '); //*      기타수당1               */
            Sql.Add('      ' + IntToStr(tss_OTH2_ALW) + '       ,   '); //*      기타수당2               */
            Sql.Add('      ' + IntToStr(tss_OTH3_ALW) + '       ,   '); //*      기타수당3               */
            Sql.Add('      ' + IntToStr(tss_OTHER_PY1) + '       ,   '); //*      기타지급1               */
            Sql.Add('      ' + IntToStr(tss_OTHER_PY2) + '       ,   '); //*      기타지급2               */
            Sql.Add('      ' + IntToStr(tss_TEEN_FEE) + '       ,   '); //*      중고학자금              */
            Sql.Add('      ' + IntToStr(tss_UNIV_SPRT) + '       ,   '); //*      대학학비보조            */
            Sql.Add('      ' + IntToStr(tss_PRMT_ALW) + '       ,   '); //*      업무보조비              */
            Sql.Add('      ' + IntToStr(tss_HOLI_ALW) + '       ,   '); //*      휴일근무수당            */
            Sql.Add('      ' + IntToStr(tss_OT_ALW) + '       ,   '); //*      시간외수당              */
            Sql.Add('      ' + IntToStr(tss_NGT_ALW) + '       ,   '); //*      야간근무수당            */
            Sql.Add('      ' + IntToStr(tss_NNGT_ALW) + '       ,   '); //*      통상야근수당            */
            Sql.Add('      ' + IntToStr(tss_PTM_PTMPY) + '       ,   '); //*      시간제시간급            */
            Sql.Add('      ' + IntToStr(tss_PTM_OTPY) + '       ,   '); //*      시간제ＯＴ수당          */
            Sql.Add('      ' + IntToStr(tss_BNS) + '       ,   '); //*      상여금                  */
            Sql.Add('      ' + IntToStr(tss_SPC_BNS) + '       ,   '); //*      특별상여금              */
            Sql.Add('      ' + IntToStr(tss_PTRAIN_MN) + '       ,   '); //*      체력단련비              */
            Sql.Add('      ' + IntToStr(tss_ATT_ALW) + '       ,   '); //*      정근수당                */
            Sql.Add('      ' + IntToStr(tss_INCNTIV) + '       ,   '); //*      성과급                  */
            Sql.Add('      ' + IntToStr(tss_NOREST_ALW) + '       ,   '); //*      연월차수당              */
            Sql.Add('      ' + IntToStr(tss_PY_GATAX) + '       ,   '); //*      급여갑근세              */
            Sql.Add('      ' + IntToStr(tss_PY_TAX_D) + '       ,   '); //*      급여세액공제            */
            Sql.Add('      ' + IntToStr(tss_PY_FUND_MN) + '       ,   '); //*      급여기금출연금          */
            Sql.Add('      ' + IntToStr(tss_PY_GATAX_C) + '       ,   '); //*      갑근세징수액            */
            Sql.Add('      ' + IntToStr(tss_PY_RES_TAX) + '       ,   '); //*      급여주민세              */
            Sql.Add('      ' + IntToStr(tss_BNS_GATAX) + '       ,   '); //*      상여갑근세              */
            Sql.Add('      ' + IntToStr(tss_BNS_TAX_D) + '       ,   '); //*      상여세액공제            */
            Sql.Add('      ' + IntToStr(tss_BNS_FUND_MN) + '       ,   '); //*      상여기금출연            */
            Sql.Add('      ' + IntToStr(tss_BNS_GATAX_C) + '       ,   '); //*      상여갑근세징수          */
            Sql.Add('      ' + IntToStr(tss_BNS_RES_TAX) + '       ,   '); //*      상여주민세              */
            Sql.Add('      ' + IntToStr(tss_JAEH_SVG) + '       ,   '); //*      재형저축                */
            Sql.Add('      ' + IntToStr(tss_WKER_SVG) + '       ,   '); //*      근로자장기저축          */
            Sql.Add('      ' + IntToStr(tss_RURAL_TAX) + '       ,   '); //*      농어촌특별세            */
            Sql.Add('      ' + IntToStr(tss_EXEMPT) + '       ,   '); //*      비과세                  */
            Sql.Add('      ' + IntToStr(tss_TEACH_MN) + '       ,   '); //*      교원공제금              */
            Sql.Add('      ' + IntToStr(tss_TEACH_LND) + '       ,   '); //*      교원공제대출            */
            Sql.Add('      ' + IntToStr(tss_NPEN_MONY) + '       ,   '); //*      국민연금                */
            Sql.Add('      ' + IntToStr(tss_CAREINS_MN) + '       ,   '); //*      의료보험료              */
            Sql.Add('      ' + IntToStr(tss_VILBNK_RPY) + '       ,   '); //*      마을금고상환            */
            Sql.Add('      ' + IntToStr(tss_UNFEE_DED) + '       ,   '); //*      노조회비                */
            Sql.Add('      ' + IntToStr(tss_DON_DED) + '       ,   '); //*      기숙사비                */
            Sql.Add('      ' + IntToStr(tss_LFUND_DED) + '       ,   '); //*      장기발전기금            */
            Sql.Add('      ' + IntToStr(tss_ASCN_DED) + '       ,   '); //*      간호협회비              */
            Sql.Add('      ' + IntToStr(tss_HAMSU_DED) + '       ,   '); //*      함수회비                */
            Sql.Add('      ' + IntToStr(tss_PARKI_DED) + '       ,   '); //*      주차요금                */
            Sql.Add('      ' + IntToStr(tss_BNKLN_DED) + '       ,   '); //*      은행대출상환            */
            Sql.Add('      ' + IntToStr(tss_DONAT_MONY) + '       ,   '); //*      기부금                  */
            Sql.Add('      ' + IntToStr(tss_OTH_TENNIS) + '       ,   '); //*      기타테니스              */
            Sql.Add('      ' + IntToStr(tss_OTH_DR) + '       ,   '); //*      기타의국                */
            Sql.Add('      ' + IntToStr(tss_OTH_INLAB) + '       ,   '); //*      기타내과임상            */
            Sql.Add('      ' + IntToStr(tss_OTH_D_MN1) + '       ,   '); //*      기타공제금액1           */
            Sql.Add('      ' + IntToStr(tss_OTH_D_MN2) + '       ,   '); //*      기타공제금액2           */
            Sql.Add('      ' + IntToStr(tss_DEPOSIT) + '       ,   '); //*      정산예치금              */
            Sql.Add('      ' + IntToStr(tss_BOOK_MAGA) + '       ,   '); //*      도서잡지대              */
            Sql.Add('      ' + IntToStr(tss_EMP_INS) + '       ,   '); //*      고용보험                */
            Sql.Add('      ' + IntToStr(tss_INDI_INS) + '       ,   '); //*      산재보험                */
            Sql.Add('      ' + IntToStr(tss_D_MONY_SUM) + '       ,   '); //*      공제액계                */
            Sql.Add('      ' + IntToStr(tss_PY_T_SUM) + '       ,   '); //*      급여총액                */
            Sql.Add('      ' + IntToStr(tss_NETINCOM) + '       ,   '); //*      실수령액                */
            Sql.Add('      ' + IntToStr(tss_CREDIT_FS) + '       ,   '); //*      채권가압류              */
            Sql.Add('      ' + IntToStr(tss_ONWTCH_MN) + '       ,   '); //*      당직비                  */
            Sql.Add('      ' + IntToStr(tss_TVAC_BON) + '       ,   '); //*      명절휴가비              */
            Sql.Add('      ' + IntToStr(tss_RSRCH_ALW) + '       ,   '); //*      연구보조비              */
            Sql.Add('      ' + IntToStr(tss_NT_TEACH_S) + '       ,   '); //*      국고교원보조            */
            Sql.Add('      ' + IntToStr(tss_FX_EDU_S) + '       ,   '); //*      정액교육지원비          */
            Sql.Add('      ' + IntToStr(tss_TEXT_RSRCH) + '       ,   '); //*      교재연구비              */
            Sql.Add('      ' + IntToStr(tss_PROF_RSRCH) + '       ,   '); //*      교수직연구비            */
            Sql.Add('      ' + IntToStr(tss_PROF_DENBN) + '       ,   '); //*      교수직치과성과급        */
            Sql.Add('      ' + IntToStr(tss_TVAC_WKALW) + '       ,   '); //*      명절근무수당            */
            Sql.Add('      ' + IntToStr(tss_SP_C_ALW) + '       ,   '); //*      별정직책수당            */
            Sql.Add('      ' + IntToStr(tss_SP_P_ALW) + '       ,   '); //*      별정업무보조수당        */
            Sql.Add('      ' + IntToStr(tss_SP_E_ALW) + '       ,   '); //*      별정전문직수당          */
            Sql.Add('      ' + IntToStr(tss_HEALTH_ALW) + '       ,   '); //*      통상임금                */
            Sql.Add('      ' + IntToStr(tss_NORMAL_SAL) + '       ,   '); //*      통상임금                */
            Sql.Add('      ' + '''' + Trim(tsa_CAREINS_NO) + '''     ,   '); //*      의료보험증번호          */
            Sql.Add('      ' + '''' + Trim(tsa_NPEN_GRCD) + '''     ,   '); //*      국민연금등급코드        */
            Sql.Add('      ' + IntToStr(tsa_NPEN_DCSN) + '       ,   '); //*      국민연금결정액          */
            Sql.Add('      ' + IntToStr(tsa_TEACH_NUM) + '       ,   '); //*      교원공제구좌수          */
            Sql.Add('      ' + '''' + Trim(tsa_PY_BNK_CD1) + '''     ,   '); //*      지급은행코드1           */
            Sql.Add('      ' + '''' + Trim(tsa_PY_BOOK_1) + '''     ,   '); //*      급여이체통장번호1       */
            Sql.Add('      ' + '''' + Trim(tsa_PY_BNK_CD2) + '''     ,   '); //*      지급은행코드2           */
            Sql.Add('      ' + '''' + Trim(tsa_PY_BOOK_2) + '''     ,   '); //*      급여이체통장번호2       */
            Sql.Add('      ' + FloatToStr(tsa_B_RATE) + '       ,   '); //*      상여지급율              */
            Sql.Add('      CONVERT(CHAR(8),GETDATE(),112),'); //*      수정일                  */
            Sql.Add('      ' + '''' + Trim(ID_WK) + '''         '); //*      수정자                  */
            Sql.Add('  )                               ');

         //SQLWriter( wADOQuery);
            ExecSql;
            wRc := commit_work(wADOQuery);
            wADOQuery.Destroy;
        except
            on E: Exception do
            begin
                g_error := TRUE;
                wRc := rollback_work(wADOQuery);
                wADOQuery.Destroy;
                ShowMessage('급여/상여 소급 실적 DB저장 error' + #13#10 + '[' + E.Message + ']');
            end;
        end;
    end;
end;


function update_gbsasoct_n(): Integer;
var
    i_return: Integer;
    wADOQuery: TADOQuery;
    sSql: string;
    wRc: Integer;
begin
    Result := 0;
    i_return := 0;

    i_NTMP1 := 0;

   //printf("\n급여/상여소급 실적 DB저장 시작 = %d, g_error = %d", sqlca.sqlcode, g_error );
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    wRc := begin_work(wADOQuery);

    with wADOQuery do
    begin
        try
            Close;
            Sql.Clear;
            Sql.Add('INSERT INTO  GBSASOCT             ');
            Sql.Add('  (                               ');
            Sql.Add('      PY_DT,                      '); //*[CHAR]        지급일자                */
            Sql.Add('      PY_CD,                      '); //*[CHAR]        지급코드                */
            Sql.Add('      HOSPI_CLS,                  '); //*[CHAR]        병원구분                */
            Sql.Add('      ID,                         '); //*[CHAR]        개인번호                */
            Sql.Add('      END_CLS,                    '); //*[CHAR]        마감여부                */
            Sql.Add('      JOBTYPE_CD,                 '); //*[CHAR]        직종코드                */
            Sql.Add('      NM,                         '); //*[CHAR]        성명                    */
            Sql.Add('      SSN,                        '); //*[CHAR]        주민등록번호            */
            Sql.Add('      JOBTYPE1_CD,                '); //*[CHAR]        직종구분                */
            Sql.Add('      POSRK_CD,                   '); //*[CHAR]        직급코드                */
            Sql.Add('      NEW_PYSTEP,                 '); //*[CHAR]        최신호봉                */
            Sql.Add('      OLD_PYSTEP,                 '); //*[CHAR]        구호봉                  */
            Sql.Add('      CU_DUTY_CD,                 '); //*[CHAR]        현재직책코드            */
            Sql.Add('      COST_UNT_CD,                '); //*[CHAR]        책임회계단위코드        */
            Sql.Add('      PYSTEP_DT,                  '); //*[CHAR]        현호봉승급기준일자      */
            Sql.Add('      IN_HOSPI_DT,                '); //*[CHAR]        입사일자                */
            Sql.Add('      ENTR_CLS_CD,                '); //*[CHAR]        발령구분코드            */
            Sql.Add('      OLD_ID,                     '); //*[CHAR]        이전개인번호            */
            Sql.Add('      RINSU_CP,                   '); //*[CHAR]        단체퇴직보험가입회사    */
            Sql.Add('      RINSU_NO,                   '); //*[CHAR]        단체퇴직보험가입번호    */
            Sql.Add('      RET_PEN_CP,                 '); //*[CHAR]        퇴직연금가입회사        */
            Sql.Add('      RET_PEN_NO,                 '); //*[CHAR]        퇴직연금가입번호        */
            Sql.Add('      PYBON_CLS,                  '); //*[CHAR]        급상여처리구분          */
            Sql.Add('      OTH_CLS,                    '); //*[CHAR]        기타처리구분            */
            Sql.Add('      SPSE,                       '); //*[CHAR]        배우자                  */
            Sql.Add('      DTAX_SPRT,                  '); //*[INT]         세공제부양가족          */
            Sql.Add('      SPRT,                       '); //*[INT]         부양가족                */
            Sql.Add('      ROLD_SPRT,                  '); //*[INT]         경로부양                */
            Sql.Add('      CRIPPLE,                    '); //*[INT]         장애자                  */
            Sql.Add('      F_HUSEH,                    '); //*[CHAR]        여자세대주              */
            Sql.Add('      NO_HOUSE,                   '); //*[CHAR]        무주택                  */
            Sql.Add('      DINCM_D,                    '); //*[CHAR]        맞벌이공제구분          */
            Sql.Add('      SPARE_1,                    '); //*[FLOAT]       예비1                   */
            Sql.Add('      SPARE_2,                    '); //*[FLOAT]       의료보험결정액                   */
            Sql.Add('      DUTY_ALWCD,                 '); //*[CHAR]        직책수당코드            */
            Sql.Add('      TECH_ALWCD,                 '); //*[CHAR]        기술수당코드            */
            Sql.Add('      JD_ALWCD,                   '); //*[CHAR]        전담수당코드            */   //2008-11-17
            Sql.Add('      MNTR_ALWCD,                 '); //*[CHAR]        출납수당코드            */
            Sql.Add('      SPEC_ALWCD,                 '); //*[CHAR]        별정수당코드            */
            Sql.Add('      SP_C_ALWCD,                 '); //*[CHAR]        별정직책수당코드        */
            Sql.Add('      SP_P_ALWCD,                 '); //*[CHAR]        별정업무보조수당코드    */
            Sql.Add('      SP_E_ALWCD,                 '); //*[CHAR]        별정전문직수당코드      */
            Sql.Add('      AUDT_ALWCD,                 '); //*[CHAR]        감사수당코드            */
            Sql.Add('      SEC_ALWCD,                  '); //*[CHAR]        비서수당코드            */
            Sql.Add('      LDR_ALWCD,                  '); //*[CHAR]        반장수당코드            */
            Sql.Add('      FXMN_ALWCD,                 '); //*[CHAR]        정액수당코드            */
            Sql.Add('      DNGR_ALWCD,                 '); //*[CHAR]        위험수당코드            */
            Sql.Add('      DWOO_ALWCD,                 '); //*[CHAR]        대우수당코드            */
            Sql.Add('      PRMT_ALWCD,                 '); //*[CHAR]        업무보조비코드          */
            Sql.Add('      OTH1_ALWCD,                 '); //*[CHAR]        기타수당코드1           */
            Sql.Add('      OTH2_ALWCD,                 '); //*[CHAR]        기타수당코드2           */
            Sql.Add('      OTH3_ALWCD,                 '); //*[CHAR]        기타수당코드3           */
            Sql.Add('      OTH4_ALWCD,                 '); //*[CHAR]        기타수당코드4           */
            Sql.Add('      OTH5_ALWCD,                 '); //*[CHAR]        기타수당코드5           */
            Sql.Add('      UNFEE_DEDCD,                '); //*[CHAR]        노조회비코드            */
            Sql.Add('      DON_DEDCD,                  '); //*[CHAR]        기숙사비코드            */
            Sql.Add('      LFUND_DEDCD,                '); //*[CHAR]        장기발전기금코드        */
            Sql.Add('      ASCN_DEDCD,                 '); //*[CHAR]        협회비코드              */
            Sql.Add('      HAMSU_DEDCD,                '); //*[CHAR]        함수회비코드            */
            Sql.Add('      PARKI_DEDCD,                '); //*[CHAR]        주차요금코드            */
            Sql.Add('      BNKLN_DEDCD,                '); //*[CHAR]        은행대출금코드          */
            Sql.Add('      TENI_DEDCD,                 '); //*[CHAR]        테니스회비코드          */
            Sql.Add('      DOCT_DEDCD,                 '); //*[CHAR]        의국회비코드            */
            Sql.Add('      IMMI_DEDCD,                 '); //*[CHAR]        내과,임상코드           */
            Sql.Add('      OTH1_DEDCD,                 '); //*[CHAR]        기타공제코드1           */
            Sql.Add('      OTH2_DEDCD,                 '); //*[CHAR]        기타공제코드2           */
            Sql.Add('      OTH3_DEDCD,                 '); //*[CHAR]        기타공제코드3           */
            Sql.Add('      OTH4_DEDCD,                 '); //*[CHAR]        기타공제코드4           */
            Sql.Add('      OTH5_DEDCD,                 '); //*[CHAR]        기타공제코드5           */
            Sql.Add('      MIDDLE_CLS,                 '); //*[CHAR]        중학학자금구분          */
            Sql.Add('      HIGH_CLS,                   '); //*[CHAR]        고교학자금구분          */
            Sql.Add('      UNIV_FEE,                   '); //*[FLOAT]       대학학자금              */
            Sql.Add('      WK_ABS_CLS,                 '); //*[CHAR]        근태예비                */
            Sql.Add('      WK_CUT_CLS,                 '); //*[CHAR]        근태감봉구분            */
            Sql.Add('      WK_CUT_FDT,                 '); //*[CHAR]        근태감봉시작일자        */
            Sql.Add('      WK_CUT_TDT,                 '); //*[CHAR]        근태감봉종료일자        */
            Sql.Add('      WK_SIC_CLS,                 '); //*[CHAR]        근태병가구분            */
            Sql.Add('      WK_SIC_FDT,                 '); //*[CHAR]        근태병가시작일자        */
            Sql.Add('      WK_SIC_TDT,                 '); //*[CHAR]        근태병가종료일자        */
            Sql.Add('      WK_SUS_CLS,                 '); //*[CHAR]        근태휴직구분            */
            Sql.Add('      WK_SUS_FDT,                 '); //*[CHAR]        근태휴직시작일자        */
            Sql.Add('      WK_SUS_TDT,                 '); //*[CHAR]        근태휴직종료일자        */
            Sql.Add('      WK_EDU_CLS,                 '); //*[CHAR]        근태연수구분            */
            Sql.Add('      WK_EDU_FDT,                 '); //*[CHAR]        근태연수시작일자        */
            Sql.Add('      WK_EDU_TDT,                 '); //*[CHAR]        근태연수종료일자        */
            Sql.Add('      WK_PA_CLS,                  '); //*[CHAR]        근태파견구분            */
            Sql.Add('      WK_PA_FDT,                  '); //*[CHAR]        근태파견시작일자        */
            Sql.Add('      WK_PA_TDT,                  '); //*[CHAR]        근태파견종료일자        */
            Sql.Add('      PA_PL_CLS,                  '); //*[CHAR]        파견지구분              */
            Sql.Add('      WK_SSP_CLS,                 '); //*[CHAR]        근태정직구분            */
            Sql.Add('      WK_SSP_FDT,                 '); //*[CHAR]        근태정직시작일자        */
            Sql.Add('      WK_SSP_TDT,                 '); //*[CHAR]        근태정직종료일자        */
            Sql.Add('      WK_OTH1,                    '); //*[CHAR]        근태기타근태코드1       */
            Sql.Add('      WK_OTH1_FDT,                '); //*[CHAR]        근태기타1시작일자       */
            Sql.Add('      WK_OTH1_TDT,                '); //*[CHAR]        근태기타1종료일자       */
            Sql.Add('      WK_OTH2,                    '); //*[CHAR]        근태기타근태코드2       */
            Sql.Add('      WK_OTH3,                    '); //*[CHAR]        근태기타근태코드3       */
            Sql.Add('      OT_HOL_WK,                  '); //*[INT]         특근휴근일수            */
            Sql.Add('      OT_HOL_TM,                  '); //*[INT]         특근휴근일수            */
            Sql.Add('      OT_OVR_TM,                  '); //*[INT]         특근시간외근무시간      */
            Sql.Add('      OT_NGT_TM,                  '); //*[INT]         특근야간근무시간        */
            Sql.Add('      OT_NORMAL,                  '); //*[INT]         특근통상야근            */
            Sql.Add('      OT_PTM_WTM,                 '); //*[INT]         특근시간제근무시간      */
            Sql.Add('      OT_PTM_OTM,                 '); //*[INT]         특근시간제시간외시간    */
            Sql.Add('      OT_TM1,                     '); //*[INT]         특근기타시간1           */
            Sql.Add('      OT_TM2,                     '); //*[INT]         특근기타시간2           */
            Sql.Add('      OT_TM3,                     '); //*[INT]         특근기타시간3           */
            Sql.Add('      OT_TM4,                     '); //*[INT]         특근기타시간4           */
            Sql.Add('      ABS_DAYS,                   '); //*[INT]         결근일수                */
            Sql.Add('      UNPAY_DAYS,                 '); //*[INT]         무급휴가일수                */
            Sql.Add('      RETRO_DAYS,                 '); //*[INT]         무급휴가일수                */
            Sql.Add('      D_LAZY_DAYS,                 '); //*[INT]         무급휴가일수                */
            Sql.Add('      ABS_ALW,                    '); //*[INT]         결근일수                */
            Sql.Add('      UNPAY_ALW,                  '); //*[INT]         무급휴가일수                */
            Sql.Add('      RETRO_ALW,                  '); //*[INT]         무급휴가일수                */
            Sql.Add('      D_LAZY_ALW,                  '); //*[INT]         무급휴가일수                */
            Sql.Add('      PYMT_HUND,                  '); //*[FLOAT]       본봉100%                */
            Sql.Add('      PYMT_BON,                   '); //*[FLOAT]       본봉                    */
            Sql.Add('      DUTY_ALW,                   '); //*[FLOAT]       직책수당                */
            Sql.Add('      JOB_ALW,                    '); //*[FLOAT]       직무수당                */
            Sql.Add('      TRT_ALW,                    '); //*[FLOAT]       진료수당                */
            Sql.Add('      PRTRT_ALW,                  '); //*[FLOAT]       지정진료수당            */
            Sql.Add('      TECH_ALW,                   '); //*[FLOAT]       기술수당                */
            Sql.Add('      JD_ALW,                     '); //*[FLOAT]       전담수당                */ // 2008-11-17
            Sql.Add('      MNTR_ALW,                   '); //*[FLOAT]       출납수당                */
            Sql.Add('      SPEC_ALW,                   '); //*[FLOAT]       별정수당                */
            Sql.Add('      AUDT_ALW,                   '); //*[FLOAT]       감사수당                */
            Sql.Add('      SEC_ALW,                    '); //*[FLOAT]       비서수당                */
            Sql.Add('      LDR_ALW,                    '); //*[FLOAT]       반장수당                */
            Sql.Add('      FXMN_ALW,                   '); //*[FLOAT]       정액수당                */
            Sql.Add('      LTERM_ALW,                  '); //*[FLOAT]       장기근속수당            */
            Sql.Add('      LVSPRT_ALW,                 '); //*[FLOAT]       가계보조수당            */
            Sql.Add('      MEAL_SPRT_M,                '); //*[FLOAT]       급식보조비              */
            Sql.Add('      TRAF_SPRT_M,                '); //*[FLOAT]       교통보조비              */
            Sql.Add('      FAMLY_ALW,                  '); //*[FLOAT]       가족수당                */
            Sql.Add('      DNGR_ALW,                   '); //*[FLOAT]       위험수당                */
            Sql.Add('      DWOO_ALW,                   '); //*[FLOAT]       대우수당                */
            Sql.Add('      OTH1_ALW,                   '); //*[FLOAT]       기타수당1               */
            Sql.Add('      OTH2_ALW,                   '); //*[FLOAT]       기타수당2               */
            Sql.Add('      OTH3_ALW,                   '); //*[FLOAT]       기타수당3               */
            Sql.Add('      OTH4_ALW,                   '); //*[FLOAT]       기타수당3               */
            Sql.Add('      OTH5_ALW,                   '); //*[FLOAT]       기타수당3               */
            Sql.Add('      BNS_ALW,                    '); //*[FLOAT]       기타수당3               */
            Sql.Add('      OTHER_PY1,                  '); //*[FLOAT]       기타지급1               */
            Sql.Add('      OTHER_PY2,                  '); //*[FLOAT]       기타지급2               */
            Sql.Add('      TEEN_FEE,                   '); //*[FLOAT]       중고학자금              */
            Sql.Add('      UNIV_SPRT,                  '); //*[FLOAT]       대학학비보조            */
            Sql.Add('      PRMT_ALW,                   '); //*[FLOAT]       업무보조비              */
            Sql.Add('      HOLI_ALW,                   '); //*[FLOAT]       휴일근무수당            */
            Sql.Add('      OT_ALW,                     '); //*[FLOAT]       시간외수당              */
            Sql.Add('      NGT_ALW,                    '); //*[FLOAT]       야간근무수당            */
            Sql.Add('      NNGT_ALW,                   '); //*[FLOAT]       통상야근수당            */
            Sql.Add('      PTM_PTMPY,                  '); //*[FLOAT]       시간제시간급            */
            Sql.Add('      PTM_PMMPY,                  '); //*[FLOAT]       시간제시간급            */
            Sql.Add('      PTM_OTPY,                   '); //*[FLOAT]       시간제ＯＴ수당          */
            Sql.Add('      BNS,                        '); //*[FLOAT]       상여금                  */
            Sql.Add('      SPC_BNS,                    '); //*[FLOAT]       특별상여금              */
            Sql.Add('      PTRAIN_MN,                  '); //*[FLOAT]       체력단련비              */
            Sql.Add('      ATT_ALW,                    '); //*[FLOAT]       정근수당                */
            Sql.Add('      INCNTIV,                    '); //*[FLOAT]       성과급                  */
            Sql.Add('      NOREST_ALW,                 '); //*[FLOAT]       연월차수당              */
            Sql.Add('      PY_GATAX,                   '); //*[FLOAT]       급여갑근세              */
            Sql.Add('      PY_TAX_D,                   '); //*[FLOAT]       급여세액공제            */
            Sql.Add('      PY_FUND_MN,                 '); //*[FLOAT]       급여기금출연금          */
            Sql.Add('      PY_GATAX_C,                 '); //*[FLOAT]       갑근세징수액            */
            Sql.Add('      PY_RES_TAX,                 '); //*[FLOAT]       급여주민세              */
            Sql.Add('      BNS_GATAX,                  '); //*[FLOAT]       상여갑근세              */
            Sql.Add('      BNS_TAX_D,                  '); //*[FLOAT]       상여세액공제            */
            Sql.Add('      BNS_FUND_MN,                '); //*[FLOAT]       상여기금출연            */
            Sql.Add('      BNS_GATAX_C,                '); //*[FLOAT]       상여갑근세징수          */
            Sql.Add('      BNS_RES_TAX,                '); //*[FLOAT]       상여주민세              */
            Sql.Add('      JAEH_SVG,                   '); //*[FLOAT]       재형저축                */
            Sql.Add('      WKER_SVG,                   '); //*[FLOAT]       근로자장기저축          */
            Sql.Add('      RURAL_TAX,                  '); //*[FLOAT]       농어촌특별세            */
            Sql.Add('      EXEMPT,                     '); //*[FLOAT]       비과세                  */
            Sql.Add('      TEACH_MN,                   '); //*[FLOAT]       교원공제금              */
            Sql.Add('      TEACH_LND,                  '); //*[FLOAT]       교원공제대출            */
            Sql.Add('      NPEN_MONY,                  '); //*[FLOAT]       국민연금                */
            Sql.Add('      CAREINS_MN,                 '); //*[FLOAT]       의료보험료              */
            Sql.Add('      VILBNK_RPY,                 '); //*[FLOAT]       마을금고상환            */
            Sql.Add('      UNFEE_DED,                  '); //*[FLOAT]       노조회비                */
            Sql.Add('      DON_DED,                    '); //*[FLOAT]       기숙사비                */
            Sql.Add('      LFUND_DED,                  '); //*[FLOAT]       장기발전기금            */
            Sql.Add('      ASCN_DED,                   '); //*[FLOAT]       간호협회비              */
            Sql.Add('      HAMSU_DED,                  '); //*[FLOAT]       함수회비                */
            Sql.Add('      PARKI_DED,                  '); //*[FLOAT]       주차요금                */
            Sql.Add('      BNKLN_DED,                  '); //*[FLOAT]       은행대출상환            */
            Sql.Add('      DONAT_MONY,                 '); //*[FLOAT]       기부금                  */
            Sql.Add('      OTH_TENNIS,                 '); //*[FLOAT]       기타테니스              */
            Sql.Add('      OTH_DR,                     '); //*[FLOAT]       기타의국                */
            Sql.Add('      OTH_INLAB,                  '); //*[FLOAT]       기타내과임상            */
            Sql.Add('      OTH_D_MN1,                  '); //*[FLOAT]       기타공제금액1           */
            Sql.Add('      OTH_D_MN2,                  '); //*[FLOAT]       기타공제금액2           */
            Sql.Add('      DEPOSIT,                    '); //*[FLOAT]       정산예치금              */
            Sql.Add('      BOOK_MAGA,                  '); //*[FLOAT]       도서잡지대              */
            Sql.Add('      EMP_INS,                    '); //*[FLOAT]       고용보험                */
            Sql.Add('      INDI_INS,                   '); //*[FLOAT]       산재보험                */
            Sql.Add('      D_MONY_SUM,                 '); //*[FLOAT]       공제액계                */
            Sql.Add('      PY_T_SUM,                   '); //*[FLOAT]       급여총액                */
            Sql.Add('      NETINCOM,                   '); //*[FLOAT]       실수령액                */
            Sql.Add('      CREDIT_FS,                  '); //*[FLOAT]       채권가압류              */
            Sql.Add('      ONWTCH_MN,                  '); //*[FLOAT]       당직비                  */
            Sql.Add('      TVAC_BON,                   '); //*[FLOAT]       명절휴가비              */
            Sql.Add('      STVAC_BON,                   '); //*[FLOAT]       명절휴가비              */
            Sql.Add('      RSRCH_ALW,                  '); //*[FLOAT]       연구보조비              */
            Sql.Add('      NT_TEACH_S,                 '); //*[FLOAT]       국고교원보조            */
            Sql.Add('      FX_EDU_S,                   '); //*[FLOAT]       정액교육지원비          */
            Sql.Add('      TEXT_RSRCH,                 '); //*[FLOAT]       교재연구비              */
            Sql.Add('      PROF_RSRCH,                 '); //*[FLOAT]       교수직연구비            */
            Sql.Add('      PROF_DENBN,                 '); //*[FLOAT]       교수직치과성과급        */
            Sql.Add('      TVAC_WKALW,                 '); //*[FLOAT]       명절근무수당            */
            Sql.Add('      SP_C_ALW,                   '); //*[FLOAT]       별정직책수당            */
            Sql.Add('      SP_P_ALW,                   '); //*[FLOAT]       별정업무보조수당        */
            Sql.Add('      SP_E_ALW,                   '); //*[FLOAT]       별정전문직수당          */
            Sql.Add('      HEALTH_ALW,                   '); //*[FLOAT]       별정전문직수당          */
            Sql.Add('      NORMAL_SAL,                 '); //*[FLOAT]       통상임금                */
            Sql.Add('      CAREINS_NO,                 '); //*[CHAR]        의료보험증번호          */
            Sql.Add('      NPEN_GRCD,                  '); //*[CHAR]        국민연금등급코드        */
            Sql.Add('      NPEN_DCSN,                  '); //*[FLOAT]       국민연금결정액          */
            Sql.Add('      TEACH_NUM,                  '); //*[INT]         교원공제구좌수          */
            Sql.Add('      RCV_AMT,                    '); //*[INT]         교원공제구좌수          */
            Sql.Add('      PY_BNK_CD1,                 '); //*[CHAR]        지급은행코드1           */
            Sql.Add('      PY_BOOK_1,                  '); //*[CHAR]        급여이체통장번호1       */
            Sql.Add('      PY_BNK_CD2,                 '); //*[CHAR]        지급은행코드2           */
            Sql.Add('      PY_BOOK_2,                  '); //*[CHAR]        급여이체통장번호2       */
            Sql.Add('      B_RATE,                     '); //*[FLOAT]       상여지급율              */
            Sql.Add('      EDIT_DT,                    '); //*[CHAR]        수정일                  */
            Sql.Add('      EDIT_ID                     '); //*[CHAR]        수정자                  */
            Sql.Add('  )                               ');
            Sql.Add('  VALUES                          ');
            Sql.Add('  (                               ');
            Sql.Add('      ' + '''' + Trim(PAY_DT)               + '''               ,   '); //*P  급여 지급 년월일           */
            Sql.Add('      ' + '''' + Trim(PAY_CD)               + '''               ,   '); //*P  급/상여 구분               */
            Sql.Add('      ''1''                                                     ,   '); //*P     급여 지급 병원          */
            Sql.Add('      ' + '''' + Trim(tsa_ID)               + '''               ,   '); //*P     개인번호                */
            Sql.Add('      ''N''                                                     ,   '); //*      마감여부                */
            Sql.Add('      ' + '''' + Trim(tsa_JOBTYPE_CD)       + '''               ,   '); //*      직종코드                */
            Sql.Add('      ' + '''' + Trim(tsa_NM)               + '''               ,   '); //*      성명                    */
            Sql.Add('      ' + '''' + Trim(tsa_SSN)              + '''               ,   '); //*      주민등록번호            */
            Sql.Add('      ' + '''' + Trim(tsa_JOBTYPE1_CD)      + '''               ,   '); //*      직종구분                */
            Sql.Add('      ' + '''' + Trim(tsa_POSRK_CD)         + '''               ,   '); //*      직급코드                */
            Sql.Add('      ' + '''' + Trim(tsa_NEW_PYSTEP)       + '''               ,   '); //*      최신호봉                */
            Sql.Add('      ' + '''' + Trim(tsa_OLD_PYSTEP)       + '''               ,   '); //*      구호봉                  */
            Sql.Add('      ' + '''' + Trim(tsa_CU_DUTY_CD)       + '''               ,   '); //*      현재직책코드            */
            Sql.Add('      ' + '''' + Trim(tsa_COST_UNT_CD)      + '''               ,   '); //*      책임회계단위코드        */
            Sql.Add('      ' + '''' + Trim(tsa_PYSTEP_DT)        + '''               ,   '); //*      현호봉승급기준일자      */
            Sql.Add('      ' + '''' + Trim(tsa_IN_HOSPI_DT)      + '''               ,   '); //*      입사일자                */
            Sql.Add('      ' + '''' + Trim(tsa_ENTR_CLS_CD)      + '''               ,   '); //*      발령구분코드            */
            Sql.Add('      ' + '''' + Trim(tsa_OLD_ID)           + '''               ,   '); //*      이전개인번호            */
            Sql.Add('      ' + '''' + Trim(tsa_RINSU_CP)         + '''               ,   '); //*      단체퇴직보험가입회사    */
            Sql.Add('      ' + '''' + Trim(tsa_RINSU_NO)         + '''               ,   '); //*      단체퇴직보험가입번호    */
            Sql.Add('      ' + '''' + Trim(tsa_RET_PEN_CP)       + '''               ,   '); //*      퇴직연금가입회사        */
            Sql.Add('      ' + '''' + Trim(tsa_RET_PEN_NO)       + '''               ,   '); //*      퇴직연금가입번호        */
            Sql.Add('      ' + '''' + Trim(tsa_PYBON_CLS)        + '''               ,   '); //*      급상여처리구분          */
            Sql.Add('      ' + '''' + Trim(tsa_OTH_CLS)          + '''               ,   '); //*      기타처리구분            */
//            Sql.Add('      ' + '''' + Trim(tsa_SPSE) + '''            ,   '); //*      배우자                  */
            Sql.Add('      ' + '''' + Trim(tsa_SPSE)             + '''               ,   '); //*      배우자                  */
            Sql.Add('      ' + IntToStr(tsa_DTAX_SPRT)           + '                 ,   '); //*      세공제부양가족          */
//            Sql.Add('      ' + IntToStr(tsa_SPRT) + '       ,   '); //*      부양가족                */
            Sql.Add('      ' + IntToStr(tsa_SPRT)                + '                 ,   '); //*      부양가족                */
            Sql.Add('      ' + IntToStr(tsa_ROLD_SPRT)           + '                 ,   '); //*      경로부양                */
            Sql.Add('      ' + IntToStr(tsa_CRIPPLE)             + '                 ,   '); //*      장애자                  */
            Sql.Add('      ' + '''' + Trim(tsa_F_HUSEH)          + '''               ,   '); //*      여자세대주              */
            Sql.Add('      ' + '''' + Trim(tsa_NO_HOUSE)         + '''               ,   '); //*      무주택                  */
            Sql.Add('      ' + '''' + Trim(tsa_DINCME_D)         + '''               ,   '); //*      맞벌이공제구분          */
            Sql.Add('      ' + IntToStr(tsa_SPARE_1)             + '                 ,   '); //*      예비1                   */
            Sql.Add('      ' + IntToStr(tsa_SPARE_2)             + '                 ,   '); //*      의료보험결정액                   */
            Sql.Add('      ' + '''' + Trim(tsa_DUTY_ALWCD)       + '''               ,   '); //*      직책수당코드            */
            Sql.Add('      ' + '''' + Trim(tsa_TECH_ALWCD)       + '''               ,   '); //*      기술수당코드            */
            Sql.Add('      ' + '''' + Trim(tsa_JD_ALWCD)         + '''               ,   '); //*      전담수당코드            */
            Sql.Add('      ' + '''' + Trim(tsa_MNTR_ALWCD)       + '''               ,   '); //*      출납수당코드            */
            Sql.Add('      ' + '''' + Trim(tsa_SPEC_ALWCD)       + '''               ,   '); //*      별정수당코드            */
            Sql.Add('      ' + '''' + Trim(tsa_SP_C_ALWCD)       + '''               ,   '); //*      별정직책수당코드        */
            Sql.Add('      ' + '''' + Trim(tsa_SP_P_ALWCD)       + '''               ,   '); //*      별정업무보조수당코드    */
            Sql.Add('      ' + '''' + Trim(tsa_SP_E_ALWCD)       + '''               ,   '); //*      별정전문직수당코드      */
            Sql.Add('      ' + '''' + Trim(tsa_AUDT_ALWCD)       + '''               ,   '); //*      감사수당코드            */
            Sql.Add('      ' + '''' + Trim(tsa_SEC_ALWCD)        + '''               ,   '); //*      비서수당코드            */
            Sql.Add('      ' + '''' + Trim(tsa_LDR_ALWCD)        + '''               ,   '); //*      반장수당코드            */
            Sql.Add('      ' + '''' + Trim(tsa_FXMN_ALWCD)       + '''               ,   '); //*      정액수당코드            */
            Sql.Add('      ' + '''' + Trim(tsa_DNGR_ALWCD)       + '''               ,   '); //*      위험수당코드            */
            Sql.Add('      ' + '''' + Trim(tsa_DWOO_ALWCD)       + '''               ,   '); //*      대우수당코드            */
            Sql.Add('      ' + '''' + Trim(tsa_PRMT_ALWCD)       + '''               ,   '); //*      업무보조비코드          */
            Sql.Add('      ' + '''' + Trim(tsa_OTH1_ALWCD)       + '''               ,   '); //*      기타수당코드1           */
            Sql.Add('      ' + '''' + Trim(tsa_OTH2_ALWCD)       + '''               ,   '); //*      기타수당코드2           */
            Sql.Add('      ' + '''' + Trim(tsa_OTH3_ALWCD)       + '''               ,   '); //*      기타수당코드3           */
            Sql.Add('      ' + '''' + Trim(tsa_OTH4_ALWCD)       + '''               ,   '); //*      기타수당코드4           */
            Sql.Add('      ' + '''' + Trim(tsa_OTH5_ALWCD)       + '''               ,   '); //*      기타수당코드5           */
            Sql.Add('      ' + '''' + Trim(tsa_UNFEE_DEDCD)      + '''               ,   '); //*      노조회비코드            */
            Sql.Add('      ' + '''' + Trim(tsa_DON_DEDCD)        + '''               ,   '); //*      기숙사비코드            */
            Sql.Add('      ' + '''' + Trim(tsa_LFUND_DEDCD)      + '''               ,   '); //*      장기발전기금코드        */
            Sql.Add('      ' + '''' + Trim(tsa_ASCN_DEDCD)       + '''               ,   '); //*      협회비코드              */
            Sql.Add('      ' + '''' + Trim(tsa_HAMSU_DEDCD)      + '''               ,   '); //*      함수회비코드            */
            Sql.Add('      ' + '''' + Trim(tsa_PARKI_DEDCD)      + '''               ,   '); //*      주차요금코드            */
            Sql.Add('      ' + '''' + Trim(tsa_BNKLN_DEDCD)      + '''               ,   '); //*      은행대출금코드          */
            Sql.Add('      ' + '''' + Trim(tsa_TENI_DEDCD)       + '''               ,   '); //*      테니스회비코드          */
            Sql.Add('      ' + '''' + Trim(tsa_DOCT_DEDCD)       + '''               ,   '); //*      의국회비코드            */
            Sql.Add('      ' + '''' + Trim(tsa_IMMI_DEDCD)       + '''               ,   '); //*      내과임상공제코드        */
            Sql.Add('      ' + '''' + Trim(tsa_OTH1_DEDCD)       + '''               ,   '); //*      기타공제코드1           */
            Sql.Add('      ' + '''' + Trim(tsa_OTH2_DEDCD)       + '''               ,   '); //*      기타공제코드2           */
            Sql.Add('      ' + '''' + Trim(tsa_OTH3_DEDCD)       + '''               ,   '); //*      기타공제코드3           */
            Sql.Add('      ' + '''' + Trim(tsa_OTH4_DEDCD)       + '''               ,   '); //*      기타공제코드4           */
            Sql.Add('      ' + '''' + Trim(tsa_OTH5_DEDCD)       + '''               ,   '); //*      기타공제코드5           */
            Sql.Add('      ' + '''' + Trim(tsa_MIDDLE_CLS)       + '''               ,   '); //*      중학학자금구분          */
            Sql.Add('      ' + '''' + Trim(tsa_HIGH_CLS)         + '''               ,   '); //*      고교학자금구분          */
            Sql.Add('      ' + IntToStr(tsa_UNIV_FEE)            + '                 ,   '); //*      대학학자금              */
            Sql.Add('      ' + '''' + Trim(tsa_WK_ABS_CLS)       + '''               ,   '); //*      근태예비                */
            Sql.Add('      ' + '''' + Trim(tsa_WK_CUT_CLS)       + '''               ,   '); //*      근태감봉구분            */
            Sql.Add('      ' + '''' + Trim(tsa_WK_CUT_FDT)       + '''               ,   '); //*      근태감봉시작일자        */
            Sql.Add('      ' + '''' + Trim(tsa_WK_CUT_TDT)       + '''               ,   '); //*      근태감봉종료일자        */
            Sql.Add('      ' + '''' + Trim(tsa_WK_SIC_CLS)       + '''               ,   '); //*      근태병가구분            */
            Sql.Add('      ' + '''' + Trim(tsa_WK_SIC_FDT)       + '''               ,   '); //*      근태병가시작일자        */
            Sql.Add('      ' + '''' + Trim(tsa_WK_SIC_TDT)       + '''               ,   '); //*      근태병가종료일자        */
            Sql.Add('      ' + '''' + Trim(tsa_WK_SUS_CLS)       + '''               ,   '); //*      근태휴직구분            */
            Sql.Add('      ' + '''' + Trim(tsa_WK_SUS_FDT)       + '''               ,   '); //*      근태휴직시작일자        */
            Sql.Add('      ' + '''' + Trim(tsa_WK_SUS_TDT)       + '''               ,   '); //*      근태휴직종료일자        */
            Sql.Add('      ' + '''' + Trim(tsa_WK_EDU_CLS)       + '''               ,   '); //*      근태연수구분            */
            Sql.Add('      ' + '''' + Trim(tsa_WK_EDU_FDT)       + '''               ,   '); //*      근태연수시작일자        */
            Sql.Add('      ' + '''' + Trim(tsa_WK_EDU_TDT)       + '''               ,   '); //*      근태연수종료일자        */
            Sql.Add('      ' + '''' + Trim(tsa_WK_PA_CLS)        + '''               ,   '); //*      근태파견구분            */
            Sql.Add('      ' + '''' + Trim(tsa_WK_PA_FDT)        + '''               ,   '); //*      근태파견시작일자        */
            Sql.Add('      ' + '''' + Trim(tsa_WK_PA_TDT)        + '''               ,   '); //*      근태파견종료일자        */
            Sql.Add('      ' + '''' + Trim(tsa_PA_PL_CLS)        + '''               ,   '); //*      파견지구분              */
            Sql.Add('      ' + '''' + Trim(tsa_WK_SSP_CLS)       + '''               ,   '); //*      근태정직구분            */
            Sql.Add('      ' + '''' + Trim(tsa_WK_SSP_FDT)       + '''               ,   '); //*      근태정직시작일자        */
            Sql.Add('      ' + '''' + Trim(tsa_WK_SSP_TDT)       + '''               ,   '); //*      근태정직종료일자        */
            Sql.Add('      ' + '''' + Trim(tsa_WK_OTH1)          + '''               ,   '); //*      근태기타근태코드1       */
            Sql.Add('      ' + '''' + Trim(tsa_WK_OTH1_FDT)      + '''               ,   '); //*      근태기타1시작일자       */
            Sql.Add('      ' + '''' + Trim(tsa_WK_OTH1_TDT)      + '''               ,   '); //*      근태기타1종료일자       */
            Sql.Add('      ' + '''' + Trim(tsa_WK_OTH2)          + '''               ,   '); //*      근태기타근태코드2       */
            Sql.Add('      ' + '''' + Trim(tsa_WK_OTH3)          + '''               ,   '); //*      근태기타근태코드3       */
            Sql.Add('      ' + IntToStr(tsa_OT_HOL_WK)           + '                 ,   '); //*      특근휴근일수            */
            Sql.Add('      ' + IntToStr(tsa_OT_HOL_TM)           + '                 ,   '); //*      특근휴근근무시간            */
            Sql.Add('      ' + IntToStr(tsa_OT_OVR_TM)           + '                 ,   '); //*      특근시간외근무시간      */
            Sql.Add('      ' + IntToStr(tsa_OT_NGT_TM)           + '                 ,   '); //*      특근야간근무시간        */
            Sql.Add('      ' + IntToStr(tsa_OT_NORMAL)           + '                 ,   '); //*      특근통상야근            */
            Sql.Add('      ' + FloatToStr(tsa_OT_PTM_WTM)        + '                 ,   '); //*      특근시간제근무시간      */
            Sql.Add('      ' + IntToStr(tsa_OT_PTM_OTM)          + '                 ,   '); //*      특근시간제시간외시간    */
            Sql.Add('      ' + IntToStr(tsa_OT_TM1)              + '                 ,   '); //*      특근명절근무시간        */
            Sql.Add('      ' + IntToStr(tsa_OT_TM2)              + '                 ,   '); //*      특근시간제주휴일시간    */
            Sql.Add('      ' + IntToStr(tsa_OT_TM3)              + '                 ,   '); //*      특근기타시간3           */
            Sql.Add('      ' + IntToStr(tsa_OT_TM4)              + '                 ,   '); //*      특근기타시간4           */
            Sql.Add('      ' + IntToStr(tsa_ABS_DAYS)            + '                 ,   '); //*      결근일수                */
            Sql.Add('      ' + IntToStr(tsa_UNPAY_DAYS)          + '                 ,   '); //*      무급휴가일수                */
            Sql.Add('      ' + IntToStr(tsa_RETRO_DAYS)          + '                 ,   '); //*      무급휴가일수                */
            Sql.Add('      ' + IntToStr(tsa_D_LAZY_DAYS)          + '                 ,   '); //*      무급휴가일수                */
            Sql.Add('      ' + IntToStr(tss_ABS_ALW)             + '                 ,   '); //*      무급휴가일수                */
            Sql.Add('      ' + IntToStr(tss_UNPAY_ALW)           + '                 ,   '); //*      무급휴가일수                */
            Sql.Add('      ' + IntToStr(tss_RETRO_ALW)           + '                 ,   '); //*      무급휴가일수                */
            Sql.Add('      ' + IntToStr(tss_D_LAZY_ALW)           + '                 ,   '); //*      무급휴가일수                */
            Sql.Add('      ' + IntToStr(tss_PYMT_HUND)           + '                 ,   '); //*      본봉100%                */
            Sql.Add('      ' + IntToStr(tss_PYMT_BON)            + '                 ,   '); //*      본봉                    */
            Sql.Add('      ' + IntToStr(tss_DUTY_ALW)            + '                 ,   '); //*      직책수당                */
            Sql.Add('      ' + IntToStr(tss_JOB_ALW)             + '                 ,   '); //*      직무수당                */
            Sql.Add('      ' + IntToStr(tss_TRT_ALW)             + '                 ,   '); //*      진료수당                */
            Sql.Add('      ' + IntToStr(tss_PRTRT_ALW)           + '                 ,   '); //*      지정진료수당            */
            Sql.Add('      ' + IntToStr(tss_TECH_ALW)            + '                 ,   '); //*      기술수당                */
            Sql.Add('      ' + IntToStr(tss_JD_ALW)              + '                 ,   '); //*      전담수당                */ // 2008-11-17
            Sql.Add('      ' + IntToStr(tss_MNTR_ALW)            + '                 ,   '); //*      출납수당                */
            Sql.Add('      ' + IntToStr(tss_SPEC_ALW)            + '                 ,   '); //*      별정수당                */
            Sql.Add('      ' + IntToStr(tss_AUDT_ALW)            + '                 ,   '); //*      감사수당                */
            Sql.Add('      ' + IntToStr(tss_SEC_ALW)             + '                 ,   '); //*      비서수당                */
            Sql.Add('      ' + IntToStr(tss_LDR_ALW)             + '                 ,   '); //*      반장수당                */
            Sql.Add('      ' + IntToStr(tss_FXMN_ALW)            + '                 ,   '); //*      정액수당                */
            Sql.Add('      ' + IntToStr(tss_LTERM_ALW)           + '                 ,   '); //*      장기근속수당            */
            Sql.Add('      ' + IntToStr(tss_LVSPRT_ALW)          + '                 ,   '); //*      가계보조수당            */
            Sql.Add('      ' + IntToStr(tss_MEAL_SPRT_M)         + '                 ,   '); //*      급식보조비              */
            Sql.Add('      ' + IntToStr(tss_TRAF_SPRT_M)         + '                 ,   '); //*      교통보조비              */
            Sql.Add('      ' + IntToStr(tss_FAMLY_ALW)           + '                 ,   '); //*      가족수당                */
            Sql.Add('      ' + IntToStr(tss_DNGR_ALW)            + '                 ,   '); //*      위험수당                */
            Sql.Add('      ' + IntToStr(tss_DWOO_ALW)            + '                 ,   '); //*      대우수당                */
            Sql.Add('      ' + IntToStr(tss_OTH1_ALW)            + '                 ,   '); //*      기타수당1               */
            Sql.Add('      ' + IntToStr(tss_OTH2_ALW)            + '                 ,   '); //*      기타수당2               */
            Sql.Add('      ' + IntToStr(tss_OTH3_ALW)            + '                 ,   '); //*      기타수당3               */
            Sql.Add('      ' + IntToStr(tss_OTH4_ALW)            + '                 ,   '); //*      기타수당3               */
            Sql.Add('      ' + IntToStr(tss_OTH5_ALW)            + '                 ,   '); //*      기타수당3               */
            Sql.Add('      ' + IntToStr(tss_BNS_ALW)             + '                 ,   '); //*      상여수당3               */
            Sql.Add('      ' + IntToStr(tss_OTHER_PY1)           + '                 ,   '); //*      기타지급1               */
            Sql.Add('      ' + IntToStr(tss_OTHER_PY2)           + '                 ,   '); //*      기타지급2               */
            Sql.Add('      ' + IntToStr(tss_TEEN_FEE)            + '                 ,   '); //*      중고학자금              */
            Sql.Add('      ' + IntToStr(tss_UNIV_SPRT)           + '                 ,   '); //*      대학학비보조            */
            Sql.Add('      ' + IntToStr(tss_PRMT_ALW)            + '                 ,   '); //*      업무보조비              */
            Sql.Add('      ' + IntToStr(tss_HOLI_ALW)            + '                 ,   '); //*      휴일근무수당            */
            Sql.Add('      ' + IntToStr(tss_OT_ALW)              + '                 ,   '); //*      시간외수당              */
            Sql.Add('      ' + IntToStr(tss_NGT_ALW)             + '                 ,   '); //*      야간근무수당            */
            Sql.Add('      ' + IntToStr(tss_NNGT_ALW)            + '                 ,   '); //*      통상야근수당            */
            Sql.Add('      ' + IntToStr(tss_PTM_PTMPY)           + '                 ,   '); //*      시간제시간급            */
            Sql.Add('      ' + IntToStr(tss_PTM_PMMPY)           + '                 ,   '); //*      시간제시간급            */
            Sql.Add('      ' + IntToStr(tss_PTM_OTPY)            + '                 ,   '); //*      시간제ＯＴ수당          */
            Sql.Add('      ' + IntToStr(tss_BNS)                 + '                 ,   '); //*      상여금                  */
            Sql.Add('      ' + IntToStr(tss_SPC_BNS)             + '                 ,   '); //*      특별상여금              */
            Sql.Add('      ' + IntToStr(tss_PTRAIN_MN)           + '                 ,   '); //*      체력단련비              */
            Sql.Add('      ' + IntToStr(tss_ATT_ALW)             + '                 ,   '); //*      정근수당                */
            Sql.Add('      ' + IntToStr(tss_INCNTIV)             + '                 ,   '); //*      성과급                  */
            Sql.Add('      ' + IntToStr(tss_NOREST_ALW)          + '                 ,   '); //*      연월차수당              */
            Sql.Add('      ' + IntToStr(tss_PY_GATAX)            + '                 ,   '); //*      급여갑근세              */
            Sql.Add('      ' + IntToStr(tss_PY_TAX_D)            + '                 ,   '); //*      급여세액공제            */
            Sql.Add('      ' + IntToStr(tss_PY_FUND_MN)          + '                 ,   '); //*      급여기금출연금          */
            Sql.Add('      ' + IntToStr(tss_PY_GATAX_C)          + '                 ,   '); //*      갑근세징수액            */
            Sql.Add('      ' + IntToStr(tss_PY_RES_TAX)          + '                 ,   '); //*      급여주민세              */
            Sql.Add('      ' + IntToStr(tss_BNS_GATAX)           + '                 ,   '); //*      상여갑근세              */
            Sql.Add('      ' + IntToStr(tss_BNS_TAX_D)           + '                 ,   '); //*      상여세액공제            */
            Sql.Add('      ' + IntToStr(tss_BNS_FUND_MN)         + '                 ,   '); //*      상여기금출연            */
            Sql.Add('      ' + IntToStr(tss_BNS_GATAX_C)         + '                 ,   '); //*      상여갑근세징수          */
            Sql.Add('      ' + IntToStr(tss_BNS_RES_TAX)         + '                 ,   '); //*      상여주민세              */
            Sql.Add('      ' + IntToStr(tss_JAEH_SVG)            + '                 ,   '); //*      재형저축                */
            Sql.Add('      ' + IntToStr(tss_WKER_SVG)            + '                 ,   '); //*      근로자장기저축          */
            Sql.Add('      ' + IntToStr(tss_RURAL_TAX)           + '                 ,   '); //*      농어촌특별세            */
            Sql.Add('      ' + IntToStr(tss_EXEMPT)              + '                 ,   '); //*      비과세                  */
            Sql.Add('      ' + IntToStr(tss_TEACH_MN)            + '                 ,   '); //*      교원공제금              */
            Sql.Add('      ' + IntToStr(tss_TEACH_LND)           + '                 ,   '); //*      교원공제대출            */
            Sql.Add('      ' + IntToStr(tss_NPEN_MONY)           + '                 ,   '); //*      국민연금                */
            Sql.Add('      ' + IntToStr(tss_CAREINS_MN)          + '                 ,   '); //*      의료보험료              */
            Sql.Add('      ' + IntToStr(tss_VILBNK_RPY)          + '                 ,   '); //*      마을금고상환            */
            Sql.Add('      ' + IntToStr(tss_UNFEE_DED)           + '                 ,   '); //*      노조회비                */
            Sql.Add('      ' + IntToStr(tss_DON_DED)             + '                 ,   '); //*      기숙사비                */
            Sql.Add('      ' + IntToStr(tss_LFUND_DED)           + '                 ,   '); //*      장기발전기금            */
            Sql.Add('      ' + IntToStr(tss_ASCN_DED)            + '                 ,   '); //*      간호협회비              */
            Sql.Add('      ' + IntToStr(tss_HAMSU_DED)           + '                 ,   '); //*      함수회비                */
            Sql.Add('      ' + IntToStr(tss_PARKI_DED)           + '                 ,   '); //*      주차요금                */
            Sql.Add('      ' + IntToStr(tss_BNKLN_DED)           + '                 ,   '); //*      은행대출상환            */
            Sql.Add('      ' + IntToStr(tss_DONAT_MONY)          + '                 ,   '); //*      기부금                  */
            Sql.Add('      ' + IntToStr(tss_OTH_TENNIS)          + '                 ,   '); //*      기타테니스              */
            Sql.Add('      ' + IntToStr(tss_OTH_DR)              + '                 ,   '); //*      기타의국                */
            Sql.Add('      ' + IntToStr(tss_OTH_INLAB)           + '                 ,   '); //*      기타내과임상            */
            Sql.Add('      ' + IntToStr(tss_OTH_D_MN1)           + '                 ,   '); //*      기타공제금액1           */
            Sql.Add('      ' + IntToStr(tss_OTH_D_MN2)           + '                 ,   '); //*      기타공제금액2           */
            Sql.Add('      ' + IntToStr(tss_DEPOSIT)             + '                 ,   '); //*      정산예치금              */
            Sql.Add('      ' + IntToStr(tss_BOOK_MAGA)           + '                 ,   '); //*      도서잡지대              */
            Sql.Add('      ' + IntToStr(tss_EMP_INS)             + '                 ,   '); //*      고용보험                */
            Sql.Add('      ' + IntToStr(tss_INDI_INS)            + '                 ,   '); //*      산재보험                */
            Sql.Add('      ' + IntToStr(tss_D_MONY_SUM)          + '                 ,   '); //*      공제액계                */
            Sql.Add('      ' + IntToStr(tss_PY_T_SUM)            + '                 ,   '); //*      급여총액                */
            Sql.Add('      ' + IntToStr(tss_NETINCOM)            + '                 ,   '); //*      실수령액                */
            Sql.Add('      ' + IntToStr(tss_CREDIT_FS)           + '                 ,   '); //*      채권가압류              */
            Sql.Add('      ' + IntToStr(tss_ONWTCH_MN)           + '                 ,   '); //*      당직비                  */
            Sql.Add('      ' + IntToStr(tss_TVAC_BON)            + '                 ,   '); //*      명절휴가비              */
            Sql.Add('      ' + IntToStr(tss_STVAC_BON)            + '                 ,   '); //*      명절휴가비              */
            Sql.Add('      ' + IntToStr(tss_RSRCH_ALW)           + '                 ,   '); //*      연구보조비              */
            Sql.Add('      ' + IntToStr(tss_NT_TEACH_S)          + '                 ,   '); //*      국고교원보조            */
            Sql.Add('      ' + IntToStr(tss_FX_EDU_S)            + '                 ,   '); //*      정액교육지원비          */
            Sql.Add('      ' + IntToStr(tss_TEXT_RSRCH)          + '                 ,   '); //*      교재연구비              */
            Sql.Add('      ' + IntToStr(tss_PROF_RSRCH)          + '                 ,   '); //*      교수직연구비            */
            Sql.Add('      ' + IntToStr(tss_PROF_DENBN)          + '                 ,   '); //*      교수직치과성과급        */
            Sql.Add('      ' + IntToStr(tss_TVAC_WKALW)          + '                 ,   '); //*      명절근무수당            */
            Sql.Add('      ' + IntToStr(tss_SP_C_ALW)            + '                 ,   '); //*      별정직책수당            */
            Sql.Add('      ' + IntToStr(tss_SP_P_ALW)            + '                 ,   '); //*      별정업무보조수당        */
            Sql.Add('      ' + IntToStr(tss_SP_E_ALW)            + '                 ,   '); //*      별정전문직수당          */
            Sql.Add('      ' + IntToStr(tss_HEALTH_ALW)          + '                 ,   '); //*      통상임금                */
            Sql.Add('      ' + IntToStr(tss_NORMAL_SAL)          + '                 ,   '); //*      통상임금                */
            Sql.Add('      ' + '''' + Trim(tsa_CAREINS_NO)       + '''               ,   '); //*      의료보험증번호          */
            Sql.Add('      ' + '''' + Trim(tsa_NPEN_GRCD)        + '''               ,   '); //*      국민연금등급코드        */
            Sql.Add('      ' + IntToStr(tsa_NPEN_DCSN)           + '                 ,   '); //*      국민연금결정액          */
            Sql.Add('      ' + IntToStr(tsa_TEACH_NUM)           + '                 ,   '); //*      교원공제구좌수          */
            Sql.Add('      ' + IntToStr(tss_RCV_AMT)             + '                 ,   '); //*      교원공제구좌수          */
            Sql.Add('      ' + '''' + Trim(tsa_PY_BNK_CD1)       + '''               ,   '); //*      지급은행코드1           */
            Sql.Add('      ' + '''' + Trim(tsa_PY_BOOK_1)        + '''               ,   '); //*      급여이체통장번호1       */
            Sql.Add('      ' + '''' + Trim(tsa_PY_BNK_CD2)       + '''               ,   '); //*      지급은행코드2           */
            Sql.Add('      ' + '''' + Trim(tsa_PY_BOOK_2)        + '''               ,   '); //*      급여이체통장번호2       */
            Sql.Add('      ' + FloatToStr(tsa_B_RATE)            + '                 ,   '); //*      상여지급율              */
            Sql.Add('      CONVERT(CHAR(8),GETDATE(),112),                               '); //*      수정일                  */
            Sql.Add('      ' + '''' + Trim(ID_WK) + '''                                  '); //*      수정자                  */
            Sql.Add('  )                                                                 ');

         //SQLWriter( wADOQuery);
            ExecSql;
            wRc := commit_work(wADOQuery);
            wADOQuery.Destroy;
        except
            on E: Exception do
            begin
                g_error := TRUE;
                wRc := rollback_work(wADOQuery);
                wADOQuery.Destroy;
                ShowMessage('급여/상여 소급 실적 DB저장 error' + #13#10 + '[' + E.Message + ']');
            end;
        end;
    end;
end;

{*----------------------------------------------------------------------------*
 *     마을금고 - 2개 이상이면 안된다.                                        *
 *----------------------------------------------------------------------------*}

function update_gbmawult(): Integer;
var
    wADOQuery: TADOQuery;
    sSql: string;
    wRc: Integer;
begin
    Result := 0;

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    wRc := begin_work(wADOQuery);

    with wADOQuery do
    begin
        try
            Sql.Clear;
            sSql := ' UPDATE GBMAWULT                          ' +
                '    SET                                   ' +
                '        TMON_MONY = :tmw_TMON_MONY   ,    ' + //*금월상환금액      */
                '        TMON_IJA  = :tmw_TMON_IJA    ,    ' + //*금월상환이자      */
                '        RMAINDR   = :tmw_RMAINDR     ,    ' + //*상환후 잔액       */
                '        EDIT_DT   = CONVERT(CHAR(8),GETDATE(),112), ' + //*[CHAR]수정일      */
                '        EDIT_ID   = :ID_WK                ' + //*[CHAR]수정자      */
                '  where ID     =  :tsa_ID                 ' +
                '    and LND_DT =  :tmw_LND_DT             ';

            Sql.Add(sSql);

            Parameters.ParamByName('tsa_ID').Value := tsa_ID;
            Parameters.ParamByName('tmw_LND_DT').Value := tmw_LND_DT;
            Parameters.ParamByName('tmw_TMON_MONY').Value := tmw_TMON_MONY;
            Parameters.ParamByName('tmw_TMON_IJA').Value := tmw_TMON_IJA;
            Parameters.ParamByName('tmw_RMAINDR').Value := tmw_RMAINDR;
            Parameters.ParamByName('ID_WK').Value := ID_WK;
            ExecSql;
            wRc := commit_work(wADOQuery);
            wADOQuery.Destroy;
        except
            on E: Exception do
            begin
                g_error := TRUE; //*  sql error                  */
                wRc := rollback_work(wADOQuery);
                wADOQuery.Destroy;
                ShowMessage('마을금고 상환내역 DB저장 error' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;
end;

function begin_work(aQuery: TADOQuery): Integer;
begin
    Result := 0;
    try
        with aQuery do
        begin
            SQL.Clear;
            SQL.Text := ' BEGIN TRANSACTION ';
            ExecSQL;
        end;
        Result := 1;
    except
        Exit;
    end;
end;

function commit_work(aQuery: TADOQuery): Integer;
begin
    Result := 0;
    try
        with aQuery do
        begin
            SQL.Clear;
            SQL.Text := ' COMMIT TRANSACTION ';
            ExecSQL;
        end;
        Result := 1;
    except
        Exit;
    end;
end;

function rollback_work(aQuery: TADOQuery): Integer;
begin
    Result := 0;
    try
        with aQuery do
        begin
            SQL.Clear;
            SQL.Text := ' ROLLBACK TRANSACTION ';
            ExecSQL;
        end;
        Result := 1;
    except
        Exit;
    end;
end;

{*----------------------------------------------------------------------------*
 *   두날짜값 사이의 일수를 구한다.                                           *
 *
 *   인수 : d1 ==> YYYYMMDD, d2 ==> YYYYMMDD
 *----------------------------------------------------------------------------*}

function day_between(d1, d2: string): Integer;
var
    entdate, paydate: string;
    day: Integer;
begin
    entdate := Copy(d1, 1, 4) + '-' + Copy(d1, 5, 2) + '-' + Copy(d1, 7, 2);
    paydate := Copy(d2, 1, 4) + '-' + Copy(d2, 5, 2) + '-' + Copy(d2, 7, 2);
   //* 급여일, 입사일 사이의 날수를 구한다. */
    day := Trunc(abs(DaysBetween(StrToDate(paydate), StrToDate(entdate))));
    Result := day;
end;

{*----------------------------------------------------------------------------*
    당직비
------------------------------------------------------------------------------*}

function get_BOGUNSUDANG(GUBN: string): Integer;
var
    wADOQuery: TADOQuery;
    sSql: string;
    wRc: Integer;
begin
    result := 0;

    i_NTMP1 := 0; //* 일직 갯수 산정용 변수 */
    i_NTMP2 := 0; //* 숙직 갯수 산정용 변수 */
    i_NTMP3 := 0; //* 1회당 일직비 QUERY용 변수 */
    i_NTMP4 := 0; //* 1회당 숙직비 QUERY용 변수 */

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    with wADOQuery do
    begin
        try
            Sql.Clear;

            sSql := 'select SUM(ISNULL(NPAY,0))   ' + //*  */
                ' from GBECTPMT       ' +
                'where 1 = 1          ' +
                '  and GUBN   =  :GUBN ' +
                '  and ID     = :tsa_ID ';
            if GUBN <> 'B' then
                sSql := sSql + '  AND PY_DT  = :PAY_DT ';

            Sql.Add(sSql);
            Parameters.ParamByName('GUBN').Value := GUBN;
            Parameters.ParamByName('tsa_ID').Value := tsa_ID;
            if GUBN <> 'B' then
                Parameters.ParamByName('PAY_DT').Value := PAY_DT;
            Open;
            i_NTMP1 := Fields[0].AsInteger;
        except
            on E: Exception do
            begin
                wADOQuery.Destroy;
                ShowMessage('보건비 에러.' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;
    Result := i_NTMP1;
end;

function Return_Year_Larst_Date(Year: string): string;
var
    wADOQuery: TADOQuery;
    iResult: string;
begin
    iResult := '';
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    with wADOQuery do
    begin
        Sql.Clear;
        Sql.Add('SELECT CONVERT(CHAR(8),DATEADD(DD,-1, CONVERT(DATETIME, CONVERT(CHAR(6), DATEADD(MM,+1,' + '''' +
            Trim(Year) +
            '1201''),112) +''01'')),112)');
        Open;
        iResult := Copy(Fields[0].AsString, 1, 8);
    end;
    wADOQuery.Destroy;
    Result := iResult;
end;

function Return_Gibu_Org(ID, YEAR: string): LongInt;
var
    wADOQuery: TADOQuery;
    iResult: LongInt;
begin
    iResult := 0;
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    with wADOQuery do
    begin
        Sql.Clear;
        Sql.Add(' SELECT SUM(GIBU_MONEY) GIBU_MONEY FROM GBYRGIBU ');
        Sql.Add(' where ID = ' + '''' + Trim(ID) + ''' ');
        Sql.Add('   AND YEAR_DT LIKE ' + '''' + Trim(YEAR) + '%'' ');
        Sql.Add('   AND GIBU_TYPE = ''C'' ');
        Open;
        iResult := Fields[0].AsInteger
    end;
    wADOQuery.Destroy;
    Result := iResult;
end;

function Get_Pay_Next_Month(PAY_DTE: string): string;
var
    wADOQuery: TADOQuery;
    iResult: string;
begin
    iResult := '';
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    with wADOQuery do
    begin
        Sql.Clear;
        Sql.Add(' SELECT CONVERT(VARCHAR(8), DATEADD(MM, 1, CONVERT(DATETIME, ' + '''' + Trim(PAY_DTE) + ''')), 112) ');
        Open;
        iResult := Fields[0].AsString;
    end;
    wADOQuery.Destroy;
    Result := iResult;
end;

function Get_Pay_Before_Month(PAY_DTE: string): string;
var
    wADOQuery: TADOQuery;
    iResult: string;
begin
    iResult := '';
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    with wADOQuery do
    begin
        Sql.Clear;
        Sql.Add(' SELECT CONVERT(VARCHAR(8), DATEADD(MM, -1, CONVERT(DATETIME, ' + '''' + Trim(PAY_DTE) + ''')), 112) ');
        Open;
        iResult := Fields[0].AsString;
    end;
    wADOQuery.Destroy;
    Result := iResult;
end;

function Get_Pay_Befor_Year(PAY_DTE: string): string;
var
    wADOQuery: TADOQuery;
    iResult: string;
begin
    iResult := '';
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    with wADOQuery do
    begin
        Sql.Clear;
        Sql.Add(' SELECT CONVERT(VARCHAR(8), DATEADD(YY, -1, CONVERT(DATETIME, ' + '''' + Trim(PAY_DTE) + ''')), 112) ');
        Open;
        iResult := Fields[0].AsString;
    end;
    wADOQuery.Destroy;
    Result := iResult;
end;

function Get_Wrok_Year(INDTE, PAY_DTE: string): string;
var
    wADOQuery: TADOQuery;
    iResult: string;
begin
    iResult := '';
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    with wADOQuery do
    begin
        Sql.Clear;
        Sql.Add(' SELECT CONVERT(VARCHAR(8), DATEDIFF(MM, CONVERT(DATE, ' + '''' + Trim(INDTE) + '''),CONVERT(DATE, ' +
            '''' +
            Trim(PAY_DTE) + '''))) ');
      //Sql.Add(' SELECT CONVERT(VARCHAR(8), DATEDIFF(YY, CONVERT(DATETIME, ' + '''' + Trim(INDTE) + '''),CONVERT(DATETIME, ' + '''' + Trim(PAY_DTE) + '''))) ');
        Open;
        iResult := Fields[0].AsString;
    end;
    wADOQuery.Destroy;
    Result := iResult;
end;

function Get_Wroking_DAY(INDTE, PAY_DTE: string): string;
var
    wADOQuery: TADOQuery;
    iResult: string;
begin
    iResult := '';
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    with wADOQuery do
    begin
        Sql.Clear;
        Sql.Add(' SELECT CONVERT(VARCHAR(8), DATEDIFF(DD, CONVERT(DATE, ' + '''' + Trim(INDTE) + '''),CONVERT(DATE, ' +
            '''' +
            Trim(PAY_DTE) + '''))) ');
      //Sql.Add(' SELECT CONVERT(VARCHAR(8), DATEDIFF(YY, CONVERT(DATETIME, ' + '''' + Trim(INDTE) + '''),CONVERT(DATETIME, ' + '''' + Trim(PAY_DTE) + '''))) ');
        Open;
        iResult := Fields[0].AsString;
    end;
    wADOQuery.Destroy;
    Result := iResult;
end;

function Get_Wrok_Year1(INDTE, PAY_DTE: string): string;
var
    wADOQuery: TADOQuery;
    iResult: string;
begin
    iResult := '';
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    with wADOQuery do
    begin
        Sql.Clear;
        Sql.Add(' SELECT CONVERT(VARCHAR(8), DATEDIFF(YY, CONVERT(DATE, ' + '''' + Trim(INDTE) + '''),CONVERT(DATE, ' + '''' + Trim(PAY_DTE) +
            '''))) ');
      //Sql.Add(' SELECT CONVERT(VARCHAR(8), DATEDIFF(YY, CONVERT(DATETIME, ' + '''' + Trim(INDTE) + '''),CONVERT(DATETIME, ' + '''' + Trim(PAY_DTE) + '''))) ');
        Open;
        iResult := Fields[0].AsString;
    end;
    wADOQuery.Destroy;
    Result := iResult;
end;

function Get_Wrok_Month(FINDTE, LINDTE: string): Integer;
var
    wADOQuery: TADOQuery;
    iResult: Integer;
begin
    iResult := 0;
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    with wADOQuery do
    begin
        Sql.Clear;
        Sql.Add(' SELECT CONVERT(VARCHAR(8), DATEDIFF(MM, CONVERT(DATETIME, ' + '''' + Trim(FINDTE) + '''),CONVERT(DATETIME, ' + '''' + Trim(LINDTE)
            +
            '''))) ');
        Open;
        iResult := Fields[0].AsInteger;
    end;
    wADOQuery.Destroy;
    Result := iResult;
end;


// 2020.07.20....2007040(이은영) 2007년 2월 입사자로......PAY_DT 가 20200731일(특별급) 인 경우 -1 을 하면 20070230 일이 나옴...
function Get_Calc_Month_Feb(IN_HOSPI_DT: string): String;
var
    wADOQuery: TADOQuery;
    iResult: String;
begin
    iResult := '';
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    with wADOQuery do
    begin
        Sql.Clear;
        Sql.Add(' SELECT Substring(Convert(VARCHAR(10), DateAdd(day, -1, Substring(str_replace(Convert(VARCHAR(10), DateAdd(mm, 1, ' + '''' + IN_HOSPI_DT + '''), 102), ''.'', NULL), 1, 6) || ''01'') , 102), 9, 2) ');
        Open;
        iResult := Fields[0].AsString;
    end;
    wADOQuery.Destroy;
    Result := iResult;
end;
// 2020.07.20....2007040(이은영) 2007년 2월 입사자로......PAY_DT 가 20200731일(특별급) 인 경우 -1 을 하면 20070230 일이 나옴...


function Get_Wrok_Day(INDTE: string): string;
var
    wADOQuery: TADOQuery;
    iResult: string;
begin
    iResult := '';
    if Trim(INDTE) = '' then
    begin
        Result := iResult;
        Exit;
    end;
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    with wADOQuery do
    begin
        Sql.Clear;
        Sql.Add(' SELECT CONVERT(VARCHAR(8), DATEADD(DD, + 1,CONVERT(DATETIME, ' + '''' + Trim(INDTE) + ''')),112) ');
        Open;
        iResult := Fields[0].AsString;
    end;
    wADOQuery.Destroy;
    Result := iResult;
end;

{*----------------------------------------------------------------------------*
    전월전전월 급여내역 계산 - 상여금 계산시 필요..
------------------------------------------------------------------------------*}

function get_OldBnsPay(): Integer;
var
    wADOQuery: TADOQuery;
    sSql, NPY_MON1, NPY_MON2: string;
    wRc: Integer;
begin
    result := 0;

    i_NTMP1 := 0; //* 일직 갯수 산정용 변수 */
    NPY_MON1 := '';
    NPY_MON2 := '';

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    NPY_MON1 := Copy(get_BeForeMonth('1'), 1, 6);

    NPY_MON2 := Copy(get_BeForeMonth('2'), 1, 6);
   (*
     if StrToInt(Copy(PAY_YM,5,2)) = 1 then
     begin
       NPY_MON1 := IntToStr(StrToInt(Copy(PAY_YM,1,4)) - 1) + '12%';
       NPY_MON2 := IntToStr(StrToInt(Copy(PAY_YM,1,4)) - 1) + '11%';
     end
     else
     begin
       if StrToInt(Copy(PAY_YM,5,2)) < 10 then
       begin
         NPY_MON1 := Copy(PAY_YM,1,4)  + '0' + IntToStr(StrToInt(Copy(PAY_YM,5,2)) - 1) + '%';
         NPY_MON2 := Copy(PAY_YM,1,4)  + '0' + IntToStr(StrToInt(Copy(PAY_YM,5,2)) - 2) + '%';
       end
       else
       begin
         NPY_MON1 := Copy(PAY_YM,1,4)  + IntToStr(StrToInt(Copy(PAY_YM,5,2)) - 1) + '%';
         NPY_MON2 := Copy(PAY_YM,1,4)  + IntToStr(StrToInt(Copy(PAY_YM,5,2)) - 2) + '%';
       end;
     end;
   *)
    with wADOQuery do
    begin
        try
            Sql.Clear;
            Sql.Add(' SELECT SUM(PYMT_BON)+SUM(DUTY_ALW)+SUM(SPEC_ALW) BFMONTH FROM GBMOSALT ');
            Sql.Add(' WHERE ID = ' + '''' + Trim(ID_CALC) + ''' ');
            Sql.Add('   AND JOBTYPE1_CD = ' + '''' + Trim(JOBTYPE1_CD) + ''' ');
            Sql.Add('   AND PY_CD = ' + '''' + Trim(PAY_CD) + ''' ');
            Sql.Add('   AND (PY_DT LIKE ' + '''' + Trim(NPY_MON1) + '%'' ');
            Sql.Add('    OR  PY_DT LIKE ' + '''' + Trim(NPY_MON2) + '%'' )');
            Open;
            i_NTMP1 := Fields[0].AsInteger;
        except
            on E: Exception do
            begin
                wADOQuery.Destroy;
                ShowMessage('전월데이터 에러.' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;
    wADOQuery.Destroy;

    Result := i_NTMP1;
end;

function Return_PartTime_Pay(ID: string): LongInt;
var
    wADOQuery: TADOQuery;
    iResult: LongInt;
begin
    iResult := 0;
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    with wADOQuery do
    begin
        Sql.Clear;
        Sql.Add(' SELECT B.ITM_MN FROM GAINSAMT A,GBPYNMMT B');
        Sql.Add(' WHERE A.POSRK_CD = B.ITM_SMA_CD ');
        Sql.Add('   AND ID = ' + '''' + Trim(ID) + ''' ');
        Open;
        iResult := Fields[0].AsInteger;
    end;
    wADOQuery.Destroy;
    Result := iResult;
end;

function get_BeForeMonth(KValue: string): string;
var
    wADOQuery: TADOQuery;
    iResult: string;
begin
    iResult := '';
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    with wADOQuery do
    begin
        Sql.Clear;
        if KValue = '1' then
            Sql.Add(' SELECT CONVERT (VARCHAR(6),DATEADD(MM,-1,CONVERT(DATETIME, ' + '''' + Trim(PAY_YM) +
                '''||''01'')), 112)')
        else if KValue = '2' then
            Sql.Add(' SELECT CONVERT (VARCHAR(6),DATEADD(MM,-2,CONVERT(DATETIME, ' + '''' + Trim(PAY_YM) +
                '''||''01'')), 112)');
        Open;
        iResult := Fields[0].AsString;
    end;
    wADOQuery.Destroy;
    Result := iResult;
end;

function getBeForeMonth(bfMonth, sDate: string): string;
var
    wADOQuery: TADOQuery;
    iResult, Calc_Month: string;
begin
    iResult := '';
    Calc_Month := '';
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    with wADOQuery do
    begin
        Sql.Clear;
        Sql.Add(' SELECT CONVERT (VARCHAR(6),DATEADD(MM,' + bfMonth + ',CONVERT(DATETIME, ' + '''' + Trim(sDate) +
            ''')), 112)');
        Open;
        iResult := Fields[0].AsString;
    end;
    wADOQuery.Destroy;
    Result := iResult;
end;

function get_NextMonth(CurDate, UpDown_Value: string): string;
var
    wADOQuery: TADOQuery;
    iResult: string;
begin
    iResult := '';
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    with wADOQuery do
    begin
        Sql.Clear;
        Sql.Add(' SELECT CONVERT (VARCHAR(8),DATEADD(MM,' + Trim(UpDown_Value) + ',CONVERT(DATETIME, ' + '''' +
            Trim(CurDate) +
            ''')), 112)');
        Open;
        iResult := Fields[0].AsString;
    end;
    wADOQuery.Destroy;
    Result := iResult;
end;

function get_NextDay(CurDate, UpDown_Value: string): string;
var
    wADOQuery: TADOQuery;
    iResult: string;
begin
    iResult := '';
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    with wADOQuery do
    begin
        Sql.Clear;
        Sql.Add(' SELECT CONVERT (VARCHAR(8),DATEADD(DD,' + Trim(UpDown_Value) + ',CONVERT(DATETIME, ' + '''' +
            Trim(CurDate) +
            ''')), 112)');
        Open;
        iResult := Fields[0].AsString;
    end;
    wADOQuery.Destroy;
    Result := iResult;
end;

function Return_YearPay(ID, YEAR, CValue: string): LongInt;
var
    wADOQuery: TADOQuery;
    iResult: LongInt;
begin
    iResult := 0;
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    with wADOQuery do
    begin
        Sql.Clear;
        Sql.Add('    SELECT   SUM(GAP_JITAX) GAP_JITAX ,SUM(GAP_JSTAX) GAP_JSTAX   FROM GBYRADJMT    ');
        Sql.Add('    WHERE ADJMT_DT LIKE ' + '''' + Trim(YEAR) + '%''   ');
        Sql.Add('      AND ID = ' + '''' + Trim(ID) + '''       ');
        Open;
        if CValue = 'G' then
            iResult := Fields[0].AsInteger
        else
            iResult := Fields[1].AsInteger;
    end;
    wADOQuery.Destroy;
    Result := iResult;
end;

{위험수당 코드 Retrun}

function Return_Denger_Code(DEPT_CD, JOBTYPE_CD: string): string;
var
    wADOQuery: TADOQuery;
    iResult: string;
begin
    iResult := '0';
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    with wADOQuery do
    begin
        Sql.Clear;
        Sql.Add(' SELECT DISTINCT DNGR_CD FROM GBDNGRMT');
        Sql.Add(' WHERE COST_UNT_CD = ' + '''' + Trim(DEPT_CD) + ''' ');
        Sql.Add('   AND JOBTYPE_CD = ' + '''' + Trim(JOBTYPE_CD) + ''' ');
        Open;
        iResult := Fields[0].AsString;
    end;
    wADOQuery.Destroy;
    Result := iResult;
end;

procedure Delete_GBSALBCT_Other_JeaSuDang(JOBTYPE1_CD: string);
var
  wADOQuery: TADOQuery;
  iResult: LongInt;
begin
  iResult := 0;
  wADOQuery := TADOQuery.Create(Application);
  wADOQuery.Connection := GBDMS.ADOConnection1;
  with wADOQuery do
  begin
    Sql.Clear;
    Sql.Add('UPDATE   GBSALBCT  SET   ');
    Sql.Add('  OTH_D_MN1 = 0, '); //기타공제2
    //Sql.Add('     DEPOSIT = 0, ');
    Sql.Add('  OTH_PY2 = 0 '); //기타지급2
    Sql.Add(' WHERE JOBTYPE1_CD = ' + '''' + Trim(JOBTYPE1_CD) + '''   ');
    ExecSql;
  end;
  wADOQuery.Destroy;
end;

function Return_Pay_BoPay(ID, ADT, JOBTYPE1_CD, nValue: string): LongInt;
var
    wADOQuery: TADOQuery;
    iResult: LongInt;
    Next_year: string;
begin
    iResult := 0;
    Next_year := '';
    Next_year := IntToStr(StrToInt(Copy(ADT, 1, 4)) + 1) + '0131';

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    with wADOQuery do
    begin
        Sql.Clear;
        Sql.Add('    SELECT SUM(PAY_BO) PAY_BO FROM ( ');
        if nValue = '1' then
            Sql.Add('    SELECT SUM(EMP_INS + CAREINS_MN ) PAY_BO FROM GBMOSALT  ')
        else
            Sql.Add('    SELECT SUM(NPEN_MONY) PAY_BO FROM GBMOSALT  ');
        Sql.Add('    WHERE ID = ' + '''' + Trim(ID) + '''   ');
        if JOBTYPE1_CD <> '4' then
            Sql.Add('      AND PY_DT LIKE ' + '''' + Trim(Copy(ADT, 1, 4)) + '%'' ')
        else
        begin
            Sql.Add('   AND  PY_DT  BETWEEN SUBSTRING(' + '''' + Trim(ADT) + ''',1,4)||''0201'' AND  ' +
                Quotedstr(Next_year) + '  ');
            Sql.Add(' union all ');
            if nValue = '1' then
                Sql.Add('    SELECT SUM(EMP_INS + CAREINS_MN ) PAY_BO FROM GBMOSALT  ')
            else
                Sql.Add('    SELECT SUM(NPEN_MONY) PAY_BO FROM GBMOSALT  ');
            Sql.Add('    WHERE ID = ' + '''' + Trim(ID) + '''   ');
            Sql.Add('      AND PY_DT LIKE ' + '''' + Trim(Copy(ADT, 1, 4)) + '%'' ');
            Sql.Add('      AND NOREST_ALW <> 0 ');
        end;
        Sql.Add('  ) AA ');
        Open;
        iResult := Fields[0].AsInteger;
    end;
    wADOQuery.Destroy;
    Result := iResult;
end;

function Calc_Return_Rex(ID, jobtype1_cd, ADT, nValue: string): LongInt;
var
    wADOQuery: TADOQuery;
    iResult: LongInt;
    Next_year: string;
begin
    iResult := 0;
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    with wADOQuery do
    begin
        Sql.Clear;
        Next_year := IntToStr(StrToInt(Copy(ADT, 1, 4)) + 1) + '0131';
        Sql.Add('    SELECT SUM(REX) FROM ( ');
        if nValue = '1' then
            Sql.Add('    SELECT SUM(PY_GATAX_C + BNS_GATAX_C) REX FROM GBMOSALT ')
        else
            Sql.Add('    SELECT SUM(PY_RES_TAX + BNS_RES_TAX) REX  FROM GBMOSALT ');
        Sql.Add('    WHERE ID = ' + '''' + Trim(ID) + '''   ');
//        if (Trim(jobtype1_cd) <> '4') and (Trim(jobtype1_cd) <> '5') then
        if (Trim(jobtype1_cd) <> '4') then
        // 2008-03-18 단시간근무자 II 2008년도 중간정산(D7028 최나래 것 계산처리..)
        begin
            Sql.Add('      AND PY_DT LIKE ' + '''' + Trim(Copy(ADT, 1, 4)) + '%'' ');
        end
        else
        begin
            Sql.Add('   AND  (PY_DT > SUBSTRING(' + '''' + Trim(ADT) + ''',1,4)||''0201''  ');
            Sql.Add('   AND   PY_DT < SUBSTRING(' + '''' + Trim(ADT) + ''',1,4)||''1231'')  ');
        end;
        if nValue = '1' then
            Sql.Add('      AND (PY_GATAX_C + BNS_GATAX_C) > 0 ')
        else
            Sql.Add('      AND (PY_RES_TAX + BNS_RES_TAX) > 0 ');
//        if (Trim(jobtype1_cd) = '4') or (Trim(jobtype1_cd) = '5') then
        if (Trim(jobtype1_cd) = '4') then
        // 2008-03-18 단시간근무자 II 2008년도 중간정산(D7028 최나래 것 계산처리..)
        begin
            Sql.Add('  AND  (NOREST_ALW + NPEN_DCSN) = 0 ');
            Sql.Add(' UNION ALL ');
            if nValue = '1' then
                Sql.Add('    SELECT SUM(PY_GATAX_C + BNS_GATAX_C) REX FROM GBMOSALT  WHERE 1 = 1 ')
            else
                Sql.Add('    SELECT SUM(PY_RES_TAX + BNS_RES_TAX) REX  FROM GBMOSALT  WHERE 1 = 1 ');

            Sql.Add('   AND  SUBSTRING(PY_DT,1,6) = ' + QuotedStr(Copy(Trim(ADT), 1, 4)) + '||''01'' ');
            Sql.Add('   AND  (NOREST_ALW + NPEN_DCSN) <> 0 ');
            Sql.add('   AND ID  = ' + QuotedStr(Trim(ID)) + ' '); //* 정산일자                     */
            Sql.add('  UNION ALL ');
            if nValue = '1' then
                Sql.Add('    SELECT SUM(PY_GATAX_C + BNS_GATAX_C) REX FROM GBMOSALT  WHERE 1 = 1 ')
            else
                Sql.Add('    SELECT SUM(PY_RES_TAX + BNS_RES_TAX) REX  FROM GBMOSALT  WHERE 1 = 1 ');
            Sql.Add('   AND  SUBSTRING(PY_DT,1,6) = ' + QuotedStr(Copy(Trim(Next_year), 1, 6)) + ' ');
            Sql.Add('   AND  TVAC_BON = 0 ');
            Sql.Add('   AND  (NOREST_ALW + NPEN_DCSN) = 0 ');
            Sql.add('   AND  ID  = ' + QuotedStr(Trim(ID)) + ' '); //* 정산일자                     */

            if nValue = '1' then
                Sql.Add('      AND (PY_GATAX_C + BNS_GATAX_C) > 0 ')
            else
                Sql.Add('      AND (PY_RES_TAX + BNS_RES_TAX) > 0 ');
        end;
        Sql.Add('   ) AA ');
        Open;
        if RecordCount > 0 then
            iResult := Fields[0].AsInteger;
    end;
    SQLWriter(wADOQuery);
    wADOQuery.Destroy;
    Result := iResult;
end;

//#+----------------------------------------------------------------------------+
//#|      RPC Name        :                                     |
//#|      Description     : 퇴직내역테이블을 삭제한다.                          |
//#|      Relational Table: GBRETIRT                                            |
//#+----------------------------------------------------------------------------+

function FGBRETIRT_INSERT1(ID,
    RET_DT,
    ADJMT_DT,
    MID_RET_DT,
    JOBTYPE_CD,
    NM,
    SSN,
    JOBTYPE1_CD,
    POSRK_CD,
    COST_UNT_CD,
    CU_DUTY_CD,
    PYSTEP,
    IN_HOSPI_DT,
    TELEPHONE,
    ADDR,
    RET_RSN,
    RET_ALW,
    RET_INCM_D,
    RET_INCM_T,
    AVR_TAXST,
    EXP_WORKAT,
    COMPUT_TAX,
    TAXD,
    GATAX,
    RES_TAX,
    DB_MON_CNT,
    PA_MON_CNT,
    ACCU_MON,
    ACCU_YR,
    RETMN_APP,
    YEAR_YN,
    HRET_YN,
    HRET_ALW,
    RINSU_MONY,
    YMVAC,
    AVR_SALARY,
    RET_MONY,
    B_OTH_PY,
    HOLI_PY,
    OT_PY,
    NGT_PY,
    NPEN_BON,
    NPEN_PA,
    MEAL_SPRT_RET,
    TRAF_SPRT_RET,
    NOREST_RET,
    CAREINS_MN,
    PY_RET,
    TAX_RET: Variant): Integer;
var
    wADOQuery: TADOQuery;
    iResult: Integer;
begin
    iResult := 1;
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    with wADOQuery do
    begin
        try
            Sql.Clear;
            Sql.Add(' INSERT INTO GBRETIRT ( ');
            Sql.Add(' ID             , ');
            Sql.Add(' RET_DT         , ');
            Sql.Add(' ADJMT_DT       , ');
            Sql.Add(' MID_RET_DT     , ');
            Sql.Add(' JOBTYPE_CD     , ');
            Sql.Add(' NM             , ');
            Sql.Add(' SSN            , ');
            Sql.Add(' JOBTYPE1_CD    , ');
            Sql.Add(' POSRK_CD       , ');
            Sql.Add(' COST_UNT_CD    , ');
            Sql.Add(' CU_DUTY_CD     , ');
            Sql.Add(' PYSTEP         , ');
            Sql.Add(' IN_HOSPI_DT    , ');
            Sql.Add(' TELEPHONE      , ');
            Sql.Add(' ADDR           , ');
            Sql.Add(' RET_RSN        , ');
            Sql.Add(' RET_ALW        , ');
            Sql.Add(' RET_INCM_D     , ');
            Sql.Add(' RET_INCM_T     , ');
            Sql.Add(' AVR_TAXST      , ');
            Sql.Add(' EXP_WORKAT     , ');
            Sql.Add(' COMPUT_TAX     , ');
            Sql.Add(' TAXD           , ');
            Sql.Add(' GATAX          , ');
            Sql.Add(' RES_TAX        , ');
            Sql.Add(' DB_MON_CNT     , ');
            Sql.Add(' PA_MON_CNT     , ');
            Sql.Add(' ACCU_MON       , ');
            Sql.Add(' ACCU_YR        , ');
            Sql.Add(' RETMN_APP      , ');
            Sql.Add(' YEAR_YN        , ');
            Sql.Add(' HRET_YN        , ');
            Sql.Add(' HRET_ALW       , ');
            Sql.Add(' RINSU_MONY     , ');
            Sql.Add(' YMVAC          , ');
            Sql.Add(' AVR_SALARY     , ');
            Sql.Add(' RET_MONY       , ');
            Sql.Add(' B_OTH_PY       , ');
            Sql.Add(' HOLI_PY        , ');
            Sql.Add(' OT_PY          , ');
            Sql.Add(' NGT_PY         , ');
            Sql.Add(' NPEN_BON       , ');
            Sql.Add(' NPEN_PA        , ');
            Sql.Add(' MEAL_SPRT_RET  , ');
            Sql.Add(' TRAF_SPRT_RET  , ');
            Sql.Add(' NOREST_RET     , ');
            Sql.Add(' CAREINS_MN     , ');
            Sql.Add(' PY_RET         , ');
            Sql.Add(' TAX_RET  )   VALUES (    ');
            Sql.Add(' ' + '''' + Trim(ID) + '''  , ');
            Sql.Add(' ' + '''' + Trim(RET_DT) + '''  , ');
            Sql.Add(' ' + '''' + Trim(ADJMT_DT) + '''  , ');
            Sql.Add(' ' + '''' + Trim(MID_RET_DT) + '''  , ');
            Sql.Add(' ' + '''' + Trim(JOBTYPE_CD) + '''  , ');
            Sql.Add(' ' + '''' + Trim(NM) + '''  , ');
            Sql.Add(' ' + '''' + Trim(SSN) + '''  , ');
            Sql.Add(' ' + '''' + Trim(JOBTYPE1_CD) + '''  , ');
            Sql.Add(' ' + '''' + Trim(POSRK_CD) + '''  , ');
            Sql.Add(' ' + '''' + Trim(COST_UNT_CD) + '''  , ');
            Sql.Add(' ' + '''' + Trim(CU_DUTY_CD) + '''  , ');
            Sql.Add(' ' + '''' + Trim(PYSTEP) + '''  , ');
            Sql.Add(' ' + '''' + Trim(IN_HOSPI_DT) + '''  , ');
            Sql.Add(' ' + '''' + Trim(TELEPHONE) + '''  , ');
            Sql.Add(' ' + '''' + Trim(ADDR) + '''  , ');
            Sql.Add(' ' + '''' + Trim(RET_RSN) + '''  , ');
            Sql.Add(' ' + Trim(RET_ALW) + '  , ');
            Sql.Add(' ' + Trim(RET_INCM_D) + '  , ');
            Sql.Add(' ' + Trim(RET_INCM_T) + '  , ');
            Sql.Add(' ' + Trim(AVR_TAXST) + '  , ');
            Sql.Add(' ' + Trim(EXP_WORKAT) + '  , ');
            Sql.Add(' ' + Trim(COMPUT_TAX) + '  , ');
            Sql.Add(' ' + Trim(TAXD) + '  , ');
            Sql.Add(' ' + Trim(GATAX) + '  , ');
            Sql.Add(' ' + Trim(RES_TAX) + '  , ');
            Sql.Add(' ' + Trim(DB_MON_CNT) + '  , ');
            Sql.Add(' ' + Trim(PA_MON_CNT) + '  , ');
            Sql.Add(' ' + Trim(ACCU_MON) + '  , ');
            Sql.Add(' ' + Trim(ACCU_YR) + '  , ');
            Sql.Add(' ' + Trim(RETMN_APP) + '  , ');
            Sql.Add(' ' + '''' + Trim(YEAR_YN) + '''  , ');
            Sql.Add(' ' + '''' + Trim(HRET_YN) + '''  , ');
            Sql.Add(' ' + Trim(HRET_ALW) + '  , ');
            Sql.Add(' ' + Trim(RINSU_MONY) + '  , ');
            Sql.Add(' ' + Trim(YMVAC) + '  , ');
            Sql.Add(' ' + Trim(AVR_SALARY) + '  , ');
            Sql.Add(' ' + Trim(RET_MONY) + '  , ');
            Sql.Add(' ' + Trim(B_OTH_PY) + '  , ');
            Sql.Add(' ' + Trim(HOLI_PY) + '  , ');
            Sql.Add(' ' + Trim(OT_PY) + '  , ');
            Sql.Add(' ' + Trim(NGT_PY) + '  , ');
            Sql.Add(' ' + Trim(NPEN_BON) + '  , ');
            Sql.Add(' ' + Trim(NPEN_PA) + '  , ');
            Sql.Add(' ' + Trim(MEAL_SPRT_RET) + '  , ');
            Sql.Add(' ' + Trim(TRAF_SPRT_RET) + '  , ');
            Sql.Add(' ' + Trim(NOREST_RET) + '  , ');
            Sql.Add(' ' + Trim(CAREINS_MN) + '  , ');
            Sql.Add(' ' + Trim(PY_RET) + '  , ');
            Sql.Add(' ' + Trim(TAX_RET) + '  ) ');

            ExecSql;
        except
            on E: Exception do
            begin
                iResult := -1;
            end;
        end;
        Close;
        Free;
    end;
    Result := iResult;
end;

//#+----------------------------------------------------------------------------+
//#|      RPC Name        :                                     |
//#|      Description     : 퇴직금세부내역테이블을 추가한다.    |
//#|      Relational Table: GBRETDTT                                            |
//#+----------------------------------------------------------------------------+

function FGBRETDTT_INSERT1(ID,
    RET_DT,
    ADJMT_DT,
    PY_YM,
    BASIC_PY,
    DUTY_ALW,
    JOB_ALW,
    TECH_ALW,
    LTERM_ALW,
    SPEC_ALW,
    DNGR_ALW,
    TRAF_SPRT_M,
    TRT_ALW,
    PRTRT_ALW,
    MEAL_SPRT_M,
    LVSPRT_ALW,
    FXMN_ALW,
    HOLI_ALW,
    OT_ALW,
    NGT_ALW,
    BNS,
    NOREST_ALW,
    SPC_BNS,
    PTRAIN_MN,
    ATT_ALW,
    TVAC_BON,
    FX_EDU_S,
    TEXT_RSRCH: Variant): integer;
var
    wADOQuery: TADOQuery;
    iResult: LongInt;
begin
    iResult := 1;
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    with wADOQuery do
    begin
        try
            Sql.Clear;
            Sql.Add(' INSERT INTO GBRETDTT ( ');
            Sql.Add(' ID          , ');
            Sql.Add(' RET_DT      , ');
            Sql.Add(' ADJMT_DT    , ');
            Sql.Add(' PY_YM       , ');
            Sql.Add(' BASIC_PY    , ');
            Sql.Add(' DUTY_ALW    , ');
            Sql.Add(' JOB_ALW     , ');
            Sql.Add(' TECH_ALW    , ');
            Sql.Add(' LTERM_ALW   , ');
            Sql.Add(' SPEC_ALW    , ');
            Sql.Add(' DNGR_ALW    , ');
            Sql.Add(' TRAF_SPRT_M , ');
            Sql.Add(' TRT_ALW     , ');
            Sql.Add(' PRTRT_ALW   , ');
            Sql.Add(' MEAL_SPRT_M , ');
            Sql.Add(' LVSPRT_ALW  , ');
            Sql.Add(' FXMN_ALW    , ');
            Sql.Add(' HOLI_ALW    , ');
            Sql.Add(' OT_ALW      , ');
            Sql.Add(' NGT_ALW     , ');
            Sql.Add(' BNS         , ');
            Sql.Add(' NOREST_ALW  , ');
            Sql.Add(' SPC_BNS     , ');
            Sql.Add(' PTRAIN_MN   , ');
            Sql.Add(' ATT_ALW     , ');
            Sql.Add(' TVAC_BON    , ');
            Sql.Add(' FX_EDU_S    , ');
            Sql.Add(' TEXT_RSRCH  , ');
            Sql.Add(' EDIT_DT     , ');
            Sql.Add(' EDIT_ID  )   VALUES (    ');
            Sql.Add(' ''' + Trim(ID) + '''  , ');
            Sql.Add(' ''' + Trim(RET_DT) + '''  , ');
            Sql.Add(' ''' + Trim(ADJMT_DT) + '''  , ');
            Sql.Add(' ''' + Trim(PY_YM) + '''  , ');
            Sql.Add(' ' + Trim(BASIC_PY) + '  , ');
            Sql.Add(' ' + Trim(DUTY_ALW) + '  , ');
            Sql.Add(' ' + Trim(JOB_ALW) + '  , ');
            Sql.Add(' ' + Trim(TECH_ALW) + '  , ');
            Sql.Add(' ' + Trim(LTERM_ALW) + '  , ');
            Sql.Add(' ' + Trim(SPEC_ALW) + '  , ');
            Sql.Add(' ' + Trim(DNGR_ALW) + '  , ');
            Sql.Add(' ' + Trim(TRAF_SPRT_M) + '  , ');
            Sql.Add(' ' + Trim(TRT_ALW) + '  , ');
            Sql.Add(' ' + Trim(PRTRT_ALW) + '  , ');
            Sql.Add(' ' + Trim(MEAL_SPRT_M) + '  , ');
            Sql.Add(' ' + Trim(LVSPRT_ALW) + '  , ');
            Sql.Add(' ' + Trim(FXMN_ALW) + '  , ');
            Sql.Add(' ' + Trim(HOLI_ALW) + '  , ');
            Sql.Add(' ' + Trim(OT_ALW) + '  , ');
            Sql.Add(' ' + Trim(NGT_ALW) + '  , ');
            Sql.Add(' ' + Trim(BNS) + '  , ');
            Sql.Add(' ' + Trim(NOREST_ALW) + '  , ');
            Sql.Add(' ' + Trim(SPC_BNS) + '  , ');
            Sql.Add(' ' + Trim(PTRAIN_MN) + '  , ');
            Sql.Add(' ' + Trim(ATT_ALW) + '  , ');
            Sql.Add(' ' + Trim(TVAC_BON) + '  , ');
            Sql.Add(' ' + Trim(FX_EDU_S) + '  , ');
            Sql.Add(' ' + Trim(TEXT_RSRCH) + '  , ');
            Sql.Add(' CONVERT(CHAR(8),GETDATE(),112)  , ');
            Sql.Add(' ''' + Trim(s_UserId) + '''  ) ');
            ExecSql;
        except
            on E: Exception do
            begin
                Result := -1;
                Close;
                Free;
            end;
        end;
        Close;
        Free;
    end;
end;

function Return_NOREST_ALW(ID, YEAR: string): LongInt;
var
    wADOQuery: TADOQuery;
    iResult: LongInt;
begin
    iResult := 0;
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    with wADOQuery do
    begin
        Sql.Clear;
        Sql.Add('    SELECT   SUM(PY_T_SUM)  FROM GBMOSALT    ');
        Sql.Add('    WHERE PY_DT LIKE ' + '''' + Trim(YEAR) + '%''   ');
        Sql.Add('      AND ID = ' + '''' + Trim(ID) + '''       ');
        Sql.Add('      AND  NOREST_ALW <> 0 ');
        Open;
        iResult := Fields[0].AsInteger;
    end;
    wADOQuery.Destroy;
    Result := iResult;
end;

function Return_Basic_ALW(ID, PY_DT: string): LongInt;
var
    wADOQuery: TADOQuery;
    iResult: LongInt;
begin
    iResult := 0;
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    with wADOQuery do
    begin
        Sql.Clear;
        Sql.Add('    SELECT   SUM(PYMT_BON + DUTY_ALW)  FROM GBMOSALT    ');
        Sql.Add('    WHERE PY_DT LIKE ' + '''' + Trim(PY_DT) + '%''   ');
        Sql.Add('      AND ID = ' + '''' + Trim(ID) + '''       ');
        Open;
        iResult := Fields[0].AsInteger;
    end;
    wADOQuery.Destroy;
    Result := iResult;
end;

function PaCalc_Return_Value: string;
var
    iResult: string;
begin
    iResult := '';
    if (Trim(tsa_WK_PA_CLS) <> '') then
    begin
        if ((Trim(tsa_WK_PA_FDT) < PAY_DT) and
            (Trim(tsa_WK_PA_TDT) > PAY_DT)) then
            iResult := 'T';
    end;
    Result := iResult;
end;

function Return_BNS_ALW(ID, PY_DT: string): LongInt;
var
    wADOQuery: TADOQuery;
    iResult: LongInt;
begin
    iResult := 0;
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    with wADOQuery do
    begin
        Sql.Clear;
        Sql.Add('    SELECT   SUM(BNS + PTRAIN_MN)  FROM GBMOSALT    ');
        Sql.Add('    WHERE PY_DT <= ' + '''' + Trim(PY_DT) + '1230''   ');
        Sql.Add('      AND ID = ' + '''' + Trim(ID) + '''       ');
        Open;
        iResult := Fields[0].AsInteger;
    end;
    wADOQuery.Destroy;
    Result := iResult;
end;


function GetUserNameRetrun(ID: string): string;
var
    wADOQuery: TADOQuery;
    iResult: string;
begin
    iResult := '';
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    with wADOQuery do
    begin
        Sql.Clear;
        Sql.Add('    SELECT   NM  FROM GAINSAMT    ');
        Sql.Add('    WHERE ID = ' + '''' + Trim(ID) + '''       ');
        Open;
        iResult := Fields[0].AsString;
    end;
    wADOQuery.Destroy;
    Result := iResult;
end;



function Return_BNS_ALW1(ID, PY_DT: string): LongInt;
var
    wADOQuery: TADOQuery;
    iResult: LongInt;
begin
    iResult := 0;
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    with wADOQuery do
    begin
        Sql.Clear;
        Sql.Add('    SELECT   SUM(TVAC_BON + OTH1_ALW)  FROM GBMOSALT    ');
        Sql.Add('    WHERE PY_DT LIKE ' + '''' + Trim(PY_DT) + '%''   ');
        Sql.Add('      AND ID = ' + '''' + Trim(ID) + '''       ');
        Open;
        iResult := Fields[0].AsInteger;
    end;
    wADOQuery.Destroy;
    Result := iResult;
end;

function Return_WONMAN_ALW1(ID, PY_DT: string): LongInt;
var
    wADOQuery: TADOQuery;
    iResult: LongInt;
begin
    iResult := 0;
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    with wADOQuery do
    begin
        Sql.Clear;
        Sql.Add('    SELECT   SUM(OTH_D_MN2)  FROM GBMOSALT    ');
        Sql.Add('    WHERE PY_DT LIKE ' + QuotedStr(Trim(PY_DT + '%')) + '   ');
        Sql.Add('      AND ID = ' + QuotedStr(Trim(ID)) + '   ');
        Open;
        iResult := Fields[0].AsInteger;
    end;
    wADOQuery.Destroy;
    Result := iResult;
end;

function Return_TPay_ALW1(ID: string): LongInt;
var
    wADOQuery: TADOQuery;
    iResult: LongInt;
begin
    iResult := 0;
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    with wADOQuery do
    begin
        Sql.Clear;
        Sql.Add(' SELECT ID,       ');
        Sql.Add(' SUM(PYMT_BON +   ');
        Sql.Add(' DUTY_ALW +       ');
        Sql.Add(' JOB_ALW +        ');
        Sql.Add(' TRT_ALW +        ');
        Sql.Add(' TECH_ALW +       ');
        Sql.Add(' MNTR_ALW +       ');
        Sql.Add(' SPEC_ALW +       ');
        Sql.Add(' AUDT_ALW +       ');
        Sql.Add(' LDR_ALW +        ');
        Sql.Add(' LTERM_ALW +      ');
        Sql.Add(' LVSPRT_ALW +     ');
        Sql.Add(' MEAL_SPRT_M +    ');
        Sql.Add(' TRAF_SPRT_M +    ');
        Sql.Add(' DNGR_ALW +       ');
        Sql.Add(' DWOO_ALW +       ');
        Sql.Add(' OTH2_ALW +       ');
        Sql.Add(' HOLI_ALW +       ');
        Sql.Add(' OT_ALW +         ');
        Sql.Add(' NGT_ALW +        ');
        Sql.Add(' NNGT_ALW +       ');
        Sql.Add(' PTM_PTMPY +      ');
        Sql.Add(' PTM_OTPY +       ');
        Sql.Add(' COO_TRT_ALW +    ');
        Sql.Add(' RSRCH_ALW +      ');
        Sql.Add(' NT_TEACH_S +     ');
        Sql.Add(' TVAC_WKALW +     ');
        Sql.Add(' SP_C_ALW +       ');
        Sql.Add(' SP_P_ALW +       ');
        Sql.Add(' SP_E_ALW -  OTH_D_MN2) / 3   ');
        Sql.Add(' FROM GBMOSALT    ');
        Sql.Add(' WHERE PY_DT > ''200410'' AND PY_DT < ''20041230'' ');
        Sql.Add('    AND ID = ' + '''' + Trim(ID) + '''       ');
        Sql.Add(' GROUP BY ID    ');
        Open;
        iResult := URound(Trunc(Fields[1].AsInteger));
    end;
    wADOQuery.Destroy;
    Result := iResult;
end;

function Select_DeptCode_Return(
    var Dept_cd: Variant;
    var Dept_nm: Variant): Integer;
var
    iResult: Integer;
    AQuery: TADOQuery;
begin
    iResult := 0;
    try
        AQuery := TADOQuery.Create(Application);
        AQuery.Connection := GBDMS.ADOConnection1;
        AQuery.LockType := ltBatchOptimistic;
        with AQuery do
        begin
            SQL.Clear;
            Sql.Add(' SELECT DEPT_CD,DEPT_NM  FROM  CCDEPART ');
            Sql.Add(' WHERE 1 = 1 ');
            Sql.Add(' AND GA_YN <> '''' ');
            Sql.Add(' ORDER BY DEPT_NM ');
            Open;
            if RecordCount > 0 then
            begin
                iResult := RecordCount;
                Value_Insert(AQuery, 0, Dept_cd);
                Value_Insert(AQuery, 1, Dept_nm);
            end;
        end;
    except
        on E: Exception do
        begin
            iResult := 0;
        end;
    end;
    AQuery.Destroy;
    Result := iResult;
end;

function Get_PayEndCls_Return(aDate, sjobtypecd: string): string;
var
    iResult: string;
    AQuery: TADOQuery;
begin
    iResult := 'Y';
    try
        AQuery := TADOQuery.Create(Application);
        AQuery.Connection := GBDMS.ADOConnection1;
        AQuery.LockType := ltBatchOptimistic;
        with AQuery do
        begin
            SQL.Clear;
            Sql.Add(' SELECT DISTINCT ISNULL(RTRIM(END_CLS),''N'') END_CLS  FROM  GBMOSALT ');
            Sql.Add(' WHERE 1 = 1 ');
            Sql.Add(' AND PY_DT = ' + QuotedStr(aDate) + ' ');
            Sql.Add(' AND JOBTYPE1_CD =' + QuotedStr(sjobtypecd) + ' ');
            Open;
            iResult := Fields[0].AsString;
        end;
    except on E: Exception do
        begin
            iResult := 'N';
        end;
    end;
    AQuery.Destroy;
    Result := iResult;
end;



function Get_Givenvalue_Return(aid, spaydte: string): LongInt;
var
    iResult: LongInt;
    AQuery: TADOQuery;
begin
    iResult := 0;
    try
        AQuery := TADOQuery.Create(Application);
        AQuery.Connection := GBDMS.ADOConnection1;
        AQuery.LockType := ltBatchOptimistic;
        with AQuery do
        begin
            SQL.Clear;
            Sql.Add(' SELECT SUM(ISNULL(GIVN_AMT,0)) GIVN_AMT  FROM  GBGIVEN ');
            Sql.Add(' WHERE  ID = ' + QuotedStr(aid) + ' ');
            Sql.Add(' AND (GIVN_SDTE <=' + QuotedStr(spaydte) + ' ');
            Sql.Add('  AND GIVN_EDTE >=' + QuotedStr(spaydte) + ') ');
            Sql.Add(' GROUP BY ID ');
            Open;
            iResult := Fields[0].AsInteger;
        end;
    except on E: Exception do
        begin
            iResult := 0;
        end;
    end;
    AQuery.Destroy;
    Result := iResult;
end;

{*----------------------------------------------------------------------------*
 *    각종 급여항목 금액 Table 읽기                                           *
 *----------------------------------------------------------------------------*}

function fn_get_baiuja(ID, PY_DT: string): Integer;
var
    wADOQuery: TADOQuery;
    wRc: Integer;
begin
    result := 0;

    tpm_ITM_MN := 0; //* 급여항목 금액                */    

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    with wADOQuery do
    begin
        try
            Sql.Clear;

            Sql.Add(' SELECT COUNT(*) FROM  GBCAREFT                       ');
            Sql.Add('  WHERE  ID = ' + Quotedstr(Trim(ID)) + '  ');
            Sql.Add('    AND REL_CD IN (''02'', ''07'')             ');
            Sql.Add('    AND FM_ALW_CLS = ''Y''                     ');
            Open;
            tpm_ITM_MN := Fields[0].AsInteger;
        except
            on E: Exception do
            begin
                g_error := TRUE;
                wADOQuery.Destroy;
                ShowMessage('급여항목금액 table error' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;
    wADOQuery.Destroy;
    Result := tpm_ITM_MN;
end;

function fn_get_buyang_n(ID, PY_DT: string): Integer;
var
    wADOQuery: TADOQuery;
    wRc: Integer;
begin
    result := 0;

    tpm_ITM_MN := 0; //* 급여항목 금액                */

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    with wADOQuery do
    begin
        try
            Sql.Clear;
           {//2013.09.09까지 사용본 -start
            Sql.Add(' SELECT COUNT(*) BCNT                                                                                     ' );
            Sql.Add('   FROM                                                                                                   ' );
            Sql.Add('       (                                                                                                  ' );
            Sql.Add('       SELECT A.REL_CD,                                                                                   ' );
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
            Sql.Add('                WHERE ID = ' + Quotedstr(Trim(ID)) + ' ) B                                                ' );
            Sql.Add('          WHERE A.ID = B.ID                                                                               ' );
            Sql.Add('            AND A.SSN = B.SSN                                                                             ' );
            Sql.Add('            AND A.FM_ALW_CLS = ''Y''                                                                      ' );
            Sql.Add('        ) C                                                                                               ' );
            Sql.Add('   WHERE ((C.REL_CD = ''05'') AND C.AGE <= 20)                                                            ' );
            Sql.Add('      OR ((C.REL_CD IN (''03'', ''10'', ''12'')) AND C.AGE >= 60)                                         ' );
            Sql.Add('      OR ((C.REL_CD IN (''04'', ''11'', ''13'')) AND C.AGE >= 55)                                         ' );
           //2013.09.09까지 사용본 -end}
           //2013.09.09 -start
            Sql.Add(' SELECT COUNT(*) AA FROM (                                                                                                                     ');
            //2017.12.05추가
            IF PAY_DT < '20180101' THEN
            BEGIN
            Sql.Add(' SELECT * FROM (                                                                                                                               ');
            Sql.Add('         SELECT B.*,                                                                                                                           ');
            Sql.Add('                CASE WHEN SUBSTRING(B.BIRTH,7,2) < SUBSTRING(' + Quotedstr(Trim(PY_DT)) + ',7,2) THEN B.MM + 1                                 ');
            Sql.Add('                     WHEN SUBSTRING(B.BIRTH,7,2) = SUBSTRING(' + Quotedstr(Trim(PY_DT)) + ',7,2) THEN B.MM                                     ');
            Sql.Add('                     ELSE B.MM - 1 END KK                                                                                                      ');
            Sql.Add('           FROM GBCAREFT A, (                                                                                                                  ');
            Sql.Add('                             SELECT ID, SSN,                                                                                                   ');
            Sql.Add('                             CASE SUBSTRING(SSN,7,1) WHEN ''3'' THEN ''20'' || SUBSTRING(SSN,1,6) WHEN ''4'' THEN ''20'' || SUBSTRING(SSN,1,6) ');
            Sql.Add('                                                     WHEN ''7'' THEN ''20'' || SUBSTRING(SSN,1,6) WHEN ''8'' THEN ''20'' || SUBSTRING(SSN,1,6) ');
            Sql.Add('           ELSE ''19'' || SUBSTRING(SSN,1,6) END BIRTH,                                                                                        ');
            Sql.Add('           DATEDIFF(MM,CONVERT(DATETIME, CASE SUBSTRING(SSN,7,1) WHEN ''3'' THEN ''20'' || SUBSTRING(SSN,1,6)                                  ');
            Sql.Add('                                                                 WHEN ''4'' THEN ''20'' || SUBSTRING(SSN,1,6)                                  ');
            Sql.Add('                                                                 WHEN ''7'' THEN ''20'' || SUBSTRING(SSN,1,6)                                  ');
            Sql.Add('                                                                 WHEN ''8'' THEN ''20'' || SUBSTRING(SSN,1,6)                                  ');
            Sql.Add('                                                                 ELSE ''19'' || SUBSTRING(SSN,1,6) END)                                        ');
            Sql.Add('                                                                 , ' + Quotedstr(Trim(PY_DT)) + '  ) MM                                        ');
            Sql.Add('           FROM  GBCAREFT                                                                                                                      ');
            Sql.Add('           WHERE ID = ' + Quotedstr(Trim(tsa_ID)) + ' ) B                                                                                      ');
            Sql.Add('           WHERE A.ID = B.ID                                                                                                                   ');
            Sql.Add('           AND A.SSN = B.SSN                                                                                                                   ');
            Sql.Add('           AND A.REL_CD IN (''05'')                                                                                                            ');
            Sql.Add('           AND A.FM_ALW_CLS = ''Y''                                                                                                            ');
            Sql.Add('           AND SUBSTRING(B.BIRTH,5,2) = SUBSTRING(' + Quotedstr(Trim(PY_DT)) + ',5,2)                                                          ');

            Sql.Add('           UNION ALL                                                                                                                           ');

            Sql.Add('           SELECT B.*,                                                                                                                         ');
            Sql.Add('                  B.MM KK                                                                                                                      ');
            Sql.Add('             FROM GBCAREFT A, (                                                                                                                ');
            Sql.Add('                SELECT ID, SSN,                                                                                                                ');
            Sql.Add('                       CASE SUBSTRING(SSN,7,1) WHEN ''3'' THEN ''20'' || SUBSTRING(SSN,1,6) WHEN ''4'' THEN ''20'' || SUBSTRING(SSN,1,6)       ');
            Sql.Add('                                               WHEN ''7'' THEN ''20'' || SUBSTRING(SSN,1,6) WHEN ''8'' THEN ''20'' || SUBSTRING(SSN,1,6)       ');
            Sql.Add('                                     ELSE ''19'' || SUBSTRING(SSN,1,6) END BIRTH,                                                              ');
            Sql.Add('                                     DATEDIFF(MM,CONVERT(DATETIME, CASE SUBSTRING(SSN,7,1) WHEN ''3'' THEN ''20'' || SUBSTRING(SSN,1,6)        ');
            Sql.Add('                                                                                           WHEN ''4'' THEN ''20'' || SUBSTRING(SSN,1,6)        ');
            Sql.Add('                                                                                           WHEN ''7'' THEN ''20'' || SUBSTRING(SSN,1,6)        ');
            Sql.Add('                                                                                           WHEN ''8'' THEN ''20'' || SUBSTRING(SSN,1,6)        ');
            Sql.Add('                                                                                            ELSE ''19'' || SUBSTRING(SSN,1,6) END)             ');
            Sql.Add('                                                                                          , ' + Quotedstr(Trim(PY_DT)) + ' ) MM                ');
            Sql.Add('                              FROM  GBCAREFT                                                                                                   ');
            Sql.Add('                                WHERE ID = ' + Quotedstr(Trim(tsa_ID)) + '  ) B                                                                ');
            Sql.Add('           WHERE A.ID = B.ID                                                                                                                   ');
            Sql.Add('            AND A.SSN = B.SSN                                                                                                                  ');
            Sql.Add('           AND A.REL_CD IN (''05'')                                                                                                            ');
            Sql.Add('            AND A.FM_ALW_CLS = ''Y''                                                                                                           ');
            Sql.Add('            AND SUBSTRING(B.BIRTH,5,2) <> SUBSTRING(' + Quotedstr(Trim(PY_DT)) + ',5,2)  ) PP                                                  ');
            //Sql.Add('           WHERE PP.KK <= 228                                                                                                                  ');
            //2015.06.22 20세이하인 경우(240개월, 200740, 9605022559227 인경우 2016년까지 받아야 한다.)
            Sql.Add('           WHERE PP.KK <= 240                                                                                                                  ');
            Sql.Add('           UNION ALL                                                                                                                           ');
            END;
            Sql.Add('            SELECT B.*,                                                                                                                        ');
            Sql.Add('                   B.MM KK                                                                                                                     ');
            Sql.Add('              FROM GBCAREFT A, (                                                                                                               ');
            Sql.Add('                                 SELECT ID, SSN,                                                                                               ');
            Sql.Add('                                 CASE SUBSTRING(SSN,7,1) WHEN ''3'' THEN ''20'' || SUBSTRING(SSN,1,6) WHEN ''4'' THEN ''20'' || SUBSTRING(SSN,1,6)');
            Sql.Add('                                                         WHEN ''7'' THEN ''20'' || SUBSTRING(SSN,1,6) WHEN ''8'' THEN ''20'' || SUBSTRING(SSN,1,6)');
            Sql.Add('                                                                 ELSE ''19'' || SUBSTRING(SSN,1,6) END BIRTH,                                  ');
            Sql.Add('                               DATEDIFF(MM,CONVERT(DATETIME, CASE SUBSTRING(SSN,7,1) WHEN ''3'' THEN ''20'' || SUBSTRING(SSN,1,6)              ');
            Sql.Add('                                                                                     WHEN ''4'' THEN ''20'' || SUBSTRING(SSN,1,6)              ');
            Sql.Add('                                                                                     WHEN ''7'' THEN ''20'' || SUBSTRING(SSN,1,6)              ');
            Sql.Add('                                                                                     WHEN ''8'' THEN ''20'' || SUBSTRING(SSN,1,6)              ');
            Sql.Add('                                                                                    ELSE ''19'' || SUBSTRING(SSN,1,6) END)                     ');
            Sql.Add('                                                                                      , ' + Quotedstr(Trim(PY_DT)) + ') MM                     ');
            Sql.Add('                              FROM  GBCAREFT                                                                                                   ');
            Sql.Add('                              WHERE ID = ' + Quotedstr(Trim(tsa_ID)) + ' ) B                                                                   ');
            Sql.Add('            WHERE A.ID = B.ID                                                                                                                  ');
            Sql.Add('             AND A.SSN = B.SSN                                                                                                                 ');
            Sql.Add('             AND A.REL_CD NOT IN (''02'',''07'',''05'')                                                                                        ');
            Sql.Add('               AND A.FM_ALW_CLS = ''Y''                                                                                                        ');
            Sql.Add('   )  QQ                                                                                                                                       ');
           //2013.09.09 -end


            Open;

           //wADOQuery.SQL.SaveToFile('C:\GBMOSALT.TXT');
            tpm_ITM_MN := Fields[0].AsInteger;
        except
            on E: Exception do
            begin
                g_error := TRUE;
                wADOQuery.Destroy;
                ShowMessage('급여항목금액 table error' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;
    wADOQuery.Destroy;
    Result := tpm_ITM_MN;
end;

function fn_get_buyang_a_n(ID, PY_DT: string): String;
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

            Sql.Add(' SELECT COUNT(*) BCNT                                                                                     ' );
            Sql.Add('   FROM                                                                                                   ' );
            Sql.Add('       (                                                                                                  ' );
            Sql.Add('       SELECT A.REL_CD,                                                                                   ' );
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
            Sql.Add('        ) C                                                                                               ' );
            Sql.Add('   WHERE C.REL_CD = ''05''                                                                                ' );
            Sql.Add('     AND C.AGE <= 20                                                                                      ' );

            Open;

            if Fields[0].AsInteger >= 3 then
               Result := '3';

        except
            on E: Exception do
            begin
                g_error := TRUE;
                wADOQuery.Destroy;
                ShowMessage('급여항목금액 table error' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;
    wADOQuery.Destroy;
end;
{
function fn_get_buyang_n_tax(ID, PY_DT: String; var FTYPE: String): Integer;
var
    wADOQuery: TADOQuery;
    wRc: Integer;
    i: Integer;
begin
    Result := 1;  // 본인
    FTYPE  := 'G';// 일반

    Result := Result + fn_get_baiuja(ID, PY_DT);

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    with wADOQuery do
    begin
        try
            Sql.Clear;

            Sql.Add('  SELECT CASE C.REL_CD WHEN ''05'' THEN ''1'' ELSE ''2'' END FTYPE,                                       ' );
            Sql.Add('         COUNT(*) BCNT                                                                                    ' );
            Sql.Add('   FROM                                                                                                   ' );
            Sql.Add('       (                                                                                                  ' );
            Sql.Add('       SELECT A.REL_CD,                                                                                   ' );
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
            Sql.Add('                WHERE ID = ' + Quotedstr(Trim(ID)) + ' ) B                                            ' );
            Sql.Add('          WHERE A.ID = B.ID                                                                               ' );
            Sql.Add('            AND A.SSN = B.SSN                                                                             ' );
            Sql.Add('            AND A.FM_ALW_CLS = ''Y''                                                                      ' );
            Sql.Add('        ) C                                                                                               ' );
            Sql.Add('   WHERE ((C.REL_CD = ''05'') AND C.AGE <= 20)                                                            ' );
            Sql.Add('      OR ((C.REL_CD IN (''03'', ''10'', ''12'')) AND C.AGE >= 60)                                         ' );
            Sql.Add('      OR ((C.REL_CD IN (''04'', ''11'', ''13'')) AND C.AGE >= 55)                                         ' );
            Sql.Add('  GROUP BY  CASE C.REL_CD WHEN ''05'' THEN ''1'' ELSE ''2'' END                                           ' );
            Open;

            if RecordCount < 1 then
            begin
               wADOQuery.Destroy;
               exit;
            end;

            First;
            for i := 0 to RecordCount-1 do
            begin
               if (Trim(FieldByName('FTYPE').AsString) = '1') and
                  (FieldByName('BCNT').AsInteger >= 2) then
                  FTYPE := 'M';

               result := result + FieldByName('BCNT').AsInteger;

               Next;
            end;

        except
            on E: Exception do
            begin
                g_error := TRUE;
                wADOQuery.Destroy;
                ShowMessage('가족 공제 사항 table error' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;
    wADOQuery.Destroy;
end;
}
function fn_get_buyang_n_tax(ID: String; var FTYPE: String): Integer;
var
  wADOQuery: TADOQuery;
begin
    Result := 1;  // 본인
    FTYPE  := 'G';// 일반

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    with wADOQuery do
    begin
        try
            Sql.Clear;

            SQL.Add(' SELECT ISNULL(RTRIM(SPSE),''0'') SPSE,   ');
            SQL.Add('        DTAX_SPRT,                        ');
            SQL.Add('        ROLD_SPRT                         ');
            SQL.Add('   FROM GBSALBCT                          ');
            SQL.Add('  WHERE ID = :ID                          ');

            Parameters.ParamByName('ID').Value := Trim(ID);

            Open;

            if RecordCount < 1 then
            begin
               wADOQuery.Destroy;
               exit;
            end;

            First;

            Result := Result                      +
                      FieldByName('SPSE').AsInteger      +
                      FieldByName('DTAX_SPRT').AsInteger +
                      FieldByName('ROLD_SPRT').AsInteger ;

            if FieldByName('DTAX_SPRT').AsInteger >= 2 then
               FTYPE := 'M';

        except
            on E: Exception do
            begin
                g_error := TRUE;
                wADOQuery.Destroy;
                ShowMessage('가족 공제 사항 table error' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;
    wADOQuery.Destroy;
end;

function fn_get_buyang(ID, PY_DT: string): Integer;
var
    wADOQuery: TADOQuery;
    wRc: Integer;
begin
    result := 0;

    tpm_ITM_MN := 0; //* 급여항목 금액                */

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    with wADOQuery do
    begin
        try
            Sql.Clear;

            Sql.Add(' SELECT COUNT(*) AA FROM (                                                                                                                        ');
            Sql.Add(' SELECT * FROM (                                                                                                                                  ');
            Sql.Add('         SELECT B.*,                                                                                                                              ');
            Sql.Add('                CASE WHEN SUBSTRING(B.BIRTH,7,2) < SUBSTRING(' + Quotedstr(Trim(PY_DT)) + ',7,2) THEN B.MM + 1                                    ');
            Sql.Add('                     WHEN SUBSTRING(B.BIRTH,7,2) = SUBSTRING(' + Quotedstr(Trim(PY_DT)) + ',7,2) THEN B.MM                                        ');
            Sql.Add('                     ELSE B.MM - 1 END KK                                                                                                         ');
            Sql.Add('           FROM GBCAREFT A, (                                                                                                                     ');
            Sql.Add('                             SELECT ID, SSN,                                                                                                      ');
            Sql.Add('                             CASE SUBSTRING(SSN,7,1) WHEN ''3'' THEN ''20'' || SUBSTRING(SSN,1,6) WHEN ''4'' THEN ''20'' || SUBSTRING(SSN,1,6)    ');
            Sql.Add('                                                     WHEN ''7'' THEN ''20'' || SUBSTRING(SSN,1,6) WHEN ''8'' THEN ''20'' || SUBSTRING(SSN,1,6)    ');
            Sql.Add('           ELSE ''19'' || SUBSTRING(SSN,1,6) END BIRTH,                                                                                           ');
            Sql.Add('           DATEDIFF(MM,CONVERT(DATETIME, CASE SUBSTRING(SSN,7,1) WHEN ''3'' THEN ''20'' || SUBSTRING(SSN,1,6)                                     ');
            Sql.Add('                                                                 WHEN ''4'' THEN ''20'' || SUBSTRING(SSN,1,6)                                     ');
            Sql.Add('                                                                 WHEN ''7'' THEN ''20'' || SUBSTRING(SSN,1,6)                                     ');
            Sql.Add('                                                                 WHEN ''8'' THEN ''20'' || SUBSTRING(SSN,1,6)                                     ');
            Sql.Add('                                                                 ELSE ''19'' || SUBSTRING(SSN,1,6) END)                                           ');
            Sql.Add('                                                                 , ' + Quotedstr(Trim(PY_DT)) + '  ) MM                                           ');
            Sql.Add('           FROM  GBCAREFT                                                                                                                         ');
            Sql.Add('           WHERE ID = ' + Quotedstr(Trim(tsa_ID)) + ' ) B                                                                                         ');
            Sql.Add('           WHERE A.ID = B.ID                                                                                                                      ');
            Sql.Add('           AND A.SSN = B.SSN                                                                                                                      ');
            Sql.Add('           AND A.REL_CD IN (''05'')                                                                                                               ');
            Sql.Add('           AND A.FM_ALW_CLS = ''Y''                                                                                                               ');
            Sql.Add('           AND SUBSTRING(B.BIRTH,5,2) = SUBSTRING(' + Quotedstr(Trim(PY_DT)) + ',5,2)                                                             ');

            Sql.Add('           UNION ALL                                                                                                                              ');

            Sql.Add('           SELECT B.*,                                                                                                                            ');
            Sql.Add('                  B.MM KK                                                                                                                         ');
            Sql.Add('             FROM GBCAREFT A, (                                                                                                                   ');
            Sql.Add('                SELECT ID, SSN,                                                                                                                   ');
            Sql.Add('                       CASE SUBSTRING(SSN,7,1) WHEN ''3'' THEN ''20'' || SUBSTRING(SSN,1,6) WHEN ''4'' THEN ''20'' || SUBSTRING(SSN,1,6)          ');
            Sql.Add('                                               WHEN ''7'' THEN ''20'' || SUBSTRING(SSN,1,6) WHEN ''8'' THEN ''20'' || SUBSTRING(SSN,1,6)          ');
            Sql.Add('                                     ELSE ''19'' || SUBSTRING(SSN,1,6) END BIRTH,                                                                 ');
            Sql.Add('                                     DATEDIFF(MM,CONVERT(DATETIME, CASE SUBSTRING(SSN,7,1) WHEN ''3'' THEN ''20'' || SUBSTRING(SSN,1,6)           ');
            Sql.Add('                                                                                           WHEN ''4'' THEN ''20'' || SUBSTRING(SSN,1,6)           ');
            Sql.Add('                                                                                           WHEN ''7'' THEN ''20'' || SUBSTRING(SSN,1,6)           ');
            Sql.Add('                                                                                           WHEN ''8'' THEN ''20'' || SUBSTRING(SSN,1,6)           ');
            Sql.Add('                                                                                            ELSE ''19'' || SUBSTRING(SSN,1,6) END)                ');
            Sql.Add('                                                                                          , ' + Quotedstr(Trim(PY_DT)) + ' ) MM                   ');
            Sql.Add('                              FROM  GBCAREFT                                                                                                      ');
            Sql.Add('                                WHERE ID = ' + Quotedstr(Trim(tsa_ID)) + '  ) B                                                                   ');
            Sql.Add('           WHERE A.ID = B.ID                                                                                                                      ');
            Sql.Add('            AND A.SSN = B.SSN                                                                                                                     ');
            Sql.Add('           AND A.REL_CD IN (''05'')                                                                                                               ');
            Sql.Add('            AND A.FM_ALW_CLS = ''Y''                                                                                                              ');
            Sql.Add('            AND SUBSTRING(B.BIRTH,5,2) <> SUBSTRING(' + Quotedstr(Trim(PY_DT)) + ',5,2)  ) PP                                                     ');
            Sql.Add('           WHERE PP.KK <= 240                                                                                                                     ');

            Sql.Add('           UNION ALL                                                                                                                              ');

            Sql.Add('            SELECT B.*,                                                                                                                           ');
            Sql.Add('                   B.MM KK                                                                                                                        ');
            Sql.Add('              FROM GBCAREFT A, (                                                                                                                  ');
            Sql.Add('                                 SELECT ID, SSN,                                                                                                  ');
            Sql.Add('                                 CASE SUBSTRING(SSN,7,1) WHEN ''3'' THEN ''20'' || SUBSTRING(SSN,1,6) WHEN ''4'' THEN ''20'' || SUBSTRING(SSN,1,6)');
            Sql.Add('                                                         WHEN ''7'' THEN ''20'' || SUBSTRING(SSN,1,6) WHEN ''8'' THEN ''20'' || SUBSTRING(SSN,1,6)');
            Sql.Add('                                                                 ELSE ''19'' || SUBSTRING(SSN,1,6) END BIRTH,                                     ');
            Sql.Add('                               DATEDIFF(MM,CONVERT(DATETIME, CASE SUBSTRING(SSN,7,1) WHEN ''3'' THEN ''20'' || SUBSTRING(SSN,1,6)                 ');
            Sql.Add('                                                                                     WHEN ''4'' THEN ''20'' || SUBSTRING(SSN,1,6)                 ');
            Sql.Add('                                                                                     WHEN ''7'' THEN ''20'' || SUBSTRING(SSN,1,6)                 ');
            Sql.Add('                                                                                     WHEN ''8'' THEN ''20'' || SUBSTRING(SSN,1,6)                 ');
            Sql.Add('                                                                                    ELSE ''19'' || SUBSTRING(SSN,1,6) END)                        ');
            Sql.Add('                                                                                      , ' + Quotedstr(Trim(PY_DT)) + ') MM                        ');
            Sql.Add('                              FROM  GBCAREFT                                                                                                      ');
            Sql.Add('                              WHERE ID = ' + Quotedstr(Trim(tsa_ID)) + ' ) B                                                                      ');
            Sql.Add('            WHERE A.ID = B.ID                                                                                                                     ');
            Sql.Add('             AND A.SSN = B.SSN                                                                                                                    ');
            Sql.Add('             AND A.REL_CD NOT IN (''02'',''07'',''05'')                                                                                           ');
            Sql.Add('               AND A.FM_ALW_CLS = ''Y'' ) QQ                                                                                                      ');
            Open;
            tpm_ITM_MN := Fields[0].AsInteger;
        except
            on E: Exception do
            begin
                g_error := TRUE;
                wADOQuery.Destroy;
                ShowMessage('급여항목금액 table error' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;
    wADOQuery.Destroy;
    Result := tpm_ITM_MN;
end;

function fn_get_sBoyoug(ID, PY_DT: string): Integer;
var
    wADOQuery: TADOQuery;
    wRc: Integer;
begin
    result := 0;

    tpm_ITM_MN := 0; //* 급여항목 금액                */

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    with wADOQuery do
    begin
        try
            Sql.Clear;

            Sql.Add(' SELECT COUNT(*) FROM (                                                                                                                        ');
            Sql.Add('         SELECT B.*,                                                                                                                           ');
            Sql.Add('                CASE WHEN SUBSTRING(B.BIRTH,7,2) < SUBSTRING(' + Quotedstr(Trim(PY_DT)) + ',7,2) THEN B.MM + 1                                 ');
            Sql.Add('                     WHEN SUBSTRING(B.BIRTH,7,2) = SUBSTRING(' + Quotedstr(Trim(PY_DT)) + ',7,2) THEN B.MM                                     ');
            Sql.Add('                     ELSE B.MM - 1 END KK                                                                                                      ');
            Sql.Add('           FROM GBCAREFT A, (                                                                                                                  ');
            Sql.Add('                             SELECT ID, SSN,                                                                                                   ');
            Sql.Add('                             CASE SUBSTRING(SSN,7,1) WHEN ''3'' THEN ''20'' || SUBSTRING(SSN,1,6) WHEN ''4'' THEN ''20'' || SUBSTRING(SSN,1,6) ');
            Sql.Add('                                                     WHEN ''7'' THEN ''20'' || SUBSTRING(SSN,1,6) WHEN ''8'' THEN ''20'' || SUBSTRING(SSN,1,6) ');
            Sql.Add('           ELSE ''19'' || SUBSTRING(SSN,1,6) END BIRTH,                                                                                        ');
            Sql.Add('           DATEDIFF(MM,CONVERT(DATETIME, CASE SUBSTRING(SSN,7,1) WHEN ''3'' THEN ''20'' || SUBSTRING(SSN,1,6)                                  ');
            Sql.Add('                                                                 WHEN ''4'' THEN ''20'' || SUBSTRING(SSN,1,6)                                  ');
            Sql.Add('                                                                 WHEN ''7'' THEN ''20'' || SUBSTRING(SSN,1,6)                                  ');
            Sql.Add('                                                                 WHEN ''8'' THEN ''20'' || SUBSTRING(SSN,1,6)                                  ');
            Sql.Add('                                                                 ELSE ''19'' || SUBSTRING(SSN,1,6) END)                                        ');
            Sql.Add('                                                                 , ' + Quotedstr(Trim(PY_DT)) + '  ) MM                                        ');
            Sql.Add('           FROM  GBCAREFT                                                                                                                      ');
            Sql.Add('           WHERE ID = ' + Quotedstr(Trim(tsa_ID)) + ' ) B                                                                                      ');
            Sql.Add('           WHERE A.ID = B.ID                                                                                                                   ');
            Sql.Add('           AND A.SSN = B.SSN                                                                                                                   ');
            Sql.Add('           AND A.REL_CD IN (''05'')                                                                                                            ');
            Sql.Add('           AND A.BRNGUP = ''Y''                                                                                                                ');
            Sql.Add('           AND SUBSTRING(B.BIRTH,5,2) = SUBSTRING(' + Quotedstr(Trim(PY_DT)) + ',5,2)                                                          ');

            Sql.Add('           UNION ALL                                                                                                                           ');

            Sql.Add('           SELECT B.*,                                                                                                                         ');
            Sql.Add('                  B.MM KK                                                                                                                      ');
            Sql.Add('             FROM GBCAREFT A, (                                                                                                                ');
            Sql.Add('                SELECT ID, SSN,                                                                                                                ');
            Sql.Add('                       CASE SUBSTRING(SSN,7,1) WHEN ''3'' THEN ''20'' || SUBSTRING(SSN,1,6) WHEN ''4'' THEN ''20'' || SUBSTRING(SSN,1,6)       ');
            Sql.Add('                                               WHEN ''7'' THEN ''20'' || SUBSTRING(SSN,1,6) WHEN ''8'' THEN ''20'' || SUBSTRING(SSN,1,6)       ');
            Sql.Add('                                     ELSE ''19'' || SUBSTRING(SSN,1,6) END BIRTH,                                                              ');
            Sql.Add('                                     DATEDIFF(MM,CONVERT(DATETIME, CASE SUBSTRING(SSN,7,1) WHEN ''3'' THEN ''20'' || SUBSTRING(SSN,1,6)        ');
            Sql.Add('                                                                                           WHEN ''4'' THEN ''20'' || SUBSTRING(SSN,1,6)        ');
            Sql.Add('                                                                                           WHEN ''7'' THEN ''20'' || SUBSTRING(SSN,1,6)        ');
            Sql.Add('                                                                                           WHEN ''8'' THEN ''20'' || SUBSTRING(SSN,1,6)        ');
            Sql.Add('                                                                                            ELSE ''19'' || SUBSTRING(SSN,1,6) END)             ');
            Sql.Add('                                                                                          , ' + Quotedstr(Trim(PY_DT)) + ' ) MM                ');
            Sql.Add('                              FROM  GBCAREFT                                                                                                   ');
            Sql.Add('                                WHERE ID = ' + Quotedstr(Trim(tsa_ID)) + '  ) B                                                                ');
            Sql.Add('           WHERE A.ID = B.ID                                                                                                                   ');
            Sql.Add('            AND A.SSN = B.SSN                                                                                                                  ');
            Sql.Add('           AND A.REL_CD IN (''05'')                                                                                                            ');
            Sql.Add('            AND A.BRNGUP = ''Y''                                                                                                           ');
            Sql.Add('            AND SUBSTRING(B.BIRTH,5,2) <> SUBSTRING(' + Quotedstr(Trim(PY_DT)) + ',5,2)  ) PP                                                  ');
            Sql.Add('           WHERE PP.KK >= 12 AND PP.KK <= 72                                                                                                   ');
            Open;
            tpm_ITM_MN := Fields[0].AsInteger;
        except
            on E: Exception do
            begin
                g_error := TRUE;
                wADOQuery.Destroy;
                ShowMessage('급여항목금액 table error' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;
    wADOQuery.Destroy;
    Result := tpm_ITM_MN;
end;

function fn_get_emp_ja(): Integer;
var
    i_return: Integer;
begin
    Result := 0;
    i_return := 0;

    i_NTMP1 := 0;
    i_NTMP2 := 0;
    tmo_PY_T_SUM := 0;

    tmo_PY_T_SUM := tmo_PYMT_BON     + //*본봉             PY01-AMT(02)*/
                    tmo_DUTY_ALW     + //*직책수당         PY01-AMT(03)*/
                    tmo_TRAF_SPRT_M  + //*교통보조비       PY01-AMT(17)*/
                    tmo_FAMLY_ALW    + //*가족수당         PY01-AMT(18)*/
                    tmo_OTH5_ALW     + //*기타수당5 => 장애인진료수당       PY01-AMT(22)*/
                    tmo_SDAY_ALW     + //*장애인의날 진료지원수당코드       PY01-AMT(22)*/
                    tmo_BNS_ALW      + //*상여수당                          PY01-AMT(22)*/
                    tmo_WFARE_ALW    + //*선택적복지수당
                    tmo_OTHER_PY3    +
                    tmo_LTERM_ALW    +
                    tmo_TEEN_FEE     + //*중고학자금       PY01-AMT(25)*/
                    tmo_UNIV_SPRT    + //*대학학비보조     PY01-AMT(26)*/
                    tmo_HOLI_ALW     + //*휴일근무수당     PY01-AMT(28)*/
                    tmo_OT_ALW       + //*시간외수당       PY01-AMT(29)*/
                    tmo_PTM_PTMPY    + //*시간제시간급     PY01-AMT(32)*/
                    tmo_PTM_PMMPY    + //*시간제시간급     PY01-AMT(32)*/
                    tmo_PTM_OTPY     + //*시간제ＯＴ수당   PY01-AMT(33)*/
                    tmo_BNS          + //*상여금        PY01-AMT(34)*/
                    tmo_SPC_BNS      + //*특별상여금    PY01-AMT(35)*/
                    tmo_INCNTIV      + //*성과급        PY01-AMT(38)*/
                    tmo_NOREST_ALW   + //*연월차수당    PY01-AMT(39)*/
                    tmo_TVAC_BON     + //*명절휴가비       PY01-AMT(81)*/
                    tmo_STVAC_BON    - //*명절휴가비       PY01-AMT(81)*/
                    tmo_OTH_D_MN2;

   //* 고용주라서 고용보험을 안떼는가? ▶ ※직종 '01'은 원장 */
    if (Copy(tsa_JOBTYPE_CD, 1, 2) = '01') then
        Exit
    else
    begin // 0.0045로 변경 20040812 moon
        if (Copy(tsa_JOBTYPE1_CD, 1, 1) = '4') then //*-- 시간제는 무조건 급여총액의 0.5%임 --*/
        begin
            i_NTMP1 := Trunc(tmo_PY_T_SUM * 0.0045); //* 급여총액  PY01-AMT(77) - 비산정 금액*/ --> 확인필하시오!!!!
            i_return := cut_10(i_NTMP1);
        end
        else
        begin   // 고용보험 계산시 장애인의 날 행사지원 수당은 포합이 될까? 안될까? 일단 포함하여 계산
           { i_NTMP2 := (tmo_FAMLY_ALW  +  //*가족수당       */
                        tmo_TEEN_FEE   +  //* 중고학자금     */
                        tmo_UNIV_SPRT  +  //* 대학학비보조   */
                        tmo_INCNTIV);     //* 성과급         */
            i_NTMP1 := tmo_PY_T_SUM - i_NTMP2; //* 급여총액  PY01-AMT(77) - 비산정 금액*/
            }
             //고용보험은 급여총액-비과세금액=장치는 비과세금액이 없음으로 그냥 급여총액
             //2019.07.19까지 사용본  i_NTMP1 :=  tmo_PY_T_SUM;
             //2019.07.19 오성진선생님요청 15:29  총액에서 비과세금액 제외처리
              i_NTMP1 :=  tmo_PY_T_SUM - tmo_EXEMPT ;
//            i_NTMP1  := Trunc(i_NTMP1 * 0.0045);
            if copy(PAY_DT,1,6) < '201306' then
            i_NTMP1  := fn_get_Tax_Rate('04', i_NTMP1)
            else if (copy(PAY_DT,1,6) >= '201306') and  (copy(PAY_DT,1,6) < '201910')  then
            i_NTMP1  := Trunc(i_NTMP1 * 0.0065)
            else
            i_NTMP1  := Trunc(i_NTMP1 * 0.008);


            i_return := cut_10(i_NTMP1);
        end;
    end;
    Result := i_return;
end;


function fn_get_emp_ja_c(PY_DT, PY_CD, ID: String): Integer;
var
  AQuery: TADOQuery;
begin
   Result := 0;

   i_NTMP1 := 0;
   i_NTMP2 := 0;
   tmo_PY_T_SUM := 0;

   try
       AQuery := TADOQuery.Create(Application);
       AQuery.Connection := GBDMS.ADOConnection1;
       AQuery.LockType := ltBatchOptimistic;
       with AQuery do
       begin
           SQL.Clear;
           Sql.Add(' SELECT PYMT_BON      ,   ');
           Sql.Add('        DUTY_ALW      ,   ');
           Sql.Add('        PRTRT_ALW     ,   ');
           Sql.Add('        LDR_ALW       ,   ');
           Sql.Add('        FXMN_ALW      ,   ');
           Sql.Add('        LTERM_ALW     ,   ');
           Sql.Add('        LVSPRT_ALW    ,   ');
           Sql.Add('        MEAL_SPRT_M   ,   ');
           Sql.Add('        TRAF_SPRT_M   ,   ');
           Sql.Add('        FAMLY_ALW     ,   ');
           Sql.Add('        OTH2_ALW      ,   ');
           Sql.Add('        OTH3_ALW      ,   ');
           Sql.Add('        OTH4_ALW      ,   ');
           Sql.Add('        OTH5_ALW      ,   ');
           Sql.Add('        BNS_ALW       ,   ');
           Sql.Add('        SDAY_ALW      ,   ');
           Sql.Add('        WFARE_ALW     ,   ');
           Sql.Add('        OTHER_PY1     ,   ');
           Sql.Add('        OTHER_PY2     ,   ');
           Sql.Add('        OTHER_PY3     ,   ');
           Sql.Add('        TEEN_FEE      ,   ');
           Sql.Add('        UNIV_SPRT     ,   ');
           Sql.Add('        HOLI_ALW      ,   ');
           Sql.Add('        OT_ALW        ,   ');
           Sql.Add('        NGT_ALW       ,   ');
           Sql.Add('        NNGT_ALW      ,   ');
           Sql.Add('        PTM_PTMPY     ,   ');
           Sql.Add('        PTM_PMMPY     ,   ');
           Sql.Add('        PTM_OTPY      ,   ');
           Sql.Add('        BNS           ,   ');
           Sql.Add('        SPC_BNS       ,   ');
           Sql.Add('        PTRAIN_MN     ,   ');
           Sql.Add('        ATT_ALW       ,   ');
           Sql.Add('        INCNTIV       ,   ');
           Sql.Add('        NOREST_ALW    ,   ');
           Sql.Add('        TVAC_BON      ,   ');
           Sql.Add('        STVAC_BON     ,   ');
           Sql.Add('        RSRCH_ALW     ,   ');
           Sql.Add('        NT_TEACH_S    ,   ');
           Sql.Add('        FX_EDU_S      ,   ');
           Sql.Add('        BOOK_MAGA     ,   ');
           Sql.Add('        TRA_SPRT_ALW  ,   ');
           Sql.Add('        OTH_DR        ,   ');
           Sql.Add('        NPEN_DCSN     ,   ');
           Sql.Add('        HEALTH_ALW    ,   ');
           Sql.Add('        COO_TRT_ALW   ,   ');
           Sql.Add('        SP_E_ALW      ,   ');
           Sql.Add('        OTH_D_MN2         ');
           Sql.Add(' FROM GBMOSALT            ');
           Sql.Add('WHERE ID    = :ID         ');
           Sql.Add('  AND PY_DT = :PY_DT      ');
           Sql.Add('  AND PY_CD = :PY_CD      ');

           Parameters.ParamByName('ID').Value    := Trim(ID);
           Parameters.ParamByName('PY_DT').Value := Trim(PY_DT);
           Parameters.ParamByName('PY_CD').Value := Trim(PY_CD);

           Open;
           if RecordCount > 0 then
           begin

              tmo_PY_T_SUM := FieldByName('PYMT_BON').AsInteger     + //*본봉             PY01-AMT(02)*/
                              FieldByName('DUTY_ALW').AsInteger     + //*직책수당         PY01-AMT(03)*/
                              FieldByName('TRAF_SPRT_M').AsInteger  + //*교통보조비       PY01-AMT(17)*/
                              FieldByName('FAMLY_ALW').AsInteger    + //*가족수당         PY01-AMT(18)*/
                              FieldByName('OTH5_ALW').AsInteger     + //*기타수당5 => 장애인진료수당       PY01-AMT(22)*/
                              FieldByName('BNS_ALW').AsInteger      + //*상여수당
                              FieldByName('SDAY_ALW').AsInteger     + //*장애인의날 진료지원수당코드       PY01-AMT(22)*/
                              FieldByName('WFARE_ALW').AsInteger    + //* 선택적복지수당
                              FieldByName('OTHER_PY3').AsInteger    + //*기타지급2        PY01-AMT(24)*/
                              FieldByName('TEEN_FEE').AsInteger     + //*중고학자금       PY01-AMT(25)*/
                              FieldByName('UNIV_SPRT').AsInteger    + //*대학학비보조     PY01-AMT(26)*/
                              FieldByName('HOLI_ALW').AsInteger     + //*휴일근무수당     PY01-AMT(28)*/
                              FieldByName('OT_ALW').AsInteger       + //*시간외수당       PY01-AMT(29)*/
                              FieldByName('PTM_PTMPY').AsInteger    + //*시간제시간급     PY01-AMT(32)*/
                              FieldByName('PTM_PMMPY').AsInteger    + //*시간제시간급     PY01-AMT(32)*/
                              FieldByName('PTM_OTPY').AsInteger     + //*시간제ＯＴ수당   PY01-AMT(33)*/
                              FieldByName('BNS').AsInteger          + //*상여금        PY01-AMT(34)*/
                              FieldByName('SPC_BNS').AsInteger      + //*특별상여금    PY01-AMT(35)*/
                              FieldByName('INCNTIV').AsInteger      + //*성과급        PY01-AMT(38)*/
                              FieldByName('NOREST_ALW').AsInteger   + //*연월차수당    PY01-AMT(39)*/
                              FieldByName('TVAC_BON').AsInteger     + //*명절휴가비       PY01-AMT(81)*/
                              FieldByName('STVAC_BON').AsInteger    - //*명절휴가비       PY01-AMT(81)*/
                              FieldByName('OTH_D_MN2').AsInteger;

             //* 고용주라서 고용보험을 안떼는가? ▶ ※직종 '01'은 원장 */
              if (Copy(tsa_JOBTYPE_CD, 1, 2) = '01') then
                  Exit
              else
              begin // 0.0045로 변경 20040812 moon
                  if (Copy(tsa_JOBTYPE1_CD, 1, 1) = '4') then //*-- 시간제는 무조건 급여총액의 0.5%임 --*/
                  begin
                      i_NTMP1 := Trunc(i_NTMP1 * fn_get_Tax_V_Rate('04', '0') * 0.01); //* 급여총액  PY01-AMT(77) - 비산정 금액*/ --> 확인필하시오!!!!
                      Result  := cut_10(i_NTMP1);
                  end
                  else
                  begin   // 고용보험 계산시 장애인의 날 행사지원 수당은 포합이 될까? 안될까? 일단 포함하여 계산
                      i_NTMP2 := (FieldByName('FAMLY_ALW').AsInteger +  //*가족수당       */
                                  FieldByName('TEEN_FEE').AsInteger  +  //* 중고학자금     */
                                  FieldByName('UNIV_SPRT').AsInteger +  //* 대학학비보조   */
                                  FieldByName('INCNTIV').AsInteger   );     //* 성과급         */

                      i_NTMP1 := tmo_PY_T_SUM - i_NTMP2; //* 급여총액  PY01-AMT(77) - 비산정 금액*/

                      i_NTMP1  := Trunc(i_NTMP1 * fn_get_Tax_V_Rate('04', '0') * 0.01);
                      Result := cut_10(i_NTMP1);
                  end;
              end;
           end;
       end;
   except
       on E: Exception do
       begin

       end;
   end;
   AQuery.Destroy;

end;


function fn_get_emp_ja_sa(amt: Integer): Integer;
begin
   Result := fn_get_Tax_Rate('04', amt);
end;

function fn_get_emp_ja_s(): Integer;
var
    i_return: Integer;
begin
    Result := 0;
    i_return := 0;

    i_NTMP1 := 0;
    i_NTMP2 := 0;
    tss_PY_T_SUM := 0;


    tss_PY_T_SUM := tss_PYMT_BON     + //*본봉             PY01-AMT(02)*/
                    tss_DUTY_ALW     + //*직책수당         PY01-AMT(03)*/
                    tss_TRAF_SPRT_M  + //*교통보조비       PY01-AMT(17)*/
                    tss_FAMLY_ALW    + //*가족수당         PY01-AMT(18)*/
                    tss_OTH5_ALW     + //*기타수당5 => 장애인진료수당       PY01-AMT(22)*/
                    tss_BNS_ALW      + //*상여수당5
                    tss_SDAY_ALW     + //*기타수당5 => 장애인진료수당       PY01-AMT(22)*/
                    tss_WFARE_ALW    + //*기타지급1        PY01-AMT(23)*/
                    tss_OTHER_PY3    + //*기타지급2        PY01-AMT(24)*/
                    tss_TEEN_FEE     + //*중고학자금       PY01-AMT(25)*/
                    tss_UNIV_SPRT    + //*대학학비보조     PY01-AMT(26)*/
                    tss_HOLI_ALW     + //*휴일근무수당     PY01-AMT(28)*/
                    tss_OT_ALW       + //*시간외수당       PY01-AMT(29)*/
                    tss_PTM_PTMPY    + //*시간제시간급     PY01-AMT(32)*/
                    tss_PTM_PMMPY    + //*시간제시간급     PY01-AMT(32)*/
                    tss_PTM_OTPY     + //*시간제ＯＴ수당   PY01-AMT(33)*/
                    tss_BNS          + //*상여금        PY01-AMT(34)*/
                    tss_SPC_BNS      + //*특별상여금    PY01-AMT(35)*/
                    tss_INCNTIV      + //*성과급        PY01-AMT(38)*/
                    tss_NOREST_ALW   + //*연월차수당    PY01-AMT(39)*/
                    tss_TVAC_BON     + //*명절휴가비       PY01-AMT(81)*/
                    tss_STVAC_BON    - //*명절휴가비       PY01-AMT(81)*/
                    tss_OTH_D_MN2;

   //* 고용주라서 고용보험을 안떼는가? ▶ ※직종 '01'은 원장 */
    if (Copy(tsa_JOBTYPE_CD, 1, 2) = '01') then
        Exit
    else
    begin // 0.0045로 변경 20040812 moon
        if (Copy(tsa_JOBTYPE1_CD, 1, 1) = '4') then //*-- 시간제는 무조건 급여총액의 0.5%임 --*/
        begin
            i_NTMP1 := Trunc(tss_PY_T_SUM * 0.0045); //* 급여총액  PY01-AMT(77) - 비산정 금액*/ --> 확인필하시오!!!!
            i_return := cut_10(i_NTMP1);
        end
        else
        begin
            i_NTMP2 := (tss_FAMLY_ALW  +  //*가족수당       */
                        tss_TEEN_FEE   +  //* 중고학자금     */
                        tss_UNIV_SPRT  +  //* 대학학비보조   */
                        tss_INCNTIV);     //* 성과급         */

            i_NTMP1 := tss_PY_T_SUM - i_NTMP2; //* 급여총액  PY01-AMT(77) - 비산정 금액*/

//            i_NTMP1  := Trunc(i_NTMP1 * 0.0045);

            i_NTMP1 := fn_get_Tax_Rate('04', i_NTMP1);
            i_return := cut_10(i_NTMP1);
        end;
    end;
    Result := i_return;
end;

{*----------------------------------------------------------------------------*
 *   세금 요율  *
 *----------------------------------------------------------------------------*}
function fn_get_Tax_V_Rate(sTaxType: String; RType: String): Double; // 0: 개인, 1: 사업자
const
  RTYP_E = '0';
  RTYP_C = '1';
var
  wADOQuery: TADOQuery;
  sSql: string;
begin
   result := 0;

   if Trim(sTaxType) = '' then exit;

   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GBDMS.ADOConnection1;
   with wADOQuery do
   begin
      Close;
      SQL.Clear;

      sSql := ' SELECT IN_CLS,  ' +
              '        E_RATE,  ' +
              '        C_RATE   ' +
              '   FROM GBSINTAX ' +
              '  WHERE IN_CLS =''' + Trim(sTaxType) + '''';

      Sql.Add(sSql);
      Open;

      if RecordCount <= 0 then
      begin
         wADOQuery.Destroy;
         exit;
      end;

      if RType = RTYP_E then
        Result := FieldByName('E_RATE').AsFloat
      else
        Result := FieldByName('C_RATE').AsFloat;
   end;
   wADOQuery.Destroy;
end;

function fn_get_Tax_Rate(sTaxType: String; amt: Integer): Integer;
var
  wADOQuery: TADOQuery;
  sSql: string;
begin
   result := amt;

   if Trim(sTaxType) = '' then exit;

   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GBDMS.ADOConnection1;
   with wADOQuery do
   begin
      Close;
      SQL.Clear;

      sSql := ' SELECT IN_CLS,  ' +
              '        MIN_SAL, ' +
              '        MAX_SAL, ' +
              '        E_RATE,  ' +
              '        C_RATE   ' +
              '   FROM GBSINTAX ' +
              '  WHERE IN_CLS =''' + Trim(sTaxType) + '''';

      Sql.Add(sSql);
      Open;

      if RecordCount <= 0 then
      begin
         wADOQuery.Destroy;
         exit;
      end;

      if ((FieldByName('MIN_SAL').AsCurrency = 0) and (FieldByName('MAX_SAL').AsCurrency = 0)) or
         ((FieldByName('MIN_SAL').AsCurrency <= amt) and (FieldByName('MAX_SAL').AsCurrency >= amt)) then
         i_NTMP1 := Trunc(amt * FieldByName('E_RATE').AsCurrency / 100)
      else begin
         if amt < FieldByName('MIN_SAL').AsCurrency then
            i_NTMP1 := Trunc(FieldByName('MIN_SAL').AsCurrency * FieldByName('E_RATE').AsCurrency / 100)
         else if amt > FieldByName('MAX_SAL').AsCurrency then
            i_NTMP1 := Trunc(FieldByName('MAX_SAL').AsCurrency * FieldByName('E_RATE').AsCurrency / 100);
      end;

   end;
   wADOQuery.Destroy;
   result := i_NTMP1;

end;
{*----------------------------------------------------------------------------*
 *   국민연금
 *----------------------------------------------------------------------------*}
function fn_get_gugmin_ja(): Integer;
var
    i_return: Integer;
begin
    Result := 0;
    i_return := 0;

    i_NTMP1 := 0;
    i_NTMP2 := 0;
    tmo_PY_T_SUM := 0;

    tmo_PY_T_SUM := tmo_PYMT_BON     + //*본봉             PY01-AMT(02)*/
                    tmo_DUTY_ALW     + //*직책수당         PY01-AMT(03)*/
                    tmo_JOB_ALW      + //*직무수당         PY01-AMT(04)*/
                    tmo_TRT_ALW      + //*진료수당         PY01-AMT(05)*/
                    tmo_PRTRT_ALW    + //*지정진료수당     PY01-AMT(06)*/
                    tmo_TECH_ALW     + //*기술수당         PY01-AMT(07)*/
                    tmo_JD_ALW       + //*전담수당         PY01-AMT(07)*/ // 2008-01-14
                    tmo_MNTR_ALW     + //*출납수당         PY01-AMT(08)*/
                    tmo_SPEC_ALW     + //*별정수당         PY01-AMT(09)*/
                    tmo_AUDT_ALW     + //*감사수당         PY01-AMT(10)*/
                    tmo_SEC_ALW      + //*비서수당         PY01-AMT(11)*/
                    tmo_LDR_ALW      + //*봉급조정수당     PY01-AMT(12)*/
                    tmo_FXMN_ALW     + //*정액수당         PY01-AMT(13)*/
                    tmo_LTERM_ALW    + //*장기근속수당     PY01-AMT(14)*/
                    tmo_LVSPRT_ALW   + //*가계보조수당     PY01-AMT(15)*/
                    tmo_MEAL_SPRT_M  + //*급식보조비       PY01-AMT(16)*/
                    tmo_TRAF_SPRT_M  + //*교통보조비       PY01-AMT(17)*/
                    tmo_FAMLY_ALW    + //*가족수당         PY01-AMT(18)*/
                    tmo_DNGR_ALW     + //*위험수당         PY01-AMT(19)*/
                    tmo_DWOO_ALW     + //*대우수당                     */
                    tmo_OTH1_ALW     + //*대민업무지원비   PY01-AMT(20)*/
                    tmo_OTH2_ALW     + //*기타수당2 =>보건수당        PY01-AMT(21)*/
                    tmo_OTH3_ALW     + //*기타수당3        PY01-AMT(22)*/
                    tmo_OTH4_ALW     + //*기타수당4        PY01-AMT(21)*/
                    tmo_OTH5_ALW     + //*기타수당5 => 장애인진료수당       PY01-AMT(22)*/
                    tmo_BNS_ALW      + //*기타수당5 => 상여수당             PY01-AMT(22)*/

                    tmo_OTHER_PY1    + //*기타지급1        PY01-AMT(23)*/
                    tmo_OTHER_PY2    + //*기타지급2        PY01-AMT(24)*/
                    tmo_OTHER_PY3    + //*기타지급2        PY01-AMT(24)*/
                    tmo_TEEN_FEE     + //*중고학자금       PY01-AMT(25)*/
                    tmo_UNIV_SPRT    + //*대학학비보조     PY01-AMT(26)*/
                    tmo_PRMT_ALW     + //*업무보조비       PY01-AMT(27)*/
                    tmo_HOLI_ALW     + //*휴일근무수당     PY01-AMT(28)*/
                    tmo_OT_ALW       + //*시간외수당       PY01-AMT(29)*/
                    tmo_NGT_ALW      + //*야간근무수당     PY01-AMT(30)*/
                    tmo_NNGT_ALW     + //*통상야근수당     PY01-AMT(31)*/
                    tmo_PTM_PTMPY    + //*시간제시간급     PY01-AMT(32)*/
                    tmo_PTM_PMMPY    + //*시간제시간급     PY01-AMT(32)*/
                    tmo_PTM_OTPY     + //*시간제ＯＴ수당   PY01-AMT(33)*/
                    tmo_BNS          + //*상여금        PY01-AMT(34)*/
                    tmo_SPC_BNS      + //*특별상여금    PY01-AMT(35)*/
                    tmo_PTRAIN_MN    + //*체력단련비    PY01-AMT(36)*/
                    tmo_ATT_ALW      + //*정근수당      PY01-AMT(37)*/
                    tmo_INCNTIV      + //*성과급        PY01-AMT(38)*/
                    tmo_NOREST_ALW   + //*연월차수당    PY01-AMT(39)*/
                    tmo_TVAC_BON     + //*명절휴가비       PY01-AMT(81)*/
                    tmo_STVAC_BON    + //*명절휴가비       PY01-AMT(81)*/
                    tmo_RSRCH_ALW    + //*연구보조비       PY01-AMT(82)*/
                    tmo_NT_TEACH_S   + //*국고교원보조     PY01-AMT(83)*/
                    tmo_FX_EDU_S     + //*정액교육지원비   PY01-AMT(84)*/
                    tmo_TEXT_RSRCH   + //*교재연구비       PY01-AMT(85)*/
                    tmo_PROF_RSRCH   + //*교수직연구비                 */
                    tmo_PROF_DENBN   + //*교수직치과성과급             */
                    tmo_TVAC_WKALW   + //*명절근무수당                 */
                    tmo_SP_C_ALW     + //*별정직책수당                 */
                    tmo_SP_P_ALW     + //*별정업무보조수당             */
                    tmo_ONWTCH_MN    + //*당직비
                    tmo_BOOK_MAGA    + //*도서잡지대*/
                    tmo_TRA_SPRT_ALW +
                    tmo_UNFEE_MN     + //교수 토요진료 수당
                    tmo_OTH_DR       + //*차액보전금 추가  */
                    tmo_NPEN_DCSN    +
                    tmo_HEALTH_ALW   +
                    tmo_COO_TRT_ALW  + //* 야간가산금
                    tmo_SP_E_ALW     - //*별정전문직수당               */
                    tmo_OTH_D_MN2;

   //* 고용주라서 국민연금을 안떼는가? ▶ ※직종 '01'은 원장 */
    if (Copy(tsa_JOBTYPE_CD, 1, 2) = '01') then
        Exit
    else
    begin // 0.0045로 변경 20040812 moon
        if (Copy(tsa_JOBTYPE1_CD, 1, 1) = '4') then //*-- 시간제는 무조건 급여총액의 0.5%임 --*/
        begin
            i_NTMP1 := Trunc(tmo_PY_T_SUM * 0.0045); //* 급여총액  PY01-AMT(77) - 비산정 금액*/ --> 확인필하시오!!!!
            i_return := cut_10(i_NTMP1);
        end
        else
        begin
            i_NTMP2 := (tmo_FAMLY_ALW  +  //*가족수당       */
                        tmo_OTHER_PY1  +  //감정
                        tmo_TEEN_FEE   +  //* 중고학자금     */
                        tmo_UNIV_SPRT  +  //* 대학학비보조   */
                        tmo_PROF_DENBN +  //* 교수직치과성과급*/
                        tmo_BOOK_MAGA  +  //강당사용 인건비...
                        tmo_INCNTIV);     //* 성과급         */

            i_NTMP1 := tmo_PY_T_SUM - i_NTMP2 - tmo_HEALTH_ALW; //* 급여총액  PY01-AMT(77) - 비산정 금액*/

//            i_NTMP1  := Trunc(i_NTMP1 * 0.0045);

            i_NTMP1 := fn_get_Tax_Rate('01', i_NTMP1);
            i_return := cut_10(i_NTMP1);
        end;
    end;
    Result := i_return;
end;

function fn_get_care_ja(): Integer;
var
  i_return: Integer;
begin
    Result := 0;
    i_return := 0;

    i_NTMP1 := 0;
    i_NTMP2 := 0;
    tmo_PY_T_SUM := 0;

    tmo_PY_T_SUM := tmo_PYMT_BON     + //*본봉             PY01-AMT(02)*/
                    tmo_DUTY_ALW     + //*직책수당         PY01-AMT(03)*/
                    tmo_JOB_ALW      + //*직무수당         PY01-AMT(04)*/
                    tmo_TRT_ALW      + //*진료수당         PY01-AMT(05)*/
                    tmo_PRTRT_ALW    + //*지정진료수당     PY01-AMT(06)*/
                    tmo_TECH_ALW     + //*기술수당         PY01-AMT(07)*/
                    tmo_JD_ALW       + //*전담수당         PY01-AMT(07)*/ // 2008-01-14
                    tmo_MNTR_ALW     + //*출납수당         PY01-AMT(08)*/
                    tmo_SPEC_ALW     + //*별정수당         PY01-AMT(09)*/
                    tmo_AUDT_ALW     + //*감사수당         PY01-AMT(10)*/
                    tmo_SEC_ALW      + //*비서수당         PY01-AMT(11)*/
                    tmo_LDR_ALW      + //*봉급조정수당     PY01-AMT(12)*/
                    tmo_FXMN_ALW     + //*정액수당         PY01-AMT(13)*/
                    tmo_LTERM_ALW    + //*장기근속수당     PY01-AMT(14)*/
                    tmo_LVSPRT_ALW   + //*가계보조수당     PY01-AMT(15)*/
                    tmo_MEAL_SPRT_M  + //*급식보조비       PY01-AMT(16)*/
                    tmo_TRAF_SPRT_M  + //*교통보조비       PY01-AMT(17)*/
                    tmo_FAMLY_ALW    + //*가족수당         PY01-AMT(18)*/
                    tmo_DNGR_ALW     + //*위험수당         PY01-AMT(19)*/
                    tmo_DWOO_ALW     + //*대우수당                     */
                    tmo_OTH1_ALW     + //*대민업무지원비   PY01-AMT(20)*/
                    tmo_OTH2_ALW     + //*기타수당2 =>보건수당        PY01-AMT(21)*/
                    tmo_OTH3_ALW     + //*기타수당3        PY01-AMT(22)*/
                    tmo_OTH4_ALW     + //*기타수당4        PY01-AMT(21)*/
                    tmo_OTH5_ALW     + //*기타수당5 => 장애인진료수당       PY01-AMT(22)*/
                    tmo_BNS_ALW      + //*상여수당        PY01-AMT(22)*/

                    tmo_OTHER_PY1    + //*기타지급1        PY01-AMT(23)*/
                    tmo_OTHER_PY2    + //*기타지급2        PY01-AMT(24)*/
                    tmo_OTHER_PY3    + //*기타지급2        PY01-AMT(24)*/                    
                    tmo_TEEN_FEE     + //*중고학자금       PY01-AMT(25)*/
                    tmo_UNIV_SPRT    + //*대학학비보조     PY01-AMT(26)*/
                    tmo_PRMT_ALW     + //*업무보조비       PY01-AMT(27)*/
                    tmo_HOLI_ALW     + //*휴일근무수당     PY01-AMT(28)*/
                    tmo_OT_ALW       + //*시간외수당       PY01-AMT(29)*/
                    tmo_NGT_ALW      + //*야간근무수당     PY01-AMT(30)*/
                    tmo_NNGT_ALW     + //*통상야근수당     PY01-AMT(31)*/
                    tmo_PTM_PTMPY    + //*시간제시간급     PY01-AMT(32)*/
                    tmo_PTM_PMMPY    + //*시간제시간급     PY01-AMT(32)*/
                    tmo_PTM_OTPY     + //*시간제ＯＴ수당   PY01-AMT(33)*/
                    tmo_BNS          + //*상여금        PY01-AMT(34)*/
                    tmo_SPC_BNS      + //*특별상여금    PY01-AMT(35)*/
                    tmo_PTRAIN_MN    + //*체력단련비    PY01-AMT(36)*/
                    tmo_ATT_ALW      + //*정근수당      PY01-AMT(37)*/
                    tmo_INCNTIV      + //*성과급        PY01-AMT(38)*/
                    tmo_NOREST_ALW   + //*연월차수당    PY01-AMT(39)*/
                    tmo_TVAC_BON     + //*명절휴가비       PY01-AMT(81)*/
                    tmo_STVAC_BON    + //*명절휴가비       PY01-AMT(81)*/
                    tmo_RSRCH_ALW    + //*연구보조비       PY01-AMT(82)*/
                    tmo_NT_TEACH_S   + //*국고교원보조     PY01-AMT(83)*/
                    tmo_FX_EDU_S     + //*정액교육지원비   PY01-AMT(84)*/
                    tmo_TEXT_RSRCH   + //*교재연구비       PY01-AMT(85)*/
                    tmo_PROF_RSRCH   + //*교수직연구비                 */
                    tmo_PROF_DENBN   + //*교수직치과성과급             */
                    tmo_TVAC_WKALW   + //*명절근무수당                 */
                    tmo_SP_C_ALW     + //*별정직책수당                 */
                    tmo_SP_P_ALW     + //*별정업무보조수당             */
                    tmo_ONWTCH_MN    + //*당직비
                    tmo_BOOK_MAGA    + //*도서잡지대*/
                    tmo_TRA_SPRT_ALW +
                    tmo_UNFEE_MN     + //교수 토요진료 수당
                    tmo_OTH_DR       + //*차액보전금 추가  */
                    tmo_NPEN_DCSN    +
                    tmo_HEALTH_ALW   +
                    tmo_COO_TRT_ALW  + //* 야간가산금
                    tmo_SP_E_ALW     - //*별정전문직수당               */
                    tmo_OTH_D_MN2;

   //* 고용주라서 국민연금을 안떼는가? ▶ ※직종 '01'은 원장 */

   if (Copy(tsa_JOBTYPE1_CD, 1, 1) = '4') then //*-- 시간제는 무조건 급여총액의 0.5%임 --*/
   begin
       i_NTMP1 := Trunc(tmo_PY_T_SUM * 0.0045); //* 급여총액  PY01-AMT(77) - 비산정 금액*/ --> 확인필하시오!!!!
       i_return := cut_10(i_NTMP1);
   end
   else
   begin
       i_NTMP2 := (tmo_FAMLY_ALW  +  //*가족수당       */
                   tmo_OTHER_PY1  +  //감정
                   tmo_TEEN_FEE   +  //* 중고학자금     */
                   tmo_UNIV_SPRT  +  //* 대학학비보조   */
                   tmo_PROF_DENBN +  //* 교수직치과성과급*/
                   tmo_BOOK_MAGA  +  //강당사용 인건비...
                   tmo_INCNTIV);     //* 성과급         */

       i_NTMP1 := tmo_PY_T_SUM - i_NTMP2 - tmo_HEALTH_ALW; //* 급여총액  PY01-AMT(77) - 비산정 금액*/

//            i_NTMP1  := Trunc(i_NTMP1 * 0.0045);

       i_NTMP1 := fn_get_Tax_Rate('02', i_NTMP1);
       i_return := cut_10(i_NTMP1);
   end;
   Result := i_return;
end;

function kclsLeapYear(nYear:Integer):Boolean;
begin
     Result := (nYear mod 4 = 0) and ((nYear mod 100 <> 0) or (nYear mod 400 = 0));
end;

function kcMonthDays(nMonth,nYear :Integer):Integer;
const
     DaysPerMonth: array[1..12] of Integer = (31,28,31,30,31,30,31,31,30,31,30,31);
begin
     Result := DaysPerMonth[nMonth];

     if (nMonth = 2) and kclsLeapYear(nYear) then
        Inc(Result);
end;

end.



